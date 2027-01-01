import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/accessibility/scroll_registry.dart';
import '../../../core/cycle/prediction_engine.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/speech/intent_parser.dart';
import '../../../core/speech/speech_service.dart';
import '../../../core/speech/voice_output.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/models/models.dart';
import '../../insights/application/insights.dart';

enum VoiceStatus { idle, listening, thinking }

/// What the UI should do after a command (navigation is done by the sheet, which has a context).
enum VoiceEffect { none, close, goToday, goCalendar, goInsights, goSettings, goReminders, goVoiceSettings, goPrivacy, goSounds, back }

class VoiceState {
  const VoiceState({this.status = VoiceStatus.idle, this.transcript = '', this.reply = '', this.level = 0, this.effect = VoiceEffect.none, this.error});
  final VoiceStatus status;
  final String transcript;
  final String reply;
  final double level;
  final VoiceEffect effect;
  final String? error;

  VoiceState copy({VoiceStatus? status, String? transcript, String? reply, double? level, VoiceEffect? effect, String? error, bool clearError = false}) => VoiceState(
        status: status ?? this.status,
        transcript: transcript ?? this.transcript,
        reply: reply ?? this.reply,
        level: level ?? this.level,
        effect: effect ?? this.effect,
        error: clearError ? null : (error ?? this.error),
      );
}

/// Pending slots for multi-turn requests.
class _Pending {
  _Pending.reminder({this.offset, this.hour, this.minute}) : confirmDay = null;
  _Pending.confirmStart(this.confirmDay)
      : offset = null,
        hour = null,
        minute = null;
  int? offset;
  int? hour;
  int? minute;
  final DateTime? confirmDay;
}

final voiceProvider = NotifierProvider<VoiceController, VoiceState>(VoiceController.new);

class VoiceController extends Notifier<VoiceState> {
  _Pending? _pending;

  @override
  VoiceState build() => const VoiceState();

  L get l => ref.read(lProvider);
  String get lang => ref.read(langProvider);
  Prefs get prefs => ref.read(prefsProvider);

  void consumeEffect() => state = state.copy(effect: VoiceEffect.none);

  Future<void> startListening() async {
    await VoiceOutput.instance.stop();
    final s = SpeechService.instance;
    final ok = await s.init();
    if (!ok) {
      state = state.copy(status: VoiceStatus.idle, error: s.permissionDenied ? l.voiceMicDenied : l.voiceUnavailable);
      return;
    }
    if (prefs.onDeviceOnly && s.localeFor(lang) == null) {
      state = state.copy(error: l.voiceUnavailable);
      return;
    }
    state = state.copy(status: VoiceStatus.listening, transcript: '', clearError: true);
    await s.listen(
      lang: lang,
      onDevice: prefs.onDeviceOnly,
      onText: (text, isFinal) {
        state = state.copy(transcript: text);
        if (isFinal) handle(text);
      },
      onLevel: (lv) => state = state.copy(level: lv),
    );
  }

  Future<void> stopListening() async {
    await SpeechService.instance.stop();
    if (state.status == VoiceStatus.listening) {
      state = state.copy(status: VoiceStatus.idle);
      if (state.transcript.trim().isNotEmpty) await handle(state.transcript);
    }
  }

  Future<void> cancelListening() async {
    await SpeechService.instance.cancel();
    state = state.copy(status: VoiceStatus.idle);
  }

  Future<void> say(String text, {bool sensitive = false}) async {
    state = state.copy(reply: text, status: VoiceStatus.idle);
    if (!prefs.voiceFeedback) return;
    final spoken = sensitive && !prefs.speakSensitive ? l.rDiscreet : text;
    await VoiceOutput.instance.speak(spoken, lang: lang, rate: prefs.voiceRate, voiceName: prefs.voiceName);
  }

  String _date(DateTime d) => DateFormat.MMMd(l.localeName).format(d);
  String _when(DateTime d) {
    final t = today();
    if (d == t) return l.today.toLowerCase();
    if (d == addDays(t, -1)) return l.yesterday.toLowerCase();
    return _date(d);
  }

  String _time(int h, int m) => DateFormat.jm(l.localeName).format(DateTime(2000, 1, 1, h, m));

