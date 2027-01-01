import '../../shared/models/models.dart';
import '../utilities/day.dart';
import 'intent_words.dart';

/// Every intent BloomCycle understands. Rule-based and offline: no audio or text leaves the phone here.
enum IntentType {
  periodStarted,
  periodEnded,
  nextPeriod,
  daysLeft,
  logSymptom,
  logMood,
  logFlow,
  logSpotting,
  setReminder,
  provideTime,
  changeSound,
  navigate,
  readReport,
  privateModeOn,
  back,
  scrollDown,
  scrollUp,
  save,
  cancel,
  undo,
  stopSpeaking,
  repeat,
  help,
  yes,
  no,
  unknown,
}

class VoiceIntent {
  const VoiceIntent(this.type, {this.day, this.key, this.flow, this.offsetDays, this.hour, this.minute});
  final IntentType type;
  final DateTime? day;
  final String? key; // symptom / mood / screen
  final FlowLevel? flow;
  final int? offsetDays;
  final int? hour;
  final int? minute;

  @override
  String toString() => 'VoiceIntent($type, day: $day, key: $key, flow: $flow, offset: $offsetDays, time: $hour:$minute)';
}

class IntentParser {
  IntentParser._();

  static const _numbers = {
    // English
    'a': 1, 'an': 1, 'one': 1, 'two': 2, 'three': 3, 'four': 4, 'five': 5, 'six': 6, 'seven': 7, 'eight': 8,
    'nine': 9, 'ten': 10, 'eleven': 11, 'twelve': 12, 'thirteen': 13, 'fourteen': 14, 'fifteen': 15,
    'twenty': 20, 'thirty': 30,
    // Tamil
    'ஒரு': 1, 'ஒன்று': 1, 'இரண்டு': 2, 'ரெண்டு': 2, 'மூன்று': 3, 'மூணு': 3, 'நான்கு': 4, 'நாலு': 4, 'ஐந்து': 5, 'அஞ்சு': 5,
    'ஆறு': 6, 'ஏழு': 7, 'எட்டு': 8, 'ஒன்பது': 9, 'பத்து': 10, 'பதினொன்று': 11, 'பன்னிரண்டு': 12,
    // Hindi
    'एक': 1, 'दो': 2, 'तीन': 3, 'चार': 4, 'पांच': 5, 'पाँच': 5, 'छह': 6, 'छः': 6, 'सात': 7, 'आठ': 8, 'नौ': 9, 'दस': 10,
    'ग्यारह': 11, 'बारह': 12,
  };

  static int? _num(String token) => int.tryParse(token) ?? _numbers[token];

  static final _symptoms = <String, List<String>>{
    'cramps': ['cramp', 'cramps', 'cramping', 'stomach pain', 'stomach ache', 'tummy ache', 'period pain', 'வயிற்று வலி', 'வயிறு வலி', 'வயிற்றுப் பிடிப்பு', 'पेट दर्द', 'पेट में दर्द', 'ऐंठन'],
    'headache': ['headache', 'head ache', 'head hurts', 'migraine', 'தலைவலி', 'தலை வலி', 'सिरदर्द', 'सिर दर्द', 'सर दर्द'],
    'back_pain': ['back pain', 'backache', 'back ache', 'back hurts', 'முதுகு வலி', 'முதுகுவலி', 'कमर दर्द', 'पीठ दर्द'],
    'bloating': ['bloat', 'bloated', 'bloating', 'வயிறு உப்புசம்', 'உப்புசம்', 'पेट फूलना', 'सूजन'],
    'acne': ['acne', 'pimple', 'pimples', 'breakout', 'முகப்பரு', 'பரு', 'मुंहासे', 'मुहांसे'],
    'fatigue': ['fatigue', 'exhausted', 'no energy', 'களைப்பு', 'थकावट'],
    'nausea': ['nausea', 'nauseous', 'feel sick', 'feeling sick', 'vomit', 'குமட்டல்', 'वमन', 'मतली', 'जी मिचला'],
    'breast_tenderness': ['breast', 'breasts', 'chest pain', 'மார்பக வலி', 'स्तन'],
    'dizziness': ['dizzy', 'dizziness', 'light headed', 'lightheaded', 'தலைசுற்றல்', 'தலை சுற்று', 'चक्कर'],
  };

