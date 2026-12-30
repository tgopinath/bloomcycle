import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../../shared/models/models.dart';
import '../../period_tracking/presentation/log_period_sheet.dart';
import '../../voice_assistant/application/voice_controller.dart';

Future<void> showFeelingsSheet(BuildContext context, {DateTime? day}) => showBloomSheet(context, FeelingsSheet(day: day ?? today()));

/// Mood, symptoms (with optional severity), flow, lifestyle and a private note — grouped in cards (reference B).
class FeelingsSheet extends ConsumerStatefulWidget {
  const FeelingsSheet({super.key, required this.day});
  final DateTime day;
  @override
  ConsumerState<FeelingsSheet> createState() => _FeelingsSheetState();
}

class _FeelingsSheetState extends ConsumerState<FeelingsSheet> {
  DayEntry? _e;
  final _note = TextEditingController();
  String? _severityFor;

  @override
  void initState() {
    super.initState();
    ref.read(dbProvider).dayEntry(widget.day).then((e) {
      if (!mounted) return;
      setState(() {
        _e = e;
        _note.text = e.note ?? '';
      });
    });
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final e = _e!..note = _note.text;
    await ref.read(actionsProvider).saveDay(e);
    if (!mounted) return;
    final l = L.of(context);
    Navigator.pop(context);
    toast(context, l.saved, actionLabel: l.undo, onAction: () => ref.read(undoProvider.notifier).run());
  }

