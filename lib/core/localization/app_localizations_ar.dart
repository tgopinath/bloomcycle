// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class LAr extends L {
  LAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'ازدهري بإيقاعك الخاص.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'مرحبًا بك في BloomCycle';

  @override
  String get onbWelcomeBody => 'قليل من العناية لكل مرحلة من مراحلِك.';

  @override
  String get onbWelcomePrivacy =>
      'لا حاجة لإنشاء حساب. كل شيء يبقى على هذا الهاتف.';

  @override
  String get onbStart => 'لنبدأ';

  @override
  String get onbLastTitle => 'متى بدأت دورتكِ الشهرية الأخيرة؟';

  @override
  String get onbLastHint => 'اضغطي على يوم. التخمين التقريبي لا بأس به.';

  @override
  String get onbLastDontRemember => 'لا أتذكر';

  @override
  String get onbLengthTitle => 'كم تستمر دورتكِ الشهرية عادةً؟';

  @override
  String get onbCycleTitle => 'كم يوماً يمر عادةً بين دورتيكِ الشهريتين؟';

  @override
  String get onbCycleHint =>
      'احسبي من اليوم الأول للدورة الأولى إلى اليوم الأول للدورة التالية.';

  @override
  String get notSure => 'لست متأكداً';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أيام',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'كيف تودين أن نذكركِ؟';

  @override
  String get onbRemindHint => 'يمكنكِ تغيير ذلك في أي وقت.';

  @override
  String get styleSound => 'صوت';

  @override
  String get styleVoice => 'صوت';

  @override
  String get styleVibration => 'اهتزاز';

  @override
  String get styleSilent => 'إشعار صامت';

  @override
  String get onbReadyTitle => 'أنتِ مستعدة للتفتح!';

  @override
  String get onbReadyBody =>
      'سجلي ما تحبين، وقتما تحبين. ستصبح تقديراتكِ أدق مع مرور الوقت.';

  @override
  String get onbOpen => 'فتح BloomCycle';

  @override
  String get next => 'التالي';

  @override
  String get skip => 'تخطي';

  @override
  String get back => 'رجوع';

  @override
  String get done => 'تم';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get undo => 'تراجع';

  @override
  String get close => 'إغلاق';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get continueLabel => 'استمرار';

  @override
  String get learnMore => 'معرفة المزيد';

  @override
  String get navToday => 'اليوم';

  @override
  String get navCalendar => 'تقويم';

  @override
  String get navInsights => 'رؤى';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get askBloom => 'فقط اسأل BloomCycle';

  @override
  String get voiceButtonLabel => 'المساعد الصوتي';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'إنه اليوم $n من الحيض.';
  }

  @override
  String cycleDayLine(int n) {
    return 'اليوم $n من الدورة';
  }

  @override
  String get takeItEasy => 'خذي الأمور ببساطة اليوم.';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get nextExpectedIn => 'موعد دورتك الشهرية القادم متوقع خلال';

  @override
  String get nextWindow => 'قد تبدأ دورتك القادمة بين';

  @override
  String nextAround(String date) {
    return 'حوالي $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'قد تبدأ دورتك في أي يوم الآن';

  @override
  String get maybeLate => 'قد تتأخر دورتك قليلاً';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أيام بعد التقدير',
      one: 'بعد يوم واحد من التقدير',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'تتغير الدورات لأسباب عديدة — التوتر، السفر، النوم. إذا كنتِ قلقة، يمكن للطبيب المساعدة.';

  @override
  String onPeriodTitle(int n) {
    return 'اليوم $n من الحيض';
  }

  @override
  String get logEndHint => 'اضغطي على \"انتهت الدورة\" عند انتهائها.';

  @override
  String get noDataTitle => 'لنبدأ في تتبع إيقاعك';

  @override
  String get noDataBody => 'سجلي دورتك عندما تأتي وسيبدأ BloomCycle في التعلم.';

  @override
  String get pausedTitle => 'التوقعات متوقفة';

  @override
  String get pausedBody =>
      'لا يزال بإمكانك تسجيل أي شيء. أعد تشغيل التوقعات في الإعدادات.';

  @override
  String get learningNote =>
      'ما زلنا نتعلم إيقاعك. قد تتغير تقديراتك مع تسجيل المزيد من الدورات.';

  @override
  String get estimateNote => 'تقدير بناءً على دوراتك المسجلة — وليس ضمانًا.';

  @override
  String get irregularNote => 'دوراتك تتغير، لذا فإن هذا النطاق أوسع.';

  @override
  String get logPeriod => 'تسجيل الدورة';

  @override
  String get periodEnded => 'انتهت الدورة';

  @override
  String get phaseMenstrual => 'الدورة';

  @override
  String get phaseFollicular => 'مرحلة الجريب';

  @override
  String get phaseOvulation => 'التبويض (تقديري)';

  @override
  String get phaseLuteal => 'المرحلة اللوتينية';

  @override
  String get currentPhase => 'المرحلة الحالية';

  @override
  String get avgCycleShort => 'متوسط الدورة';

  @override
  String get howFeeling => 'كيف تشعرين اليوم؟';

  @override
  String get logMore => 'المزيد';

  @override
  String get upcomingReminder => 'التذكير التالي';

  @override
  String get noReminders => 'لا توجد تذكيرات';

  @override
  String get addReminder => 'إضافة تذكير';

  @override
  String get water => 'ماء';

  @override
  String get sleep => 'نوم';

  @override
  String get energy => 'الطاقة';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أكواب',
      one: 'كوب واحد',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'اضغط للتسجيل';

  @override
  String get energyLow => 'منخفض';

  @override
  String get energyOk => 'عادي';

  @override
  String get energyHigh => 'مرتفع';

  @override
  String get logPeriodTitle => 'سجل دورتك';

  @override
  String get periodStartedOn => 'بدأت في';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get pickDate => 'اختر تاريخًا';

  @override
  String get flow => 'التدفق';

  @override
  String get flowLight => 'خفيف';

  @override
  String get flowMedium => 'متوسط';

  @override
  String get flowHeavy => 'غزير';

  @override
  String get flowVeryHeavy => 'غزير جداً';

  @override
  String get spotting => 'تنقيط';

  @override
  String get spottingHint =>
      'يتم تسجيل البقع الخفيفة بشكل منفصل عن الدورة الشهرية.';

  @override
  String get periodLogged => 'تم تسجيل الدورة. اعتني بنفسك اليوم.';

  @override
  String get periodEndedSaved => 'تم حفظ نهاية الدورة.';

  @override
  String alreadyOnPeriod(String date) {
    return 'لقد سجلت بالفعل دورة بدأت في $date.';
  }

  @override
  String get dateInFuture => 'لا يمكن تسجيل الدورات الشهرية في المستقبل.';

  @override
  String get heavyCare =>
      'النزيف الغزير جدًا (تبليل الفوطة أو السدادة كل ساعة) أو الشعور بالإغماء هو سبب لرؤية الطبيب قريبًا.';

  @override
  String get feelingsTitle => 'كيف حالك اليوم؟';

  @override
  String get mood => 'المزاج';

  @override
  String get symptoms => 'الأعراض';

  @override
  String get lifestyle => 'نمط الحياة';

  @override
  String get notes => 'ملاحظة خاصة';

  @override
  String get notesHint => 'أنت فقط من يمكنه رؤية هذا.';

  @override
  String get severity => 'ما مدى قوته؟';

  @override
  String get mild => 'خفيف';

  @override
  String get moderate => 'متوسط';

  @override
  String get severe => 'شديد';

  @override
  String get addCustomSymptom => 'أضف خاصتك';

  @override
  String get customSymptomHint => 'مثلاً: ألم في الساقين';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get severePainCare =>
      'الألم الشديد الذي يمنعك من ممارسة حياتك اليومية يستدعي استشارة الطبيب.';

  @override
  String get exercise => 'تمارين';

  @override
  String get appetite => 'شهية';

  @override
  String get cravings => 'اشتهاء';

  @override
  String minutes(int n) {
    return '$n دقيقة';
  }

  @override
  String get moodHappy => 'سعيد';

  @override
  String get moodCalm => 'هادئ';

  @override
  String get moodEnergetic => 'نشيط';

  @override
  String get moodEmotional => 'عاطفي';

  @override
  String get moodSad => 'حزين';

  @override
  String get moodIrritated => 'منزعج';

  @override
  String get moodStressed => 'مجهد';

  @override
  String get moodTired => 'متعب';

  @override
  String get symCramps => 'تقلصات';

  @override
  String get symHeadache => 'صداع';

  @override
  String get symBackPain => 'ألم الظهر';

  @override
  String get symBloating => 'انتفاخ';

  @override
  String get symAcne => 'حب الشباب';

  @override
  String get symFatigue => 'إرهاق';

  @override
  String get symNausea => 'غثيان';

  @override
  String get symBreastTenderness => 'ألم الثدي';

  @override
  String get symDizziness => 'دوار';

  @override
  String get calendarTitle => 'تقويم';

  @override
  String get jumpToday => 'اليوم';

  @override
  String get prevMonth => 'الشهر الماضي';

  @override
  String get nextMonth => 'الشهر القادم';

  @override
  String get legendRecorded => 'الدورة';

  @override
  String get legendPredicted => 'تقدير';

  @override
  String get legendSpotting => 'تنقيط';

  @override
  String get legendSymptoms => 'تم التسجيل';

  @override
  String get legendReminder => 'تذكير';

  @override
  String get legendFertile => 'خصوبة (تقديرية)';

  @override
  String get daySummaryEmpty => 'لا توجد سجلات لهذا اليوم.';

  @override
  String get logThisDay => 'تسجيل المشاعر';

  @override
  String get startPeriodHere => 'بدأت الدورة في هذا اليوم';

  @override
  String get endPeriodHere => 'انتهت الدورة في هذا اليوم';

  @override
  String get predictedDay => 'يوم حيض متوقع';

  @override
  String get fertileDay => 'يوم الخصوبة المتوقع — ليس لمنع الحمل';

  @override
  String get cellRecorded => 'الدورة الشهرية';

  @override
  String get cellPredicted => 'الدورة المتوقعة';

  @override
  String get cellSpotting => 'تنقيط';

  @override
  String get cellLogged => 'لديه ملاحظات';

  @override
  String get cellToday => 'اليوم';

  @override
  String get insightsTitle => 'رؤى';

  @override
  String get range3 => '3 أشهر';

  @override
  String get range6 => '6 أشهر';

  @override
  String get range12 => 'سنة واحدة';

  @override
  String get rangeAll => 'الكل';

  @override
  String get avgCycle => 'متوسط الدورة';

  @override
  String get avgPeriod => 'متوسط مدة الحيض';

  @override
  String get variability => 'تفاوت';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n أيام',
      one: '± يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'متوسط طول دورتك هو $n يومًا.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'عادة ما تستمر دورتك حوالي $n يومًا.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'لقد سجلت $symptom خلال $k من آخر $n دورات لك.';
  }

  @override
  String insightVaries(int n) {
    return 'تفاوت طول دورتك بمقدار يصل إلى $n أيام.';
  }

  @override
  String get insightUnusual =>
      'دوراتك الأخيرة خارج النطاق المعتاد (21-45 يومًا). قد يكون هذا طبيعيًا بالنسبة لك — إذا استمر ذلك، فمن الجيد استشارة الطبيب.';

  @override
  String get insightsEmpty =>
      'سجلي فترتين لتتمكني من رؤية أولى رؤى الدورة الشهرية.';

  @override
  String get recentCycles => 'الدورات الأخيرة';

  @override
  String cycleBarLabel(String date, int n) {
    return 'بدء الدورة $date: $n أيام';
  }

  @override
  String get currentCycle => 'الآن';

  @override
  String get commonSymptoms => 'أعراض شائعة';

  @override
  String get moodPatterns => 'الحالات المزاجية';

  @override
  String get energyPatterns => 'الطاقة';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مرات',
      one: 'مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'استماع';

  @override
  String get cycleHistory => 'سجل الدورة';

  @override
  String get notDiagnosis =>
      'هذه أنماط بناءً على ما سجلتِه، وليست استنتاجات طبية.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أيام من الدورة',
      one: 'يوم واحد من الدورة',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'مستمر';

  @override
  String get deletePeriodQ => 'هل تريد حذف هذه الدورة؟';

  @override
  String get deletePeriodBody => 'سيؤدي هذا إلى إزالة السجل وتحديث تقديراتك.';

  @override
  String get periodDeleted => 'تم حذف الدورة';

  @override
  String get editPeriod => 'تعديل الدورة';

  @override
  String get startDate => 'بدء';

  @override
  String get endDate => 'إنهاء';

  @override
  String get noEndYet => 'لم ينتهِ بعد';

  @override
  String get healthReport => 'تقرير الصحة';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'جاري الاستماع…';

  @override
  String get voiceTapToSpeak => 'اضغطي على الزهرة وتحدثي';

  @override
  String get voiceThinking => 'لحظة واحدة…';

  @override
  String get voiceTypeInstead => 'اكتب بدلاً من ذلك';

  @override
  String get voiceTypeHint => 'مثلاً: بدأت دورتي اليوم';

  @override
  String get voiceStop => 'إيقاف';

  @override
  String get voiceRepeat => 'تكرار';

  @override
  String get voiceStopSpeaking => 'التوقف عن الكلام';

  @override
  String get voiceUnavailable =>
      'الصوت غير متاح على هذا الجهاز حاليًا. يمكنك الكتابة بدلاً من ذلك.';

  @override
  String get voiceMicDenied =>
      'الوصول إلى الميكروفون متوقف. يمكنك الكتابة بدلاً من ذلك، أو السماح للميكروفون في إعدادات هاتفك.';

  @override
  String get voiceOnDevice => 'يتم معالجة الكلام على هذا الهاتف.';

  @override
  String get voiceProvider =>
      'يتم معالجة الكلام بواسطة خدمة الكلام في هاتفك (Google أو Apple) وقد تستخدم الإنترنت. لا تقوم BloomCycle مطلقًا بتخزين الصوت أو ما قلته.';

  @override
  String get voiceExamples => 'حاول قول';

  @override
  String get voiceEx1 => 'بدأت دورتي الشهرية اليوم';

  @override
  String get voiceEx2 => 'متى موعد دورتي القادمة؟';

  @override
  String get voiceEx3 => 'لدي تشنجات';

  @override
  String get voiceEx4 => 'ذكرني قبل يومين';

  @override
  String get rNotUnderstood =>
      'عذرًا، لم أفهم ذلك. يمكنك قول أشياء مثل \"بدأت دورتي الشهرية اليوم\" أو \"متى ستكون دورتي القادمة؟\"';

  @override
  String rPeriodStarted(String when) {
    return 'فهمت. لقد سجلت بدء دورتك في $when. اعتنِ بنفسك.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'حسناً، لقد سجلت أن دورتك انتهت في $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'لم أتمكن من العثور على دورة شهرية جارية. هل ترغب في تسجيل واحدة أولاً؟';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'من المتوقع أن تبدأ دورتك القادمة خلال $n أيام، حوالي $date.',
      one: 'من المتوقع أن تبدأ دورتك القادمة خلال يوم واحد، حوالي $date.',
      zero: 'من المتوقع أن تبدأ دورتك القادمة اليوم، حوالي $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'قد تبدأ دورتك القادمة بين $from و $to. ما زلت أتعلم نمط دورتك.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يتبقى حوالي $n أيام.',
      one: 'يتبقى يوم واحد تقريبًا.',
      zero: 'قد تبدأ دورتك الشهرية اليوم.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قد تتأخر دورتك الشهرية قليلاً — $n أيام بعد الموعد المتوقع.',
      one: 'قد تتأخر دورتك الشهرية قليلاً — يوم واحد بعد الموعد المتوقع.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'أنتِ في اليوم $n من الحيض.';
  }

  @override
  String get rNoData =>
      'ليس لدي معلومات كافية بعد. سجلي دورتكِ الشهرية عند بدئها وسأبدأ في تقديم التوقعات.';

  @override
  String get rPaused => 'التوقعات متوقفة حالياً.';

  @override
  String get rDiscreet => 'لقد عرضت ذلك على الشاشة.';

  @override
  String rLoggedSymptom(String what) {
    return 'تم التسجيل: $what اليوم. أتمنى أن تشعري بتحسن قريباً.';
  }

  @override
  String rLoggedMood(String what) {
    return 'تم تسجيل أنكِ تشعرين بـ $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'حسناً، تم تسجيل تدفق $what لهذا اليوم.';
  }

  @override
  String get rLoggedSpotting => 'تم تسجيل التنقيط.';

  @override
  String get rAskTime => 'في أي وقت تودين تلقي التذكير؟';

  @override
  String get rAskDays => 'قبل كم يوماً من دورتكِ الشهرية يجب أن أذكركِ؟';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم ضبط تذكيركِ في $time، قبل $n أيام من دورتكِ المتوقعة.',
      one: 'تم ضبط تذكيركِ في $time، قبل يوم واحد من دورتكِ المتوقعة.',
      zero: 'تم ضبط تذكيركِ في $time، في يوم دورتكِ المتوقعة.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'جاري فتح $screen.';
  }

  @override
  String get rPrivateOn =>
      'وضع الخصوصية مفعل. لن تذكر الإشعارات والتذكيرات الصوتية دورتكِ الشهرية.';

  @override
  String get rUndone => 'تم — لقد تراجعت عن ذلك.';

  @override
  String get rNothingToUndo => 'لا يوجد شيء للتراجع عنه.';

  @override
  String get rCancelled => 'حسناً، تم الإلغاء.';

  @override
  String get rSaved => 'تم الحفظ.';

  @override
  String get rHelp =>
      'يمكنكِ تسجيل دورتكِ، والسؤال عن موعدها، وتسجيل شعوركِ، وضبط التذكيرات، أو فتح أي شاشة. جربي قول \"أشعر بصداع\" أو \"أظهر تقويمي\".';

  @override
  String get rReportIntro => 'إليك ملخصك.';

  @override
  String get rChangeSound => 'هذه هي أصوات التذكير. اضغطي على أحدها لسماعه.';

  @override
  String get remindersTitle => 'تذكيرات';

  @override
  String get remindersEmpty => 'تنبيهات لطيفة، فقط عندما تريدها.';

  @override
  String get newReminder => 'تذكير جديد';

  @override
  String get editReminder => 'تعديل التذكير';

  @override
  String get reminderType => 'لماذا؟';

  @override
  String get kindUpcoming => 'قبل الدورة الشهرية';

  @override
  String get kindStart => 'يوم حيض متوقع';

  @override
  String get kindEndCheckin => 'نهاية الدورة';

  @override
  String get kindDailyLog => 'تسجيل يومي';

  @override
  String get kindHydration => 'شرب الماء';

  @override
  String get kindMedication => 'تناول الدواء';

  @override
  String get kindWellness => 'لحظة لنفسي';

  @override
  String get kindCustom => 'مخصص';

  @override
  String get kindFertile => 'فترة الخصوبة (تقديرية)';

  @override
  String get whenLabel => 'متى؟';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قبل $n أيام',
      one: 'قبل يوم واحد',
      zero: 'في التاريخ المتوقع',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'كل يوم';

  @override
  String get onDate => 'في تاريخ معين';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get deliveryLabel => 'كيف تريد استلامها؟';

  @override
  String get soundLabel => 'صوت';

  @override
  String get labelLabel => 'الاسم (اختياري)';

  @override
  String get medicationHint => 'مثلاً: حبوب الحديد';

  @override
  String get reminderSaved => 'تم حفظ التذكير';

  @override
  String get reminderDeleted => 'تم حذف التذكير';

  @override
  String get deleteReminderQ => 'هل تريد حذف هذا التذكير؟';

  @override
  String get notifPermissionDenied =>
      'إشعارات BloomCycle مغلقة، لذا لا يمكن ظهور التذكيرات. يمكنك تشغيلها في إعدادات هاتفك.';

  @override
  String get openPhoneSettings => 'فتح إعدادات الهاتف';

  @override
  String get notificationHistory => 'سجل الإشعارات';

  @override
  String get historyEmpty => 'ستظهر التذكيرات التي تلقيتها هنا.';

  @override
  String get histDelivered => 'تم التسليم';

  @override
  String get histOpened => 'تم الفتح';

  @override
  String get histSnoozed => 'تم تأجيله';

  @override
  String get histDismissed => 'تم الإلغاء';

  @override
  String get diagnostics => 'تذكير بالفحص';

  @override
  String get diagNotifications => 'السماح بالإشعارات';

  @override
  String get diagExact => 'التوقيت الدقيق (المنبهات والتذكيرات)';

  @override
  String get diagExactHint =>
      'بدون هذا، قد يقوم Android بتأخير وصول التذكيرات لبضع دقائق لتوفير البطارية.';

  @override
  String get diagPending => 'التذكيرات المجدولة';

  @override
  String get diagTimezone => 'المنطقة الزمنية';

  @override
  String get diagBattery =>
      'إذا وصلت التذكيرات متأخرة، فقم بضبط استخدام البطارية لـ BloomCycle على \"غير مقيد\" في إعدادات هاتفك.';

  @override
  String get diagIosFocus =>
      'في iPhone، يمكن لوضع التركيز والوضع الصامت إخفاء التذكيرات أو كتم صوتها. يمكنك السماح لـ BloomCycle في إعدادات التركيز.';

  @override
  String get sendTest => 'إرسال تذكير تجريبي';

  @override
  String get testSent => 'تم إرسال تذكير تجريبي';

  @override
  String get allow => 'سماح';

  @override
  String get on => 'تشغيل';

  @override
  String get off => 'إيقاف';

  @override
  String get unknown => 'غير معروف';

  @override
  String get quietHours => 'ساعات الهدوء';

  @override
  String get quietHoursHint =>
      'التذكيرات التي تقع في ساعات الهدوء ستصل عند انتهائها.';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get snooze => 'غفوة لمدة ساعة';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get soundsTitle => 'صوت التذكير';

  @override
  String get sndGentleBell => 'جرس لطيف';

  @override
  String get sndFlowerChime => 'رنين الزهور';

  @override
  String get sndMorningBirds => 'طيور الصباح';

  @override
  String get sndSoftPiano => 'بيانو ناعم';

  @override
  String get sndWaterDrops => 'قطرات الماء';

  @override
  String get sndRain => 'مطر';

  @override
  String get sndOceanWaves => 'أمواج المحيط';

  @override
  String get sndBambooChime => 'رنين الخيزران';

  @override
  String get sndGardenBreeze => 'نسيم الحديقة';

  @override
  String get sndCalmMelody => 'لحن هادئ';

  @override
  String get sndStandardAlert => 'تنبيه قياسي';

  @override
  String get preview => 'تشغيل';

  @override
  String get nDiscreet => 'تذكير بسيط لك.';

  @override
  String get nVoiceDiscreet => 'مرحباً، لديك تذكير من BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'من المتوقع أن تبدأ دورتك القادمة بعد $n أيام.',
      one: 'من المتوقع أن تبدأ دورتك القادمة غداً.',
      zero: 'قد تبدأ دورتك الشهرية اليوم.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => 'هل انتهت دورتك؟ اضغط للتحديث.';

  @override
  String get nDailyLog => 'كيف تشعرين اليوم؟';

  @override
  String get nHydration => 'وقت شرب كوب من الماء 💧';

  @override
  String get nWellness => 'خذ لحظة لنفسك.';

  @override
  String get nFertileExplicit => 'ستبدأ نافذة الخصوبة المتوقعة قريبًا.';

  @override
  String get nTestBody => 'هكذا ستبدو تنبيهاتك.';

  @override
  String channelName(String sound) {
    return '$sound تذكيرات';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get secCycle => 'دورتك';

  @override
  String get secReminders => 'تذكيرات';

  @override
  String get secVoice => 'صوت';

  @override
  String get secLook => 'المظهر والمظهر';

  @override
  String get secPrivacy => 'الخصوصية والبيانات';

  @override
  String get secLearn => 'تعلم';

  @override
  String get secAbout => 'حول';

  @override
  String get cycleSettings => 'إعدادات الدورة';

  @override
  String get nickname => 'كيف يجب أن نناديك؟';

  @override
  String get nicknameHint => 'اختياري';

  @override
  String get usualPeriodLength => 'مدة الحيض المعتادة';

  @override
  String get usualCycleLength => 'مدة الدورة المعتادة';

  @override
  String get pausePredictions => 'إيقاف التوقعات مؤقتًا';

  @override
  String get pausePredictionsHint =>
      'للحمل، أو بعد الولادة، أو التغيرات الهرمونية، أو في أي وقت لا ترغب فيه برؤية التقديرات.';

  @override
  String get pauseReason => 'السبب (اختياري، خاص)';

  @override
  String get reasonPregnancy => 'الحمل';

  @override
  String get reasonPostpartum => 'بعد الولادة';

  @override
  String get reasonHormonal => 'تغيرات هرمونية';

  @override
  String get reasonOther => 'شيء آخر';

  @override
  String get showPhases => 'إظهار مراحل الدورة';

  @override
  String get fertileWindow => 'عرض تقديرات نافذة الخصوبة';

  @override
  String get fertileWindowHint =>
      'مغلق افتراضيًا. التقديرات التقويمية ليست موثوقة لمنع الحمل ولا تؤكد التبويض.';

  @override
  String get fertileConsentTitle => 'حول تقديرات الخصوبة';

  @override
  String get fertileConsentBody =>
      'هذه تقديرات قائمة على التقويم بناءً على دوراتك السابقة. قد تخطئ بعدة أيام ويجب عدم استخدامها كوسيلة لمنع الحمل أو لتأكيد التبويض.';

  @override
  String get iUnderstand => 'أفهم';

  @override
  String get voiceSettings => 'إعدادات الصوت';

  @override
  String get voiceFeedback => 'ردود صوتية';

  @override
  String get voiceSpeed => 'سرعة التحدث';

  @override
  String get voiceSlow => 'أبطأ';

  @override
  String get voiceFast => 'أسرع';

  @override
  String get voicePick => 'صوت';

  @override
  String get voiceDefault => 'افتراضي الهاتف';

  @override
  String get voiceTest => 'مرحبًا! أنا BloomCycle. كيف تشعر اليوم؟';

  @override
  String get voiceOnDeviceOnly => 'استخدام الكلام على الجهاز فقط';

  @override
  String get voiceOnDeviceOnlyHint =>
      'إذا لم يتمكن هاتفك من التعرف على الكلام دون اتصال بالإنترنت، فسيتم إيقاف تشغيل الصوت بدلاً من استخدام خدمة عبر الإنترنت.';

  @override
  String get voiceLangNote => 'سيعمل الصوت بلغة التطبيق عندما يدعم هاتفك ذلك.';

  @override
  String get appearance => 'المظهر';

  @override
  String get theme => 'المظهر';

  @override
  String get thCherry => 'أزهار الكرز';

  @override
  String get thLavender => 'حلم اللافندر';

  @override
  String get thPeach => 'تفتح الخوخ';

  @override
  String get thMint => 'حديقة النعناع';

  @override
  String get thOcean => 'نسيم المحيط';

  @override
  String get thCream => 'كريمي بسيط';

  @override
  String get thMidnight => 'تفتح منتصف الليل';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get modeSystem => 'مطابقة الهاتف';

  @override
  String get modeLight => 'خفيف';

  @override
  String get modeDark => 'داكن';

  @override
  String get highContrast => 'تباين عالٍ';

  @override
  String get reduceMotion => 'تقليل الحركة';

  @override
  String get handedness => 'جانب زر الميكروفون';

  @override
  String get rightHand => 'يمين';

  @override
  String get leftHand => 'يسار';

  @override
  String get textSizeNote => 'يتبع النص إعدادات حجم الخط في هاتفك.';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'مطابقة الهاتف';

  @override
  String get translationNote =>
      'الترجمات بخلاف الإنجليزية بانتظار المراجعة المهنية.';

  @override
  String get privacySecurity => 'الخصوصية والأمان';

  @override
  String get privateMode => 'تذكيرات خاصة';

  @override
  String get privateModeHint =>
      'تقول الإشعارات \"تذكير بسيط لك\" ولا تذكر دورتك أبدًا.';

  @override
  String get explicitConsentTitle => 'إظهار تفاصيل الدورة في الإشعارات؟';

  @override
  String get explicitConsentBody =>
      'أي شخص يرى شاشة القفل الخاصة بك قد يقرأ رسائل مثل \"من المتوقع أن تبدأ دورتك القادمة في غضون ثلاثة أيام\".';

  @override
  String get speakSensitive => 'قراءة تفاصيل الدورة بصوت عالٍ';

  @override
  String get speakSensitiveHint =>
      'عند إيقاف التشغيل، يعرض BloomCycle تفاصيل الدورة على الشاشة ولكنه لا ينطقها بصوت عالٍ.';

  @override
  String get speakConsentTitle => 'نطق تفاصيل الدورة بصوت عالٍ؟';

  @override
  String get speakConsentBody =>
      'قد يسمع الأشخاص القريبون منك أشياء مثل \"من المتوقع أن تبدأ دورتك القادمة في غضون ثلاثة أيام\".';

  @override
  String get appLock => 'قفل التطبيق';

  @override
  String get lockNone => 'إيقاف';

  @override
  String get lockBiometric => 'بصمة الإصبع / الوجه';

  @override
  String get lockPin => 'رمز PIN';

  @override
  String get lockTimeout => 'القفل بعد';

  @override
  String get immediately => 'فورا';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقائق',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'إخفاء معاينة التطبيق في التطبيقات الأخيرة';

  @override
  String get biometricUnavailable =>
      'لم يتم إعداد بصمة الإصبع أو فتح القفل بالوجه على هذا الهاتف.';

  @override
  String get setPin => 'تعيين رمز PIN مكون من 4-6 أرقام';

  @override
  String get confirmPin => 'أدخلها مرة أخرى';

  @override
  String get pinMismatch => 'رموز PIN غير متطابقة. حاول مرة أخرى.';

  @override
  String get enterPin => 'أدخل رمز PIN';

  @override
  String get wrongPin => 'رمز PIN غير صحيح.';

  @override
  String get unlock => 'إلغاء القفل';

  @override
  String get unlockReason => 'إلغاء قفل BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle مقفل';

  @override
  String get forgotPin => 'هل نسيت رمز PIN؟';

  @override
  String get forgotPinBody =>
      'لحماية خصوصيتك، لا يمكن استرداد رمز PIN المفقود. يمكنك مسح بيانات BloomCycle على هذا الهاتف والبدء من جديد.';

  @override
  String get eraseAndReset => 'مسح والبدء من جديد';

  @override
  String get consentHistory => 'خياراتك';

  @override
  String get consentGranted => 'مسموح به';

  @override
  String get consentWithdrawn => 'متوقف';

  @override
  String get conSpoken => 'تفاصيل الدورة صوتياً';

  @override
  String get conExplicit => 'إشعارات مفصلة';

  @override
  String get conFertility => 'تقديرات الخصوبة';

  @override
  String get conExport => 'تمت مشاركة تصدير';

  @override
  String get voiceProcessing => 'معالجة الصوت';

  @override
  String get dataStaysHere =>
      'بياناتك مشفرة ومخزنة فقط على هذا الهاتف. لا يوجد لدى BloomCycle حسابات، ولا إعلانات، ولا تحليلات، ولا خوادم تحتفظ ببياناتك.';

  @override
  String get yourData => 'بياناتك';

  @override
  String get exportTitle => 'تصدير وتقارير';

  @override
  String get exportFormat => 'تنسيق';

  @override
  String get fmtPdf => 'تقرير PDF';

  @override
  String get fmtCsv => 'جدول بيانات (CSV)';

  @override
  String get fmtJson => 'ملف النسخ الاحتياطي (JSON)';

  @override
  String get exportRange => 'نطاق التاريخ';

  @override
  String get rangeEverything => 'الكل';

  @override
  String get exportInclude => 'تضمين';

  @override
  String get incPeriods => 'سجل الدورة';

  @override
  String get incCycles => 'طول الدورة ومدة الحيض';

  @override
  String get incFlow => 'التدفق';

  @override
  String get incSymptoms => 'الأعراض والمزاج';

  @override
  String get incNotes => 'ملاحظات خاصة';

  @override
  String get exportButton => 'إنشاء ومشاركة';

  @override
  String get exportConfirmTitle => 'هل تريد مشاركة هذا التقرير؟';

  @override
  String get exportConfirmBody =>
      'يحتوي على سجلاتك الصحية الشخصية. لن يُرسل إلا إلى المكان الذي تختارينه في الخطوة التالية.';

  @override
  String get reportTitle => 'تقرير BloomCycle الصحي';

  @override
  String get reportDisclaimer =>
      'ملاحظات وتقديرات مسجلة من قبل المستخدم. ليس تشخيصًا طبيًا.';

  @override
  String reportGenerated(String date) {
    return 'تم الإنشاء في $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'يغطي $from – $to';
  }

  @override
  String get colStart => 'بدء';

  @override
  String get colEnd => 'إنهاء';

  @override
  String get colDays => 'أيام الحيض';

  @override
  String get colCycle => 'طول الدورة';

  @override
  String get colFlow => 'أغزر تدفق';

  @override
  String get backupRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get backupHint =>
      'أنشئ نسخة احتياطية مشفرة يمكنك الاحتفاظ بها في مكان آمن، مثل محرك الأقراص السحابي الخاص بك.';

  @override
  String get backupPassphrase => 'كلمة مرور النسخ الاحتياطي';

  @override
  String get backupPassphraseHint =>
      '8 أحرف على الأقل. ستحتاج إليها للاستعادة — لا يمكن استردادها.';

  @override
  String get createBackup => 'إنشاء نسخة احتياطية مشفرة';

  @override
  String get restoreBackup => 'استعادة من نسخة احتياطية';

  @override
  String get restoreConfirmTitle => 'هل تريد استعادة هذا النسخ الاحتياطي؟';

  @override
  String get restoreConfirmBody =>
      'سيؤدي هذا إلى استبدال السجلات الموجودة على هذا الهاتف بالسجلات الموجودة في النسخة الاحتياطية.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم استعادة $n دورات',
      one: 'تم استعادة دورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'تعذر استعادة هذا الملف. تحقق من كلمة المرور وتأكد من أنها نسخة احتياطية من BloomCycle.';

  @override
  String get passwordTooShort => 'استخدم 8 أحرف على الأقل.';

  @override
  String get deleteAll => 'حذف جميع بياناتي';

  @override
  String get deleteAllHint => 'يمسح كل سجل وتذكير وإعداد من هذا الهاتف.';

  @override
  String get deleteAllTitle => 'حذف الكل؟';

  @override
  String get deleteAllBody =>
      'سيتم مسح جميع الدورات والسجلات والملاحظات والتذكيرات والإعدادات من هذا الهاتف. لا يمكن التراجع عن هذا الإجراء. النسخ الاحتياطية التي حفظتها في مكان آخر لن تتأثر.';

  @override
  String get deleteAllType => 'اكتب DELETE للتأكيد';

  @override
  String get deleteAllDone => 'تم مسح كل شيء.';

  @override
  String get learnTitle => 'تعلم';

  @override
  String get reviewPending =>
      'محتوى تعليمي — في انتظار المراجعة الطبية. ليس نصيحة طبية.';

  @override
  String get seeDoctorTitle => 'متى يجب رؤية الطبيب';

  @override
  String get help => 'المساعدة والدعم';

  @override
  String get helpBody =>
      'يعمل BloomCycle بدون اتصال بالإنترنت. إذا لم تصل التنبيهات، افتح فحص التنبيهات. لأي شيء آخر، اكتب إلى support@baniantreee.com.';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get terms => 'شروط الاستخدام';

  @override
  String get medicalDisclaimer => 'إخلاء مسؤولية طبية';

  @override
  String version(String v) {
    return 'الإصدار $v';
  }

  @override
  String get shortcutLog => 'تسجيل الدورة';

  @override
  String get shortcutAsk => 'اسأل BloomCycle';

  @override
  String get errorGeneric => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'المركز';
}
