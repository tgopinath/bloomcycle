import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../../shared/models/models.dart';
import '../../voice_assistant/application/voice_controller.dart';

Future<void> showLogPeriodSheet(BuildContext context, {DateTime? day}) => showBloomSheet(context, LogPeriodSheet(initialDay: day));

/// Two taps to log: "Log period" opens this sheet with today selected, "Save" logs it.
class LogPeriodSheet extends ConsumerStatefulWidget {
  const LogPeriodSheet({super.key, this.initialDay});
  final DateTime? initialDay;
  @override
  ConsumerState<LogPeriodSheet> createState() => _LogPeriodSheetState();
}

class _LogPeriodSheetState extends ConsumerState<LogPeriodSheet> {
  late DateTime _day = dayOf(widget.initialDay ?? today());
  FlowLevel? _flow;
  bool _spottingOnly = false;
  bool _saving = false;
  bool _bloomed = false;

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final l = L.of(context);
    final actions = ref.read(actionsProvider);
    final messenger = ScaffoldMessenger.of(context);
    if (_spottingOnly) {
      await actions.setSpotting(_day, true);
      if (!mounted) return;
      Navigator.pop(context);
      toast(context, l.rLoggedSpotting, actionLabel: l.undo, onAction: () => ref.read(undoProvider.notifier).run());
      return;
    }
    final (res, p) = await actions.startPeriod(_day, flow: _flow);
    if (!mounted) return;
    switch (res) {
      case StartResult.logged:
        HapticFeedback.mediumImpact();
        setState(() => _bloomed = true);
        await Future<void>.delayed(motion(context, 650));
        if (!mounted) return;
        Navigator.pop(context);
        messenger.hideCurrentSnackBar();
        messenger.showSnackBar(SnackBar(
          content: Text(l.periodLogged),
          action: SnackBarAction(label: l.undo, onPressed: () => ref.read(undoProvider.notifier).run()),
        ));
      case StartResult.alreadyLogged:
        setState(() => _saving = false);
        toast(context, l.alreadyOnPeriod(DateFormat.MMMd(l.localeName).format(p!.start)));
      case StartResult.future:
        setState(() => _saving = false);
        toast(context, l.dateInFuture);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final t = today();
    final isToday = _day == t, isYesterday = _day == addDays(t, -1);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Semantics(header: true, child: Text(l.logPeriodTitle, style: context.tt.titleLarge))),
            AnimatedScale(
              scale: _bloomed ? 1.25 : 1,
              duration: motion(context, 500),
              curve: Curves.easeOutBack,
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: _bloomed ? 1 : .5),
                duration: motion(context, 600),
                builder: (_, v, _) => CustomPaint(size: const Size.square(44), painter: BloomMarkPainter(ring: c.period, petal: c.accent, bloom: v)),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          Text(l.periodStartedOn, style: context.tt.titleMedium),
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 10, children: [
            BloomChip(label: l.today, selected: isToday, onTap: () => setState(() => _day = t)),
            BloomChip(label: l.yesterday, selected: isYesterday, onTap: () => setState(() => _day = addDays(t, -1))),
            BloomChip(
              label: !isToday && !isYesterday ? DateFormat.MMMd(l.localeName).format(_day) : l.pickDate,
              emoji: '📅',
              selected: !isToday && !isYesterday,
              onTap: () async {
                final d = await showDatePicker(context: context, firstDate: DateTime(t.year - 3), lastDate: t, initialDate: _day);
                if (d != null) setState(() => _day = dayOf(d));
              },
            ),
          ]),
          const SizedBox(height: 22),
          Text(l.flow, style: context.tt.titleMedium),
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final f in FlowLevel.values)
              BloomChip(
                label: flowLabel(l, f),
                emoji: Catalog.flowEmoji[f],
                tint: c.ringTrack,
                selected: _flow == f && !_spottingOnly,
                onTap: () => setState(() {
                  _flow = _flow == f ? null : f;
                  _spottingOnly = false;
                }),
              ),
          ]),
          if (_flow == FlowLevel.veryHeavy) ...[
            const SizedBox(height: 12),
            _CareNote(text: l.heavyCare),
          ],
          const SizedBox(height: 18),
          BloomSwitchTile(
            title: l.spotting,
            subtitle: l.spottingHint,
            value: _spottingOnly,
            onChanged: (v) => setState(() {
              _spottingOnly = v;
              if (v) _flow = null;
            }),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: c.period, foregroundColor: c.isDark ? c.onDark : Colors.white),
              onPressed: _saving ? null : _save,
              child: Text(l.save),
            ),
          ),
          const SizedBox(height: 4),
          Center(child: TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel))),
        ]),
      ),
    );
  }
}

class _CareNote extends StatelessWidget {
  const _CareNote({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: c.peach, borderRadius: BorderRadius.circular(16), border: c.highContrast ? Border.all(color: c.outline, width: 2) : null),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.favorite_border_rounded, color: c.period, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: TextStyle(color: c.ink, fontSize: 14, height: 1.35))),
      ]),
    );
  }
}

class CareNote extends _CareNote {
  const CareNote({required super.text});
}
