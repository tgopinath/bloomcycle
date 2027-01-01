// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class LHi extends L {
  LHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'अपनी लय में खिलें।';

  @override
  String get byBanianTree => 'BanianTree की ओर से';

  @override
  String get onbWelcomeTitle => 'BloomCycle में आपका स्वागत है';

  @override
  String get onbWelcomeBody => 'आपके हर पड़ाव के लिए थोड़ी-सी देखभाल।';

  @override
  String get onbWelcomePrivacy =>
      'कोई अकाउंट नहीं चाहिए। सब कुछ इसी फ़ोन में रहता है।';

  @override
  String get onbStart => 'चलिए शुरू करें';

  @override
  String get onbLastTitle => 'आपका पिछला पीरियड कब शुरू हुआ था?';

  @override
  String get onbLastHint => 'किसी दिन पर टैप करें। अंदाज़ा भी चलेगा।';

  @override
  String get onbLastDontRemember => 'मुझे याद नहीं';

  @override
  String get onbLengthTitle => 'आपका पीरियड आमतौर पर कितने दिन चलता है?';

  @override
  String get onbCycleTitle =>
      'आपके दो पीरियड के बीच आमतौर पर कितने दिन होते हैं?';

  @override
  String get onbCycleHint =>
      'एक पीरियड के पहले दिन से अगले पीरियड के पहले दिन तक गिनें।';

  @override
  String get notSure => 'मुझे पक्का नहीं पता';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'हम आपको किस तरह याद दिलाएँ?';

  @override
  String get onbRemindHint => 'आप इसे कभी भी बदल सकती हैं।';

  @override
  String get styleSound => 'आवाज़';

  @override
  String get styleVoice => 'बोलकर';

  @override
  String get styleVibration => 'वाइब्रेशन';

  @override
  String get styleSilent => 'बिना आवाज़ की नोटिफ़िकेशन';

  @override
  String get onbReadyTitle => 'आप खिलने के लिए तैयार हैं!';

  @override
  String get onbReadyBody =>
      'जो चाहें, जब चाहें, दर्ज करें। जैसे-जैसे आप दर्ज करेंगी, अनुमान बेहतर होते जाएँगे।';

  @override
  String get onbOpen => 'BloomCycle खोलें';

  @override
  String get next => 'आगे';

  @override
  String get skip => 'छोड़ें';

  @override
  String get back => 'पीछे';

  @override
  String get done => 'हो गया';

  @override
  String get save => 'सेव करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get edit => 'बदलें';

  @override
  String get undo => 'पहले जैसा करें';

  @override
  String get close => 'बंद करें';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get learnMore => 'और जानें';

  @override
  String get navToday => 'आज';

  @override
  String get navCalendar => 'कैलेंडर';

  @override
  String get navInsights => 'जानकारी';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get askBloom => 'बस BloomCycle से पूछें';

  @override
  String get voiceButtonLabel => 'वॉइस असिस्टेंट';

  @override
  String get goodMorning => 'सुप्रभात';

  @override
  String get goodAfternoon => 'नमस्ते';

  @override
  String get goodEvening => 'शुभ संध्या';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'आज आपके पीरियड का $nवाँ दिन है।';
  }

  @override
  String cycleDayLine(int n) {
    return 'साइकिल का दिन $n';
  }

  @override
  String get takeItEasy => 'आज अपनी रफ़्तार से चलें।';

  @override
  String get notifications => 'नोटिफ़िकेशन';

  @override
  String get nextExpectedIn => 'आपका अगला पीरियड इतने समय में आने की उम्मीद है';

  @override
  String get nextWindow => 'आपका अगला पीरियड इनके बीच शुरू हो सकता है';

  @override
  String nextAround(String date) {
    return 'लगभग $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'आपका पीरियड अब कभी भी शुरू हो सकता है';

  @override
  String get maybeLate => 'आपका पीरियड थोड़ा देर से आ सकता है';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'अनुमान से $n दिन ज़्यादा',
      one: 'अनुमान से 1 दिन ज़्यादा',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'साइकिल कई कारणों से आगे-पीछे होती है — तनाव, सफ़र, नींद। अगर आपको चिंता हो, तो डॉक्टर मदद कर सकते हैं।';

  @override
  String onPeriodTitle(int n) {
    return 'पीरियड का दिन $n';
  }

  @override
  String get logEndHint =>
      'पीरियड ख़त्म होने पर \"पीरियड ख़त्म हुआ\" पर टैप करें।';

  @override
  String get noDataTitle => 'चलिए आपकी लय शुरू करें';

  @override
  String get noDataBody =>
      'पीरियड आने पर उसे दर्ज करें, BloomCycle सीखना शुरू कर देगा।';

  @override
  String get pausedTitle => 'अनुमान रुके हुए हैं';

  @override
  String get pausedBody =>
      'आप अब भी कुछ भी दर्ज कर सकती हैं। सेटिंग्स में अनुमान फिर से चालू करें।';

  @override
  String get learningNote =>
      'हम अभी आपकी लय समझ रहे हैं। जैसे-जैसे आप और पीरियड दर्ज करेंगी, अनुमान बदल सकते हैं।';

  @override
  String get estimateNote =>
      'यह आपके दर्ज किए गए पीरियड पर आधारित अनुमान है — पक्का नहीं।';

  @override
  String get irregularNote =>
      'आपकी साइकिल ऊपर-नीचे होती है, इसलिए यह दायरा बड़ा है।';

  @override
  String get logPeriod => 'पीरियड दर्ज करें';

  @override
  String get periodEnded => 'पीरियड ख़त्म हुआ';

  @override
  String get phaseMenstrual => 'पीरियड';

  @override
  String get phaseFollicular => 'फ़ॉलिक्युलर';

  @override
  String get phaseOvulation => 'ओव्यूलेशन (अनुमान)';

  @override
  String get phaseLuteal => 'ल्यूटियल';

  @override
  String get currentPhase => 'अभी का चरण';

  @override
  String get avgCycleShort => 'औसत साइकिल';

  @override
  String get howFeeling => 'आज आप कैसा महसूस कर रही हैं?';

  @override
  String get logMore => 'और';

  @override
  String get upcomingReminder => 'अगला रिमाइंडर';

  @override
  String get noReminders => 'अभी कोई रिमाइंडर नहीं';

  @override
  String get addReminder => 'रिमाइंडर जोड़ें';

  @override
  String get water => 'पानी';

  @override
  String get sleep => 'नींद';

  @override
  String get energy => 'ऊर्जा';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n गिलास',
      one: '1 गिलास',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h घं.';
  }

  @override
  String get tapToLog => 'दर्ज करने के लिए टैप करें';

  @override
  String get energyLow => 'कम';

  @override
  String get energyOk => 'ठीक-ठाक';

  @override
  String get energyHigh => 'ज़्यादा';

  @override
  String get logPeriodTitle => 'अपना पीरियड दर्ज करें';

  @override
  String get periodStartedOn => 'शुरू होने की तारीख़';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get pickDate => 'तारीख़ चुनें';

  @override
  String get flow => 'फ़्लो';

  @override
  String get flowLight => 'हल्का';

  @override
  String get flowMedium => 'मध्यम';

  @override
  String get flowHeavy => 'ज़्यादा';

  @override
  String get flowVeryHeavy => 'बहुत ज़्यादा';

  @override
  String get spotting => 'स्पॉटिंग';

  @override
  String get spottingHint => 'हल्की स्पॉटिंग आपके पीरियड से अलग दर्ज होती है।';

  @override
  String get periodLogged => 'पीरियड दर्ज हो गया। आज अपना ख़याल रखें।';

  @override
  String get periodEndedSaved => 'पीरियड ख़त्म होने की तारीख़ सेव हो गई।';

  @override
  String alreadyOnPeriod(String date) {
    return 'आपने पहले ही $date से शुरू हुआ पीरियड दर्ज किया है।';
  }

  @override
  String get dateInFuture =>
      'आने वाली तारीख़ों के पीरियड दर्ज नहीं किए जा सकते।';

  @override
  String get heavyCare =>
      'बहुत ज़्यादा ब्लीडिंग (हर घंटे पैड या टैम्पॉन भीग जाना) या चक्कर/बेहोशी जैसा लगना, जल्दी डॉक्टर को दिखाने की वजह है।';

  @override
  String get feelingsTitle => 'आज आप कैसी हैं?';

  @override
  String get mood => 'मूड';

  @override
  String get symptoms => 'लक्षण';

  @override
  String get lifestyle => 'दिनचर्या';

  @override
  String get notes => 'निजी नोट';

  @override
  String get notesHint => 'इसे सिर्फ़ आप देख सकती हैं।';

  @override
  String get severity => 'कितना तेज़?';

  @override
  String get mild => 'हल्का';

  @override
  String get moderate => 'मध्यम';

  @override
  String get severe => 'तेज़';

  @override
  String get addCustomSymptom => 'अपना लक्षण जोड़ें';

  @override
  String get customSymptomHint => 'जैसे: पैरों में दर्द';

  @override
  String get saved => 'सेव हो गया';

  @override
  String get severePainCare =>
      'अगर दर्द इतना तेज़ हो कि आप अपना दिन न बिता पाएँ, तो डॉक्टर से बात करना अच्छा है।';

  @override
  String get exercise => 'व्यायाम';

  @override
  String get appetite => 'भूख';

  @override
  String get cravings => 'कुछ खाने का मन';

  @override
  String minutes(int n) {
    return '$n मिनट';
  }

  @override
  String get moodHappy => 'ख़ुश';

  @override
  String get moodCalm => 'शांत';

  @override
  String get moodEnergetic => 'जोश से भरी';

  @override
  String get moodEmotional => 'भावुक';

  @override
  String get moodSad => 'उदास';

  @override
  String get moodIrritated => 'चिड़चिड़ी';

  @override
  String get moodStressed => 'तनाव में';

  @override
  String get moodTired => 'थकी हुई';

  @override
  String get symCramps => 'ऐंठन';

  @override
  String get symHeadache => 'सिरदर्द';

  @override
  String get symBackPain => 'कमर दर्द';

  @override
  String get symBloating => 'पेट फूलना';

  @override
  String get symAcne => 'मुँहासे';

  @override
  String get symFatigue => 'थकान';

  @override
  String get symNausea => 'जी मिचलाना';

  @override
  String get symBreastTenderness => 'स्तनों में दर्द';

  @override
  String get symDizziness => 'चक्कर आना';

  @override
  String get calendarTitle => 'कैलेंडर';

  @override
  String get jumpToday => 'आज';

  @override
  String get prevMonth => 'पिछला महीना';

  @override
  String get nextMonth => 'अगला महीना';

  @override
  String get legendRecorded => 'पीरियड';

  @override
  String get legendPredicted => 'अनुमान';

  @override
  String get legendSpotting => 'स्पॉटिंग';

  @override
  String get legendSymptoms => 'दर्ज किया';

  @override
  String get legendReminder => 'रिमाइंडर';

  @override
  String get legendFertile => 'फ़र्टाइल (अनुमान)';

  @override
  String get daySummaryEmpty => 'इस दिन के लिए कुछ दर्ज नहीं है।';

  @override
  String get logThisDay => 'भावनाएँ दर्ज करें';

  @override
  String get startPeriodHere => 'पीरियड इस दिन शुरू हुआ';

  @override
  String get endPeriodHere => 'पीरियड इस दिन ख़त्म हुआ';

  @override
  String get predictedDay => 'पीरियड का अनुमानित दिन';

  @override
  String get fertileDay => 'अनुमानित फ़र्टाइल दिन — गर्भनिरोध के लिए नहीं';

  @override
  String get cellRecorded => 'पीरियड';

  @override
  String get cellPredicted => 'अनुमानित पीरियड';

  @override
  String get cellSpotting => 'स्पॉटिंग';

  @override
  String get cellLogged => 'नोट्स हैं';

  @override
  String get cellToday => 'आज';

  @override
  String get insightsTitle => 'जानकारी';

  @override
  String get range3 => '3 महीने';

  @override
  String get range6 => '6 महीने';

  @override
  String get range12 => '1 साल';

  @override
  String get rangeAll => 'सभी';

  @override
  String get avgCycle => 'औसत साइकिल';

  @override
  String get avgPeriod => 'औसत पीरियड';

  @override
  String get variability => 'अंतर';

  @override
  String variabilityValue(int n) {
    return '± $n दिन';
  }

  @override
  String insightAvgCycle(int n) {
    return 'आपकी साइकिल की औसत लंबाई $n दिन है।';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'आपका पीरियड आमतौर पर लगभग $n दिन चलता है।';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'आपने पिछले $n में से $k पीरियड के दौरान $symptom दर्ज किया।';
  }

  @override
  String insightVaries(int n) {
    return 'आपकी साइकिल की लंबाई में $n दिन तक का अंतर रहा है।';
  }

  @override
  String get insightUnusual =>
      'आपकी हाल की साइकिल आम 21–45 दिनों से बाहर रही हैं। आपके लिए यह सामान्य हो सकता है — अगर ऐसा होता रहे, तो डॉक्टर को बताना अच्छा है।';

  @override
  String get insightsEmpty =>
      'अपनी पहली साइकिल जानकारी देखने के लिए दो पीरियड दर्ज करें।';

  @override
  String get recentCycles => 'हाल की साइकिल';

  @override
  String cycleBarLabel(String date, int n) {
    return '$date से शुरू हुई साइकिल: $n दिन';
  }

  @override
  String get currentCycle => 'अभी';

  @override
  String get commonSymptoms => 'आम लक्षण';

  @override
  String get moodPatterns => 'मूड';

  @override
  String get energyPatterns => 'ऊर्जा';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n बार',
      one: 'एक बार',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'सुनें';

  @override
  String get cycleHistory => 'साइकिल का इतिहास';

  @override
  String get notDiagnosis =>
      'ये आपके दर्ज किए गए डेटा के पैटर्न हैं, डॉक्टरी नतीजे नहीं।';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0 का पीरियड';
  }

  @override
  String get ongoing => 'जारी है';

  @override
  String get deletePeriodQ => 'यह पीरियड हटाएँ?';

  @override
  String get deletePeriodBody =>
      'इससे यह रिकॉर्ड हट जाएगा और आपके अनुमान अपडेट हो जाएँगे।';

  @override
  String get periodDeleted => 'पीरियड हटा दिया गया';

  @override
  String get editPeriod => 'पीरियड बदलें';

  @override
  String get startDate => 'शुरुआत';

  @override
  String get endDate => 'अंत';

  @override
  String get noEndYet => 'अभी ख़त्म नहीं हुआ';

  @override
  String get healthReport => 'हेल्थ रिपोर्ट';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'सुन रही हूँ…';

  @override
  String get voiceTapToSpeak => 'फूल पर टैप करें और बोलें';

  @override
  String get voiceThinking => 'एक पल…';

  @override
  String get voiceTypeInstead => 'टाइप करें';

  @override
  String get voiceTypeHint => 'जैसे: मेरा पीरियड आज शुरू हुआ';

  @override
  String get voiceStop => 'रोकें';

  @override
  String get voiceRepeat => 'दोबारा सुनें';

  @override
  String get voiceStopSpeaking => 'बोलना बंद करें';

  @override
  String get voiceUnavailable =>
      'इस डिवाइस पर अभी वॉइस उपलब्ध नहीं है। आप टाइप कर सकती हैं।';

  @override
  String get voiceMicDenied =>
      'माइक्रोफ़ोन की अनुमति बंद है। आप टाइप कर सकती हैं, या फ़ोन की सेटिंग्स में माइक्रोफ़ोन की अनुमति दें।';

  @override
  String get voiceOnDevice => 'आवाज़ इसी फ़ोन पर प्रोसेस होती है।';

  @override
  String get voiceProvider =>
      'आवाज़ आपके फ़ोन की स्पीच सर्विस (Google या Apple) प्रोसेस करती है और इसमें इंटरनेट इस्तेमाल हो सकता है। BloomCycle कभी भी ऑडियो या आपकी कही बात सेव नहीं करता।';

  @override
  String get voiceExamples => 'ऐसे बोलकर देखें';

  @override
  String get voiceEx1 => 'मेरा पीरियड आज शुरू हुआ';

  @override
  String get voiceEx2 => 'मेरा अगला पीरियड कब है?';

  @override
  String get voiceEx3 => 'मुझे ऐंठन हो रही है';

  @override
  String get voiceEx4 => 'दो दिन पहले याद दिलाना';

  @override
  String get rNotUnderstood =>
      'माफ़ कीजिए, मैं समझ नहीं पाई। आप ऐसा बोल सकती हैं: \"मेरा पीरियड आज शुरू हुआ\" या \"मेरा अगला पीरियड कब है?\"';

  @override
  String rPeriodStarted(String when) {
    return 'ठीक है। मैंने $when से शुरू हुआ आपका पीरियड दर्ज कर लिया है। अपना ख़याल रखें।';
  }

  @override
  String rPeriodEnded(String when) {
    return 'ठीक है, मैंने नोट कर लिया कि आपका पीरियड $when ख़त्म हुआ।';
  }

  @override
  String get rNoOpenPeriod =>
      'मुझे कोई चल रहा पीरियड नहीं मिला। क्या आप पहले एक दर्ज करना चाहेंगी?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिनों में',
      one: '1 दिन में',
      zero: 'आज',
    );
    return 'आपका अगला पीरियड $_temp0 शुरू होने का अनुमान है, लगभग $date को।';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'आपका अगला पीरियड $from और $to के बीच शुरू हो सकता है। मैं अभी आपकी लय समझ रही हूँ।';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लगभग $n दिन बाकी हैं।',
      one: 'लगभग 1 दिन बाकी है।',
      zero: 'आपका पीरियड आज शुरू हो सकता है।',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return 'आपका पीरियड थोड़ा देर से हो सकता है — अनुमान से $_temp0 ज़्यादा।';
  }

  @override
  String rOnPeriod(int n) {
    return 'आज आपके पीरियड का $nवाँ दिन है।';
  }

  @override
  String get rNoData =>
      'अभी मेरे पास काफ़ी जानकारी नहीं है। पीरियड आने पर उसे दर्ज करें, फिर मैं अनुमान लगाना शुरू करूँगी।';

  @override
  String get rPaused => 'अभी अनुमान रुके हुए हैं।';

  @override
  String get rDiscreet => 'मैंने इसे स्क्रीन पर दिखा दिया है।';

  @override
  String rLoggedSymptom(String what) {
    return 'नोट कर लिया: आज $what। उम्मीद है आप जल्दी बेहतर महसूस करेंगी।';
  }

  @override
  String rLoggedMood(String what) {
    return 'नोट कर लिया कि आप $what महसूस कर रही हैं।';
  }

  @override
  String rLoggedFlow(String what) {
    return 'ठीक है, आज के लिए $what फ़्लो दर्ज हो गया।';
  }

  @override
  String get rLoggedSpotting => 'स्पॉटिंग दर्ज हो गई।';

  @override
  String get rAskTime => 'आप रिमाइंडर किस समय चाहती हैं?';

  @override
  String get rAskDays => 'पीरियड से कितने दिन पहले मैं आपको याद दिलाऊँ?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'अनुमानित पीरियड से $n दिन पहले',
      one: 'अनुमानित पीरियड से 1 दिन पहले',
      zero: 'अनुमानित पीरियड वाले दिन',
    );
    return 'आपका रिमाइंडर $time पर सेट है, $_temp0।';
  }

  @override
  String rOpening(String screen) {
    return '$screen खोल रही हूँ।';
  }

  @override
  String get rPrivateOn =>
      'प्राइवेट मोड चालू है। नोटिफ़िकेशन और बोले गए रिमाइंडर में आपकी साइकिल का ज़िक्र नहीं होगा।';

  @override
  String get rUndone => 'हो गया — मैंने उसे पहले जैसा कर दिया।';

  @override
  String get rNothingToUndo => 'पहले जैसा करने के लिए कुछ नहीं है।';

  @override
  String get rCancelled => 'ठीक है, रद्द कर दिया।';

  @override
  String get rSaved => 'सेव हो गया।';

  @override
  String get rHelp =>
      'आप अपना पीरियड दर्ज कर सकती हैं, पूछ सकती हैं कि वह कब आएगा, अपना हाल दर्ज कर सकती हैं, रिमाइंडर सेट कर सकती हैं या कोई भी स्क्रीन खोल सकती हैं। बोलकर देखें: \"मुझे सिरदर्द है\" या \"मेरा कैलेंडर दिखाओ\"।';

  @override
  String get rReportIntro => 'यह रहा आपका सारांश।';

  @override
  String get rChangeSound =>
      'ये रहीं रिमाइंडर की आवाज़ें। सुनने के लिए किसी एक पर टैप करें।';

  @override
  String get remindersTitle => 'रिमाइंडर';

  @override
  String get remindersEmpty => 'हल्के-से रिमाइंडर, सिर्फ़ तब जब आप चाहें।';

  @override
  String get newReminder => 'नया रिमाइंडर';

  @override
  String get editReminder => 'रिमाइंडर बदलें';

  @override
  String get reminderType => 'किस लिए?';

  @override
  String get kindUpcoming => 'पीरियड से पहले';

  @override
  String get kindStart => 'पीरियड का अनुमानित दिन';

  @override
  String get kindEndCheckin => 'पीरियड ख़त्म होने पर पूछें';

  @override
  String get kindDailyLog => 'रोज़ का हाल';

  @override
  String get kindHydration => 'पानी पिएँ';

  @override
  String get kindMedication => 'दवा';

  @override
  String get kindWellness => 'अपने लिए एक पल';

  @override
  String get kindCustom => 'अपना';

  @override
  String get kindFertile => 'फ़र्टाइल विंडो (अनुमान)';

  @override
  String get whenLabel => 'कब?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन पहले',
      one: '1 दिन पहले',
      zero: 'अनुमानित तारीख़ पर',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'हर दिन';

  @override
  String get onDate => 'किसी तारीख़ पर';

  @override
  String get timeLabel => 'समय';

  @override
  String get deliveryLabel => 'यह आप तक कैसे पहुँचे?';

  @override
  String get soundLabel => 'आवाज़';

  @override
  String get labelLabel => 'नाम (वैकल्पिक)';

  @override
  String get medicationHint => 'जैसे: आयरन की गोली';

  @override
  String get reminderSaved => 'रिमाइंडर सेव हो गया';

  @override
  String get reminderDeleted => 'रिमाइंडर हटा दिया गया';

  @override
  String get deleteReminderQ => 'यह रिमाइंडर हटाएँ?';

  @override
  String get notifPermissionDenied =>
      'BloomCycle के लिए नोटिफ़िकेशन बंद हैं, इसलिए रिमाइंडर नहीं दिखेंगे। आप इन्हें फ़ोन की सेटिंग्स में चालू कर सकती हैं।';

  @override
  String get openPhoneSettings => 'फ़ोन की सेटिंग्स खोलें';

  @override
  String get notificationHistory => 'नोटिफ़िकेशन का इतिहास';

  @override
  String get historyEmpty => 'आपको मिले रिमाइंडर यहाँ दिखेंगे।';

  @override
  String get histDelivered => 'पहुँच गया';

  @override
  String get histOpened => 'खोला गया';

  @override
  String get histSnoozed => 'टाला गया';

  @override
  String get histDismissed => 'हटाया गया';

  @override
  String get diagnostics => 'रिमाइंडर जाँच';

  @override
  String get diagNotifications => 'नोटिफ़िकेशन की अनुमति';

  @override
  String get diagExact => 'सही समय पर (अलार्म और रिमाइंडर)';

  @override
  String get diagExactHint =>
      'इसके बिना, बैटरी बचाने के लिए Android रिमाइंडर कुछ मिनट देर से दे सकता है।';

  @override
  String get diagPending => 'तय किए गए रिमाइंडर';

  @override
  String get diagTimezone => 'टाइम ज़ोन';

  @override
  String get diagBattery =>
      'अगर रिमाइंडर देर से आते हैं, तो फ़ोन की सेटिंग्स में BloomCycle का बैटरी इस्तेमाल \"Unrestricted\" (बिना रोक-टोक) पर सेट करें।';

  @override
  String get diagIosFocus =>
      'iPhone पर, Focus और साइलेंट मोड रिमाइंडर छिपा या म्यूट कर सकते हैं। आप Focus सेटिंग्स में BloomCycle को अनुमति दे सकती हैं।';

  @override
  String get sendTest => 'टेस्ट रिमाइंडर भेजें';

  @override
  String get testSent => 'टेस्ट रिमाइंडर भेज दिया गया';

  @override
  String get allow => 'अनुमति दें';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String get unknown => 'पता नहीं';

  @override
  String get quietHours => 'शांत समय';

  @override
  String get quietHoursHint =>
      'शांत समय में पड़ने वाले रिमाइंडर उसके ख़त्म होने पर आएँगे।';

  @override
  String get from => 'से';

  @override
  String get to => 'तक';

  @override
  String get snooze => '1 घंटे के लिए टालें';

  @override
  String get dismiss => 'हटाएँ';

  @override
  String get soundsTitle => 'रिमाइंडर की आवाज़';

  @override
  String get sndGentleBell => 'हल्की घंटी';

  @override
  String get sndFlowerChime => 'फूलों की झंकार';

  @override
  String get sndMorningBirds => 'सुबह की चिड़ियाँ';

  @override
  String get sndSoftPiano => 'धीमा पियानो';

  @override
  String get sndWaterDrops => 'पानी की बूँदें';

  @override
  String get sndRain => 'बारिश';

  @override
  String get sndOceanWaves => 'समुद्र की लहरें';

  @override
  String get sndBambooChime => 'बाँस की झंकार';

  @override
  String get sndGardenBreeze => 'बगीचे की हवा';

  @override
  String get sndCalmMelody => 'शांत धुन';

  @override
  String get sndStandardAlert => 'सामान्य अलर्ट';

  @override
  String get preview => 'चलाएँ';

  @override
  String get nDiscreet => 'आपके लिए एक छोटा-सा रिमाइंडर।';

  @override
  String get nVoiceDiscreet => 'नमस्ते, आपके लिए BloomCycle का एक रिमाइंडर है।';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'आपका अगला पीरियड $n दिनों में आने की उम्मीद है।',
      one: 'आपका अगला पीरियड कल आने की उम्मीद है।',
      zero: 'आपका पीरियड आज शुरू हो सकता है।',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin =>
      'क्या आपका पीरियड ख़त्म हो गया? अपडेट करने के लिए टैप करें।';

  @override
  String get nDailyLog => 'आज आप कैसा महसूस कर रही हैं?';

  @override
  String get nHydration => 'एक गिलास पानी पीने का समय 💧';

  @override
  String get nWellness => 'अपने लिए थोड़ा-सा समय निकालें।';

  @override
  String get nFertileExplicit =>
      'आपकी अनुमानित फ़र्टाइल विंडो जल्द शुरू हो रही है।';

  @override
  String get nTestBody => 'आपके रिमाइंडर ऐसे दिखेंगे।';

  @override
  String channelName(String sound) {
    return '$sound रिमाइंडर';
  }

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get secCycle => 'आपकी साइकिल';

  @override
  String get secReminders => 'रिमाइंडर';

  @override
  String get secVoice => 'वॉइस';

  @override
  String get secLook => 'रूप-रंग';

  @override
  String get secPrivacy => 'प्राइवेसी और डेटा';

  @override
  String get secLearn => 'जानें';

  @override
  String get secAbout => 'ऐप के बारे में';

  @override
  String get cycleSettings => 'साइकिल सेटिंग्स';

  @override
  String get nickname => 'हम आपको किस नाम से बुलाएँ?';

  @override
  String get nicknameHint => 'वैकल्पिक';

  @override
  String get usualPeriodLength => 'पीरियड की आम लंबाई';

  @override
  String get usualCycleLength => 'साइकिल की आम लंबाई';

  @override
  String get pausePredictions => 'अनुमान रोकें';

  @override
  String get pausePredictionsHint =>
      'प्रेग्नेंसी, डिलीवरी के बाद, हार्मोन में बदलाव, या जब भी आप अनुमान न देखना चाहें।';

  @override
  String get pauseReason => 'वजह (वैकल्पिक, निजी)';

  @override
  String get reasonPregnancy => 'प्रेग्नेंसी';

  @override
  String get reasonPostpartum => 'डिलीवरी के बाद';

  @override
  String get reasonHormonal => 'हार्मोन में बदलाव';

  @override
  String get reasonOther => 'कुछ और';

  @override
  String get showPhases => 'साइकिल के चरण दिखाएँ';

  @override
  String get fertileWindow => 'फ़र्टाइल विंडो के अनुमान दिखाएँ';

  @override
  String get fertileWindowHint =>
      'पहले से बंद है। कैलेंडर पर आधारित अनुमान गर्भनिरोध के लिए भरोसेमंद नहीं हैं और ओव्यूलेशन की पुष्टि नहीं करते।';

  @override
  String get fertileConsentTitle => 'फ़र्टाइल अनुमानों के बारे में';

  @override
  String get fertileConsentBody =>
      'ये आपकी पिछली साइकिल पर आधारित कैलेंडर अनुमान हैं। ये कई दिन तक ग़लत हो सकते हैं और इन्हें गर्भनिरोध के लिए या ओव्यूलेशन की पुष्टि के लिए इस्तेमाल नहीं करना चाहिए।';

  @override
  String get iUnderstand => 'मैं समझ गई';

  @override
  String get voiceSettings => 'वॉइस सेटिंग्स';

  @override
  String get voiceFeedback => 'बोलकर जवाब';

  @override
  String get voiceSpeed => 'बोलने की रफ़्तार';

  @override
  String get voiceSlow => 'धीमा';

  @override
  String get voiceFast => 'तेज़';

  @override
  String get voicePick => 'आवाज़';

  @override
  String get voiceDefault => 'फ़ोन की डिफ़ॉल्ट';

  @override
  String get voiceTest =>
      'नमस्ते! मैं BloomCycle हूँ। आज आप कैसा महसूस कर रही हैं?';

  @override
  String get voiceOnDeviceOnly => 'सिर्फ़ फ़ोन पर ही आवाज़ पहचानें';

  @override
  String get voiceOnDeviceOnlyHint =>
      'अगर आपका फ़ोन बिना इंटरनेट आवाज़ नहीं पहचान सकता, तो ऑनलाइन सर्विस इस्तेमाल करने के बजाय वॉइस बंद हो जाएगी।';

  @override
  String get voiceLangNote =>
      'अगर आपका फ़ोन सपोर्ट करता है, तो वॉइस ऐप की भाषा में काम करती है।';

  @override
  String get appearance => 'रूप-रंग';

  @override
  String get theme => 'थीम';

  @override
  String get thCherry => 'चेरी ब्लॉसम';

  @override
  String get thLavender => 'लैवेंडर ड्रीम';

  @override
  String get thPeach => 'पीच ब्लूम';

  @override
  String get thMint => 'मिंट गार्डन';

  @override
  String get thOcean => 'ओशन ब्रीज़';

  @override
  String get thCream => 'मिनिमल क्रीम';

  @override
  String get thMidnight => 'मिडनाइट ब्लूम';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get modeSystem => 'फ़ोन जैसा';

  @override
  String get modeLight => 'लाइट';

  @override
  String get modeDark => 'डार्क';

  @override
  String get highContrast => 'हाई कॉन्ट्रास्ट';

  @override
  String get reduceMotion => 'एनिमेशन कम करें';

  @override
  String get handedness => 'माइक बटन किस तरफ़';

  @override
  String get rightHand => 'दाईं ओर';

  @override
  String get leftHand => 'बाईं ओर';

  @override
  String get textSizeNote =>
      'टेक्स्ट का साइज़ आपके फ़ोन की फ़ॉन्ट सेटिंग के हिसाब से होता है।';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'फ़ोन जैसा';

  @override
  String get translationNote =>
      'अंग्रेज़ी के अलावा बाकी अनुवादों की पेशेवर समीक्षा बाकी है।';

  @override
  String get privacySecurity => 'प्राइवेसी और सुरक्षा';

  @override
  String get privateMode => 'प्राइवेट रिमाइंडर';

  @override
  String get privateModeHint =>
      'नोटिफ़िकेशन में लिखा होगा \"आपके लिए एक छोटा-सा रिमाइंडर।\" और आपकी साइकिल का कभी ज़िक्र नहीं होगा।';

  @override
  String get explicitConsentTitle =>
      'नोटिफ़िकेशन में साइकिल की जानकारी दिखाएँ?';

  @override
  String get explicitConsentBody =>
      'जो भी आपकी लॉक स्क्रीन देखे, वह \"आपका अगला पीरियड तीन दिनों में आने की उम्मीद है।\" जैसे मैसेज पढ़ सकता है।';

  @override
  String get speakSensitive => 'साइकिल की जानकारी बोलकर बताएँ';

  @override
  String get speakSensitiveHint =>
      'बंद होने पर BloomCycle साइकिल की जानकारी स्क्रीन पर दिखाता है, लेकिन बोलकर नहीं बताता।';

  @override
  String get speakConsentTitle => 'साइकिल की जानकारी बोलकर बताएँ?';

  @override
  String get speakConsentBody =>
      'आपके पास के लोग \"आपका अगला पीरियड तीन दिनों में शुरू होने का अनुमान है।\" जैसी बातें सुन सकते हैं।';

  @override
  String get appLock => 'ऐप लॉक';

  @override
  String get lockNone => 'बंद';

  @override
  String get lockBiometric => 'फ़िंगरप्रिंट / चेहरा';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'कितनी देर बाद लॉक हो';

  @override
  String get immediately => 'तुरंत';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'हाल के ऐप्स में ऐप का प्रीव्यू छिपाएँ';

  @override
  String get biometricUnavailable =>
      'इस फ़ोन पर फ़िंगरप्रिंट या फ़ेस अनलॉक सेट नहीं है।';

  @override
  String get setPin => '4–6 अंकों का PIN सेट करें';

  @override
  String get confirmPin => 'इसे फिर से डालें';

  @override
  String get pinMismatch => 'दोनों PIN मेल नहीं खाते। फिर से कोशिश करें।';

  @override
  String get enterPin => 'अपना PIN डालें';

  @override
  String get wrongPin => 'यह PIN सही नहीं है।';

  @override
  String get unlock => 'अनलॉक करें';

  @override
  String get unlockReason => 'BloomCycle अनलॉक करें';

  @override
  String get lockedTitle => 'BloomCycle लॉक है';

  @override
  String get forgotPin => 'PIN भूल गईं?';

  @override
  String get forgotPinBody =>
      'आपकी प्राइवेसी के लिए, भूला हुआ PIN वापस नहीं मिल सकता। आप इस फ़ोन से BloomCycle का डेटा मिटाकर नए सिरे से शुरू कर सकती हैं।';

  @override
  String get eraseAndReset => 'मिटाएँ और नए सिरे से शुरू करें';

  @override
  String get consentHistory => 'आपकी पसंद';

  @override
  String get consentGranted => 'अनुमति दी';

  @override
  String get consentWithdrawn => 'बंद किया';

  @override
  String get conSpoken => 'बोलकर बताई गई साइकिल जानकारी';

  @override
  String get conExplicit => 'पूरी जानकारी वाले नोटिफ़िकेशन';

  @override
  String get conFertility => 'फ़र्टाइल अनुमान';

  @override
  String get conExport => 'एक्सपोर्ट शेयर किया';

  @override
  String get voiceProcessing => 'आवाज़ की प्रोसेसिंग';

  @override
  String get dataStaysHere =>
      'आपके रिकॉर्ड एन्क्रिप्टेड हैं और सिर्फ़ इसी फ़ोन में सेव हैं। BloomCycle में कोई अकाउंट, विज्ञापन, एनालिटिक्स या आपका डेटा रखने वाला सर्वर नहीं है।';

  @override
  String get yourData => 'आपका डेटा';

  @override
  String get exportTitle => 'एक्सपोर्ट और रिपोर्ट';

  @override
  String get exportFormat => 'फ़ॉर्मेट';

  @override
  String get fmtPdf => 'PDF रिपोर्ट';

  @override
  String get fmtCsv => 'स्प्रेडशीट (CSV)';

  @override
  String get fmtJson => 'बैकअप फ़ाइल (JSON)';

  @override
  String get exportRange => 'तारीख़ों का दायरा';

  @override
  String get rangeEverything => 'सब कुछ';

  @override
  String get exportInclude => 'शामिल करें';

  @override
  String get incPeriods => 'पीरियड का इतिहास';

  @override
  String get incCycles => 'साइकिल और पीरियड की लंबाई';

  @override
  String get incFlow => 'फ़्लो';

  @override
  String get incSymptoms => 'लक्षण और मूड';

  @override
  String get incNotes => 'निजी नोट्स';

  @override
  String get exportButton => 'बनाएँ और शेयर करें';

  @override
  String get exportConfirmTitle => 'यह रिपोर्ट शेयर करें?';

  @override
  String get exportConfirmBody =>
      'इसमें आपके निजी स्वास्थ्य रिकॉर्ड हैं। यह सिर्फ़ वहीं जाएगी जहाँ आप अगले चरण में चुनेंगी।';

  @override
  String get reportTitle => 'BloomCycle हेल्थ रिपोर्ट';

  @override
  String get reportDisclaimer =>
      'यूज़र द्वारा दर्ज जानकारी और अनुमान। यह डॉक्टरी जाँच (डायग्नोसिस) नहीं है।';

  @override
  String reportGenerated(String date) {
    return '$date को बनाई गई';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'अवधि: $from – $to';
  }

  @override
  String get colStart => 'शुरुआत';

  @override
  String get colEnd => 'अंत';

  @override
  String get colDays => 'पीरियड के दिन';

  @override
  String get colCycle => 'साइकिल की लंबाई';

  @override
  String get colFlow => 'सबसे ज़्यादा फ़्लो';

  @override
  String get backupRestore => 'बैकअप और रीस्टोर';

  @override
  String get backupHint =>
      'एक एन्क्रिप्टेड बैकअप बनाएँ जिसे आप किसी सुरक्षित जगह रख सकें, जैसे अपनी क्लाउड ड्राइव में।';

  @override
  String get backupPassphrase => 'बैकअप पासवर्ड';

  @override
  String get backupPassphraseHint =>
      'कम से कम 8 अक्षर। रीस्टोर करने के लिए इसकी ज़रूरत होगी — यह वापस नहीं मिल सकता।';

  @override
  String get createBackup => 'एन्क्रिप्टेड बैकअप बनाएँ';

  @override
  String get restoreBackup => 'बैकअप से रीस्टोर करें';

  @override
  String get restoreConfirmTitle => 'यह बैकअप रीस्टोर करें?';

  @override
  String get restoreConfirmBody =>
      'इससे इस फ़ोन के रिकॉर्ड, बैकअप वाले रिकॉर्ड से बदल जाएँगे।';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n पीरियड रीस्टोर हुए',
      one: '1 पीरियड रीस्टोर हुआ',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'यह फ़ाइल रीस्टोर नहीं हो सकी। पासवर्ड जाँचें और देखें कि यह BloomCycle का बैकअप ही है।';

  @override
  String get passwordTooShort => 'कम से कम 8 अक्षर इस्तेमाल करें।';

  @override
  String get deleteAll => 'मेरा सारा डेटा हटाएँ';

  @override
  String get deleteAllHint =>
      'इस फ़ोन से हर रिकॉर्ड, रिमाइंडर और सेटिंग मिटा देता है।';

  @override
  String get deleteAllTitle => 'सब कुछ हटाएँ?';

  @override
  String get deleteAllBody =>
      'सभी पीरियड, लॉग, नोट्स, रिमाइंडर और सेटिंग्स इस फ़ोन से मिट जाएँगे। इसे वापस नहीं किया जा सकता। जो बैकअप आपने कहीं और सेव किए हैं, उन पर कोई असर नहीं होगा।';

  @override
  String get deleteAllType => 'पुष्टि के लिए DELETE टाइप करें';

  @override
  String get deleteAllDone => 'सब कुछ मिटा दिया गया है।';

  @override
  String get learnTitle => 'जानें';

  @override
  String get reviewPending =>
      'जानकारी के लिए सामग्री — डॉक्टरी समीक्षा बाकी है। यह मेडिकल सलाह नहीं है।';

  @override
  String get seeDoctorTitle => 'डॉक्टर को कब दिखाएँ';

  @override
  String get help => 'मदद और सपोर्ट';

  @override
  String get helpBody =>
      'BloomCycle बिना इंटरनेट काम करता है। अगर रिमाइंडर नहीं आते, तो रिमाइंडर जाँच खोलें। किसी और बात के लिए support@baniantreee.com पर लिखें।';

  @override
  String get privacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get terms => 'इस्तेमाल की शर्तें';

  @override
  String get medicalDisclaimer => 'मेडिकल डिस्क्लेमर';

  @override
  String version(String v) {
    return 'वर्ज़न $v';
  }

  @override
  String get shortcutLog => 'पीरियड दर्ज करें';

  @override
  String get shortcutAsk => 'BloomCycle से पूछें';

  @override
  String get errorGeneric => 'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'बीच में';
}