  static final _moods = <String, List<String>>{
    'happy': ['happy', 'good', 'great', 'சந்தோஷம்', 'மகிழ்ச்சி', 'खुश'],
    'calm': ['calm', 'relaxed', 'peaceful', 'அமைதி', 'शांत'],
    'energetic': ['energetic', 'energised', 'energized', 'active', 'சுறுசுறுப்பு', 'ऊर्जावान'],
    'emotional': ['emotional', 'sensitive', 'உணர்ச்சி', 'भावुक'],
    'sad': ['sad', 'down', 'low', 'upset', 'சோகம்', 'கவலை', 'उदास', 'दुखी'],
    'irritated': ['irritated', 'angry', 'annoyed', 'cranky', 'கோபம்', 'எரிச்சல்', 'गुस्सा', 'चिढ़'],
    'stressed': ['stressed', 'stress', 'anxious', 'worried', 'மன அழுத்தம்', 'பதட்டம்', 'तनाव', 'परेशान'],
    'tired': ['tired', 'sleepy', 'சோர்வு', 'தூக்கம்', 'थकान', 'थका', 'थकी', 'नींद'],
  };

  static final _screens = <String, List<String>>{
    'calendar': ['calendar', 'காலண்டர', 'நாட்காட்டி', 'कैलेंडर'],
    'insights': ['insights', 'insight', 'stats', 'statistics', 'history', 'நுண்ணறிவு', 'जानकारी'],
    'settings': ['settings', 'setting', 'அமைப்பு', 'செட்டிங்', 'सेटिंग', 'सेटिंग्स'],
    'reminders': ['reminders', 'reminder list', 'நினைவூட்டல்கள்', 'रिमाइंडर'],
    'today': ['today screen', 'home', 'home screen', 'முகப்பு', 'होम'],
    'voice_settings': ['voice settings'],
    'privacy': ['privacy settings', 'privacy and security'],
  };

  static bool _hasAny(String t, Iterable<String> words) => words.any((w) => _contains(t, w));

  /// Word-boundary match for Latin text, substring match for Tamil/Devanagari (agglutinative).
  static bool _contains(String t, String w) {
    if (RegExp(r'^[a-z0-9 ]+$').hasMatch(w)) {
      return RegExp('(^| )${RegExp.escape(w)}( |\$)').hasMatch(t);
    }
    return t.contains(w);
  }

