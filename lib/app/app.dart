import 'dart:convert';

import 'package:flutter_localizations/flutter_localizations.dart' hide GlobalMaterialLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quick_actions/quick_actions.dart';

import '../core/localization/app_localizations.dart';
import '../core/notifications/reminder_scheduler.dart';
import '../core/security/app_lock.dart';
import '../core/speech/voice_output.dart';
import '../core/theme/tokens.dart';
import '../features/privacy/presentation/lock_screen.dart';
import '../features/voice_assistant/presentation/voice_sheet.dart';
import '../features/period_tracking/presentation/log_period_sheet.dart';
import '../shared/components/components.dart';
import 'actions.dart';
import 'router.dart';
import 'state.dart';

class LockNotifier extends Notifier<bool> {
  @override
  bool build() => ref.read(prefsProvider).lockMode != 'none';
  void lock() => state = true;
  void unlock() => state = false;
}

final lockProvider = NotifierProvider<LockNotifier, bool>(LockNotifier.new);

class BloomCycleApp extends ConsumerStatefulWidget {
  const BloomCycleApp({super.key});
  @override
  ConsumerState<BloomCycleApp> createState() => _BloomCycleAppState();
}

class _BloomCycleAppState extends ConsumerState<BloomCycleApp> with WidgetsBindingObserver {
  late final GoRouter _router = buildRouter(ref);
  DateTime? _backgroundedAt;
  bool _cover = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startup());
  }

  Future<void> _startup() async {
    final prefs = ref.read(prefsProvider);
    final l = ref.read(lProvider);
    await AppLock.instance.setSecureWindow(prefs.hidePreview);
    await ReminderScheduler.instance.createChannels(l);
    ReminderScheduler.instance.onTap = _onNotificationTap;
    final launch = await ReminderScheduler.instance.launchDetails();
    if (launch?.didNotificationLaunchApp == true && launch?.notificationResponse != null) {
      _onNotificationTap(launch!.notificationResponse!);
    }
    await ref.read(dbProvider).setPrefs({'lastOpen': DateTime.now().toUtc().toIso8601String()});
    if (prefs.onboarded) await ref.read(actionsProvider).reschedule();
    const qa = QuickActions();
    await qa.initialize((type) {
      if (type == 'log_period') _openFromShortcut(log: true);
      if (type == 'ask') _openFromShortcut(log: false);
    });
    await qa.setShortcutItems([
      ShortcutItem(type: 'log_period', localizedTitle: l.shortcutLog, icon: 'ic_shortcut_log'),
      ShortcutItem(type: 'ask', localizedTitle: l.shortcutAsk, icon: 'ic_shortcut_mic'),
    ]);
  }

  void _openFromShortcut({required bool log}) {
    if (!ref.read(prefsProvider).onboarded) return;
    _router.go('/today');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = rootNavigatorKey.currentContext;
      if (ctx == null) return;
      if (log) {
        showLogPeriodSheet(ctx);
      } else {
        showVoiceSheet(ctx, listenNow: true);
      }
    });
  }

  /// Tapping a reminder opens the app; spoken reminders are read out here (the OS can't speak for a closed app).
  void _onNotificationTap(dynamic response) {
    final payload = response.payload as String?;
    if (payload == null) return;
    final j = jsonDecode(payload) as Map<String, dynamic>;
    final db = ref.read(dbProvider);
    db.addHistory(j['r'] as String, j['k'] as String? ?? '', DateTime.now(), response.actionId == 'dismiss' ? 'dismissed' : response.actionId == 'snooze' ? 'snoozed' : 'opened');
    final prefs = ref.read(prefsProvider);
    if (j['d'] == 'voice' && response.actionId == null && prefs.voiceFeedback) {
      VoiceOutput.instance.speak(j['s'] as String? ?? ref.read(lProvider).nVoiceDiscreet,
          lang: ref.read(langProvider), rate: prefs.voiceRate, voiceName: prefs.voiceName);
    }
    if (j['k'] == 'period_end_checkin') _router.go('/today');
    if (j['k'] == 'daily_log') _router.go('/today');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    final prefs = ref.read(prefsProvider);
    switch (s) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        if (prefs.hidePreview && !_cover) setState(() => _cover = true);
      case AppLifecycleState.paused:
        _backgroundedAt ??= DateTime.now();
        VoiceOutput.instance.stop();
      case AppLifecycleState.resumed:
        if (_cover) setState(() => _cover = false);
        final away = _backgroundedAt == null ? Duration.zero : DateTime.now().difference(_backgroundedAt!);
        _backgroundedAt = null;
        if (prefs.lockMode != 'none' && away.inSeconds >= prefs.lockTimeout) ref.read(lockProvider.notifier).lock();
        ref.read(clockProvider.notifier).refresh();
        _onResume();
      case AppLifecycleState.detached:
        break;
    }
  }

  Future<void> _onResume() async {
    final tzChanged = await ReminderScheduler.instance.timeZoneChanged();
    if (ref.read(prefsProvider).onboarded) {
      // Records history for reminders that fired while away, and re-plans (also after time-zone changes).
      await ref.read(actionsProvider).reschedule();
    }
    if (tzChanged) debugPrint('BloomCycle: time zone changed, reminders rescheduled');
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(prefsProvider);
    setReduceMotion(prefs.reduceMotion);
    final platformDark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    final dark = prefs.mode == 'dark' || (prefs.mode == 'system' && platformDark) || prefs.themeId == 'midnight_bloom';
    final hc = prefs.highContrast || MediaQuery.highContrastOf(context);
    final colors = resolveColors(themeId: prefs.themeId, dark: dark, highContrast: hc);
    final locked = ref.watch(lockProvider);
    return MaterialApp.router(
      onGenerateTitle: (ctx) => L.of(ctx).appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(colors),
      locale: prefs.locale == 'system' ? null : Locale(prefs.locale),
      supportedLocales: L.supportedLocales,
      localizationsDelegates: const [
        L.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: _router,
      // The layout stays the same in every language, Arabic too.
      builder: (ctx, child) => Directionality(textDirection: TextDirection.ltr, child: Stack(children: [
        child!,
        if (locked && prefs.lockMode != 'none') const Positioned.fill(child: LockScreen()),
        if (_cover && !locked) Positioned.fill(child: _PrivacyCover(colors: colors)),
      ])),
    );
  }
}

class _PrivacyCover extends StatelessWidget {
  const _PrivacyCover({required this.colors});
  final BloomColors colors;
  @override
  Widget build(BuildContext context) => ColoredBox(
        color: colors.background,
        child: Center(child: CustomPaint(size: const Size.square(72), painter: BloomMarkPainter(ring: colors.period, petal: colors.accent))),
      );
}
