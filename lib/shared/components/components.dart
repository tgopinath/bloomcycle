import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/tokens.dart';

bool reduceMotionOf(BuildContext c) => MediaQuery.of(c).disableAnimations || _reduceMotionOverride;
bool _reduceMotionOverride = false;
void setReduceMotion(bool v) => _reduceMotionOverride = v;
Duration motion(BuildContext c, [int ms = 280]) => reduceMotionOf(c) ? Duration.zero : Duration(milliseconds: ms);

/// White rounded card with one soft shadow.
class BloomCard extends StatelessWidget {
  const BloomCard({super.key, required this.child, this.padding = const EdgeInsets.all(20), this.color, this.onTap, this.semanticLabel});
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final card = Container(
      decoration: BoxDecoration(
        color: color ?? c.surface,
        borderRadius: BorderRadius.circular(24),
        border: c.highContrast ? Border.all(color: c.outline, width: 2) : null,
        boxShadow: c.isDark || c.highContrast ? null : [BoxShadow(color: c.ink.withValues(alpha: .05), blurRadius: 28, spreadRadius: -6, offset: const Offset(0, 10))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
    return semanticLabel == null ? card : Semantics(label: semanticLabel, button: onTap != null, child: card);
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
    child: Row(
      children: [
        Expanded(
          child: Semantics(header: true, child: Text(text, style: context.tt.titleMedium)),
        ),
        if (trailing != null) trailing!,
      ],
    ),
  );
}

/// Selectable chip with an emoji, used for moods, symptoms and flow.
class BloomChip extends StatelessWidget {
  const BloomChip({super.key, required this.label, required this.selected, required this.onTap, this.emoji, this.badge, this.tint});
  final String label;
  final String? emoji;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final fill = selected ? (tint ?? c.accentSoft) : c.surfaceAlt;
    return Semantics(
      selected: selected,
      button: true,
      label: badge == null ? label : '$label, $badge',
      excludeSemantics: true,
      child: AnimatedScale(
        scale: selected ? 1.03 : 1,
        duration: motion(context, 160),
        child: Material(
          color: fill,
          shape: StadiumBorder(
            side: BorderSide(
              color: selected ? (c.highContrast ? c.ink : c.accent.withValues(alpha: .55)) : (c.highContrast ? c.outline : Colors.transparent),
              width: selected ? 2 : 1,
            ),
          ),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (emoji != null) ...[Text(emoji!, style: const TextStyle(fontSize: 18)), const SizedBox(width: 6)],
                    Flexible(
                      child: Text(
                        label,
                        style: TextStyle(fontWeight: selected ? FontWeight.w800 : FontWeight.w600, color: c.ink, fontSize: 15),
                      ),
                    ),
                    if (selected) ...[const SizedBox(width: 6), Icon(Icons.check_rounded, size: 18, color: c.ink)],
                    if (badge != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(10)),
                        child: Text(
                          badge!,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: c.inkSoft),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Round stat bubble (reference A).
class StatBubble extends StatelessWidget {
  const StatBubble({super.key, required this.emoji, required this.label, required this.value, required this.onTap});
  final String emoji, label, value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Semantics(
      button: true,
      label: '$label: $value',
      excludeSemantics: true,
      child: Material(
        color: c.surface,
        shape: CircleBorder(side: c.highContrast ? BorderSide(color: c.outline, width: 2) : BorderSide.none),
        elevation: c.isDark || c.highContrast ? 0 : 6,
        shadowColor: c.ink.withValues(alpha: .12),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 100 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.4),
            height: 100 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.4),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 20)),
                    Text(
                      label,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: c.inkSoft),
                      maxLines: 1,
                    ),
                    Text(
                      value,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: c.ink),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pastel information card for the sideways scroll on Today.
class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.emoji, required this.title, required this.body, required this.color, this.onTap});
  final String emoji, title, body;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return SizedBox(
      width: 290,
      child: Material(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: c.highContrast ? BorderSide(color: c.outline, width: 2) : BorderSide.none,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        body,
                        style: TextStyle(color: c.inkSoft, fontSize: 14),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.emoji, required this.title, this.body, this.action});
  final String emoji, title;
  final String? body;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 12),
    child: Column(
      children: [
        ExcludeSemantics(child: Text(emoji, style: const TextStyle(fontSize: 44))),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center, style: context.tt.titleMedium),
        if (body != null) ...[const SizedBox(height: 6), Text(body!, textAlign: TextAlign.center, style: context.tt.bodyMedium)],
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}

void toast(BuildContext context, String text, {String? actionLabel, VoidCallback? onAction}) {
  final m = ScaffoldMessenger.of(context);
  m.hideCurrentSnackBar();
  m.showSnackBar(
    SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
      action: actionLabel == null ? null : SnackBarAction(label: actionLabel, onPressed: onAction ?? () {}),
    ),
  );
  SemanticsService.sendAnnouncement(View.of(context), text, Directionality.of(context));
}

Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String confirm,
  String? cancel,
  bool destructive = false,
}) async {
  final c = context.bc;
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title, style: ctx.tt.titleLarge),
      content: Text(body, style: ctx.tt.bodyLarge?.copyWith(color: c.inkSoft)),
      actions: [
        if (cancel != '') TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(cancel ?? MaterialLocalizations.of(ctx).cancelButtonLabel)),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(backgroundColor: c.error, minimumSize: const Size(64, 48))
              : FilledButton.styleFrom(minimumSize: const Size(64, 48)),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirm),
        ),
      ],
    ),
  );
  return r ?? false;
}

