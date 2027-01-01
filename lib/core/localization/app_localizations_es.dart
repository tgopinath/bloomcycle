// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class LEs extends L {
  LEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Florece a tu propio ritmo.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Bienvenido a BloomCycle';

  @override
  String get onbWelcomeBody => 'Un poco de cuidado para cada una de tus fases.';

  @override
  String get onbWelcomePrivacy =>
      'No se necesita cuenta. Todo se queda en este teléfono.';

  @override
  String get onbStart => 'Empecemos';

  @override
  String get onbLastTitle => '¿Cuándo comenzó tu último periodo?';

  @override
  String get onbLastHint => 'Toca un día. Una estimación aproximada está bien.';

  @override
  String get onbLastDontRemember => 'No recuerdo';

  @override
  String get onbLengthTitle => '¿Cuánto dura tu periodo normalmente?';

  @override
  String get onbCycleTitle =>
      '¿Cuántos días pasan usualmente entre tus periodos?';

  @override
  String get onbCycleHint =>
      'Cuenta desde el primer día de un periodo hasta el primer día del siguiente.';

  @override
  String get notSure => 'No estoy seguro';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => '¿Cómo te gustaría que te avisemos?';

  @override
  String get onbRemindHint => 'Puedes cambiar esto en cualquier momento.';

  @override
  String get styleSound => 'Sonido';

  @override
  String get styleVoice => 'Voz';

  @override
  String get styleVibration => ' vibración';

  @override
  String get styleSilent => 'Notificación silenciosa';

  @override
  String get onbReadyTitle => '¡Estás lista para florecer!';

  @override
  String get onbReadyBody =>
      'Registra lo que quieras, cuando quieras. Tus estimaciones mejorarán con el tiempo.';

  @override
  String get onbOpen => 'Abrir BloomCycle';

  @override
  String get next => 'Siguiente';

  @override
  String get skip => 'Omitir';

  @override
  String get back => 'Volver';

  @override
  String get done => 'Listo';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get undo => 'Deshacer';

  @override
  String get close => 'Cerrar';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get learnMore => 'Más información';

  @override
  String get navToday => 'Hoy';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navInsights => 'Información';

  @override
  String get navSettings => 'Configuración';

  @override
  String get askBloom => 'Solo pregunta a BloomCycle';

  @override
  String get voiceButtonLabel => 'Asistente de voz';

  @override
  String get goodMorning => 'Buenos días';

  @override
  String get goodAfternoon => 'Buenas tardes';

  @override
  String get goodEvening => 'Buenas noches';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'Es el día $n de tu periodo.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Día $n del ciclo';
  }

  @override
  String get takeItEasy => 'Tómate el día a tu propio ritmo.';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get nextExpectedIn => 'Tu próximo periodo se espera en';

  @override
  String get nextWindow => 'Tu próximo periodo puede comenzar entre';

  @override
  String nextAround(String date) {
    return 'Alrededor de $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Tu periodo puede comenzar en cualquier momento';

  @override
  String get maybeLate => 'Tu periodo puede retrasarse un poco';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días después de la estimación',
      one: '1 día después de la estimación',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Los ciclos cambian por muchas razones: estrés, viajes, sueño. Si estás preocupada, un médico puede ayudarte.';

  @override
  String onPeriodTitle(int n) {
    return 'Día $n de la regla';
  }

  @override
  String get logEndHint => 'Toca \"Periodo terminado\" cuando termine.';

  @override
  String get noDataTitle => 'Empecemos con tu ritmo';

  @override
  String get noDataBody =>
      'Registra tu periodo cuando llegue y BloomCycle empezará a aprender.';

  @override
  String get pausedTitle => 'Predicciones pausadas';

  @override
  String get pausedBody =>
      'Aún puedes registrar cualquier cosa. Vuelve a activar las predicciones en Ajustes.';

  @override
  String get learningNote =>
      'Todavía estamos aprendiendo tu ritmo. Tus estimaciones pueden cambiar a medida que registres más periodos.';

  @override
  String get estimateNote =>
      'Estimación basada en tus periodos registrados; no es una garantía.';

  @override
  String get irregularNote =>
      'Tus ciclos varían, por lo que este rango es más amplio.';

  @override
  String get logPeriod => 'Registrar periodo';

  @override
  String get periodEnded => 'Periodo terminado';

  @override
  String get phaseMenstrual => 'Periodo';

  @override
  String get phaseFollicular => 'Folicular';

  @override
  String get phaseOvulation => 'Ovulación (estimada)';

  @override
  String get phaseLuteal => 'Lútea';

  @override
  String get currentPhase => 'Fase actual';

  @override
  String get avgCycleShort => 'Ciclo promedio';

  @override
  String get howFeeling => '¿Cómo te sientes hoy?';

  @override
  String get logMore => 'Más';

  @override
  String get upcomingReminder => 'Próximo recordatorio';

  @override
  String get noReminders => 'Sin recordatorios';

  @override
  String get addReminder => 'Agregar recordatorio';

  @override
  String get water => 'Agua';

  @override
  String get sleep => 'Sueño';

  @override
  String get energy => 'Energía';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n vasos',
      one: '1 vaso',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Toca para registrar';

  @override
  String get energyLow => 'Bajo';

  @override
  String get energyOk => 'Normal';

  @override
  String get energyHigh => 'Alto';

  @override
  String get logPeriodTitle => 'Registra tu periodo';

  @override
  String get periodStartedOn => 'Empezó el';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get pickDate => 'Elige una fecha';

  @override
  String get flow => 'Flujo';

  @override
  String get flowLight => 'Ligero';

  @override
  String get flowMedium => 'Moderado';

  @override
  String get flowHeavy => 'Pesado';

  @override
  String get flowVeryHeavy => 'Muy pesado';

  @override
  String get spotting => 'Manchado';

  @override
  String get spottingHint =>
      'El manchado ligero se registra por separado de tu periodo.';

  @override
  String get periodLogged => 'Período registrado. Cuídate mucho hoy.';

  @override
  String get periodEndedSaved => 'Fin del periodo guardado.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Ya registraste un periodo que comenzó el $date.';
  }

  @override
  String get dateInFuture => 'No se pueden registrar periodos en el futuro.';

  @override
  String get heavyCare =>
      'El sangrado muy abundante (empapar una toalla o tampón cada hora) o sentirse mareada es un motivo para ver a un médico pronto.';

  @override
  String get feelingsTitle => '¿Cómo estás hoy?';

  @override
  String get mood => 'Estado de ánimo';

  @override
  String get symptoms => 'Síntomas';

  @override
  String get lifestyle => 'Estilo de vida';

  @override
  String get notes => 'Nota privada';

  @override
  String get notesHint => 'Solo tú puedes ver esto.';

  @override
  String get severity => '¿Qué tan fuerte?';

  @override
  String get mild => 'Leve';

  @override
  String get moderate => 'Moderado';

  @override
  String get severe => 'Severo';

  @override
  String get addCustomSymptom => 'Agregar el tuyo';

  @override
  String get customSymptomHint => 'p. ej. Dolor de piernas';

  @override
  String get saved => 'Guardado';

  @override
  String get severePainCare =>
      'El dolor severo que te impide realizar tus actividades diarias vale la pena consultarlo con un médico.';

  @override
  String get exercise => 'Ejercicio';

  @override
  String get appetite => 'Apetito';

  @override
  String get cravings => 'Antojos';

  @override
  String minutes(int n) {
    return '$n min';
  }

  @override
  String get moodHappy => 'Feliz';

  @override
  String get moodCalm => 'Calma';

  @override
  String get moodEnergetic => 'Enérgico';

  @override
  String get moodEmotional => 'Emocional';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodIrritated => 'Irritado';

  @override
  String get moodStressed => 'Estresado';

  @override
  String get moodTired => 'Cansado';

  @override
  String get symCramps => 'Cólicos';

  @override
  String get symHeadache => 'Dolor de cabeza';

  @override
  String get symBackPain => 'Dolor de espalda';

  @override
  String get symBloating => 'Hinchazón';

  @override
  String get symAcne => 'Acné';

  @override
  String get symFatigue => 'Fatiga';

  @override
  String get symNausea => 'Náuseas';

  @override
  String get symBreastTenderness => 'Sensibilidad mamaria';

  @override
  String get symDizziness => 'Mareo';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get jumpToday => 'Hoy';

  @override
  String get prevMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Próximo mes';

  @override
  String get legendRecorded => 'Periodo';

  @override
  String get legendPredicted => 'Estimación';

  @override
  String get legendSpotting => 'Manchado';

  @override
  String get legendSymptoms => 'Registrado';

  @override
  String get legendReminder => 'Recordatorio';

  @override
  String get legendFertile => 'Fértil (estimación)';

  @override
  String get daySummaryEmpty => 'No hay registros para este día.';

  @override
  String get logThisDay => 'Registrar sentimientos';

  @override
  String get startPeriodHere => 'Periodo comenzó este día';

  @override
  String get endPeriodHere => 'Periodo terminó este día';

  @override
  String get predictedDay => 'Día estimado de la regla';

  @override
  String get fertileDay => 'Día fértil estimado — no apto para anticoncepción';

  @override
  String get cellRecorded => 'periodo';

  @override
  String get cellPredicted => 'periodo estimado';

  @override
  String get cellSpotting => 'manchado';

  @override
  String get cellLogged => 'tiene notas';

  @override
  String get cellToday => 'hoy';

  @override
  String get insightsTitle => 'Información';

  @override
  String get range3 => '3 meses';

  @override
  String get range6 => '6 meses';

  @override
  String get range12 => '1 año';

  @override
  String get rangeAll => 'Todo';

  @override
  String get avgCycle => 'Ciclo promedio';

  @override
  String get avgPeriod => 'Periodo promedio';

  @override
  String get variability => 'Variación';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n días',
      one: '± 1 día',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Tu ciclo promedio dura $n días.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Tus periodos suelen durar alrededor de $n días.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Registraste $symptom durante $k de tus últimos $n periodos.';
  }

  @override
  String insightVaries(int n) {
    return 'La duración de tu ciclo ha variado hasta $n días.';
  }

  @override
  String get insightUnusual =>
      'Tus ciclos recientes están fuera del rango habitual de 21–45 días. Esto puede ser normal para ti; si continúa ocurriendo, vale la pena mencionarlo a un médico.';

  @override
  String get insightsEmpty =>
      'Registra dos periodos para ver tus primeros análisis de ciclo.';

  @override
  String get recentCycles => 'Ciclos recientes';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Ciclo iniciado el $date: $n días';
  }

  @override
  String get currentCycle => 'Ahora';

  @override
  String get commonSymptoms => 'Síntomas comunes';

  @override
  String get moodPatterns => 'Estados de ánimo';

  @override
  String get energyPatterns => 'Energía';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n veces',
      one: 'una vez',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Escuchar';

  @override
  String get cycleHistory => 'Historial del ciclo';

  @override
  String get notDiagnosis =>
      'Estos son patrones basados en lo que registraste, no conclusiones médicas.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días de periodo',
      one: '1 día de periodo',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'En curso';

  @override
  String get deletePeriodQ => '¿Eliminar este periodo?';

  @override
  String get deletePeriodBody =>
      'Esto eliminará el registro y actualizará tus estimaciones.';

  @override
  String get periodDeleted => 'Periodo eliminado';

  @override
  String get editPeriod => 'Editar periodo';

  @override
  String get startDate => 'Empezar';

  @override
  String get endDate => 'Terminar';

  @override
  String get noEndYet => 'Aún no ha terminado';

  @override
  String get healthReport => 'Informe de salud';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Escuchando…';

  @override
  String get voiceTapToSpeak => 'Toca la flor y habla';

  @override
  String get voiceThinking => 'Un momento…';

  @override
  String get voiceTypeInstead => 'Escribir en su lugar';

  @override
  String get voiceTypeHint => 'p. ej. Mi periodo empezó hoy';

  @override
  String get voiceStop => 'Detener';

  @override
  String get voiceRepeat => 'Repetir';

  @override
  String get voiceStopSpeaking => 'Dejar de hablar';

  @override
  String get voiceUnavailable =>
      'La voz no está disponible en este dispositivo en este momento. Puedes escribir en su lugar.';

  @override
  String get voiceMicDenied =>
      'El acceso al micrófono está desactivado. Puedes escribir en su lugar o permitir el micrófono en los ajustes de tu teléfono.';

  @override
  String get voiceOnDevice => 'El habla se procesa en este teléfono.';

  @override
  String get voiceProvider =>
      'El habla es procesada por el servicio de voz de tu teléfono (Google o Apple) y puede usar internet. BloomCycle nunca almacena audio ni lo que dijiste.';

  @override
  String get voiceExamples => 'Prueba a decir';

  @override
  String get voiceEx1 => 'Mi periodo empezó hoy';

  @override
  String get voiceEx2 => '¿Cuándo es mi próximo período?';

  @override
  String get voiceEx3 => 'Tengo cólicos';

  @override
  String get voiceEx4 => 'Recordarme dos días antes';

  @override
  String get rNotUnderstood =>
      'Lo siento, no te entendí. Puedes decir cosas como \"Mi periodo empezó hoy\" o \"¿Cuándo es mi próximo periodo?\"';

  @override
  String rPeriodStarted(String when) {
    return 'Entendido. He registrado que tu periodo comenzó el $when. Cuídate.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Bien, he anotado que tu periodo terminó el $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'No pude encontrar un periodo en curso. ¿Te gustaría registrar uno primero?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Se estima que tu próximo periodo comenzará en $n días, alrededor de las $date.',
      one:
          'Se estima que tu próximo periodo comenzará en 1 día, alrededor de las $date.',
      zero:
          'Se estima que tu próximo periodo comenzará hoy, alrededor de las $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Tu próximo periodo puede comenzar entre $from y $to. Todavía estoy aprendiendo tu ritmo.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Quedan aproximadamente $n días.',
      one: 'Queda aproximadamente 1 día.',
      zero: 'Tu periodo puede empezar hoy.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Tu periodo puede estar un poco retrasado: $n días después de la estimación.',
      one: 'Tu periodo puede estar un poco retrasado: 1 día después de la estimación.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Estás en el día $n de tu periodo.';
  }

  @override
  String get rNoData =>
      'Aún no tengo suficiente información. Registra tu periodo cuando llegue y empezaré a hacer estimaciones.';

  @override
  String get rPaused => 'Las predicciones están pausadas en este momento.';

  @override
  String get rDiscreet => 'Lo he mostrado en pantalla.';

  @override
  String rLoggedSymptom(String what) {
    return 'Anotado: $what hoy. Espero que te sientas mejor pronto.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Registrado que te sientes $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Vale, $what registrado para hoy.';
  }

  @override
  String get rLoggedSpotting => 'Manchado registrado.';

  @override
  String get rAskTime => '¿A qué hora te gustaría recibir el recordatorio?';

  @override
  String get rAskDays =>
      '¿Cuántos días antes de tu periodo debería recordártelo?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Tu recordatorio está configurado para el $time, $n días antes de tu periodo esperado.',
      one:
          'Tu recordatorio está configurado para el $time, 1 día antes de tu periodo esperado.',
      zero:
          'Tu recordatorio está configurado para el $time, el día de tu periodo esperado.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'Abriendo $screen.';
  }

  @override
  String get rPrivateOn =>
      'El modo privado está activado. Las notificaciones y recordatorios por voz no mencionarán tu ciclo.';

  @override
  String get rUndone => 'Listo — lo he deshecho.';

  @override
  String get rNothingToUndo => 'No hay nada que deshacer.';

  @override
  String get rCancelled => 'Vale, cancelado.';

  @override
  String get rSaved => 'Guardado.';

  @override
  String get rHelp =>
      'Puedes registrar tu periodo, preguntar cuándo te toca, registrar cómo te sientes, configurar recordatorios o abrir cualquier pantalla. Prueba con \"Tengo dolor de cabeza\" o \"Mostrar mi calendario\".';

  @override
  String get rReportIntro => 'Aquí tienes tu resumen.';

  @override
  String get rChangeSound =>
      'Estos son los sonidos de recordatorio. Toca uno para escucharlo.';

  @override
  String get remindersTitle => 'Recordatorios';

  @override
  String get remindersEmpty => 'Recordatorios suaves, solo cuando los quieras.';

  @override
  String get newReminder => 'Nuevo recordatorio';

  @override
  String get editReminder => 'Editar recordatorio';

  @override
  String get reminderType => '¿Para qué?';

  @override
  String get kindUpcoming => 'Antes de mi periodo';

  @override
  String get kindStart => 'Día esperado del periodo';

  @override
  String get kindEndCheckin => 'Fin del periodo';

  @override
  String get kindDailyLog => 'Registro diario';

  @override
  String get kindHydration => 'Beber agua';

  @override
  String get kindMedication => 'Medicamento';

  @override
  String get kindWellness => 'Un momento para mí';

  @override
  String get kindCustom => 'Personalizado';

  @override
  String get kindFertile => 'Ventana fértil (estimación)';

  @override
  String get whenLabel => '¿Cuándo?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días antes',
      one: '1 día antes',
      zero: 'En la fecha prevista',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Cada día';

  @override
  String get onDate => 'En una fecha';

  @override
  String get timeLabel => 'Hora';

  @override
  String get deliveryLabel => '¿Cómo quieres recibirlo?';

  @override
  String get soundLabel => 'Sonido';

  @override
  String get labelLabel => 'Nombre (opcional)';

  @override
  String get medicationHint => 'p. ej. Tabletas de hierro';

  @override
  String get reminderSaved => 'Recordatorio guardado';

  @override
  String get reminderDeleted => 'Recordatorio eliminado';

  @override
  String get deleteReminderQ => '¿Eliminar este recordatorio?';

  @override
  String get notifPermissionDenied =>
      'Las notificaciones están desactivadas para BloomCycle, por lo que no pueden aparecer los recordatorios. Puedes activarlas en los ajustes de tu teléfono.';

  @override
  String get openPhoneSettings => 'Abrir ajustes del teléfono';

  @override
  String get notificationHistory => 'Historial de notificaciones';

  @override
  String get historyEmpty =>
      'Los recordatorios que hayas recibido aparecerán aquí.';

  @override
  String get histDelivered => 'Entregado';

  @override
  String get histOpened => 'Abierto';

  @override
  String get histSnoozed => 'Pospuesto';

  @override
  String get histDismissed => 'Descartado';

  @override
  String get diagnostics => 'Recordatorio de revisión';

  @override
  String get diagNotifications => 'Notificaciones permitidas';

  @override
  String get diagExact => 'Momento exacto (Alarmas y recordatorios)';

  @override
  String get diagExactHint =>
      'Sin esto, Android puede entregar los recordatorios unos minutos tarde para ahorrar batería.';

  @override
  String get diagPending => 'Recordatorios programados';

  @override
  String get diagTimezone => 'Zona horaria';

  @override
  String get diagBattery =>
      'Si los recordatorios llegan tarde, establece el uso de batería de BloomCycle en \"Sin restricciones\" en los ajustes de tu teléfono.';

  @override
  String get diagIosFocus =>
      'En iPhone, los modos Enfoque y Silencio pueden ocultar o silenciar los recordatorios. Puedes permitir BloomCycle en los ajustes de Enfoque.';

  @override
  String get sendTest => 'Enviar recordatorio de prueba';

  @override
  String get testSent => 'Prueba de recordatorio enviada';

  @override
  String get allow => 'Permitir';

  @override
  String get on => 'Activado';

  @override
  String get off => 'Desactivado';

  @override
  String get unknown => 'Desconocido';

  @override
  String get quietHours => 'Horas de silencio';

  @override
  String get quietHoursHint =>
      'Los recordatorios que caigan en horas de silencio llegarán cuando estas terminen.';

  @override
  String get from => 'Desde';

  @override
  String get to => 'Hasta';

  @override
  String get snooze => 'Posponer 1 hora';

  @override
  String get dismiss => 'Descartar';

  @override
  String get soundsTitle => 'Sonido de recordatorio';

  @override
  String get sndGentleBell => 'Campana suave';

  @override
  String get sndFlowerChime => 'Campanilla de flores';

  @override
  String get sndMorningBirds => 'Pájaros de la mañana';

  @override
  String get sndSoftPiano => 'Piano suave';

  @override
  String get sndWaterDrops => 'Gotas de agua';

  @override
  String get sndRain => 'Lluvia';

  @override
  String get sndOceanWaves => 'Olas del mar';

  @override
  String get sndBambooChime => 'Campanilla de bambú';

  @override
  String get sndGardenBreeze => 'Brisa de jardín';

  @override
  String get sndCalmMelody => 'Melodía tranquila';

  @override
  String get sndStandardAlert => 'Alerta estándar';

  @override
  String get preview => 'Reproducir';

  @override
  String get nDiscreet => 'Un pequeño recordatorio para ti.';

  @override
  String get nVoiceDiscreet => 'Hola, tienes un recordatorio de BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se espera tu próximo periodo en $n días.',
      one: 'Se espera tu próximo periodo mañana.',
      zero: 'Tu periodo puede empezar hoy.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => '¿Terminó tu periodo? Toca para actualizar.';

  @override
  String get nDailyLog => '¿Cómo te sientes hoy?';

  @override
  String get nHydration => 'Hora de un vaso de agua 💧';

  @override
  String get nWellness => 'Tómate un momento para ti.';

  @override
  String get nFertileExplicit => 'Tu ventana fértil estimada comenzará pronto.';

  @override
  String get nTestBody => 'Así es como se verán tus recordatorios.';

  @override
  String channelName(String sound) {
    return '$sound recordatorios';
  }

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get secCycle => 'Tu ciclo';

  @override
  String get secReminders => 'Recordatorios';

  @override
  String get secVoice => 'Voz';

  @override
  String get secLook => 'Apariencia y estilo';

  @override
  String get secPrivacy => 'Privacidad y datos';

  @override
  String get secLearn => 'Aprender';

  @override
  String get secAbout => 'Acerca de';

  @override
  String get cycleSettings => 'Configuración del ciclo';

  @override
  String get nickname => '¿Cómo deberíamos llamarte?';

  @override
  String get nicknameHint => 'Opcional';

  @override
  String get usualPeriodLength => 'Duración habitual de la regla';

  @override
  String get usualCycleLength => 'Duración habitual del ciclo';

  @override
  String get pausePredictions => 'Pausar predicciones';

  @override
  String get pausePredictionsHint =>
      'Para embarazo, después del parto, cambios hormonales o cualquier momento en que prefieras no ver estimaciones.';

  @override
  String get pauseReason => 'Motivo (opcional, privado)';

  @override
  String get reasonPregnancy => 'Embarazo';

  @override
  String get reasonPostpartum => 'Después del parto';

  @override
  String get reasonHormonal => 'Cambios hormonales';

  @override
  String get reasonOther => 'Algo más';

  @override
  String get showPhases => 'Mostrar fases del ciclo';

  @override
  String get fertileWindow => 'Mostrar estimaciones de la ventana fértil';

  @override
  String get fertileWindowHint =>
      'Desactivado por defecto. Las estimaciones del calendario no son confiables para la anticoncepción y no confirman la ovulación.';

  @override
  String get fertileConsentTitle => 'Sobre las estimaciones de fertilidad';

  @override
  String get fertileConsentBody =>
      'Estas son estimaciones basadas en el calendario de tus ciclos pasados. Pueden variar por varios días y no deben usarse como método anticonceptivo ni para confirmar la ovulación.';

  @override
  String get iUnderstand => 'Entiendo';

  @override
  String get voiceSettings => 'Ajustes de voz';

  @override
  String get voiceFeedback => 'Respuestas habladas';

  @override
  String get voiceSpeed => 'Velocidad de voz';

  @override
  String get voiceSlow => 'Más lento';

  @override
  String get voiceFast => 'Más rápido';

  @override
  String get voicePick => 'Voz';

  @override
  String get voiceDefault => 'Predeterminado del teléfono';

  @override
  String get voiceTest => '¡Hola! Soy BloomCycle. ¿Cómo te sientes hoy?';

  @override
  String get voiceOnDeviceOnly => 'Usar solo voz en el dispositivo';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Si tu teléfono no puede reconocer la voz sin conexión, la voz se desactivará en lugar de usar un servicio en línea.';

  @override
  String get voiceLangNote =>
      'La voz funcionará en el idioma de la aplicación cuando tu teléfono lo permita.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get theme => 'Tema';

  @override
  String get thCherry => 'Flor de cerezo';

  @override
  String get thLavender => 'Sueño de lavanda';

  @override
  String get thPeach => 'Flor de durazno';

  @override
  String get thMint => 'Jardín de menta';

  @override
  String get thOcean => 'Brisa marina';

  @override
  String get thCream => 'Crema minimalista';

  @override
  String get thMidnight => 'Flor de medianoche';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get modeSystem => 'Coincidir con el teléfono';

  @override
  String get modeLight => 'Ligero';

  @override
  String get modeDark => 'Oscuro';

  @override
  String get highContrast => 'Alto contraste';

  @override
  String get reduceMotion => 'Reducir movimiento';

  @override
  String get handedness => 'Lado del botón del mic';

  @override
  String get rightHand => 'Derecha';

  @override
  String get leftHand => 'Izquierda';

  @override
  String get textSizeNote =>
      'El texto sigue la configuración del tamaño de fuente de tu teléfono.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Coincidir con el teléfono';

  @override
  String get translationNote =>
      'Las traducciones que no sean en inglés están esperando revisión profesional.';

  @override
  String get privacySecurity => 'Privacidad y seguridad';

  @override
  String get privateMode => 'Recordatorios privados';

  @override
  String get privateModeHint =>
      'Las notificaciones dicen \"Un pequeño recordatorio para ti\" y nunca mencionan tu ciclo.';

  @override
  String get explicitConsentTitle =>
      '¿Mostrar detalles del ciclo en las notificaciones?';

  @override
  String get explicitConsentBody =>
      'Cualquier persona que vea tu pantalla de bloqueo podría leer mensajes como \"Tu próximo periodo se espera en tres días\".';

  @override
  String get speakSensitive => 'Leer en voz alta los detalles del ciclo';

  @override
  String get speakSensitiveHint =>
      'Cuando está desactivado, BloomCycle muestra los detalles del ciclo en pantalla pero no los dice en voz alta.';

  @override
  String get speakConsentTitle => '¿Leer los detalles del ciclo en voz alta?';

  @override
  String get speakConsentBody =>
      'Las personas cercanas a ti podrían escuchar cosas como \"Tu próximo periodo se estima que comenzará en tres días\".';

  @override
  String get appLock => 'Bloqueo de app';

  @override
  String get lockNone => 'Desactivado';

  @override
  String get lockBiometric => 'Huella / rostro';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'Bloquear después de';

  @override
  String get immediately => 'Inmediatamente';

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
  String get hidePreview =>
      'Ocultar vista previa de la aplicación en aplicaciones recientes';

  @override
  String get biometricUnavailable =>
      'No hay huella digital ni desbloqueo facial configurado en este teléfono.';

  @override
  String get setPin => 'Establece un PIN de 4 a 6 dígitos';

  @override
  String get confirmPin => 'Ingrésalo de nuevo';

  @override
  String get pinMismatch => 'Los PIN no coinciden. Inténtalo de nuevo.';

  @override
  String get enterPin => 'Ingresa tu PIN';

  @override
  String get wrongPin => 'Ese PIN no es correcto.';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockReason => 'Desbloquear BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle está bloqueado';

  @override
  String get forgotPin => '¿Olvidaste tu PIN?';

  @override
  String get forgotPinBody =>
      'Por tu privacidad, no se puede recuperar un PIN olvidado. Puedes borrar los datos de BloomCycle en este teléfono y empezar de nuevo.';

  @override
  String get eraseAndReset => 'Borrar y empezar de nuevo';

  @override
  String get consentHistory => 'Tus opciones';

  @override
  String get consentGranted => 'Permitido';

  @override
  String get consentWithdrawn => 'Desactivado';

  @override
  String get conSpoken => 'Detalles del ciclo por voz';

  @override
  String get conExplicit => 'Notificaciones detalladas';

  @override
  String get conFertility => 'Estimaciones de fertilidad';

  @override
  String get conExport => 'Se compartió un archivo';

  @override
  String get voiceProcessing => 'Procesamiento de voz';

  @override
  String get dataStaysHere =>
      'Tus registros están encriptados y se almacenan solo en este teléfono. BloomCycle no tiene cuentas, ni anuncios, ni análisis, ni servidores que guarden tus datos.';

  @override
  String get yourData => 'Tus datos';

  @override
  String get exportTitle => 'Exportar e informes';

  @override
  String get exportFormat => 'Formato';

  @override
  String get fmtPdf => 'Informe PDF';

  @override
  String get fmtCsv => 'Hoja de cálculo (CSV)';

  @override
  String get fmtJson => 'Archivo de respaldo (JSON)';

  @override
  String get exportRange => 'Rango de fechas';

  @override
  String get rangeEverything => 'Todo';

  @override
  String get exportInclude => 'Incluir';

  @override
  String get incPeriods => 'Historial de periodos';

  @override
  String get incCycles => 'Duración del ciclo y del periodo';

  @override
  String get incFlow => 'Flujo';

  @override
  String get incSymptoms => 'Síntomas y estados de ánimo';

  @override
  String get incNotes => 'Notas privadas';

  @override
  String get exportButton => 'Crear y compartir';

  @override
  String get exportConfirmTitle => '¿Compartir este informe?';

  @override
  String get exportConfirmBody =>
      'Contiene tus registros personales de salud. Solo irá a donde elijas en el siguiente paso.';

  @override
  String get reportTitle => 'Informe de salud de BloomCycle';

  @override
  String get reportDisclaimer =>
      'Observaciones y estimaciones registradas por el usuario. No es un diagnóstico médico.';

  @override
  String reportGenerated(String date) {
    return 'Creado $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Cubre $from – $to';
  }

  @override
  String get colStart => 'Empezar';

  @override
  String get colEnd => 'Terminar';

  @override
  String get colDays => 'Días de periodo';

  @override
  String get colCycle => 'Duración del ciclo';

  @override
  String get colFlow => 'Flujo más abundante';

  @override
  String get backupRestore => 'Copia de seguridad y restauración';

  @override
  String get backupHint =>
      'Crea un respaldo cifrado que puedas guardar en un lugar seguro, como tu propia unidad en la nube.';

  @override
  String get backupPassphrase => 'Contraseña de copia de seguridad';

  @override
  String get backupPassphraseHint =>
      'Al menos 8 caracteres. La necesitarás para restaurar; no se puede recuperar.';

  @override
  String get createBackup => 'Crear copia de seguridad cifrada';

  @override
  String get restoreBackup => 'Restaurar desde una copia de seguridad';

  @override
  String get restoreConfirmTitle => '¿Restaurar esta copia de seguridad?';

  @override
  String get restoreConfirmBody =>
      'Esto reemplazará los registros de este teléfono con los de la copia de seguridad.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Se restauraron $n periodos',
      one: 'Se restauró 1 periodo',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'No se pudo restaurar ese archivo. Comprueba la contraseña y asegúrate de que sea una copia de seguridad de BloomCycle.';

  @override
  String get passwordTooShort => 'Usa al menos 8 caracteres.';

  @override
  String get deleteAll => 'Eliminar todos mis datos';

  @override
  String get deleteAllHint =>
      'Borra cada registro, recordatorio y configuración de este teléfono.';

  @override
  String get deleteAllTitle => '¿Eliminar todo?';

  @override
  String get deleteAllBody =>
      'Se borrarán todos los periodos, registros, notas, recordatorios y configuraciones de este teléfono. Esto no se puede deshacer. Las copias de seguridad que guardó en otros lugares no se verán afectadas.';

  @override
  String get deleteAllType => 'Escribe DELETE para confirmar';

  @override
  String get deleteAllDone => 'Todo ha sido eliminado.';

  @override
  String get learnTitle => 'Aprender';

  @override
  String get reviewPending =>
      'Contenido educativo — pendiente de revisión médica. No es consejo médico.';

  @override
  String get seeDoctorTitle => 'Cuándo ver a un médico';

  @override
  String get help => 'Ayuda y soporte';

  @override
  String get helpBody =>
      'BloomCycle funciona sin conexión. Si no recibes los recordatorios, abre la comprobación de recordatorios. Para cualquier otra cosa, escribe a support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get terms => 'Términos de uso';

  @override
  String get medicalDisclaimer => 'Descargo de responsabilidad médica';

  @override
  String version(String v) {
    return 'Versión $v';
  }

  @override
  String get shortcutLog => 'Registrar periodo';

  @override
  String get shortcutAsk => 'Preguntar a BloomCycle';

  @override
  String get errorGeneric => 'Algo salió mal. Por favor, inténtalo de nuevo.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Centro';
}
