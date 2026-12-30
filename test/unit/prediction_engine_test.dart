import 'package:bloomcycle/core/cycle/prediction_engine.dart';
import 'package:bloomcycle/core/utilities/day.dart';
import 'package:flutter_test/flutter_test.dart';

List<PeriodSpan> series(DateTime first, List<int> gaps, {int len = 5}) {
  final out = [PeriodSpan(first, addDays(first, len - 1))];
  var d = first;
  for (final g in gaps) {
    d = addDays(d, g);
    out.add(PeriodSpan(d, addDays(d, len - 1)));
  }
  return out;
}

void main() {
  final start = DateTime.utc(2026, 1, 5);

  test('regular 30-day cycles give a narrow range and good confidence', () {
    final ps = series(start, [30, 30, 31, 30, 29]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 10)));
    expect(f.cycleLength, 30);
    expect(f.confidence, Confidence.good);
    expect(f.next!.likely, addDays(ps.last.start, 30));
    expect(daysBetween(f.next!.earliest, f.next!.latest), lessThanOrEqualTo(4));
    expect(f.irregular, isFalse);
    expect(f.status, CycleStatus.upcoming);
    expect(f.daysUntilNext, 20);
  });

  test('irregular cycles widen the range', () {
    final ps = series(start, [24, 38, 27, 41, 30]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 3)));
    expect(f.irregular, isTrue);
    expect(f.confidence, Confidence.low);
    expect(daysBetween(f.next!.earliest, f.next!.latest), greaterThanOrEqualTo(14));
  });

  test('very long cycles (45+) are predicted from the person\'s own history', () {
    final ps = series(start, [52, 50, 54]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 5)));
    expect(f.cycleLength, 52);
    expect(f.unusualLength, isTrue);
  });

  test('very short cycles (under 21) are predicted from history', () {
    final ps = series(start, [18, 19, 18, 18]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 6)));
    expect(f.cycleLength, 18);
    expect(f.unusualLength, isTrue);
  });

  test('no 28-day default: "not sure" with one start gives a broad window and no single date', () {
    final f = PredictionEngine.forecast(PredictionInput(periods: [PeriodSpan(start, addDays(start, 4))], today: addDays(start, 8)));
    expect(f.cycleLength, isNull);
    expect(f.next!.likely, isNull);
    expect(f.next!.earliest, addDays(start, 21));
    expect(f.next!.latest, addDays(start, 38));
    expect(f.confidence, Confidence.learning);
  });

  test('user estimate is used until history exists', () {
    final f = PredictionEngine.forecast(PredictionInput(periods: [PeriodSpan(start)], today: addDays(start, 8), estimatedCycle: 33));
    expect(f.cycleLength, 33);
    expect(f.next!.likely, addDays(start, 33));
  });

  test('missed logs (gap > 90) are ignored for the average', () {
    final ps = series(start, [30, 120, 30]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 3)));
    expect(f.validCycles, [30, 30]);
    expect(f.allGaps, [30, 120, 30]);
  });

  test('late status, and month / leap-year transitions', () {
    final ps = series(DateTime.utc(2028, 1, 2), [29, 29]); // 2028 is a leap year
    final last = ps.last.start; // 2028-02-29
    expect(last, DateTime.utc(2028, 2, 29));
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(last, 40)));
    expect(f.status, CycleStatus.late);
    expect(f.daysLate, greaterThan(0));
  });

  test('year boundary', () {
    final ps = series(DateTime.utc(2026, 11, 3), [28, 28]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: DateTime.utc(2026, 12, 31)));
    expect(f.next!.likely, DateTime.utc(2027, 1, 26));
  });

  test('paused predictions return no estimate', () {
    final ps = series(start, [30, 30]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 3), paused: true));
    expect(f.status, CycleStatus.paused);
    expect(f.hasPrediction, isFalse);
  });

  test('fertile window only when opted in', () {
    final ps = series(start, [30, 30, 30]);
    final off = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 3)));
    expect(off.fertileStart, isNull);
    final on = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 3), fertility: true));
    expect(on.ovulation, addDays(ps.last.start, 16));
    expect(daysBetween(on.fertileStart!, on.fertileEnd!), 6);
  });

  test('on period status while an open period is recent', () {
    final f = PredictionEngine.forecast(PredictionInput(periods: [...series(start, [30]), PeriodSpan(addDays(start, 60))], today: addDays(start, 61)));
    expect(f.status, CycleStatus.onPeriod);
    expect(f.cycleDay, 2);
  });

  test('many cycles not logged: projects forward instead of months late', () {
    final ps = series(start, [30, 30, 30]);
    final f = PredictionEngine.forecast(PredictionInput(periods: ps, today: addDays(ps.last.start, 200)));
    expect(f.daysLate ?? 0, lessThan(20));
  });
}
