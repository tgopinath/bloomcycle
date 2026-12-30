import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/calendar/presentation/calendar_screen.dart';
import '../features/dashboard/presentation/today_screen.dart';
import '../features/insights/presentation/cycle_history_screen.dart';
import '../features/insights/presentation/insights_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/privacy/presentation/privacy_screen.dart';
import '../features/reminders/presentation/diagnostics_screen.dart';
import '../features/reminders/presentation/history_screen.dart';
import '../features/reminders/presentation/reminder_edit_screen.dart';
import '../features/reminders/presentation/reminders_screen.dart';
import '../features/reminders/presentation/sound_picker_screen.dart';
import '../features/reports/presentation/data_screen.dart';
import '../features/settings/presentation/appearance_screen.dart';
import '../features/settings/presentation/cycle_settings_screen.dart';
import '../features/settings/presentation/legal_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/voice_settings_screen.dart';
import '../features/wellness/presentation/learn_screen.dart';
import 'shell.dart';
import 'state.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter buildRouter(WidgetRef ref) => GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: ref.read(prefsProvider).onboarded ? '/today' : '/onboarding',
      routes: [
        GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
        StatefulShellRoute.indexedStack(
          builder: (ctx, state, shell) => AppShell(shell: shell),
          branches: [
            StatefulShellBranch(routes: [GoRoute(path: '/today', builder: (_, _) => const TodayScreen())]),
            StatefulShellBranch(routes: [GoRoute(path: '/calendar', builder: (_, _) => const CalendarScreen())]),
            StatefulShellBranch(routes: [GoRoute(path: '/insights', builder: (_, _) => const InsightsScreen())]),
            StatefulShellBranch(routes: [GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen())]),
          ],
        ),
        GoRoute(path: '/cycle-history', builder: (_, _) => const CycleHistoryScreen()),
        GoRoute(path: '/period/:id', builder: (_, s) => EditPeriodScreen(id: s.pathParameters['id']!)),
        GoRoute(path: '/reminders', builder: (_, _) => const RemindersScreen()),
        GoRoute(path: '/reminders/edit', builder: (_, s) => ReminderEditScreen(id: s.uri.queryParameters['id'], kind: s.uri.queryParameters['kind'])),
        GoRoute(path: '/sounds', builder: (_, s) => SoundPickerScreen(selected: s.uri.queryParameters['selected'])),
        GoRoute(path: '/history', builder: (_, _) => const HistoryScreen()),
        GoRoute(path: '/diagnostics', builder: (_, _) => const DiagnosticsScreen()),
        GoRoute(path: '/settings/cycle', builder: (_, _) => const CycleSettingsScreen()),
        GoRoute(path: '/settings/voice', builder: (_, _) => const VoiceSettingsScreen()),
        GoRoute(path: '/settings/appearance', builder: (_, _) => const AppearanceScreen()),
        GoRoute(path: '/settings/privacy', builder: (_, _) => const PrivacyScreen()),
        GoRoute(path: '/settings/data', builder: (_, _) => const DataScreen()),
        GoRoute(path: '/learn', builder: (_, _) => const LearnScreen()),
        GoRoute(path: '/learn/:id', builder: (_, s) => ArticleScreen(id: s.pathParameters['id']!)),
        GoRoute(path: '/legal/:doc', builder: (_, s) => LegalScreen(doc: s.pathParameters['doc']!)),
      ],
    );