  static String normalize(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r"[.,!?;:'’।。、，！？¿¡،؟]"), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  static VoiceIntent parse(String raw, {required DateTime today, String lang = 'en'}) {
    final t = toEnglish(normalize(raw), lang);
    if (t.isEmpty) return const VoiceIntent(IntentType.unknown);
    final now = dayOf(today);

    // --- Control words first (short utterances) ---
    if (_hasAny(t, ['stop speaking', 'stop talking', 'be quiet', 'shut up', 'பேசாதே', 'நிறுத்து', 'चुप', 'बोलना बंद'])) {
      return const VoiceIntent(IntentType.stopSpeaking);
    }
    if (_hasAny(t, ['repeat', 'say that again', 'say again', 'again please', 'மீண்டும் சொல்', 'फिर से बोलो', 'दोबारा'])) {
      return const VoiceIntent(IntentType.repeat);
    }
    if (_hasAny(t, ['undo', 'take that back', 'செயல்தவிர்', 'पूर्ववत'])) return const VoiceIntent(IntentType.undo);
    if (t == 'cancel' || _hasAny(t, ['cancel', 'never mind', 'nevermind', 'ரத்து', 'रद्द'])) return const VoiceIntent(IntentType.cancel);
    if (t == 'save' || t == 'save it' || _hasAny(t, ['சேமி', 'सेव'])) return const VoiceIntent(IntentType.save);
    if (_hasAny(t, ['scroll down', 'கீழே', 'नीचे'])) return const VoiceIntent(IntentType.scrollDown);
    if (_hasAny(t, ['scroll up', 'மேலே', 'ऊपर'])) return const VoiceIntent(IntentType.scrollUp);
    if (t == 'back' || _hasAny(t, ['go back', 'பின்னால்', 'पीछे', 'वापस'])) return const VoiceIntent(IntentType.back);
    if (_hasAny(t, ['help', 'what can you do', 'what can i say', 'உதவி', 'मदद'])) return const VoiceIntent(IntentType.help);
    if (RegExp(r'^(yes|yeah|yep|yup|sure|ok|okay|confirm|do it|ஆமா|ஆம்|சரி|हाँ|हां|ठीक है)( please)?$').hasMatch(t)) {
      return const VoiceIntent(IntentType.yes);
    }
    if (RegExp(r'^(no|nope|nah|dont|don t|not now|இல்லை|வேண்டாம்|नहीं|ना)( thanks| thank you)?$').hasMatch(t)) {
      return const VoiceIntent(IntentType.no);
    }

    final mentionsPeriod = _hasAny(t, ['period', 'periods', 'menstruation', 'mens', 'மாதவிடாய்', 'பீரியட்', 'பீரியட்ஸ்', 'பீரியட்', 'पीरियड', 'पीरियड्स', 'माहवारी', 'मासिक']);

    // --- Reminders ---
    if (_hasAny(t, ['remind', 'reminder', 'alert me', 'notify me', 'நினைவூட்டு', 'நினைவூட்டல்', 'ஞாபகப்படுத்து', 'याद दिला', 'याद दिलाना', 'रिमाइंड'])) {
      if (_hasAny(t, ['sound', 'tone', 'ringtone', 'ஒலி', 'आवाज़', 'आवाज', 'साउंड'])) return const VoiceIntent(IntentType.changeSound);
      final offset = _offsetDays(t);
      final time = _time(t);
      return VoiceIntent(IntentType.setReminder, offsetDays: offset, hour: time?.$1, minute: time?.$2);
    }
    if (_hasAny(t, ['sound', 'tone', 'ringtone']) && _hasAny(t, ['change', 'pick', 'choose', 'different'])) {
      return const VoiceIntent(IntentType.changeSound);
    }

    // --- Privacy ---
    if (_hasAny(t, ['private mode', 'privacy mode', 'discreet', 'discrete mode', 'தனிப்பட்ட', 'प्राइवेट'])) {
      return const VoiceIntent(IntentType.privateModeOn);
    }

    // --- Reports / insights reading ---
    if (_hasAny(t, ['report', 'summary', 'அறிக்கை', 'रिपोर्ट']) || (_hasAny(t, ['read']) && _hasAny(t, ['insights', 'stats']))) {
      return const VoiceIntent(IntentType.readReport);
    }

    // --- Period start / end ---
    final started = _hasAny(t, ['started', 'start', 'starts', 'began', 'begun', 'came', 'arrived', 'got my', 'தொடங்கியது', 'தொடங்கிச்சு', 'தொடங்கிவிட்டது', 'ஆரம்பம்', 'ஆரம்பித்தது', 'வந்தது', 'வந்துருச்சு', 'வந்துவிட்டது', 'शुरू', 'आ गया', 'आए', 'आया']);
    final ended = _hasAny(t, ['ended', 'end', 'stopped', 'over', 'finished', 'done', 'முடிந்தது', 'முடிஞ்சது', 'முடிந்துவிட்டது', 'நின்றது', 'நின்னுடுச்சு', 'खत्म', 'ख़त्म', 'बंद', 'रुक गया']);
    final asksWhen = _hasAny(t, ['when', 'next', 'expected', 'due', 'எப்போது', 'எப்ப', 'எப்பொழுது', 'அடுத்த', 'कब', 'अगला', 'अगली']);
    final question = _hasAny(t, ['when', 'எப்போது', 'எப்ப', 'कब']) || RegExp(r'[?？؟]$').hasMatch(raw.trim());

    if (_hasAny(t, ['how many days', 'days left', 'days until', 'days to go', 'எத்தனை நாள்', 'कितने दिन'])) {
      return const VoiceIntent(IntentType.daysLeft);
    }
    if (mentionsPeriod && asksWhen && (question || !started && !ended)) return const VoiceIntent(IntentType.nextPeriod);
    if ((mentionsPeriod || _hasAny(t, ['got my'])) && ended) return VoiceIntent(IntentType.periodEnded, day: _day(t, now));
    if ((mentionsPeriod || _hasAny(t, ['got my'])) && started) return VoiceIntent(IntentType.periodStarted, day: _day(t, now));

    // --- Flow & spotting ---
    if (_hasAny(t, ['spotting', 'spot', 'ஸ்பாட்டிங்', 'लाइट स्पॉटिंग', 'स्पॉटिंग', 'धब्बे'])) {
      return VoiceIntent(IntentType.logSpotting, day: _day(t, now));
    }
    if (_hasAny(t, ['flow', 'bleeding', 'ரத்தப்போக்கு', 'உதிரப்போக்கு', 'प्रवाह', 'ब्लीडिंग', 'फ्लो'])) {
      FlowLevel? f;
      if (_hasAny(t, ['very heavy', 'super heavy', 'extremely heavy', 'மிக அதிகம்', 'बहुत ज़्यादा', 'बहुत ज्यादा'])) {
        f = FlowLevel.veryHeavy;
      } else if (_hasAny(t, ['heavy', 'அதிகம்', 'அதிகமா', 'ज़्यादा', 'ज्यादा', 'भारी'])) {
        f = FlowLevel.heavy;
      } else if (_hasAny(t, ['medium', 'moderate', 'normal', 'நடுத்தர', 'சாதாரண', 'मध्यम', 'सामान्य'])) {
        f = FlowLevel.medium;
      } else if (_hasAny(t, ['light', 'little', 'குறைவு', 'குறைவா', 'हल्का', 'कम'])) {
        f = FlowLevel.light;
      }
      if (f != null) return VoiceIntent(IntentType.logFlow, flow: f, day: _day(t, now));
    }

    // --- Symptoms (checked before moods: "I feel sick" is nausea) ---
    for (final e in _symptoms.entries) {
      if (_hasAny(t, e.value)) return VoiceIntent(IntentType.logSymptom, key: e.key, day: _day(t, now));
    }
    if (_hasAny(t, ['feel', 'feeling', 'am', "i'm", 'im', 'உணர்கிறேன்', 'இருக்கு', 'இருக்கிறது', 'महसूस', 'हूँ', 'हूं'])) {
      for (final e in _moods.entries) {
        if (_hasAny(t, e.value)) return VoiceIntent(IntentType.logMood, key: e.key, day: _day(t, now));
      }
    }

    // --- Navigation ---
    final open = _hasAny(t, ['open', 'show', 'go to', 'take me', 'display', 'view', 'திற', 'காட்டு', 'खोलो', 'खोलें', 'दिखाओ', 'दिखाएं']);
    for (final e in _screens.entries) {
      if (_hasAny(t, e.value) && (open || t.split(' ').length <= 2)) return VoiceIntent(IntentType.navigate, key: e.key);
    }

    // --- A bare time answers a pending question ("seven in the morning") ---
    final time = _time(t);
    if (time != null) return VoiceIntent(IntentType.provideTime, hour: time.$1, minute: time.$2);
    final off = _offsetDays(t);
    if (off != null) return VoiceIntent(IntentType.setReminder, offsetDays: off);

    // Bare mood words ("tired", "happy")
    for (final e in _moods.entries) {
      if (t.split(' ').length <= 3 && _hasAny(t, e.value)) return VoiceIntent(IntentType.logMood, key: e.key, day: now);
    }

    return const VoiceIntent(IntentType.unknown);
  }

