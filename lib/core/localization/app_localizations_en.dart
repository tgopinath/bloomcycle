// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LEn extends L {
  LEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Bloom at your own rhythm.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Welcome to BloomCycle';

  @override
  String get onbWelcomeBody => 'A little care for every phase of you.';

  @override
  String get onbWelcomePrivacy =>
      'No account needed. Everything stays on this phone.';

  @override
  String get onbStart => 'Let\'s begin';

  @override
  String get onbLastTitle => 'When did your last period start?';

  @override
  String get onbLastHint => 'Tap a day. A close guess is fine.';

  @override
  String get onbLastDontRemember => 'I don\'t remember';

  @override
  String get onbLengthTitle => 'How long does your period usually last?';

  @override
  String get onbCycleTitle => 'How many days are usually between your periods?';

  @override
  String get onbCycleHint =>
      'Count from the first day of one period to the first day of the next.';

  @override
  String get notSure => 'I\'m not sure';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'How would you like us to remind you?';

  @override
  String get onbRemindHint => 'You can change this anytime.';

  @override
  String get styleSound => 'Sound';

  @override
  String get styleVoice => 'Voice';

  @override
  String get styleVibration => 'Vibration';

  @override
  String get styleSilent => 'Silent notification';

  @override
  String get onbReadyTitle => 'You\'re ready to bloom!';

  @override
  String get onbReadyBody =>
      'Log what you like, when you like. Your estimates get better as you go.';

  @override
  String get onbOpen => 'Open BloomCycle';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get back => 'Back';

  @override
  String get done => 'Done';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get undo => 'Undo';

  @override
  String get close => 'Close';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get continueLabel => 'Continue';

  @override
  String get learnMore => 'Learn more';

  @override
  String get navToday => 'Today';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navInsights => 'Insights';

  @override
  String get navSettings => 'Settings';

  @override
  String get askBloom => 'Just ask BloomCycle';

  @override
  String get voiceButtonLabel => 'Voice assistant';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'It\'s day $n of your period.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Cycle day $n';
  }

  @override
  String get takeItEasy => 'Take today at your own pace.';

  @override
  String get notifications => 'Notifications';

  @override
  String get nextExpectedIn => 'Your next period is expected in';

  @override
  String get nextWindow => 'Your next period may start between';

  @override
  String nextAround(String date) {
    return 'Around $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Your period may start any day now';

  @override
  String get maybeLate => 'Your period may be a little late';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days past the estimate',
      one: '1 day past the estimate',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Cycles shift for many reasons — stress, travel, sleep. If you\'re worried, a doctor can help.';

  @override
  String onPeriodTitle(int n) {
    return 'Period day $n';
  }

  @override
  String get logEndHint => 'Tap \"Period ended\" when it\'s over.';

  @override
  String get noDataTitle => 'Let\'s start your rhythm';

  @override
  String get noDataBody =>
      'Log your period when it comes and BloomCycle will start learning.';

  @override
  String get pausedTitle => 'Predictions are paused';

  @override
  String get pausedBody =>
      'You can still log anything. Turn predictions back on in Settings.';

  @override
  String get learningNote =>
      'We\'re still learning your rhythm. Your estimates may change as you log more periods.';

  @override
  String get estimateNote =>
      'Estimate based on your logged periods — not a guarantee.';

  @override
  String get irregularNote => 'Your cycles vary, so this range is wider.';

  @override
  String get logPeriod => 'Log period';

  @override
  String get periodEnded => 'Period ended';

  @override
  String get phaseMenstrual => 'Period';

  @override
  String get phaseFollicular => 'Follicular';

  @override
  String get phaseOvulation => 'Ovulation (estimate)';

  @override
  String get phaseLuteal => 'Luteal';

  @override
  String get currentPhase => 'Current phase';

  @override
  String get avgCycleShort => 'Average cycle';

  @override
  String get howFeeling => 'How are you feeling today?';

  @override
  String get logMore => 'More';

  @override
  String get upcomingReminder => 'Next reminder';

  @override
  String get noReminders => 'No reminders yet';

  @override
  String get addReminder => 'Add a reminder';

  @override
  String get water => 'Water';

  @override
  String get sleep => 'Sleep';

  @override
  String get energy => 'Energy';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n glasses',
      one: '1 glass',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Tap to log';

  @override
  String get energyLow => 'Low';

  @override
  String get energyOk => 'Okay';

  @override
  String get energyHigh => 'High';

  @override
  String get logPeriodTitle => 'Log your period';

  @override
  String get periodStartedOn => 'Started on';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get flow => 'Flow';

  @override
  String get flowLight => 'Light';

  @override
  String get flowMedium => 'Medium';

  @override
  String get flowHeavy => 'Heavy';

  @override
  String get flowVeryHeavy => 'Very heavy';

  @override
  String get spotting => 'Spotting';

  @override
  String get spottingHint =>
      'Light spotting is logged separately from your period.';

  @override
  String get periodLogged => 'Period logged. Take care of yourself today.';

  @override
  String get periodEndedSaved => 'Period end saved.';

  @override
  String alreadyOnPeriod(String date) {
    return 'You already logged a period that started $date.';
  }

  @override
  String get dateInFuture => 'Periods can\'t be logged in the future.';

  @override
  String get heavyCare =>
      'Very heavy bleeding (soaking a pad or tampon every hour) or feeling faint is a reason to see a doctor soon.';

  @override
  String get feelingsTitle => 'How are you today?';

  @override
  String get mood => 'Mood';

  @override
  String get symptoms => 'Symptoms';

  @override
  String get lifestyle => 'Lifestyle';

  @override
  String get notes => 'Private note';

  @override
  String get notesHint => 'Only you can see this.';

  @override
  String get severity => 'How strong?';

  @override
  String get mild => 'Mild';

  @override
  String get moderate => 'Moderate';

  @override
  String get severe => 'Severe';

  @override
  String get addCustomSymptom => 'Add your own';

  @override
  String get customSymptomHint => 'e.g. Sore legs';

  @override
  String get saved => 'Saved';

  @override
  String get severePainCare =>
      'Severe pain that stops you from your day is worth talking to a doctor about.';

  @override
  String get exercise => 'Exercise';

  @override
  String get appetite => 'Appetite';

  @override
  String get cravings => 'Cravings';

  @override
  String minutes(int n) {
    return '$n min';
  }

  @override
  String get moodHappy => 'Happy';

  @override
  String get moodCalm => 'Calm';

  @override
  String get moodEnergetic => 'Energetic';

  @override
  String get moodEmotional => 'Emotional';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodIrritated => 'Irritated';

  @override
  String get moodStressed => 'Stressed';

  @override
  String get moodTired => 'Tired';

  @override
  String get symCramps => 'Cramps';

  @override
  String get symHeadache => 'Headache';

  @override
  String get symBackPain => 'Back pain';

  @override
  String get symBloating => 'Bloating';

  @override
  String get symAcne => 'Acne';

  @override
  String get symFatigue => 'Fatigue';

  @override
  String get symNausea => 'Nausea';

  @override
  String get symBreastTenderness => 'Breast tenderness';

  @override
  String get symDizziness => 'Dizziness';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get jumpToday => 'Today';

  @override
  String get prevMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get legendRecorded => 'Period';

  @override
  String get legendPredicted => 'Estimate';

  @override
  String get legendSpotting => 'Spotting';

  @override
  String get legendSymptoms => 'Logged';

  @override
  String get legendReminder => 'Reminder';

  @override
  String get legendFertile => 'Fertile (estimate)';

  @override
  String get daySummaryEmpty => 'Nothing logged for this day.';

  @override
  String get logThisDay => 'Log feelings';

  @override
  String get startPeriodHere => 'Period started this day';

  @override
  String get endPeriodHere => 'Period ended this day';

  @override
  String get predictedDay => 'Estimated period day';

  @override
  String get fertileDay => 'Estimated fertile day — not for contraception';

  @override
  String get cellRecorded => 'period';

  @override
  String get cellPredicted => 'estimated period';

  @override
  String get cellSpotting => 'spotting';

  @override
  String get cellLogged => 'has notes';

  @override
  String get cellToday => 'today';

  @override
  String get insightsTitle => 'Insights';

  @override
  String get range3 => '3 months';

  @override
  String get range6 => '6 months';

  @override
  String get range12 => '1 year';

  @override
  String get rangeAll => 'All';

  @override
  String get avgCycle => 'Average cycle';

  @override
  String get avgPeriod => 'Average period';

  @override
  String get variability => 'Variation';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '± $_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Your average cycle length is $n days.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Your periods usually last around $n days.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'You logged $symptom during $k of your last $n periods.';
  }

  @override
  String insightVaries(int n) {
    return 'Your cycle length has varied by up to $n days.';
  }

  @override
  String get insightUnusual =>
      'Your recent cycles are outside the usual 21–45 days. That can be normal for you — if it keeps happening, it\'s worth mentioning to a doctor.';

  @override
  String get insightsEmpty =>
      'Log two periods to see your first cycle insights.';

  @override
  String get recentCycles => 'Recent cycles';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Cycle starting $date: $n days';
  }

  @override
  String get currentCycle => 'Now';

  @override
  String get commonSymptoms => 'Common symptoms';

  @override
  String get moodPatterns => 'Moods';

  @override
  String get energyPatterns => 'Energy';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n times',
      one: 'once',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Listen';

  @override
  String get cycleHistory => 'Cycle history';

  @override
  String get notDiagnosis =>
      'These are patterns from what you logged, not medical conclusions.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0 of period';
  }

  @override
  String get ongoing => 'Ongoing';

  @override
  String get deletePeriodQ => 'Delete this period?';

  @override
  String get deletePeriodBody =>
      'This removes the record and updates your estimates.';

  @override
  String get periodDeleted => 'Period deleted';

  @override
  String get editPeriod => 'Edit period';

  @override
  String get startDate => 'Start';

  @override
  String get endDate => 'End';

  @override
  String get noEndYet => 'Not ended yet';

  @override
  String get healthReport => 'Health report';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Listening…';

  @override
  String get voiceTapToSpeak => 'Tap the flower and speak';

  @override
  String get voiceThinking => 'One moment…';

  @override
  String get voiceTypeInstead => 'Type instead';

  @override
  String get voiceTypeHint => 'e.g. My period started today';

  @override
  String get voiceStop => 'Stop';

  @override
  String get voiceRepeat => 'Repeat';

  @override
  String get voiceStopSpeaking => 'Stop speaking';

  @override
  String get voiceUnavailable =>
      'Voice isn\'t available on this device right now. You can type instead.';

  @override
  String get voiceMicDenied =>
      'Microphone access is off. You can type instead, or allow the microphone in your phone\'s settings.';

  @override
  String get voiceOnDevice => 'Speech is processed on this phone.';

  @override
  String get voiceProvider =>
      'Speech is processed by your phone\'s speech service (Google or Apple) and may use the internet. BloomCycle never stores audio or what you said.';

  @override
  String get voiceExamples => 'Try saying';

  @override
  String get voiceEx1 => 'My period started today';

  @override
  String get voiceEx2 => 'When is my next period?';

  @override
  String get voiceEx3 => 'I have cramps';

  @override
  String get voiceEx4 => 'Remind me two days before';

  @override
  String get rNotUnderstood =>
      'Sorry, I didn\'t catch that. You can say things like \"My period started today\" or \"When is my next period?\"';

  @override
  String rPeriodStarted(String when) {
    return 'Got it. I\'ve logged your period starting $when. Take care of yourself.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Okay, I\'ve noted that your period ended $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'I couldn\'t find a period that\'s in progress. Would you like to log one first?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
      zero: 'today',
    );
    return 'Your next period is estimated to begin in $_temp0, around $date.';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Your next period may start between $from and $to. I\'m still learning your rhythm.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'About $n days left.',
      one: 'About 1 day left.',
      zero: 'Your period may start today.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return 'Your period may be a little late — $_temp0 past the estimate.';
  }

  @override
  String rOnPeriod(int n) {
    return 'You\'re on day $n of your period.';
  }

  @override
  String get rNoData =>
      'I don\'t have enough information yet. Log your period when it comes and I\'ll start estimating.';

  @override
  String get rPaused => 'Predictions are paused right now.';

  @override
  String get rDiscreet => 'I\'ve shown it on screen.';

  @override
  String rLoggedSymptom(String what) {
    return 'Noted: $what today. I hope you feel better soon.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Noted that you feel $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Okay, $what flow logged for today.';
  }

  @override
  String get rLoggedSpotting => 'Spotting logged.';

  @override
  String get rAskTime => 'What time would you like your reminder?';

  @override
  String get rAskDays =>
      'How many days before your period should I remind you?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days before your expected period',
      one: '1 day before your expected period',
      zero: 'on the day of your expected period',
    );
    return 'Your reminder is set for $time, $_temp0.';
  }

  @override
  String rOpening(String screen) {
    return 'Opening $screen.';
  }

  @override
  String get rPrivateOn =>
      'Private mode is on. Notifications and spoken reminders won\'t mention your cycle.';

  @override
  String get rUndone => 'Done — I undid that.';

  @override
  String get rNothingToUndo => 'There\'s nothing to undo.';

  @override
  String get rCancelled => 'Okay, cancelled.';

  @override
  String get rSaved => 'Saved.';

  @override
  String get rHelp =>
      'You can log your period, ask when it\'s due, log how you feel, set reminders, or open any screen. Try \"I have a headache\" or \"Show my calendar\".';

  @override
  String get rReportIntro => 'Here\'s your summary.';

  @override
  String get rChangeSound =>
      'Here are the reminder sounds. Tap one to hear it.';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get remindersEmpty => 'Gentle nudges, only when you want them.';

  @override
  String get newReminder => 'New reminder';

  @override
  String get editReminder => 'Edit reminder';

  @override
  String get reminderType => 'What for?';

  @override
  String get kindUpcoming => 'Before my period';

  @override
  String get kindStart => 'Expected period day';

  @override
  String get kindEndCheckin => 'Period end check-in';

  @override
  String get kindDailyLog => 'Daily check-in';

  @override
  String get kindHydration => 'Drink water';

  @override
  String get kindMedication => 'Medication';

  @override
  String get kindWellness => 'A moment for me';

  @override
  String get kindCustom => 'Custom';

  @override
  String get kindFertile => 'Fertile window (estimate)';

  @override
  String get whenLabel => 'When?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days before',
      one: '1 day before',
      zero: 'On the expected date',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Every day';

  @override
  String get onDate => 'On a date';

  @override
  String get timeLabel => 'Time';

  @override
  String get deliveryLabel => 'How should it reach you?';

  @override
  String get soundLabel => 'Sound';

  @override
  String get labelLabel => 'Name (optional)';

  @override
  String get medicationHint => 'e.g. Iron tablet';

  @override
  String get reminderSaved => 'Reminder saved';

  @override
  String get reminderDeleted => 'Reminder deleted';

  @override
  String get deleteReminderQ => 'Delete this reminder?';

  @override
  String get notifPermissionDenied =>
      'Notifications are off for BloomCycle, so reminders can\'t appear. You can turn them on in your phone\'s settings.';

  @override
  String get openPhoneSettings => 'Open phone settings';

  @override
  String get notificationHistory => 'Notification history';

  @override
  String get historyEmpty => 'Reminders you\'ve received will show here.';

  @override
  String get histDelivered => 'Delivered';

  @override
  String get histOpened => 'Opened';

  @override
  String get histSnoozed => 'Snoozed';

  @override
  String get histDismissed => 'Dismissed';

  @override
  String get diagnostics => 'Reminder check-up';

  @override
  String get diagNotifications => 'Notifications allowed';

  @override
  String get diagExact => 'Exact timing (Alarms & reminders)';

  @override
  String get diagExactHint =>
      'Without this, Android may deliver reminders a few minutes late to save battery.';

  @override
  String get diagPending => 'Scheduled reminders';

  @override
  String get diagTimezone => 'Time zone';

  @override
  String get diagBattery =>
      'If reminders arrive late, set BloomCycle\'s battery use to \"Unrestricted\" in your phone settings.';

  @override
  String get diagIosFocus =>
      'On iPhone, Focus and silent mode can hide or mute reminders. You can allow BloomCycle in Focus settings.';

  @override
  String get sendTest => 'Send a test reminder';

  @override
  String get testSent => 'Test reminder sent';

  @override
  String get allow => 'Allow';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get unknown => 'Unknown';

  @override
  String get quietHours => 'Quiet hours';

  @override
  String get quietHoursHint =>
      'Reminders that fall in quiet hours arrive when they end.';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get snooze => 'Snooze 1 hour';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get soundsTitle => 'Reminder sound';

  @override
  String get sndGentleBell => 'Gentle Bell';

  @override
  String get sndFlowerChime => 'Flower Chime';

  @override
  String get sndMorningBirds => 'Morning Birds';

  @override
  String get sndSoftPiano => 'Soft Piano';

  @override
  String get sndWaterDrops => 'Water Drops';

  @override
  String get sndRain => 'Rain';

  @override
  String get sndOceanWaves => 'Ocean Waves';

  @override
  String get sndBambooChime => 'Bamboo Chime';

  @override
  String get sndGardenBreeze => 'Garden Breeze';

  @override
  String get sndCalmMelody => 'Calm Melody';

  @override
  String get sndStandardAlert => 'Standard Alert';

  @override
  String get preview => 'Play';

  @override
  String get nDiscreet => 'A little reminder for you.';

  @override
  String get nVoiceDiscreet => 'Hi, you have a BloomCycle reminder.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Your next period is expected in $n days.',
      one: 'Your next period is expected tomorrow.',
      zero: 'Your period may start today.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => 'Has your period ended? Tap to update.';

  @override
  String get nDailyLog => 'How are you feeling today?';

  @override
  String get nHydration => 'Time for a glass of water 💧';

  @override
  String get nWellness => 'Take a little moment for yourself.';

  @override
  String get nFertileExplicit => 'Your estimated fertile window starts soon.';

  @override
  String get nTestBody => 'This is how your reminders will look.';

  @override
  String channelName(String sound) {
    return '$sound reminders';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get secCycle => 'Your cycle';

  @override
  String get secReminders => 'Reminders';

  @override
  String get secVoice => 'Voice';

  @override
  String get secLook => 'Look & feel';

  @override
  String get secPrivacy => 'Privacy & data';

  @override
  String get secLearn => 'Learn';

  @override
  String get secAbout => 'About';

  @override
  String get cycleSettings => 'Cycle settings';

  @override
  String get nickname => 'What should we call you?';

  @override
  String get nicknameHint => 'Optional';

  @override
  String get usualPeriodLength => 'Usual period length';

  @override
  String get usualCycleLength => 'Usual cycle length';

  @override
  String get pausePredictions => 'Pause predictions';

  @override
  String get pausePredictionsHint =>
      'For pregnancy, after birth, hormonal changes, or any time you\'d rather not see estimates.';

  @override
  String get pauseReason => 'Reason (optional, private)';

  @override
  String get reasonPregnancy => 'Pregnancy';

  @override
  String get reasonPostpartum => 'After giving birth';

  @override
  String get reasonHormonal => 'Hormonal changes';

  @override
  String get reasonOther => 'Something else';

  @override
  String get showPhases => 'Show cycle phases';

  @override
  String get fertileWindow => 'Show fertile window estimates';

  @override
  String get fertileWindowHint =>
      'Off by default. Calendar estimates are not reliable for contraception and don\'t confirm ovulation.';

  @override
  String get fertileConsentTitle => 'About fertile estimates';

  @override
  String get fertileConsentBody =>
      'These are calendar-based estimates from your past cycles. They can be wrong by several days and must not be used as birth control or to confirm ovulation.';

  @override
  String get iUnderstand => 'I understand';

  @override
  String get voiceSettings => 'Voice settings';

  @override
  String get voiceFeedback => 'Spoken replies';

  @override
  String get voiceSpeed => 'Speaking speed';

  @override
  String get voiceSlow => 'Slower';

  @override
  String get voiceFast => 'Faster';

  @override
  String get voicePick => 'Voice';

  @override
  String get voiceDefault => 'Phone default';

  @override
  String get voiceTest => 'Hi! I\'m BloomCycle. How are you feeling today?';

  @override
  String get voiceOnDeviceOnly => 'Only use on-device speech';

  @override
  String get voiceOnDeviceOnlyHint =>
      'If your phone can\'t recognise speech offline, voice will be turned off instead of using an online service.';

  @override
  String get voiceLangNote =>
      'Voice works in the app\'s language when your phone supports it.';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get thCherry => 'Cherry Blossom';

  @override
  String get thLavender => 'Lavender Dream';

  @override
  String get thPeach => 'Peach Bloom';

  @override
  String get thMint => 'Mint Garden';

  @override
  String get thOcean => 'Ocean Breeze';

  @override
  String get thCream => 'Minimal Cream';

  @override
  String get thMidnight => 'Midnight Bloom';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get modeSystem => 'Match phone';

  @override
  String get modeLight => 'Light';

  @override
  String get modeDark => 'Dark';

  @override
  String get highContrast => 'High contrast';

  @override
  String get reduceMotion => 'Reduce motion';

  @override
  String get handedness => 'Mic button side';

  @override
  String get rightHand => 'Right';

  @override
  String get leftHand => 'Left';

  @override
  String get textSizeNote => 'Text follows your phone\'s font size setting.';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Match phone';

  @override
  String get translationNote =>
      'Translations other than English are awaiting professional review.';

  @override
  String get privacySecurity => 'Privacy & security';

  @override
  String get privateMode => 'Private reminders';

  @override
  String get privateModeHint =>
      'Notifications say \"A little reminder for you.\" and never mention your cycle.';

  @override
  String get explicitConsentTitle => 'Show cycle details in notifications?';

  @override
  String get explicitConsentBody =>
      'Anyone who sees your lock screen could read messages like \"Your next period is expected in three days.\"';

  @override
  String get speakSensitive => 'Speak cycle details out loud';

  @override
  String get speakSensitiveHint =>
      'When off, BloomCycle shows cycle details on screen but doesn\'t say them aloud.';

  @override
  String get speakConsentTitle => 'Speak cycle details out loud?';

  @override
  String get speakConsentBody =>
      'People near you could hear things like \"Your next period is estimated to begin in three days.\"';

  @override
  String get appLock => 'App lock';

  @override
  String get lockNone => 'Off';

  @override
  String get lockBiometric => 'Fingerprint / face';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'Lock after';

  @override
  String get immediately => 'Immediately';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'Hide app preview in recent apps';

  @override
  String get biometricUnavailable =>
      'Fingerprint or face unlock isn\'t set up on this phone.';

  @override
  String get setPin => 'Set a 4–6 digit PIN';

  @override
  String get confirmPin => 'Enter it again';

  @override
  String get pinMismatch => 'Those PINs don\'t match. Try again.';

  @override
  String get enterPin => 'Enter your PIN';

  @override
  String get wrongPin => 'That PIN isn\'t right.';

  @override
  String get unlock => 'Unlock';

  @override
  String get unlockReason => 'Unlock BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle is locked';

  @override
  String get forgotPin => 'Forgot your PIN?';

  @override
  String get forgotPinBody =>
      'For your privacy, a forgotten PIN can\'t be recovered. You can erase BloomCycle\'s data on this phone and start fresh.';

  @override
  String get eraseAndReset => 'Erase and start fresh';

  @override
  String get consentHistory => 'Your choices';

  @override
  String get consentGranted => 'Allowed';

  @override
  String get consentWithdrawn => 'Turned off';

  @override
  String get conSpoken => 'Spoken cycle details';

  @override
  String get conExplicit => 'Detailed notifications';

  @override
  String get conFertility => 'Fertile estimates';

  @override
  String get conExport => 'Shared an export';

  @override
  String get voiceProcessing => 'Voice processing';

  @override
  String get dataStaysHere =>
      'Your records are encrypted and stored only on this phone. BloomCycle has no account, no ads, no analytics and no servers holding your data.';

  @override
  String get yourData => 'Your data';

  @override
  String get exportTitle => 'Export & reports';

  @override
  String get exportFormat => 'Format';

  @override
  String get fmtPdf => 'PDF report';

  @override
  String get fmtCsv => 'Spreadsheet (CSV)';

  @override
  String get fmtJson => 'Backup file (JSON)';

  @override
  String get exportRange => 'Date range';

  @override
  String get rangeEverything => 'Everything';

  @override
  String get exportInclude => 'Include';

  @override
  String get incPeriods => 'Period history';

  @override
  String get incCycles => 'Cycle and period lengths';

  @override
  String get incFlow => 'Flow';

  @override
  String get incSymptoms => 'Symptoms and moods';

  @override
  String get incNotes => 'Private notes';

  @override
  String get exportButton => 'Create and share';

  @override
  String get exportConfirmTitle => 'Share this report?';

  @override
  String get exportConfirmBody =>
      'It contains your personal health records. It will only go where you choose in the next step.';

  @override
  String get reportTitle => 'BloomCycle health report';

  @override
  String get reportDisclaimer =>
      'User-recorded observations and estimates. Not a medical diagnosis.';

  @override
  String reportGenerated(String date) {
    return 'Created $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Covers $from – $to';
  }

  @override
  String get colStart => 'Start';

  @override
  String get colEnd => 'End';

  @override
  String get colDays => 'Period days';

  @override
  String get colCycle => 'Cycle length';

  @override
  String get colFlow => 'Heaviest flow';

  @override
  String get backupRestore => 'Backup & restore';

  @override
  String get backupHint =>
      'Create an encrypted backup you can keep somewhere safe, like your own cloud drive.';

  @override
  String get backupPassphrase => 'Backup password';

  @override
  String get backupPassphraseHint =>
      'At least 8 characters. You\'ll need it to restore — it can\'t be recovered.';

  @override
  String get createBackup => 'Create encrypted backup';

  @override
  String get restoreBackup => 'Restore from a backup';

  @override
  String get restoreConfirmTitle => 'Restore this backup?';

  @override
  String get restoreConfirmBody =>
      'This replaces the records on this phone with the ones in the backup.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Restored $n periods',
      one: 'Restored 1 period',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'That file couldn\'t be restored. Check the password and that it\'s a BloomCycle backup.';

  @override
  String get passwordTooShort => 'Use at least 8 characters.';

  @override
  String get deleteAll => 'Delete all my data';

  @override
  String get deleteAllHint =>
      'Erases every record, reminder and setting from this phone.';

  @override
  String get deleteAllTitle => 'Delete everything?';

  @override
  String get deleteAllBody =>
      'All periods, logs, notes, reminders and settings will be erased from this phone. This can\'t be undone. Backups you saved elsewhere are not affected.';

  @override
  String get deleteAllType => 'Type DELETE to confirm';

  @override
  String get deleteAllDone => 'Everything has been erased.';

  @override
  String get learnTitle => 'Learn';

  @override
  String get reviewPending =>
      'Educational content — awaiting medical review. Not medical advice.';

  @override
  String get seeDoctorTitle => 'When to see a doctor';

  @override
  String get help => 'Help & support';

  @override
  String get helpBody =>
      'BloomCycle works offline. If reminders don\'t arrive, open Reminder check-up. For anything else, write to support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get terms => 'Terms of use';

  @override
  String get medicalDisclaimer => 'Medical disclaimer';

  @override
  String version(String v) {
    return 'Version $v';
  }

  @override
  String get shortcutLog => 'Log period';

  @override
  String get shortcutAsk => 'Ask BloomCycle';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Center';
}
