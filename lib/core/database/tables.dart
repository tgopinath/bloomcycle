import 'package:drift/drift.dart';

// Days are 'yyyy-MM-dd' local calendar dates; instants are DateTime (stored as ISO text).

class PeriodRecords extends Table {
  TextColumn get id => text()();
  TextColumn get startDay => text()();
  TextColumn get endDay => text().nullable()();
  TextColumn get source => text().withDefault(const Constant('manual'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Derived from PeriodRecords; rebuilt in the same transaction as any period change.
class CycleRecords extends Table {
  TextColumn get id => text()();
  TextColumn get startDay => text()();
  IntColumn get lengthDays => integer().nullable()();
  IntColumn get periodDays => integer().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class CyclePredictions extends Table {
  TextColumn get id => text()();
  DateTimeColumn get generatedAt => dateTime()();
  TextColumn get startDay => text().nullable()();
  TextColumn get earliestDay => text()();
  TextColumn get latestDay => text()();
  TextColumn get confidence => text()();
  BoolColumn get isNext => boolean()();
  @override
  Set<Column> get primaryKey => {id};
}

class DailyLogs extends Table {
  TextColumn get day => text()();
  TextColumn get flow => text().nullable()(); // light | medium | heavy | very_heavy
  BoolColumn get spotting => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {day};
}

class SymptomEntries extends Table {
  TextColumn get id => text()();
  TextColumn get day => text()();
  TextColumn get symptomKey => text()();
  IntColumn get severity => integer().nullable()(); // 1 mild, 2 moderate, 3 severe
  @override
  Set<Column> get primaryKey => {id};
}

class MoodEntries extends Table {
  TextColumn get id => text()();
  TextColumn get day => text()();
  TextColumn get moodKey => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class LifestyleEntries extends Table {
  TextColumn get id => text()();
  TextColumn get day => text()();
  TextColumn get kind => text()(); // sleep | water | exercise | energy | appetite | cravings
  RealColumn get value => real()();
  @override
  Set<Column> get primaryKey => {id};
}

class PersonalNotes extends Table {
  TextColumn get id => text()();
  TextColumn get day => text()();
  TextColumn get body => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class CustomSymptoms extends Table {
  TextColumn get id => text()();
  TextColumn get label => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Reminders extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()(); // upcoming_period | period_start | period_end_checkin | daily_log | hydration | medication | wellness | custom | fertile
  IntColumn get offsetDays => integer().nullable()();
  IntColumn get hour => integer()();
  IntColumn get minute => integer()();
  TextColumn get customDay => text().nullable()();
  TextColumn get delivery => text()(); // sound | voice | vibration | silent
  TextColumn get soundKey => text()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  TextColumn get label => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// What BloomCycle asked the OS to show; turned into history once the time passes.
class ScheduledNotifications extends Table {
  IntColumn get notificationId => integer()();
  TextColumn get reminderId => text()();
  DateTimeColumn get fireAt => dateTime()();
  @override
  Set<Column> get primaryKey => {notificationId};
}

class ReminderHistory extends Table {
  TextColumn get id => text()();
  TextColumn get reminderId => text()();
  TextColumn get label => text()();
  DateTimeColumn get scheduledFor => dateTime()();
  TextColumn get action => text()(); // delivered | opened | snoozed | dismissed
  DateTimeColumn get at => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// UserPreferences + VoicePreferences + PrivacyPreferences + AccessibilityPreferences,
/// stored as namespaced keys (voice.*, privacy.*, a11y.*).
class Preferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

class SubscriptionEntitlements extends Table {
  TextColumn get productId => text()();
  BoolColumn get active => boolean()();
  TextColumn get source => text()();
  DateTimeColumn get verifiedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {productId};
}

class ConsentRecords extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  BoolColumn get granted => boolean()();
  DateTimeColumn get at => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class BackupMetadata extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get kind => text()();
  IntColumn get recordCount => integer()();
  @override
  Set<Column> get primaryKey => {id};
}