  static DateTime _day(String t, DateTime now) {
    if (_hasAny(t, ['day before yesterday', 'முந்தாநாள்', 'முந்தா நாள்', 'परसों'])) return addDays(now, -2);
    if (_hasAny(t, ['yesterday', 'last night', 'நேற்று', 'நேத்து', 'कल'])) return addDays(now, -1);
    final ago = RegExp(r'(\S+) days? ago').firstMatch(t);
    if (ago != null) {
      final n = _num(ago.group(1)!);
      if (n != null && n < 60) return addDays(now, -n);
    }
    final ta = RegExp(r'(\S+) நாட்களுக்கு முன்').firstMatch(t);
    if (ta != null && !_hasAny(t, ['நினைவூட்டு'])) {
      final n = _num(ta.group(1)!);
      if (n != null) return addDays(now, -n);
    }
    final hi = RegExp(r'(\S+) दिन पहले').firstMatch(t);
    if (hi != null && !_hasAny(t, ['याद'])) {
      final n = _num(hi.group(1)!);
      if (n != null) return addDays(now, -n);
    }
    return now;
  }

  static int? _offsetDays(String t) {
    if (_hasAny(t, ['on the day', 'same day', 'on the expected date', 'that day', 'அன்று', 'उसी दिन'])) return 0;
    if (_hasAny(t, ['day before', 'a day before', 'one day before', 'முந்தைய நாள்', 'एक दिन पहले'])) return 1;
    final en = RegExp(r'(\S+) days? (before|early|earlier|ahead|prior)').firstMatch(t);
    if (en != null) return _num(en.group(1)!);
    final ta = RegExp(r'(\S+) (நாட்களுக்கு|நாள்) முன்').firstMatch(t);
    if (ta != null) return _num(ta.group(1)!);
    final hi = RegExp(r'(\S+) दिन पहले').firstMatch(t);
    if (hi != null) return _num(hi.group(1)!);
    if (_hasAny(t, ['a week before', 'one week before', 'week before'])) return 7;
    return null;
  }

