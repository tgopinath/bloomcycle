import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../shared/models/models.dart';
import '../utilities/day.dart';
import 'tables.dart';

part 'database.g.dart';

const _uuid = Uuid();
String newId() => _uuid.v4();

@DriftDatabase(tables: [
  PeriodRecords,
  CycleRecords,
  CyclePredictions,
  DailyLogs,
  SymptomEntries,
  MoodEntries,
  LifestyleEntries,
  PersonalNotes,
  CustomSymptoms,
  Reminders,
  ScheduledNotifications,
  ReminderHistory,
  Preferences,
  SubscriptionEntitlements,
  ConsentRecords,
  BackupMetadata,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        // Future versions: add `if (from < 2) { ... }` steps here; never drop user data.
        onUpgrade: (m, from, to) async {},
        beforeOpen: (details) async => customStatement('PRAGMA foreign_keys = ON'),
      );

  // ---------- Periods ----------

  Stream<List<Period>> watchPeriods() =>
      (select(periodRecords)..orderBy([(t) => OrderingTerm.asc(t.startDay)])).watch().map((rows) => rows.map(_toPeriod).toList());

  Future<List<Period>> allPeriods() async =>
      (await (select(periodRecords)..orderBy([(t) => OrderingTerm.asc(t.startDay)])).get()).map(_toPeriod).toList();

  Period _toPeriod(PeriodRecord r) =>
      Period(id: r.id, start: parseDayKey(r.startDay), end: r.endDay == null ? null : parseDayKey(r.endDay!), source: r.source);

  Future<String> addPeriod(DateTime start, {DateTime? end, String source = 'manual'}) async {
    final id = newId();
    final now = DateTime.now().toUtc();
    await transaction(() async {
      await into(periodRecords).insert(PeriodRecordsCompanion.insert(
        id: id,
        startDay: dayKey(start),
        endDay: Value(end == null ? null : dayKey(end)),
        source: Value(source),
        createdAt: now,
        updatedAt: now,
      ));
      await _rebuildCycles();
    });
    return id;
  }

  Future<void> updatePeriod(String id, DateTime start, DateTime? end) => transaction(() async {
        await (update(periodRecords)..where((t) => t.id.equals(id))).write(PeriodRecordsCompanion(
          startDay: Value(dayKey(start)),
          endDay: Value(end == null ? null : dayKey(end)),
          updatedAt: Value(DateTime.now().toUtc()),
        ));
        await _rebuildCycles();
      });

  Future<Period?> deletePeriod(String id) => transaction(() async {
        final row = await (select(periodRecords)..where((t) => t.id.equals(id))).getSingleOrNull();
        await (delete(periodRecords)..where((t) => t.id.equals(id))).go();
        await _rebuildCycles();
        return row == null ? null : _toPeriod(row);
      });

  Future<void> restorePeriod(Period p) => transaction(() async {
        final now = DateTime.now().toUtc();
        await into(periodRecords).insertOnConflictUpdate(PeriodRecordsCompanion.insert(
          id: p.id,
          startDay: dayKey(p.start),
          endDay: Value(p.end == null ? null : dayKey(p.end!)),
          source: Value(p.source),
          createdAt: now,
          updatedAt: now,
        ));
        await _rebuildCycles();
      });

  Future<void> _rebuildCycles() async {
    final ps = await allPeriods();
    await delete(cycleRecords).go();
    for (var i = 0; i < ps.length; i++) {
      await into(cycleRecords).insert(CycleRecordsCompanion.insert(
        id: ps[i].id,
        startDay: dayKey(ps[i].start),
        lengthDays: Value(i + 1 < ps.length ? daysBetween(ps[i].start, ps[i + 1].start) : null),
        periodDays: Value(ps[i].end == null ? null : daysBetween(ps[i].start, ps[i].end!) + 1),
      ));
    }
  }

  Future<void> savePredictions(List<CyclePredictionsCompanion> rows) => transaction(() async {
        await delete(cyclePredictions).go();
        for (final r in rows) {
          await into(cyclePredictions).insert(r);
        }
      });

  // ---------- Day logs ----------

  Stream<Map<DateTime, DayEntry>> watchDays() {
    final tables = <TableInfo>{dailyLogs, symptomEntries, moodEntries, lifestyleEntries, personalNotes};
    return tableUpdates(TableUpdateQuery.allOf([for (final t in tables) TableUpdateQuery.onTable(t)]))
        .asyncMap((_) => allDays())
        .asBroadcastStream()
        .startWithFuture(allDays());
  }

  Future<Map<DateTime, DayEntry>> allDays() async {
    final out = <DateTime, DayEntry>{};
    DayEntry e(String k) => out.putIfAbsent(parseDayKey(k), () => DayEntry(day: parseDayKey(k)));
    for (final r in await select(dailyLogs).get()) {
      e(r.day)
        ..flow = flowFromKey(r.flow)
        ..spotting = r.spotting;
    }
    for (final r in await select(symptomEntries).get()) {
      e(r.day).symptoms[r.symptomKey] = r.severity;
    }
    for (final r in await select(moodEntries).get()) {
      e(r.day).moods.add(r.moodKey);
    }
    for (final r in await select(lifestyleEntries).get()) {
      e(r.day).lifestyle[r.kind] = r.value;
    }
    for (final r in await select(personalNotes).get()) {
      e(r.day).note = r.body;
    }
    return out;
  }

  Future<void> saveDay(DayEntry d) => transaction(() async {
        final k = dayKey(d.day);
        await (delete(dailyLogs)..where((t) => t.day.equals(k))).go();
        await (delete(symptomEntries)..where((t) => t.day.equals(k))).go();
        await (delete(moodEntries)..where((t) => t.day.equals(k))).go();
        await (delete(lifestyleEntries)..where((t) => t.day.equals(k))).go();
        await (delete(personalNotes)..where((t) => t.day.equals(k))).go();
        if (d.flow != null || d.spotting) {
          await into(dailyLogs).insert(DailyLogsCompanion.insert(
            day: k,
            flow: Value(d.flow == null ? null : flowKey(d.flow!)),
            spotting: Value(d.spotting),
            updatedAt: DateTime.now().toUtc(),
          ));
        }
        for (final s in d.symptoms.entries) {
          await into(symptomEntries).insert(SymptomEntriesCompanion.insert(id: newId(), day: k, symptomKey: s.key, severity: Value(s.value)));
        }
        for (final m in d.moods) {
          await into(moodEntries).insert(MoodEntriesCompanion.insert(id: newId(), day: k, moodKey: m));
        }
        for (final l in d.lifestyle.entries) {
          await into(lifestyleEntries).insert(LifestyleEntriesCompanion.insert(id: newId(), day: k, kind: l.key, value: l.value));
        }
        if (d.note != null && d.note!.trim().isNotEmpty) {
          await into(personalNotes).insert(PersonalNotesCompanion.insert(id: newId(), day: k, body: d.note!.trim()));
        }
      });

  Future<DayEntry> dayEntry(DateTime day) async => (await allDays())[dayOf(day)]?.copy() ?? DayEntry(day: dayOf(day));

  Stream<List<CustomSymptom>> watchCustomSymptoms() => select(customSymptoms).watch();
  Future<void> addCustomSymptom(String label) => into(customSymptoms).insert(CustomSymptomsCompanion.insert(id: 'custom:${newId()}', label: label));
  Future<void> deleteCustomSymptom(String id) => (delete(customSymptoms)..where((t) => t.id.equals(id))).go();

  // ---------- Reminders ----------

  Stream<List<Reminder>> watchReminders() => (select(reminders)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).watch();
  Future<List<Reminder>> allReminders() => select(reminders).get();
  Future<void> upsertReminder(RemindersCompanion r) => into(reminders).insertOnConflictUpdate(r);
  Future<void> deleteReminder(String id) => transaction(() async {
        await (delete(reminders)..where((t) => t.id.equals(id))).go();
        await (delete(scheduledNotifications)..where((t) => t.reminderId.equals(id))).go();
      });

  Stream<List<ReminderHistoryData>> watchHistory() =>
      (select(reminderHistory)..orderBy([(t) => OrderingTerm.desc(t.at)])..limit(200)).watch();
  Future<void> addHistory(String reminderId, String label, DateTime scheduledFor, String action) => into(reminderHistory).insert(
      ReminderHistoryCompanion.insert(id: newId(), reminderId: reminderId, label: label, scheduledFor: scheduledFor.toUtc(), action: action, at: DateTime.now().toUtc()));

  // ---------- Preferences & consent ----------

  Future<Map<String, String>> allPrefs() async => {for (final r in await select(preferences).get()) r.key: r.value};
  Future<void> setPrefs(Map<String, String> values) => batch((b) {
        for (final e in values.entries) {
          b.insert(preferences, PreferencesCompanion.insert(key: e.key, value: e.value), mode: InsertMode.insertOrReplace);
        }
      });

  Future<void> recordConsent(String kind, bool granted) =>
      into(consentRecords).insert(ConsentRecordsCompanion.insert(id: newId(), kind: kind, granted: granted, at: DateTime.now().toUtc()));
  Stream<List<ConsentRecord>> watchConsents() => (select(consentRecords)..orderBy([(t) => OrderingTerm.desc(t.at)])).watch();

  // ---------- Export / delete ----------

  Future<Map<String, dynamic>> exportAll() async => {
        'format': 'bloomcycle-backup',
        'version': 1,
        'exportedAt': DateTime.now().toUtc().toIso8601String(),
        'periods': [for (final r in await select(periodRecords).get()) r.toJson()],
        'dailyLogs': [for (final r in await select(dailyLogs).get()) r.toJson()],
        'symptoms': [for (final r in await select(symptomEntries).get()) r.toJson()],
        'moods': [for (final r in await select(moodEntries).get()) r.toJson()],
        'lifestyle': [for (final r in await select(lifestyleEntries).get()) r.toJson()],
        'notes': [for (final r in await select(personalNotes).get()) r.toJson()],
        'customSymptoms': [for (final r in await select(customSymptoms).get()) r.toJson()],
        'reminders': [for (final r in await select(reminders).get()) r.toJson()],
        'preferences': [for (final r in await select(preferences).get()) r.toJson()],
      };

  Future<int> importAll(Map<String, dynamic> j) async {
    if (j['format'] != 'bloomcycle-backup') throw const FormatException('Not a BloomCycle backup');
    var count = 0;
    await transaction(() async {
      await wipeHealthData();
      List<Map<String, dynamic>> rows(String k) => ((j[k] as List?) ?? const []).cast<Map<String, dynamic>>();
      for (final r in rows('periods')) {
        await into(periodRecords).insert(PeriodRecord.fromJson(r));
        count++;
      }
      for (final r in rows('dailyLogs')) {
        await into(dailyLogs).insert(DailyLog.fromJson(r));
      }
      for (final r in rows('symptoms')) {
        await into(symptomEntries).insert(SymptomEntry.fromJson(r));
      }
      for (final r in rows('moods')) {
        await into(moodEntries).insert(MoodEntry.fromJson(r));
      }
      for (final r in rows('lifestyle')) {
        await into(lifestyleEntries).insert(LifestyleEntry.fromJson(r));
      }
      for (final r in rows('notes')) {
        await into(personalNotes).insert(PersonalNote.fromJson(r));
      }
      for (final r in rows('customSymptoms')) {
        await into(customSymptoms).insert(CustomSymptom.fromJson(r));
      }
      for (final r in rows('reminders')) {
        await into(reminders).insertOnConflictUpdate(Reminder.fromJson(r));
      }
      for (final r in rows('preferences')) {
        await into(preferences).insertOnConflictUpdate(Preference.fromJson(r));
      }
      await _rebuildCycles();
    });
    return count;
  }

  Future<void> wipeHealthData() => transaction(() async {
        for (final t in <TableInfo>[periodRecords, cycleRecords, cyclePredictions, dailyLogs, symptomEntries, moodEntries, lifestyleEntries, personalNotes, customSymptoms]) {
          await delete(t).go();
        }
      });

  /// Erases every table (health data, reminders, history, preferences, consents) and compacts the file.
  Future<void> wipeEverything() async {
    await transaction(() async {
      for (final t in allTables) {
        await delete(t).go();
      }
    });
    await customStatement('VACUUM');
  }

  Future<void> recordBackup(String kind, int count) =>
      into(backupMetadata).insert(BackupMetadataCompanion.insert(id: newId(), createdAt: DateTime.now().toUtc(), kind: kind, recordCount: count));
}

