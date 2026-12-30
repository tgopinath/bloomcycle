import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _page = PageController();
  int _i = 0;
  DateTime? _lastStart;
  bool _dontRemember = false;
  int? _periodLen;
  bool _periodUnsure = false;
  int? _cycleLen;
  bool _cycleUnsure = false;
  String? _style;
  bool _busy = false;

  static const _count = 6;

  void _go(int i) {
    setState(() => _i = i);
    _page.animateToPage(i, duration: motion(context, 320), curve: Curves.easeOutCubic);
  }

  Future<void> _finish() async {
    if (_busy) return;
    setState(() => _busy = true);
    final db = ref.read(dbProvider);
    final notifier = ref.read(prefsProvider.notifier);
    await notifier.set({
      'est.cycle': _cycleUnsure ? '' : (_cycleLen?.toString() ?? ''),
      'est.period': _periodUnsure ? '' : (_periodLen?.toString() ?? ''),
      'remind.style': _style ?? 'sound',
    });
    if (_lastStart != null) {
      final len = _periodLen ?? 5;
      final end = addDays(_lastStart!, len - 1);
      await db.addPeriod(_lastStart!, end: end.isBefore(today()) ? end : null, source: 'onboarding');
    }
    if (_style != null) {
      await ref.read(actionsProvider).upsertReminder(kind: 'upcoming_period', offsetDays: 2, hour: 8, minute: 0, delivery: _style);
    }
    await notifier.set({'onboarded': true});
    await ref.read(actionsProvider).reschedule();
    if (mounted) context.go('/today');
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final canNext = switch (_i) {
      1 => _lastStart != null || _dontRemember,
      2 => _periodLen != null || _periodUnsure,
      3 => _cycleLen != null || _cycleUnsure,
      4 => _style != null,
      _ => true,
    };
    return Scaffold(
      body: PageWash(
        child: SafeArea(
          child: Column(children: [
            if (_i > 0 && _i < _count - 1)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Row(children: [
                  IconButton(onPressed: () => _go(_i - 1), icon: const Icon(Icons.arrow_back_rounded), tooltip: l.back),
                  Expanded(
                    child: Semantics(
                      label: '${_i + 1} / $_count',
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        for (var k = 1; k < _count - 1; k++)
                          AnimatedContainer(
                            duration: motion(context, 200),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: k == _i ? 22 : 8,
                            height: 8,
                            decoration: BoxDecoration(color: k <= _i ? c.accent : c.outline, borderRadius: BorderRadius.circular(4)),
                          ),
                      ]),
                    ),
                  ),
                  TextButton(onPressed: () => _i == 4 ? _go(5) : _skipStep(), child: Text(l.skip)),
                ]),
              ),
            Expanded(
              child: PageView(
                controller: _page,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _welcome(l, c),
                  _lastPeriod(l, c),
                  _numberStep(l, title: l.onbLengthTitle, values: [for (var v = 2; v <= 10; v++) v], selected: _periodLen, unsure: _periodUnsure,
                      onPick: (v) => setState(() {
                            _periodLen = v;
                            _periodUnsure = false;
                          }),
                      onUnsure: () => setState(() {
                            _periodUnsure = true;
                            _periodLen = null;
                          })),
                  _numberStep(l, title: l.onbCycleTitle, hint: l.onbCycleHint, values: [for (var v = 18; v <= 50; v++) v], selected: _cycleLen, unsure: _cycleUnsure,
                      onPick: (v) => setState(() {
                            _cycleLen = v;
                            _cycleUnsure = false;
                          }),
                      onUnsure: () => setState(() {
                            _cycleUnsure = true;
                            _cycleLen = null;
                          })),
                  _remindStep(l, c),
                  _ready(l, c),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: !canNext || _busy
                      ? null
                      : () {
                          if (_i == _count - 1) {
                            _finish();
                          } else {
                            _go(_i + 1);
                          }
                        },
                  child: Text(_i == 0 ? l.onbStart : (_i == _count - 1 ? l.onbOpen : l.next)),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  void _skipStep() {
    setState(() {
      if (_i == 1) _dontRemember = _lastStart == null;
      if (_i == 2 && _periodLen == null) _periodUnsure = true;
      if (_i == 3 && _cycleLen == null) _cycleUnsure = true;
    });
    _go(_i + 1);
  }

  Widget _scroll(List<Widget> children) => ListView(padding: const EdgeInsets.fromLTRB(24, 16, 24, 16), children: children);

  Widget _title(String t, [String? hint]) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Semantics(header: true, child: Text(t, style: context.tt.headlineMedium)),
        if (hint != null) ...[const SizedBox(height: 8), Text(hint, style: context.tt.bodyMedium)],
        const SizedBox(height: 20),
      ]);

  Widget _welcome(L l, BloomColors c) => _scroll([
        const SizedBox(height: 40),
        const Center(child: BloomMark(size: 120)),
        const SizedBox(height: 28),
        Center(child: Semantics(header: true, child: Text(l.onbWelcomeTitle, textAlign: TextAlign.center, style: context.tt.headlineLarge))),
        const SizedBox(height: 10),
        Center(child: Text(l.onbWelcomeBody, textAlign: TextAlign.center, style: context.tt.titleMedium?.copyWith(color: c.inkSoft, fontWeight: FontWeight.w600))),
        const SizedBox(height: 36),
        BloomCard(
          color: c.surface,
          child: Row(children: [
            Icon(Icons.lock_outline_rounded, color: c.accent),
            const SizedBox(width: 12),
            Expanded(child: Text(l.onbWelcomePrivacy, style: TextStyle(color: c.ink, fontWeight: FontWeight.w600))),
          ]),
        ),
        const SizedBox(height: 16),
        Center(child: Text(l.byBanianTree, style: context.tt.bodyMedium)),
      ]);

  Widget _lastPeriod(L l, BloomColors c) => _scroll([
        _title(l.onbLastTitle, l.onbLastHint),
        BloomCard(
          padding: const EdgeInsets.all(8),
          child: CalendarDatePicker(
            initialDate: _lastStart,
            firstDate: addDays(today(), -120),
            lastDate: today(),
            currentDate: today(),
            onDateChanged: (d) => setState(() {
              _lastStart = dayOf(d);
              _dontRemember = false;
            }),
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: BloomChip(
            label: l.onbLastDontRemember,
            selected: _dontRemember,
            onTap: () => setState(() {
              _dontRemember = true;
              _lastStart = null;
            }),
          ),
        ),
      ]);

  Widget _numberStep(L l,
          {required String title, String? hint, required List<int> values, required int? selected, required bool unsure, required ValueChanged<int> onPick, required VoidCallback onUnsure}) =>
      _scroll([
        _title(title, hint),
        Wrap(spacing: 10, runSpacing: 10, children: [
          for (final v in values) BloomChip(label: l.daysCount(v), selected: selected == v, onTap: () => onPick(v)),
        ]),
        const SizedBox(height: 18),
        Align(alignment: Alignment.centerLeft, child: BloomChip(label: l.notSure, emoji: '🌱', selected: unsure, onTap: onUnsure)),
      ]);

  Widget _remindStep(L l, BloomColors c) {
    final opts = [
      ('sound', '🔔', l.styleSound),
      ('voice', '🗣️', l.styleVoice),
      ('vibration', '📳', l.styleVibration),
      ('silent', '🤫', l.styleSilent),
    ];
    return _scroll([
      _title(l.onbRemindTitle, l.onbRemindHint),
      for (final o in opts)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: BloomCard(
            semanticLabel: o.$3,
            color: _style == o.$1 ? c.accentSoft : c.surface,
            onTap: () => setState(() => _style = o.$1),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(children: [
              Text(o.$2, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 14),
              Expanded(child: Text(o.$3, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: c.ink))),
              Icon(_style == o.$1 ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: _style == o.$1 ? c.accent : c.inkSoft),
            ]),
          ),
        ),
      const SizedBox(height: 4),
      Text(l.privateModeHint, style: context.tt.bodyMedium),
    ]);
  }

  Widget _ready(L l, BloomColors c) => _scroll([
        const SizedBox(height: 50),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: .3, end: 1),
          duration: motion(context, 900),
          curve: Curves.easeOutBack,
          builder: (_, v, _) => Center(
            child: CustomPaint(size: const Size.square(140), painter: BloomMarkPainter(ring: c.period, petal: c.accent, bloom: v)),
          ),
        ),
        const SizedBox(height: 28),
        Center(child: Semantics(header: true, child: Text(l.onbReadyTitle, textAlign: TextAlign.center, style: context.tt.headlineLarge))),
        const SizedBox(height: 10),
        Center(child: Text(l.onbReadyBody, textAlign: TextAlign.center, style: context.tt.bodyLarge?.copyWith(color: c.inkSoft))),
      ]);
}