  /// Returns (hour, minute) in 24h, or null.
  static (int, int)? _time(String t) {
    final pm = _hasAny(t, ['pm', 'p m', 'evening', 'at night', 'tonight', 'afternoon', 'மாலை', 'இரவு', 'மதியம்', 'शाम', 'रात', 'दोपहर']);
    final am = _hasAny(t, ['am', 'a m', 'morning', 'காலை', 'सुबह']);
    if (_hasAny(t, ['noon', 'midday'])) return (12, 0);
    if (_hasAny(t, ['midnight'])) return (0, 0);

    int adjust(int h) {
      if (pm && h < 12) return h + 12;
      if (am && h == 12) return 0;
      return h;
    }

    final digits = RegExp(r'(?:^| |at )(\d{1,2})(?:[: ](\d{2}))?(?= ?(am|pm|a m|p m|o clock|oclock|in|at|மணி|बजे|$| ))').allMatches(t);
    for (final m in digits) {
      final h = int.parse(m.group(1)!);
      final min = m.group(2) == null ? 0 : int.parse(m.group(2)!);
      final after = t.substring(m.end).trimLeft();
      final looksLikeTime = am || pm || m.group(2) != null || after.startsWith('o clock') || after.startsWith('oclock') ||
          after.startsWith('மணி') || after.startsWith('बजे') || t.contains('at $h');
      if (h <= 23 && min < 60 && looksLikeTime && !RegExp('^$h days?').hasMatch(t.substring(m.start).trim())) {
        return (adjust(h), min);
      }
    }
    // Word numbers: "seven in the morning", "half past seven", "காலை ஏழு மணி", "सुबह सात बजे"
    final half = RegExp(r'half past (\S+)').firstMatch(t);
    if (half != null) {
      final h = _num(half.group(1)!);
      if (h != null && h <= 12) return (adjust(h), 30);
    }
    for (final w in t.split(' ')) {
      final idx = t.indexOf(w);
      final rest = t.substring(idx + w.length).trimLeft();
      final n = _numbers[w];
      if (n == null || n > 12 || w == 'a' || w == 'an') continue;
      final timeWord = rest.startsWith('o clock') || rest.startsWith('oclock') || rest.startsWith('in the') || rest.startsWith('at night') ||
          rest.startsWith('am') || rest.startsWith('pm') || rest.startsWith('மணி') || rest.startsWith('बजे') || rest.isEmpty;
      if ((timeWord || am || pm) && !rest.startsWith('day') && !rest.startsWith('நாட்') && !rest.startsWith('நாள்') && !rest.startsWith('दिन')) {
        if (rest.isEmpty && !(am || pm)) continue;
        return (adjust(n), 0);
      }
    }
    return null;
  }
}
