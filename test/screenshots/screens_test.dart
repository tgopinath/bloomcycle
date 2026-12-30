@Tags(['screenshots'])
library;

// Renders key screens to PNGs for design review (no emulator needed):
//   flutter test test/screenshots --update-goldens --tags screenshots
// Output: test/screenshots/goldens/*.png
import 'dart:io';

import 'package:bloomcycle/app/state.dart';
import 'package:bloomcycle/core/database/database.dart';
import 'package:bloomcycle/core/localization/app_localizations.dart';
import 'package:bloomcycle/core/theme/tokens.dart';
import 'package:bloomcycle/core/utilities/day.dart';
import 'package:bloomcycle/features/calendar/presentation/calendar_screen.dart';
import 'package:bloomcycle/features/dashboard/presentation/today_screen.dart';
import 'package:bloomcycle/features/insights/presentation/insights_screen.dart';
import 'package:bloomcycle/features/onboarding/presentation/onboarding_screen.dart';
import 'package:bloomcycle/features/symptoms/presentation/feelings_sheet.dart';
import 'package:bloomcycle/shared/models/models.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart' hide GlobalMaterialLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> loadFonts() async {
  final nunito = FontLoader('Nunito')..addFont(rootBundle.load('assets/fonts/Nunito.ttf'));
  await nunito.load();
  final root = Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/development/flutter';
  final icons = FontLoader('MaterialIcons')..addFont(File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf').readAsBytes().then((b) => ByteData.sublistView(b)));
  await icons.load();
}

Widget host(AppDatabase db, Widget home, {String theme = 'cherry_blossom', bool dark = false, Map<String, String> prefs = const {}, String locale = 'en'}) => ProviderScope(
      overrides: [dbProvider.overrideWithValue(db), prefsProvider.overrideWith(() => PrefsNotifier({'onboarded': 'true', 'nickname': 'Meera', ...prefs}))],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: Locale(locale),
        theme: buildTheme(resolveColors(themeId: theme, dark: dark, highContrast: false)),
        localizationsDelegates: const [L.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate],
        supportedLocales: L.supportedLocales,
        home: home,
      ),
    );

Future<void> settle(WidgetTester t) async {
  for (var i = 0; i < 5; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 500));
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  setUpAll(loadFonts);
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final now = today();
    for (final (s, e) in [(-95, -91), (-66, -62), (-38, -33), (-10, -6)]) {
      await db.addPeriod(addDays(now, s), end: addDays(now, e));
    }
    await db.saveDay(DayEntry(day: now, moods: {'calm'}, symptoms: {'cramps': 1}, lifestyle: {'water': 3, 'sleep': 7.5, 'energy': 2}));
    for (final k in [-10, -9, -38, -37, -66]) {
      await db.saveDay(DayEntry(day: addDays(now, k), flow: FlowLevel.medium, symptoms: {'cramps': 2, 'headache': null}, moods: {'tired'}));
    }
    await db.saveDay(DayEntry(day: addDays(now, -3), spotting: true));
  });
  tearDown(() => db.close());

  void phone(WidgetTester t, {double h = 2340}) {
    t.view.physicalSize = Size(1080, h);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
  }

  for (final (name, theme, dark, locale) in [
    ('today', 'cherry_blossom', false, 'en'),
    ('today_dark', 'midnight_bloom', true, 'en'),
    ('today_tamil', 'lavender_dream', false, 'ta'),
  ]) {
    testWidgets(name, (t) async {
      phone(t, h: 4200);
      await t.pumpWidget(host(db, const TodayScreen(), theme: theme, dark: dark, locale: locale));
      await settle(t);
      await expectLater(find.byType(TodayScreen), matchesGoldenFile('goldens/$name.png'));
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('calendar', (t) async {
    phone(t);
    await t.pumpWidget(host(db, const CalendarScreen()));
    await settle(t);
    await expectLater(find.byType(CalendarScreen), matchesGoldenFile('goldens/calendar.png'));
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
  });

  testWidgets('insights', (t) async {
    phone(t, h: 3600);
    await t.pumpWidget(host(db, const InsightsScreen()));
    await settle(t);
    await expectLater(find.byType(InsightsScreen), matchesGoldenFile('goldens/insights.png'));
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
  });

  testWidgets('feelings', (t) async {
    phone(t, h: 3000);
    await t.pumpWidget(host(db, Scaffold(body: FeelingsSheet(day: today()))));
    await settle(t);
    await expectLater(find.byType(Scaffold).first, matchesGoldenFile('goldens/feelings.png'));
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
  });

  testWidgets('onboarding', (t) async {
    phone(t);
    await t.pumpWidget(host(db, const OnboardingScreen(), prefs: {'onboarded': 'false'}));
    await settle(t);
    await expectLater(find.byType(OnboardingScreen), matchesGoldenFile('goldens/onboarding.png'));
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
  });
}
