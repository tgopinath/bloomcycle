// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class LPt extends L {
  LPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Floresça no seu próprio ritmo.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Bem-vindo ao BloomCycle';

  @override
  String get onbWelcomeBody => 'Um pouco de cuidado para cada fase sua.';

  @override
  String get onbWelcomePrivacy =>
      'Não é necessário criar conta. Tudo fica neste telefone.';

  @override
  String get onbStart => 'Vamos começar';

  @override
  String get onbLastTitle => 'Quando começou sua última menstruação?';

  @override
  String get onbLastHint => 'Toque em um dia. Um palpite aproximado está bom.';

  @override
  String get onbLastDontRemember => 'Não me lembro';

  @override
  String get onbLengthTitle => 'Quanto tempo sua menstruação costuma durar?';

  @override
  String get onbCycleTitle =>
      'Quantos dias costumam passar entre suas menstruações?';

  @override
  String get onbCycleHint =>
      'Conte do primeiro dia de uma menstruação até o primeiro dia da próxima.';

  @override
  String get notSure => 'Não tenho certeza';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'Como você gostaria que avisássemos você?';

  @override
  String get onbRemindHint => 'Você pode alterar isso a qualquer momento.';

  @override
  String get styleSound => 'Som';

  @override
  String get styleVoice => 'Voz';

  @override
  String get styleVibration => 'Vibração';

  @override
  String get styleSilent => 'Notificação silenciosa';

  @override
  String get onbReadyTitle => 'Você está pronta para florescer!';

  @override
  String get onbReadyBody =>
      'Registre o que quiser, quando quiser. Suas estimativas ficam melhores com o tempo.';

  @override
  String get onbOpen => 'Abrir BloomCycle';

  @override
  String get next => 'Próximo';

  @override
  String get skip => 'Pular';

  @override
  String get back => 'Voltar';

  @override
  String get done => 'Concluído';

  @override
  String get save => 'Salvar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Excluir';

  @override
  String get edit => 'Editar';

  @override
  String get undo => 'Desfazer';

  @override
  String get close => 'Fechar';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get learnMore => 'Saiba mais';

  @override
  String get navToday => 'Hoje';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get navInsights => 'Insights';

  @override
  String get navSettings => 'Configurações';

  @override
  String get askBloom => 'Basta perguntar ao BloomCycle';

  @override
  String get voiceButtonLabel => 'Assistente de voz';

  @override
  String get goodMorning => 'Bom dia';

  @override
  String get goodAfternoon => 'Boa tarde';

  @override
  String get goodEvening => 'Boa noite';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'É o dia $n do seu período.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Dia $n do ciclo';
  }

  @override
  String get takeItEasy => 'Faça as coisas no seu ritmo hoje.';

  @override
  String get notifications => 'Notificações';

  @override
  String get nextExpectedIn =>
      'Sua próxima menstruação está prevista para daqui a';

  @override
  String get nextWindow => 'Seu próximo período pode começar entre';

  @override
  String nextAround(String date) {
    return 'Cerca de $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Seu período pode começar a qualquer momento';

  @override
  String get maybeLate => 'Seu período pode atrasar um pouco';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias após a estimativa',
      one: '1 dia após a estimativa',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Os ciclos mudam por vários motivos — estresse, viagens, sono. Se estiver preocupada, um médico pode ajudar.';

  @override
  String onPeriodTitle(int n) {
    return 'Dia $n da menstruação';
  }

  @override
  String get logEndHint => 'Toque em \"Período terminou\" quando acabar.';

  @override
  String get noDataTitle => 'Vamos começar seu ritmo';

  @override
  String get noDataBody =>
      'Registre seu período quando ele vier e o BloomCycle começará a aprender.';

  @override
  String get pausedTitle => 'Previsões pausadas';

  @override
  String get pausedBody =>
      'Você ainda pode registrar qualquer coisa. Reative as previsões em Configurações.';

  @override
  String get learningNote =>
      'Ainda estamos aprendendo seu ritmo. Suas estimativas podem mudar conforme você registra mais períodos.';

  @override
  String get estimateNote =>
      'Estimativa baseada nos seus períodos registrados — não é uma garantia.';

  @override
  String get irregularNote =>
      'Seus ciclos variam, por isso este intervalo é mais amplo.';

  @override
  String get logPeriod => 'Registrar período';

  @override
  String get periodEnded => 'Período terminou';

  @override
  String get phaseMenstrual => 'Período';

  @override
  String get phaseFollicular => 'Folicular';

  @override
  String get phaseOvulation => 'Ovulação (estimada)';

  @override
  String get phaseLuteal => 'Lútea';

  @override
  String get currentPhase => 'Fase atual';

  @override
  String get avgCycleShort => 'Ciclo médio';

  @override
  String get howFeeling => 'Como você está se sentindo hoje?';

  @override
  String get logMore => 'Mais';

  @override
  String get upcomingReminder => 'Próximo lembrete';

  @override
  String get noReminders => 'Sem lembretes';

  @override
  String get addReminder => 'Adicionar lembrete';

  @override
  String get water => 'Água';

  @override
  String get sleep => 'Sono';

  @override
  String get energy => 'Energia';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n copos',
      one: '1 copo',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Toque para registrar';

  @override
  String get energyLow => 'Baixo';

  @override
  String get energyOk => 'Normal';

  @override
  String get energyHigh => 'Alto';

  @override
  String get logPeriodTitle => 'Registrar sua menstruação';

  @override
  String get periodStartedOn => 'Começou em';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String get pickDate => 'Escolha uma data';

  @override
  String get flow => 'Fluxo';

  @override
  String get flowLight => 'Leve';

  @override
  String get flowMedium => 'Moderado';

  @override
  String get flowHeavy => 'Intenso';

  @override
  String get flowVeryHeavy => 'Muito intenso';

  @override
  String get spotting => 'Escape';

  @override
  String get spottingHint =>
      'O spotting leve é registrado separadamente do seu período.';

  @override
  String get periodLogged => 'Menstruação registrada. Cuide-se bem hoje.';

  @override
  String get periodEndedSaved => 'Fim do período salvo.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Você já registrou um período que começou em $date.';
  }

  @override
  String get dateInFuture => 'Não é possível registrar períodos no futuro.';

  @override
  String get heavyCare =>
      'Sangramento muito intenso (encharcar um absorvente ou tampão a cada hora) ou sentir tontura é um motivo para procurar um médico em breve.';

  @override
  String get feelingsTitle => 'Como você está hoje?';

  @override
  String get mood => 'Humor';

  @override
  String get symptoms => 'Sintomas';

  @override
  String get lifestyle => 'Estilo de vida';

  @override
  String get notes => 'Nota privada';

  @override
  String get notesHint => 'Só você pode ver isso.';

  @override
  String get severity => 'Quão forte?';

  @override
  String get mild => 'Leve';

  @override
  String get moderate => 'Moderado';

  @override
  String get severe => 'Severo';

  @override
  String get addCustomSymptom => 'Adicionar o seu';

  @override
  String get customSymptomHint => 'ex. Dor de pernas';

  @override
  String get saved => 'Salvo';

  @override
  String get severePainCare =>
      'Dores severas que impedem suas atividades diárias valem a pena serem discutidas com um médico.';

  @override
  String get exercise => 'Exercício';

  @override
  String get appetite => 'Apetite';

  @override
  String get cravings => 'Desejos';

  @override
  String minutes(int n) {
    return '$n min';
  }

  @override
  String get moodHappy => 'Feliz';

  @override
  String get moodCalm => 'Calma';

  @override
  String get moodEnergetic => 'Energético';

  @override
  String get moodEmotional => 'Emocional';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodIrritated => 'Irritado';

  @override
  String get moodStressed => 'Estressado';

  @override
  String get moodTired => 'Cansado';

  @override
  String get symCramps => 'Cólicas';

  @override
  String get symHeadache => 'Dor de cabeça';

  @override
  String get symBackPain => 'Dor nas costas';

  @override
  String get symBloating => 'Inchaço';

  @override
  String get symAcne => 'Acne';

  @override
  String get symFatigue => 'Fadiga';

  @override
  String get symNausea => 'Náusea';

  @override
  String get symBreastTenderness => 'Sensibilidade mamária';

  @override
  String get symDizziness => 'Tontura';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get jumpToday => 'Hoje';

  @override
  String get prevMonth => 'Mês passado';

  @override
  String get nextMonth => 'Próximo mês';

  @override
  String get legendRecorded => 'Período';

  @override
  String get legendPredicted => 'Estimativa';

  @override
  String get legendSpotting => 'Escape';

  @override
  String get legendSymptoms => 'Registrado';

  @override
  String get legendReminder => 'Lembrete';

  @override
  String get legendFertile => 'Fértil (estimativa)';

  @override
  String get daySummaryEmpty => 'Nada registrado para este dia.';

  @override
  String get logThisDay => 'Registrar sentimentos';

  @override
  String get startPeriodHere => 'Período começou neste dia';

  @override
  String get endPeriodHere => 'Período terminou neste dia';

  @override
  String get predictedDay => 'Dia estimado da menstruação';

  @override
  String get fertileDay => 'Dia fértil estimado — não serve para contracepção';

  @override
  String get cellRecorded => 'menstruação';

  @override
  String get cellPredicted => 'menstruação estimada';

  @override
  String get cellSpotting => 'escape';

  @override
  String get cellLogged => 'tem notas';

  @override
  String get cellToday => 'hoje';

  @override
  String get insightsTitle => 'Insights';

  @override
  String get range3 => '3 meses';

  @override
  String get range6 => '6 meses';

  @override
  String get range12 => '1 ano';

  @override
  String get rangeAll => 'Todos';

  @override
  String get avgCycle => 'Ciclo médio';

  @override
  String get avgPeriod => 'Média do período';

  @override
  String get variability => 'Variação';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n dias',
      one: '± 1 dia',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Seu ciclo médio é de $n dias.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Seus períodos geralmente duram cerca de $n dias.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Você registrou $symptom durante $k de seus últimos $n períodos.';
  }

  @override
  String insightVaries(int n) {
    return 'A duração do seu ciclo variou em até $n dias.';
  }

  @override
  String get insightUnusual =>
      'Seus ciclos recentes estão fora do intervalo habitual de 21–45 dias. Isso pode ser normal para você — se continuar acontecendo, vale a pena mencionar a um médico.';

  @override
  String get insightsEmpty =>
      'Registre dois períodos para ver seus primeiros insights do ciclo.';

  @override
  String get recentCycles => 'Ciclos recentes';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Ciclo começando $date: $n dias';
  }

  @override
  String get currentCycle => 'Agora';

  @override
  String get commonSymptoms => 'Sintomas comuns';

  @override
  String get moodPatterns => 'Humores';

  @override
  String get energyPatterns => 'Energia';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vezes',
      one: 'uma vez',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Ouvir';

  @override
  String get cycleHistory => 'Histórico do ciclo';

  @override
  String get notDiagnosis =>
      'Estes são padrões baseados no que você registrou, não conclusões médicas.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias de período',
      one: '1 dia de período',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'Em andamento';

  @override
  String get deletePeriodQ => 'Excluir este período?';

  @override
  String get deletePeriodBody =>
      'Isso removerá o registro e atualizará suas estimativas.';

  @override
  String get periodDeleted => 'Período excluído';

  @override
  String get editPeriod => 'Editar período';

  @override
  String get startDate => 'Começar';

  @override
  String get endDate => 'Terminar';

  @override
  String get noEndYet => 'Ainda não terminou';

  @override
  String get healthReport => 'Relatório de saúde';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Ouvindo…';

  @override
  String get voiceTapToSpeak => 'Toque na flor e fale';

  @override
  String get voiceThinking => 'Um momento…';

  @override
  String get voiceTypeInstead => 'Digitar em vez disso';

  @override
  String get voiceTypeHint => 'ex. Meu período começou hoje';

  @override
  String get voiceStop => 'Parar';

  @override
  String get voiceRepeat => 'Repetir';

  @override
  String get voiceStopSpeaking => 'Parar de falar';

  @override
  String get voiceUnavailable =>
      'A voz não está disponível neste dispositivo no momento. Você pode digitar em vez disso.';

  @override
  String get voiceMicDenied =>
      'O acesso ao microfone está desativado. Você pode digitar em vez disso ou permitir o microfone nas configurações do seu telefone.';

  @override
  String get voiceOnDevice => 'A fala é processada neste telefone.';

  @override
  String get voiceProvider =>
      'A fala é processada pelo serviço de voz do seu telefone (Google ou Apple) e pode usar a internet. O BloomCycle nunca armazena áudio ou o que você disse.';

  @override
  String get voiceExamples => 'Tente dizer';

  @override
  String get voiceEx1 => 'Minha menstruação começou hoje';

  @override
  String get voiceEx2 => 'Quando é a minha próxima menstruação?';

  @override
  String get voiceEx3 => 'Estou com cólicas';

  @override
  String get voiceEx4 => 'Lembrar-me dois dias antes';

  @override
  String get rNotUnderstood =>
      'Desculpe, não entendi. Você pode dizer coisas como \"Minha menstruação começou hoje\" ou \"Quando é minha próxima menstruação?\"';

  @override
  String rPeriodStarted(String when) {
    return 'Entendido. Registrei que sua menstruação começou em $when. Cuide-se.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Ok, anotei que sua menstruação terminou em $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'Não consegui encontrar uma menstruação em curso. Gostaria de registrar uma primeiro?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Sua próxima menstruação deve começar em $n dias, por volta de $date.',
      one: 'Sua próxima menstruação deve começar em 1 dia, por volta de $date.',
      zero: 'Sua próxima menstruação deve começar hoje, por volta de $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Sua próxima menstruação pode começar entre $from e $to. Ainda estou aprendendo seu ritmo.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltam cerca de $n dias.',
      one: 'Falta cerca de 1 dia.',
      zero: 'Sua menstruação pode começar hoje.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Sua menstruação pode estar um pouco atrasada — $n dias após a estimativa.',
      one: 'Sua menstruação pode estar um pouco atrasada — 1 dia após a estimativa.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Você está no dia $n do seu período.';
  }

  @override
  String get rNoData =>
      'Ainda não tenho informações suficientes. Registre seu período quando ele vier e começarei a fazer estimativas.';

  @override
  String get rPaused => 'As previsões estão pausadas no momento.';

  @override
  String get rDiscreet => 'Mostrei na tela.';

  @override
  String rLoggedSymptom(String what) {
    return 'Anotado: $what hoje. Espero que você se sinta melhor logo.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Registrado que você está se sentindo $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Ok, fluxo $what registrado para hoje.';
  }

  @override
  String get rLoggedSpotting => 'Spotting registrado.';

  @override
  String get rAskTime => 'A que horas gostaria de receber o lembrete?';

  @override
  String get rAskDays => 'Quantos dias antes do seu período devo te avisar?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Seu lembrete está definido para $time, $n dias antes do seu período esperado.',
      one:
          'Seu lembrete está definido para $time, 1 dia antes do seu período esperado.',
      zero:
          'Seu lembrete está definido para $time, no dia do seu período esperado.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'Abrindo $screen.';
  }

  @override
  String get rPrivateOn =>
      'O modo privado está ativado. Notificações e lembretes por voz não mencionarão seu ciclo.';

  @override
  String get rUndone => 'Pronto — eu desfiz isso.';

  @override
  String get rNothingToUndo => 'Não há nada para desfazer.';

  @override
  String get rCancelled => 'Ok, cancelado.';

  @override
  String get rSaved => 'Salvo.';

  @override
  String get rHelp =>
      'Você pode registrar seu período, perguntar quando ele virá, registrar como se sente, definir lembretes ou abrir qualquer tela. Tente \"Estou com dor de cabeça\" ou \"Mostrar meu calendário\".';

  @override
  String get rReportIntro => 'Aqui está o seu resumo.';

  @override
  String get rChangeSound =>
      'Aqui estão os sons de lembrete. Toque em um para ouvi-lo.';

  @override
  String get remindersTitle => 'Lembretes';

  @override
  String get remindersEmpty => 'Lembretes suaves, apenas quando você quiser.';

  @override
  String get newReminder => 'Novo lembrete';

  @override
  String get editReminder => 'Editar lembrete';

  @override
  String get reminderType => 'Para quê?';

  @override
  String get kindUpcoming => 'Antes da minha menstruação';

  @override
  String get kindStart => 'Dia esperado do período';

  @override
  String get kindEndCheckin => 'Fim da menstruação';

  @override
  String get kindDailyLog => 'Registro diário';

  @override
  String get kindHydration => 'Beber água';

  @override
  String get kindMedication => 'Medicamento';

  @override
  String get kindWellness => 'Um momento para mim';

  @override
  String get kindCustom => 'Personalizado';

  @override
  String get kindFertile => 'Janela fértil (estimativa)';

  @override
  String get whenLabel => 'Quando?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias antes',
      one: '1 dia antes',
      zero: 'Na data prevista',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Todos os dias';

  @override
  String get onDate => 'Em uma data';

  @override
  String get timeLabel => 'Hora';

  @override
  String get deliveryLabel => 'Como você quer receber?';

  @override
  String get soundLabel => 'Som';

  @override
  String get labelLabel => 'Nome (opcional)';

  @override
  String get medicationHint => 'ex. comprimido de ferro';

  @override
  String get reminderSaved => 'Lembrete salvo';

  @override
  String get reminderDeleted => 'Lembrete excluído';

  @override
  String get deleteReminderQ => 'Excluir este lembrete?';

  @override
  String get notifPermissionDenied =>
      'As notificações estão desativadas para o BloomCycle, por isso os lembretes não podem aparecer. Você pode ativá-las nas configurações do seu telefone.';

  @override
  String get openPhoneSettings => 'Abrir configurações do telefone';

  @override
  String get notificationHistory => 'Histórico de notificações';

  @override
  String get historyEmpty => 'Os lembretes que você recebeu aparecerão aqui.';

  @override
  String get histDelivered => 'Entregue';

  @override
  String get histOpened => 'Aberto';

  @override
  String get histSnoozed => 'Adiado';

  @override
  String get histDismissed => 'Descartado';

  @override
  String get diagnostics => 'Lembrete de revisão';

  @override
  String get diagNotifications => 'Notificações permitidas';

  @override
  String get diagExact => 'Horário exato (Alarmes e lembretes)';

  @override
  String get diagExactHint =>
      'Sem isso, o Android pode entregar os lembretes com alguns minutos de atraso para economizar bateria.';

  @override
  String get diagPending => 'Lembretes agendados';

  @override
  String get diagTimezone => 'Fuso horário';

  @override
  String get diagBattery =>
      'Se os lembretes chegarem atrasados, defina o uso de bateria do BloomCycle como \"Sem restrições\" nas configurações do seu telefone.';

  @override
  String get diagIosFocus =>
      'No iPhone, os modos Foco e Silencioso podem ocultar ou silenciar os lembretes. Você pode permitir o BloomCycle nas configurações de Foco.';

  @override
  String get sendTest => 'Enviar lembrete de teste';

  @override
  String get testSent => 'Teste de lembrete enviado';

  @override
  String get allow => 'Permitir';

  @override
  String get on => 'Ativado';

  @override
  String get off => 'Desativado';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get quietHours => 'Horário de silêncio';

  @override
  String get quietHoursHint =>
      'Os lembretes que caírem em horários de silêncio chegarão quando eles terminarem.';

  @override
  String get from => 'De';

  @override
  String get to => 'Até';

  @override
  String get snooze => 'Soneca 1 hora';

  @override
  String get dismiss => 'Descartar';

  @override
  String get soundsTitle => 'Som do lembrete';

  @override
  String get sndGentleBell => 'Sino suave';

  @override
  String get sndFlowerChime => 'Sino de flor';

  @override
  String get sndMorningBirds => 'Pássaros da manhã';

  @override
  String get sndSoftPiano => 'Piano suave';

  @override
  String get sndWaterDrops => 'Gotas de água';

  @override
  String get sndRain => 'Chuva';

  @override
  String get sndOceanWaves => 'Ondas do mar';

  @override
  String get sndBambooChime => 'Sino de bambu';

  @override
  String get sndGardenBreeze => 'Brisa do Jardim';

  @override
  String get sndCalmMelody => 'Melodia calma';

  @override
  String get sndStandardAlert => 'Alerta padrão';

  @override
  String get preview => 'Reproduzir';

  @override
  String get nDiscreet => 'Um pequeno lembrete para você.';

  @override
  String get nVoiceDiscreet => 'Oi, você tem um lembrete do BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sua próxima menstruação é esperada em $n dias.',
      one: 'Sua próxima menstruação é esperada amanhã.',
      zero: 'Sua menstruação pode começar hoje.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => 'Sua menstruação terminou? Toque para atualizar.';

  @override
  String get nDailyLog => 'Como você está se sentindo hoje?';

  @override
  String get nHydration => 'Hora de um copo de água 💧';

  @override
  String get nWellness => 'Reserve um momento para você.';

  @override
  String get nFertileExplicit =>
      'Sua janela fértil estimada começará em breve.';

  @override
  String get nTestBody => 'É assim que seus lembretes aparecerão.';

  @override
  String channelName(String sound) {
    return '$sound lembretes';
  }

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get secCycle => 'Seu ciclo';

  @override
  String get secReminders => 'Lembretes';

  @override
  String get secVoice => 'Voz';

  @override
  String get secLook => 'Aparência e estilo';

  @override
  String get secPrivacy => 'Privacidade e dados';

  @override
  String get secLearn => 'Aprender';

  @override
  String get secAbout => 'Sobre';

  @override
  String get cycleSettings => 'Configurações do ciclo';

  @override
  String get nickname => 'Como devemos chamar você?';

  @override
  String get nicknameHint => 'Opcional';

  @override
  String get usualPeriodLength => 'Duração habitual da menstruação';

  @override
  String get usualCycleLength => 'Duração habitual do ciclo';

  @override
  String get pausePredictions => 'Pausar previsões';

  @override
  String get pausePredictionsHint =>
      'Para gravidez, após o parto, mudanças hormonais ou qualquer momento em que você prefira não ver estimativas.';

  @override
  String get pauseReason => 'Motivo (opcional, privado)';

  @override
  String get reasonPregnancy => 'Gravidez';

  @override
  String get reasonPostpartum => 'Após o parto';

  @override
  String get reasonHormonal => 'Alterações hormonais';

  @override
  String get reasonOther => 'Outra coisa';

  @override
  String get showPhases => 'Mostrar fases do ciclo';

  @override
  String get fertileWindow => 'Mostrar estimativas da janela fértil';

  @override
  String get fertileWindowHint =>
      'Desativado por padrão. As estimativas do calendário não são confiáveis para contracepção e não confirmam a ovulação.';

  @override
  String get fertileConsentTitle => 'Sobre estimativas de fertilidade';

  @override
  String get fertileConsentBody =>
      'Estas são estimativas baseadas no calendário de seus ciclos passados. Elas podem errar por vários dias e não devem ser usadas como método contraceptivo ou para confirmar a ovulação.';

  @override
  String get iUnderstand => 'Eu entendo';

  @override
  String get voiceSettings => 'Configurações de voz';

  @override
  String get voiceFeedback => 'Respostas faladas';

  @override
  String get voiceSpeed => 'Velocidade da fala';

  @override
  String get voiceSlow => 'Mais lento';

  @override
  String get voiceFast => 'Mais rápido';

  @override
  String get voicePick => 'Voz';

  @override
  String get voiceDefault => 'Padrão do telefone';

  @override
  String get voiceTest =>
      'Oi! Eu sou a BloomCycle. Como você está se sentindo hoje?';

  @override
  String get voiceOnDeviceOnly => 'Usar apenas voz no dispositivo';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Se o seu telefone não conseguir reconhecer a voz offline, a voz será desativada em vez de usar um serviço online.';

  @override
  String get voiceLangNote =>
      'A voz funciona no idioma do aplicativo quando seu telefone suportar.';

  @override
  String get appearance => 'Aparência';

  @override
  String get theme => 'Tema';

  @override
  String get thCherry => 'Flor de cerejeira';

  @override
  String get thLavender => 'Sonho de lavanda';

  @override
  String get thPeach => 'Flor de pêssego';

  @override
  String get thMint => 'Jardim de menta';

  @override
  String get thOcean => 'Brisa do mar';

  @override
  String get thCream => 'Creme minimalista';

  @override
  String get thMidnight => 'Flor da meia-noite';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get modeSystem => 'Corresponder ao telefone';

  @override
  String get modeLight => 'Leve';

  @override
  String get modeDark => 'Escuro';

  @override
  String get highContrast => 'Alto contraste';

  @override
  String get reduceMotion => 'Reduzir movimento';

  @override
  String get handedness => 'Lado do botão do mic';

  @override
  String get rightHand => 'Direita';

  @override
  String get leftHand => 'Esquerda';

  @override
  String get textSizeNote =>
      'O texto segue a configuração de tamanho de fonte do seu telefone.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Corresponder ao telefone';

  @override
  String get translationNote =>
      'Traduções que não sejam em inglês estão aguardando revisão profissional.';

  @override
  String get privacySecurity => 'Privacidade e segurança';

  @override
  String get privateMode => 'Lembretes privados';

  @override
  String get privateModeHint =>
      'As notificações dizem \"Um pequeno lembrete para você\" e nunca mencionam seu ciclo.';

  @override
  String get explicitConsentTitle =>
      'Mostrar detalhes do ciclo nas notificações?';

  @override
  String get explicitConsentBody =>
      'Qualquer pessoa que veja sua tela de bloqueio poderá ler mensagens como \"Seu próximo período é esperado em três dias\".';

  @override
  String get speakSensitive => 'Ler detalhes do ciclo em voz alta';

  @override
  String get speakSensitiveHint =>
      'Quando desligado, o BloomCycle mostra os detalhes do ciclo na tela, mas não os diz em voz alta.';

  @override
  String get speakConsentTitle => 'Falar os detalhes do ciclo em voz alta?';

  @override
  String get speakConsentBody =>
      'Pessoas próximas a você podem ouvir coisas como \"Seu próximo período deve começar em três dias\".';

  @override
  String get appLock => 'Bloqueio de app';

  @override
  String get lockNone => 'Desativado';

  @override
  String get lockBiometric => 'Digital / rosto';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'Bloquear após';

  @override
  String get immediately => 'Imediatamente';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => 'Ocultar visualização do app em apps recentes';

  @override
  String get biometricUnavailable =>
      'Impressão digital ou desbloqueio facial não configurados neste telefone.';

  @override
  String get setPin => 'Defina um PIN de 4 a 6 dígitos';

  @override
  String get confirmPin => 'Digite novamente';

  @override
  String get pinMismatch => 'Os PINs não coincidem. Tente novamente.';

  @override
  String get enterPin => 'Digite seu PIN';

  @override
  String get wrongPin => 'O PIN não está correto.';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockReason => 'Desbloquear BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle está bloqueado';

  @override
  String get forgotPin => 'Esqueceu seu PIN?';

  @override
  String get forgotPinBody =>
      'Para sua privacidade, um PIN esquecido não pode ser recuperado. Você pode apagar os dados do BloomCycle neste telefone e começar do zero.';

  @override
  String get eraseAndReset => 'Apagar e começar de novo';

  @override
  String get consentHistory => 'Suas escolhas';

  @override
  String get consentGranted => 'Permitido';

  @override
  String get consentWithdrawn => 'Desativado';

  @override
  String get conSpoken => 'Detalhes do ciclo por voz';

  @override
  String get conExplicit => 'Notificações detalhadas';

  @override
  String get conFertility => 'Estimativas de fertilidade';

  @override
  String get conExport => 'Exportação compartilhada';

  @override
  String get voiceProcessing => 'Processamento de voz';

  @override
  String get dataStaysHere =>
      'Seus registros estão criptografados e armazenados apenas neste telefone. O BloomCycle não possui conta, anúncios, análises ou servidores que armazenem seus dados.';

  @override
  String get yourData => 'Seus dados';

  @override
  String get exportTitle => 'Exportar e relatórios';

  @override
  String get exportFormat => 'Formato';

  @override
  String get fmtPdf => 'Relatório PDF';

  @override
  String get fmtCsv => 'Planilha (CSV)';

  @override
  String get fmtJson => 'Arquivo de backup (JSON)';

  @override
  String get exportRange => 'Intervalo de datas';

  @override
  String get rangeEverything => 'Tudo';

  @override
  String get exportInclude => 'Incluir';

  @override
  String get incPeriods => 'Histórico menstrual';

  @override
  String get incCycles => 'Duração do ciclo e do período';

  @override
  String get incFlow => 'Fluxo';

  @override
  String get incSymptoms => 'Sintomas e humor';

  @override
  String get incNotes => 'Notas privadas';

  @override
  String get exportButton => 'Criar e compartilhar';

  @override
  String get exportConfirmTitle => 'Compartilhar este relatório?';

  @override
  String get exportConfirmBody =>
      'Contém seus registros pessoais de saúde. Só irá para onde você escolher na próxima etapa.';

  @override
  String get reportTitle => 'Relatório de saúde BloomCycle';

  @override
  String get reportDisclaimer =>
      'Observações e estimativas registradas pelo usuário. Não é um diagnóstico médico.';

  @override
  String reportGenerated(String date) {
    return 'Criado em $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Cobre $from – $to';
  }

  @override
  String get colStart => 'Começar';

  @override
  String get colEnd => 'Terminar';

  @override
  String get colDays => 'Dias de menstruação';

  @override
  String get colCycle => 'Duração do ciclo';

  @override
  String get colFlow => 'Fluxo mais intenso';

  @override
  String get backupRestore => 'Backup e restauração';

  @override
  String get backupHint =>
      'Crie um backup criptografado que você possa guardar em um lugar seguro, como seu próprio drive na nuvem.';

  @override
  String get backupPassphrase => 'Senha de backup';

  @override
  String get backupPassphraseHint =>
      'Pelo menos 8 caracteres. Você precisará dela para restaurar — ela não pode ser recuperada.';

  @override
  String get createBackup => 'Criar backup criptografado';

  @override
  String get restoreBackup => 'Restaurar de um backup';

  @override
  String get restoreConfirmTitle => 'Restaurar este backup?';

  @override
  String get restoreConfirmBody =>
      'Isso substituirá os registros deste telefone pelos da cópia de segurança.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n períodos restaurados',
      one: '1 período restaurado',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'Não foi possível restaurar o arquivo. Verifique a senha e se é um backup do BloomCycle.';

  @override
  String get passwordTooShort => 'Use pelo menos 8 caracteres.';

  @override
  String get deleteAll => 'Excluir todos os meus dados';

  @override
  String get deleteAllHint =>
      'Apaga todos os registros, lembretes e configurações deste telefone.';

  @override
  String get deleteAllTitle => 'Excluir tudo?';

  @override
  String get deleteAllBody =>
      'Todos os períodos, registros, notas, lembretes e configurações serão apagados deste telefone. Isso não pode ser desfeito. Os backups salvos em outros locais não são afetados.';

  @override
  String get deleteAllType => 'Digite DELETE para confirmar';

  @override
  String get deleteAllDone => 'Tudo foi apagado.';

  @override
  String get learnTitle => 'Aprender';

  @override
  String get reviewPending =>
      'Conteúdo educativo — aguardando revisão médica. Não é aconselhamento médico.';

  @override
  String get seeDoctorTitle => 'Quando consultar um médico';

  @override
  String get help => 'Ajuda e suporte';

  @override
  String get helpBody =>
      'O BloomCycle funciona offline. Se os lembretes não chegarem, abra a verificação de lembretes. Para qualquer outra coisa, escreva para support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get terms => 'Termos de uso';

  @override
  String get medicalDisclaimer => 'Aviso médico';

  @override
  String version(String v) {
    return 'Versão $v';
  }

  @override
  String get shortcutLog => 'Registrar período';

  @override
  String get shortcutAsk => 'Perguntar ao BloomCycle';

  @override
  String get errorGeneric => 'Algo deu errado. Tente novamente.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Centro';
}
