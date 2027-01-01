// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class LRu extends L {
  LRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Расцветайте в своем собственном ритме.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Добро пожаловать в BloomCycle';

  @override
  String get onbWelcomeBody => 'Немного заботы о каждом вашем этапе.';

  @override
  String get onbWelcomePrivacy =>
      'Аккаунт не требуется. Все данные остаются на этом телефоне.';

  @override
  String get onbStart => 'Начнем';

  @override
  String get onbLastTitle => 'Когда началась ваша последняя менструация?';

  @override
  String get onbLastHint => 'Нажмите на день. Примерная дата тоже подойдет.';

  @override
  String get onbLastDontRemember => 'Я не помню';

  @override
  String get onbLengthTitle => 'Сколько обычно длится ваша менструация?';

  @override
  String get onbCycleTitle =>
      'Сколько дней обычно проходит между менструациями?';

  @override
  String get onbCycleHint =>
      'Считайте от первого дня одной менструации до первого дня следующей.';

  @override
  String get notSure => 'Я не уверен';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дн.',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'Как вы хотите получать напоминания?';

  @override
  String get onbRemindHint => 'Вы можете изменить это в любое время.';

  @override
  String get styleSound => 'Звук';

  @override
  String get styleVoice => 'Голос';

  @override
  String get styleVibration => 'Вибрация';

  @override
  String get styleSilent => 'Беззвучное уведомление';

  @override
  String get onbReadyTitle => 'Вы готовы расцвести!';

  @override
  String get onbReadyBody =>
      'Записывайте что угодно и когда угодно. Ваши прогнозы станут точнее со временем.';

  @override
  String get onbOpen => 'Открыть BloomCycle';

  @override
  String get next => 'Далее';

  @override
  String get skip => 'Пропустить';

  @override
  String get back => 'Назад';

  @override
  String get done => 'Готово';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get undo => 'Отменить';

  @override
  String get close => 'Закрыть';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get learnMore => 'Подробнее';

  @override
  String get navToday => 'Сегодня';

  @override
  String get navCalendar => 'Календарь';

  @override
  String get navInsights => 'Аналитика';

  @override
  String get navSettings => 'Настройки';

  @override
  String get askBloom => 'Просто спросите BloomCycle';

  @override
  String get voiceButtonLabel => 'Голосовой помощник';

  @override
  String get goodMorning => 'Доброе утро';

  @override
  String get goodAfternoon => 'Добрый день';

  @override
  String get goodEvening => 'Добрый вечер';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'Сегодня $n-й день вашей менструации.';
  }

  @override
  String cycleDayLine(int n) {
    return 'День цикла $n';
  }

  @override
  String get takeItEasy => 'Сегодня не торопись.';

  @override
  String get notifications => 'Уведомления';

  @override
  String get nextExpectedIn => 'Ожидаемое начало цикла через';

  @override
  String get nextWindow => 'Ваша следующая менструация может начаться между';

  @override
  String nextAround(String date) {
    return 'Примерно $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Ваша менструация может начаться в любой день';

  @override
  String get maybeLate => 'Ваша менструация может немного задержаться';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня после оценки',
      one: 'На 1 день позже оценки',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Циклы меняются по многим причинам — стресс, поездки, сон. Если вы беспокоитесь, врач может помочь.';

  @override
  String onPeriodTitle(int n) {
    return 'День менструации $n';
  }

  @override
  String get logEndHint =>
      'Когда все закончится, нажмите «Менструация завершена».';

  @override
  String get noDataTitle => 'Давайте начнем отслеживать ваш ритм';

  @override
  String get noDataBody =>
      'Записывайте начало менструации, и BloomCycle начнет обучаться.';

  @override
  String get pausedTitle => 'Прогнозы приостановлены';

  @override
  String get pausedBody =>
      'Вы все еще можете вести записи. Включите прогнозы обратно в Настройках.';

  @override
  String get learningNote =>
      'Мы все еще изучаем ваш ритм. Ваши прогнозы могут меняться по мере того, как вы записываете новые циклы.';

  @override
  String get estimateNote =>
      'Оценка основана на ваших записях — это не гарантия.';

  @override
  String get irregularNote =>
      'Ваши циклы меняются, поэтому этот диапазон шире.';

  @override
  String get logPeriod => 'Отметить период';

  @override
  String get periodEnded => 'Менструация закончилась';

  @override
  String get phaseMenstrual => 'Менструация';

  @override
  String get phaseFollicular => 'Фолликулярная';

  @override
  String get phaseOvulation => 'Овуляция (примерно)';

  @override
  String get phaseLuteal => 'Лютеиновая фаза';

  @override
  String get currentPhase => 'Текущая фаза';

  @override
  String get avgCycleShort => 'Средний цикл';

  @override
  String get howFeeling => 'Как ты себя чувствуешь сегодня?';

  @override
  String get logMore => 'Еще';

  @override
  String get upcomingReminder => 'Следующее напоминание';

  @override
  String get noReminders => 'Нет напоминаний';

  @override
  String get addReminder => 'Добавить напоминание';

  @override
  String get water => 'Вода';

  @override
  String get sleep => 'Сон';

  @override
  String get energy => 'Энергия';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n стакана(ов)',
      one: '1 стакан',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Нажмите, чтобы записать';

  @override
  String get energyLow => 'Низкий';

  @override
  String get energyOk => 'Средний';

  @override
  String get energyHigh => 'Высокий';

  @override
  String get logPeriodTitle => 'Записать менструацию';

  @override
  String get periodStartedOn => 'Началось';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get pickDate => 'Выберите дату';

  @override
  String get flow => 'Интенсивность';

  @override
  String get flowLight => 'Скудный';

  @override
  String get flowMedium => 'Умеренный';

  @override
  String get flowHeavy => 'Обильный';

  @override
  String get flowVeryHeavy => 'Очень обильный';

  @override
  String get spotting => 'Мазня';

  @override
  String get spottingHint =>
      'Небольшие выделения записываются отдельно от менструации.';

  @override
  String get periodLogged => 'Месячные отмечены. Позаботьтесь о себе сегодня.';

  @override
  String get periodEndedSaved => 'Конец цикла сохранен.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Вы уже записали период, начавшийся $date.';
  }

  @override
  String get dateInFuture => 'Нельзя записывать менструации в будущем.';

  @override
  String get heavyCare =>
      'Очень сильное кровотечение (пропитывание прокладки или тампона каждый час) или головокружение — повод как можно скорее обратиться к врачу.';

  @override
  String get feelingsTitle => 'Как вы себя чувствуете сегодня?';

  @override
  String get mood => 'Настроение';

  @override
  String get symptoms => 'Симптомы';

  @override
  String get lifestyle => 'Образ жизни';

  @override
  String get notes => 'Личная заметка';

  @override
  String get notesHint => 'Это видите только вы.';

  @override
  String get severity => 'Насколько сильно?';

  @override
  String get mild => 'Слабый';

  @override
  String get moderate => 'Умеренный';

  @override
  String get severe => 'Сильная';

  @override
  String get addCustomSymptom => 'Добавить свой';

  @override
  String get customSymptomHint => 'напр. боль в ногах';

  @override
  String get saved => 'Сохранено';

  @override
  String get severePainCare =>
      'Сильная боль, мешающая повседневной жизни, — повод проконсультироваться с врачом.';

  @override
  String get exercise => 'Упражнения';

  @override
  String get appetite => 'Аппетит';

  @override
  String get cravings => 'Тяга к еде';

  @override
  String minutes(int n) {
    return '$n мин.';
  }

  @override
  String get moodHappy => 'Счастлива';

  @override
  String get moodCalm => 'Спокойна';

  @override
  String get moodEnergetic => 'Энергичная';

  @override
  String get moodEmotional => 'Эмоциональная';

  @override
  String get moodSad => 'Грустная';

  @override
  String get moodIrritated => 'Раздраженная';

  @override
  String get moodStressed => 'Стресс';

  @override
  String get moodTired => 'Усталость';

  @override
  String get symCramps => 'Спазмы';

  @override
  String get symHeadache => 'Головная боль';

  @override
  String get symBackPain => 'Боль в спине';

  @override
  String get symBloating => 'Вздутие';

  @override
  String get symAcne => 'Акне';

  @override
  String get symFatigue => 'Утомляемость';

  @override
  String get symNausea => 'Тошнота';

  @override
  String get symBreastTenderness => 'Напряжение в груди';

  @override
  String get symDizziness => 'Головокружение';

  @override
  String get calendarTitle => 'Календарь';

  @override
  String get jumpToday => 'Сегодня';

  @override
  String get prevMonth => 'Прошлый месяц';

  @override
  String get nextMonth => 'Следующий месяц';

  @override
  String get legendRecorded => 'Менструация';

  @override
  String get legendPredicted => 'Прогноз';

  @override
  String get legendSpotting => 'Мазня';

  @override
  String get legendSymptoms => 'Записано';

  @override
  String get legendReminder => 'Напоминание';

  @override
  String get legendFertile => 'Фертильность (прогноз)';

  @override
  String get daySummaryEmpty => 'За этот день ничего не записано.';

  @override
  String get logThisDay => 'Записать чувства';

  @override
  String get startPeriodHere => 'Начало менструации';

  @override
  String get endPeriodHere => 'Окончание менструации';

  @override
  String get predictedDay => 'Ожидаемый день менструации';

  @override
  String get fertileDay => 'Оценочный фертильный день — не для контрацепции';

  @override
  String get cellRecorded => 'менструация';

  @override
  String get cellPredicted => 'ожидаемая менструация';

  @override
  String get cellSpotting => 'мазня';

  @override
  String get cellLogged => 'есть заметки';

  @override
  String get cellToday => 'сегодня';

  @override
  String get insightsTitle => 'Аналитика';

  @override
  String get range3 => '3 месяца';

  @override
  String get range6 => '6 месяцев';

  @override
  String get range12 => '1 год';

  @override
  String get rangeAll => 'Все';

  @override
  String get avgCycle => 'Средний цикл';

  @override
  String get avgPeriod => 'Средняя продолжительность';

  @override
  String get variability => 'Вариация';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n дн.',
      one: '± 1 день',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Ваша средняя длина цикла составляет $n дней.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Ваша менструация обычно длится около $n дней.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Вы отметили $symptom во время $k из ваших последних $n менструаций.';
  }

  @override
  String insightVaries(int n) {
    return 'Длительность вашего цикла менялась на $n дн.';
  }

  @override
  String get insightUnusual =>
      'Ваши последние циклы выходят за пределы обычных 21–45 дней. Это может быть вашей нормой, но если это продолжится, стоит сказать об этом врачу.';

  @override
  String get insightsEmpty =>
      'Запишите два цикла, чтобы увидеть первые данные о вашем цикле.';

  @override
  String get recentCycles => 'Последние циклы';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Начало цикла $date: $n дн.';
  }

  @override
  String get currentCycle => 'Сейчас';

  @override
  String get commonSymptoms => 'Частые симптомы';

  @override
  String get moodPatterns => 'Настроение';

  @override
  String get energyPatterns => 'Энергия';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n раз(а)',
      one: 'один раз',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Слушать';

  @override
  String get cycleHistory => 'История циклов';

  @override
  String get notDiagnosis =>
      'Это закономерности на основе ваших записей, а не медицинские заключения.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дн. менструации',
      one: '1 день менструации',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'В процессе';

  @override
  String get deletePeriodQ => 'Удалить этот период?';

  @override
  String get deletePeriodBody => 'Это удалит запись и обновит ваши прогнозы.';

  @override
  String get periodDeleted => 'Период удален';

  @override
  String get editPeriod => 'Редактировать период';

  @override
  String get startDate => 'Начать';

  @override
  String get endDate => 'Закончить';

  @override
  String get noEndYet => 'Еще не закончился';

  @override
  String get healthReport => 'Отчет о здоровье';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Слушаю…';

  @override
  String get voiceTapToSpeak => 'Нажмите на цветок и говорите';

  @override
  String get voiceThinking => 'Минутку…';

  @override
  String get voiceTypeInstead => 'Ввести текстом';

  @override
  String get voiceTypeHint => 'напр. Мои месячные начались сегодня';

  @override
  String get voiceStop => 'Стоп';

  @override
  String get voiceRepeat => 'Повторить';

  @override
  String get voiceStopSpeaking => 'Перестать говорить';

  @override
  String get voiceUnavailable =>
      'Голосовой ввод недоступен на этом устройстве. Вы можете ввести текст вместо этого.';

  @override
  String get voiceMicDenied =>
      'Доступ к микрофону отключен. Вы можете ввести текст вместо этого или разрешить доступ к микрофону в настройках телефона.';

  @override
  String get voiceOnDevice => 'Речь обрабатывается на этом телефоне.';

  @override
  String get voiceProvider =>
      'Речь обрабатывается службой распознавания речи вашего телефона (Google или Apple) и может использовать интернет. BloomCycle никогда не сохраняет аудио или то, что вы сказали.';

  @override
  String get voiceExamples => 'Попробуйте сказать';

  @override
  String get voiceEx1 => 'У меня сегодня началась менструация';

  @override
  String get voiceEx2 => 'Когда у меня будут следующие месячные?';

  @override
  String get voiceEx3 => 'У меня болезненные спазмы';

  @override
  String get voiceEx4 => 'Напомнить за два дня';

  @override
  String get rNotUnderstood =>
      'Извините, я не расслышал. Вы можете сказать что-то вроде «У меня сегодня началась менструация» или «Когда у меня следующая менструация?»';

  @override
  String rPeriodStarted(String when) {
    return 'Понятно. Я записала начало вашей менструации $when. Берегите себя.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Хорошо, я отметила, что ваша менструация закончилась $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'Я не нашла текущую менструацию. Хотите сначала записать её?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Ваша следующая менструация ожидается через $n дней, примерно в $date.',
      one:
          'Ваша следующая менструация ожидается через 1 день, примерно в $date.',
      zero: 'Ваша следующая менструация ожидается сегодня, примерно в $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Ваша следующая менструация может начаться между $from и $to. Я все еще изучаю ваш цикл.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось примерно $n дней.',
      one: 'Остался примерно 1 день.',
      zero: 'Ваша менструация может начаться сегодня.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Ваша менструация может быть немного задерживаться — на $n дней позже прогноза.',
      one: 'Ваша менструация может быть немного задерживаться — на 1 день позже прогноза.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Сегодня $n-й день вашей менструации.';
  }

  @override
  String get rNoData =>
      'У меня пока недостаточно информации. Записывайте начало менструации, и я начну делать прогнозы.';

  @override
  String get rPaused => 'Прогнозы сейчас приостановлены.';

  @override
  String get rDiscreet => 'Я показала это на экране.';

  @override
  String rLoggedSymptom(String what) {
    return 'Записала: сегодня $what. Выздоравливай скорее.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Записала, что вы чувствуете $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Хорошо, интенсивность $what за сегодня записана.';
  }

  @override
  String get rLoggedSpotting => 'Мажущие выделения записаны.';

  @override
  String get rAskTime => 'На какое время поставить напоминание?';

  @override
  String get rAskDays =>
      'За сколько дней до начала менструации мне напоминать вам?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Напоминание установлено на $time, за $n дня до ожидаемой менструации.',
      one:
          'Напоминание установлено на $time, за 1 день до ожидаемой менструации.',
      zero: 'Напоминание установлено на $time, в день ожидаемой менструации.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'Открываю $screen.';
  }

  @override
  String get rPrivateOn =>
      'Режим конфиденциальности включен. Уведомления и голосовые напоминания не будут упоминать ваш цикл.';

  @override
  String get rUndone => 'Готово — я отменила это действие.';

  @override
  String get rNothingToUndo => 'Нечего отменять.';

  @override
  String get rCancelled => 'Окей, отменено.';

  @override
  String get rSaved => 'Сохранено.';

  @override
  String get rHelp =>
      'Вы можете записывать менструацию, спрашивать о дате начала, записывать самочувствие, устанавливать напоминания или открывать любые экраны. Попробуйте сказать «У меня болит голова» или «Покажи мой календарь».';

  @override
  String get rReportIntro => 'Вот ваш отчет.';

  @override
  String get rChangeSound =>
      'Вот звуки напоминаний. Нажмите на один из них, чтобы прослушать.';

  @override
  String get remindersTitle => 'Напоминания';

  @override
  String get remindersEmpty => 'Мягкие напоминания, только когда вам нужно.';

  @override
  String get newReminder => 'Новое напоминание';

  @override
  String get editReminder => 'Изменить напоминание';

  @override
  String get reminderType => 'Для чего?';

  @override
  String get kindUpcoming => 'Перед менструацией';

  @override
  String get kindStart => 'Ожидаемый день цикла';

  @override
  String get kindEndCheckin => 'Завершение цикла';

  @override
  String get kindDailyLog => 'Ежедневный отчет';

  @override
  String get kindHydration => 'Пить воду';

  @override
  String get kindMedication => 'Прием лекарств';

  @override
  String get kindWellness => 'Минутка для себя';

  @override
  String get kindCustom => 'Свой вариант';

  @override
  String get kindFertile => 'Окно фертильности (оценка)';

  @override
  String get whenLabel => 'Когда?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'За $n дней до',
      one: 'За 1 день до',
      zero: 'В ожидаемую дату',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Каждый день';

  @override
  String get onDate => 'В определенную дату';

  @override
  String get timeLabel => 'Время';

  @override
  String get deliveryLabel => 'Как вы хотите получать уведомления?';

  @override
  String get soundLabel => 'Звук';

  @override
  String get labelLabel => 'Название (необязательно)';

  @override
  String get medicationHint => 'напр. препарат железа';

  @override
  String get reminderSaved => 'Напоминание сохранено';

  @override
  String get reminderDeleted => 'Напоминание удалено';

  @override
  String get deleteReminderQ => 'Удалить это напоминание?';

  @override
  String get notifPermissionDenied =>
      'Уведомления для BloomCycle отключены, поэтому напоминания не могут отображаться. Вы можете включить их в настройках телефона.';

  @override
  String get openPhoneSettings => 'Открыть настройки телефона';

  @override
  String get notificationHistory => 'История уведомлений';

  @override
  String get historyEmpty =>
      'Здесь будут отображаться полученные вами напоминания.';

  @override
  String get histDelivered => 'Доставлено';

  @override
  String get histOpened => 'Просмотрено';

  @override
  String get histSnoozed => 'Отложено';

  @override
  String get histDismissed => 'Отклонено';

  @override
  String get diagnostics => 'Напоминание о проверке';

  @override
  String get diagNotifications => 'Уведомления разрешены';

  @override
  String get diagExact => 'Точное время (Будильники и напоминания)';

  @override
  String get diagExactHint =>
      'Без этого Android может доставлять напоминания с задержкой в несколько минут для экономии заряда.';

  @override
  String get diagPending => 'Запланированные напоминания';

  @override
  String get diagTimezone => 'Часовой пояс';

  @override
  String get diagBattery =>
      'Если напоминания приходят с опозданием, установите использование батареи BloomCycle на «Не ограничено» в настройках телефона.';

  @override
  String get diagIosFocus =>
      'На iPhone режимы «Фокусирование» и «Без звука» могут скрывать или отключать напоминания. Вы можете разрешить BloomCycle в настройках фокусирования.';

  @override
  String get sendTest => 'Отправить тестовое напоминание';

  @override
  String get testSent => 'Тестовое напоминание отправлено';

  @override
  String get allow => 'Разрешить';

  @override
  String get on => 'Вкл';

  @override
  String get off => 'Выкл';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get quietHours => 'Тихий час';

  @override
  String get quietHoursHint =>
      'Напоминания, выпадающие на часы тишины, придут после их окончания.';

  @override
  String get from => 'С';

  @override
  String get to => 'До';

  @override
  String get snooze => 'Отложить на 1 час';

  @override
  String get dismiss => 'Отклонить';

  @override
  String get soundsTitle => 'Звук напоминания';

  @override
  String get sndGentleBell => 'Нежный колокольчик';

  @override
  String get sndFlowerChime => 'Цветочный перезвон';

  @override
  String get sndMorningBirds => 'Утренние птицы';

  @override
  String get sndSoftPiano => 'Мягкое пианино';

  @override
  String get sndWaterDrops => 'Капли воды';

  @override
  String get sndRain => 'Дождь';

  @override
  String get sndOceanWaves => 'Шум океана';

  @override
  String get sndBambooChime => 'Бамбуковый перезвон';

  @override
  String get sndGardenBreeze => 'Садовый бриз';

  @override
  String get sndCalmMelody => 'Спокойная мелодия';

  @override
  String get sndStandardAlert => 'Стандартный сигнал';

  @override
  String get preview => 'Воспроизвести';

  @override
  String get nDiscreet => 'Маленькое напоминание для вас.';

  @override
  String get nVoiceDiscreet => 'Привет, у вас есть напоминание BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ваша следующая менструация ожидается через $n дн.',
      one: 'Ваша следующая менструация ожидается завтра.',
      zero: 'Ваша менструация может начаться сегодня.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => 'Менструация закончилась? Нажмите, чтобы обновить.';

  @override
  String get nDailyLog => 'Как ты себя чувствуешь сегодня?';

  @override
  String get nHydration => 'Пора выпить стакан воды 💧';

  @override
  String get nWellness => 'Уделите немного времени себе.';

  @override
  String get nFertileExplicit =>
      'Ваше расчетное фертильное окно скоро начнется.';

  @override
  String get nTestBody => 'Вот так будут выглядеть ваши напоминания.';

  @override
  String channelName(String sound) {
    return '$sound напоминаний';
  }

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get secCycle => 'Ваш цикл';

  @override
  String get secReminders => 'Напоминания';

  @override
  String get secVoice => 'Голос';

  @override
  String get secLook => 'Вид и стиль';

  @override
  String get secPrivacy => 'Конфиденциальность и данные';

  @override
  String get secLearn => 'Узнать больше';

  @override
  String get secAbout => 'О приложении';

  @override
  String get cycleSettings => 'Настройки цикла';

  @override
  String get nickname => 'Как нам к вам обращаться?';

  @override
  String get nicknameHint => 'Необязательно';

  @override
  String get usualPeriodLength => 'Обычная длительность менструации';

  @override
  String get usualCycleLength => 'Обычная длина цикла';

  @override
  String get pausePredictions => 'Приостановить прогнозы';

  @override
  String get pausePredictionsHint =>
      'При беременности, после родов, гормональных изменениях или в любое время, когда вы не хотите видеть прогнозы.';

  @override
  String get pauseReason => 'Причина (необязательно, приватно)';

  @override
  String get reasonPregnancy => 'Беременность';

  @override
  String get reasonPostpartum => 'После родов';

  @override
  String get reasonHormonal => 'Гормональные изменения';

  @override
  String get reasonOther => 'Что-то другое';

  @override
  String get showPhases => 'Показывать фазы цикла';

  @override
  String get fertileWindow => 'Показывать оценки фертильного окна';

  @override
  String get fertileWindowHint =>
      'По умолчанию выключено. Календарные прогнозы не являются надежным средством контрацепции и не подтверждают овуляцию.';

  @override
  String get fertileConsentTitle => 'Об оценке фертильности';

  @override
  String get fertileConsentBody =>
      'Это календарные прогнозы, основанные на ваших прошлых циклах. Они могут ошибаться на несколько дней и не должны использоваться как средство контрацепции или для подтверждения овуляции.';

  @override
  String get iUnderstand => 'Я понимаю';

  @override
  String get voiceSettings => 'Настройки голоса';

  @override
  String get voiceFeedback => 'Голосовые ответы';

  @override
  String get voiceSpeed => 'Скорость речи';

  @override
  String get voiceSlow => 'Медленнее';

  @override
  String get voiceFast => 'Быстрее';

  @override
  String get voicePick => 'Голос';

  @override
  String get voiceDefault => 'По умолчанию телефона';

  @override
  String get voiceTest =>
      'Привет! Я BloomCycle. Как ты себя чувствуешь сегодня?';

  @override
  String get voiceOnDeviceOnly => 'Использовать только локальную речь';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Если ваш телефон не может распознавать речь офлайн, голосовая функция будет отключена вместо использования онлайн-сервиса.';

  @override
  String get voiceLangNote =>
      'Голос работает на языке приложения, если ваш телефон это поддерживает.';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get theme => 'Тема';

  @override
  String get thCherry => 'Цветение вишни';

  @override
  String get thLavender => 'Лавандовый сон';

  @override
  String get thPeach => 'Персиковый цвет';

  @override
  String get thMint => 'Мятный сад';

  @override
  String get thOcean => 'Морской бриз';

  @override
  String get thCream => 'Минималистичный крем';

  @override
  String get thMidnight => 'Полуночное цветение';

  @override
  String get darkMode => 'Темная тема';

  @override
  String get modeSystem => 'Как в телефоне';

  @override
  String get modeLight => 'Скудный';

  @override
  String get modeDark => 'Темный';

  @override
  String get highContrast => 'Высокая контрастность';

  @override
  String get reduceMotion => 'Уменьшить анимацию';

  @override
  String get handedness => 'Сторона кнопки микрофона';

  @override
  String get rightHand => 'Справа';

  @override
  String get leftHand => 'Слева';

  @override
  String get textSizeNote =>
      'Текст соответствует настройкам размера шрифта вашего телефона.';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как в телефоне';

  @override
  String get translationNote =>
      'Переводы, отличные от английского, ожидают профессиональной проверки.';

  @override
  String get privacySecurity => 'Конфиденциальность и безопасность';

  @override
  String get privateMode => 'Приватные напоминания';

  @override
  String get privateModeHint =>
      'В уведомлениях будет сказано «Небольшое напоминание для вас», и они никогда не упомянут ваш цикл.';

  @override
  String get explicitConsentTitle => 'Показывать детали цикла в уведомлениях?';

  @override
  String get explicitConsentBody =>
      'Любой, кто увидит ваш экран блокировки, сможет прочитать сообщения вроде «Ваша следующая менструация ожидается через три дня».';

  @override
  String get speakSensitive => 'Озвучивать детали цикла вслух';

  @override
  String get speakSensitiveHint =>
      'Когда функция выключена, BloomCycle показывает детали цикла на экране, но не произносит их вслух.';

  @override
  String get speakConsentTitle => 'Произносить детали цикла вслух?';

  @override
  String get speakConsentBody =>
      'Люди рядом с вами могут услышать что-то вроде «Ваша следующая менструация начнется примерно через три дня».';

  @override
  String get appLock => 'Блокировка приложения';

  @override
  String get lockNone => 'Выкл';

  @override
  String get lockBiometric => 'Отпечаток / лицо';

  @override
  String get lockPin => 'PIN-код';

  @override
  String get lockTimeout => 'Блокировать через';

  @override
  String get immediately => 'Сразу';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n мин.',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'Скрывать предпросмотр приложения в недавних';

  @override
  String get biometricUnavailable =>
      'На этом телефоне не настроены отпечаток пальца или разблокировка по лицу.';

  @override
  String get setPin => 'Установите PIN-код из 4–6 цифр';

  @override
  String get confirmPin => 'Введите еще раз';

  @override
  String get pinMismatch => 'PIN-коды не совпадают. Попробуйте еще раз.';

  @override
  String get enterPin => 'Введите PIN';

  @override
  String get wrongPin => 'Неверный PIN-код.';

  @override
  String get unlock => 'Разблокировать';

  @override
  String get unlockReason => 'Разблокировать BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle заблокирован';

  @override
  String get forgotPin => 'Забыли PIN?';

  @override
  String get forgotPinBody =>
      'В целях конфиденциальности забытый PIN-код нельзя восстановить. Вы можете удалить данные BloomCycle на этом телефоне и начать заново.';

  @override
  String get eraseAndReset => 'Удалить и начать заново';

  @override
  String get consentHistory => 'Ваш выбор';

  @override
  String get consentGranted => 'Разрешено';

  @override
  String get consentWithdrawn => 'Выключено';

  @override
  String get conSpoken => 'Озвучка деталей цикла';

  @override
  String get conExplicit => 'Подробные уведомления';

  @override
  String get conFertility => 'Прогноз фертильности';

  @override
  String get conExport => 'Экспорт отправлен';

  @override
  String get voiceProcessing => 'Обработка голоса';

  @override
  String get dataStaysHere =>
      'Ваши записи зашифрованы и хранятся только на этом телефоне. У BloomCycle нет аккаунтов, рекламы, аналитики и серверов для хранения ваших данных.';

  @override
  String get yourData => 'Ваши данные';

  @override
  String get exportTitle => 'Экспорт и отчеты';

  @override
  String get exportFormat => 'Формат';

  @override
  String get fmtPdf => 'Отчет PDF';

  @override
  String get fmtCsv => 'Таблица (CSV)';

  @override
  String get fmtJson => 'Файл резервной копии (JSON)';

  @override
  String get exportRange => 'Диапазон дат';

  @override
  String get rangeEverything => 'Все';

  @override
  String get exportInclude => 'Включить';

  @override
  String get incPeriods => 'История циклов';

  @override
  String get incCycles => 'Длительность цикла и менструации';

  @override
  String get incFlow => 'Интенсивность';

  @override
  String get incSymptoms => 'Симптомы и настроение';

  @override
  String get incNotes => 'Личные заметки';

  @override
  String get exportButton => 'Создать и поделиться';

  @override
  String get exportConfirmTitle => 'Поделиться этим отчетом?';

  @override
  String get exportConfirmBody =>
      'Файл содержит ваши личные данные о здоровье. Он попадёт только туда, куда вы выберете на следующем шаге.';

  @override
  String get reportTitle => 'Отчет о здоровье BloomCycle';

  @override
  String get reportDisclaimer =>
      'Наблюдения и оценки, записанные пользователем. Не является медицинским диагнозом.';

  @override
  String reportGenerated(String date) {
    return 'Создано $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Охватывает $from – $to';
  }

  @override
  String get colStart => 'Начать';

  @override
  String get colEnd => 'Закончить';

  @override
  String get colDays => 'Дни менструации';

  @override
  String get colCycle => 'Длительность цикла';

  @override
  String get colFlow => 'Самый обильный поток';

  @override
  String get backupRestore => 'Резервное копирование и восстановление';

  @override
  String get backupHint =>
      'Создайте зашифрованную резервную копию и сохраните ее в безопасном месте, например, в своем облачном хранилище.';

  @override
  String get backupPassphrase => 'Пароль резервного копирования';

  @override
  String get backupPassphraseHint =>
      'Минимум 8 символов. Она понадобится вам для восстановления — ее нельзя будет восстановить.';

  @override
  String get createBackup => 'Создать зашифрованный резервный файл';

  @override
  String get restoreBackup => 'Восстановить из резервной копии';

  @override
  String get restoreConfirmTitle => 'Восстановить этот резервный файл?';

  @override
  String get restoreConfirmBody =>
      'Это заменит записи на этом телефоне записями из резервной копии.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Восстановлено $n циклов',
      one: 'Восстановлен 1 цикл',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Не удалось восстановить файл. Проверьте пароль и убедитесь, что это резервная копия BloomCycle.';

  @override
  String get passwordTooShort => 'Используйте не менее 8 символов.';

  @override
  String get deleteAll => 'Удалить все мои данные';

  @override
  String get deleteAllHint =>
      'Удаляет все записи, напоминания и настройки с этого телефона.';

  @override
  String get deleteAllTitle => 'Удалить всё?';

  @override
  String get deleteAllBody =>
      'Все циклы, журналы, заметки, напоминания и настройки будут удалены с этого телефона. Это действие нельзя отменить. Резервные копии, сохраненные в других местах, не пострадают.';

  @override
  String get deleteAllType => 'Введите DELETE для подтверждения';

  @override
  String get deleteAllDone => 'Все было удалено.';

  @override
  String get learnTitle => 'Узнать больше';

  @override
  String get reviewPending =>
      'Образовательный контент — ожидается медицинская проверка. Не является медицинской рекомендацией.';

  @override
  String get seeDoctorTitle => 'Когда обратиться к врачу';

  @override
  String get help => 'Справка и поддержка';

  @override
  String get helpBody =>
      'BloomCycle работает офлайн. Если напоминания не приходят, откройте «Проверку напоминаний». По всем остальным вопросам пишите на support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get terms => 'Условия использования';

  @override
  String get medicalDisclaimer => 'Медицинский отказ от ответственности';

  @override
  String version(String v) {
    return 'Версия $v';
  }

  @override
  String get shortcutLog => 'Отметить период';

  @override
  String get shortcutAsk => 'Спросить BloomCycle';

  @override
  String get errorGeneric =>
      'Что-то пошло не так. Пожалуйста, попробуйте еще раз.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Центр';
}