  Future<void> handle(String text) async {
    state = state.copy(status: VoiceStatus.thinking, transcript: text);
    final now = ref.read(clockProvider);
    final i = IntentParser.parse(text, today: now, lang: l.localeName);
    final actions = ref.read(actionsProvider);

    // Follow-up answers to a pending question.
    final p = _pending;
    if (p != null) {
      if (p.confirmDay != null) {
        _pending = null;
        if (i.type == IntentType.yes) return _logStart(p.confirmDay!);
        return say(l.rCancelled);
      }
      if (i.type == IntentType.cancel || i.type == IntentType.no) {
        _pending = null;
        return say(l.rCancelled);
      }
      if (i.type == IntentType.provideTime || (i.type == IntentType.setReminder && (i.hour != null || i.offsetDays != null))) {
        p.hour ??= i.hour;
        p.minute ??= i.minute;
        p.offset ??= i.offsetDays;
        return _finishReminder(p);
      }
    }

    switch (i.type) {
      case IntentType.periodStarted:
        final d = i.day ?? now;
        if (daysBetween(d, now) > 1) {
          _pending = _Pending.confirmStart(d);
          return say('${l.logPeriod}: ${_date(d)}?', sensitive: true);
        }
        return _logStart(d);
      case IntentType.periodEnded:
        final ok = await actions.endPeriod(i.day ?? now);
        return say(ok ? l.rPeriodEnded(_when(i.day ?? now)) : l.rNoOpenPeriod, sensitive: true);
      case IntentType.nextPeriod:
        return say(_nextReply(), sensitive: true);
      case IntentType.daysLeft:
        final f = ref.read(forecastProvider);
        if (f.daysUntilNext != null) return say(l.rDaysLeft(f.daysUntilNext!), sensitive: true);
        return say(_nextReply(), sensitive: true);
      case IntentType.logSymptom:
        await actions.addSymptom(i.day ?? now, i.key!);
        return say(l.rLoggedSymptom(symptomLabel(l, i.key!).toLowerCase()), sensitive: true);
      case IntentType.logMood:
        await actions.addMood(i.day ?? now, i.key!);
        return say(l.rLoggedMood(moodLabel(l, i.key!).toLowerCase()));
      case IntentType.logFlow:
        await actions.setFlow(i.day ?? now, i.flow!);
        return say(l.rLoggedFlow(flowLabel(l, i.flow!).toLowerCase()), sensitive: true);
      case IntentType.logSpotting:
        await actions.setSpotting(i.day ?? now, true);
        return say(l.rLoggedSpotting, sensitive: true);
      case IntentType.setReminder:
        return _finishReminder(_Pending.reminder(offset: i.offsetDays, hour: i.hour, minute: i.minute));
      case IntentType.provideTime:
        return _finishReminder(_Pending.reminder(hour: i.hour, minute: i.minute));
      case IntentType.changeSound:
        state = state.copy(effect: VoiceEffect.goSounds);
        return say(l.rChangeSound);
      case IntentType.navigate:
        final (effect, name) = switch (i.key) {
          'calendar' => (VoiceEffect.goCalendar, l.navCalendar),
          'insights' => (VoiceEffect.goInsights, l.navInsights),
          'settings' => (VoiceEffect.goSettings, l.navSettings),
          'reminders' => (VoiceEffect.goReminders, l.remindersTitle),
          'voice_settings' => (VoiceEffect.goVoiceSettings, l.voiceSettings),
          'privacy' => (VoiceEffect.goPrivacy, l.privacySecurity),
          _ => (VoiceEffect.goToday, l.navToday),
        };
        state = state.copy(effect: effect);
        return say(l.rOpening(name));
      case IntentType.readReport:
        return say('${l.rReportIntro} ${insightSentences(l, ref.read(insightsProvider(6))).join(' ')}', sensitive: true);
      case IntentType.privateModeOn:
        await ref.read(prefsProvider.notifier).set({'privacy.explicit': false, 'privacy.speakSensitive': false});
        await ref.read(dbProvider).recordConsent('explicit_notifications', false);
        await actions.reschedule();
        return say(l.rPrivateOn);
      case IntentType.back:
        state = state.copy(effect: VoiceEffect.back);
        return say(l.back);
      case IntentType.scrollDown:
      case IntentType.scrollUp:
        state = state.copy(effect: VoiceEffect.close, status: VoiceStatus.idle);
        ScrollRegistry.scroll(i.type == IntentType.scrollDown);
        return;
      case IntentType.save:
        return say(l.rSaved);
      case IntentType.cancel:
        _pending = null;
        state = state.copy(effect: VoiceEffect.close);
        return say(l.rCancelled);
      case IntentType.undo:
        final ok = await ref.read(undoProvider.notifier).run();
        return say(ok ? l.rUndone : l.rNothingToUndo);
      case IntentType.stopSpeaking:
        await VoiceOutput.instance.stop();
        state = state.copy(status: VoiceStatus.idle);
        return;
      case IntentType.repeat:
        final last = state.reply;
        if (last.isNotEmpty) return say(last);
        return say(l.rHelp);
      case IntentType.help:
        return say(l.rHelp);
      case IntentType.yes:
      case IntentType.no:
      case IntentType.unknown:
        return say(l.rNotUnderstood);
    }
  }

