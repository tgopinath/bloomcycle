// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class LKo extends L {
  LKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => '나만의 속도로 피어나세요.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'BloomCycle에 오신 것을 환영합니다';

  @override
  String get onbWelcomeBody => '당신의 모든 단계를 위한 작은 케어.';

  @override
  String get onbWelcomePrivacy => '계정이 필요 없습니다. 모든 데이터는 이 휴대폰에 저장됩니다.';

  @override
  String get onbStart => '시작하기';

  @override
  String get onbLastTitle => '마지막 생리는 언제 시작되었나요?';

  @override
  String get onbLastHint => '날짜를 탭하세요. 대략적인 날짜도 괜찮습니다.';

  @override
  String get onbLastDontRemember => '기억나지 않아요';

  @override
  String get onbLengthTitle => '생리 기간은 보통 며칠 동안 지속되나요?';

  @override
  String get onbCycleTitle => '생리 주기 사이의 간격은 보통 며칠인가요?';

  @override
  String get onbCycleHint => '한 번의 생리 첫날부터 다음 생리 첫날까지 계산하세요.';

  @override
  String get notSure => '잘 모르겠어요';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => '어떤 방식으로 알림을 받고 싶으신가요?';

  @override
  String get onbRemindHint => '언제든지 변경할 수 있습니다.';

  @override
  String get styleSound => '소리';

  @override
  String get styleVoice => '음성';

  @override
  String get styleVibration => '진동';

  @override
  String get styleSilent => '무음 알림';

  @override
  String get onbReadyTitle => '이제 시작할 준비가 되었습니다!';

  @override
  String get onbReadyBody => '원하는 내용을 원하는 때에 기록하세요. 기록이 쌓일수록 예측이 더 정확해집니다.';

  @override
  String get onbOpen => 'BloomCycle 열기';

  @override
  String get next => '다음';

  @override
  String get skip => '건너뛰기';

  @override
  String get back => '뒤로';

  @override
  String get done => '완료';

  @override
  String get save => '저장';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get edit => '편집';

  @override
  String get undo => '되돌리기';

  @override
  String get close => '닫기';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get continueLabel => '계속하기';

  @override
  String get learnMore => '더 알아보기';

  @override
  String get navToday => '오늘';

  @override
  String get navCalendar => '캘린더';

  @override
  String get navInsights => '인사이트';

  @override
  String get navSettings => '설정';

  @override
  String get askBloom => 'BloomCycle에게 물어보세요';

  @override
  String get voiceButtonLabel => '음성 비서';

  @override
  String get goodMorning => '좋은 아침';

  @override
  String get goodAfternoon => '좋은 오후';

  @override
  String get goodEvening => '좋은 저녁';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return '생리 $n일째입니다.';
  }

  @override
  String cycleDayLine(int n) {
    return '주기 $n일째';
  }

  @override
  String get takeItEasy => '오늘은 무리하지 말고 천천히 보내세요.';

  @override
  String get notifications => '알림';

  @override
  String get nextExpectedIn => '다음 생리 예정일:';

  @override
  String get nextWindow => '다음 생리 예정일은';

  @override
  String nextAround(String date) {
    return '약 $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => '언제든 생리가 시작될 수 있습니다';

  @override
  String get maybeLate => '생리가 약간 늦어질 수 있습니다';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '예정일보다 $n일 지남',
      one: '예정일보다 1일 지남',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      '스트레스, 여행, 수면 등 다양한 이유로 주기가 변할 수 있습니다. 걱정된다면 의사와 상담하세요.';

  @override
  String onPeriodTitle(int n) {
    return '생리 $n일째';
  }

  @override
  String get logEndHint => '끝나면 \"생리 종료\"를 누르세요.';

  @override
  String get noDataTitle => '당신의 리듬을 시작해 봅시다';

  @override
  String get noDataBody => '생리가 시작될 때 기록하면 BloomCycle이 학습을 시작합니다.';

  @override
  String get pausedTitle => '예측이 일시 중지되었습니다';

  @override
  String get pausedBody => '여전히 모든 내용을 기록할 수 있습니다. 설정에서 예측을 다시 켜세요.';

  @override
  String get learningNote => '사용자의 리듬을 학습 중입니다. 기록이 쌓일수록 예측값이 변경될 수 있습니다.';

  @override
  String get estimateNote => '기록된 생리 주기를 바탕으로 한 추정치이며, 보장되는 것은 아닙니다.';

  @override
  String get irregularNote => '주기에 변동이 있어 범위가 넓게 설정되었습니다.';

  @override
  String get logPeriod => '생리 기록';

  @override
  String get periodEnded => '생리 종료';

  @override
  String get phaseMenstrual => '생리';

  @override
  String get phaseFollicular => '여포기';

  @override
  String get phaseOvulation => '배란일(예상)';

  @override
  String get phaseLuteal => '황체기';

  @override
  String get currentPhase => '현재 단계';

  @override
  String get avgCycleShort => '평균 주기';

  @override
  String get howFeeling => '오늘 기분은 어떠신가요?';

  @override
  String get logMore => '더 보기';

  @override
  String get upcomingReminder => '다음 알림';

  @override
  String get noReminders => '알림 없음';

  @override
  String get addReminder => '알림 추가';

  @override
  String get water => '물';

  @override
  String get sleep => '수면';

  @override
  String get energy => '에너지';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 잔',
      one: '1 잔',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => '탭하여 기록';

  @override
  String get energyLow => '낮음';

  @override
  String get energyOk => '보통';

  @override
  String get energyHigh => '높음';

  @override
  String get logPeriodTitle => '생리 기록하기';

  @override
  String get periodStartedOn => '시작일';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String get pickDate => '날짜 선택';

  @override
  String get flow => '양';

  @override
  String get flowLight => '적음';

  @override
  String get flowMedium => '보통';

  @override
  String get flowHeavy => '많음';

  @override
  String get flowVeryHeavy => '매우 많음';

  @override
  String get spotting => '소량 출혈';

  @override
  String get spottingHint => '소량 출혈은 생리와 별도로 기록됩니다.';

  @override
  String get periodLogged => '생리가 기록되었습니다. 오늘 하루 잘 쉬세요.';

  @override
  String get periodEndedSaved => '생리 종료가 저장되었습니다.';

  @override
  String alreadyOnPeriod(String date) {
    return '$date에 시작된 생리가 이미 기록되었습니다.';
  }

  @override
  String get dateInFuture => '미래의 생리를 기록할 수 없습니다.';

  @override
  String get heavyCare =>
      '매우 심한 출혈(매시간 패드나 탐폰이 젖을 정도)이나 어지러움은 즉시 의사를 만나야 하는 이유입니다.';

  @override
  String get feelingsTitle => '오늘 기분은 어떠신가요?';

  @override
  String get mood => '기분';

  @override
  String get symptoms => '증상';

  @override
  String get lifestyle => '라이프스타일';

  @override
  String get notes => '개인 메모';

  @override
  String get notesHint => '본인만 볼 수 있습니다.';

  @override
  String get severity => '얼마나 강한가요?';

  @override
  String get mild => '경미함';

  @override
  String get moderate => '중간';

  @override
  String get severe => '심함';

  @override
  String get addCustomSymptom => '직접 추가';

  @override
  String get customSymptomHint => '예: 다리 통증';

  @override
  String get saved => '저장됨';

  @override
  String get severePainCare => '일상생활을 방해할 정도의 심한 통증은 의사와 상담할 가치가 있습니다.';

  @override
  String get exercise => '운동';

  @override
  String get appetite => '식욕';

  @override
  String get cravings => '식탐';

  @override
  String minutes(int n) {
    return '$n분';
  }

  @override
  String get moodHappy => '행복함';

  @override
  String get moodCalm => '차분함';

  @override
  String get moodEnergetic => '활기참';

  @override
  String get moodEmotional => '감정적';

  @override
  String get moodSad => '슬픔';

  @override
  String get moodIrritated => '짜증남';

  @override
  String get moodStressed => '스트레스';

  @override
  String get moodTired => '피곤함';

  @override
  String get symCramps => '생리통';

  @override
  String get symHeadache => '두통';

  @override
  String get symBackPain => '허리 통증';

  @override
  String get symBloating => '복부 팽만';

  @override
  String get symAcne => '여드름';

  @override
  String get symFatigue => '피로';

  @override
  String get symNausea => '메스꺼움';

  @override
  String get symBreastTenderness => '유방 통증';

  @override
  String get symDizziness => '어지러움';

  @override
  String get calendarTitle => '캘린더';

  @override
  String get jumpToday => '오늘';

  @override
  String get prevMonth => '지난달';

  @override
  String get nextMonth => '다음 달';

  @override
  String get legendRecorded => '생리';

  @override
  String get legendPredicted => '예상';

  @override
  String get legendSpotting => '소량 출혈';

  @override
  String get legendSymptoms => '기록됨';

  @override
  String get legendReminder => '알림';

  @override
  String get legendFertile => '가임기 (예상)';

  @override
  String get daySummaryEmpty => '이 날의 기록이 없습니다.';

  @override
  String get logThisDay => '기분 기록하기';

  @override
  String get startPeriodHere => '생리 시작일';

  @override
  String get endPeriodHere => '생리 종료일';

  @override
  String get predictedDay => '예상 생리일';

  @override
  String get fertileDay => '예상 가임기 — 피임용이 아님';

  @override
  String get cellRecorded => '생리';

  @override
  String get cellPredicted => '예상 생리';

  @override
  String get cellSpotting => '소량 출혈';

  @override
  String get cellLogged => '메모 있음';

  @override
  String get cellToday => '오늘';

  @override
  String get insightsTitle => '인사이트';

  @override
  String get range3 => '3개월';

  @override
  String get range6 => '6개월';

  @override
  String get range12 => '1년';

  @override
  String get rangeAll => '전체';

  @override
  String get avgCycle => '평균 주기';

  @override
  String get avgPeriod => '평균 생리 기간';

  @override
  String get variability => '변동';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n일',
      one: '± 1일',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return '평균 주기 길이는 $n일입니다.';
  }

  @override
  String insightAvgPeriod(int n) {
    return '생리 기간은 보통 약 $n일 동안 지속됩니다.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return '지난 $n번의 생리 중 $k 동안 $symptom을(를) 기록했습니다.';
  }

  @override
  String insightVaries(int n) {
    return '주기 길이가 최대 $n일 차이가 납니다.';
  }

  @override
  String get insightUnusual =>
      '최근 주기가 일반적인 21~45일 범위를 벗어났습니다. 이는 개인차일 수 있으나, 증상이 지속되면 의사와 상담하는 것이 좋습니다.';

  @override
  String get insightsEmpty => '첫 번째 주기 분석을 확인하려면 생리 기록을 2회 입력하세요.';

  @override
  String get recentCycles => '최근 주기';

  @override
  String cycleBarLabel(String date, int n) {
    return '주기 시작 $date: $n일';
  }

  @override
  String get currentCycle => '지금';

  @override
  String get commonSymptoms => '흔한 증상';

  @override
  String get moodPatterns => '기분';

  @override
  String get energyPatterns => '에너지';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n회',
      one: '한 번',
    );
    return '$_temp0';
  }

  @override
  String get listen => '듣기';

  @override
  String get cycleHistory => '주기 기록';

  @override
  String get notDiagnosis => '이것은 기록된 내용을 바탕으로 한 패턴이며, 의학적 결론이 아닙니다.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n일간의 생리',
      one: '생리 1일',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => '진행 중';

  @override
  String get deletePeriodQ => '이 생리 기록을 삭제할까요?';

  @override
  String get deletePeriodBody => '기록이 삭제되고 예측 데이터가 업데이트됩니다.';

  @override
  String get periodDeleted => '생리 기록이 삭제되었습니다';

  @override
  String get editPeriod => '생리 기록 편집';

  @override
  String get startDate => '시작';

  @override
  String get endDate => '종료';

  @override
  String get noEndYet => '종료되지 않음';

  @override
  String get healthReport => '건강 보고서';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => '듣는 중…';

  @override
  String get voiceTapToSpeak => '꽃을 탭하여 말하세요';

  @override
  String get voiceThinking => '잠시만 기다려 주세요…';

  @override
  String get voiceTypeInstead => '직접 입력하기';

  @override
  String get voiceTypeHint => '예: 오늘 생리가 시작되었어요';

  @override
  String get voiceStop => '중지';

  @override
  String get voiceRepeat => '다시 하기';

  @override
  String get voiceStopSpeaking => '말하기 중단';

  @override
  String get voiceUnavailable =>
      '이 기기에서는 현재 음성을 사용할 수 없습니다. 대신 텍스트를 입력할 수 있습니다.';

  @override
  String get voiceMicDenied =>
      '마이크 접근 권한이 꺼져 있습니다. 대신 텍스트를 입력하거나 휴대폰 설정에서 마이크를 허용해 주세요.';

  @override
  String get voiceOnDevice => '음성은 이 휴대폰에서 처리됩니다.';

  @override
  String get voiceProvider =>
      '음성은 휴대폰의 음성 서비스(Google 또는 Apple)를 통해 처리되며 인터넷을 사용할 수 있습니다. BloomCycle은 오디오나 사용자가 말한 내용을 절대 저장하지 않습니다.';

  @override
  String get voiceExamples => '말해 보세요';

  @override
  String get voiceEx1 => '오늘 생리가 시작되었어요';

  @override
  String get voiceEx2 => '다음 생리는 언제인가요?';

  @override
  String get voiceEx3 => '생리통이 있어요';

  @override
  String get voiceEx4 => '2일 전에 알림';

  @override
  String get rNotUnderstood =>
      '죄송합니다, 잘 듣지 못했습니다. \"오늘 생리가 시작되었어요\" 또는 \"다음 생리는 언제인가요?\"와 같이 말씀해 보세요.';

  @override
  String rPeriodStarted(String when) {
    return '확인했습니다. $when에 시작된 생기 기록을 완료했습니다. 몸조리 잘하세요.';
  }

  @override
  String rPeriodEnded(String when) {
    return '네, $when에 생기가 종료된 것을 기록했습니다.';
  }

  @override
  String get rNoOpenPeriod => '진행 중인 생기 기록을 찾을 수 없습니다. 먼저 기록하시겠습니까?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '다음 생기는 $n일 후, $date 경에 시작될 것으로 예상됩니다.',
      one: '다음 생기는 1일 후, $date 경에 시작될 것으로 예상됩니다.',
      zero: '다음 생기는 오늘 $date 경에 시작될 것으로 예상됩니다.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return '다음 생기는 $from에서 $to 사이에 시작될 수 있습니다. 아직 사용자의 주기를 학습 중입니다.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '약 $n일 남았습니다.',
      one: '약 1일 남았습니다.',
      zero: '오늘 생기가 시작될 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '생기가 예정보다 조금 늦어질 수 있습니다 — 예정보다 $n일 지남.',
      one: '생기가 예정보다 조금 늦어질 수 있습니다 — 예정보다 1일 지남.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return '$n일차 생리 중입니다.';
  }

  @override
  String get rNoData => '아직 정보가 충분하지 않습니다. 생리가 시작되면 기록해 주세요. 예측을 시작할게요.';

  @override
  String get rPaused => '예측이 현재 일시 중지되었습니다.';

  @override
  String get rDiscreet => '화면에 표시했습니다.';

  @override
  String rLoggedSymptom(String what) {
    return '기록 완료: 오늘 $what. 얼른 나으시길 바라요.';
  }

  @override
  String rLoggedMood(String what) {
    return '$what 상태임을 기록했습니다.';
  }

  @override
  String rLoggedFlow(String what) {
    return '네, 오늘의 $what 양을 기록했습니다.';
  }

  @override
  String get rLoggedSpotting => '소량 출혈이 기록되었습니다.';

  @override
  String get rAskTime => '몇 시에 알림을 받을까요?';

  @override
  String get rAskDays => '생리 시작 며칠 전에 알림을 드릴까요?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '예상 생리 예정일 $n일 전인 $time에 알림이 설정되었습니다.',
      one: '예상 생리 예정일 1일 전인 $time에 알림이 설정되었습니다.',
      zero: '예상 생리 예정일인 $time에 알림이 설정되었습니다.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return '$screen 여는 중.';
  }

  @override
  String get rPrivateOn => '프라이빗 모드가 켜져 있습니다. 알림 및 음성 알림에서 생리 주기가 언급되지 않습니다.';

  @override
  String get rUndone => '완료 — 취소했습니다.';

  @override
  String get rNothingToUndo => '취소할 내용이 없습니다.';

  @override
  String get rCancelled => '네, 취소되었습니다.';

  @override
  String get rSaved => '저장됨.';

  @override
  String get rHelp =>
      '생리 기록, 예정일 확인, 컨디션 기록, 알림 설정 또는 화면 열기를 할 수 있습니다. \"머리가 아파\" 또는 \"내 달력 보여줘\"라고 말해보세요.';

  @override
  String get rReportIntro => '요약 내용입니다.';

  @override
  String get rChangeSound => '알림음 목록입니다. 하나를 눌러 들어보세요.';

  @override
  String get remindersTitle => '알림';

  @override
  String get remindersEmpty => '필요할 때만 보내는 부드러운 알림.';

  @override
  String get newReminder => '새 알림';

  @override
  String get editReminder => '알림 편집';

  @override
  String get reminderType => '무엇을 위해?';

  @override
  String get kindUpcoming => '생리 전';

  @override
  String get kindStart => '예상 생리일';

  @override
  String get kindEndCheckin => '생리 종료 기록';

  @override
  String get kindDailyLog => '일일 기록';

  @override
  String get kindHydration => '물 마시기';

  @override
  String get kindMedication => '약 복용';

  @override
  String get kindWellness => '나를 위한 시간';

  @override
  String get kindCustom => '사용자 지정';

  @override
  String get kindFertile => '가임기 (예상)';

  @override
  String get whenLabel => '언제?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n일 전',
      one: '1일 전',
      zero: '예정일에',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => '매일';

  @override
  String get onDate => '특정 날짜에';

  @override
  String get timeLabel => '시간';

  @override
  String get deliveryLabel => '어떻게 알림을 받을까요?';

  @override
  String get soundLabel => '소리';

  @override
  String get labelLabel => '이름 (선택 사항)';

  @override
  String get medicationHint => '예: 철분제';

  @override
  String get reminderSaved => '알림이 저장되었습니다';

  @override
  String get reminderDeleted => '알림이 삭제되었습니다';

  @override
  String get deleteReminderQ => '이 알림을 삭제하시겠습니까?';

  @override
  String get notifPermissionDenied =>
      'BloomCycle의 알림이 꺼져 있어 알림을 표시할 수 없습니다. 휴대폰 설정에서 알림을 켤 수 있습니다.';

  @override
  String get openPhoneSettings => '휴대폰 설정 열기';

  @override
  String get notificationHistory => '알림 기록';

  @override
  String get historyEmpty => '받은 알림이 여기에 표시됩니다.';

  @override
  String get histDelivered => '전송됨';

  @override
  String get histOpened => '열림';

  @override
  String get histSnoozed => '나중에 알림';

  @override
  String get histDismissed => '닫기됨';

  @override
  String get diagnostics => '점검 알림';

  @override
  String get diagNotifications => '알림 허용';

  @override
  String get diagExact => '정확한 시간 (알람 및 알림)';

  @override
  String get diagExactHint =>
      '이 설정을 하지 않으면 Android가 배터리 절약을 위해 알림을 몇 분 늦게 보낼 수 있습니다.';

  @override
  String get diagPending => '예정된 알림';

  @override
  String get diagTimezone => '시간대';

  @override
  String get diagBattery =>
      '알림이 늦게 도착하면 휴대폰 설정에서 BloomCycle의 배터리 사용량을 \"제한 없음\"으로 설정하십시오.';

  @override
  String get diagIosFocus =>
      'iPhone에서는 ’집중 모드’ 및 ’무음 모드’로 인해 알림이 숨겨지거나 무음 처리될 수 있습니다. 집중 모드 설정에서 BloomCycle을 허용할 수 있습니다.';

  @override
  String get sendTest => '테스트 알림 보내기';

  @override
  String get testSent => '테스트 알림 전송됨';

  @override
  String get allow => '허용';

  @override
  String get on => '켜짐';

  @override
  String get off => '꺼짐';

  @override
  String get unknown => '알 수 없음';

  @override
  String get quietHours => '방해 금지 시간';

  @override
  String get quietHoursHint => '방해 금지 시간에 해당하는 알림은 해당 시간이 종료된 후 도착합니다.';

  @override
  String get from => '부터';

  @override
  String get to => '까지';

  @override
  String get snooze => '1시간 후 다시 알림';

  @override
  String get dismiss => '닫기';

  @override
  String get soundsTitle => '알림음';

  @override
  String get sndGentleBell => '부드러운 벨';

  @override
  String get sndFlowerChime => '꽃의 종소리';

  @override
  String get sndMorningBirds => '아침 새소리';

  @override
  String get sndSoftPiano => '부드러운 피아노';

  @override
  String get sndWaterDrops => '물방울';

  @override
  String get sndRain => '빗소리';

  @override
  String get sndOceanWaves => '파도 소리';

  @override
  String get sndBambooChime => '대나무 종소리';

  @override
  String get sndGardenBreeze => '가든 브리즈';

  @override
  String get sndCalmMelody => '차분한 멜로디';

  @override
  String get sndStandardAlert => '표준 알림';

  @override
  String get preview => '재생';

  @override
  String get nDiscreet => '당신을 위한 작은 알림입니다.';

  @override
  String get nVoiceDiscreet => '안녕하세요, BloomCycle 알림이 있습니다.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '다음 생리 예정일은 $n일 후입니다.',
      one: '다음 생리 예정일은 내일입니다.',
      zero: '오늘 생기가 시작될 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => '생리가 끝났나요? 탭하여 업데이트하세요.';

  @override
  String get nDailyLog => '오늘 기분은 어떠신가요?';

  @override
  String get nHydration => '물 한 잔 마실 시간이에요 💧';

  @override
  String get nWellness => '잠시 자신만을 위한 시간을 가져보세요.';

  @override
  String get nFertileExplicit => '예상 가임기가 곧 시작됩니다.';

  @override
  String get nTestBody => '알림이 이런 방식으로 표시됩니다.';

  @override
  String channelName(String sound) {
    return '$sound개의 알림';
  }

  @override
  String get settingsTitle => '설정';

  @override
  String get secCycle => '내 주기';

  @override
  String get secReminders => '알림';

  @override
  String get secVoice => '음성';

  @override
  String get secLook => '디자인 및 느낌';

  @override
  String get secPrivacy => '개인정보 및 데이터';

  @override
  String get secLearn => '학습하기';

  @override
  String get secAbout => '정보';

  @override
  String get cycleSettings => '주기 설정';

  @override
  String get nickname => '이름을 무엇이라고 부를까요?';

  @override
  String get nicknameHint => '선택 사항';

  @override
  String get usualPeriodLength => '평소 생리 기간';

  @override
  String get usualCycleLength => '평소 주기 길이';

  @override
  String get pausePredictions => '예측 일시 중지';

  @override
  String get pausePredictionsHint =>
      '임신, 출산 후, 호르몬 변화 또는 예측을 보고 싶지 않은 경우에 사용하세요.';

  @override
  String get pauseReason => '이유 (선택 사항, 비공개)';

  @override
  String get reasonPregnancy => '임신';

  @override
  String get reasonPostpartum => '출산 후';

  @override
  String get reasonHormonal => '호르몬 변화';

  @override
  String get reasonOther => '기타';

  @override
  String get showPhases => '주기 단계 표시';

  @override
  String get fertileWindow => '가임기 예측 표시';

  @override
  String get fertileWindowHint =>
      '기본적으로 꺼져 있습니다. 달력 기반 예측은 피임용으로 신뢰할 수 없으며 배란을 확인하지 않습니다.';

  @override
  String get fertileConsentTitle => '가임기 추정에 대하여';

  @override
  String get fertileConsentBody =>
      '이것은 이전 주기를 바탕으로 한 달력 기반 예측입니다. 며칠 정도 오차가 있을 수 있으며, 피임이나 배란 확인용으로 사용해서는 안 됩니다.';

  @override
  String get iUnderstand => '이해했습니다';

  @override
  String get voiceSettings => '음성 설정';

  @override
  String get voiceFeedback => '음성 답변';

  @override
  String get voiceSpeed => '말하기 속도';

  @override
  String get voiceSlow => '느리게';

  @override
  String get voiceFast => '빠르게';

  @override
  String get voicePick => '음성';

  @override
  String get voiceDefault => '휴대폰 기본값';

  @override
  String get voiceTest => '안녕하세요! BloomCycle입니다. 오늘 기분이 어떠신가요?';

  @override
  String get voiceOnDeviceOnly => '기기 내 음성만 사용';

  @override
  String get voiceOnDeviceOnlyHint =>
      '휴대폰이 오프라인에서 음성을 인식할 수 없는 경우, 온라인 서비스를 사용하는 대신 음성 기능이 꺼집니다.';

  @override
  String get voiceLangNote => '휴대폰이 지원하는 경우 앱의 언어로 음성이 재생됩니다.';

  @override
  String get appearance => '외관';

  @override
  String get theme => '테마';

  @override
  String get thCherry => '벚꽃';

  @override
  String get thLavender => '라벤더 드림';

  @override
  String get thPeach => '피치 블룸';

  @override
  String get thMint => '민트 가든';

  @override
  String get thOcean => '오션 브리즈';

  @override
  String get thCream => '미니멀 크림';

  @override
  String get thMidnight => '미드나잇 블룸';

  @override
  String get darkMode => '다크 모드';

  @override
  String get modeSystem => '휴대폰에 맞춤';

  @override
  String get modeLight => '적음';

  @override
  String get modeDark => '어둡게';

  @override
  String get highContrast => '고대비';

  @override
  String get reduceMotion => '동작 줄이기';

  @override
  String get handedness => '마이크 버튼 위치';

  @override
  String get rightHand => '오른쪽';

  @override
  String get leftHand => '왼쪽';

  @override
  String get textSizeNote => '텍스트는 휴대폰의 글꼴 크기 설정에 따라 표시됩니다.';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '휴대폰에 맞춤';

  @override
  String get translationNote => '영어 이외의 번역은 전문가 검토를 기다리는 중입니다.';

  @override
  String get privacySecurity => '개인정보 보호 및 보안';

  @override
  String get privateMode => '비밀 알림';

  @override
  String get privateModeHint =>
      '알림에는 \"당신을 위한 작은 알림\"이라고만 표시되며 생리 주기를 언급하지 않습니다.';

  @override
  String get explicitConsentTitle => '알림에 주기 상세 정보를 표시할까요?';

  @override
  String get explicitConsentBody =>
      '잠금 화면을 보는 누구나 \"다음 생리 예정일은 3일 후입니다.\"와 같은 메시지를 읽을 수 있습니다.';

  @override
  String get speakSensitive => '주기 세부정보 소리 내어 읽기';

  @override
  String get speakSensitiveHint =>
      '꺼져 있을 때, BloomCycle은 화면에 주기 상세 정보를 표시하지만 소리 내어 읽지는 않습니다.';

  @override
  String get speakConsentTitle => '주기 상세 정보를 소리 내어 읽을까요?';

  @override
  String get speakConsentBody =>
      '주변 사람들이 \"다음 생리 예정일은 3일 후입니다.\"와 같은 소리를 들을 수 있습니다.';

  @override
  String get appLock => '앱 잠금';

  @override
  String get lockNone => '꺼짐';

  @override
  String get lockBiometric => '지문 / 얼굴';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => '잠금 시간';

  @override
  String get immediately => '즉시';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => '최근 사용 앱에서 앱 미리보기 숨기기';

  @override
  String get biometricUnavailable => '이 휴대폰에 지문 또는 얼굴 잠금이 설정되어 있지 않습니다.';

  @override
  String get setPin => '4~6자리 PIN 설정';

  @override
  String get confirmPin => '다시 입력';

  @override
  String get pinMismatch => 'PIN이 일치하지 않습니다. 다시 시도하세요.';

  @override
  String get enterPin => 'PIN을 입력하세요';

  @override
  String get wrongPin => 'PIN이 올바르지 않습니다.';

  @override
  String get unlock => '잠금 해제';

  @override
  String get unlockReason => 'BloomCycle 잠금 해제';

  @override
  String get lockedTitle => 'BloomCycle이 잠겨 있습니다';

  @override
  String get forgotPin => 'PIN을 잊으셨나요?';

  @override
  String get forgotPinBody =>
      '개인정보 보호를 위해 분실한 PIN은 복구할 수 없습니다. 이 휴대폰에서 BloomCycle 데이터를 삭제하고 새로 시작할 수 있습니다.';

  @override
  String get eraseAndReset => '삭제하고 새로 시작';

  @override
  String get consentHistory => '사용자 설정';

  @override
  String get consentGranted => '허용됨';

  @override
  String get consentWithdrawn => '꺼짐';

  @override
  String get conSpoken => '주기 상세 정보 음성 안내';

  @override
  String get conExplicit => '상세 알림';

  @override
  String get conFertility => '가임기 예측';

  @override
  String get conExport => '내보내기 공유됨';

  @override
  String get voiceProcessing => '음성 처리';

  @override
  String get dataStaysHere =>
      '기록은 암호화되어 이 휴대폰에만 저장됩니다. BloomCycle은 계정, 광고, 분석 기능이 없으며 데이터를 보유하는 서버도 없습니다.';

  @override
  String get yourData => '내 데이터';

  @override
  String get exportTitle => '내보내기 및 보고서';

  @override
  String get exportFormat => '형식';

  @override
  String get fmtPdf => 'PDF 보고서';

  @override
  String get fmtCsv => '스프레드시트 (CSV)';

  @override
  String get fmtJson => '백업 파일 (JSON)';

  @override
  String get exportRange => '날짜 범위';

  @override
  String get rangeEverything => '전체';

  @override
  String get exportInclude => '포함';

  @override
  String get incPeriods => '생리 기록';

  @override
  String get incCycles => '주기 및 생리 기간';

  @override
  String get incFlow => '양';

  @override
  String get incSymptoms => '증상 및 기분';

  @override
  String get incNotes => '비밀 메모';

  @override
  String get exportButton => '만들기 및 공유';

  @override
  String get exportConfirmTitle => '이 보고서를 공유할까요?';

  @override
  String get exportConfirmBody => '개인 건강 기록이 들어 있습니다. 다음 단계에서 선택한 곳으로만 전송됩니다.';

  @override
  String get reportTitle => 'BloomCycle 건강 보고서';

  @override
  String get reportDisclaimer => '사용자가 기록한 관찰 및 추정치입니다. 의학적 진단이 아닙니다.';

  @override
  String reportGenerated(String date) {
    return '$date에 생성됨';
  }

  @override
  String reportPeriod(String from, String to) {
    return '$from – $to 기간 포함';
  }

  @override
  String get colStart => '시작';

  @override
  String get colEnd => '종료';

  @override
  String get colDays => '생리 기간';

  @override
  String get colCycle => '주기 길이';

  @override
  String get colFlow => '가장 많은 양';

  @override
  String get backupRestore => '백업 및 복원';

  @override
  String get backupHint => '개인 클라우드 드라이브와 같이 안전한 곳에 보관할 수 있는 암호화된 백업을 만드세요.';

  @override
  String get backupPassphrase => '백업 비밀번호';

  @override
  String get backupPassphraseHint => '최소 8자 이상. 복구 시 필요하며, 분실 시 찾을 수 없습니다.';

  @override
  String get createBackup => '암호화된 백업 생성';

  @override
  String get restoreBackup => '백업에서 복원';

  @override
  String get restoreConfirmTitle => '이 백업을 복원할까요?';

  @override
  String get restoreConfirmBody => '이 작업은 이 휴대폰의 기록을 백업에 있는 기록으로 교체합니다.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n개의 생리 기록 복원됨',
      one: '1개의 생리 기록 복원됨',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      '파일을 복원할 수 없습니다. 비밀번호를 확인하고 BloomCycle 백업인지 확인하십시오.';

  @override
  String get passwordTooShort => '8글자 이상 입력하세요.';

  @override
  String get deleteAll => '내 모든 데이터 삭제';

  @override
  String get deleteAllHint => '이 휴대폰의 모든 기록, 알림 및 설정을 삭제합니다.';

  @override
  String get deleteAllTitle => '모두 삭제할까요?';

  @override
  String get deleteAllBody =>
      '모든 주기, 로그, 메모, 알림 및 설정이 이 휴대폰에서 삭제됩니다. 이 작업은 취소할 수 없습니다. 다른 곳에 저장된 백업은 영향을 받지 않습니다.';

  @override
  String get deleteAllType => '확인하려면 DELETE를 입력하세요';

  @override
  String get deleteAllDone => '모든 데이터가 삭제되었습니다.';

  @override
  String get learnTitle => '학습하기';

  @override
  String get reviewPending => '교육용 콘텐츠 — 의료 검토 대기 중. 의료적 조언이 아닙니다.';

  @override
  String get seeDoctorTitle => '의사를 만나야 할 때';

  @override
  String get help => '도움말 및 지원';

  @override
  String get helpBody =>
      'BloomCycle은 오프라인에서 작동합니다. 알림이 오지 않으면 알림 확인을 여세요. 그 외의 문의 사항은 support@baniantreee.com으로 문의해 주세요.';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get terms => '이용 약관';

  @override
  String get medicalDisclaimer => '의료 면책 조항';

  @override
  String version(String v) {
    return '버전 $v';
  }

  @override
  String get shortcutLog => '생리 기록';

  @override
  String get shortcutAsk => 'BloomCycle에 물어보기';

  @override
  String get errorGeneric => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => '센터';
}
