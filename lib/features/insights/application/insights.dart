import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/state.dart';
import '../../../core/cycle/prediction_engine.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/models/models.dart';
import '../../voice_assistant/application/voice_controller.dart';

class CycleRow {
  const CycleRow(this.period, this.length, this.periodDays);
  final Period period;
  final int? length; // null for the current cycle
  final int? periodDays;
}

class InsightsData {
  const InsightsData({
    this.avgCycle,
    this.avgPeriod,
    this.variation,
    this.rows = const [],
    this.symptomCounts = const {},
    this.moodCounts = const {},
    this.energyCounts = const {},
    this.topSymptom,
    this.unusual = false,
  });
  final int? avgCycle, avgPeriod, variation;
  final List<CycleRow> rows; // newest last
  final Map<String, int> symptomCounts, moodCounts;
  final Map<int, int> energyCounts;
  final (String key, int k, int n)? topSymptom;
  final bool unusual;
  bool get hasCycles => avgCycle != null;
}

/// months = 0 means "all time".
final insightsProvider = Provider.family<InsightsData, int>((ref, months) {
  final periods = ref.watch(periodsProvider).value ?? const <Period>[];
  final days = ref.watch(daysProvider).value ?? const <DateTime, DayEntry>{};
  final now = ref.watch(clockProvider);
  final from = months == 0 ? DateTime.utc(1900) : DateTime.utc(now.year, now.month - months, now.day);

  final rows = <CycleRow>[];
  for (var i = 0; i < periods.length; i++) {
    final p = periods[i];
    if (p.start.isBefore(from)) continue;
    final len = i + 1 < periods.length ? daysBetween(p.start, periods[i + 1].start) : null;
    final pd = p.end == null ? null : daysBetween(p.start, p.end!) + 1;
    rows.add(CycleRow(p, len, pd));
  }
  final lens = rows.map((r) => r.length).whereType<int>().where((x) => x >= PredictionEngine.minValid && x <= PredictionEngine.maxValid).toList();
  final pds = rows.map((r) => r.periodDays).whereType<int>().toList();
  final avgC = lens.isEmpty ? null : PredictionEngine.median(lens);
  final variation = lens.length < 2 ? null : (lens.reduce((a, b) => a > b ? a : b) - lens.reduce((a, b) => a < b ? a : b));

  final sym = <String, int>{}, mood = <String, int>{}, energy = <int, int>{};
  for (final e in days.values) {
    if (e.day.isBefore(from)) continue;
    for (final s in e.symptoms.keys) {
      sym[s] = (sym[s] ?? 0) + 1;
    }
    for (final m in e.moods) {
      mood[m] = (mood[m] ?? 0) + 1;
    }
    final en = e.lifestyle['energy'];
    if (en != null) energy[en.round()] = (energy[en.round()] ?? 0) + 1;
  }

  // "You logged cramps during k of your last n periods."
  (String, int, int)? top;
  final recent = periods.length > 4 ? periods.sublist(periods.length - 4) : periods;
  if (recent.length >= 2) {
    final counts = <String, int>{};
    for (final p in recent) {
      final end = p.end ?? addDays(p.start, 6);
      final seen = <String>{};
      for (var d = p.start; !d.isAfter(end); d = addDays(d, 1)) {
        seen.addAll(days[d]?.symptoms.keys ?? const <String>[]);
      }
      for (final s in seen) {
        counts[s] = (counts[s] ?? 0) + 1;
      }
    }
    if (counts.isNotEmpty) {
      final best = counts.entries.reduce((a, b) => a.value >= b.value ? a : b);
      if (best.value >= 2) top = (best.key, best.value, recent.length);
    }
  }

  return InsightsData(
    avgCycle: avgC,
    avgPeriod: pds.isEmpty ? null : PredictionEngine.median(pds),
    variation: variation,
    rows: rows,
    symptomCounts: sym,
    moodCounts: mood,
    energyCounts: energy,
    topSymptom: top,
    unusual: lens.length >= 2 && lens.where((c) => c < 21 || c > 45).length > lens.length / 2,
  );
});

List<String> insightSentences(L l, InsightsData d) => [
      if (d.avgCycle != null) l.insightAvgCycle(d.avgCycle!),
      if (d.avgPeriod != null) l.insightAvgPeriod(d.avgPeriod!),
      if (d.variation != null && d.variation! >= 3) l.insightVaries(d.variation!),
      if (d.topSymptom != null) l.insightSymptom(symptomLabel(l, d.topSymptom!.$1).toLowerCase(), d.topSymptom!.$2, d.topSymptom!.$3),
      if (d.unusual) l.insightUnusual,
      if (!d.hasCycles) l.insightsEmpty,
    ];