  Future<void> _addCustom() async {
    final l = L.of(context);
    final ctl = TextEditingController();
    final label = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.addCustomSymptom),
        content: TextField(controller: ctl, autofocus: true, maxLength: 30, decoration: InputDecoration(hintText: l.customSymptomHint)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctl.text.trim()), child: Text(l.save)),
        ],
      ),
    );
    if (label != null && label.isNotEmpty) await ref.read(dbProvider).addCustomSymptom(label);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final e = _e;
    if (e == null) return const SizedBox(height: 300, child: Center(child: CircularProgressIndicator()));
    final custom = ref.watch(customSymptomsProvider).value ?? const [];
    final customMap = {for (final s in custom) s.id: s.label};
    final symptomKeys = [...Catalog.symptoms, ...customMap.keys];
    final severe = e.symptoms.values.any((v) => v == 3);

    Widget group(String title, List<Widget> chips, {Widget? footer}) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: BloomCard(
            color: c.surface,
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Semantics(header: true, child: Text(title, style: context.tt.titleMedium)),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: chips),
              if (footer != null) ...[const SizedBox(height: 12), footer],
            ]),
          ),
        );

    String sevLabel(int? s) => switch (s) { 1 => l.mild, 2 => l.moderate, 3 => l.severe, _ => '' };

    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: .9,
        maxChildSize: .95,
        minChildSize: .5,
        builder: (ctx, scroll) => ColoredBox(
          color: c.washTop,
          child: ListView(controller: scroll, padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 14),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Semantics(header: true, child: Text(l.feelingsTitle, style: context.tt.titleLarge)),
                    Text(DateFormat.MMMMEEEEd(l.localeName).format(widget.day), style: context.tt.bodyMedium),
                  ]),
                ),
                FilledButton(style: FilledButton.styleFrom(minimumSize: const Size(88, 48)), onPressed: _save, child: Text(l.save)),
              ]),
            ),
            group(l.flow, [
              for (final f in FlowLevel.values)
                BloomChip(
                  label: flowLabel(l, f),
                  emoji: Catalog.flowEmoji[f],
                  tint: c.ringTrack,
                  selected: e.flow == f,
                  onTap: () => setState(() => e.flow = e.flow == f ? null : f),
                ),
              BloomChip(label: l.spotting, emoji: '•', selected: e.spotting, onTap: () => setState(() => e.spotting = !e.spotting)),
            ], footer: e.flow == FlowLevel.veryHeavy ? CareNote(text: l.heavyCare) : null),
            group(l.mood, [
              for (final m in Catalog.moods)
                BloomChip(
                  label: moodLabel(l, m),
                  emoji: Catalog.moodEmoji[m],
                  tint: c.mint,
                  selected: e.moods.contains(m),
                  onTap: () => setState(() => e.moods.contains(m) ? e.moods.remove(m) : e.moods.add(m)),
                ),
            ]),
            group(
              l.symptoms,
              [
                for (final s in symptomKeys)
                  BloomChip(
                    label: symptomLabel(l, s, custom: customMap),
                    emoji: Catalog.symptomEmoji[s] ?? '✳️',
                    selected: e.symptoms.containsKey(s),
                    badge: e.symptoms[s] == null ? null : sevLabel(e.symptoms[s]),
                    onTap: () => setState(() {
                      if (e.symptoms.containsKey(s)) {
                        e.symptoms.remove(s);
                        if (_severityFor == s) _severityFor = null;
                      } else {
                        e.symptoms[s] = null;
                        _severityFor = s;
                      }
                    }),
                  ),
                ActionChip(
                  avatar: Icon(Icons.add_rounded, color: c.accent),
                  label: Text(l.addCustomSymptom),
                  onPressed: _addCustom,
                  shape: const StadiumBorder(),
                ),
              ],
              footer: _severityFor == null || !e.symptoms.containsKey(_severityFor)
                  ? (severe ? CareNote(text: l.severePainCare) : null)
                  : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${symptomLabel(l, _severityFor!, custom: customMap)} · ${l.severity}', style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                      const SizedBox(height: 8),
                      Wrap(spacing: 8, children: [
                        for (final s in [1, 2, 3])
                          BloomChip(
                            label: sevLabel(s),
                            selected: e.symptoms[_severityFor] == s,
                            onTap: () => setState(() => e.symptoms[_severityFor!] = e.symptoms[_severityFor] == s ? null : s),
                          ),
                      ]),
                      if (severe) ...[const SizedBox(height: 10), CareNote(text: l.severePainCare)],
                    ]),
            ),
            group(l.lifestyle, [], footer: _Lifestyle(e: e, onChanged: () => setState(() {}))),
            BloomCard(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.notes, style: context.tt.titleMedium),
                const SizedBox(height: 4),
                Text(l.notesHint, style: context.tt.bodyMedium),
                const SizedBox(height: 10),
                TextField(controller: _note, minLines: 2, maxLines: 5, maxLength: 1000),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Lifestyle extends StatelessWidget {
  const _Lifestyle({required this.e, required this.onChanged});
  final DayEntry e;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    Widget stepper(String emoji, String label, String key, String Function(double) fmt, double step, double max) {
      final v = e.lifestyle[key];
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))),
          IconButton(
            tooltip: '−',
            onPressed: v == null || v <= 0
                ? null
                : () {
                    final n = v - step;
                    if (n <= 0) {
                      e.lifestyle.remove(key);
                    } else {
                      e.lifestyle[key] = n;
                    }
                    onChanged();
                  },
            icon: const Icon(Icons.remove_circle_outline_rounded),
          ),
          Semantics(liveRegion: true, child: SizedBox(width: 74, child: Text(v == null ? '—' : fmt(v), textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w800, color: c.ink)))),
          IconButton(
            tooltip: '+',
            onPressed: (v ?? 0) >= max
                ? null
                : () {
                    e.lifestyle[key] = (v ?? 0) + step;
                    onChanged();
                  },
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ]),
      );
    }

    Widget levels(String emoji, String label, String key) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Text(emoji, style: const TextStyle(fontSize: 20)), const SizedBox(width: 10), Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink))]),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: [
              for (final (i, t) in [(1, l.energyLow), (2, l.energyOk), (3, l.energyHigh)])
                BloomChip(
                  label: t,
                  selected: e.lifestyle[key] == i.toDouble(),
                  onTap: () {
                    if (e.lifestyle[key] == i.toDouble()) {
                      e.lifestyle.remove(key);
                    } else {
                      e.lifestyle[key] = i.toDouble();
                    }
                    onChanged();
                  },
                ),
            ]),
          ]),
        );

    return Column(children: [
      stepper('💧', l.water, 'water', (v) => l.glasses(v.round()), 1, 20),
      stepper('😴', l.sleep, 'sleep', (v) => l.hoursShort(v.toStringAsFixed(v % 1 == 0 ? 0 : 1)), .5, 16),
      stepper('🧘', l.exercise, 'exercise', (v) => l.minutes(v.round()), 10, 300),
      levels('⚡', l.energy, 'energy'),
      levels('🍽️', l.appetite, 'appetite'),
      BloomSwitchTile(
        title: '🍫  ${l.cravings}',
        value: (e.lifestyle['cravings'] ?? 0) > 0,
        onChanged: (v) {
          if (v) {
            e.lifestyle['cravings'] = 1;
          } else {
            e.lifestyle.remove('cravings');
          }
          onChanged();
        },
      ),
    ]);
  }
}
