import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';

class CycleSettingsScreen extends ConsumerStatefulWidget {
  const CycleSettingsScreen({super.key});
  @override
  ConsumerState<CycleSettingsScreen> createState() => _CycleSettingsScreenState();
}

class _CycleSettingsScreenState extends ConsumerState<CycleSettingsScreen> {
  late final _name = TextEditingController(text: ref.read(prefsProvider).nickname);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _set(Map<String, Object?> m) async {
    await ref.read(prefsProvider.notifier).set(m);
    await ref.read(actionsProvider).reschedule();
  }

  Widget _numberPicker(L l, String title, int? value, List<int> options, String key) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: context.tt.titleMedium),
        const SizedBox(height: 8),
        SizedBox(
          height: 52,
          child: ListView(scrollDirection: Axis.horizontal, children: [
            Padding(padding: const EdgeInsets.only(right: 8), child: BloomChip(label: l.notSure, selected: value == null, onTap: () => _set({key: ''}))),
            for (final v in options) Padding(padding: const EdgeInsets.only(right: 8), child: BloomChip(label: l.daysCount(v), selected: value == v, onTap: () => _set({key: v}))),
          ]),
        ),
      ]);

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final p = ref.watch(prefsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.cycleSettings)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        BloomCard(
          child: TextField(
            controller: _name,
            maxLength: 24,
            decoration: InputDecoration(labelText: l.nickname, hintText: l.nicknameHint),
            onChanged: (v) => ref.read(prefsProvider.notifier).set({'nickname': v.trim()}),
          ),
        ),
        const SizedBox(height: 14),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _numberPicker(l, l.usualPeriodLength, p.estPeriod, [for (var v = 2; v <= 10; v++) v], 'est.period'),
            const SizedBox(height: 16),
            _numberPicker(l, l.usualCycleLength, p.estCycle, [for (var v = 18; v <= 50; v++) v], 'est.cycle'),
            const SizedBox(height: 8),
            Text(l.learningNote, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
          ]),
        ),
        const SizedBox(height: 14),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            BloomSwitchTile(title: l.pausePredictions, subtitle: l.pausePredictionsHint, value: p.paused, onChanged: (v) => _set({'paused': v})),
            if (p.paused) ...[
              Text(l.pauseReason, style: context.tt.bodyMedium),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final r in [('pregnancy', l.reasonPregnancy), ('postpartum', l.reasonPostpartum), ('hormonal', l.reasonHormonal), ('other', l.reasonOther)])
                  BloomChip(label: r.$2, selected: p.pauseReason == r.$1, onTap: () => _set({'pause.reason': p.pauseReason == r.$1 ? '' : r.$1})),
              ]),
            ],
            const Divider(height: 28),
            BloomSwitchTile(title: l.showPhases, value: p.showPhases, onChanged: (v) => _set({'phases': v})),
            const Divider(height: 28),
            BloomSwitchTile(
              title: l.fertileWindow,
              subtitle: l.fertileWindowHint,
              value: p.fertility,
              onChanged: (v) async {
                if (v) {
                  final ok = await confirmDialog(context, title: l.fertileConsentTitle, body: l.fertileConsentBody, confirm: l.iUnderstand);
                  if (!ok) return;
                }
                await ref.read(dbProvider).recordConsent('fertility_view', v);
                await _set({'fertility': v});
              },
            ),
          ]),
        ),
        const SizedBox(height: 10),
        Text(l.estimateNote, textAlign: TextAlign.center, style: TextStyle(color: c.inkSoft, fontSize: 13)),
      ]),
    );
  }
}