Future<T?> showBloomSheet<T>(BuildContext context, Widget child) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (ctx) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
    child: child,
  ),
);

class BloomSwitchTile extends StatelessWidget {
  const BloomSwitchTile({super.key, required this.title, required this.value, required this.onChanged, this.subtitle});
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) => SwitchListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 4),
    title: Text(
      title,
      style: TextStyle(fontWeight: FontWeight.w700, color: context.bc.ink),
    ),
    subtitle: subtitle == null ? null : Text(subtitle!, style: context.tt.bodyMedium),
    value: value,
    onChanged: onChanged,
  );
}

class NavTile extends StatelessWidget {
  const NavTile({super.key, required this.icon, required this.title, required this.onTap, this.subtitle, this.trailing});
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: c.accent, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w700, color: c.ink),
      ),
      subtitle: subtitle == null ? null : Text(subtitle!, style: context.tt.bodyMedium),
      trailing: trailing ?? Icon(Icons.chevron_right_rounded, color: c.inkSoft),
      onTap: onTap,
    );
  }
}

/// Original BloomCycle mark: five petals around an open cycle ring.
class BloomMark extends StatelessWidget {
  const BloomMark({super.key, this.size = 48, this.color, this.petal});
  final double size;
  final Color? color;
  final Color? petal;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: BloomMarkPainter(ring: color ?? c.period, petal: petal ?? c.accent),
      ),
    );
  }
}

class BloomMarkPainter extends CustomPainter {
  BloomMarkPainter({required this.ring, required this.petal, this.bloom = 1});
  final Color ring, petal;
  final double bloom;
  @override
  void paint(Canvas canvas, Size s) {
    final center = s.center(Offset.zero);
    final r = s.width / 2;
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * .14
      ..strokeCap = StrokeCap.round
      ..color = ring;
    canvas.drawArc(Rect.fromCircle(center: center, radius: r * .86), -math.pi / 2 + .5, math.pi * 2 - 1.0, false, ringPaint);
    final pp = Paint()..color = petal.withValues(alpha: .9);
    for (var i = 0; i < 5; i++) {
      final a = -math.pi / 2 + i * 2 * math.pi / 5;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(a + math.pi / 2);
      final h = r * .5 * bloom;
      canvas.drawOval(Rect.fromCenter(center: Offset(0, -h * .55), width: r * .3 * bloom.clamp(.3, 1), height: h), pp);
      canvas.restore();
    }
    canvas.drawCircle(center, r * .12, Paint()..color = ring);
  }

  @override
  bool shouldRepaint(BloomMarkPainter o) => o.bloom != bloom || o.ring != ring || o.petal != petal;
}

/// Diagonal hatching used for estimates (never colour alone).
class HatchPainter extends CustomPainter {
  HatchPainter(this.color, {this.gap = 6, this.radius = 999});
  final Color color;
  final double gap, radius;
  @override
  void paint(Canvas canvas, Size size) {
    final rr = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(math.min(radius, size.shortestSide / 2)));
    canvas.save();
    canvas.clipRRect(rr);
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.2;
    for (double x = -size.height; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), p);
    }
    canvas.restore();
    final b = Paint()
      ..style = PaintingStyle.stroke
      ..color = color
      ..strokeWidth = 1.2;
    _dashedRRect(canvas, rr, b);
  }

  void _dashedRRect(Canvas canvas, RRect rr, Paint p) {
    final path = Path()..addRRect(rr);
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 7) {
        canvas.drawPath(m.extractPath(d, math.min(d + 4, m.length)), p);
      }
    }
  }

  @override
  bool shouldRepaint(HatchPainter o) => o.color != color;
}

/// Accessible horizontal bar list: each row is a sentence for screen readers.
class BarList extends StatelessWidget {
  const BarList({super.key, required this.items, required this.max});
  final List<(String label, String value, double amount, String semantics)> items;
  final double max;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Column(
      children: [
        for (final it in items)
          Semantics(
            label: it.$4,
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 110,
                    child: Text(
                      it.$1,
                      style: TextStyle(color: c.ink, fontWeight: FontWeight.w600),
                      maxLines: 2,
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (ctx, bx) {
                        final w = max <= 0 ? 0.0 : (it.$3 / max).clamp(0, 1) * bx.maxWidth;
                        return Stack(
                          children: [
                            Container(
                              height: 14,
                              decoration: BoxDecoration(color: c.surfaceAlt, borderRadius: BorderRadius.circular(8)),
                            ),
                            AnimatedContainer(
                              duration: motion(context, 400),
                              height: 14,
                              width: w,
                              decoration: BoxDecoration(
                                color: c.accent.withValues(alpha: c.highContrast ? 1 : .55),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    it.$2,
                    style: TextStyle(fontWeight: FontWeight.w800, color: c.ink),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Soft lilac-to-background page wash (reference B).
class PageWash extends StatelessWidget {
  const PageWash({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.center, colors: [c.washTop, c.background]),
      ),
      child: child,
    );
  }
}
