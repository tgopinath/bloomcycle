import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../app/actions.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import 'reminders_screen.dart';

class ReminderEditScreen extends ConsumerStatefulWidget {
  const ReminderEditScreen({super.key, this.id, this.kind});
  final String? id;
  final String? kind;
  @override
  ConsumerState<ReminderEditScreen> createState() => _ReminderEditScreenState();
}

class _ReminderEditScreenState extends ConsumerState<ReminderEditScreen> {
  late String _kind = widget.kind ?? 'upcoming_period';
  int _offset = 2;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);
  DateTime? _customDay;
  late String _delivery = ref.read(prefsProvider).reminderStyle;
  String _sound = 'gentle_bell';
  final _label = TextEditingController();
  bool _loaded = false;
  bool _saved = false;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  void _load(List<Reminder> all) {
    if (_loaded) return;
    _loaded = true;
    final r = all.where((x) => x.id == widget.id).firstOrNull;
    if (r == null) return;
    _kind = r.kind;
    _offset = r.offsetDays ?? 2;
    _time = TimeOfDay(hour: r.hour, minute: r.minute);
    _customDay = r.customDay == null ? null : parseDayKey(r.customDay!);
    _delivery = r.delivery;
    _sound = r.soundKey;
    _label.text = r.label ?? '';
  }

  Future<void> _save() async {
    final l = L.of(context);
    await ref.read(actionsProvider).upsertReminder(
          id: widget.id,
          kind: _kind,
          hour: _time.hour,
          minute: _time.minute,
          offsetDays: _kind == 'upcoming_period' ? _offset : null,
          customDay: _kind == 'custom' ? _customDay : null,
          delivery: _delivery,
          sound: _sound,
          label: _label.text.trim().isEmpty ? null : _label.text.trim(),
        );
    final enabled = await ReminderScheduler.instance.notificationsEnabled();
    if (!mounted) return;
    setState(() => _saved = true);
    await Future<void>.delayed(motion(context, 550));
    if (!mounted) return;
    if (enabled == false) {
      await confirmDialog(context, title: l.notifications, body: l.notifPermissionDenied, confirm: l.close, cancel: '');
      if (!mounted) return;
    } else {
      toast(context, l.reminderSaved);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final all = ref.watch(remindersProvider).value ?? const <Reminder>[];
    _load(all);
    final fertility = ref.watch(prefsProvider).fertility;
    final kinds = [
      'upcoming_period',
      'period_start',
      'period_end_checkin',
      'daily_log',
      'hydration',
      'medication',
      'wellness',
      'custom',
      if (fertility) 'fertile',
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.id == null ? l.newReminder : l.editReminder),
        actions: [
          if (widget.id != null)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () async {
                final ok = await confirmDialog(context, title: l.deleteReminderQ, body: reminderKindLabel(l, _kind, _label.text), confirm: l.delete, destructive: true);
                if (!ok) return;
                await ref.read(actionsProvider).deleteReminder(widget.id!);
                if (context.mounted) {
                  toast(context, l.reminderDeleted);
                  context.pop();
                }
              },
            ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        SectionTitle(l.reminderType),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final k in kinds) BloomChip(label: reminderKindLabel(l, k), emoji: reminderEmoji(k), selected: _kind == k, onTap: () => setState(() => _kind = k)),
        ]),
        const SizedBox(height: 16),
        SectionTitle(l.whenLabel),
        if (_kind == 'upcoming_period')
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final d in [7, 5, 3, 2, 1, 0]) BloomChip(label: l.daysBeforeLabel(d), selected: _offset == d, onTap: () => setState(() => _offset = d)),
          ]),
        if (_kind == 'custom')
          Wrap(spacing: 8, children: [
            BloomChip(label: l.everyDay, selected: _customDay == null, onTap: () => setState(() => _customDay = null)),
            BloomChip(
              label: _customDay == null ? l.onDate : DateFormat.yMMMd(l.localeName).format(_customDay!),
              emoji: '📅',
              selected: _customDay != null,
              onTap: () async {
                final d = await showDatePicker(context: context, firstDate: today(), lastDate: DateTime(today().year + 2), initialDate: _customDay ?? addDays(today(), 1));
                if (d != null) setState(() => _customDay = dayOf(d));
              },
            ),
          ]),
        if (ReminderPlanner.dailyKinds.contains(_kind)) Text(l.everyDay, style: context.tt.bodyLarge),
        const SizedBox(height: 12),
        BloomCard(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: ListTile(
            leading: Icon(Icons.schedule_rounded, color: c.accent),
            title: Text(l.timeLabel),
            trailing: Text(DateFormat.jm(l.localeName).format(DateTime(2000, 1, 1, _time.hour, _time.minute)), style: context.tt.titleMedium),
            onTap: () async {
              final t = await showTimePicker(context: context, initialTime: _time);
              if (t != null) setState(() => _time = t);
            },
          ),
        ),
        if (_kind == 'medication' || _kind == 'custom') ...[
          const SizedBox(height: 16),
          TextField(controller: _label, maxLength: 40, decoration: InputDecoration(labelText: l.labelLabel, hintText: _kind == 'medication' ? l.medicationHint : null)),
        ],
        const SizedBox(height: 16),
        SectionTitle(l.deliveryLabel),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final d in [('sound', '🔔', l.styleSound), ('voice', '🗣️', l.styleVoice), ('vibration', '📳', l.styleVibration), ('silent', '🤫', l.styleSilent)])
            BloomChip(label: d.$3, emoji: d.$2, selected: _delivery == d.$1, onTap: () => setState(() => _delivery = d.$1)),
        ]),
        if (_delivery == 'voice') ...[
          const SizedBox(height: 8),
          Text(l.nVoiceDiscreet, style: context.tt.bodyMedium),
        ],
        if (_delivery == 'sound' || _delivery == 'voice') ...[
          const SizedBox(height: 12),
          BloomCard(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: Icon(Icons.music_note_rounded, color: c.accent),
              title: Text(l.soundLabel),
              subtitle: Text(soundName(l, _sound)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () async {
                final s = await context.push<String>('/sounds?selected=$_sound');
                if (s != null) setState(() => _sound = s);
              },
            ),
          ),
        ],
        const SizedBox(height: 26),
        Row(children: [
          Expanded(
            child: FilledButton(
              onPressed: _kind == 'custom' && _customDay != null && _customDay!.isBefore(today()) ? null : _save,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                AnimatedSwitcher(
                  duration: motion(context, 250),
                  transitionBuilder: (w, a) => ScaleTransition(scale: a, child: w),
                  child: _saved ? const Icon(Icons.check_circle_rounded, key: ValueKey(1)) : const SizedBox(key: ValueKey(0)),
                ),
                if (_saved) const SizedBox(width: 8),
                Text(l.save),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }
}
