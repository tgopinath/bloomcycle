import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/accessibility/scroll_registry.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/speech/voice_output.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../../voice_assistant/application/voice_controller.dart';
import '../application/insights.dart';

class InsightsScreen extends ConsumerStatefulWidget {
  const InsightsScreen({super.key});
  @override
  ConsumerState<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends ConsumerState<InsightsScreen> {
  int _months = 6;
  final _scroll = TrackedScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scroll.activate();
    final l = L.of(context);
    final c = context.bc;
    final d = ref.watch(insightsProvider(_months));
    final f = ref.watch(forecastProvider);
    final prefs = ref.watch(prefsProvider);
    final custom = {for (final s in ref.watch(customSymptomsProvider).value ?? const <CustomSymptom>[]) s.id: s.label};
    final sentences = insightSentences(l, d);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.insightsTitle),
        actions: [
          IconButton(
            tooltip: l.listen,
            icon: const Icon(Icons.volume_up_rounded),
            onPressed: () {
              final text = sentences.join(' ');
              final sensitiveOk = prefs.speakSensitive;
              VoiceOutput.instance.speak(sensitiveOk ? text : l.rDiscreet, lang: ref.read(langProvider), rate: prefs.voiceRate, voiceName: prefs.voiceName);
              if (!sensitiveOk) toast(context, l.speakSensitiveHint);
            },
          ),
        ],
      ),
      body: PageWash(
        child: ListView(controller: _scroll, padding: const EdgeInsets.fromLTRB(16, 4, 16, 120), children: [
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: 3, label: Text(l.range3)),
              ButtonSegment(value: 6, label: Text(l.range6)),
              ButtonSegment(value: 12, label: Text(l.range12)),
              ButtonSegment(value: 0, label: Text(l.rangeAll)),
            ],
            selected: {_months},
            onSelectionChanged: (s) => setState(() => _months = s.first),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _Stat(label: l.avgCycle, value: d.avgCycle == null ? '—' : l.daysCount(d.avgCycle!), color: c.mint)),
            const SizedBox(width: 10),
            Expanded(child: _Stat(label: l.avgPeriod, value: d.avgPeriod == null ? '—' : l.daysCount(d.avgPeriod!), color: c.ringTrack)),
            const SizedBox(width: 10),
            Expanded(child: _Stat(label: l.variability, value: d.variation == null ? '—' : l.variabilityValue(d.variation!), color: c.lavender)),
          ]),
          const SizedBox(height: 16),
          BloomCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final s in sentences)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(padding: const EdgeInsets.only(top: 3), child: Icon(Icons.spa_rounded, size: 16, color: c.accent)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(s, style: TextStyle(fontSize: 16, color: c.ink, height: 1.35))),
                  ]),
                ),
            ]),
          ),
          if (d.rows.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionTitle(l.recentCycles, trailing: TextButton(onPressed: () => context.push('/cycle-history'), child: Text(l.cycleHistory))),
            BloomCard(child: _CycleBars(rows: d.rows.length > 6 ? d.rows.sublist(d.rows.length - 6) : d.rows, currentDay: f.cycleDay, l: l)),
          ],
          if (d.symptomCounts.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionTitle(l.commonSymptoms),
            BloomCard(child: _counts(l, d.symptomCounts.map((k, v) => MapEntry(symptomLabel(l, k, custom: custom), v)))),
          ],
          if (d.moodCounts.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionTitle(l.moodPatterns),
            BloomCard(child: _counts(l, d.moodCounts.map((k, v) => MapEntry(moodLabel(l, k), v)))),
          ],
          if (d.energyCounts.isNotEmpty) ...[
            const SizedBox(height: 12),
            SectionTitle(l.energyPatterns),
            BloomCard(
              child: _counts(l, {
                for (final e in d.energyCounts.entries) switch (e.key) { 1 => l.energyLow, 2 => l.energyOk, _ => l.energyHigh }: e.value,
              }),
            ),
          ],
          const SizedBox(height: 16),
          Text(l.notDiagnosis, textAlign: TextAlign.center, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
          const SizedBox(height: 10),
          Center(
            child: OutlinedButton.icon(onPressed: () => context.push('/settings/data'), icon: const Icon(Icons.description_outlined), label: Text(l.healthReport)),
          ),
        ]),
      ),
    );
  }

  Widget _counts(L l, Map<String, int> m) {
    final e = m.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final top = e.take(6).toList();
    final max = top.isEmpty ? 1 : top.first.value;
    return BarList(max: max.toDouble(), items: [for (final x in top) (x.key, '${x.value}', x.value.toDouble(), '${x.key}: ${l.timesLogged(x.value)}')]);
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.color});
  final String label, value;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20), border: c.highContrast ? Border.all(color: c.outline, width: 2) : null),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c.inkSoft), maxLines: 2),
          const SizedBox(height: 6),
          FittedBox(child: Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink))),
        ]),
      ),
    );
  }
}

/// Pill bars (reference B): past cycles hatched, the current one solid.
class _CycleBars extends StatelessWidget {
  const _CycleBars({required this.rows, required this.currentDay, required this.l});
  final List<CycleRow> rows;
  final int? currentDay;
  final L l;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final values = [for (final r in rows) r.length ?? currentDay ?? 1];
    final max = values.fold<int>(1, (a, b) => a > b ? a : b).toDouble();
    final fmt = DateFormat.MMM(l.localeName);
    return SizedBox(
      height: 220,
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (var i = 0; i < rows.length; i++)
          Expanded(
            child: Semantics(
              label: rows[i].length == null ? '${l.currentCycle}: ${l.cycleDayLine(values[i])}' : l.cycleBarLabel(DateFormat.yMMMd(l.localeName).format(rows[i].period.start), values[i]),
              excludeSemantics: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: rows[i].length == null ? c.ink : c.surfaceAlt, borderRadius: BorderRadius.circular(8)),
                    child: Text('${values[i]}d', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: rows[i].length == null ? (c.isDark ? c.onDark : Colors.white) : c.inkSoft)),
                  ),
                  const SizedBox(height: 6),
                  Flexible(
                    child: FractionallySizedBox(
                      heightFactor: (values[i] / max).clamp(.15, 1),
                      child: rows[i].length == null
                          ? Container(decoration: BoxDecoration(color: c.accent.withValues(alpha: c.highContrast ? 1 : .45), borderRadius: BorderRadius.circular(40)))
                          : CustomPaint(painter: HatchPainter(c.inkSoft.withValues(alpha: .45)), child: const SizedBox.expand()),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(rows[i].length == null ? l.currentCycle : fmt.format(rows[i].period.start), style: TextStyle(fontSize: 12, color: c.inkSoft, fontWeight: FontWeight.w600), maxLines: 1),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}
