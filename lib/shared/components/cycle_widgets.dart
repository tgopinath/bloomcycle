import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/tokens.dart';
import '../../core/utilities/day.dart';
import 'components.dart';

/// Big cycle ring (reference A): soft track, coral arc for the period, a dot for today.
class CycleRing extends StatefulWidget {
  const CycleRing({
    super.key,
    required this.cycleLength,
    required this.cycleDay,
    required this.periodLength,
    required this.child,
    required this.semanticLabel,
    this.estimate = false,
    this.size = 260,
  });
  final int? cycleLength;
  final int? cycleDay;
  final int periodLength;
  final bool estimate;
  final Widget child;
  final String semanticLabel;
  final double size;

  @override
  State<CycleRing> createState() => _CycleRingState();
}

class _CycleRingState extends State<CycleRing> with SingleTickerProviderStateMixin {
  late final AnimationController _a = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotionOf(context)) {
      _a.value = 1;
    } else if (!_a.isAnimating && _a.value == 0) {
      _a.forward();
    }
  }

  @override
  void dispose() {
    _a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Semantics(
      label: widget.semanticLabel,
      container: true,
      child: SizedBox.square(
        dimension: widget.size,
        child: AnimatedBuilder(
          animation: CurvedAnimation(parent: _a, curve: Curves.easeOutCubic),
          builder: (ctx, child) => CustomPaint(
            painter: _RingPainter(
              colors: c,
              t: Curves.easeOutCubic.transform(_a.value),
              cycleLength: widget.cycleLength,
              cycleDay: widget.cycleDay,
              periodLength: widget.periodLength,
              estimate: widget.estimate,
            ),
            child: child,
          ),
          child: Center(
            child: Container(
              width: widget.size * .64,
              height: widget.size * .64,
              decoration: BoxDecoration(
                color: c.surface,
                shape: BoxShape.circle,
                border: c.highContrast ? Border.all(color: c.outline, width: 2) : null,
                boxShadow: c.isDark || c.highContrast ? null : [BoxShadow(color: c.ink.withValues(alpha: .08), blurRadius: 18, offset: const Offset(0, 6))],
              ),
              padding: const EdgeInsets.all(14),
              child: Center(child: ExcludeSemantics(child: widget.child)),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.colors, required this.t, required this.cycleLength, required this.cycleDay, required this.periodLength, required this.estimate});
  final BloomColors colors;
  final double t;
  final int? cycleLength, cycleDay;
  final int periodLength;
  final bool estimate;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 16;
    final stroke = size.width * .11;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(c, r, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = colors.ringTrack);
    if (colors.highContrast) {
      canvas.drawCircle(c, r + stroke / 2, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = colors.outline);
      canvas.drawCircle(c, r - stroke / 2, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = colors.outline);
    }
    final len = cycleLength ?? 30;
    const start = -math.pi / 2;
    // Period segment (days 1..periodLength)
    final sweep = (periodLength / len).clamp(.05, .6) * 2 * math.pi * t;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: start,
        endAngle: start + 2 * math.pi,
        colors: [colors.periodBright.withValues(alpha: .65), colors.period, colors.periodBright.withValues(alpha: .65)],
        stops: const [0, .12, .24],
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);
    if (cycleDay != null) canvas.drawArc(rect, start, sweep, false, arc);

    // Estimated next-period zone at the end of the ring: dashed ticks (estimate, not colour only).
    if (cycleLength != null) {
      final dash = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = colors.period.withValues(alpha: .7);
      for (var i = 0; i < 5; i++) {
        final a = start - (i + 1) * 2 * math.pi / len * .9;
        final p1 = c + Offset(math.cos(a), math.sin(a)) * (r - stroke * .3);
        final p2 = c + Offset(math.cos(a), math.sin(a)) * (r + stroke * .3);
        canvas.drawLine(p1, p2, dash);
      }
    }

    // Today marker
    if (cycleDay != null) {
      final frac = (((cycleDay! - 1) % len) + .5) / len;
      final a = start + 2 * math.pi * frac * t;
      final p = c + Offset(math.cos(a), math.sin(a)) * r;
      canvas.drawCircle(p, stroke * .52, Paint()..color = colors.surface);
      canvas.drawCircle(p, stroke * .52, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = colors.ink);
      canvas.drawCircle(p, stroke * .2, Paint()..color = colors.period);
    }
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.t != t || o.cycleDay != cycleDay || o.cycleLength != cycleLength || o.colors != colors;
}

/// Week strip with a dark "today" pill (reference A). Dots: filled = period, hollow = estimate.
class WeekStrip extends StatelessWidget {
  const WeekStrip({super.key, required this.today, required this.recorded, required this.predicted, required this.onTapDay, required this.locale, required this.dayLabel});
  final DateTime today;
  final Set<DateTime> recorded, predicted;
  final void Function(DateTime) onTapDay;
  final String locale;
  final String Function(DateTime d, bool rec, bool pred) dayLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final days = [for (var i = -3; i <= 3; i++) addDays(today, i)];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final d in days)
          Expanded(
            child: Builder(builder: (_) {
              final isToday = d == today;
              final rec = recorded.contains(d);
              final pred = !rec && predicted.contains(d);
              final fg = isToday ? (c.isDark ? c.onDark : Colors.white) : c.ink;
              return Semantics(
                button: true,
                selected: isToday,
                label: dayLabel(d, rec, pred),
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () => onTapDay(d),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(color: isToday ? c.ink : Colors.transparent, borderRadius: BorderRadius.circular(30)),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(DateFormat.E(locale).format(d).characters.take(3).toString(),
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: isToday ? fg : c.inkSoft)),
                      const SizedBox(height: 6),
                      Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isToday ? (rec ? c.periodBright : c.ringTrack) : (rec ? c.ringTrack : Colors.transparent),
                        ),
                        child: Text('${d.day}', style: TextStyle(fontWeight: FontWeight.w800, color: isToday ? c.ink : c.ink)),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        height: 8,
                        child: rec
                            ? Icon(Icons.water_drop, size: 9, color: isToday ? fg : c.period)
                            : pred
                                ? Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: isToday ? fg : c.period, width: 1.5)))
                                : null,
                      ),
                    ]),
                  ),
                ),
              );
            }),
          ),
      ],
    );
  }
}

