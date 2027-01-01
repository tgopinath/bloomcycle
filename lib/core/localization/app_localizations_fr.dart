// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class LFr extends L {
  LFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Épanouissez-vous à votre propre rythme.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Bienvenue sur BloomCycle';

  @override
  String get onbWelcomeBody => 'Un peu de soin pour chaque phase de votre vie.';

  @override
  String get onbWelcomePrivacy =>
      'Aucun compte requis. Tout reste sur ce téléphone.';

  @override
  String get onbStart => 'Commençons';

  @override
  String get onbLastTitle => 'Quand a commencé votre dernière période ?';

  @override
  String get onbLastHint =>
      'Appuyez sur un jour. Une estimation approximative suffit.';

  @override
  String get onbLastDontRemember => 'Je ne me souviens pas';

  @override
  String get onbLengthTitle =>
      'Combien de temps dure votre période habituellement ?';

  @override
  String get onbCycleTitle =>
      'Combien de jours s’écoulent habituellement entre vos périodes ?';

  @override
  String get onbCycleHint =>
      'Comptez du premier jour d’une période au premier jour de la suivante.';

  @override
  String get notSure => 'Je ne suis pas sûr';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle =>
      'Comment souhaitez-vous que nous vous rappelions ?';

  @override
  String get onbRemindHint => 'Vous pouvez modifier cela à tout moment.';

  @override
  String get styleSound => 'Son';

  @override
  String get styleVoice => 'Voix';

  @override
  String get styleVibration => 'Vibration';

  @override
  String get styleSilent => 'Notification silencieuse';

  @override
  String get onbReadyTitle => 'Vous êtes prête à éclore !';

  @override
  String get onbReadyBody =>
      'Notez ce que vous voulez, quand vous voulez. Vos estimations s’amélioreront avec le temps.';

  @override
  String get onbOpen => 'Ouvrir BloomCycle';

  @override
  String get next => 'Suivant';

  @override
  String get skip => 'Passer';

  @override
  String get back => 'Retour';

  @override
  String get done => 'Terminé';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get edit => 'Modifier';

  @override
  String get undo => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get learnMore => 'En savoir plus';

  @override
  String get navToday => 'Aujourd’hui';

  @override
  String get navCalendar => 'Calendrier';

  @override
  String get navInsights => 'Analyses';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get askBloom => 'Demandez simplement à BloomCycle';

  @override
  String get voiceButtonLabel => 'Assistant vocal';

  @override
  String get goodMorning => 'Bonjour';

  @override
  String get goodAfternoon => 'Bon après-midi';

  @override
  String get goodEvening => 'Bonsoir';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'C’est le ${n}e jour de vos règles.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Jour $n du cycle';
  }

  @override
  String get takeItEasy => 'Allez à votre rythme aujourd’hui.';

  @override
  String get notifications => 'Notifications';

  @override
  String get nextExpectedIn => 'Vos prochaines règles sont prévues dans';

  @override
  String get nextWindow => 'Vos prochaines règles pourraient commencer entre';

  @override
  String nextAround(String date) {
    return 'Vers $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Vos règles peuvent commencer à tout moment';

  @override
  String get maybeLate => 'Vos règles peuvent avoir un peu de retard';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours après l’estimation',
      one: '1 jour après l’estimation',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Les cycles varient pour de nombreuses raisons : stress, voyages, sommeil. Si vous êtes inquiète, un médecin peut vous aider.';

  @override
  String onPeriodTitle(int n) {
    return 'Jour $n des règles';
  }

  @override
  String get logEndHint => 'Appuyez sur \"Règles terminées\" quand c’est fini.';

  @override
  String get noDataTitle => 'Commençons à suivre votre rythme';

  @override
  String get noDataBody =>
      'Enregistrez vos règles lorsqu’elles arrivent et BloomCycle commencera à apprendre.';

  @override
  String get pausedTitle => 'Prédictions en pause';

  @override
  String get pausedBody =>
      'Vous pouvez toujours tout enregistrer. Réactivez les prédictions dans les Réglages.';

  @override
  String get learningNote =>
      'Nous apprenons encore votre rythme. Vos estimations peuvent changer à mesure que vous enregistrez plus de règles.';

  @override
  String get estimateNote =>
      'Estimation basée sur vos règles enregistrées — pas une garantie.';

  @override
  String get irregularNote =>
      'Vos cycles varient, donc cette plage est plus large.';

  @override
  String get logPeriod => 'Enregistrer les règles';

  @override
  String get periodEnded => 'Règles terminées';

  @override
  String get phaseMenstrual => 'Règles';

  @override
  String get phaseFollicular => 'Folliculaire';

  @override
  String get phaseOvulation => 'Ovulation (estimée)';

  @override
  String get phaseLuteal => 'Lutéale';

  @override
  String get currentPhase => 'Phase actuelle';

  @override
  String get avgCycleShort => 'Cycle moyen';

  @override
  String get howFeeling => 'Comment vous sentez-vous aujourd’hui ?';

  @override
  String get logMore => 'Plus';

  @override
  String get upcomingReminder => 'Prochain rappel';

  @override
  String get noReminders => 'Aucun rappel';

  @override
  String get addReminder => 'Ajouter un rappel';

  @override
  String get water => 'Eau';

  @override
  String get sleep => 'Sommeil';

  @override
  String get energy => 'Énergie';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n verres',
      one: '1 verre',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Appuyez pour enregistrer';

  @override
  String get energyLow => 'Faible';

  @override
  String get energyOk => 'Normal';

  @override
  String get energyHigh => 'Élevé';

  @override
  String get logPeriodTitle => 'Enregistrer mes règles';

  @override
  String get periodStartedOn => 'Début le';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get pickDate => 'Choisir une date';

  @override
  String get flow => 'Flux';

  @override
  String get flowLight => 'Léger';

  @override
  String get flowMedium => 'Modéré';

  @override
  String get flowHeavy => 'Abondant';

  @override
  String get flowVeryHeavy => 'Très abondant';

  @override
  String get spotting => 'Spotting';

  @override
  String get spottingHint =>
      'Les légers saignements sont enregistrés séparément de vos règles.';

  @override
  String get periodLogged =>
      'Règles enregistrées. Prenez bien soin de vous aujourd’hui.';

  @override
  String get periodEndedSaved => 'Fin des règles enregistrée.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Vous avez déjà enregistré des règles ayant commencé le $date.';
  }

  @override
  String get dateInFuture =>
      'Les règles ne peuvent pas être enregistrées dans le futur.';

  @override
  String get heavyCare =>
      'Un saignement très abondant (imbibant une serviette ou un tampon chaque heure) ou une sensation de malaise est une raison de consulter rapidement un médecin.';

  @override
  String get feelingsTitle => 'Comment allez-vous aujourd’hui ?';

  @override
  String get mood => 'Humeur';

  @override
  String get symptoms => 'Symptômes';

  @override
  String get lifestyle => 'Mode de vie';

  @override
  String get notes => 'Note privée';

  @override
  String get notesHint => 'Vous seul(e) pouvez voir ceci.';

  @override
  String get severity => 'Quelle intensité ?';

  @override
  String get mild => 'Léger';

  @override
  String get moderate => 'Modéré';

  @override
  String get severe => 'Sévère';

  @override
  String get addCustomSymptom => 'Ajouter le vôtre';

  @override
  String get customSymptomHint => 'ex. Douleurs aux jambes';

  @override
  String get saved => 'Enregistré';

  @override
  String get severePainCare =>
      'Une douleur sévère qui vous empêche de vaquer à vos occupations mérite d’être signalée à un médecin.';

  @override
  String get exercise => 'Exercice';

  @override
  String get appetite => 'Appétit';

  @override
  String get cravings => 'Envies';

  @override
  String minutes(int n) {
    return '$n min';
  }

  @override
  String get moodHappy => 'Heureux';

  @override
  String get moodCalm => 'Calme';

  @override
  String get moodEnergetic => 'Énergique';

  @override
  String get moodEmotional => 'Émotionnel';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodIrritated => 'Irrité';

  @override
  String get moodStressed => 'Stressé';

  @override
  String get moodTired => 'Fatigué';

  @override
  String get symCramps => 'Crampes';

  @override
  String get symHeadache => 'Mal de tête';

  @override
  String get symBackPain => 'Mal de dos';

  @override
  String get symBloating => 'Ballonnement';

  @override
  String get symAcne => 'Acné';

  @override
  String get symFatigue => 'Fatigue';

  @override
  String get symNausea => 'Nausée';

  @override
  String get symBreastTenderness => 'Tension mammaire';

  @override
  String get symDizziness => 'Vertige';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get jumpToday => 'Aujourd’hui';

  @override
  String get prevMonth => 'Mois dernier';

  @override
  String get nextMonth => 'Mois prochain';

  @override
  String get legendRecorded => 'Règles';

  @override
  String get legendPredicted => 'Estimation';

  @override
  String get legendSpotting => 'Spotting';

  @override
  String get legendSymptoms => 'Enregistré';

  @override
  String get legendReminder => 'Rappel';

  @override
  String get legendFertile => 'Fertile (estimation)';

  @override
  String get daySummaryEmpty => 'Rien n’est enregistré pour ce jour.';

  @override
  String get logThisDay => 'Noter les émotions';

  @override
  String get startPeriodHere => 'Début des règles ce jour';

  @override
  String get endPeriodHere => 'Fin des règles ce jour';

  @override
  String get predictedDay => 'Jour de règles estimé';

  @override
  String get fertileDay =>
      'Jour fertile estimé — ne pas utiliser pour la contraception';

  @override
  String get cellRecorded => 'règles';

  @override
  String get cellPredicted => 'règles estimées';

  @override
  String get cellSpotting => 'spottings';

  @override
  String get cellLogged => 'a des notes';

  @override
  String get cellToday => 'aujourd’hui';

  @override
  String get insightsTitle => 'Analyses';

  @override
  String get range3 => '3 mois';

  @override
  String get range6 => '6 mois';

  @override
  String get range12 => '1 an';

  @override
  String get rangeAll => 'Tout';

  @override
  String get avgCycle => 'Cycle moyen';

  @override
  String get avgPeriod => 'Durée moyenne des règles';

  @override
  String get variability => 'Variation';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n jours',
      one: '± 1 jour',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Votre cycle moyen est de $n jours.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Vos règles durent généralement environ $n jours.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Vous avez enregistré $symptom pendant $k de vos $n dernières périodes.';
  }

  @override
  String insightVaries(int n) {
    return 'La durée de votre cycle a varié jusqu’à $n jours.';
  }

  @override
  String get insightUnusual =>
      'Vos cycles récents sont en dehors de la plage habituelle de 21 à 45 jours. Cela peut être normal pour vous — si cela persiste, il est conseillé d’en parler à un médecin.';

  @override
  String get insightsEmpty =>
      'Enregistrez deux périodes pour voir vos premières analyses de cycle.';

  @override
  String get recentCycles => 'Cycles récents';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Cycle commençant $date : $n jours';
  }

  @override
  String get currentCycle => 'Maintenant';

  @override
  String get commonSymptoms => 'Symptômes courants';

  @override
  String get moodPatterns => 'Humeurs';

  @override
  String get energyPatterns => 'Énergie';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fois',
      one: 'une fois',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Écouter';

  @override
  String get cycleHistory => 'Historique du cycle';

  @override
  String get notDiagnosis =>
      'Ce sont des modèles basés sur ce que vous avez enregistré, pas des conclusions médicales.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours de règles',
      one: '1 jour de règles',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'En cours';

  @override
  String get deletePeriodQ => 'Supprimer cette période ?';

  @override
  String get deletePeriodBody =>
      'Cela supprimera l’enregistrement et mettra à jour vos estimations.';

  @override
  String get periodDeleted => 'Période supprimée';

  @override
  String get editPeriod => 'Modifier la période';

  @override
  String get startDate => 'Commencer';

  @override
  String get endDate => 'Terminer';

  @override
  String get noEndYet => 'Pas encore terminé';

  @override
  String get healthReport => 'Rapport de santé';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Écoute en cours…';

  @override
  String get voiceTapToSpeak => 'Appuyez sur la fleur et parlez';

  @override
  String get voiceThinking => 'Un instant…';

  @override
  String get voiceTypeInstead => 'Saisir à la place';

  @override
  String get voiceTypeHint => 'ex. Mes règles ont commencé aujourd’hui';

  @override
  String get voiceStop => 'Arrêter';

  @override
  String get voiceRepeat => 'Répéter';

  @override
  String get voiceStopSpeaking => 'Arrêter de parler';

  @override
  String get voiceUnavailable =>
      'La voix n’est pas disponible sur cet appareil pour le moment. Vous pouvez écrire à la place.';

  @override
  String get voiceMicDenied =>
      'L’accès au micro est désactivé. Vous pouvez écrire à la place ou autoriser le micro dans les réglages de votre téléphone.';

  @override
  String get voiceOnDevice => 'La parole est traitée sur ce téléphone.';

  @override
  String get voiceProvider =>
      'La parole est traitée par le service vocal de votre téléphone (Google ou Apple) et peut utiliser Internet. BloomCycle ne stocke jamais d’audio ni ce que vous avez dit.';

  @override
  String get voiceExamples => 'Essayez de dire';

  @override
  String get voiceEx1 => 'Mes règles ont commencé aujourd’hui';

  @override
  String get voiceEx2 => 'Quand auront lieu mes prochaines règles ?';

  @override
  String get voiceEx3 => 'J’ai des crampes';

  @override
  String get voiceEx4 => 'Me rappeler deux jours avant';

  @override
  String get rNotUnderstood =>
      'Désolé, je n’ai pas compris. Vous pouvez dire des choses comme \"Mes règles ont commencé aujourd’hui\" ou \"Quand sont mes prochaines règles ?\"';

  @override
  String rPeriodStarted(String when) {
    return 'Compris. J’ai enregistré le début de vos règles le $when. Prenez soin de vous.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'D’accord, j’ai noté que vos règles se sont terminées le $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'Je n’ai pas trouvé de règles en cours. Souhaitez-vous en enregistrer une d’abord ?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Vos prochaines règles devraient commencer dans $n jours, vers $date.',
      one: 'Vos prochaines règles devraient commencer dans 1 jour, vers $date.',
      zero:
          'Vos prochaines règles devraient commencer aujourd’hui, vers $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Vos prochaines règles pourraient commencer entre $from et $to. Je suis encore en train d’apprendre votre rythme.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Environ $n jours restants.',
      one: 'Environ 1 jour restant.',
      zero: 'Vos règles pourraient commencer aujourd’hui.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Vos règles peuvent être un peu en retard — $n jours après l’estimation.',
      one: 'Vos règles peuvent être un peu en retard — 1 jour après l’estimation.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Vous en êtes au ${n}e jour de vos règles.';
  }

  @override
  String get rNoData =>
      'Je n’ai pas encore assez d’informations. Enregistrez vos règles à leur arrivée et je commencerai à faire des estimations.';

  @override
  String get rPaused => 'Les prévisions sont actuellement en pause.';

  @override
  String get rDiscreet => 'Je l’ai affiché à l’écran.';

  @override
  String rLoggedSymptom(String what) {
    return 'Noté : $what aujourd’hui. J’espère que tu te sentiras mieux bientôt.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Noté que vous vous sentez $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'D’accord, flux $what enregistré pour aujourd’hui.';
  }

  @override
  String get rLoggedSpotting => 'Spotting enregistré.';

  @override
  String get rAskTime =>
      'À quelle heure souhaitez-vous recevoir votre rappel ?';

  @override
  String get rAskDays =>
      'Combien de jours avant vos règles dois-je vous prévenir ?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Votre rappel est réglé pour le $time, $n jours avant vos règles prévues.',
      one:
          'Votre rappel est réglé pour le $time, 1 jour avant vos règles prévues.',
      zero:
          'Votre rappel est réglé pour le $time, le jour de vos règles prévues.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'Ouverture de $screen.';
  }

  @override
  String get rPrivateOn =>
      'Le mode privé est activé. Les notifications et les rappels vocaux ne mentionneront pas votre cycle.';

  @override
  String get rUndone => 'Terminé — j’ai annulé cela.';

  @override
  String get rNothingToUndo => 'Il n’y a rien à annuler.';

  @override
  String get rCancelled => 'D’accord, annulé.';

  @override
  String get rSaved => 'Enregistré.';

  @override
  String get rHelp =>
      'Vous pouvez enregistrer vos règles, demander quand elles arrivent, noter votre état, régler des rappels ou ouvrir n’importe quel écran. Essayez \"J’ai mal à la tête\" ou \"Afficher mon calendrier\".';

  @override
  String get rReportIntro => 'Voici votre résumé.';

  @override
  String get rChangeSound =>
      'Voici les sons de rappel. Appuyez sur l’un d’eux pour l’écouter.';

  @override
  String get remindersTitle => 'Rappels';

  @override
  String get remindersEmpty =>
      'De légers rappels, seulement quand vous le souhaitez.';

  @override
  String get newReminder => 'Nouveau rappel';

  @override
  String get editReminder => 'Modifier le rappel';

  @override
  String get reminderType => 'Pour quoi faire ?';

  @override
  String get kindUpcoming => 'Avant mes règles';

  @override
  String get kindStart => 'Jour prévu des règles';

  @override
  String get kindEndCheckin => 'Fin des règles';

  @override
  String get kindDailyLog => 'Suivi quotidien';

  @override
  String get kindHydration => 'Boire de l’eau';

  @override
  String get kindMedication => 'Médicament';

  @override
  String get kindWellness => 'Un moment pour moi';

  @override
  String get kindCustom => 'Personnalisé';

  @override
  String get kindFertile => 'Fenêtre fertile (estimée)';

  @override
  String get whenLabel => 'Quand ?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours avant',
      one: '1 jour avant',
      zero: 'À la date prévue',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Chaque jour';

  @override
  String get onDate => 'À une date';

  @override
  String get timeLabel => 'Heure';

  @override
  String get deliveryLabel => 'Comment souhaitez-vous le recevoir ?';

  @override
  String get soundLabel => 'Son';

  @override
  String get labelLabel => 'Nom (facultatif)';

  @override
  String get medicationHint => 'ex. comprimé de fer';

  @override
  String get reminderSaved => 'Rappel enregistré';

  @override
  String get reminderDeleted => 'Rappel supprimé';

  @override
  String get deleteReminderQ => 'Supprimer ce rappel ?';

  @override
  String get notifPermissionDenied =>
      'Les notifications sont désactivées pour BloomCycle, les rappels ne peuvent donc pas s’afficher. Vous pouvez les activer dans les réglages de votre téléphone.';

  @override
  String get openPhoneSettings => 'Ouvrir les réglages du téléphone';

  @override
  String get notificationHistory => 'Historique des notifications';

  @override
  String get historyEmpty =>
      'Les rappels que vous avez reçus s’afficheront ici.';

  @override
  String get histDelivered => 'Distribué';

  @override
  String get histOpened => 'Ouvert';

  @override
  String get histSnoozed => 'Mis en snooze';

  @override
  String get histDismissed => 'Ignoré';

  @override
  String get diagnostics => 'Rappel de contrôle';

  @override
  String get diagNotifications => 'Notifications autorisées';

  @override
  String get diagExact => 'Horaire exact (Alarmes et rappels)';

  @override
  String get diagExactHint =>
      'Sans cela, Android peut livrer les rappels avec quelques minutes de retard pour économer la batterie.';

  @override
  String get diagPending => 'Rappels programmés';

  @override
  String get diagTimezone => 'Fuseau horaire';

  @override
  String get diagBattery =>
      'Si les rappels arrivent en retard, réglez l’utilisation de la batterie de BloomCycle sur \"Non restreinte\" dans les paramètres de votre téléphone.';

  @override
  String get diagIosFocus =>
      'Sur iPhone, les modes Concentration et Silencieux peuvent masquer ou couper les rappels. Vous pouvez autoriser BloomCycle dans les réglages de Concentration.';

  @override
  String get sendTest => 'Envoyer un rappel de test';

  @override
  String get testSent => 'Test de rappel envoyé';

  @override
  String get allow => 'Autoriser';

  @override
  String get on => 'Activé';

  @override
  String get off => 'Désactivé';

  @override
  String get unknown => 'Inconnu';

  @override
  String get quietHours => 'Heures de silence';

  @override
  String get quietHoursHint =>
      'Les rappels qui tombent pendant les heures de silence arriveront à la fin de celles-ci.';

  @override
  String get from => 'De';

  @override
  String get to => 'À';

  @override
  String get snooze => 'Snooze 1 heure';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get soundsTitle => 'Son de rappel';

  @override
  String get sndGentleBell => 'Clochette douce';

  @override
  String get sndFlowerChime => 'Carillon floral';

  @override
  String get sndMorningBirds => 'Oiseaux du matin';

  @override
  String get sndSoftPiano => 'Piano doux';

  @override
  String get sndWaterDrops => 'Gouttes d’eau';

  @override
  String get sndRain => 'Pluie';

  @override
  String get sndOceanWaves => 'Vagues de l’océan';

  @override
  String get sndBambooChime => 'Carillon de bambou';

  @override
  String get sndGardenBreeze => 'Brise de jardin';

  @override
  String get sndCalmMelody => 'Mélodie calme';

  @override
  String get sndStandardAlert => 'Alerte standard';

  @override
  String get preview => 'Lire';

  @override
  String get nDiscreet => 'Un petit rappel pour vous.';

  @override
  String get nVoiceDiscreet => 'Bonjour, vous avez un rappel BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vos prochaines règles sont prévues dans $n jours.',
      one: 'Vos prochaines règles sont prévues demain.',
      zero: 'Vos règles pourraient commencer aujourd’hui.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin =>
      'Vos règles sont terminées ? Appuyez pour mettre à jour.';

  @override
  String get nDailyLog => 'Comment vous sentez-vous aujourd’hui ?';

  @override
  String get nHydration => 'C’est l’heure d’un verre d’eau 💧';

  @override
  String get nWellness => 'Prenez un petit moment pour vous.';

  @override
  String get nFertileExplicit =>
      'Votre fenêtre de fertilité estimée commence bientôt.';

  @override
  String get nTestBody => 'Voici à quoi ressembleront vos rappels.';

  @override
  String channelName(String sound) {
    return '$sound rappels';
  }

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get secCycle => 'Votre cycle';

  @override
  String get secReminders => 'Rappels';

  @override
  String get secVoice => 'Voix';

  @override
  String get secLook => 'Apparence et style';

  @override
  String get secPrivacy => 'Confidentialité et données';

  @override
  String get secLearn => 'Apprendre';

  @override
  String get secAbout => 'À propos';

  @override
  String get cycleSettings => 'Paramètres du cycle';

  @override
  String get nickname => 'Comment devrions-nous vous appeler ?';

  @override
  String get nicknameHint => 'Optionnel';

  @override
  String get usualPeriodLength => 'Durée habituelle des règles';

  @override
  String get usualCycleLength => 'Durée habituelle du cycle';

  @override
  String get pausePredictions => 'Suspendre les prédictions';

  @override
  String get pausePredictionsHint =>
      'Pour la grossesse, après l’accouchement, les changements hormonaux ou tout moment où vous ne souhaitez pas voir d’estimations.';

  @override
  String get pauseReason => 'Raison (optionnelle, privée)';

  @override
  String get reasonPregnancy => 'Grossesse';

  @override
  String get reasonPostpartum => 'Après l’accouchement';

  @override
  String get reasonHormonal => 'Changements hormonaux';

  @override
  String get reasonOther => 'Autre chose';

  @override
  String get showPhases => 'Afficher les phases du cycle';

  @override
  String get fertileWindow => 'Afficher les estimations de la fenêtre fertile';

  @override
  String get fertileWindowHint =>
      'Désactivé par défaut. Les estimations du calendrier ne sont pas fiables pour la contraception et ne confirment pas l’ovulation.';

  @override
  String get fertileConsentTitle => 'À propos des estimations de fertilité';

  @override
  String get fertileConsentBody =>
      'Ce sont des estimations basées sur le calendrier de vos cycles passés. Elles peuvent comporter plusieurs jours d’erreur et ne doivent pas être utilisées comme moyen de contraception ou pour confirmer l’ovulation.';

  @override
  String get iUnderstand => 'Je comprends';

  @override
  String get voiceSettings => 'Paramètres vocaux';

  @override
  String get voiceFeedback => 'Réponses vocales';

  @override
  String get voiceSpeed => 'Vitesse de parole';

  @override
  String get voiceSlow => 'Plus lent';

  @override
  String get voiceFast => 'Plus rapide';

  @override
  String get voicePick => 'Voix';

  @override
  String get voiceDefault => 'Par défaut du téléphone';

  @override
  String get voiceTest =>
      'Salut ! Je suis BloomCycle. Comment te sens-tu aujourd’hui ?';

  @override
  String get voiceOnDeviceOnly => 'Utiliser uniquement la voix sur l’appareil';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Si votre téléphone ne peut pas reconnaître la voix hors ligne, la voix sera désactivée au lieu d’utiliser un service en ligne.';

  @override
  String get voiceLangNote =>
      'La voix fonctionne dans la langue de l’application lorsque votre téléphone le permet.';

  @override
  String get appearance => 'Apparence';

  @override
  String get theme => 'Thème';

  @override
  String get thCherry => 'Fleur de cerisier';

  @override
  String get thLavender => 'Rêve de lavande';

  @override
  String get thPeach => 'Éclosion de pêche';

  @override
  String get thMint => 'Jardin de menthe';

  @override
  String get thOcean => 'Brise marine';

  @override
  String get thCream => 'Crème minimaliste';

  @override
  String get thMidnight => 'Éclosion de minuit';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get modeSystem => 'Adapter au téléphone';

  @override
  String get modeLight => 'Léger';

  @override
  String get modeDark => 'Sombre';

  @override
  String get highContrast => 'Contraste élevé';

  @override
  String get reduceMotion => 'Réduire le mouvement';

  @override
  String get handedness => 'Côté du bouton micro';

  @override
  String get rightHand => 'Droite';

  @override
  String get leftHand => 'Gauche';

  @override
  String get textSizeNote =>
      'Le texte suit le réglage de la taille de la police de votre téléphone.';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Adapter au téléphone';

  @override
  String get translationNote =>
      'Les traductions autres que l’anglais sont en attente de révision professionnelle.';

  @override
  String get privacySecurity => 'Confidentialité et sécurité';

  @override
  String get privateMode => 'Rappels privés';

  @override
  String get privateModeHint =>
      'Les notifications disent \"Un petit rappel pour vous\" et ne mentionnent jamais votre cycle.';

  @override
  String get explicitConsentTitle =>
      'Afficher les détails du cycle dans les notifications ?';

  @override
  String get explicitConsentBody =>
      'Toute personne voyant votre écran de verrouillage pourrait lire des messages tels que \"Votre prochain cycle est prévu dans trois jours\".';

  @override
  String get speakSensitive => 'Lire les détails du cycle à haute voix';

  @override
  String get speakSensitiveHint =>
      'Lorsqu’il est désactivé, BloomCycle affiche les détails du cycle à l’écran mais ne les dit pas à voix haute.';

  @override
  String get speakConsentTitle => 'Lire les détails du cycle à voix haute ?';

  @override
  String get speakConsentBody =>
      'Les personnes proches de vous pourraient entendre des choses comme \"Votre prochain cycle devrait commencer dans trois jours\".';

  @override
  String get appLock => 'Verrouillage de l’app';

  @override
  String get lockNone => 'Désactivé';

  @override
  String get lockBiometric => 'Empreinte / visage';

  @override
  String get lockPin => 'Code PIN';

  @override
  String get lockTimeout => 'Verrouiller après';

  @override
  String get immediately => 'Immédiatement';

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
  String get hidePreview =>
      'Masquer l’aperçu de l’application dans les applications récentes';

  @override
  String get biometricUnavailable =>
      'L’empreinte digitale ou le déverrouillage facial n’est pas configuré sur ce téléphone.';

  @override
  String get setPin => 'Configurez un code PIN de 4 à 6 chiffres';

  @override
  String get confirmPin => 'Saisissez-le à nouveau';

  @override
  String get pinMismatch => 'Les codes PIN ne correspondent pas. Réessayez.';

  @override
  String get enterPin => 'Entrez votre PIN';

  @override
  String get wrongPin => 'Ce code PIN n’est pas correct.';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockReason => 'Déverrouiller BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle est verrouillé';

  @override
  String get forgotPin => 'Code PIN oublié ?';

  @override
  String get forgotPinBody =>
      'Pour votre confidentialité, un code PIN oublié ne peut pas être récupéré. Vous pouvez effacer les données de BloomCycle sur ce téléphone et recommencer à zéro.';

  @override
  String get eraseAndReset => 'Effacer et recommencer';

  @override
  String get consentHistory => 'Vos choix';

  @override
  String get consentGranted => 'Autorisé';

  @override
  String get consentWithdrawn => 'Désactivé';

  @override
  String get conSpoken => 'Détails du cycle par la voix';

  @override
  String get conExplicit => 'Notifications détaillées';

  @override
  String get conFertility => 'Estimations de fertilité';

  @override
  String get conExport => 'Exportation partagée';

  @override
  String get voiceProcessing => 'Traitement vocal';

  @override
  String get dataStaysHere =>
      'Vos enregistrements sont cryptés et stockés uniquement sur ce téléphone. BloomCycle n’a ni compte, ni publicités, ni analyses, ni serveurs stockant vos données.';

  @override
  String get yourData => 'Vos données';

  @override
  String get exportTitle => 'Exportation et rapports';

  @override
  String get exportFormat => 'Format';

  @override
  String get fmtPdf => 'Rapport PDF';

  @override
  String get fmtCsv => 'Feuille de calcul (CSV)';

  @override
  String get fmtJson => 'Fichier de sauvegarde (JSON)';

  @override
  String get exportRange => 'Plage de dates';

  @override
  String get rangeEverything => 'Tout';

  @override
  String get exportInclude => 'Inclure';

  @override
  String get incPeriods => 'Historique des règles';

  @override
  String get incCycles => 'Durée du cycle et des règles';

  @override
  String get incFlow => 'Flux';

  @override
  String get incSymptoms => 'Symptômes et humeurs';

  @override
  String get incNotes => 'Notes privées';

  @override
  String get exportButton => 'Créer et partager';

  @override
  String get exportConfirmTitle => 'Partager ce rapport ?';

  @override
  String get exportConfirmBody =>
      'Il contient vos données de santé personnelles. Il ira uniquement là où vous le choisirez à l’étape suivante.';

  @override
  String get reportTitle => 'Rapport de santé BloomCycle';

  @override
  String get reportDisclaimer =>
      'Observations et estimations enregistrées par l’utilisateur. Ce n’est pas un diagnostic médical.';

  @override
  String reportGenerated(String date) {
    return 'Créé le $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Couvre $from – $to';
  }

  @override
  String get colStart => 'Commencer';

  @override
  String get colEnd => 'Terminer';

  @override
  String get colDays => 'Jours de règles';

  @override
  String get colCycle => 'Durée du cycle';

  @override
  String get colFlow => 'Flux le plus abondant';

  @override
  String get backupRestore => 'Sauvegarde et restauration';

  @override
  String get backupHint =>
      'Créez une sauvegarde cryptée que vous pourrez conserver dans un endroit sûr, comme votre propre drive cloud.';

  @override
  String get backupPassphrase => 'Mot de passe de sauvegarde';

  @override
  String get backupPassphraseHint =>
      'Au moins 8 caractères. Vous en aurez besoin pour la restauration — elle ne pourra pas être récupérée.';

  @override
  String get createBackup => 'Créer une sauvegarde chiffrée';

  @override
  String get restoreBackup => 'Restaurer à partir d’une sauvegarde';

  @override
  String get restoreConfirmTitle => 'Restaurer cette sauvegarde ?';

  @override
  String get restoreConfirmBody =>
      'Ceci remplacera les données de ce téléphone par celles de la sauvegarde.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n périodes restaurées',
      one: '1 période restaurée',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Impossible de restaurer ce fichier. Vérifiez le mot de passe et assurez-vous qu’il s’agit d’une sauvegarde BloomCycle.';

  @override
  String get passwordTooShort => 'Utilise au moins 8 caractères.';

  @override
  String get deleteAll => 'Supprimer toutes mes données';

  @override
  String get deleteAllHint =>
      'Efface tous les enregistrements, rappels et paramètres de ce téléphone.';

  @override
  String get deleteAllTitle => 'Tout supprimer ?';

  @override
  String get deleteAllBody =>
      'Tous les cycles, journaux, notes, rappels et paramètres seront effacés de ce téléphone. Cette action est irréversible. Les sauvegardes enregistrées ailleurs ne sont pas affectées.';

  @override
  String get deleteAllType => 'Tapez DELETE pour confirmer';

  @override
  String get deleteAllDone => 'Tout a été effacé.';

  @override
  String get learnTitle => 'Apprendre';

  @override
  String get reviewPending =>
      'Contenu éducatif — en attente de révision médicale. Ne constitue pas un avis médical.';

  @override
  String get seeDoctorTitle => 'Quand consulter un médecin';

  @override
  String get help => 'Aide et assistance';

  @override
  String get helpBody =>
      'BloomCycle fonctionne hors ligne. Si les rappels n’arrivent pas, ouvrez la vérification des rappels. Pour toute autre question, écrivez à support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get terms => 'Conditions d’utilisation';

  @override
  String get medicalDisclaimer => 'Avertissement médical';

  @override
  String version(String v) {
    return 'Version $v';
  }

  @override
  String get shortcutLog => 'Enregistrer les règles';

  @override
  String get shortcutAsk => 'Demander à BloomCycle';

  @override
  String get errorGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Centre';
}
