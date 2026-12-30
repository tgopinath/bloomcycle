import 'package:bloomcycle/core/database/database.dart';
import 'package:bloomcycle/core/utilities/day.dart';
import 'package:bloomcycle/shared/models/models.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('periods rebuild derived cycle records in the same transaction', () async {
    await db.addPeriod(DateTime.utc(2026, 10, 1), end: DateTime.utc(2026, 10, 5));
    final id = await db.addPeriod(DateTime.utc(2026, 10, 31), end: DateTime.utc(2026, 11, 4));
    final cycles = await db.select(db.cycleRecords).get();
    expect(cycles.length, 2);
    expect(cycles.firstWhere((c) => c.startDay == '2026-10-01').lengthDays, 30);
    await db.deletePeriod(id);
    expect((await db.select(db.cycleRecords).get()).length, 1);
  });

  test('day entries round-trip and replace previous values', () async {
    final d = DateTime.utc(2026, 12, 1);
    await db.saveDay(DayEntry(day: d, flow: FlowLevel.heavy, moods: {'calm'}, symptoms: {'cramps': 2}, lifestyle: {'water': 4}, note: 'ok'));
    var e = await db.dayEntry(d);
    expect(e.flow, FlowLevel.heavy);
    expect(e.symptoms, {'cramps': 2});
    expect(e.lifestyle['water'], 4);
    e.symptoms.clear();
    e.spotting = true;
    await db.saveDay(e);
    e = await db.dayEntry(d);
    expect(e.symptoms, isEmpty);
    expect(e.spotting, isTrue);
  });

  test('export / import restores the same records', () async {
    await db.addPeriod(DateTime.utc(2026, 9, 3), end: DateTime.utc(2026, 9, 7));
    await db.saveDay(DayEntry(day: DateTime.utc(2026, 9, 3), flow: FlowLevel.medium));
    await db.upsertReminder(RemindersCompanion.insert(
        id: 'r', kind: 'hydration', hour: 9, minute: 0, delivery: 'sound', soundKey: 'rain', createdAt: DateTime.now().toUtc(), offsetDays: const Value(null)));
    final dump = await db.exportAll();
    await db.wipeEverything();
    expect(await db.allPeriods(), isEmpty);
    final n = await db.importAll(dump);
    expect(n, 1);
    expect((await db.allPeriods()).single.start, DateTime.utc(2026, 9, 3));
    expect((await db.dayEntry(DateTime.utc(2026, 9, 3))).flow, FlowLevel.medium);
    expect((await db.allReminders()).single.soundKey, 'rain');
  });

  test('importing a non-BloomCycle file fails safely', () async {
    expect(() => db.importAll({'hello': 1}), throwsFormatException);
  });

  test('day keys survive DST / month / leap-year arithmetic', () {
    expect(dayKey(addDays(DateTime.utc(2028, 2, 28), 1)), '2028-02-29');
    expect(dayKey(addDays(DateTime.utc(2026, 12, 31), 1)), '2027-01-01');
    expect(daysBetween(DateTime.utc(2026, 3, 1), DateTime.utc(2026, 4, 1)), 31);
  });
}