extension<T> on Stream<T> {
  Stream<T> startWithFuture(Future<T> first) async* {
    yield await first;
    yield* this;
  }
}

/// Opens the encrypted database. The 256-bit key lives in Keychain / Android Keystore.
class DatabaseOpener {
  static const _keyName = 'bc.db.key';
  static const storage = FlutterSecureStorage(
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
  );

  static Future<File> file() async {
    final dir = await getApplicationSupportDirectory();
    return File(p.join(dir.path, 'bloomcycle.db'));
  }

  static Future<String> _key() async {
    var k = await storage.read(key: _keyName);
    if (k == null) {
      final r = Random.secure();
      k = List.generate(32, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
      await storage.write(key: _keyName, value: k);
    }
    return k;
  }

  static Future<AppDatabase> open() async {
    final f = await file();
    final key = await _key();
    return AppDatabase(NativeDatabase.createInBackground(
      f,
      setup: (db) {
        db.execute("PRAGMA hexkey = '$key'");
        // Fails loudly if the key is wrong or the encrypted SQLite build was not loaded.
        db.select('SELECT count(*) FROM sqlite_master');
        final v = db.select("SELECT sqlite3mc_version() AS v");
        assert(v.isNotEmpty);
      },
    ));
  }

  /// Deletes the database file and its key. Used by "Delete all my data".
  static Future<void> destroy(AppDatabase db) async {
    await db.close();
    final f = await file();
    for (final suffix in ['', '-wal', '-shm', '-journal']) {
      final x = File('${f.path}$suffix');
      if (await x.exists()) await x.delete();
    }
    await storage.delete(key: _keyName);
  }
}

String prettyJson(Object o) => const JsonEncoder.withIndent('  ').convert(o);
