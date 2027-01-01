import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/state.dart';
import 'core/database/database.dart';
import 'core/notifications/reminder_scheduler.dart';
import 'core/localization/words.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  await Words.load(rootBundle);
  final db = await DatabaseOpener.open();
  final prefs = await db.allPrefs();
  await ReminderScheduler.instance.initPlugin();
  runApp(ProviderScope(
    overrides: [
      dbProvider.overrideWithValue(db),
      prefsProvider.overrideWith(() => PrefsNotifier(prefs)),
    ],
    child: const BloomCycleApp(),
  ));
}
