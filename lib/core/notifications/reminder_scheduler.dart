import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../app/state.dart';
import '../cycle/prediction_engine.dart';
import '../database/database.dart';
import '../localization/app_localizations.dart';
import '../utilities/day.dart';
import 'reminder_planner.dart';

const soundKeys = [
  'gentle_bell',
  'flower_chime',
  'morning_birds',
  'soft_piano',
  'water_drops',
  'rain',
  'ocean_waves',
  'bamboo_chime',
  'garden_breeze',
  'calm_melody',
  'standard_alert',
];

String soundName(L l, String key) => switch (key) {
      'gentle_bell' => l.sndGentleBell,
      'flower_chime' => l.sndFlowerChime,
      'morning_birds' => l.sndMorningBirds,
      'soft_piano' => l.sndSoftPiano,
      'water_drops' => l.sndWaterDrops,
      'rain' => l.sndRain,
      'ocean_waves' => l.sndOceanWaves,
      'bamboo_chime' => l.sndBambooChime,
      'garden_breeze' => l.sndGardenBreeze,
      'calm_melody' => l.sndCalmMelody,
      _ => l.sndStandardAlert,
    };

String channelFor(String delivery, String sound) => switch (delivery) {
      'vibration' => 'bc_vibrate',
      'silent' => 'bc_silent',
      _ => 'bc_$sound',
    };

/// Snooze runs in a background isolate when the app is closed.
@pragma('vm:entry-point')
void notificationBackgroundHandler(NotificationResponse r) async {
  if (r.actionId != 'snooze' || r.payload == null) return;
  WidgetsFlutterBindingCompat.ensure();
  final s = ReminderScheduler.instance;
  await s.initPlugin(requestPermission: false);
  await s.snooze(r.payload!);
}

class WidgetsFlutterBindingCompat {
  static void ensure() => DartPluginRegistrant.ensureInitialized();
}

class ReminderScheduler {
  ReminderScheduler._();
  static final instance = ReminderScheduler._();

  final plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;
  String timeZone = 'UTC';
  void Function(NotificationResponse)? onTap;

