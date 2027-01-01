import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Bloom at your own rhythm.'**
  String get tagline;

  /// No description provided for @byBanianTree.
  ///
  /// In en, this message translates to:
  /// **'by BanianTree'**
  String get byBanianTree;

  /// No description provided for @onbWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to BloomCycle'**
  String get onbWelcomeTitle;

  /// No description provided for @onbWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'A little care for every phase of you.'**
  String get onbWelcomeBody;

  /// No description provided for @onbWelcomePrivacy.
  ///
  /// In en, this message translates to:
  /// **'No account needed. Everything stays on this phone.'**
  String get onbWelcomePrivacy;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s begin'**
  String get onbStart;

  /// No description provided for @onbLastTitle.
  ///
  /// In en, this message translates to:
  /// **'When did your last period start?'**
  String get onbLastTitle;

  /// No description provided for @onbLastHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day. A close guess is fine.'**
  String get onbLastHint;

  /// No description provided for @onbLastDontRemember.
  ///
  /// In en, this message translates to:
  /// **'I don\'t remember'**
  String get onbLastDontRemember;

  /// No description provided for @onbLengthTitle.
  ///
  /// In en, this message translates to:
  /// **'How long does your period usually last?'**
  String get onbLengthTitle;

  /// No description provided for @onbCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'How many days are usually between your periods?'**
  String get onbCycleTitle;

  /// No description provided for @onbCycleHint.
  ///
  /// In en, this message translates to:
  /// **'Count from the first day of one period to the first day of the next.'**
  String get onbCycleHint;

  /// No description provided for @notSure.
  ///
  /// In en, this message translates to:
  /// **'I\'m not sure'**
  String get notSure;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String daysCount(int n);

  /// No description provided for @onbRemindTitle.
  ///
  /// In en, this message translates to:
  /// **'How would you like us to remind you?'**
  String get onbRemindTitle;

  /// No description provided for @onbRemindHint.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime.'**
  String get onbRemindHint;

  /// No description provided for @styleSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get styleSound;

  /// No description provided for @styleVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get styleVoice;

  /// No description provided for @styleVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get styleVibration;

  /// No description provided for @styleSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent notification'**
  String get styleSilent;

  /// No description provided for @onbReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re ready to bloom!'**
  String get onbReadyTitle;

  /// No description provided for @onbReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Log what you like, when you like. Your estimates get better as you go.'**
  String get onbReadyBody;

  /// No description provided for @onbOpen.
  ///
  /// In en, this message translates to:
  /// **'Open BloomCycle'**
  String get onbOpen;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navInsights;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @askBloom.
  ///
  /// In en, this message translates to:
  /// **'Just ask BloomCycle'**
  String get askBloom;

  /// No description provided for @voiceButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice assistant'**
  String get voiceButtonLabel;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @greetingName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String greetingName(String greeting, String name);

  /// No description provided for @dayOfPeriod.
  ///
  /// In en, this message translates to:
  /// **'It\'s day {n} of your period.'**
  String dayOfPeriod(int n);

  /// No description provided for @cycleDayLine.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {n}'**
  String cycleDayLine(int n);

  /// No description provided for @takeItEasy.
  ///
  /// In en, this message translates to:
  /// **'Take today at your own pace.'**
  String get takeItEasy;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @nextExpectedIn.
  ///
  /// In en, this message translates to:
  /// **'Your next period is expected in'**
  String get nextExpectedIn;

  /// No description provided for @nextWindow.
  ///
  /// In en, this message translates to:
  /// **'Your next period may start between'**
  String get nextWindow;

  /// No description provided for @nextAround.
  ///
  /// In en, this message translates to:
  /// **'Around {date}'**
  String nextAround(String date);

  /// No description provided for @rangeDates.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String rangeDates(String from, String to);

  /// No description provided for @expectedSoon.
  ///
  /// In en, this message translates to:
  /// **'Your period may start any day now'**
  String get expectedSoon;

  /// No description provided for @maybeLate.
  ///
  /// In en, this message translates to:
  /// **'Your period may be a little late'**
  String get maybeLate;

  /// No description provided for @lateBy.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day past the estimate} other{{n} days past the estimate}}'**
  String lateBy(int n);

  /// No description provided for @lateGentle.
  ///
  /// In en, this message translates to:
  /// **'Cycles shift for many reasons — stress, travel, sleep. If you\'re worried, a doctor can help.'**
  String get lateGentle;

  /// No description provided for @onPeriodTitle.
  ///
  /// In en, this message translates to:
  /// **'Period day {n}'**
  String onPeriodTitle(int n);

  /// No description provided for @logEndHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Period ended\" when it\'s over.'**
  String get logEndHint;

  /// No description provided for @noDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start your rhythm'**
  String get noDataTitle;

  /// No description provided for @noDataBody.
  ///
  /// In en, this message translates to:
  /// **'Log your period when it comes and BloomCycle will start learning.'**
  String get noDataBody;

  /// No description provided for @pausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Predictions are paused'**
  String get pausedTitle;

  /// No description provided for @pausedBody.
  ///
  /// In en, this message translates to:
  /// **'You can still log anything. Turn predictions back on in Settings.'**
  String get pausedBody;

  /// No description provided for @learningNote.
  ///
  /// In en, this message translates to:
  /// **'We\'re still learning your rhythm. Your estimates may change as you log more periods.'**
  String get learningNote;

  /// No description provided for @estimateNote.
  ///
  /// In en, this message translates to:
  /// **'Estimate based on your logged periods — not a guarantee.'**
  String get estimateNote;

  /// No description provided for @irregularNote.
  ///
  /// In en, this message translates to:
  /// **'Your cycles vary, so this range is wider.'**
  String get irregularNote;

  /// No description provided for @logPeriod.
  ///
  /// In en, this message translates to:
  /// **'Log period'**
  String get logPeriod;

  /// No description provided for @periodEnded.
  ///
  /// In en, this message translates to:
  /// **'Period ended'**
  String get periodEnded;

  /// No description provided for @phaseMenstrual.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get phaseMenstrual;

  /// No description provided for @phaseFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular'**
  String get phaseFollicular;

  /// No description provided for @phaseOvulation.
  ///
  /// In en, this message translates to:
  /// **'Ovulation (estimate)'**
  String get phaseOvulation;

  /// No description provided for @phaseLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal'**
  String get phaseLuteal;

  /// No description provided for @currentPhase.
  ///
  /// In en, this message translates to:
  /// **'Current phase'**
  String get currentPhase;

  /// No description provided for @avgCycleShort.
  ///
  /// In en, this message translates to:
  /// **'Average cycle'**
  String get avgCycleShort;

  /// No description provided for @howFeeling.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get howFeeling;

  /// No description provided for @logMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get logMore;

  /// No description provided for @upcomingReminder.
  ///
  /// In en, this message translates to:
  /// **'Next reminder'**
  String get upcomingReminder;

  /// No description provided for @noReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet'**
  String get noReminders;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add a reminder'**
  String get addReminder;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @sleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get sleep;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @glasses.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 glass} other{{n} glasses}}'**
  String glasses(int n);

  /// No description provided for @hoursShort.
  ///
  /// In en, this message translates to:
  /// **'{h} h'**
  String hoursShort(String h);

  /// No description provided for @tapToLog.
  ///
  /// In en, this message translates to:
  /// **'Tap to log'**
  String get tapToLog;

  /// No description provided for @energyLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get energyLow;

  /// No description provided for @energyOk.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get energyOk;

  /// No description provided for @energyHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get energyHigh;

  /// No description provided for @logPeriodTitle.
  ///
  /// In en, this message translates to:
  /// **'Log your period'**
  String get logPeriodTitle;

  /// No description provided for @periodStartedOn.
  ///
  /// In en, this message translates to:
  /// **'Started on'**
  String get periodStartedOn;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @flow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get flow;

  /// No description provided for @flowLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get flowLight;

  /// No description provided for @flowMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get flowMedium;

  /// No description provided for @flowHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get flowHeavy;

  /// No description provided for @flowVeryHeavy.
  ///
  /// In en, this message translates to:
  /// **'Very heavy'**
  String get flowVeryHeavy;

  /// No description provided for @spotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get spotting;

  /// No description provided for @spottingHint.
  ///
  /// In en, this message translates to:
  /// **'Light spotting is logged separately from your period.'**
  String get spottingHint;

  /// No description provided for @periodLogged.
  ///
  /// In en, this message translates to:
  /// **'Period logged. Take care of yourself today.'**
  String get periodLogged;

  /// No description provided for @periodEndedSaved.
  ///
  /// In en, this message translates to:
  /// **'Period end saved.'**
  String get periodEndedSaved;

  /// No description provided for @alreadyOnPeriod.
  ///
  /// In en, this message translates to:
  /// **'You already logged a period that started {date}.'**
  String alreadyOnPeriod(String date);

  /// No description provided for @dateInFuture.
  ///
  /// In en, this message translates to:
  /// **'Periods can\'t be logged in the future.'**
  String get dateInFuture;

  /// No description provided for @heavyCare.
  ///
  /// In en, this message translates to:
  /// **'Very heavy bleeding (soaking a pad or tampon every hour) or feeling faint is a reason to see a doctor soon.'**
  String get heavyCare;

  /// No description provided for @feelingsTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you today?'**
  String get feelingsTitle;

  /// No description provided for @mood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get mood;

  /// No description provided for @symptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get symptoms;

  /// No description provided for @lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get lifestyle;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Private note'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this.'**
  String get notesHint;

  /// No description provided for @severity.
  ///
  /// In en, this message translates to:
  /// **'How strong?'**
  String get severity;

  /// No description provided for @mild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get mild;

  /// No description provided for @moderate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get moderate;

  /// No description provided for @severe.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get severe;

  /// No description provided for @addCustomSymptom.
  ///
  /// In en, this message translates to:
  /// **'Add your own'**
  String get addCustomSymptom;

  /// No description provided for @customSymptomHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sore legs'**
  String get customSymptomHint;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @severePainCare.
  ///
  /// In en, this message translates to:
  /// **'Severe pain that stops you from your day is worth talking to a doctor about.'**
  String get severePainCare;

  /// No description provided for @exercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get exercise;

  /// No description provided for @appetite.
  ///
  /// In en, this message translates to:
  /// **'Appetite'**
  String get appetite;

  /// No description provided for @cravings.
  ///
  /// In en, this message translates to:
  /// **'Cravings'**
  String get cravings;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String minutes(int n);

  /// No description provided for @moodHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get moodHappy;

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodCalm;

  /// No description provided for @moodEnergetic.
  ///
  /// In en, this message translates to:
  /// **'Energetic'**
  String get moodEnergetic;

  /// No description provided for @moodEmotional.
  ///
  /// In en, this message translates to:
  /// **'Emotional'**
  String get moodEmotional;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @moodIrritated.
  ///
  /// In en, this message translates to:
  /// **'Irritated'**
  String get moodIrritated;

  /// No description provided for @moodStressed.
  ///
  /// In en, this message translates to:
  /// **'Stressed'**
  String get moodStressed;

  /// No description provided for @moodTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get moodTired;

  /// No description provided for @symCramps.
  ///
  /// In en, this message translates to:
  /// **'Cramps'**
  String get symCramps;

  /// No description provided for @symHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get symHeadache;

  /// No description provided for @symBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain'**
  String get symBackPain;

  /// No description provided for @symBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloating'**
  String get symBloating;

  /// No description provided for @symAcne.
  ///
  /// In en, this message translates to:
  /// **'Acne'**
  String get symAcne;

  /// No description provided for @symFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get symFatigue;

  /// No description provided for @symNausea.
  ///
  /// In en, this message translates to:
  /// **'Nausea'**
  String get symNausea;

  /// No description provided for @symBreastTenderness.
  ///
  /// In en, this message translates to:
  /// **'Breast tenderness'**
  String get symBreastTenderness;

  /// No description provided for @symDizziness.
  ///
  /// In en, this message translates to:
  /// **'Dizziness'**
  String get symDizziness;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarTitle;

  /// No description provided for @jumpToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get jumpToday;

  /// No description provided for @prevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get prevMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @legendRecorded.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get legendRecorded;

  /// No description provided for @legendPredicted.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get legendPredicted;

  /// No description provided for @legendSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get legendSpotting;

  /// No description provided for @legendSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Logged'**
  String get legendSymptoms;

  /// No description provided for @legendReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get legendReminder;

  /// No description provided for @legendFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile (estimate)'**
  String get legendFertile;

  /// No description provided for @daySummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged for this day.'**
  String get daySummaryEmpty;

  /// No description provided for @logThisDay.
  ///
  /// In en, this message translates to:
  /// **'Log feelings'**
  String get logThisDay;

  /// No description provided for @startPeriodHere.
  ///
  /// In en, this message translates to:
  /// **'Period started this day'**
  String get startPeriodHere;

  /// No description provided for @endPeriodHere.
  ///
  /// In en, this message translates to:
  /// **'Period ended this day'**
  String get endPeriodHere;

  /// No description provided for @predictedDay.
  ///
  /// In en, this message translates to:
  /// **'Estimated period day'**
  String get predictedDay;

  /// No description provided for @fertileDay.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile day — not for contraception'**
  String get fertileDay;

  /// No description provided for @cellRecorded.
  ///
  /// In en, this message translates to:
  /// **'period'**
  String get cellRecorded;

  /// No description provided for @cellPredicted.
  ///
  /// In en, this message translates to:
  /// **'estimated period'**
  String get cellPredicted;

  /// No description provided for @cellSpotting.
  ///
  /// In en, this message translates to:
  /// **'spotting'**
  String get cellSpotting;

  /// No description provided for @cellLogged.
  ///
  /// In en, this message translates to:
  /// **'has notes'**
  String get cellLogged;

  /// No description provided for @cellToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get cellToday;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insightsTitle;

  /// No description provided for @range3.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get range3;

  /// No description provided for @range6.
  ///
  /// In en, this message translates to:
  /// **'6 months'**
  String get range6;

  /// No description provided for @range12.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get range12;

  /// No description provided for @rangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get rangeAll;

  /// No description provided for @avgCycle.
  ///
  /// In en, this message translates to:
  /// **'Average cycle'**
  String get avgCycle;

  /// No description provided for @avgPeriod.
  ///
  /// In en, this message translates to:
  /// **'Average period'**
  String get avgPeriod;

  /// No description provided for @variability.
  ///
  /// In en, this message translates to:
  /// **'Variation'**
  String get variability;

  /// No description provided for @variabilityValue.
  ///
  /// In en, this message translates to:
  /// **'± {n, plural, =1{1 day} other{{n} days}}'**
  String variabilityValue(int n);

  /// No description provided for @insightAvgCycle.
  ///
  /// In en, this message translates to:
  /// **'Your average cycle length is {n} days.'**
  String insightAvgCycle(int n);

  /// No description provided for @insightAvgPeriod.
  ///
  /// In en, this message translates to:
  /// **'Your periods usually last around {n} days.'**
  String insightAvgPeriod(int n);

  /// No description provided for @insightSymptom.
  ///
  /// In en, this message translates to:
  /// **'You logged {symptom} during {k} of your last {n} periods.'**
  String insightSymptom(String symptom, int k, int n);

  /// No description provided for @insightVaries.
  ///
  /// In en, this message translates to:
  /// **'Your cycle length has varied by up to {n} days.'**
  String insightVaries(int n);

  /// No description provided for @insightUnusual.
  ///
  /// In en, this message translates to:
  /// **'Your recent cycles are outside the usual 21–45 days. That can be normal for you — if it keeps happening, it\'s worth mentioning to a doctor.'**
  String get insightUnusual;

  /// No description provided for @insightsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log two periods to see your first cycle insights.'**
  String get insightsEmpty;

  /// No description provided for @recentCycles.
  ///
  /// In en, this message translates to:
  /// **'Recent cycles'**
  String get recentCycles;

  /// No description provided for @cycleBarLabel.
  ///
  /// In en, this message translates to:
  /// **'Cycle starting {date}: {n} days'**
  String cycleBarLabel(String date, int n);

  /// No description provided for @currentCycle.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get currentCycle;

  /// No description provided for @commonSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Common symptoms'**
  String get commonSymptoms;

  /// No description provided for @moodPatterns.
  ///
  /// In en, this message translates to:
  /// **'Moods'**
  String get moodPatterns;

  /// No description provided for @energyPatterns.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energyPatterns;

  /// No description provided for @timesLogged.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{once} other{{n} times}}'**
  String timesLogged(int n);

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @cycleHistory.
  ///
  /// In en, this message translates to:
  /// **'Cycle history'**
  String get cycleHistory;

  /// No description provided for @notDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'These are patterns from what you logged, not medical conclusions.'**
  String get notDiagnosis;

  /// No description provided for @periodLasted.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}} of period'**
  String periodLasted(int n);

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @deletePeriodQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this period?'**
  String get deletePeriodQ;

  /// No description provided for @deletePeriodBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the record and updates your estimates.'**
  String get deletePeriodBody;

  /// No description provided for @periodDeleted.
  ///
  /// In en, this message translates to:
  /// **'Period deleted'**
  String get periodDeleted;

  /// No description provided for @editPeriod.
  ///
  /// In en, this message translates to:
  /// **'Edit period'**
  String get editPeriod;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get endDate;

  /// No description provided for @noEndYet.
  ///
  /// In en, this message translates to:
  /// **'Not ended yet'**
  String get noEndYet;

  /// No description provided for @healthReport.
  ///
  /// In en, this message translates to:
  /// **'Health report'**
  String get healthReport;

  /// No description provided for @voiceTitle.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle'**
  String get voiceTitle;

  /// No description provided for @voiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get voiceListening;

  /// No description provided for @voiceTapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap the flower and speak'**
  String get voiceTapToSpeak;

  /// No description provided for @voiceThinking.
  ///
  /// In en, this message translates to:
  /// **'One moment…'**
  String get voiceThinking;

  /// No description provided for @voiceTypeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type instead'**
  String get voiceTypeInstead;

  /// No description provided for @voiceTypeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. My period started today'**
  String get voiceTypeHint;

  /// No description provided for @voiceStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get voiceStop;

  /// No description provided for @voiceRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get voiceRepeat;

  /// No description provided for @voiceStopSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Stop speaking'**
  String get voiceStopSpeaking;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice isn\'t available on this device right now. You can type instead.'**
  String get voiceUnavailable;

  /// No description provided for @voiceMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off. You can type instead, or allow the microphone in your phone\'s settings.'**
  String get voiceMicDenied;

  /// No description provided for @voiceOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Speech is processed on this phone.'**
  String get voiceOnDevice;

  /// No description provided for @voiceProvider.
  ///
  /// In en, this message translates to:
  /// **'Speech is processed by your phone\'s speech service (Google or Apple) and may use the internet. BloomCycle never stores audio or what you said.'**
  String get voiceProvider;

  /// No description provided for @voiceExamples.
  ///
  /// In en, this message translates to:
  /// **'Try saying'**
  String get voiceExamples;

  /// No description provided for @voiceEx1.
  ///
  /// In en, this message translates to:
  /// **'My period started today'**
  String get voiceEx1;

  /// No description provided for @voiceEx2.
  ///
  /// In en, this message translates to:
  /// **'When is my next period?'**
  String get voiceEx2;

  /// No description provided for @voiceEx3.
  ///
  /// In en, this message translates to:
  /// **'I have cramps'**
  String get voiceEx3;

  /// No description provided for @voiceEx4.
  ///
  /// In en, this message translates to:
  /// **'Remind me two days before'**
  String get voiceEx4;

  /// No description provided for @rNotUnderstood.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I didn\'t catch that. You can say things like \"My period started today\" or \"When is my next period?\"'**
  String get rNotUnderstood;

  /// No description provided for @rPeriodStarted.
  ///
  /// In en, this message translates to:
  /// **'Got it. I\'ve logged your period starting {when}. Take care of yourself.'**
  String rPeriodStarted(String when);

  /// No description provided for @rPeriodEnded.
  ///
  /// In en, this message translates to:
  /// **'Okay, I\'ve noted that your period ended {when}.'**
  String rPeriodEnded(String when);

  /// No description provided for @rNoOpenPeriod.
  ///
  /// In en, this message translates to:
  /// **'I couldn\'t find a period that\'s in progress. Would you like to log one first?'**
  String get rNoOpenPeriod;

  /// No description provided for @rNextIn.
  ///
  /// In en, this message translates to:
  /// **'Your next period is estimated to begin in {n, plural, =0{today} =1{1 day} other{{n} days}}, around {date}.'**
  String rNextIn(int n, String date);

  /// No description provided for @rNextWindow.
  ///
  /// In en, this message translates to:
  /// **'Your next period may start between {from} and {to}. I\'m still learning your rhythm.'**
  String rNextWindow(String from, String to);

  /// No description provided for @rDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Your period may start today.} =1{About 1 day left.} other{About {n} days left.}}'**
  String rDaysLeft(int n);

  /// No description provided for @rLate.
  ///
  /// In en, this message translates to:
  /// **'Your period may be a little late — {n, plural, =1{1 day} other{{n} days}} past the estimate.'**
  String rLate(int n);

  /// No description provided for @rOnPeriod.
  ///
  /// In en, this message translates to:
  /// **'You\'re on day {n} of your period.'**
  String rOnPeriod(int n);

  /// No description provided for @rNoData.
  ///
  /// In en, this message translates to:
  /// **'I don\'t have enough information yet. Log your period when it comes and I\'ll start estimating.'**
  String get rNoData;

  /// No description provided for @rPaused.
  ///
  /// In en, this message translates to:
  /// **'Predictions are paused right now.'**
  String get rPaused;

  /// No description provided for @rDiscreet.
  ///
  /// In en, this message translates to:
  /// **'I\'ve shown it on screen.'**
  String get rDiscreet;

  /// No description provided for @rLoggedSymptom.
  ///
  /// In en, this message translates to:
  /// **'Noted: {what} today. I hope you feel better soon.'**
  String rLoggedSymptom(String what);

  /// No description provided for @rLoggedMood.
  ///
  /// In en, this message translates to:
  /// **'Noted that you feel {what}.'**
  String rLoggedMood(String what);

  /// No description provided for @rLoggedFlow.
  ///
  /// In en, this message translates to:
  /// **'Okay, {what} flow logged for today.'**
  String rLoggedFlow(String what);

  /// No description provided for @rLoggedSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting logged.'**
  String get rLoggedSpotting;

  /// No description provided for @rAskTime.
  ///
  /// In en, this message translates to:
  /// **'What time would you like your reminder?'**
  String get rAskTime;

  /// No description provided for @rAskDays.
  ///
  /// In en, this message translates to:
  /// **'How many days before your period should I remind you?'**
  String get rAskDays;

  /// No description provided for @rReminderSet.
  ///
  /// In en, this message translates to:
  /// **'Your reminder is set for {time}, {n, plural, =0{on the day of your expected period} =1{1 day before your expected period} other{{n} days before your expected period}}.'**
  String rReminderSet(String time, int n);

  /// No description provided for @rOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening {screen}.'**
  String rOpening(String screen);

  /// No description provided for @rPrivateOn.
  ///
  /// In en, this message translates to:
  /// **'Private mode is on. Notifications and spoken reminders won\'t mention your cycle.'**
  String get rPrivateOn;

  /// No description provided for @rUndone.
  ///
  /// In en, this message translates to:
  /// **'Done — I undid that.'**
  String get rUndone;

  /// No description provided for @rNothingToUndo.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing to undo.'**
  String get rNothingToUndo;

  /// No description provided for @rCancelled.
  ///
  /// In en, this message translates to:
  /// **'Okay, cancelled.'**
  String get rCancelled;

  /// No description provided for @rSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get rSaved;

  /// No description provided for @rHelp.
  ///
  /// In en, this message translates to:
  /// **'You can log your period, ask when it\'s due, log how you feel, set reminders, or open any screen. Try \"I have a headache\" or \"Show my calendar\".'**
  String get rHelp;

  /// No description provided for @rReportIntro.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your summary.'**
  String get rReportIntro;

  /// No description provided for @rChangeSound.
  ///
  /// In en, this message translates to:
  /// **'Here are the reminder sounds. Tap one to hear it.'**
  String get rChangeSound;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersTitle;

  /// No description provided for @remindersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Gentle nudges, only when you want them.'**
  String get remindersEmpty;

  /// No description provided for @newReminder.
  ///
  /// In en, this message translates to:
  /// **'New reminder'**
  String get newReminder;

  /// No description provided for @editReminder.
  ///
  /// In en, this message translates to:
  /// **'Edit reminder'**
  String get editReminder;

  /// No description provided for @reminderType.
  ///
  /// In en, this message translates to:
  /// **'What for?'**
  String get reminderType;

  /// No description provided for @kindUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Before my period'**
  String get kindUpcoming;

  /// No description provided for @kindStart.
  ///
  /// In en, this message translates to:
  /// **'Expected period day'**
  String get kindStart;

  /// No description provided for @kindEndCheckin.
  ///
  /// In en, this message translates to:
  /// **'Period end check-in'**
  String get kindEndCheckin;

  /// No description provided for @kindDailyLog.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in'**
  String get kindDailyLog;

  /// No description provided for @kindHydration.
  ///
  /// In en, this message translates to:
  /// **'Drink water'**
  String get kindHydration;

  /// No description provided for @kindMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get kindMedication;

  /// No description provided for @kindWellness.
  ///
  /// In en, this message translates to:
  /// **'A moment for me'**
  String get kindWellness;

  /// No description provided for @kindCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get kindCustom;

  /// No description provided for @kindFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window (estimate)'**
  String get kindFertile;

  /// No description provided for @whenLabel.
  ///
  /// In en, this message translates to:
  /// **'When?'**
  String get whenLabel;

  /// No description provided for @daysBeforeLabel.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{On the expected date} =1{1 day before} other{{n} days before}}'**
  String daysBeforeLabel(int n);

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @onDate.
  ///
  /// In en, this message translates to:
  /// **'On a date'**
  String get onDate;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @deliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'How should it reach you?'**
  String get deliveryLabel;

  /// No description provided for @soundLabel.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get soundLabel;

  /// No description provided for @labelLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get labelLabel;

  /// No description provided for @medicationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Iron tablet'**
  String get medicationHint;

  /// No description provided for @reminderSaved.
  ///
  /// In en, this message translates to:
  /// **'Reminder saved'**
  String get reminderSaved;

  /// No description provided for @reminderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reminder deleted'**
  String get reminderDeleted;

  /// No description provided for @deleteReminderQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this reminder?'**
  String get deleteReminderQ;

  /// No description provided for @notifPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for BloomCycle, so reminders can\'t appear. You can turn them on in your phone\'s settings.'**
  String get notifPermissionDenied;

  /// No description provided for @openPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get openPhoneSettings;

  /// No description provided for @notificationHistory.
  ///
  /// In en, this message translates to:
  /// **'Notification history'**
  String get notificationHistory;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Reminders you\'ve received will show here.'**
  String get historyEmpty;

  /// No description provided for @histDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get histDelivered;

  /// No description provided for @histOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get histOpened;

  /// No description provided for @histSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get histSnoozed;

  /// No description provided for @histDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get histDismissed;

  /// No description provided for @diagnostics.
  ///
  /// In en, this message translates to:
  /// **'Reminder check-up'**
  String get diagnostics;

  /// No description provided for @diagNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications allowed'**
  String get diagNotifications;

  /// No description provided for @diagExact.
  ///
  /// In en, this message translates to:
  /// **'Exact timing (Alarms & reminders)'**
  String get diagExact;

  /// No description provided for @diagExactHint.
  ///
  /// In en, this message translates to:
  /// **'Without this, Android may deliver reminders a few minutes late to save battery.'**
  String get diagExactHint;

  /// No description provided for @diagPending.
  ///
  /// In en, this message translates to:
  /// **'Scheduled reminders'**
  String get diagPending;

  /// No description provided for @diagTimezone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get diagTimezone;

  /// No description provided for @diagBattery.
  ///
  /// In en, this message translates to:
  /// **'If reminders arrive late, set BloomCycle\'s battery use to \"Unrestricted\" in your phone settings.'**
  String get diagBattery;

  /// No description provided for @diagIosFocus.
  ///
  /// In en, this message translates to:
  /// **'On iPhone, Focus and silent mode can hide or mute reminders. You can allow BloomCycle in Focus settings.'**
  String get diagIosFocus;

  /// No description provided for @sendTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test reminder'**
  String get sendTest;

  /// No description provided for @testSent.
  ///
  /// In en, this message translates to:
  /// **'Test reminder sent'**
  String get testSent;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @quietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get quietHours;

  /// No description provided for @quietHoursHint.
  ///
  /// In en, this message translates to:
  /// **'Reminders that fall in quiet hours arrive when they end.'**
  String get quietHoursHint;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze 1 hour'**
  String get snooze;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @soundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder sound'**
  String get soundsTitle;

  /// No description provided for @sndGentleBell.
  ///
  /// In en, this message translates to:
  /// **'Gentle Bell'**
  String get sndGentleBell;

  /// No description provided for @sndFlowerChime.
  ///
  /// In en, this message translates to:
  /// **'Flower Chime'**
  String get sndFlowerChime;

  /// No description provided for @sndMorningBirds.
  ///
  /// In en, this message translates to:
  /// **'Morning Birds'**
  String get sndMorningBirds;

  /// No description provided for @sndSoftPiano.
  ///
  /// In en, this message translates to:
  /// **'Soft Piano'**
  String get sndSoftPiano;

  /// No description provided for @sndWaterDrops.
  ///
  /// In en, this message translates to:
  /// **'Water Drops'**
  String get sndWaterDrops;

  /// No description provided for @sndRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get sndRain;

  /// No description provided for @sndOceanWaves.
  ///
  /// In en, this message translates to:
  /// **'Ocean Waves'**
  String get sndOceanWaves;

  /// No description provided for @sndBambooChime.
  ///
  /// In en, this message translates to:
  /// **'Bamboo Chime'**
  String get sndBambooChime;

  /// No description provided for @sndGardenBreeze.
  ///
  /// In en, this message translates to:
  /// **'Garden Breeze'**
  String get sndGardenBreeze;

  /// No description provided for @sndCalmMelody.
  ///
  /// In en, this message translates to:
  /// **'Calm Melody'**
  String get sndCalmMelody;

  /// No description provided for @sndStandardAlert.
  ///
  /// In en, this message translates to:
  /// **'Standard Alert'**
  String get sndStandardAlert;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get preview;

  /// No description provided for @nDiscreet.
  ///
  /// In en, this message translates to:
  /// **'A little reminder for you.'**
  String get nDiscreet;

  /// No description provided for @nVoiceDiscreet.
  ///
  /// In en, this message translates to:
  /// **'Hi, you have a BloomCycle reminder.'**
  String get nVoiceDiscreet;

  /// No description provided for @nUpcomingExplicit.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Your period may start today.} =1{Your next period is expected tomorrow.} other{Your next period is expected in {n} days.}}'**
  String nUpcomingExplicit(int n);

  /// No description provided for @nEndCheckin.
  ///
  /// In en, this message translates to:
  /// **'Has your period ended? Tap to update.'**
  String get nEndCheckin;

  /// No description provided for @nDailyLog.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get nDailyLog;

  /// No description provided for @nHydration.
  ///
  /// In en, this message translates to:
  /// **'Time for a glass of water 💧'**
  String get nHydration;

  /// No description provided for @nWellness.
  ///
  /// In en, this message translates to:
  /// **'Take a little moment for yourself.'**
  String get nWellness;

  /// No description provided for @nFertileExplicit.
  ///
  /// In en, this message translates to:
  /// **'Your estimated fertile window starts soon.'**
  String get nFertileExplicit;

  /// No description provided for @nTestBody.
  ///
  /// In en, this message translates to:
  /// **'This is how your reminders will look.'**
  String get nTestBody;

  /// No description provided for @channelName.
  ///
  /// In en, this message translates to:
  /// **'{sound} reminders'**
  String channelName(String sound);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @secCycle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle'**
  String get secCycle;

  /// No description provided for @secReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get secReminders;

  /// No description provided for @secVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get secVoice;

  /// No description provided for @secLook.
  ///
  /// In en, this message translates to:
  /// **'Look & feel'**
  String get secLook;

  /// No description provided for @secPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get secPrivacy;

  /// No description provided for @secLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get secLearn;

  /// No description provided for @secAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get secAbout;

  /// No description provided for @cycleSettings.
  ///
  /// In en, this message translates to:
  /// **'Cycle settings'**
  String get cycleSettings;

  /// No description provided for @nickname.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get nickname;

  /// No description provided for @nicknameHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get nicknameHint;

  /// No description provided for @usualPeriodLength.
  ///
  /// In en, this message translates to:
  /// **'Usual period length'**
  String get usualPeriodLength;

  /// No description provided for @usualCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Usual cycle length'**
  String get usualCycleLength;

  /// No description provided for @pausePredictions.
  ///
  /// In en, this message translates to:
  /// **'Pause predictions'**
  String get pausePredictions;

  /// No description provided for @pausePredictionsHint.
  ///
  /// In en, this message translates to:
  /// **'For pregnancy, after birth, hormonal changes, or any time you\'d rather not see estimates.'**
  String get pausePredictionsHint;

  /// No description provided for @pauseReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional, private)'**
  String get pauseReason;

  /// No description provided for @reasonPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get reasonPregnancy;

  /// No description provided for @reasonPostpartum.
  ///
  /// In en, this message translates to:
  /// **'After giving birth'**
  String get reasonPostpartum;

  /// No description provided for @reasonHormonal.
  ///
  /// In en, this message translates to:
  /// **'Hormonal changes'**
  String get reasonHormonal;

  /// No description provided for @reasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reasonOther;

  /// No description provided for @showPhases.
  ///
  /// In en, this message translates to:
  /// **'Show cycle phases'**
  String get showPhases;

  /// No description provided for @fertileWindow.
  ///
  /// In en, this message translates to:
  /// **'Show fertile window estimates'**
  String get fertileWindow;

  /// No description provided for @fertileWindowHint.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Calendar estimates are not reliable for contraception and don\'t confirm ovulation.'**
  String get fertileWindowHint;

  /// No description provided for @fertileConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'About fertile estimates'**
  String get fertileConsentTitle;

  /// No description provided for @fertileConsentBody.
  ///
  /// In en, this message translates to:
  /// **'These are calendar-based estimates from your past cycles. They can be wrong by several days and must not be used as birth control or to confirm ovulation.'**
  String get fertileConsentBody;

  /// No description provided for @iUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get iUnderstand;

  /// No description provided for @voiceSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice settings'**
  String get voiceSettings;

  /// No description provided for @voiceFeedback.
  ///
  /// In en, this message translates to:
  /// **'Spoken replies'**
  String get voiceFeedback;

  /// No description provided for @voiceSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speaking speed'**
  String get voiceSpeed;

  /// No description provided for @voiceSlow.
  ///
  /// In en, this message translates to:
  /// **'Slower'**
  String get voiceSlow;

  /// No description provided for @voiceFast.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get voiceFast;

  /// No description provided for @voicePick.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voicePick;

  /// No description provided for @voiceDefault.
  ///
  /// In en, this message translates to:
  /// **'Phone default'**
  String get voiceDefault;

  /// No description provided for @voiceTest.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'m BloomCycle. How are you feeling today?'**
  String get voiceTest;

  /// No description provided for @voiceOnDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'Only use on-device speech'**
  String get voiceOnDeviceOnly;

  /// No description provided for @voiceOnDeviceOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'If your phone can\'t recognise speech offline, voice will be turned off instead of using an online service.'**
  String get voiceOnDeviceOnlyHint;

  /// No description provided for @voiceLangNote.
  ///
  /// In en, this message translates to:
  /// **'Voice works in the app\'s language when your phone supports it.'**
  String get voiceLangNote;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @thCherry.
  ///
  /// In en, this message translates to:
  /// **'Cherry Blossom'**
  String get thCherry;

  /// No description provided for @thLavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender Dream'**
  String get thLavender;

  /// No description provided for @thPeach.
  ///
  /// In en, this message translates to:
  /// **'Peach Bloom'**
  String get thPeach;

  /// No description provided for @thMint.
  ///
  /// In en, this message translates to:
  /// **'Mint Garden'**
  String get thMint;

  /// No description provided for @thOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean Breeze'**
  String get thOcean;

  /// No description provided for @thCream.
  ///
  /// In en, this message translates to:
  /// **'Minimal Cream'**
  String get thCream;

  /// No description provided for @thMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight Bloom'**
  String get thMidnight;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @modeSystem.
  ///
  /// In en, this message translates to:
  /// **'Match phone'**
  String get modeSystem;

  /// No description provided for @modeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get modeLight;

  /// No description provided for @modeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get modeDark;

  /// No description provided for @highContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get highContrast;

  /// No description provided for @reduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotion;

  /// No description provided for @handedness.
  ///
  /// In en, this message translates to:
  /// **'Mic button side'**
  String get handedness;

  /// No description provided for @rightHand.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get rightHand;

  /// No description provided for @leftHand.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get leftHand;

  /// No description provided for @textSizeNote.
  ///
  /// In en, this message translates to:
  /// **'Text follows your phone\'s font size setting.'**
  String get textSizeNote;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Match phone'**
  String get languageSystem;

  /// No description provided for @translationNote.
  ///
  /// In en, this message translates to:
  /// **'Translations other than English are awaiting professional review.'**
  String get translationNote;

  /// No description provided for @privacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & security'**
  String get privacySecurity;

  /// No description provided for @privateMode.
  ///
  /// In en, this message translates to:
  /// **'Private reminders'**
  String get privateMode;

  /// No description provided for @privateModeHint.
  ///
  /// In en, this message translates to:
  /// **'Notifications say \"A little reminder for you.\" and never mention your cycle.'**
  String get privateModeHint;

  /// No description provided for @explicitConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Show cycle details in notifications?'**
  String get explicitConsentTitle;

  /// No description provided for @explicitConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone who sees your lock screen could read messages like \"Your next period is expected in three days.\"'**
  String get explicitConsentBody;

  /// No description provided for @speakSensitive.
  ///
  /// In en, this message translates to:
  /// **'Speak cycle details out loud'**
  String get speakSensitive;

  /// No description provided for @speakSensitiveHint.
  ///
  /// In en, this message translates to:
  /// **'When off, BloomCycle shows cycle details on screen but doesn\'t say them aloud.'**
  String get speakSensitiveHint;

  /// No description provided for @speakConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Speak cycle details out loud?'**
  String get speakConsentTitle;

  /// No description provided for @speakConsentBody.
  ///
  /// In en, this message translates to:
  /// **'People near you could hear things like \"Your next period is estimated to begin in three days.\"'**
  String get speakConsentBody;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get appLock;

  /// No description provided for @lockNone.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get lockNone;

  /// No description provided for @lockBiometric.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint / face'**
  String get lockBiometric;

  /// No description provided for @lockPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get lockPin;

  /// No description provided for @lockTimeout.
  ///
  /// In en, this message translates to:
  /// **'Lock after'**
  String get lockTimeout;

  /// No description provided for @immediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately'**
  String get immediately;

  /// No description provided for @afterMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute} other{{n} minutes}}'**
  String afterMinutes(int n);

  /// No description provided for @hidePreview.
  ///
  /// In en, this message translates to:
  /// **'Hide app preview in recent apps'**
  String get hidePreview;

  /// No description provided for @biometricUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint or face unlock isn\'t set up on this phone.'**
  String get biometricUnavailable;

  /// No description provided for @setPin.
  ///
  /// In en, this message translates to:
  /// **'Set a 4–6 digit PIN'**
  String get setPin;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Enter it again'**
  String get confirmPin;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'Those PINs don\'t match. Try again.'**
  String get pinMismatch;

  /// No description provided for @enterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get enterPin;

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'That PIN isn\'t right.'**
  String get wrongPin;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock BloomCycle'**
  String get unlockReason;

  /// No description provided for @lockedTitle.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle is locked'**
  String get lockedTitle;

  /// No description provided for @forgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot your PIN?'**
  String get forgotPin;

  /// No description provided for @forgotPinBody.
  ///
  /// In en, this message translates to:
  /// **'For your privacy, a forgotten PIN can\'t be recovered. You can erase BloomCycle\'s data on this phone and start fresh.'**
  String get forgotPinBody;

  /// No description provided for @eraseAndReset.
  ///
  /// In en, this message translates to:
  /// **'Erase and start fresh'**
  String get eraseAndReset;

  /// No description provided for @consentHistory.
  ///
  /// In en, this message translates to:
  /// **'Your choices'**
  String get consentHistory;

  /// No description provided for @consentGranted.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get consentGranted;

  /// No description provided for @consentWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Turned off'**
  String get consentWithdrawn;

  /// No description provided for @conSpoken.
  ///
  /// In en, this message translates to:
  /// **'Spoken cycle details'**
  String get conSpoken;

  /// No description provided for @conExplicit.
  ///
  /// In en, this message translates to:
  /// **'Detailed notifications'**
  String get conExplicit;

  /// No description provided for @conFertility.
  ///
  /// In en, this message translates to:
  /// **'Fertile estimates'**
  String get conFertility;

  /// No description provided for @conExport.
  ///
  /// In en, this message translates to:
  /// **'Shared an export'**
  String get conExport;

  /// No description provided for @voiceProcessing.
  ///
  /// In en, this message translates to:
  /// **'Voice processing'**
  String get voiceProcessing;

  /// No description provided for @dataStaysHere.
  ///
  /// In en, this message translates to:
  /// **'Your records are encrypted and stored only on this phone. BloomCycle has no account, no ads, no analytics and no servers holding your data.'**
  String get dataStaysHere;

  /// No description provided for @yourData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get yourData;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export & reports'**
  String get exportTitle;

  /// No description provided for @exportFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get exportFormat;

  /// No description provided for @fmtPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF report'**
  String get fmtPdf;

  /// No description provided for @fmtCsv.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet (CSV)'**
  String get fmtCsv;

  /// No description provided for @fmtJson.
  ///
  /// In en, this message translates to:
  /// **'Backup file (JSON)'**
  String get fmtJson;

  /// No description provided for @exportRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get exportRange;

  /// No description provided for @rangeEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get rangeEverything;

  /// No description provided for @exportInclude.
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get exportInclude;

  /// No description provided for @incPeriods.
  ///
  /// In en, this message translates to:
  /// **'Period history'**
  String get incPeriods;

  /// No description provided for @incCycles.
  ///
  /// In en, this message translates to:
  /// **'Cycle and period lengths'**
  String get incCycles;

  /// No description provided for @incFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get incFlow;

  /// No description provided for @incSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms and moods'**
  String get incSymptoms;

  /// No description provided for @incNotes.
  ///
  /// In en, this message translates to:
  /// **'Private notes'**
  String get incNotes;

  /// No description provided for @exportButton.
  ///
  /// In en, this message translates to:
  /// **'Create and share'**
  String get exportButton;

  /// No description provided for @exportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this report?'**
  String get exportConfirmTitle;

  /// No description provided for @exportConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'It contains your personal health records. It will only go where you choose in the next step.'**
  String get exportConfirmBody;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle health report'**
  String get reportTitle;

  /// No description provided for @reportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'User-recorded observations and estimates. Not a medical diagnosis.'**
  String get reportDisclaimer;

  /// No description provided for @reportGenerated.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String reportGenerated(String date);

  /// No description provided for @reportPeriod.
  ///
  /// In en, this message translates to:
  /// **'Covers {from} – {to}'**
  String reportPeriod(String from, String to);

  /// No description provided for @colStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get colStart;

  /// No description provided for @colEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get colEnd;

  /// No description provided for @colDays.
  ///
  /// In en, this message translates to:
  /// **'Period days'**
  String get colDays;

  /// No description provided for @colCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle length'**
  String get colCycle;

  /// No description provided for @colFlow.
  ///
  /// In en, this message translates to:
  /// **'Heaviest flow'**
  String get colFlow;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & restore'**
  String get backupRestore;

  /// No description provided for @backupHint.
  ///
  /// In en, this message translates to:
  /// **'Create an encrypted backup you can keep somewhere safe, like your own cloud drive.'**
  String get backupHint;

  /// No description provided for @backupPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get backupPassphrase;

  /// No description provided for @backupPassphraseHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters. You\'ll need it to restore — it can\'t be recovered.'**
  String get backupPassphraseHint;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create encrypted backup'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup'**
  String get restoreBackup;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This replaces the records on this phone with the ones in the backup.'**
  String get restoreConfirmBody;

  /// No description provided for @restoreDone.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Restored 1 period} other{Restored {n} periods}}'**
  String restoreDone(int n);

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'That file couldn\'t be restored. Check the password and that it\'s a BloomCycle backup.'**
  String get restoreFailed;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get passwordTooShort;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all my data'**
  String get deleteAll;

  /// No description provided for @deleteAllHint.
  ///
  /// In en, this message translates to:
  /// **'Erases every record, reminder and setting from this phone.'**
  String get deleteAllHint;

  /// No description provided for @deleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get deleteAllTitle;

  /// No description provided for @deleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'All periods, logs, notes, reminders and settings will be erased from this phone. This can\'t be undone. Backups you saved elsewhere are not affected.'**
  String get deleteAllBody;

  /// No description provided for @deleteAllType.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get deleteAllType;

  /// No description provided for @deleteAllDone.
  ///
  /// In en, this message translates to:
  /// **'Everything has been erased.'**
  String get deleteAllDone;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learnTitle;

  /// No description provided for @reviewPending.
  ///
  /// In en, this message translates to:
  /// **'Educational content — awaiting medical review. Not medical advice.'**
  String get reviewPending;

  /// No description provided for @seeDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'When to see a doctor'**
  String get seeDoctorTitle;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get help;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle works offline. If reminders don\'t arrive, open Reminder check-up. For anything else, write to support@baniantreee.com.'**
  String get helpBody;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get terms;

  /// No description provided for @medicalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Medical disclaimer'**
  String get medicalDisclaimer;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {v}'**
  String version(String v);

  /// No description provided for @shortcutLog.
  ///
  /// In en, this message translates to:
  /// **'Log period'**
  String get shortcutLog;

  /// No description provided for @shortcutAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask BloomCycle'**
  String get shortcutAsk;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @lockScreenCover.
  ///
  /// In en, this message translates to:
  /// **'BloomCycle'**
  String get lockScreenCover;

  /// No description provided for @centerHand.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get centerHand;
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'ja',
    'ko',
    'pt',
    'ru',
    'ta',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return LAr();
    case 'de':
      return LDe();
    case 'en':
      return LEn();
    case 'es':
      return LEs();
    case 'fr':
      return LFr();
    case 'hi':
      return LHi();
    case 'id':
      return LId();
    case 'ja':
      return LJa();
    case 'ko':
      return LKo();
    case 'pt':
      return LPt();
    case 'ru':
      return LRu();
    case 'ta':
      return LTa();
    case 'zh':
      return LZh();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
