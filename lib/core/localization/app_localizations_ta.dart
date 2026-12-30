// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class LTa extends L {
  LTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'உங்கள் சொந்த தாளத்தில் மலருங்கள்.';

  @override
  String get byBanianTree => 'BanianTree வழங்கும்';

  @override
  String get onbWelcomeTitle => 'BloomCycle-க்கு வரவேற்கிறோம்';

  @override
  String get onbWelcomeBody => 'உங்கள் ஒவ்வொரு கட்டத்துக்கும் ஒரு சிறு அக்கறை.';

  @override
  String get onbWelcomePrivacy =>
      'கணக்கு தேவையில்லை. எல்லாமே இந்த போனில் மட்டுமே இருக்கும்.';

  @override
  String get onbStart => 'தொடங்கலாம்';

  @override
  String get onbLastTitle => 'உங்கள் கடைசி மாதவிடாய் எப்போது தொடங்கியது?';

  @override
  String get onbLastHint => 'ஒரு நாளைத் தட்டவும். தோராயமான நாள் போதும்.';

  @override
  String get onbLastDontRemember => 'எனக்கு நினைவில்லை';

  @override
  String get onbLengthTitle =>
      'உங்கள் மாதவிடாய் பொதுவாக எத்தனை நாட்கள் இருக்கும்?';

  @override
  String get onbCycleTitle =>
      'இரண்டு மாதவிடாய்களுக்கு இடையே பொதுவாக எத்தனை நாட்கள் இருக்கும்?';

  @override
  String get onbCycleHint =>
      'ஒரு மாதவிடாயின் முதல் நாளிலிருந்து அடுத்த மாதவிடாயின் முதல் நாள் வரை எண்ணுங்கள்.';

  @override
  String get notSure => 'எனக்குத் தெரியவில்லை';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்கள்',
      one: '1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'உங்களுக்கு எப்படி நினைவூட்ட வேண்டும்?';

  @override
  String get onbRemindHint => 'இதை எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get styleSound => 'ஒலி';

  @override
  String get styleVoice => 'குரல்';

  @override
  String get styleVibration => 'அதிர்வு';

  @override
  String get styleSilent => 'சத்தமில்லா அறிவிப்பு';

  @override
  String get onbReadyTitle => 'மலரத் தயாராகிவிட்டீர்கள்!';

  @override
  String get onbReadyBody =>
      'விரும்பியதை, விரும்பும்போது பதிவு செய்யுங்கள். நீங்கள் பதிவு செய்யச் செய்ய கணிப்புகள் மேம்படும்.';

  @override
  String get onbOpen => 'BloomCycle-ஐத் திறக்கவும்';

  @override
  String get next => 'அடுத்து';

  @override
  String get skip => 'தவிர்';

  @override
  String get back => 'பின்செல்';

  @override
  String get done => 'முடிந்தது';

  @override
  String get save => 'சேமி';

  @override
  String get cancel => 'ரத்து செய்';

  @override
  String get delete => 'நீக்கு';

  @override
  String get edit => 'திருத்து';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get close => 'மூடு';

  @override
  String get yes => 'ஆம்';

  @override
  String get no => 'இல்லை';

  @override
  String get continueLabel => 'தொடரவும்';

  @override
  String get learnMore => 'மேலும் அறிக';

  @override
  String get navToday => 'இன்று';

  @override
  String get navCalendar => 'நாட்காட்டி';

  @override
  String get navInsights => 'பார்வைகள்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get askBloom => 'BloomCycle-இடம் கேளுங்கள்';

  @override
  String get voiceButtonLabel => 'குரல் உதவியாளர்';

  @override
  String get goodMorning => 'காலை வணக்கம்';

  @override
  String get goodAfternoon => 'மதிய வணக்கம்';

  @override
  String get goodEvening => 'மாலை வணக்கம்';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'இது உங்கள் மாதவிடாயின் $n-வது நாள்.';
  }

  @override
  String cycleDayLine(int n) {
    return 'சுழற்சி நாள் $n';
  }

  @override
  String get takeItEasy => 'இன்று உங்கள் வேகத்தில் நிதானமாக இருங்கள்.';

  @override
  String get notifications => 'அறிவிப்புகள்';

  @override
  String get nextExpectedIn => 'உங்கள் அடுத்த மாதவிடாய் எதிர்பார்க்கப்படுவது';

  @override
  String get nextWindow => 'உங்கள் அடுத்த மாதவிடாய் தொடங்கக்கூடிய காலம்';

  @override
  String nextAround(String date) {
    return 'சுமார் $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'உங்கள் மாதவிடாய் எந்த நாளிலும் தொடங்கலாம்';

  @override
  String get maybeLate => 'உங்கள் மாதவிடாய் சற்று தாமதமாகலாம்';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'கணிப்பை விட $n நாட்கள் தாண்டியுள்ளது',
      one: 'கணிப்பை விட 1 நாள் தாண்டியுள்ளது',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'மன அழுத்தம், பயணம், தூக்கம் போன்ற பல காரணங்களால் சுழற்சி மாறலாம். கவலையாக இருந்தால், மருத்துவர் உதவ முடியும்.';

  @override
  String onPeriodTitle(int n) {
    return 'மாதவிடாய் நாள் $n';
  }

  @override
  String get logEndHint =>
      'முடிந்ததும் \"மாதவிடாய் முடிந்தது\" என்பதைத் தட்டவும்.';

  @override
  String get noDataTitle => 'உங்கள் தாளத்தைத் தொடங்கலாம்';

  @override
  String get noDataBody =>
      'மாதவிடாய் வரும்போது பதிவு செய்யுங்கள், BloomCycle கற்றுக்கொள்ளத் தொடங்கும்.';

  @override
  String get pausedTitle => 'கணிப்புகள் இடைநிறுத்தப்பட்டுள்ளன';

  @override
  String get pausedBody =>
      'நீங்கள் எதையும் பதிவு செய்யலாம். அமைப்புகளில் கணிப்புகளை மீண்டும் இயக்கலாம்.';

  @override
  String get learningNote =>
      'உங்கள் தாளத்தை இன்னும் கற்றுக்கொண்டிருக்கிறோம். நீங்கள் மேலும் பதிவு செய்யும்போது கணிப்புகள் மாறலாம்.';

  @override
  String get estimateNote =>
      'நீங்கள் பதிவு செய்த மாதவிடாய்களின் அடிப்படையிலான கணிப்பு — உறுதியானது அல்ல.';

  @override
  String get irregularNote =>
      'உங்கள் சுழற்சிகள் மாறுபடுவதால், இந்த வரம்பு சற்று அகலமாக உள்ளது.';

  @override
  String get logPeriod => 'மாதவிடாயைப் பதிவு செய்';

  @override
  String get periodEnded => 'மாதவிடாய் முடிந்தது';

  @override
  String get phaseMenstrual => 'மாதவிடாய்';

  @override
  String get phaseFollicular => 'ஃபாலிகுலர் கட்டம்';

  @override
  String get phaseOvulation => 'கருமுட்டை வெளியீடு (கணிப்பு)';

  @override
  String get phaseLuteal => 'லூட்டியல் கட்டம்';

  @override
  String get currentPhase => 'தற்போதைய கட்டம்';

  @override
  String get avgCycleShort => 'சராசரி சுழற்சி';

  @override
  String get howFeeling => 'இன்று எப்படி உணர்கிறீர்கள்?';

  @override
  String get logMore => 'மேலும்';

  @override
  String get upcomingReminder => 'அடுத்த நினைவூட்டல்';

  @override
  String get noReminders => 'இன்னும் நினைவூட்டல்கள் இல்லை';

  @override
  String get addReminder => 'நினைவூட்டலைச் சேர்';

  @override
  String get water => 'தண்ணீர்';

  @override
  String get sleep => 'தூக்கம்';

  @override
  String get energy => 'ஆற்றல்';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n டம்ளர்கள்',
      one: '1 டம்ளர்',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h மணி';
  }

  @override
  String get tapToLog => 'பதிவு செய்ய தட்டவும்';

  @override
  String get energyLow => 'குறைவு';

  @override
  String get energyOk => 'பரவாயில்லை';

  @override
  String get energyHigh => 'அதிகம்';

  @override
  String get logPeriodTitle => 'உங்கள் மாதவிடாயைப் பதிவு செய்யுங்கள்';

  @override
  String get periodStartedOn => 'தொடங்கிய நாள்';

  @override
  String get today => 'இன்று';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get pickDate => 'தேதியைத் தேர்ந்தெடு';

  @override
  String get flow => 'இரத்தப்போக்கு';

  @override
  String get flowLight => 'குறைவு';

  @override
  String get flowMedium => 'நடுத்தரம்';

  @override
  String get flowHeavy => 'அதிகம்';

  @override
  String get flowVeryHeavy => 'மிக அதிகம்';

  @override
  String get spotting => 'லேசான கறை';

  @override
  String get spottingHint =>
      'லேசான கறை உங்கள் மாதவிடாயிலிருந்து தனியாகப் பதிவு செய்யப்படும்.';

  @override
  String get periodLogged =>
      'மாதவிடாய் பதிவானது. இன்று உங்களை நன்றாகக் கவனித்துக்கொள்ளுங்கள்.';

  @override
  String get periodEndedSaved => 'மாதவிடாய் முடிவு சேமிக்கப்பட்டது.';

  @override
  String alreadyOnPeriod(String date) {
    return '$date அன்று தொடங்கிய மாதவிடாயை ஏற்கனவே பதிவு செய்துள்ளீர்கள்.';
  }

  @override
  String get dateInFuture =>
      'எதிர்கால தேதிக்கு மாதவிடாயைப் பதிவு செய்ய முடியாது.';

  @override
  String get heavyCare =>
      'மிக அதிக இரத்தப்போக்கு (ஒவ்வொரு மணி நேரமும் பேட் அல்லது டாம்பன் நனைவது) அல்லது மயக்கம் வருவது போல் இருந்தால், விரைவில் மருத்துவரைப் பாருங்கள்.';

  @override
  String get feelingsTitle => 'இன்று எப்படி இருக்கிறீர்கள்?';

  @override
  String get mood => 'மனநிலை';

  @override
  String get symptoms => 'அறிகுறிகள்';

  @override
  String get lifestyle => 'வாழ்க்கை முறை';

  @override
  String get notes => 'தனிப்பட்ட குறிப்பு';

  @override
  String get notesHint => 'இதை நீங்கள் மட்டுமே பார்க்க முடியும்.';

  @override
  String get severity => 'எவ்வளவு தீவிரம்?';

  @override
  String get mild => 'லேசானது';

  @override
  String get moderate => 'மிதமானது';

  @override
  String get severe => 'கடுமையானது';

  @override
  String get addCustomSymptom => 'நீங்களே சேர்க்கவும்';

  @override
  String get customSymptomHint => 'எ.கா. கால் வலி';

  @override
  String get saved => 'சேமிக்கப்பட்டது';

  @override
  String get severePainCare =>
      'அன்றாட வேலைகளைச் செய்ய விடாத கடுமையான வலி இருந்தால், மருத்துவரிடம் பேசுவது நல்லது.';

  @override
  String get exercise => 'உடற்பயிற்சி';

  @override
  String get appetite => 'பசி';

  @override
  String get cravings => 'சாப்பிட ஆசை';

  @override
  String minutes(int n) {
    return '$n நிமி';
  }

  @override
  String get moodHappy => 'மகிழ்ச்சி';

  @override
  String get moodCalm => 'அமைதி';

  @override
  String get moodEnergetic => 'உற்சாகம்';

  @override
  String get moodEmotional => 'உணர்ச்சிவசம்';

  @override
  String get moodSad => 'சோகம்';

  @override
  String get moodIrritated => 'எரிச்சல்';

  @override
  String get moodStressed => 'மன அழுத்தம்';

  @override
  String get moodTired => 'சோர்வு';

  @override
  String get symCramps => 'வயிற்றுப் பிடிப்பு';

  @override
  String get symHeadache => 'தலைவலி';

  @override
  String get symBackPain => 'முதுகு வலி';

  @override
  String get symBloating => 'வயிறு உப்புசம்';

  @override
  String get symAcne => 'முகப்பரு';

  @override
  String get symFatigue => 'களைப்பு';

  @override
  String get symNausea => 'குமட்டல்';

  @override
  String get symBreastTenderness => 'மார்பக வலி';

  @override
  String get symDizziness => 'தலைச்சுற்றல்';

  @override
  String get calendarTitle => 'நாட்காட்டி';

  @override
  String get jumpToday => 'இன்று';

  @override
  String get prevMonth => 'முந்தைய மாதம்';

  @override
  String get nextMonth => 'அடுத்த மாதம்';

  @override
  String get legendRecorded => 'மாதவிடாய்';

  @override
  String get legendPredicted => 'கணிப்பு';

  @override
  String get legendSpotting => 'லேசான கறை';

  @override
  String get legendSymptoms => 'பதிவானவை';

  @override
  String get legendReminder => 'நினைவூட்டல்';

  @override
  String get legendFertile => 'கருவுறும் காலம் (கணிப்பு)';

  @override
  String get daySummaryEmpty => 'இந்த நாளுக்கு எதுவும் பதிவாகவில்லை.';

  @override
  String get logThisDay => 'உணர்வுகளைப் பதிவு செய்';

  @override
  String get startPeriodHere => 'இந்த நாளில் மாதவிடாய் தொடங்கியது';

  @override
  String get endPeriodHere => 'இந்த நாளில் மாதவிடாய் முடிந்தது';

  @override
  String get predictedDay => 'கணிக்கப்பட்ட மாதவிடாய் நாள்';

  @override
  String get fertileDay =>
      'கணிக்கப்பட்ட கருவுறும் நாள் — கருத்தடைக்குப் பயன்படுத்த வேண்டாம்';

  @override
  String get cellRecorded => 'மாதவிடாய்';

  @override
  String get cellPredicted => 'கணிக்கப்பட்ட மாதவிடாய்';

  @override
  String get cellSpotting => 'லேசான கறை';

  @override
  String get cellLogged => 'குறிப்புகள் உள்ளன';

  @override
  String get cellToday => 'இன்று';

  @override
  String get insightsTitle => 'பார்வைகள்';

  @override
  String get range3 => '3 மாதங்கள்';

  @override
  String get range6 => '6 மாதங்கள்';

  @override
  String get range12 => '1 ஆண்டு';

  @override
  String get rangeAll => 'அனைத்தும்';

  @override
  String get avgCycle => 'சராசரி சுழற்சி';

  @override
  String get avgPeriod => 'சராசரி மாதவிடாய்';

  @override
  String get variability => 'மாறுபாடு';

  @override
  String variabilityValue(int n) {
    return '± $n நாட்கள்';
  }

  @override
  String insightAvgCycle(int n) {
    return 'உங்கள் சராசரி சுழற்சி நீளம் $n நாட்கள்.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'உங்கள் மாதவிடாய் பொதுவாக சுமார் $n நாட்கள் இருக்கும்.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'உங்கள் கடைசி $n மாதவிடாய்களில் $k முறை $symptom பதிவு செய்துள்ளீர்கள்.';
  }

  @override
  String insightVaries(int n) {
    return 'உங்கள் சுழற்சி நீளம் அதிகபட்சம் $n நாட்கள் வரை மாறுபட்டுள்ளது.';
  }

  @override
  String get insightUnusual =>
      'உங்கள் சமீபத்திய சுழற்சிகள் வழக்கமான 21–45 நாட்களுக்கு வெளியே உள்ளன. இது உங்களுக்கு இயல்பாக இருக்கலாம் — தொடர்ந்து இப்படி நடந்தால், மருத்துவரிடம் சொல்வது நல்லது.';

  @override
  String get insightsEmpty =>
      'முதல் சுழற்சி பார்வைகளைக் காண இரண்டு மாதவிடாய்களைப் பதிவு செய்யுங்கள்.';

  @override
  String get recentCycles => 'சமீபத்திய சுழற்சிகள்';

  @override
  String cycleBarLabel(String date, int n) {
    return '$date அன்று தொடங்கிய சுழற்சி: $n நாட்கள்';
  }

  @override
  String get currentCycle => 'இப்போது';

  @override
  String get commonSymptoms => 'பொதுவான அறிகுறிகள்';

  @override
  String get moodPatterns => 'மனநிலைகள்';

  @override
  String get energyPatterns => 'ஆற்றல்';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n முறை',
      one: 'ஒரு முறை',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'கேளுங்கள்';

  @override
  String get cycleHistory => 'சுழற்சி வரலாறு';

  @override
  String get notDiagnosis =>
      'இவை நீங்கள் பதிவு செய்தவற்றிலிருந்து வரும் போக்குகள், மருத்துவ முடிவுகள் அல்ல.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்கள்',
      one: '1 நாள்',
    );
    return '$_temp0 மாதவிடாய்';
  }

  @override
  String get ongoing => 'நடந்துகொண்டிருக்கிறது';

  @override
  String get deletePeriodQ => 'இந்த மாதவிடாயை நீக்கவா?';

  @override
  String get deletePeriodBody =>
      'இது பதிவை நீக்கி உங்கள் கணிப்புகளைப் புதுப்பிக்கும்.';

  @override
  String get periodDeleted => 'மாதவிடாய் நீக்கப்பட்டது';

  @override
  String get editPeriod => 'மாதவிடாயைத் திருத்து';

  @override
  String get startDate => 'தொடக்கம்';

  @override
  String get endDate => 'முடிவு';

  @override
  String get noEndYet => 'இன்னும் முடியவில்லை';

  @override
  String get healthReport => 'உடல்நல அறிக்கை';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'கேட்கிறேன்…';

  @override
  String get voiceTapToSpeak => 'பூவைத் தட்டிப் பேசுங்கள்';

  @override
  String get voiceThinking => 'ஒரு நிமிடம்…';

  @override
  String get voiceTypeInstead => 'தட்டச்சு செய்யவும்';

  @override
  String get voiceTypeHint => 'எ.கா. இன்று என் மாதவிடாய் தொடங்கியது';

  @override
  String get voiceStop => 'நிறுத்து';

  @override
  String get voiceRepeat => 'மீண்டும் சொல்';

  @override
  String get voiceStopSpeaking => 'பேசுவதை நிறுத்து';

  @override
  String get voiceUnavailable =>
      'இந்தச் சாதனத்தில் இப்போது குரல் வசதி இல்லை. நீங்கள் தட்டச்சு செய்யலாம்.';

  @override
  String get voiceMicDenied =>
      'மைக்ரோஃபோன் அனுமதி முடக்கப்பட்டுள்ளது. நீங்கள் தட்டச்சு செய்யலாம், அல்லது போன் அமைப்புகளில் மைக்ரோஃபோனை அனுமதிக்கலாம்.';

  @override
  String get voiceOnDevice => 'பேச்சு இந்த போனிலேயே செயலாக்கப்படுகிறது.';

  @override
  String get voiceProvider =>
      'பேச்சு உங்கள் போனின் பேச்சுச் சேவையால் (Google அல்லது Apple) செயலாக்கப்படுகிறது, இணையத்தைப் பயன்படுத்தலாம். BloomCycle ஒலிப்பதிவையோ நீங்கள் சொன்னதையோ ஒருபோதும் சேமிப்பதில்லை.';

  @override
  String get voiceExamples => 'இப்படிச் சொல்லிப் பாருங்கள்';

  @override
  String get voiceEx1 => 'இன்று என் மாதவிடாய் தொடங்கியது';

  @override
  String get voiceEx2 => 'என் அடுத்த மாதவிடாய் எப்போது?';

  @override
  String get voiceEx3 => 'எனக்கு வயிற்றுப் பிடிப்பு இருக்கிறது';

  @override
  String get voiceEx4 => 'இரண்டு நாட்களுக்கு முன் நினைவூட்டு';

  @override
  String get rNotUnderstood =>
      'மன்னிக்கவும், எனக்குப் புரியவில்லை. \"இன்று என் மாதவிடாய் தொடங்கியது\" அல்லது \"என் அடுத்த மாதவிடாய் எப்போது?\" போன்று சொல்லலாம்.';

  @override
  String rPeriodStarted(String when) {
    return 'சரி. $when தொடங்கிய உங்கள் மாதவிடாயைப் பதிவு செய்துள்ளேன். உங்களைக் கவனித்துக்கொள்ளுங்கள்.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'சரி, உங்கள் மாதவிடாய் $when முடிந்ததைக் குறித்துக்கொண்டேன்.';
  }

  @override
  String get rNoOpenPeriod =>
      'நடந்துகொண்டிருக்கும் மாதவிடாய் எதுவும் இல்லை. முதலில் ஒன்றைப் பதிவு செய்ய விரும்புகிறீர்களா?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்களில்',
      one: '1 நாளில்',
      zero: 'இன்று',
    );
    return 'உங்கள் அடுத்த மாதவிடாய் $_temp0, சுமார் $date அன்று தொடங்கும் எனக் கணிக்கப்படுகிறது.';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'உங்கள் அடுத்த மாதவிடாய் $from முதல் $to வரையிலான நாட்களில் தொடங்கலாம். உங்கள் தாளத்தை இன்னும் கற்றுக்கொண்டிருக்கிறேன்.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'சுமார் $n நாட்கள் உள்ளன.',
      one: 'சுமார் 1 நாள் உள்ளது.',
      zero: 'உங்கள் மாதவிடாய் இன்று தொடங்கலாம்.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்கள்',
      one: '1 நாள்',
    );
    return 'உங்கள் மாதவிடாய் சற்று தாமதமாகலாம் — கணிப்பை விட $_temp0 தாண்டியுள்ளது.';
  }

  @override
  String rOnPeriod(int n) {
    return 'இது உங்கள் மாதவிடாயின் $n-வது நாள்.';
  }

  @override
  String get rNoData =>
      'இன்னும் போதுமான தகவல் இல்லை. மாதவிடாய் வரும்போது பதிவு செய்யுங்கள், நான் கணிக்கத் தொடங்குவேன்.';

  @override
  String get rPaused => 'கணிப்புகள் இப்போது இடைநிறுத்தப்பட்டுள்ளன.';

  @override
  String get rDiscreet => 'திரையில் காட்டியுள்ளேன்.';

  @override
  String rLoggedSymptom(String what) {
    return 'குறித்துக்கொண்டேன்: இன்று $what. விரைவில் நலமடைய வாழ்த்துகள்.';
  }

  @override
  String rLoggedMood(String what) {
    return 'நீங்கள் $what உணர்வதைக் குறித்துக்கொண்டேன்.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'சரி, இன்றைக்கு $what இரத்தப்போக்கு பதிவானது.';
  }

  @override
  String get rLoggedSpotting => 'லேசான கறை பதிவானது.';

  @override
  String get rAskTime => 'எந்த நேரத்தில் நினைவூட்ட வேண்டும்?';

  @override
  String get rAskDays =>
      'மாதவிடாய்க்கு எத்தனை நாட்கள் முன்பு நினைவூட்ட வேண்டும்?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'எதிர்பார்க்கப்படும் மாதவிடாய்க்கு $n நாட்கள் முன்பு',
      one: 'எதிர்பார்க்கப்படும் மாதவிடாய்க்கு 1 நாள் முன்பு',
      zero: 'எதிர்பார்க்கப்படும் மாதவிடாய் நாளன்று',
    );
    return 'உங்கள் நினைவூட்டல் $time மணிக்கு அமைக்கப்பட்டது, $_temp0.';
  }

  @override
  String rOpening(String screen) {
    return '$screen திறக்கப்படுகிறது.';
  }

  @override
  String get rPrivateOn =>
      'தனிப்பட்ட பயன்முறை இயக்கத்தில் உள்ளது. அறிவிப்புகளும் குரல் நினைவூட்டல்களும் உங்கள் சுழற்சியைக் குறிப்பிடாது.';

  @override
  String get rUndone => 'சரி — அதைச் செயல்தவிர்த்துவிட்டேன்.';

  @override
  String get rNothingToUndo => 'செயல்தவிர்க்க எதுவும் இல்லை.';

  @override
  String get rCancelled => 'சரி, ரத்து செய்யப்பட்டது.';

  @override
  String get rSaved => 'சேமிக்கப்பட்டது.';

  @override
  String get rHelp =>
      'நீங்கள் மாதவிடாயைப் பதிவு செய்யலாம், அது எப்போது வரும் எனக் கேட்கலாம், உங்கள் உணர்வைப் பதிவு செய்யலாம், நினைவூட்டல் அமைக்கலாம், அல்லது எந்தத் திரையையும் திறக்கலாம். \"எனக்குத் தலைவலி\" அல்லது \"என் நாட்காட்டியைக் காட்டு\" என்று சொல்லிப் பாருங்கள்.';

  @override
  String get rReportIntro => 'இதோ உங்கள் சுருக்கம்.';

  @override
  String get rChangeSound => 'இதோ நினைவூட்டல் ஒலிகள். கேட்க ஒன்றைத் தட்டவும்.';

  @override
  String get remindersTitle => 'நினைவூட்டல்கள்';

  @override
  String get remindersEmpty =>
      'நீங்கள் விரும்பும்போது மட்டும், மென்மையான நினைவூட்டல்கள்.';

  @override
  String get newReminder => 'புதிய நினைவூட்டல்';

  @override
  String get editReminder => 'நினைவூட்டலைத் திருத்து';

  @override
  String get reminderType => 'எதற்காக?';

  @override
  String get kindUpcoming => 'மாதவிடாய்க்கு முன்பு';

  @override
  String get kindStart => 'எதிர்பார்க்கப்படும் மாதவிடாய் நாள்';

  @override
  String get kindEndCheckin => 'மாதவிடாய் முடிவு சரிபார்ப்பு';

  @override
  String get kindDailyLog => 'தினசரி சரிபார்ப்பு';

  @override
  String get kindHydration => 'தண்ணீர் குடியுங்கள்';

  @override
  String get kindMedication => 'மருந்து';

  @override
  String get kindWellness => 'எனக்கான ஒரு நிமிடம்';

  @override
  String get kindCustom => 'தனிப்பயன்';

  @override
  String get kindFertile => 'கருவுறும் காலம் (கணிப்பு)';

  @override
  String get whenLabel => 'எப்போது?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்கள் முன்பு',
      one: '1 நாள் முன்பு',
      zero: 'எதிர்பார்க்கப்படும் நாளன்று',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'தினமும்';

  @override
  String get onDate => 'ஒரு தேதியில்';

  @override
  String get timeLabel => 'நேரம்';

  @override
  String get deliveryLabel => 'உங்களை எப்படி அடைய வேண்டும்?';

  @override
  String get soundLabel => 'ஒலி';

  @override
  String get labelLabel => 'பெயர் (விருப்பத்தேர்வு)';

  @override
  String get medicationHint => 'எ.கா. இரும்புச்சத்து மாத்திரை';

  @override
  String get reminderSaved => 'நினைவூட்டல் சேமிக்கப்பட்டது';

  @override
  String get reminderDeleted => 'நினைவூட்டல் நீக்கப்பட்டது';

  @override
  String get deleteReminderQ => 'இந்த நினைவூட்டலை நீக்கவா?';

  @override
  String get notifPermissionDenied =>
      'BloomCycle-க்கான அறிவிப்புகள் முடக்கப்பட்டுள்ளதால் நினைவூட்டல்கள் தோன்றாது. போன் அமைப்புகளில் அவற்றை இயக்கலாம்.';

  @override
  String get openPhoneSettings => 'போன் அமைப்புகளைத் திற';

  @override
  String get notificationHistory => 'அறிவிப்பு வரலாறு';

  @override
  String get historyEmpty => 'நீங்கள் பெற்ற நினைவூட்டல்கள் இங்கே தோன்றும்.';

  @override
  String get histDelivered => 'அனுப்பப்பட்டது';

  @override
  String get histOpened => 'திறக்கப்பட்டது';

  @override
  String get histSnoozed => 'தள்ளிவைக்கப்பட்டது';

  @override
  String get histDismissed => 'நிராகரிக்கப்பட்டது';

  @override
  String get diagnostics => 'நினைவூட்டல் சரிபார்ப்பு';

  @override
  String get diagNotifications => 'அறிவிப்புகள் அனுமதிக்கப்பட்டுள்ளன';

  @override
  String get diagExact => 'துல்லியமான நேரம் (அலாரங்கள் & நினைவூட்டல்கள்)';

  @override
  String get diagExactHint =>
      'இது இல்லாவிட்டால், பேட்டரியைச் சேமிக்க Android நினைவூட்டல்களைச் சில நிமிடங்கள் தாமதமாக அனுப்பலாம்.';

  @override
  String get diagPending => 'திட்டமிடப்பட்ட நினைவூட்டல்கள்';

  @override
  String get diagTimezone => 'நேர மண்டலம்';

  @override
  String get diagBattery =>
      'நினைவூட்டல்கள் தாமதமாக வந்தால், போன் அமைப்புகளில் BloomCycle-இன் பேட்டரி பயன்பாட்டை \"கட்டுப்பாடற்றது\" (Unrestricted) என அமைக்கவும்.';

  @override
  String get diagIosFocus =>
      'iPhone-இல் Focus மற்றும் சைலண்ட் பயன்முறை நினைவூட்டல்களை மறைக்கலாம் அல்லது ஒலியடக்கலாம். Focus அமைப்புகளில் BloomCycle-ஐ அனுமதிக்கலாம்.';

  @override
  String get sendTest => 'சோதனை நினைவூட்டல் அனுப்பு';

  @override
  String get testSent => 'சோதனை நினைவூட்டல் அனுப்பப்பட்டது';

  @override
  String get allow => 'அனுமதி';

  @override
  String get on => 'இயக்கம்';

  @override
  String get off => 'முடக்கம்';

  @override
  String get unknown => 'தெரியவில்லை';

  @override
  String get quietHours => 'அமைதி நேரம்';

  @override
  String get quietHoursHint =>
      'அமைதி நேரத்தில் வரும் நினைவூட்டல்கள் அது முடிந்ததும் வரும்.';

  @override
  String get from => 'முதல்';

  @override
  String get to => 'வரை';

  @override
  String get snooze => '1 மணி நேரம் தள்ளிவை';

  @override
  String get dismiss => 'நிராகரி';

  @override
  String get soundsTitle => 'நினைவூட்டல் ஒலி';

  @override
  String get sndGentleBell => 'மென்மையான மணி';

  @override
  String get sndFlowerChime => 'பூ மணியொலி';

  @override
  String get sndMorningBirds => 'காலைப் பறவைகள்';

  @override
  String get sndSoftPiano => 'மென்மையான பியானோ';

  @override
  String get sndWaterDrops => 'நீர்த்துளிகள்';

  @override
  String get sndRain => 'மழை';

  @override
  String get sndOceanWaves => 'கடல் அலைகள்';

  @override
  String get sndBambooChime => 'மூங்கில் மணியொலி';

  @override
  String get sndGardenBreeze => 'தோட்டத் தென்றல்';

  @override
  String get sndCalmMelody => 'அமைதியான இசை';

  @override
  String get sndStandardAlert => 'வழக்கமான எச்சரிக்கை';

  @override
  String get preview => 'இயக்கு';

  @override
  String get nDiscreet => 'உங்களுக்காக ஒரு சிறு நினைவூட்டல்.';

  @override
  String get nVoiceDiscreet =>
      'வணக்கம், உங்களுக்கு ஒரு BloomCycle நினைவூட்டல் உள்ளது.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'உங்கள் அடுத்த மாதவிடாய் $n நாட்களில் எதிர்பார்க்கப்படுகிறது.',
      one: 'உங்கள் அடுத்த மாதவிடாய் நாளை எதிர்பார்க்கப்படுகிறது.',
      zero: 'உங்கள் மாதவிடாய் இன்று தொடங்கலாம்.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => 'உங்கள் மாதவிடாய் முடிந்ததா? புதுப்பிக்க தட்டவும்.';

  @override
  String get nDailyLog => 'இன்று எப்படி உணர்கிறீர்கள்?';

  @override
  String get nHydration => 'ஒரு டம்ளர் தண்ணீர் குடிக்கும் நேரம் 💧';

  @override
  String get nWellness => 'உங்களுக்காக ஒரு சிறு நேரம் ஒதுக்குங்கள்.';

  @override
  String get nFertileExplicit =>
      'உங்கள் கணிக்கப்பட்ட கருவுறும் காலம் விரைவில் தொடங்குகிறது.';

  @override
  String get nTestBody => 'உங்கள் நினைவூட்டல்கள் இப்படித்தான் தோன்றும்.';

  @override
  String channelName(String sound) {
    return '$sound நினைவூட்டல்கள்';
  }

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get secCycle => 'உங்கள் சுழற்சி';

  @override
  String get secReminders => 'நினைவூட்டல்கள்';

  @override
  String get secVoice => 'குரல்';

  @override
  String get secLook => 'தோற்றம்';

  @override
  String get secPrivacy => 'தனியுரிமை & தரவு';

  @override
  String get secLearn => 'அறிந்துகொள்';

  @override
  String get secAbout => 'பற்றி';

  @override
  String get cycleSettings => 'சுழற்சி அமைப்புகள்';

  @override
  String get nickname => 'உங்களை எப்படி அழைக்கலாம்?';

  @override
  String get nicknameHint => 'விருப்பத்தேர்வு';

  @override
  String get usualPeriodLength => 'வழக்கமான மாதவிடாய் நாட்கள்';

  @override
  String get usualCycleLength => 'வழக்கமான சுழற்சி நீளம்';

  @override
  String get pausePredictions => 'கணிப்புகளை இடைநிறுத்து';

  @override
  String get pausePredictionsHint =>
      'கர்ப்பம், பிரசவத்துக்குப் பின், ஹார்மோன் மாற்றங்கள், அல்லது கணிப்புகளைப் பார்க்க விரும்பாத எந்த நேரத்திலும்.';

  @override
  String get pauseReason => 'காரணம் (விருப்பத்தேர்வு, தனிப்பட்டது)';

  @override
  String get reasonPregnancy => 'கர்ப்பம்';

  @override
  String get reasonPostpartum => 'பிரசவத்துக்குப் பின்';

  @override
  String get reasonHormonal => 'ஹார்மோன் மாற்றங்கள்';

  @override
  String get reasonOther => 'வேறு காரணம்';

  @override
  String get showPhases => 'சுழற்சி கட்டங்களைக் காட்டு';

  @override
  String get fertileWindow => 'கருவுறும் காலக் கணிப்புகளைக் காட்டு';

  @override
  String get fertileWindowHint =>
      'இயல்பாக முடக்கத்தில் இருக்கும். நாட்காட்டி கணிப்புகள் கருத்தடைக்கு நம்பகமானவை அல்ல, கருமுட்டை வெளியீட்டை உறுதிப்படுத்தாது.';

  @override
  String get fertileConsentTitle => 'கருவுறும் காலக் கணிப்புகள் பற்றி';

  @override
  String get fertileConsentBody =>
      'இவை உங்கள் முந்தைய சுழற்சிகளின் அடிப்படையிலான நாட்காட்டி கணிப்புகள். இவை பல நாட்கள் தவறாக இருக்கலாம்; கருத்தடைக்கோ கருமுட்டை வெளியீட்டை உறுதிப்படுத்தவோ பயன்படுத்தக் கூடாது.';

  @override
  String get iUnderstand => 'புரிந்துகொண்டேன்';

  @override
  String get voiceSettings => 'குரல் அமைப்புகள்';

  @override
  String get voiceFeedback => 'குரல் பதில்கள்';

  @override
  String get voiceSpeed => 'பேச்சு வேகம்';

  @override
  String get voiceSlow => 'மெதுவாக';

  @override
  String get voiceFast => 'வேகமாக';

  @override
  String get voicePick => 'குரல்';

  @override
  String get voiceDefault => 'போனின் இயல்புநிலை';

  @override
  String get voiceTest =>
      'வணக்கம்! நான் BloomCycle. இன்று எப்படி உணர்கிறீர்கள்?';

  @override
  String get voiceOnDeviceOnly =>
      'சாதனத்திலேயே உள்ள பேச்சு வசதியை மட்டும் பயன்படுத்து';

  @override
  String get voiceOnDeviceOnlyHint =>
      'உங்கள் போன் இணையமின்றி பேச்சை அடையாளம் காண முடியாவிட்டால், ஆன்லைன் சேவையைப் பயன்படுத்தாமல் குரல் வசதி முடக்கப்படும்.';

  @override
  String get voiceLangNote =>
      'உங்கள் போன் ஆதரித்தால், ஆப்பின் மொழியிலேயே குரல் வசதி வேலை செய்யும்.';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get theme => 'தீம்';

  @override
  String get thCherry => 'செர்ரி மலர்';

  @override
  String get thLavender => 'லாவெண்டர் கனவு';

  @override
  String get thPeach => 'பீச் மலர்';

  @override
  String get thMint => 'புதினா தோட்டம்';

  @override
  String get thOcean => 'கடல் தென்றல்';

  @override
  String get thCream => 'எளிய க்ரீம்';

  @override
  String get thMidnight => 'நள்ளிரவு மலர்';

  @override
  String get darkMode => 'டார்க் மோடு';

  @override
  String get modeSystem => 'போனைப் போலவே';

  @override
  String get modeLight => 'வெளிர்';

  @override
  String get modeDark => 'இருள்';

  @override
  String get highContrast => 'அதிக மாறுபாடு';

  @override
  String get reduceMotion => 'அசைவுகளைக் குறை';

  @override
  String get handedness => 'மைக் பட்டன் பக்கம்';

  @override
  String get rightHand => 'வலது';

  @override
  String get leftHand => 'இடது';

  @override
  String get textSizeNote =>
      'எழுத்து அளவு உங்கள் போனின் எழுத்துரு அமைப்பைப் பின்பற்றும்.';

  @override
  String get language => 'மொழி';

  @override
  String get languageSystem => 'போனைப் போலவே';

  @override
  String get translationNote =>
      'தமிழ் மற்றும் இந்தி மொழிபெயர்ப்புகள் தொழில்முறை மதிப்பாய்வுக்காகக் காத்திருக்கின்றன.';

  @override
  String get privacySecurity => 'தனியுரிமை & பாதுகாப்பு';

  @override
  String get privateMode => 'தனிப்பட்ட நினைவூட்டல்கள்';

  @override
  String get privateModeHint =>
      'அறிவிப்புகள் \"உங்களுக்காக ஒரு சிறு நினைவூட்டல்.\" என்று மட்டுமே சொல்லும், உங்கள் சுழற்சியை ஒருபோதும் குறிப்பிடாது.';

  @override
  String get explicitConsentTitle =>
      'அறிவிப்புகளில் சுழற்சி விவரங்களைக் காட்டவா?';

  @override
  String get explicitConsentBody =>
      'உங்கள் லாக் ஸ்கிரீனைப் பார்க்கும் யாரும் \"உங்கள் அடுத்த மாதவிடாய் மூன்று நாட்களில் எதிர்பார்க்கப்படுகிறது.\" போன்ற செய்திகளைப் படிக்க முடியும்.';

  @override
  String get speakSensitive => 'சுழற்சி விவரங்களைச் சத்தமாகச் சொல்';

  @override
  String get speakSensitiveHint =>
      'முடக்கத்தில் இருக்கும்போது, BloomCycle சுழற்சி விவரங்களைத் திரையில் காட்டும், ஆனால் சத்தமாகச் சொல்லாது.';

  @override
  String get speakConsentTitle => 'சுழற்சி விவரங்களைச் சத்தமாகச் சொல்லவா?';

  @override
  String get speakConsentBody =>
      'உங்கள் அருகில் இருப்பவர்கள் \"உங்கள் அடுத்த மாதவிடாய் மூன்று நாட்களில் தொடங்கும் எனக் கணிக்கப்படுகிறது.\" போன்றவற்றைக் கேட்க முடியும்.';

  @override
  String get appLock => 'ஆப் பூட்டு';

  @override
  String get lockNone => 'முடக்கம்';

  @override
  String get lockBiometric => 'கைரேகை / முகம்';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'இதற்குப் பின் பூட்டு';

  @override
  String get immediately => 'உடனடியாக';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நிமிடங்கள்',
      one: '1 நிமிடம்',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'சமீபத்திய ஆப்களில் முன்னோட்டத்தை மறை';

  @override
  String get biometricUnavailable =>
      'இந்த போனில் கைரேகை அல்லது முகத் திறப்பு அமைக்கப்படவில்லை.';

  @override
  String get setPin => '4–6 இலக்க PIN அமைக்கவும்';

  @override
  String get confirmPin => 'மீண்டும் உள்ளிடவும்';

  @override
  String get pinMismatch => 'PIN-கள் பொருந்தவில்லை. மீண்டும் முயலவும்.';

  @override
  String get enterPin => 'உங்கள் PIN-ஐ உள்ளிடவும்';

  @override
  String get wrongPin => 'அந்த PIN சரியில்லை.';

  @override
  String get unlock => 'திற';

  @override
  String get unlockReason => 'BloomCycle-ஐத் திறக்கவும்';

  @override
  String get lockedTitle => 'BloomCycle பூட்டப்பட்டுள்ளது';

  @override
  String get forgotPin => 'PIN மறந்துவிட்டதா?';

  @override
  String get forgotPinBody =>
      'உங்கள் தனியுரிமைக்காக, மறந்த PIN-ஐ மீட்டெடுக்க முடியாது. இந்த போனில் உள்ள BloomCycle தரவை அழித்து புதிதாகத் தொடங்கலாம்.';

  @override
  String get eraseAndReset => 'அழித்து புதிதாகத் தொடங்கு';

  @override
  String get consentHistory => 'உங்கள் தேர்வுகள்';

  @override
  String get consentGranted => 'அனுமதிக்கப்பட்டது';

  @override
  String get consentWithdrawn => 'முடக்கப்பட்டது';

  @override
  String get conSpoken => 'குரலில் சுழற்சி விவரங்கள்';

  @override
  String get conExplicit => 'விரிவான அறிவிப்புகள்';

  @override
  String get conFertility => 'கருவுறும் காலக் கணிப்புகள்';

  @override
  String get conExport => 'ஏற்றுமதியைப் பகிர்ந்தது';

  @override
  String get voiceProcessing => 'குரல் செயலாக்கம்';

  @override
  String get dataStaysHere =>
      'உங்கள் பதிவுகள் குறியாக்கம் செய்யப்பட்டு இந்த போனில் மட்டுமே சேமிக்கப்படுகின்றன. BloomCycle-க்கு கணக்கு இல்லை, விளம்பரங்கள் இல்லை, பகுப்பாய்வு இல்லை, உங்கள் தரவை வைத்திருக்கும் சர்வர்களும் இல்லை.';

  @override
  String get yourData => 'உங்கள் தரவு';

  @override
  String get exportTitle => 'ஏற்றுமதி & அறிக்கைகள்';

  @override
  String get exportFormat => 'வடிவம்';

  @override
  String get fmtPdf => 'PDF அறிக்கை';

  @override
  String get fmtCsv => 'விரிதாள் (CSV)';

  @override
  String get fmtJson => 'காப்புக் கோப்பு (JSON)';

  @override
  String get exportRange => 'தேதி வரம்பு';

  @override
  String get rangeEverything => 'அனைத்தும்';

  @override
  String get exportInclude => 'சேர்க்க வேண்டியவை';

  @override
  String get incPeriods => 'மாதவிடாய் வரலாறு';

  @override
  String get incCycles => 'சுழற்சி மற்றும் மாதவிடாய் நீளங்கள்';

  @override
  String get incFlow => 'இரத்தப்போக்கு';

  @override
  String get incSymptoms => 'அறிகுறிகள் மற்றும் மனநிலைகள்';

  @override
  String get incNotes => 'தனிப்பட்ட குறிப்புகள்';

  @override
  String get exportButton => 'உருவாக்கிப் பகிர்';

  @override
  String get exportConfirmTitle => 'இந்த அறிக்கையைப் பகிரவா?';

  @override
  String get exportConfirmBody =>
      'இதில் உங்கள் தனிப்பட்ட உடல்நலப் பதிவுகள் உள்ளன. அடுத்த படியில் நீங்கள் தேர்வு செய்யும் இடத்துக்கு மட்டுமே இது செல்லும்.';

  @override
  String get reportTitle => 'BloomCycle உடல்நல அறிக்கை';

  @override
  String get reportDisclaimer =>
      'பயனர் பதிவு செய்த குறிப்புகளும் கணிப்புகளும். மருத்துவ நோயறிதல் அல்ல.';

  @override
  String reportGenerated(String date) {
    return 'உருவாக்கப்பட்டது $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'காலம் $from – $to';
  }

  @override
  String get colStart => 'தொடக்கம்';

  @override
  String get colEnd => 'முடிவு';

  @override
  String get colDays => 'மாதவிடாய் நாட்கள்';

  @override
  String get colCycle => 'சுழற்சி நீளம்';

  @override
  String get colFlow => 'அதிகபட்ச இரத்தப்போக்கு';

  @override
  String get backupRestore => 'காப்புப்பிரதி & மீட்டமைப்பு';

  @override
  String get backupHint =>
      'குறியாக்கம் செய்யப்பட்ட காப்புப்பிரதியை உருவாக்கி, உங்கள் சொந்த கிளவுட் டிரைவ் போன்ற பாதுகாப்பான இடத்தில் வைத்துக்கொள்ளுங்கள்.';

  @override
  String get backupPassphrase => 'காப்புப்பிரதி கடவுச்சொல்';

  @override
  String get backupPassphraseHint =>
      'குறைந்தது 8 எழுத்துகள். மீட்டமைக்க இது தேவைப்படும் — இதை மீட்டெடுக்க முடியாது.';

  @override
  String get createBackup => 'குறியாக்கப்பட்ட காப்புப்பிரதியை உருவாக்கு';

  @override
  String get restoreBackup => 'காப்புப்பிரதியிலிருந்து மீட்டமை';

  @override
  String get restoreConfirmTitle => 'இந்தக் காப்புப்பிரதியை மீட்டமைக்கவா?';

  @override
  String get restoreConfirmBody =>
      'இது இந்த போனில் உள்ள பதிவுகளை காப்புப்பிரதியில் உள்ளவற்றால் மாற்றும்.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n மாதவிடாய்கள் மீட்டமைக்கப்பட்டன',
      one: '1 மாதவிடாய் மீட்டமைக்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'அந்தக் கோப்பை மீட்டமைக்க முடியவில்லை. கடவுச்சொல்லையும், அது BloomCycle காப்புப்பிரதியா என்பதையும் சரிபார்க்கவும்.';

  @override
  String get passwordTooShort => 'குறைந்தது 8 எழுத்துகளைப் பயன்படுத்தவும்.';

  @override
  String get deleteAll => 'என் தரவு அனைத்தையும் நீக்கு';

  @override
  String get deleteAllHint =>
      'இந்த போனிலிருந்து ஒவ்வொரு பதிவு, நினைவூட்டல் மற்றும் அமைப்பையும் அழிக்கும்.';

  @override
  String get deleteAllTitle => 'அனைத்தையும் நீக்கவா?';

  @override
  String get deleteAllBody =>
      'அனைத்து மாதவிடாய்கள், பதிவுகள், குறிப்புகள், நினைவூட்டல்கள் மற்றும் அமைப்புகள் இந்த போனிலிருந்து அழிக்கப்படும். இதைத் திரும்பப் பெற முடியாது. வேறு இடத்தில் சேமித்த காப்புப்பிரதிகள் பாதிக்கப்படாது.';

  @override
  String get deleteAllType => 'உறுதிப்படுத்த DELETE என தட்டச்சு செய்யவும்';

  @override
  String get deleteAllDone => 'அனைத்தும் அழிக்கப்பட்டன.';

  @override
  String get learnTitle => 'அறிந்துகொள்';

  @override
  String get reviewPending =>
      'கல்வி உள்ளடக்கம் — மருத்துவ மதிப்பாய்வுக்காகக் காத்திருக்கிறது. மருத்துவ ஆலோசனை அல்ல.';

  @override
  String get seeDoctorTitle => 'எப்போது மருத்துவரைப் பார்க்க வேண்டும்';

  @override
  String get help => 'உதவி & ஆதரவு';

  @override
  String get helpBody =>
      'BloomCycle இணையமின்றி வேலை செய்யும். நினைவூட்டல்கள் வரவில்லை என்றால், நினைவூட்டல் சரிபார்ப்பைத் திறக்கவும். வேறு எதற்கும் support@baniantreee.com-க்கு எழுதுங்கள்.';

  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get terms => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get medicalDisclaimer => 'மருத்துவ மறுப்பு';

  @override
  String version(String v) {
    return 'பதிப்பு $v';
  }

  @override
  String get shortcutLog => 'மாதவிடாயைப் பதிவு செய்';

  @override
  String get shortcutAsk => 'BloomCycle-இடம் கேள்';

  @override
  String get errorGeneric => 'ஏதோ தவறு நடந்தது. மீண்டும் முயலவும்.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'நடுவில்';
}
