import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';

ReminderSpec specOf(Reminder r) => ReminderSpec(
      id: r.id,
      kind: r.kind,
      hour: r.hour,
      minute: r.minute,
      offsetDays: r.offsetDays,
      customDay: r.customDay == null ? null : parseDayKey(r.customDay!),
      enabled: r.enabled,
      label: r.label,
    );

String reminderKindLabel(L l, String kind, [String? label]) {
  if ((label ?? '').trim().isNotEmpty) return label!.trim();
  return switch (kind) {
    'upcoming_period' => l.kindUpcoming,
    'period_start' => l.kindStart,
    'period_end_checkin' => l.kindEndCheckin,
    'daily_log' => l.kindDailyLog,
    'hydration' => l.kindHydration,
    'medication' => l.kindMedication,
    'wellness' => l.kindWellness,
    'fertile' => l.kindFertile,
    _ => l.kindCustom,
  };
}

String reminderEmoji(String kind) => switch (kind) {
      'upcoming_period' || 'period_start' => '🌸',
      'period_end_checkin' => '✅',
      'daily_log' => '📝',
      'hydration' => '💧',
      'medication' => '💊',
      'wellness' => '🧘',
      'fertile' => '🌿',
      _ => '⏰',
    };

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final reminders = ref.watch(remindersProvider).value ?? const <Reminder>[];
    final prefs = ref.watch(prefsProvider);
    String when(Reminder r) {
      final t = DateFormat.jm(l.localeName).format(DateTime(2000, 1, 1, r.hour, r.minute));
      if (r.kind == 'upcoming_period') return '${l.daysBeforeLabel(r.offsetDays ?? 0)} · $t';
      if (r.kind == 'custom' && r.customDay != null) return '${DateFormat.MMMd(l.localeName).format(parseDayKey(r.customDay!))} · $t';
      if (ReminderPlanner.dailyKinds.contains(r.kind) || r.kind == 'custom') return '${l.everyDay} · $t';
      return t;
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.remindersTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/reminders/edit'),
        icon: const Icon(Icons.add_rounded),
        label: Text(l.newReminder),
        backgroundColor: c.ink,
        foregroundColor: c.isDark ? c.onDark : Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 120), children: [
        if (reminders.isEmpty)
          EmptyState(emoji: '🔔', title: l.noReminders, body: l.remindersEmpty)
        else
          for (final r in reminders)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BloomCard(
                padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
                onTap: () => context.push('/reminders/edit?id=${r.id}'),
                child: Row(children: [
                  ExcludeSemantics(child: Text(reminderEmoji(r.kind), style: const TextStyle(fontSize: 26))),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(reminderKindLabel(l, r.kind, r.label), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
                      Text('${when(r)} · ${switch (r.delivery) { 'voice' => l.styleVoice, 'vibration' => l.styleVibration, 'silent' => l.styleSilent, _ => soundName(l, r.soundKey) }}',
                          style: context.tt.bodyMedium),
                    ]),
                  ),
                  Switch(
                    value: r.enabled,
                    onChanged: (v) => ref.read(actionsProvider).toggleReminder(r, v),
                  ),
                ]),
              ),
            ),
        const SizedBox(height: 12),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.quietHours, style: context.tt.titleMedium),
            Text(l.quietHoursHint, style: context.tt.bodyMedium),
            const SizedBox(height: 6),
            BloomSwitchTile(
              title: l.quietHours,
              value: prefs.quietStart != null,
              onChanged: (v) async {
                await ref.read(prefsProvider.notifier).set(v ? {'quiet.start': 22 * 60, 'quiet.end': 7 * 60} : {'quiet.start': '', 'quiet.end': ''});
                await ref.read(actionsProvider).reschedule();
              },
            ),
            if (prefs.quietStart != null)
              Row(children: [
                Expanded(child: _TimeButton(label: l.from, minutes: prefs.quietStart!, onPick: (m) => _setQuiet(ref, start: m))),
                const SizedBox(width: 10),
                Expanded(child: _TimeButton(label: l.to, minutes: prefs.quietEnd ?? 7 * 60, onPick: (m) => _setQuiet(ref, end: m))),
              ]),
          ]),
        ),
        const SizedBox(height: 12),
        NavTile(icon: Icons.history_rounded, title: l.notificationHistory, onTap: () => context.push('/history')),
        NavTile(icon: Icons.health_and_safety_outlined, title: l.diagnostics, onTap: () => context.push('/diagnostics')),
        NavTile(icon: Icons.lock_outline_rounded, title: l.privateMode, subtitle: prefs.explicitNotifications ? l.off : l.on, onTap: () => context.push('/settings/privacy')),
      ]),
    );
  }

  Future<void> _setQuiet(WidgetRef ref, {int? start, int? end}) async {
    await ref.read(prefsProvider.notifier).set({if (start != null) 'quiet.start': start, if (end != null) 'quiet.end': end});
    await ref.read(actionsProvider).reschedule();
  }
}

class _TimeButton extends StatelessWidget {
  const _TimeButton({required this.label, required this.minutes, required this.onPick});
  final String label;
  final int minutes;
  final ValueChanged<int> onPick;
  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final t = DateFormat.jm(l.localeName).format(DateTime(2000, 1, 1, minutes ~/ 60, minutes % 60));
    return OutlinedButton(
      onPressed: () async {
        final r = await showTimePicker(context: context, initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60));
        if (r != null) onPick(r.hour * 60 + r.minute);
      },
      child: Text('$label  $t'),
    );
  }
}