/// The mic button with a soft ripple while listening.
class VoiceButton extends StatefulWidget {
  const VoiceButton({super.key, required this.onPressed, required this.label, this.listening = false, this.size = 64});
  final VoidCallback onPressed;
  final String label;
  final bool listening;
  final double size;
  @override
  State<VoiceButton> createState() => _VoiceButtonState();
}

class _VoiceButtonState extends State<VoiceButton> with SingleTickerProviderStateMixin {
  late final AnimationController _a = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void didUpdateWidget(VoiceButton old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.listening && !reduceMotionOf(context)) {
      if (!_a.isAnimating) _a.repeat();
    } else {
      _a.stop();
      _a.value = 0;
    }
  }

  @override
  void dispose() {
    _a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final s = widget.size;
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
      child: SizedBox(
        width: s * 1.5,
        height: s * 1.5,
        child: AnimatedBuilder(
          animation: _a,
          builder: (ctx, child) => CustomPaint(
            painter: _RipplePainter(_a.value, c.accent, widget.listening),
            child: child,
          ),
          child: Center(
            child: Material(
              shape: const CircleBorder(),
              elevation: c.isDark ? 0 : 8,
              shadowColor: c.accent.withValues(alpha: .4),
              child: Ink(
                width: s,
                height: s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: c.highContrast ? Border.all(color: c.outline, width: 2) : null,
                  gradient: c.highContrast
                      ? null
                      : LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c.periodBright, c.accent]),
                  color: c.highContrast ? c.ink : null,
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: widget.onPressed,
                  child: Icon(widget.listening ? Icons.stop_rounded : Icons.mic_rounded, color: c.highContrast ? c.surface : Colors.white, size: s * .45),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RipplePainter extends CustomPainter {
  _RipplePainter(this.t, this.color, this.on);
  final double t;
  final Color color;
  final bool on;
  @override
  void paint(Canvas canvas, Size size) {
    if (!on) return;
    final c = size.center(Offset.zero);
    for (var i = 0; i < 2; i++) {
      final x = (t + i * .5) % 1;
      canvas.drawCircle(c, size.width * (.34 + .16 * x), Paint()..color = color.withValues(alpha: .25 * (1 - x)));
    }
  }

  @override
  bool shouldRepaint(_RipplePainter o) => o.t != t || o.on != on;
}

/// Petals that open with the voice level while listening.
class ListeningFlower extends StatelessWidget {
  const ListeningFlower({super.key, required this.level, required this.active, this.size = 120});
  final double level;
  final bool active;
  final double size;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final bloom = active ? (.65 + (level.clamp(0, 10) / 10) * .35) : .55;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: bloom),
      duration: motion(context, 180),
      builder: (_, v, _) => CustomPaint(size: Size.square(size), painter: BloomMarkPainter(ring: c.period, petal: c.accent, bloom: v)),
    );
  }
}