  Future<void> _logStart(DateTime d) async {
    final (res, p) = await ref.read(actionsProvider).startPeriod(d, source: 'voice');
    switch (res) {
      case StartResult.logged:
        return say(l.rPeriodStarted(_when(d)), sensitive: true);
      case StartResult.alreadyLogged:
        return say(l.alreadyOnPeriod(_date(p!.start)), sensitive: true);
      case StartResult.future:
        return say(l.dateInFuture);
    }
  }

  Future<void> _finishReminder(_Pending p) async {
    if (p.offset == null) {
      _pending = p;
      return say(l.rAskDays);
    }
    if (p.hour == null) {
      _pending = p;
      return say(l.rAskTime);
    }
    _pending = null;
    await ref.read(actionsProvider).upsertReminder(
          kind: p.offset == 0 ? 'period_start' : 'upcoming_period',
          offsetDays: p.offset,
          hour: p.hour!,
          minute: p.minute ?? 0,
        );
    return say(l.rReminderSet(_time(p.hour!, p.minute ?? 0), p.offset!));
  }

  String _nextReply() {
    final f = ref.read(forecastProvider);
    switch (f.status) {
      case CycleStatus.paused:
        return l.rPaused;
      case CycleStatus.noData:
        return l.rNoData;
      case CycleStatus.onPeriod:
        return l.rOnPeriod(f.cycleDay ?? 1);
      case CycleStatus.late:
        return l.rLate(f.daysLate ?? 1);
      case CycleStatus.upcoming:
      case CycleStatus.due:
        final n = f.next!;
        if (n.likely == null) return l.rNextWindow(_date(n.earliest), _date(n.latest));
        return l.rNextIn((f.daysUntilNext ?? 0).clamp(0, 999), _date(n.likely!));
    }
  }
}

String moodLabel(L l, String k) => switch (k) {
      'happy' => l.moodHappy,
      'calm' => l.moodCalm,
      'energetic' => l.moodEnergetic,
      'emotional' => l.moodEmotional,
      'sad' => l.moodSad,
      'irritated' => l.moodIrritated,
      'stressed' => l.moodStressed,
      _ => l.moodTired,
    };

String symptomLabel(L l, String k, {Map<String, String> custom = const {}}) => switch (k) {
      'cramps' => l.symCramps,
      'headache' => l.symHeadache,
      'back_pain' => l.symBackPain,
      'bloating' => l.symBloating,
      'acne' => l.symAcne,
      'fatigue' => l.symFatigue,
      'nausea' => l.symNausea,
      'breast_tenderness' => l.symBreastTenderness,
      'dizziness' => l.symDizziness,
      _ => custom[k] ?? k.replaceFirst('custom:', ''),
    };

String flowLabel(L l, FlowLevel f) => switch (f) {
      FlowLevel.light => l.flowLight,
      FlowLevel.medium => l.flowMedium,
      FlowLevel.heavy => l.flowHeavy,
      FlowLevel.veryHeavy => l.flowVeryHeavy,
    };
