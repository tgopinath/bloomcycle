import 'dart:math' as math;

import '../utilities/day.dart';

/// A recorded period: start day and optional end day (inclusive).
class PeriodSpan {
  const PeriodSpan(this.start, [this.end]);
  final DateTime start;
  final DateTime? end;
  int? get length => end == null ? null : daysBetween(start, end!) + 1;
}

enum Confidence { learning, low, medium, good }

enum CycleStatus { noData, upcoming, due, late, onPeriod, paused }

enum Phase { menstrual, follicular, ovulation, luteal }

class FutureWindow {
  const FutureWindow({required this.earliest, required this.latest, this.likely});
  final DateTime earliest;
  final DateTime latest;

  /// Null when we only know a broad window (no single "likely" day).
  final DateTime? likely;
}

class CycleForecast {
  const CycleForecast({
    required this.status,
    required this.confidence,
    this.next,
    this.upcoming = const [],
    this.cycleLength,
    this.periodLength = 5,
    this.cycleDay,
    this.daysUntilNext,
    this.daysLate,
    this.phase,
    this.fertileStart,
    this.fertileEnd,
    this.ovulation,
    this.irregular = false,
    this.validCycles = const [],
    this.allGaps = const [],
    this.unusualLength = false,
  });

  final CycleStatus status;
  final Confidence confidence;
  final FutureWindow? next;
  final List<FutureWindow> upcoming;

  /// Centre cycle length (median), null when unknown.
  final int? cycleLength;
  final int periodLength;

  /// 1-based day of the current cycle, null with no recorded period.
  final int? cycleDay;
  final int? daysUntilNext;
  final int? daysLate;
  final Phase? phase;
  final DateTime? fertileStart;
  final DateTime? fertileEnd;
  final DateTime? ovulation;
  final bool irregular;

  /// Cycle lengths used for the estimate (15–90 days), oldest first.
  final List<int> validCycles;

  /// Every gap between recorded starts, oldest first.
  final List<int> allGaps;

  /// Recent cycles mostly shorter than 21 or longer than 45 days.
  final bool unusualLength;

  bool get hasPrediction => next != null;
}

class PredictionInput {
  const PredictionInput({
    required this.periods,
    required this.today,
    this.estimatedCycle,
    this.estimatedPeriod,
    this.paused = false,
    this.fertility = false,
    this.lastStartHint,
  });

  final List<PeriodSpan> periods;
  final DateTime today;
  final int? estimatedCycle; // null = "I'm not sure"
  final int? estimatedPeriod;
  final bool paused;
  final bool fertility;

  /// From onboarding, used only when no period is recorded.
  final DateTime? lastStartHint;
}

/// Transparent, offline, explainable cycle estimates.
/// See docs/ARCHITECTURE.md "Cycle prediction engine" for the rules.
class PredictionEngine {
  static const minValid = 15;
  static const maxValid = 90;
  static const window = 6;

  static int median(List<int> xs) {
    final s = [...xs]..sort();
    final m = s.length ~/ 2;
    return s.length.isOdd ? s[m] : ((s[m - 1] + s[m]) / 2).round();
  }

