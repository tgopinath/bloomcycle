import 'package:bloomcycle/core/cycle/prediction_engine.dart';
import 'package:bloomcycle/core/notifications/reminder_planner.dart';
import 'package:bloomcycle/core/utilities/day.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final start = DateTime.utc(2026, 11, 1);
  final periods = [PeriodSpan(start, addDays(start, 4)), PeriodSpan(addDays(start, 30), addDays(start, 34)), PeriodSpan(addDays(start, 60), addDays(start, 64))];
  final now = DateTime(2026, 12, 22, 10);
  final f = PredictionEngine.forecast(PredictionInput(periods: periods, today: DateTime.utc(2026, 12, 22)));

  test('upcoming period reminder fires N days before each estimate', () {
    final plan = ReminderPlanner.plan(
      reminders: const [ReminderSpec(id: 'r1', kind: 'upcoming_period', hour: 7, minute: 0, offsetDays: 2)],
      forecast: f,
      now: now,
    );
    expect(plan, isNotEmpty);
    final first = plan.first;
    final likely = f.next!.likely!;
    expect(first.fireAt, DateTime(likely.year, likely.month, likely.day - 2, 7));
    expect(plan.length, 3);
  });

  test('rescheduling twice gives identical ids (no duplicates)', () {
    final spec = [const ReminderSpec(id: 'r1', kind: 'upcoming_period', hour: 7, minute: 0, offsetDays: 2)];
    final a = ReminderPlanner.plan(reminders: spec, forecast: f, now: now).map((p) => p.id).toList();
    final b = ReminderPlanner.plan(reminders: spec, forecast: f, now: now).map((p) => p.id).toList();
    expect(a, b);
    expect(a.toSet().length, a.length);
  });

  test('quiet hours move a reminder to the end of the window (wrapping midnight)', () {
    final t = ReminderPlanner.applyQuietHours(DateTime(2026, 12, 22, 23, 30), 22 * 60, 7 * 60);
    expect(t, DateTime(2026, 12, 23, 7, 0));
    final early = ReminderPlanner.applyQuietHours(DateTime(2026, 12, 22, 5, 0), 22 * 60, 7 * 60);
    expect(early, DateTime(2026, 12, 22, 7, 0));
    final ok = ReminderPlanner.applyQuietHours(DateTime(2026, 12, 22, 12, 0), 22 * 60, 7 * 60);
    expect(ok, DateTime(2026, 12, 22, 12, 0));
  });

  test('daily reminder schedules once as a repeating notification', () {
    final plan = ReminderPlanner.plan(
      reminders: const [ReminderSpec(id: 'w', kind: 'hydration', hour: 9, minute: 0)],
      forecast: f,
      now: now,
    );
    expect(plan.single.repeatDaily, isTrue);
    expect(plan.single.fireAt, DateTime(2026, 12, 23, 9));
  });

  test('disabled reminders and paused predictions schedule nothing for periods', () {
    final paused = PredictionEngine.forecast(PredictionInput(periods: periods, today: DateTime.utc(2026, 12, 22), paused: true));
    final plan = ReminderPlanner.plan(
      reminders: const [
        ReminderSpec(id: 'a', kind: 'upcoming_period', hour: 7, minute: 0, offsetDays: 1),
        ReminderSpec(id: 'b', kind: 'hydration', hour: 7, minute: 0, enabled: false),
      ],
      forecast: paused,
      now: now,
    );
    expect(plan, isEmpty);
  });

  test('fertile reminders need opt-in', () {
    final ff = PredictionEngine.forecast(PredictionInput(periods: periods, today: DateTime.utc(2026, 12, 22), fertility: true));
    const spec = [ReminderSpec(id: 'f', kind: 'fertile', hour: 8, minute: 0)];
    expect(ReminderPlanner.plan(reminders: spec, forecast: ff, now: now, fertility: false), isEmpty);
  });
}
