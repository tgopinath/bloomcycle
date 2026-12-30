import 'package:drift/drift.dart' show Value;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/cycle/prediction_engine.dart';
import '../core/database/database.dart';
import '../core/localization/app_localizations.dart';
import '../core/notifications/reminder_scheduler.dart';
import '../core/utilities/day.dart';
import '../shared/models/models.dart';
import 'state.dart';

enum StartResult { logged, alreadyLogged, future }

/// Strings outside a BuildContext (notifications, voice) in the app's language.
final lProvider = Provider<L>((ref) {
  final code = ref.watch(prefsProvider).locale;
  final sys = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  final lang = code == 'system' ? (['en', 'ta', 'hi'].contains(sys) ? sys : 'en') : code;
  return lookupL(Locale(lang));
});

final langProvider = Provider<String>((ref) => ref.watch(lProvider).localeName.split('_').first);

class UndoNotifier extends Notifier<UndoAction?> {
  @override
  UndoAction? build() => null;
  void offer(UndoAction a) => state = a;
  Future<bool> run() async {
    final a = state;
    if (a == null) return false;
    state = null;
    await a.run();
    return true;
  }
}

final undoProvider = NotifierProvider<UndoNotifier, UndoAction?>(UndoNotifier.new);

final actionsProvider = Provider<TrackerActions>(TrackerActions.new);

class TrackerActions {
  TrackerActions(this.ref);
  final Ref ref;
  AppDatabase get db => ref.read(dbProvider);

  Future<List<Period>> _periods() => db.allPeriods();

  /// Logs a period start. Never creates one from a prediction.
  Future<(StartResult, Period?)> startPeriod(DateTime day, {FlowLevel? flow, String source = 'manual'}) async {
    final d = dayOf(day);
    if (d.isAfter(today())) return (StartResult.future, null);
    final ps = await _periods();
    final f = ref.read(forecastProvider);
    for (final p in ps) {
      if (p.contains(d) || (p.isOpen && !d.isBefore(p.start) && daysBetween(p.start, d) < 10)) {
        return (StartResult.alreadyLogged, p);
      }
    }
    // Close an older period that was never ended, so it doesn't run into this one.
    for (final p in ps.where((p) => p.isOpen && p.start.isBefore(d))) {
      final guess = addDays(p.start, f.periodLength - 1);
      final end = guess.isBefore(d) ? guess : addDays(d, -1);
      await db.updatePeriod(p.id, p.start, end);
    }
    final id = await db.addPeriod(d, source: source);
    if (flow != null) {
      final e = await db.dayEntry(d);
      e.flow = flow;
      await db.saveDay(e);
    }
    ref.read(undoProvider.notifier).offer(UndoAction('period', () async {
      await db.deletePeriod(id);
      await afterChange();
    }));
    await afterChange();
    return (StartResult.logged, Period(id: id, start: d));
  }

  /// Ends the most recent period that started on or before [day].
  Future<bool> endPeriod(DateTime day) async {
    final d = dayOf(day);
    final ps = (await _periods()).where((p) => !p.start.isAfter(d)).toList();
    if (ps.isEmpty) return false;
    final p = ps.last;
    if (daysBetween(p.start, d) > 15) return false;
    final previous = p.end;
    await db.updatePeriod(p.id, p.start, d);
    ref.read(undoProvider.notifier).offer(UndoAction('end', () async {
      await db.updatePeriod(p.id, p.start, previous);
      await afterChange();
    }));
    await afterChange();
    return true;
  }

  Future<void> updatePeriod(String id, DateTime start, DateTime? end) async {
    await db.updatePeriod(id, dayOf(start), end == null ? null : dayOf(end));
    await afterChange();
  }

  Future<void> deletePeriod(String id) async {
    final removed = await db.deletePeriod(id);
    if (removed != null) {
      ref.read(undoProvider.notifier).offer(UndoAction('delete', () async {
        await db.restorePeriod(removed);
        await afterChange();
      }));
    }
    await afterChange();
  }

  Future<void> saveDay(DayEntry e, {bool offerUndo = true}) async {
    final before = await db.dayEntry(e.day);
    await db.saveDay(e);
    if (offerUndo) {
      ref.read(undoProvider.notifier).offer(UndoAction('day', () => db.saveDay(before)));
    }
  }

  Future<void> addSymptom(DateTime day, String key, {int? severity}) async {
    final e = await db.dayEntry(day);
    e.symptoms[key] = severity ?? e.symptoms[key];
    await saveDay(e);
  }

  Future<void> addMood(DateTime day, String key) async {
    final e = await db.dayEntry(day);
    e.moods.add(key);
    await saveDay(e);
  }

  Future<void> setFlow(DateTime day, FlowLevel flow) async {
    final e = await db.dayEntry(day);
    e.flow = flow;
    await saveDay(e);
  }

  Future<void> setSpotting(DateTime day, bool on) async {
    final e = await db.dayEntry(day);
    e.spotting = on;
    await saveDay(e);
  }

  Future<String> upsertReminder({
    String? id,
    required String kind,
    required int hour,
    required int minute,
    int? offsetDays,
    DateTime? customDay,
    String? delivery,
    String? sound,
    String? label,
    bool enabled = true,
  }) async {
    final prefs = ref.read(prefsProvider);
    final rid = id ?? newId();
    await db.upsertReminder(RemindersCompanion.insert(
      id: rid,
      kind: kind,
      offsetDays: Value(offsetDays),
      hour: hour,
      minute: minute,
      customDay: Value(customDay == null ? null : dayKey(customDay)),
      delivery: delivery ?? prefs.reminderStyle,
      soundKey: sound ?? 'gentle_bell',
      enabled: Value(enabled),
      label: Value(label),
      createdAt: DateTime.now().toUtc(),
    ));
    await ReminderScheduler.instance.requestPermission();
    await reschedule();
    return rid;
  }

  Future<void> deleteReminder(String id) async {
    await db.deleteReminder(id);
    await reschedule();
  }

  Future<void> toggleReminder(Reminder r, bool on) async {
    await db.upsertReminder(r.copyWith(enabled: on).toCompanion(true));
    await reschedule();
  }

  /// After any change that can move predictions: store them and rebuild reminders.
  Future<void> afterChange() async {
    // Let the period stream deliver the new rows before recomputing.
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await reschedule();
  }

  Future<void> reschedule() async {
    final periods = await db.allPeriods();
    final prefs = ref.read(prefsProvider);
    final f = PredictionEngine.forecast(PredictionInput(
      periods: [for (final p in periods) p.span],
      today: today(),
      estimatedCycle: prefs.estCycle,
      estimatedPeriod: prefs.estPeriod,
      paused: prefs.paused,
      fertility: prefs.fertility,
    ));
    await db.savePredictions([
      for (var i = 0; i < f.upcoming.length; i++)
        CyclePredictionsCompanion.insert(
          id: newId(),
          generatedAt: DateTime.now().toUtc(),
          startDay: Value(f.upcoming[i].likely == null ? null : dayKey(f.upcoming[i].likely!)),
          earliestDay: dayKey(f.upcoming[i].earliest),
          latestDay: dayKey(f.upcoming[i].latest),
          confidence: f.confidence.name,
          isNext: i == 0,
        ),
    ]);
    final open = periods.where((p) => p.isOpen && daysBetween(p.start, today()) < 15).lastOrNull;
    await ReminderScheduler.instance.rescheduleAll(db: db, forecast: f, prefs: prefs, l: ref.read(lProvider), openPeriodStart: open?.start);
  }
}
