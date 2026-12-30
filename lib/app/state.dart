import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/cycle/prediction_engine.dart';
import '../core/database/database.dart';
import '../core/utilities/day.dart';
import '../shared/models/models.dart';

/// Typed view over the key/value preferences table.
class Prefs {
  const Prefs(this.raw);
  final Map<String, String> raw;

  String _s(String k, String d) => raw[k] ?? d;
  bool _b(String k, bool d) => raw[k] == null ? d : raw[k] == 'true';
  int? _i(String k) => int.tryParse(raw[k] ?? '');

  bool get onboarded => _b('onboarded', false);
  String get nickname => _s('nickname', '');
  int? get estCycle => _i('est.cycle');
  int? get estPeriod => _i('est.period');
  String get reminderStyle => _s('remind.style', 'sound'); // sound | voice | vibration | silent
  String get themeId => _s('theme', 'cherry_blossom');
  String get mode => _s('mode', 'system'); // system | light | dark
  bool get highContrast => _b('hc', false);
  String get locale => _s('locale', 'system'); // system | en | ta | hi
  bool get fertility => _b('fertility', false);
  bool get showPhases => _b('phases', true);
  bool get paused => _b('paused', false);
  String get pauseReason => _s('pause.reason', '');

  bool get explicitNotifications => _b('privacy.explicit', false);
  bool get speakSensitive => _b('privacy.speakSensitive', false);
  String get lockMode => _s('privacy.lock', 'none'); // none | biometric | pin
  int get lockTimeout => _i('privacy.timeout') ?? 60;
  bool get hidePreview => _b('privacy.hidePreview', true);

  bool get voiceFeedback => _b('voice.feedback', true);
  double get voiceRate => double.tryParse(raw['voice.rate'] ?? '') ?? 0.5;
  String get voiceName => _s('voice.name', '');
  bool get onDeviceOnly => _b('voice.onDeviceOnly', false);

  bool get reduceMotion => _b('a11y.reduceMotion', false);
  bool get leftHanded => _s('a11y.hand', 'right') == 'left';

  int? get quietStart => _i('quiet.start'); // minutes after midnight
  int? get quietEnd => _i('quiet.end');
  DateTime? get lastOpen => DateTime.tryParse(raw['lastOpen'] ?? '');
}

final dbProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('overridden in main'));

class PrefsNotifier extends Notifier<Prefs> {
  PrefsNotifier(this.initial);
  final Map<String, String> initial;

  @override
  Prefs build() => Prefs(initial);

  Future<void> set(Map<String, Object?> values) async {
    final m = {for (final e in values.entries) e.key: e.value?.toString() ?? ''};
    state = Prefs({...state.raw, ...m});
    await ref.read(dbProvider).setPrefs(m);
  }
}

final prefsProvider = NotifierProvider<PrefsNotifier, Prefs>(() => throw UnimplementedError('overridden in main'));

/// "Today", refreshed when the app resumes or the date changes.
class ClockNotifier extends Notifier<DateTime> {
  Timer? _t;
  @override
  DateTime build() {
    _t?.cancel();
    _t = Timer.periodic(const Duration(minutes: 1), (_) => refresh());
    ref.onDispose(() => _t?.cancel());
    return today();
  }

  void refresh() {
    final now = today();
    if (now != state) state = now;
  }
}

final clockProvider = NotifierProvider<ClockNotifier, DateTime>(ClockNotifier.new);

final periodsProvider = StreamProvider<List<Period>>((ref) => ref.watch(dbProvider).watchPeriods());
final daysProvider = StreamProvider<Map<DateTime, DayEntry>>((ref) => ref.watch(dbProvider).watchDays());
final remindersProvider = StreamProvider<List<Reminder>>((ref) => ref.watch(dbProvider).watchReminders());
final customSymptomsProvider = StreamProvider<List<CustomSymptom>>((ref) => ref.watch(dbProvider).watchCustomSymptoms());

final forecastProvider = Provider<CycleForecast>((ref) {
  final periods = ref.watch(periodsProvider).value ?? const <Period>[];
  final prefs = ref.watch(prefsProvider);
  final now = ref.watch(clockProvider);
  return PredictionEngine.forecast(PredictionInput(
    periods: [for (final p in periods) p.span],
    today: now,
    estimatedCycle: prefs.estCycle,
    estimatedPeriod: prefs.estPeriod,
    paused: prefs.paused,
    fertility: prefs.fertility,
  ));
});

/// The open period (started, no end yet), if any.
final openPeriodProvider = Provider<Period?>((ref) {
  final ps = ref.watch(periodsProvider).value ?? const <Period>[];
  final now = ref.watch(clockProvider);
  for (final p in ps.reversed) {
    if (p.isOpen && daysBetween(p.start, now) < 15 && !p.start.isAfter(now)) return p;
  }
  return null;
});

/// Index used by the calendar: recorded period days.
final recordedDaysProvider = Provider<Set<DateTime>>((ref) {
  final ps = ref.watch(periodsProvider).value ?? const <Period>[];
  final f = ref.watch(forecastProvider);
  final now = ref.watch(clockProvider);
  final out = <DateTime>{};
  for (final p in ps) {
    final end = p.end ?? addDays(p.start, (f.periodLength - 1).clamp(0, 9));
    final last = end.isAfter(now) && p.isOpen ? now : end;
    for (var d = p.start; !d.isAfter(last); d = addDays(d, 1)) {
      out.add(d);
    }
  }
  return out;
});

/// Transient UI state: an action to undo (shown as a snackbar).
class UndoAction {
  UndoAction(this.label, this.run);
  final String label;
  final Future<void> Function() run;
}
