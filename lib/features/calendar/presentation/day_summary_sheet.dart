import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/cycle/prediction_engine.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../../shared/models/models.dart';
import '../../period_tracking/presentation/log_period_sheet.dart';
import '../../symptoms/presentation/feelings_sheet.dart';
import '../../voice_assistant/application/voice_controller.dart';

Future<void> showDaySummary(BuildContext context, DateTime day) => showBloomSheet(context, DaySummarySheet(day: dayOf(day)));

class DaySummarySheet extends ConsumerWidget {
  const DaySummarySheet({super.key, required this.day});
  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final e = (ref.watch(daysProvider).value ?? const {})[day];
    final periods = ref.watch(periodsProvider).value ?? const <Period>[];
    final period = periods.where((p) => p.contains(day)).lastOrNull;
    final f = ref.watch(forecastProvider);
    final predicted = PredictionEngine.predictedPeriodDays(f).contains(day) && period == null;
    final fertile = f.fertileStart != null && !day.isBefore(f.fertileStart!) && !day.isAfter(f.fertileEnd!);
    final custom = {for (final s in ref.watch(customSymptomsProvider).value ?? const <CustomSymptom>[]) s.id: s.label};
    final isFuture = day.isAfter(today());

    final lines = <Widget>[];
    Widget line(String emoji, String text) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: 30, child: Text(emoji, style: const TextStyle(fontSize: 18))),
            Expanded(child: Text(text, style: TextStyle(fontSize: 16, color: c.ink))),
          ]),
        );
    if (period != null) lines.add(line('🩸', '${l.legendRecorded} · ${l.periodStartedOn} ${DateFormat.MMMd(l.localeName).format(period.start)}'));
    if (predicted) lines.add(line('◌', l.predictedDay));
    if (fertile) lines.add(line('🌿', l.fertileDay));
    if (e != null) {
      if (e.flow != null) lines.add(line('💧', '${l.flow}: ${flowLabel(l, e.flow!)}'));
      if (e.spotting) lines.add(line('•', l.spotting));
      if (e.moods.isNotEmpty) lines.add(line('😊', e.moods.map((m) => moodLabel(l, m)).join(', ')));
      if (e.symptoms.isNotEmpty) lines.add(line('🌀', e.symptoms.keys.map((s) => symptomLabel(l, s, custom: custom)).join(', ')));
      final w = e.lifestyle['water'], s = e.lifestyle['sleep'];
      if (w != null) lines.add(line('💧', l.glasses(w.round())));
      if (s != null) lines.add(line('😴', l.hoursShort(s.toStringAsFixed(s % 1 == 0 ? 0 : 1))));
      if ((e.note ?? '').isNotEmpty) lines.add(line('📝', e.note!));
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Semantics(header: true, child: Text(DateFormat.MMMMEEEEd(l.localeName).format(day), style: context.tt.titleLarge)),
          const SizedBox(height: 12),
          if (lines.isEmpty) Text(l.daySummaryEmpty, style: context.tt.bodyLarge?.copyWith(color: c.inkSoft)) else ...lines,
          const SizedBox(height: 16),
          if (!isFuture)
            Wrap(spacing: 10, runSpacing: 10, children: [
              FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.pop(context);
                  showFeelingsSheet(context, day: day);
                },
                icon: const Icon(Icons.edit_note_rounded),
                label: Text(l.logThisDay),
              ),
              if (period == null)
                FilledButton.tonalIcon(
                  onPressed: () {
                    Navigator.pop(context);
                    showLogPeriodSheet(context, day: day);
                  },
                  icon: Icon(Icons.water_drop_rounded, color: c.period),
                  label: Text(l.startPeriodHere),
                ),
              if (period != null && period.start != day)
                FilledButton.tonalIcon(
                  onPressed: () async {
                    Navigator.pop(context);
                    await ref.read(actionsProvider).endPeriod(day);
                    if (context.mounted) toast(context, l.periodEndedSaved, actionLabel: l.undo, onAction: () => ref.read(undoProvider.notifier).run());
                  },
                  icon: const Icon(Icons.check_circle_outline_rounded),
                  label: Text(l.endPeriodHere),
                ),
              if (period != null)
                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    context.push('/period/${period.id}');
                  },
                  icon: const Icon(Icons.edit_calendar_rounded),
                  label: Text(l.editPeriod),
                ),
            ]),
          if (isFuture)
            TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
                context.push('/reminders/edit?kind=custom');
              },
              icon: const Icon(Icons.alarm_add_rounded),
              label: Text(l.addReminder),
            ),
        ]),
      ),
    );
  }
}