  static CycleForecast forecast(PredictionInput input) {
    final now = dayOf(input.today);
    final periods = [...input.periods]..sort((a, b) => a.start.compareTo(b.start));

    final gaps = <int>[];
    for (var i = 1; i < periods.length; i++) {
      gaps.add(daysBetween(periods[i - 1].start, periods[i].start));
    }
    final valid = gaps.where((g) => g >= minValid && g <= maxValid).toList();
    final recent = valid.length > window ? valid.sublist(valid.length - window) : valid;

    final durations = periods.map((p) => p.length).whereType<int>().where((d) => d >= 1 && d <= 15).toList();
    final periodLength = durations.isNotEmpty
        ? median(durations.length > window ? durations.sublist(durations.length - window) : durations)
        : (input.estimatedPeriod ?? 5);

    final lastStart = periods.isNotEmpty ? dayOf(periods.last.start) : (input.lastStartHint == null ? null : dayOf(input.lastStartHint!));
    final lastEnd = periods.isNotEmpty ? periods.last.end : null;

    if (lastStart == null) {
      return CycleForecast(
        status: input.paused ? CycleStatus.paused : CycleStatus.noData,
        confidence: Confidence.learning,
        periodLength: periodLength,
        allGaps: gaps,
      );
    }

    final cycleDay = daysBetween(lastStart, now) + 1;
    final onPeriod = periods.isNotEmpty &&
        cycleDay >= 1 &&
        (lastEnd == null ? cycleDay <= math.max(periodLength, 1) + 2 : !now.isAfter(dayOf(lastEnd)));

    if (input.paused) {
      return CycleForecast(
        status: CycleStatus.paused,
        confidence: Confidence.learning,
        periodLength: periodLength,
        cycleDay: cycleDay,
        validCycles: valid,
        allGaps: gaps,
      );
    }

    int? centre;
    late int half;
    Confidence confidence;
    var irregular = false;
    int broadLo = 0, broadHi = 0;
    var broad = false;

    if (recent.isNotEmpty) {
      centre = median(recent);
      final spreadRaw = recent.map((c) => (c - centre!).abs()).reduce(math.max);
      final int spread = spreadRaw.clamp(1, 10);
      final minC = recent.reduce(math.min), maxC = recent.reduce(math.max);
      irregular = recent.length >= 2 && maxC - minC >= 8;
      if (recent.length == 1) {
        half = 5;
        confidence = Confidence.low;
      } else if (irregular) {
        half = spread + 2;
        confidence = Confidence.low;
      } else if (recent.length >= 4) {
        half = math.max(1, (spread / 2).ceil());
        confidence = Confidence.good;
      } else {
        half = math.max(2, spread);
        confidence = Confidence.medium;
      }
    } else if (input.estimatedCycle != null) {
      centre = input.estimatedCycle!.clamp(minValid, maxValid).toInt();
      half = 4;
      confidence = Confidence.learning;
    } else {
      // "I'm not sure" and no history: no single date, just a broad window.
      broad = true;
      broadLo = 21;
      broadHi = 38;
      half = 0;
      confidence = Confidence.learning;
    }

    FutureWindow windowFor(int k) {
      if (broad) {
        return FutureWindow(earliest: addDays(lastStart, broadLo * k), latest: addDays(lastStart, broadHi * k));
      }
      final likely = addDays(lastStart, centre! * k);
      // Uncertainty grows for cycles further ahead.
      final int h = half + (k - 1) * math.max(1, half ~/ 2);
      return FutureWindow(earliest: addDays(likely, -h), latest: addDays(likely, h), likely: likely);
    }

    var next = windowFor(1);
    final upcoming = <FutureWindow>[];
    // If the next window started long ago because nothing was logged for several cycles,
    // project from the most plausible later cycle instead of telling the person they are months late.
    var k = 1;
    if (!broad) {
      while (daysBetween(windowFor(k).latest, now) > centre! ~/ 2 && k < 12) {
        k++;
      }
      next = windowFor(k);
    }
    for (var i = k; i < k + 6; i++) {
      upcoming.add(windowFor(i));
    }

    CycleStatus status;
    int? daysUntil;
    int? daysLate;
    if (onPeriod) {
      status = CycleStatus.onPeriod;
    } else if (now.isAfter(next.latest)) {
      status = CycleStatus.late;
      daysLate = daysBetween(next.latest, now);
    } else if (!now.isBefore(next.earliest)) {
      status = CycleStatus.due;
      daysUntil = next.likely == null ? 0 : daysBetween(now, next.likely!);
    } else {
      status = CycleStatus.upcoming;
      daysUntil = daysBetween(now, next.likely ?? next.earliest);
    }

    Phase? phase;
    DateTime? ovulation, fStart, fEnd;
    final effectiveCycle = centre;
    if (effectiveCycle != null) {
      final ovDay = effectiveCycle - 14; // 1-based cycle day of estimated ovulation
      final cd = ((cycleDay - 1) % effectiveCycle) + 1;
      if (onPeriod || cd <= periodLength) {
        phase = Phase.menstrual;
      } else if (cd < ovDay - 1) {
        phase = Phase.follicular;
      } else if (cd <= ovDay + 1) {
        phase = Phase.ovulation;
      } else {
        phase = Phase.luteal;
      }
      if (input.fertility && next.likely != null) {
        ovulation = addDays(next.likely!, -14);
        // If this cycle's window is already behind us, keep it (useful in the calendar).
        fStart = addDays(ovulation, -5);
        fEnd = addDays(ovulation, 1);
      }
    } else if (onPeriod) {
      phase = Phase.menstrual;
    }

    final unusual = recent.length >= 2 && recent.where((c) => c < 21 || c > 45).length > recent.length / 2;

    return CycleForecast(
      status: status,
      confidence: confidence,
      next: next,
      upcoming: upcoming,
      cycleLength: centre,
      periodLength: periodLength,
      cycleDay: cycleDay,
      daysUntilNext: daysUntil,
      daysLate: daysLate,
      phase: phase,
      fertileStart: fStart,
      fertileEnd: fEnd,
      ovulation: ovulation,
      irregular: irregular,
      validCycles: valid,
      allGaps: gaps,
      unusualLength: unusual,
    );
  }

  /// Days predicted as "period" in the next window(s), for the calendar. Never recorded data.
  static Set<DateTime> predictedPeriodDays(CycleForecast f, {int windows = 3}) {
    final out = <DateTime>{};
    for (final w in f.upcoming.take(windows)) {
      if (w.likely == null) continue;
      for (var i = 0; i < f.periodLength; i++) {
        out.add(addDays(w.likely!, i));
      }
    }
    return out;
  }
}
