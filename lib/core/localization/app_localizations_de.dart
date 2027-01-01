// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LDe extends L {
  LDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Blühe in deinem eigenen Tempo auf.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Willkommen bei BloomCycle';

  @override
  String get onbWelcomeBody => 'Ein wenig Fürsorge für jede deiner Phasen.';

  @override
  String get onbWelcomePrivacy =>
      'Kein Konto erforderlich. Alles bleibt auf diesem Telefon.';

  @override
  String get onbStart => 'Lass uns beginnen';

  @override
  String get onbLastTitle => 'Wann hat deine letzte Periode begonnen?';

  @override
  String get onbLastHint =>
      'Tippe auf einen Tag. Eine ungefähre Angabe reicht aus.';

  @override
  String get onbLastDontRemember => 'Ich weiß nicht mehr';

  @override
  String get onbLengthTitle => 'Wie lange dauert deine Periode normalerweise?';

  @override
  String get onbCycleTitle =>
      'Wie viele Tage liegen normalerweise zwischen deinen Perioden?';

  @override
  String get onbCycleHint =>
      'Zähle vom ersten Tag einer Periode bis zum ersten Tag der nächsten.';

  @override
  String get notSure => 'Ich bin mir nicht sicher';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'Wie möchtest du erinnert werden?';

  @override
  String get onbRemindHint => 'Du kannst dies jederzeit ändern.';

  @override
  String get styleSound => 'Ton';

  @override
  String get styleVoice => 'Stimme';

  @override
  String get styleVibration => 'Vibration';

  @override
  String get styleSilent => 'Stumme Benachrichtigung';

  @override
  String get onbReadyTitle => 'Du bist bereit aufzublühen!';

  @override
  String get onbReadyBody =>
      'Logge, was du willst, wann du willst. Deine Schätzungen werden mit der Zeit besser.';

  @override
  String get onbOpen => 'BloomCycle öffnen';

  @override
  String get next => 'Weiter';

  @override
  String get skip => 'Überspringen';

  @override
  String get back => 'Zurück';

  @override
  String get done => 'Fertig';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get undo => 'Rückgängig';

  @override
  String get close => 'Schließen';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get learnMore => 'Mehr erfahren';

  @override
  String get navToday => 'Heute';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navInsights => 'Einblicke';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get askBloom => 'Frag einfach BloomCycle';

  @override
  String get voiceButtonLabel => 'Sprachassistent';

  @override
  String get goodMorning => 'Guten Morgen';

  @override
  String get goodAfternoon => 'Guten Tag';

  @override
  String get goodEvening => 'Guten Abend';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'Es ist der $n. Tag deiner Periode.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Zyklustag $n';
  }

  @override
  String get takeItEasy => 'Lass es heute ruhig angehen.';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get nextExpectedIn => 'Deine nächste Periode wird erwartet in';

  @override
  String get nextWindow => 'Deine nächste Periode könnte beginnen zwischen';

  @override
  String nextAround(String date) {
    return 'Etwa $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Deine Periode kann jederzeit beginnen';

  @override
  String get maybeLate => 'Deine Periode könnte sich etwas verzögern';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage nach der Schätzung',
      one: '1 Tag nach der Schätzung',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Zyklen verschieben sich aus vielen Gründen – Stress, Reisen, Schlaf. Wenn du dir Sorgen machst, kann ein Arzt helfen.';

  @override
  String onPeriodTitle(int n) {
    return 'Periode Tag $n';
  }

  @override
  String get logEndHint => 'Tippe auf „Periode beendet“, wenn sie vorbei ist.';

  @override
  String get noDataTitle => 'Lass uns deinen Rhythmus erfassen';

  @override
  String get noDataBody =>
      'Logge deine Periode, wenn sie kommt, und BloomCycle wird anfangen zu lernen.';

  @override
  String get pausedTitle => 'Vorhersagen pausiert';

  @override
  String get pausedBody =>
      'Du kannst trotzdem alles loggen. Aktiviere die Vorhersagen wieder in den Einstellungen.';

  @override
  String get learningNote =>
      'Wir lernen noch deinen Rhythmus kennen. Deine Schätzungen können sich ändern, je mehr Perioden du loggst.';

  @override
  String get estimateNote =>
      'Schätzung basierend auf deinen geloggten Perioden — keine Garantie.';

  @override
  String get irregularNote =>
      'Deine Zyklen variieren, daher ist dieser Bereich breiter.';

  @override
  String get logPeriod => 'Periode protokollieren';

  @override
  String get periodEnded => 'Periode beendet';

  @override
  String get phaseMenstrual => 'Periode';

  @override
  String get phaseFollicular => 'Follikelphase';

  @override
  String get phaseOvulation => 'Ovulation (geschätzt)';

  @override
  String get phaseLuteal => 'Lutealphase';

  @override
  String get currentPhase => 'Aktuelle Phase';

  @override
  String get avgCycleShort => 'Durchschnittlicher Zyklus';

  @override
  String get howFeeling => 'Wie fühlst du dich heute?';

  @override
  String get logMore => 'Mehr';

  @override
  String get upcomingReminder => 'Nächste Erinnerung';

  @override
  String get noReminders => 'Keine Erinnerungen';

  @override
  String get addReminder => 'Erinnerung hinzufügen';

  @override
  String get water => 'Wasser';

  @override
  String get sleep => 'Schlaf';

  @override
  String get energy => 'Energie';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Gläser',
      one: '1 Glas',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Zum Protokollieren tippen';

  @override
  String get energyLow => 'Niedrig';

  @override
  String get energyOk => 'Mittel';

  @override
  String get energyHigh => 'Hoch';

  @override
  String get logPeriodTitle => 'Periode protokollieren';

  @override
  String get periodStartedOn => 'Beginn am';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get pickDate => 'Datum wählen';

  @override
  String get flow => 'Stärke';

  @override
  String get flowLight => 'Leicht';

  @override
  String get flowMedium => 'Mittel';

  @override
  String get flowHeavy => 'Stark';

  @override
  String get flowVeryHeavy => 'Sehr stark';

  @override
  String get spotting => 'Schmierblutung';

  @override
  String get spottingHint =>
      'Leichte Schmierblutungen werden separat von deiner Periode protokolliert.';

  @override
  String get periodLogged =>
      'Periode eingetragen. Pass heute gut auf dich auf.';

  @override
  String get periodEndedSaved => 'Periodenende gespeichert.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Du hast bereits eine Periode protokolliert, die am $date begann.';
  }

  @override
  String get dateInFuture =>
      'Perioden können nicht in der Zukunft protokolliert werden.';

  @override
  String get heavyCare =>
      'Sehr starke Blutungen (ein Pad oder Tampon muss jede Stunde gewechselt werden) oder Schwindelgefühle sind ein Grund, bald einen Arzt aufzusuchen.';

  @override
  String get feelingsTitle => 'Wie geht es dir heute?';

  @override
  String get mood => 'Stimmung';

  @override
  String get symptoms => 'Symptome';

  @override
  String get lifestyle => 'Lebensstil';

  @override
  String get notes => 'Privatnotiz';

  @override
  String get notesHint => 'Nur du kannst das sehen.';

  @override
  String get severity => 'Wie stark?';

  @override
  String get mild => 'Mild';

  @override
  String get moderate => 'Mäßig';

  @override
  String get severe => 'Stark';

  @override
  String get addCustomSymptom => 'Eigene hinzufügen';

  @override
  String get customSymptomHint => 'z. B. Schmerzen in den Beinen';

  @override
  String get saved => 'Gespeichert';

  @override
  String get severePainCare =>
      'Starke Schmerzen, die dich in deinem Alltag einschränken, sind ein Grund, mit einem Arzt darüber zu sprechen.';

  @override
  String get exercise => 'Sport';

  @override
  String get appetite => 'Appetit';

  @override
  String get cravings => 'Heißhunger';

  @override
  String minutes(int n) {
    return '$n Min.';
  }

  @override
  String get moodHappy => 'Glücklich';

  @override
  String get moodCalm => 'Ruhig';

  @override
  String get moodEnergetic => 'Energetisch';

  @override
  String get moodEmotional => 'Emotional';

  @override
  String get moodSad => 'Traurig';

  @override
  String get moodIrritated => 'Genervt';

  @override
  String get moodStressed => 'Gestresst';

  @override
  String get moodTired => 'Müde';

  @override
  String get symCramps => 'Krämpfe';

  @override
  String get symHeadache => 'Kopfschmerzen';

  @override
  String get symBackPain => 'Rückenschmerzen';

  @override
  String get symBloating => 'Blähungen';

  @override
  String get symAcne => 'Akne';

  @override
  String get symFatigue => 'Erschöpfung';

  @override
  String get symNausea => 'Übelkeit';

  @override
  String get symBreastTenderness => 'Brustempfindlichkeit';

  @override
  String get symDizziness => 'Schwindel';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get jumpToday => 'Heute';

  @override
  String get prevMonth => 'Letzter Monat';

  @override
  String get nextMonth => 'Nächster Monat';

  @override
  String get legendRecorded => 'Periode';

  @override
  String get legendPredicted => 'Schätzung';

  @override
  String get legendSpotting => 'Schmierblutung';

  @override
  String get legendSymptoms => 'Protokolliert';

  @override
  String get legendReminder => 'Erinnerung';

  @override
  String get legendFertile => 'Fruchtbar (geschätzt)';

  @override
  String get daySummaryEmpty => 'Nichts für diesen Tag protokolliert.';

  @override
  String get logThisDay => 'Gefühle protokollieren';

  @override
  String get startPeriodHere => 'Periode begann an diesem Tag';

  @override
  String get endPeriodHere => 'Periode endete an diesem Tag';

  @override
  String get predictedDay => 'Voraussichtlicher Periodentag';

  @override
  String get fertileDay =>
      'Geschätzter fruchtbarer Tag — nicht zur Empfängnisverhütung';

  @override
  String get cellRecorded => 'Periode';

  @override
  String get cellPredicted => 'geschätzte Periode';

  @override
  String get cellSpotting => 'Schmierblutung';

  @override
  String get cellLogged => 'mit Notizen';

  @override
  String get cellToday => 'heute';

  @override
  String get insightsTitle => 'Einblicke';

  @override
  String get range3 => '3 Monate';

  @override
  String get range6 => '6 Monate';

  @override
  String get range12 => '1 Jahr';

  @override
  String get rangeAll => 'Alle';

  @override
  String get avgCycle => 'Durchschnittlicher Zyklus';

  @override
  String get avgPeriod => 'Durchschnittliche Periode';

  @override
  String get variability => 'Abweichung';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n Tage',
      one: '± 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Deine durchschnittliche Zykluslänge beträgt $n Tage.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Deine Periode dauert normalerweise etwa $n Tage.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Du hast $symptom während $k deiner letzten $n Perioden protokolliert.';
  }

  @override
  String insightVaries(int n) {
    return 'Deine Zykluslänge hat um bis zu $n Tage variiert.';
  }

  @override
  String get insightUnusual =>
      'Deine letzten Zyklen liegen außerhalb der üblichen 21–45 Tage. Das kann für dich normal sein — wenn es weiterhin so ist, solltest du es einem Arzt mitteilen.';

  @override
  String get insightsEmpty =>
      'Protokolliere zwei Perioden, um deine ersten Zyklus-Einblicke zu sehen.';

  @override
  String get recentCycles => 'Letzte Zyklen';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Zyklusbeginn $date: $n Tage';
  }

  @override
  String get currentCycle => 'Jetzt';

  @override
  String get commonSymptoms => 'Häufige Symptome';

  @override
  String get moodPatterns => 'Stimmungen';

  @override
  String get energyPatterns => 'Energie';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n-mal',
      one: 'einmal',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Zuhören';

  @override
  String get cycleHistory => 'Zyklusverlauf';

  @override
  String get notDiagnosis =>
      'Dies sind Muster basierend auf deinen Protokollen, keine medizinischen Schlussfolgerungen.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage Periode',
      one: '1 Tag Periode',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'Laufend';

  @override
  String get deletePeriodQ => 'Diesen Zyklus löschen?';

  @override
  String get deletePeriodBody =>
      'Dadurch wird der Eintrag gelöscht und deine Schätzungen aktualisiert.';

  @override
  String get periodDeleted => 'Zyklus gelöscht';

  @override
  String get editPeriod => 'Zyklus bearbeiten';

  @override
  String get startDate => 'Start';

  @override
  String get endDate => 'Ende';

  @override
  String get noEndYet => 'Noch nicht beendet';

  @override
  String get healthReport => 'Gesundheitsbericht';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Höre zu…';

  @override
  String get voiceTapToSpeak => 'Tippe auf die Blume und sprich';

  @override
  String get voiceThinking => 'Einen Moment…';

  @override
  String get voiceTypeInstead => 'Stattdessen tippen';

  @override
  String get voiceTypeHint => 'z. B. Meine Periode hat heute begonnen';

  @override
  String get voiceStop => 'Stopp';

  @override
  String get voiceRepeat => 'Wiederholen';

  @override
  String get voiceStopSpeaking => 'Aufhören zu sprechen';

  @override
  String get voiceUnavailable =>
      'Sprache ist auf diesem Gerät derzeit nicht verfügbar. Du kannst stattdessen tippen.';

  @override
  String get voiceMicDenied =>
      'Mikrofonzugriff ist deaktiviert. Du kannst stattdessen tippen oder den Zugriff in den Telefoneinstellungen erlauben.';

  @override
  String get voiceOnDevice => 'Sprache wird auf diesem Telefon verarbeitet.';

  @override
  String get voiceProvider =>
      'Sprache wird durch den Sprachdienst deines Telefons (Google oder Apple) verarbeitet und kann das Internet nutzen. BloomCycle speichert niemals Audio oder das, was du gesagt hast.';

  @override
  String get voiceExamples => 'Versuche zu sagen';

  @override
  String get voiceEx1 => 'Meine Periode hat heute begonnen';

  @override
  String get voiceEx2 => 'Wann ist meine nächste Periode?';

  @override
  String get voiceEx3 => 'Ich habe Krämpfe';

  @override
  String get voiceEx4 => 'Erinnere mich zwei Tage vorher';

  @override
  String get rNotUnderstood =>
      'Entschuldigung, ich habe das nicht verstanden. Du kannst Dinge sagen wie „Meine Periode hat heute begonnen“ oder „Wann ist meine nächste Periode?“';

  @override
  String rPeriodStarted(String when) {
    return 'Verstanden. Ich habe den Beginn deiner Periode am $when protokolliert. Pass auf dich auf.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Okay, ich habe notiert, dass deine Periode am $when geendet hat.';
  }

  @override
  String get rNoOpenPeriod =>
      'Ich konnte keine laufende Periode finden. Möchtest du zuerst eine protokollieren?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Deine nächste Periode wird voraussichtlich in $n Tagen gegen $date beginnen.',
      one:
          'Deine nächste Periode wird voraussichtlich in 1 Tag gegen $date beginnen.',
      zero:
          'Deine nächste Periode wird voraussichtlich heute gegen $date beginnen.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Deine nächste Periode könnte zwischen $from und $to beginnen. Ich lerne deinen Rhythmus noch.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch etwa $n Tage.',
      one: 'Noch etwa 1 Tag.',
      zero: 'Deine Periode könnte heute beginnen.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Deine Periode könnte etwas spät sein — $n Tage nach der Schätzung.',
      one: 'Deine Periode könnte etwas spät sein — 1 Tag nach der Schätzung.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Du bist am $n. Tag deiner Periode.';
  }

  @override
  String get rNoData =>
      'Ich habe noch nicht genug Informationen. Protokolliere deine Periode, wenn sie kommt, und ich beginne mit den Vorhersagen.';

  @override
  String get rPaused => 'Vorhersagen sind derzeit pausiert.';

  @override
  String get rDiscreet => 'Ich habe es auf dem Bildschirm angezeigt.';

  @override
  String rLoggedSymptom(String what) {
    return 'Notiert: $what heute. Gute Besserung.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Notiert, dass du dich $what fühlst.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Okay, $what Fluss für heute protokolliert.';
  }

  @override
  String get rLoggedSpotting => 'Schmierblutung protokolliert.';

  @override
  String get rAskTime => 'Um wie viel Uhr möchtest du erinnert werden?';

  @override
  String get rAskDays =>
      'Wie viele Tage vor deiner Periode soll ich dich erinnern?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Deine Erinnerung ist auf den $time eingestellt, $n Tage vor deiner erwarteten Periode.',
      one:
          'Deine Erinnerung ist auf den $time eingestellt, 1 Tag vor deiner erwarteten Periode.',
      zero:
          'Deine Erinnerung ist auf den $time eingestellt, am Tag deiner erwarteten Periode.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return '$screen wird geöffnet.';
  }

  @override
  String get rPrivateOn =>
      'Privatmodus ist aktiviert. Benachrichtigungen und Sprach-Erinnerungen werden deinen Zyklus nicht erwähnen.';

  @override
  String get rUndone => 'Fertig — ich habe das rückgängig gemacht.';

  @override
  String get rNothingToUndo => 'Es gibt nichts rückgängig zu machen.';

  @override
  String get rCancelled => 'Okay, abgebrochen.';

  @override
  String get rSaved => 'Gespeichert.';

  @override
  String get rHelp =>
      'Du kannst deine Periode protokollieren, fragen, wann sie kommt, dein Befinden notieren, Erinnerungen einstellen oder einen Bildschirm öffnen. Versuche \"Ich habe Kopfschmerzen\" oder \"Zeig mir meinen Kalender\".';

  @override
  String get rReportIntro => 'Hier ist deine Zusammenfassung.';

  @override
  String get rChangeSound =>
      'Hier sind die Erinnerungstöne. Tippe auf einen, um ihn zu hören.';

  @override
  String get remindersTitle => 'Erinnerungen';

  @override
  String get remindersEmpty => 'Sanfte Erinnerungen, nur wenn du sie möchtest.';

  @override
  String get newReminder => 'Neue Erinnerung';

  @override
  String get editReminder => 'Erinnerung bearbeiten';

  @override
  String get reminderType => 'Wofür?';

  @override
  String get kindUpcoming => 'Vor meiner Periode';

  @override
  String get kindStart => 'Voraussichtlicher Periodentag';

  @override
  String get kindEndCheckin => 'Ende der Periode';

  @override
  String get kindDailyLog => 'Tägliches Check-in';

  @override
  String get kindHydration => 'Wasser trinken';

  @override
  String get kindMedication => 'Medikamente';

  @override
  String get kindWellness => 'Ein Moment für mich';

  @override
  String get kindCustom => 'Benutzerdefiniert';

  @override
  String get kindFertile => 'Fruchtbares Fenster (geschätzt)';

  @override
  String get whenLabel => 'Wann?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage vorher',
      one: '1 Tag vorher',
      zero: 'Am voraussichtlichen Datum',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Jeden Tag';

  @override
  String get onDate => 'An einem Datum';

  @override
  String get timeLabel => 'Uhrzeit';

  @override
  String get deliveryLabel => 'Wie soll es dich erreichen?';

  @override
  String get soundLabel => 'Ton';

  @override
  String get labelLabel => 'Name (optional)';

  @override
  String get medicationHint => 'z. B. Eisenpräparat';

  @override
  String get reminderSaved => 'Erinnerung gespeichert';

  @override
  String get reminderDeleted => 'Erinnerung gelöscht';

  @override
  String get deleteReminderQ => 'Diese Erinnerung löschen?';

  @override
  String get notifPermissionDenied =>
      'Benachrichtigungen für BloomCycle sind deaktiviert, daher können keine Erinnerungen angezeigt werden. Du kannst sie in deinen Telefoneinstellungen aktivieren.';

  @override
  String get openPhoneSettings => 'Telefoneinstellungen öffnen';

  @override
  String get notificationHistory => 'Benachrichtigungsverlauf';

  @override
  String get historyEmpty =>
      'Erinnerungen, die du erhalten hast, werden hier angezeigt.';

  @override
  String get histDelivered => 'Zugestellt';

  @override
  String get histOpened => 'Geöffnet';

  @override
  String get histSnoozed => 'Aufgeschoben';

  @override
  String get histDismissed => 'Abgelehnt';

  @override
  String get diagnostics => 'Check-up Erinnerung';

  @override
  String get diagNotifications => 'Benachrichtigungen erlaubt';

  @override
  String get diagExact => 'Exakte Zeit (Alarme & Erinnerungen)';

  @override
  String get diagExactHint =>
      'Ohne dies kann es sein, dass Android Erinnerungen zur Akkuschonung einige Minuten verspätet zustellt.';

  @override
  String get diagPending => 'Geplante Erinnerungen';

  @override
  String get diagTimezone => 'Zeitzone';

  @override
  String get diagBattery =>
      'Wenn Erinnerungen verspätet ankommen, stellen Sie die Batterienutzung von BloomCycle in Ihren Telefoneinstellungen auf \"Nicht eingeschränkt\".';

  @override
  String get diagIosFocus =>
      'Auf dem iPhone können Fokus- und Stummschaltmodus Erinnerungen ausblenden oder stummschalten. Sie können BloomCycle in den Fokus-Einstellungen zulassen.';

  @override
  String get sendTest => 'Test-Erinnerung senden';

  @override
  String get testSent => 'Test-Erinnerung gesendet';

  @override
  String get allow => 'Zulassen';

  @override
  String get on => 'An';

  @override
  String get off => 'Aus';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get quietHours => 'Ruhezeiten';

  @override
  String get quietHoursHint =>
      'Erinnerungen, die in Ruhezeiten fallen, werden nach deren Ende zugestellt.';

  @override
  String get from => 'Von';

  @override
  String get to => 'Bis';

  @override
  String get snooze => '1 Stunde später';

  @override
  String get dismiss => 'Ablehnen';

  @override
  String get soundsTitle => 'Erinnerungston';

  @override
  String get sndGentleBell => 'Sanfte Glocke';

  @override
  String get sndFlowerChime => 'Blumengeläut';

  @override
  String get sndMorningBirds => 'Morgenvögel';

  @override
  String get sndSoftPiano => 'Sanftes Klavier';

  @override
  String get sndWaterDrops => 'Wassertropfen';

  @override
  String get sndRain => 'Regen';

  @override
  String get sndOceanWaves => 'Meereswellen';

  @override
  String get sndBambooChime => 'Bambusglocken';

  @override
  String get sndGardenBreeze => 'Gartenbrise';

  @override
  String get sndCalmMelody => 'Ruhige Melodie';

  @override
  String get sndStandardAlert => 'Standard-Alarm';

  @override
  String get preview => 'Abspielen';

  @override
  String get nDiscreet => 'Eine kleine Erinnerung für dich.';

  @override
  String get nVoiceDiscreet => 'Hallo, du hast eine BloomCycle-Erinnerung.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Deine nächste Periode wird in $n Tagen erwartet.',
      one: 'Deine nächste Periode wird morgen erwartet.',
      zero: 'Deine Periode könnte heute beginnen.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin =>
      'Ist deine Periode vorbei? Tippe zum Aktualisieren.';

  @override
  String get nDailyLog => 'Wie fühlst du dich heute?';

  @override
  String get nHydration => 'Zeit für ein Glas Wasser 💧';

  @override
  String get nWellness => 'Nimm dir einen kleinen Moment für dich.';

  @override
  String get nFertileExplicit =>
      'Dein voraussichtliches fruchtbares Fenster beginnt bald.';

  @override
  String get nTestBody => 'So werden deine Erinnerungen aussehen.';

  @override
  String channelName(String sound) {
    return '$sound Erinnerungen';
  }

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get secCycle => 'Dein Zyklus';

  @override
  String get secReminders => 'Erinnerungen';

  @override
  String get secVoice => 'Stimme';

  @override
  String get secLook => 'Aussehen & Gefühl';

  @override
  String get secPrivacy => 'Datenschutz & Daten';

  @override
  String get secLearn => 'Lernen';

  @override
  String get secAbout => 'Über';

  @override
  String get cycleSettings => 'Zyklus-Einstellungen';

  @override
  String get nickname => 'Wie sollen wir dich nennen?';

  @override
  String get nicknameHint => 'Optional';

  @override
  String get usualPeriodLength => 'Übliche Periodendauer';

  @override
  String get usualCycleLength => 'Übliche Zykluslänge';

  @override
  String get pausePredictions => 'Vorhersagen pausieren';

  @override
  String get pausePredictionsHint =>
      'Bei Schwangerschaft, nach der Geburt, hormonellen Veränderungen oder wann immer Sie keine Schätzungen sehen möchten.';

  @override
  String get pauseReason => 'Grund (optional, privat)';

  @override
  String get reasonPregnancy => 'Schwangerschaft';

  @override
  String get reasonPostpartum => 'Nach der Geburt';

  @override
  String get reasonHormonal => 'Hormonelle Veränderungen';

  @override
  String get reasonOther => 'Etwas anderes';

  @override
  String get showPhases => 'Zyklusphasen anzeigen';

  @override
  String get fertileWindow => 'Fruchtbarkeitsfenster-Schätzungen anzeigen';

  @override
  String get fertileWindowHint =>
      'Standardmäßig deaktiviert. Kalenderbasierte Schätzungen sind nicht zuverlässig für die Empfängnisverhütung und bestätigen keine Ovulation.';

  @override
  String get fertileConsentTitle => 'Über Fruchtbarkeitsschätzungen';

  @override
  String get fertileConsentBody =>
      'Dies sind kalenderbasierte Schätzungen aus Ihren vergangenen Zyklen. Sie können um mehrere Tage abweichen und dürfen nicht zur Empfängnisverhütung oder zur Bestätigung der Ovulation verwendet werden.';

  @override
  String get iUnderstand => 'Ich verstehe';

  @override
  String get voiceSettings => 'Spracheinstellungen';

  @override
  String get voiceFeedback => 'Sprachantworten';

  @override
  String get voiceSpeed => 'Sprechgeschwindigkeit';

  @override
  String get voiceSlow => 'Langsamer';

  @override
  String get voiceFast => 'Schneller';

  @override
  String get voicePick => 'Stimme';

  @override
  String get voiceDefault => 'Standard des Telefons';

  @override
  String get voiceTest =>
      'Hallo! Ich bin BloomCycle. Wie fühlst du dich heute?';

  @override
  String get voiceOnDeviceOnly => 'Nur On-Device-Sprache verwenden';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Wenn Ihr Telefon Sprache nicht offline erkennen kann, wird die Sprachfunktion deaktiviert, anstatt einen Online-Dienst zu nutzen.';

  @override
  String get voiceLangNote =>
      'Die Sprache funktioniert in der Sprache der App, wenn Ihr Telefon dies unterstützt.';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get theme => 'Design';

  @override
  String get thCherry => 'Kirschblüte';

  @override
  String get thLavender => 'Lavendeltraum';

  @override
  String get thPeach => 'Pfirsichblüte';

  @override
  String get thMint => 'Minzgarten';

  @override
  String get thOcean => 'Meeresbrise';

  @override
  String get thCream => 'Minimalistisches Creme';

  @override
  String get thMidnight => 'Mitternachtsblüte';

  @override
  String get darkMode => 'Dunkelmodus';

  @override
  String get modeSystem => 'Mit Telefon anpassen';

  @override
  String get modeLight => 'Leicht';

  @override
  String get modeDark => 'Dunkel';

  @override
  String get highContrast => 'Hoher Kontrast';

  @override
  String get reduceMotion => 'Bewegung reduzieren';

  @override
  String get handedness => 'Mikrofon-Button-Seite';

  @override
  String get rightHand => 'Rechts';

  @override
  String get leftHand => 'Links';

  @override
  String get textSizeNote =>
      'Text folgt der Schriftgrößeneinstellung deines Telefons.';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Mit Telefon anpassen';

  @override
  String get translationNote =>
      'Übersetzungen außer Englisch warten auf professionelle Prüfung.';

  @override
  String get privacySecurity => 'Datenschutz & Sicherheit';

  @override
  String get privateMode => 'Private Erinnerungen';

  @override
  String get privateModeHint =>
      'Benachrichtigungen sagen \"Eine kleine Erinnerung für dich\" und erwähnen nie deinen Zyklus.';

  @override
  String get explicitConsentTitle =>
      'Zyklusdetails in Benachrichtigungen anzeigen?';

  @override
  String get explicitConsentBody =>
      'Jeder, der deinen Sperrbildschirm sieht, könnte Nachrichten wie „Deine nächste Periode wird in drei Tagen erwartet“ lesen.';

  @override
  String get speakSensitive => 'Zyklusdetails laut vorlesen';

  @override
  String get speakSensitiveHint =>
      'Wenn ausgeschaltet, zeigt BloomCycle Zyklusdetails auf dem Bildschirm an, spricht sie aber nicht laut aus.';

  @override
  String get speakConsentTitle => 'Zyklusdetails laut vorlesen?';

  @override
  String get speakConsentBody =>
      'Personen in Ihrer Nähe könnten Dinge wie „Deine nächste Periode wird voraussichtlich in drei Tagen beginnen“ hören.';

  @override
  String get appLock => 'App-Sperre';

  @override
  String get lockNone => 'Aus';

  @override
  String get lockBiometric => 'Fingerabdruck / Gesicht';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'Sperren nach';

  @override
  String get immediately => 'Sofort';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'App-Vorschau in den letzten Apps ausblenden';

  @override
  String get biometricUnavailable =>
      'Fingerabdruck oder Gesichtserkennung ist auf diesem Telefon nicht eingerichtet.';

  @override
  String get setPin => 'PIN mit 4–6 Ziffern festlegen';

  @override
  String get confirmPin => 'Erneut eingeben';

  @override
  String get pinMismatch => 'Die PINs stimmen nicht überein. Erneut versuchen.';

  @override
  String get enterPin => 'PIN eingeben';

  @override
  String get wrongPin => 'PIN ist nicht korrekt.';

  @override
  String get unlock => 'Entsperren';

  @override
  String get unlockReason => 'BloomCycle entsperren';

  @override
  String get lockedTitle => 'BloomCycle ist gesperrt';

  @override
  String get forgotPin => 'PIN vergessen?';

  @override
  String get forgotPinBody =>
      'Aus Datenschutzgründen kann ein vergessener PIN nicht wiederhergestellt werden. Du kannst die BloomCycle-Daten auf diesem Telefon löschen und von vorne beginnen.';

  @override
  String get eraseAndReset => 'Löschen und neu starten';

  @override
  String get consentHistory => 'Deine Auswahl';

  @override
  String get consentGranted => 'Erlaubt';

  @override
  String get consentWithdrawn => 'Ausgeschaltet';

  @override
  String get conSpoken => 'Zyklusdetails vorlesen';

  @override
  String get conExplicit => 'Detaillierte Benachrichtigungen';

  @override
  String get conFertility => 'Fruchtbarkeitsschätzung';

  @override
  String get conExport => 'Export geteilt';

  @override
  String get voiceProcessing => 'Sprachverarbeitung';

  @override
  String get dataStaysHere =>
      'Deine Aufzeichnungen sind verschlüsselt und werden nur auf diesem Telefon gespeichert. BloomCycle hat keine Konten, keine Werbung, keine Analysen und keine Server, die deine Daten speichern.';

  @override
  String get yourData => 'Deine Daten';

  @override
  String get exportTitle => 'Export & Berichte';

  @override
  String get exportFormat => 'Format';

  @override
  String get fmtPdf => 'PDF-Bericht';

  @override
  String get fmtCsv => 'Tabelle (CSV)';

  @override
  String get fmtJson => 'Backup-Datei (JSON)';

  @override
  String get exportRange => 'Datumsbereich';

  @override
  String get rangeEverything => 'Alles';

  @override
  String get exportInclude => 'Einschließen';

  @override
  String get incPeriods => 'Zyklushistorie';

  @override
  String get incCycles => 'Zyklus- und Periodendauer';

  @override
  String get incFlow => 'Stärke';

  @override
  String get incSymptoms => 'Symptome und Stimmung';

  @override
  String get incNotes => 'Private Notizen';

  @override
  String get exportButton => 'Erstellen und teilen';

  @override
  String get exportConfirmTitle => 'Diesen Bericht teilen?';

  @override
  String get exportConfirmBody =>
      'Enthält deine persönlichen Gesundheitsdaten. Sie gehen nur dorthin, wo du es im nächsten Schritt auswählst.';

  @override
  String get reportTitle => 'BloomCycle Gesundheitsbericht';

  @override
  String get reportDisclaimer =>
      'Vom Nutzer aufgezeichnete Beobachtungen und Schätzungen. Keine medizinische Diagnose.';

  @override
  String reportGenerated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Deckt $from – $to ab';
  }

  @override
  String get colStart => 'Start';

  @override
  String get colEnd => 'Ende';

  @override
  String get colDays => 'Periodentage';

  @override
  String get colCycle => 'Zykluslänge';

  @override
  String get colFlow => 'Stärkster Fluss';

  @override
  String get backupRestore => 'Backup & Wiederherstellung';

  @override
  String get backupHint =>
      'Erstellen Sie ein verschlüsseltes Backup, das Sie an einem sicheren Ort aufbewahren können, z. B. in Ihrem eigenen Cloud-Speicher.';

  @override
  String get backupPassphrase => 'Backup-Passwort';

  @override
  String get backupPassphraseHint =>
      'Mindestens 8 Zeichen. Sie benötigen sie zur Wiederherstellung — sie kann nicht wiederhergestellt werden.';

  @override
  String get createBackup => 'Verschlüsseltes Backup erstellen';

  @override
  String get restoreBackup => 'Aus einem Backup wiederherstellen';

  @override
  String get restoreConfirmTitle => 'Dieses Backup wiederherstellen?';

  @override
  String get restoreConfirmBody =>
      'Dadurch werden die Datensätze auf diesem Telefon durch die im Backup enthaltenen ersetzt.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Perioden wiederhergestellt',
      one: '1 Periode wiederhergestellt',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Diese Datei konnte nicht wiederhergestellt werden. Überprüfen Sie das Passwort und ob es sich um ein BloomCycle-Backup handelt.';

  @override
  String get passwordTooShort => 'Verwende mindestens 8 Zeichen.';

  @override
  String get deleteAll => 'Alle meine Daten löschen';

  @override
  String get deleteAllHint =>
      'Löscht alle Datensätze, Erinnerungen und Einstellungen von diesem Telefon.';

  @override
  String get deleteAllTitle => 'Alles löschen?';

  @override
  String get deleteAllBody =>
      'Alle Zyklen, Protokolle, Notizen, Erinnerungen und Einstellungen werden von diesem Telefon gelöscht. Dies kann nicht rückgängig gemacht werden. An anderen Stellen gespeicherte Backups sind nicht betroffen.';

  @override
  String get deleteAllType => 'Gib DELETE ein, um zu bestätigen';

  @override
  String get deleteAllDone => 'Alles wurde gelöscht.';

  @override
  String get learnTitle => 'Lernen';

  @override
  String get reviewPending =>
      'Bildungsinhalte — wartet auf medizinische Prüfung. Keine medizinische Beratung.';

  @override
  String get seeDoctorTitle => 'Wann Sie einen Arzt aufsuchen sollten';

  @override
  String get help => 'Hilfe & Support';

  @override
  String get helpBody =>
      'BloomCycle funktioniert offline. Wenn Erinnerungen nicht ankommen, öffnen Sie die Erinnerungsprüfung. Für alles andere schreiben Sie an support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get terms => 'Nutzungsbedingungen';

  @override
  String get medicalDisclaimer => 'Medizinischer Haftungsausschluss';

  @override
  String version(String v) {
    return 'Version $v';
  }

  @override
  String get shortcutLog => 'Periode protokollieren';

  @override
  String get shortcutAsk => 'BloomCycle fragen';

  @override
  String get errorGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Zentrum';
}