  Future<void> initPlugin({bool requestPermission = false}) async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    try {
      timeZone = (await FlutterTimezone.getLocalTimezone()).identifier;
      tz.setLocalLocation(tz.getLocation(timeZone));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
      timeZone = 'UTC';
    }
    final l = lookupL(PlatformDispatcher.instance.locale.languageCode == 'ta'
        ? const Locale('ta')
        : PlatformDispatcher.instance.locale.languageCode == 'hi'
            ? const Locale('hi')
            : const Locale('en'));
    await plugin.initialize(
      settings: InitializationSettings(
        android: const AndroidInitializationSettings('@drawable/ic_stat_bloom'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: requestPermission,
          requestSoundPermission: requestPermission,
          requestBadgePermission: false,
          notificationCategories: [
            DarwinNotificationCategory('bc_reminder', actions: [
              DarwinNotificationAction.plain('snooze', l.snooze),
              DarwinNotificationAction.plain('dismiss', l.dismiss, options: {DarwinNotificationActionOption.destructive}),
            ]),
          ],
        ),
      ),
      onDidReceiveNotificationResponse: (r) {
        if (r.actionId == 'snooze' && r.payload != null) {
          snooze(r.payload!);
        }
        onTap?.call(r);
      },
      onDidReceiveBackgroundNotificationResponse: notificationBackgroundHandler,
    );
    _ready = true;
  }

  Future<void> createChannels(L l) async {
    final android = plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    for (final s in soundKeys) {
      await android.createNotificationChannel(AndroidNotificationChannel(
        'bc_$s',
        l.channelName(soundName(l, s)),
        importance: Importance.high,
        sound: RawResourceAndroidNotificationSound('bc_$s'),
        playSound: true,
      ));
    }
    await android.createNotificationChannel(AndroidNotificationChannel('bc_vibrate', l.styleVibration,
        importance: Importance.high, playSound: false, enableVibration: true));
    await android.createNotificationChannel(AndroidNotificationChannel('bc_silent', l.styleSilent,
        importance: Importance.low, playSound: false, enableVibration: false));
  }

  /// Asks for notification permission (only when the user saves a reminder).
  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      final a = plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      return await a?.requestNotificationsPermission() ?? false;
    }
    final i = plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    return await i?.requestPermissions(alert: true, sound: true) ?? false;
  }

  Future<bool?> notificationsEnabled() async {
    if (Platform.isAndroid) {
      return plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.areNotificationsEnabled();
    }
    final p = await plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.checkPermissions();
    return p?.isEnabled;
  }

  Future<bool?> canExact() async => Platform.isAndroid
      ? plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.canScheduleExactNotifications()
      : true;

  Future<void> requestExact() async =>
      plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestExactAlarmsPermission();

  Future<int> pendingCount() async => (await plugin.pendingNotificationRequests()).length;

  Future<bool> timeZoneChanged() async {
    try {
      final now = (await FlutterTimezone.getLocalTimezone()).identifier;
      if (now != timeZone) {
        timeZone = now;
        tz.setLocalLocation(tz.getLocation(now));
        return true;
      }
    } catch (_) {}
    return false;
  }

  NotificationDetails _details(L l, String channel, String delivery, {bool sensitive = true}) => NotificationDetails(
        android: AndroidNotificationDetails(
          channel,
          channel,
          importance: delivery == 'silent' ? Importance.low : Importance.high,
          priority: delivery == 'silent' ? Priority.low : Priority.high,
          icon: '@drawable/ic_stat_bloom',
          color: const Color(0xFF8A3FBF),
          category: AndroidNotificationCategory.reminder,
          visibility: sensitive ? NotificationVisibility.private : NotificationVisibility.public,
          actions: [
            AndroidNotificationAction('snooze', l.snooze, showsUserInterface: false, cancelNotification: true),
            AndroidNotificationAction('dismiss', l.dismiss, cancelNotification: true),
          ],
        ),
        iOS: DarwinNotificationDetails(
          categoryIdentifier: 'bc_reminder',
          presentSound: delivery == 'sound' || delivery == 'voice',
          sound: delivery == 'sound' || delivery == 'voice' ? 'bc_${channel.replaceFirst('bc_', '')}.wav' : null,
          interruptionLevel: delivery == 'silent' ? InterruptionLevel.passive : InterruptionLevel.active,
        ),
      );

  (String title, String? body, String speak, bool sensitive) _text(L l, Prefs prefs, Reminder r, PlannedNotification p) {
    final explicit = prefs.explicitNotifications;
    switch (r.kind) {
      case 'hydration':
        return (l.nHydration, null, l.nHydration, false);
      case 'daily_log':
        return (l.nDailyLog, null, l.nDailyLog, false);
      case 'wellness':
        return (l.nWellness, null, l.nWellness, false);
    }
    if (!explicit) return (l.nDiscreet, null, l.nVoiceDiscreet, true);
    final label = (r.label ?? '').trim();
    final text = switch (r.kind) {
      'upcoming_period' || 'period_start' => l.nUpcomingExplicit(p.daysBefore ?? 0),
      'period_end_checkin' => l.nEndCheckin,
      'fertile' => l.nFertileExplicit,
      _ => label.isEmpty ? l.nDiscreet : label,
    };
    return (text, null, text, true);
  }

  /// Rebuilds every pending BloomCycle notification from scratch. Safe to call often.
  Future<void> rescheduleAll({
    required AppDatabase db,
    required CycleForecast forecast,
    required Prefs prefs,
    required L l,
    DateTime? openPeriodStart,
  }) async {
    if (!_ready) return;
    final now = DateTime.now();
    final reminders = await db.allReminders();
    final byId = {for (final r in reminders) r.id: r};

    // 1. Anything scheduled earlier whose time has passed becomes history.
    final old = await db.select(db.scheduledNotifications).get();
    for (final s in old) {
      if (s.fireAt.toLocal().isBefore(now)) {
        final r = byId[s.reminderId];
        await db.addHistory(s.reminderId, r == null ? '' : r.kind, s.fireAt, 'delivered');
      }
    }
    await db.delete(db.scheduledNotifications).go();
    await plugin.cancelAllPendingNotifications();

    final plan = ReminderPlanner.plan(
      reminders: [
        for (final r in reminders)
          ReminderSpec(
            id: r.id,
            kind: r.kind,
            hour: r.hour,
            minute: r.minute,
            offsetDays: r.offsetDays,
            customDay: r.customDay == null ? null : parseDayKey(r.customDay!),
            enabled: r.enabled,
            label: r.label,
          ),
      ],
      forecast: forecast,
      now: now,
      openPeriodStart: openPeriodStart,
      quietStart: prefs.quietStart,
      quietEnd: prefs.quietEnd,
      fertility: prefs.fertility,
    );
    if (plan.isEmpty) return;
    final exact = await canExact() ?? false;
    for (final p in plan) {
      final r = byId[p.reminderId]!;
      final (title, body, speak, sensitive) = _text(l, prefs, r, p);
      final channel = channelFor(r.delivery, r.soundKey);
      final payload = jsonEncode({'r': r.id, 'k': r.kind, 'ch': channel, 'd': r.delivery, 't': title, 'b': body, 's': speak});
      try {
        await plugin.zonedSchedule(
          id: p.id,
          scheduledDate: tz.TZDateTime.from(p.fireAt, tz.local),
          notificationDetails: _details(l, channel, r.delivery, sensitive: sensitive),
          androidScheduleMode: exact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle,
          title: title,
          body: body,
          payload: payload,
          matchDateTimeComponents: p.repeatDaily ? DateTimeComponents.time : null,
        );
        await db.into(db.scheduledNotifications).insertOnConflictUpdate(ScheduledNotificationsCompanion.insert(
              notificationId: Value(p.id),
              reminderId: r.id,
              fireAt: p.fireAt.toUtc(),
            ));
      } catch (e) {
        debugPrint('BloomCycle: could not schedule ${p.id}: $e');
      }
    }
  }

  Future<void> snooze(String payload) async {
    final j = jsonDecode(payload) as Map<String, dynamic>;
    final l = lookupL(const Locale('en'));
    final when = tz.TZDateTime.now(tz.local).add(const Duration(hours: 1));
    await plugin.zonedSchedule(
      id: ReminderPlanner.stableId('snooze|${j['r']}|${when.millisecondsSinceEpoch ~/ 60000}'),
      scheduledDate: when,
      notificationDetails: _details(l, j['ch'] as String, j['d'] as String? ?? 'sound'),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      title: j['t'] as String?,
      body: j['b'] as String?,
      payload: payload,
    );
  }

  Future<void> showTest(L l, Prefs prefs, String delivery, String sound) async {
    await plugin.show(
      id: 1,
      title: prefs.explicitNotifications ? l.nTestBody : l.nDiscreet,
      body: prefs.explicitNotifications ? null : l.nTestBody,
      notificationDetails: _details(l, channelFor(delivery, sound), delivery, sensitive: false),
      payload: jsonEncode({'r': 'test', 'k': 'test', 'ch': channelFor(delivery, sound), 'd': delivery, 't': l.nDiscreet, 's': l.nVoiceDiscreet}),
    );
  }

  Future<void> cancelEverything() async {
    if (_ready) await plugin.cancelAll();
  }

  Future<NotificationAppLaunchDetails?> launchDetails() => plugin.getNotificationAppLaunchDetails();

  static String formatDay(DateTime d) => dayKey(d);
}
