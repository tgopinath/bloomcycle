import 'package:bloomcycle/app/state.dart';
import 'package:bloomcycle/core/database/database.dart';
import 'package:bloomcycle/core/localization/app_localizations.dart';
import 'package:bloomcycle/core/theme/tokens.dart';
import 'package:bloomcycle/core/utilities/day.dart';
import 'package:bloomcycle/features/dashboard/presentation/today_screen.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_localizations/flutter_localizations.dart' hide GlobalMaterialLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget host(AppDatabase db, {bool highContrast = false}) => ProviderScope(
      overrides: [dbProvider.overrideWithValue(db), prefsProvider.overrideWith(() => PrefsNotifier(const {'onboarded': 'true'}))],
      child: MaterialApp(
        theme: buildTheme(resolveColors(themeId: 'cherry_blossom', dark: false, highContrast: highContrast)),
        localizationsDelegates: const [L.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate],
        supportedLocales: L.supportedLocales,
        home: const TodayScreen(),
      ),
    );

void phone(WidgetTester t) {
  t.view.physicalSize = const Size(1080, 2340);
  t.view.devicePixelRatio = 3;
  addTearDown(t.view.reset);
}

/// Drift answers on real microtasks/timers; let them run, then draw.
Future<void> settle(WidgetTester t) async {
  for (var i = 0; i < 4; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 400));
  }
}

final _vertical = find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down).first;

Future<void> scrollTo(WidgetTester t, Finder f) async {
  await t.scrollUntilVisible(f, 250, scrollable: _vertical);
  await t.pump(const Duration(milliseconds: 300));
}

Future<void> unmount(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 1));
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  testWidgets('empty state invites the first log, and Log period opens the sheet', (t) async {
    phone(t);
    await t.pumpWidget(host(db));
    await settle(t);
    expect(find.text("Let's start your rhythm"), findsOneWidget);
    await scrollTo(t, find.text('Log period'));
    await t.tap(find.text('Log period'));
    await settle(t);
    expect(find.text('Log your period'), findsOneWidget);
    await unmount(t);
  });

  group('with history', () {
    setUp(() async {
      final now = today();
      await db.addPeriod(addDays(now, -70), end: addDays(now, -66));
      await db.addPeriod(addDays(now, -40), end: addDays(now, -36));
      await db.addPeriod(addDays(now, -10), end: addDays(now, -6));
    });

    testWidgets('shows days until the next estimate and never claims certainty', (t) async {
      phone(t);
      await t.pumpWidget(host(db));
      await settle(t);
      expect(find.text('Your next period is expected in'), findsOneWidget);
      expect(find.text('20 days'), findsOneWidget);
      expect(find.textContaining('not a guarantee'), findsOneWidget);
      await unmount(t);
    });
  });

  testWidgets('works at 200% text size and in high contrast', (t) async {
    phone(t);
    t.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(host(db, highContrast: true));
    await settle(t);
    expect(t.takeException(), isNull);
    await scrollTo(t, find.text('Log period'));
    expect(find.text('Log period'), findsOneWidget);
    await scrollTo(t, find.text('Just ask BloomCycle'));
    expect(t.takeException(), isNull);
    await unmount(t);
  });

  testWidgets('primary controls meet tap-target and labelling guidelines', (t) async {
    phone(t);
    final handle = t.ensureSemantics();
    await t.pumpWidget(host(db));
    await settle(t);
    await expectLater(t, meetsGuideline(androidTapTargetGuideline));
    await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
    await unmount(t);
  });
}
