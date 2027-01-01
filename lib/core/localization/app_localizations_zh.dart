// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class LZh extends L {
  LZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => '按自己的节奏绽放。';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => '欢迎使用 BloomCycle';

  @override
  String get onbWelcomeBody => '呵护你的每一个阶段。';

  @override
  String get onbWelcomePrivacy => '无需注册账号。所有数据都保存在此手机中。';

  @override
  String get onbStart => '让我们开始吧';

  @override
  String get onbLastTitle => '你的上次月经是什么时候开始的？';

  @override
  String get onbLastHint => '点击日期。大概的日期也可以。';

  @override
  String get onbLastDontRemember => '我不记得了';

  @override
  String get onbLengthTitle => '你的月经通常持续多久？';

  @override
  String get onbCycleTitle => '两次月经之间通常间隔多少天？';

  @override
  String get onbCycleHint => '从一次月经的第一天算起，到下一次月经的第一天为止。';

  @override
  String get notSure => '我不确定';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天',
      one: '1 天',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => '你希望我们如何提醒你？';

  @override
  String get onbRemindHint => '你可以随时更改。';

  @override
  String get styleSound => '声音';

  @override
  String get styleVoice => '语音';

  @override
  String get styleVibration => '振动';

  @override
  String get styleSilent => '静音通知';

  @override
  String get onbReadyTitle => '准备好绽放吧！';

  @override
  String get onbReadyBody => '随心记录，随心记录。记录得越多，预测就越准。';

  @override
  String get onbOpen => '打开 BloomCycle';

  @override
  String get next => '下一步';

  @override
  String get skip => '跳过';

  @override
  String get back => '返回';

  @override
  String get done => '完成';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get edit => '编辑';

  @override
  String get undo => '撤销';

  @override
  String get close => '关闭';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get continueLabel => '继续';

  @override
  String get learnMore => '了解更多';

  @override
  String get navToday => '今天';

  @override
  String get navCalendar => '日历';

  @override
  String get navInsights => '洞察';

  @override
  String get navSettings => '设置';

  @override
  String get askBloom => '只需询问 BloomCycle';

  @override
  String get voiceButtonLabel => '语音助手';

  @override
  String get goodMorning => '早上好';

  @override
  String get goodAfternoon => '下午好';

  @override
  String get goodEvening => '晚上好';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return '今天是经期的第 $n 天。';
  }

  @override
  String cycleDayLine(int n) {
    return '周期第 $n 天';
  }

  @override
  String get takeItEasy => '今天请按自己的节奏来。';

  @override
  String get notifications => '通知';

  @override
  String get nextExpectedIn => '预计下次月经时间：';

  @override
  String get nextWindow => '您的下次经期可能在';

  @override
  String nextAround(String date) {
    return '大约 $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => '您的经期随时可能开始';

  @override
  String get maybeLate => '您的经期可能会稍有延迟';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '比预计推迟 $n 天',
      one: '比预计推迟 1 天',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle => '周期变化有很多原因——压力、旅行、睡眠。如果您感到担心，可以咨询医生。';

  @override
  String onPeriodTitle(int n) {
    return '经期第 $n 天';
  }

  @override
  String get logEndHint => '结束后点击“经期结束”。';

  @override
  String get noDataTitle => '让我们开始了解您的节奏';

  @override
  String get noDataBody => '经期来临时请记录，BloomCycle 将开始学习。';

  @override
  String get pausedTitle => '预测已暂停';

  @override
  String get pausedBody => '您仍可以记录任何内容。请在“设置”中重新开启预测。';

  @override
  String get learningNote => '我们仍在学习您的节奏。随着您记录的经期增多，您的预测可能会发生变化。';

  @override
  String get estimateNote => '基于您记录的经期进行的估算 —— 并非保证。';

  @override
  String get irregularNote => '由于您的周期存在波动，因此此范围较宽。';

  @override
  String get logPeriod => '记录经期';

  @override
  String get periodEnded => '经期结束';

  @override
  String get phaseMenstrual => '经期';

  @override
  String get phaseFollicular => '卵泡期';

  @override
  String get phaseOvulation => '排卵日（估计）';

  @override
  String get phaseLuteal => '黄体期';

  @override
  String get currentPhase => '当前阶段';

  @override
  String get avgCycleShort => '平均周期';

  @override
  String get howFeeling => '今天感觉如何？';

  @override
  String get logMore => '更多';

  @override
  String get upcomingReminder => '下次提醒';

  @override
  String get noReminders => '暂无提醒';

  @override
  String get addReminder => '添加提醒';

  @override
  String get water => '饮水';

  @override
  String get sleep => '睡眠';

  @override
  String get energy => '精力';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 杯',
      one: '1 杯',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => '点击记录';

  @override
  String get energyLow => '低';

  @override
  String get energyOk => '一般';

  @override
  String get energyHigh => '高';

  @override
  String get logPeriodTitle => '记录经期';

  @override
  String get periodStartedOn => '开始于';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get pickDate => '选择日期';

  @override
  String get flow => '经血量';

  @override
  String get flowLight => '少量';

  @override
  String get flowMedium => '中等';

  @override
  String get flowHeavy => '大量';

  @override
  String get flowVeryHeavy => '极大量';

  @override
  String get spotting => '点滴出血';

  @override
  String get spottingHint => '少量出血与月经是分开记录的。';

  @override
  String get periodLogged => '经期已记录。今天照顾好自己哦。';

  @override
  String get periodEndedSaved => '经期结束已保存。';

  @override
  String alreadyOnPeriod(String date) {
    return '您已经记录了从 $date 开始的月经。';
  }

  @override
  String get dateInFuture => '无法记录未来的月经。';

  @override
  String get heavyCare => '出血量极大（每小时都要更换卫生巾或棉条）或感到头晕，应尽快就医。';

  @override
  String get feelingsTitle => '今天感觉如何？';

  @override
  String get mood => '情绪';

  @override
  String get symptoms => '症状';

  @override
  String get lifestyle => '生活方式';

  @override
  String get notes => '私人笔记';

  @override
  String get notesHint => '仅你可见。';

  @override
  String get severity => '有多强烈？';

  @override
  String get mild => '轻微';

  @override
  String get moderate => '中度';

  @override
  String get severe => '严重';

  @override
  String get addCustomSymptom => '添加自定义';

  @override
  String get customSymptomHint => '例如：腿部酸痛';

  @override
  String get saved => '已保存';

  @override
  String get severePainCare => '影响日常生活的剧烈疼痛值得咨询医生。';

  @override
  String get exercise => '运动';

  @override
  String get appetite => '食欲';

  @override
  String get cravings => '渴望食物';

  @override
  String minutes(int n) {
    return '$n 分钟';
  }

  @override
  String get moodHappy => '开心';

  @override
  String get moodCalm => '平静';

  @override
  String get moodEnergetic => '精力充沛';

  @override
  String get moodEmotional => '情绪化';

  @override
  String get moodSad => '难过';

  @override
  String get moodIrritated => '烦躁';

  @override
  String get moodStressed => '压力大';

  @override
  String get moodTired => '疲倦';

  @override
  String get symCramps => '痛经/痉挛';

  @override
  String get symHeadache => '头痛';

  @override
  String get symBackPain => '背痛';

  @override
  String get symBloating => '腹胀';

  @override
  String get symAcne => '痤疮/痘痘';

  @override
  String get symFatigue => '疲劳';

  @override
  String get symNausea => '恶心';

  @override
  String get symBreastTenderness => '乳房胀痛';

  @override
  String get symDizziness => '头晕';

  @override
  String get calendarTitle => '日历';

  @override
  String get jumpToday => '今天';

  @override
  String get prevMonth => '上个月';

  @override
  String get nextMonth => '下个月';

  @override
  String get legendRecorded => '经期';

  @override
  String get legendPredicted => '预测';

  @override
  String get legendSpotting => '点滴出血';

  @override
  String get legendSymptoms => '已记录';

  @override
  String get legendReminder => '提醒';

  @override
  String get legendFertile => '易孕期 (预测)';

  @override
  String get daySummaryEmpty => '这一天没有记录。';

  @override
  String get logThisDay => '记录心情';

  @override
  String get startPeriodHere => '经期开始';

  @override
  String get endPeriodHere => '经期结束';

  @override
  String get predictedDay => '预计经期日';

  @override
  String get fertileDay => '预计易孕期 — 不可用于避孕';

  @override
  String get cellRecorded => '经期';

  @override
  String get cellPredicted => '预计经期';

  @override
  String get cellSpotting => '点滴出血';

  @override
  String get cellLogged => '有备注';

  @override
  String get cellToday => '今天';

  @override
  String get insightsTitle => '洞察';

  @override
  String get range3 => '3个月';

  @override
  String get range6 => '6个月';

  @override
  String get range12 => '1年';

  @override
  String get rangeAll => '全部';

  @override
  String get avgCycle => '平均周期';

  @override
  String get avgPeriod => '平均经期';

  @override
  String get variability => '变化';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n 天',
      one: '± 1 天',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return '您的平均周期长度为 $n 天。';
  }

  @override
  String insightAvgPeriod(int n) {
    return '您的经期通常持续约 $n 天。';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return '在过去的 $n 次经期中，您在 $k 期间记录了 $symptom。';
  }

  @override
  String insightVaries(int n) {
    return '您的周期长度波动幅度高达 $n 天。';
  }

  @override
  String get insightUnusual =>
      '您最近的周期不在通常的 21–45 天范围内。这对您来说可能是正常的 —— 如果这种情况持续发生，建议咨询医生。';

  @override
  String get insightsEmpty => '记录两次经期以查看您的首次周期洞察。';

  @override
  String get recentCycles => '近期周期';

  @override
  String cycleBarLabel(String date, int n) {
    return '周期开始于 $date：$n 天';
  }

  @override
  String get currentCycle => '现在';

  @override
  String get commonSymptoms => '常见症状';

  @override
  String get moodPatterns => '情绪';

  @override
  String get energyPatterns => '精力';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次',
      one: '一次',
    );
    return '$_temp0';
  }

  @override
  String get listen => '聆听';

  @override
  String get cycleHistory => '周期历史';

  @override
  String get notDiagnosis => '这些是基于您记录的内容得出的模式，并非医学结论。';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天经期',
      one: '1 天经期',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => '进行中';

  @override
  String get deletePeriodQ => '删除这次经期？';

  @override
  String get deletePeriodBody => '这将删除记录并更新您的预测。';

  @override
  String get periodDeleted => '经期已删除';

  @override
  String get editPeriod => '编辑经期';

  @override
  String get startDate => '开始';

  @override
  String get endDate => '结束';

  @override
  String get noEndYet => '尚未结束';

  @override
  String get healthReport => '健康报告';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => '正在聆听…';

  @override
  String get voiceTapToSpeak => '点击花朵进行语音输入';

  @override
  String get voiceThinking => '请稍候…';

  @override
  String get voiceTypeInstead => '改为输入';

  @override
  String get voiceTypeHint => '例如：我的经期今天开始了';

  @override
  String get voiceStop => '停止';

  @override
  String get voiceRepeat => '重复';

  @override
  String get voiceStopSpeaking => '停止说话';

  @override
  String get voiceUnavailable => '此设备目前无法使用语音功能。您可以改为输入。';

  @override
  String get voiceMicDenied => '麦克风权限已关闭。您可以改为输入，或在手机设置中允许使用麦克风。';

  @override
  String get voiceOnDevice => '语音处理将在本手机上完成。';

  @override
  String get voiceProvider =>
      '语音由您手机的语音服务（Google 或 Apple）处理，可能会使用互联网。BloomCycle 绝不会存储您的音频或说话内容。';

  @override
  String get voiceExamples => '试着说';

  @override
  String get voiceEx1 => '我今天经期开始了';

  @override
  String get voiceEx2 => '我下一次经期是什么时候？';

  @override
  String get voiceEx3 => '我痛经';

  @override
  String get voiceEx4 => '提前两天提醒我';

  @override
  String get rNotUnderstood => '抱歉，我没听清。您可以说“我今天经期开始了”或“我的下次经期是什么时候？”';

  @override
  String rPeriodStarted(String when) {
    return '明白了。我已经记录了您的经期从 $when 开始。请多保重。';
  }

  @override
  String rPeriodEnded(String when) {
    return '好的，我已经记录了您的经期在 $when 结束。';
  }

  @override
  String get rNoOpenPeriod => '我没有找到正在进行的经期记录。您想先记录一个吗？';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '预计您的下次经期将在 $n 天后开始，大约在 $date。',
      one: '预计您的下次经期将在 1 天后开始，大约在 $date。',
      zero: '预计您的下次经期将在今天左右开始，大约在 $date。',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return '您的下次经期可能在 $from 到 $to 之间开始。我仍在学习您的周期规律。';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '大约还剩 $n 天。',
      one: '大约还剩 1 天。',
      zero: '您的经期可能今天开始。',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '您的经期可能稍微晚了 —— 比预计晚了 $n 天。',
      one: '您的经期可能稍微晚了 —— 比预计晚了 1 天。',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return '您正处于经期的第 $n 天。';
  }

  @override
  String get rNoData => '我还没有足够的信息。经期开始时请记录，我会开始进行预测。';

  @override
  String get rPaused => '预测目前已暂停。';

  @override
  String get rDiscreet => '已在屏幕上显示。';

  @override
  String rLoggedSymptom(String what) {
    return '已记录：今天有 $what。希望你早日康复。';
  }

  @override
  String rLoggedMood(String what) {
    return '已记录你感觉 $what。';
  }

  @override
  String rLoggedFlow(String what) {
    return '好的，已记录今天的 $what 量。';
  }

  @override
  String get rLoggedSpotting => '已记录点滴出血。';

  @override
  String get rAskTime => '你想在什么时候收到提醒？';

  @override
  String get rAskDays => '我应该在经期前几天提醒您？';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '您的提醒已设置为 $time，即预计经期前 $n 天。',
      one: '您的提醒已设置为 $time，即预计经期前 1 天。',
      zero: '您的提醒已设置为 $time，即预计经期的当天。',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return '正在打开 $screen。';
  }

  @override
  String get rPrivateOn => '隐私模式已开启。通知和语音提醒不会提及您的周期。';

  @override
  String get rUndone => '完成 — 我已撤销该操作。';

  @override
  String get rNothingToUndo => '没有可以撤销的内容。';

  @override
  String get rCancelled => '好的，已取消。';

  @override
  String get rSaved => '已保存。';

  @override
  String get rHelp => '您可以记录经期、询问预计时间、记录感受、设置提醒或打开任何页面。可以尝试说“我头痛”或“显示我的日历”。';

  @override
  String get rReportIntro => '这是您的摘要。';

  @override
  String get rChangeSound => '这里是提醒音。点击其中一个即可试听。';

  @override
  String get remindersTitle => '提醒';

  @override
  String get remindersEmpty => '温柔提醒，仅在您需要时。';

  @override
  String get newReminder => '新建提醒';

  @override
  String get editReminder => '编辑提醒';

  @override
  String get reminderType => '提醒内容？';

  @override
  String get kindUpcoming => '经期前';

  @override
  String get kindStart => '预计经期日';

  @override
  String get kindEndCheckin => '经期结束记录';

  @override
  String get kindDailyLog => '每日记录';

  @override
  String get kindHydration => '喝水';

  @override
  String get kindMedication => '服药';

  @override
  String get kindWellness => '属于我的时刻';

  @override
  String get kindCustom => '自定义';

  @override
  String get kindFertile => '易孕期 (估算)';

  @override
  String get whenLabel => '时间？';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天前',
      one: '1 天前',
      zero: '在预计日期',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => '每天';

  @override
  String get onDate => '指定日期';

  @override
  String get timeLabel => '时间';

  @override
  String get deliveryLabel => '您希望如何接收提醒？';

  @override
  String get soundLabel => '声音';

  @override
  String get labelLabel => '名称 (可选)';

  @override
  String get medicationHint => '例如：铁剂';

  @override
  String get reminderSaved => '提醒已保存';

  @override
  String get reminderDeleted => '提醒已删除';

  @override
  String get deleteReminderQ => '要删除此提醒吗？';

  @override
  String get notifPermissionDenied =>
      'BloomCycle 的通知已关闭，因此无法显示提醒。您可以在手机设置中开启它们。';

  @override
  String get openPhoneSettings => '打开手机设置';

  @override
  String get notificationHistory => '通知历史';

  @override
  String get historyEmpty => '您收到的提醒将显示在这里。';

  @override
  String get histDelivered => '已送达';

  @override
  String get histOpened => '已打开';

  @override
  String get histSnoozed => '已稍后提醒';

  @override
  String get histDismissed => '已忽略';

  @override
  String get diagnostics => '检查提醒';

  @override
  String get diagNotifications => '允许通知';

  @override
  String get diagExact => '精准时间 (闹钟与提醒)';

  @override
  String get diagExactHint => '如果不开启，Android 为了节省电量可能会延迟几分钟发送提醒。';

  @override
  String get diagPending => '计划提醒';

  @override
  String get diagTimezone => '时区';

  @override
  String get diagBattery => '如果提醒延迟到达，请在手机设置中将 BloomCycle 的电池使用设置为“不受限制”。';

  @override
  String get diagIosFocus =>
      '在 iPhone 上，“专注模式”和“静音模式”可能会隐藏或静音提醒。您可以在专注模式设置中允许 BloomCycle。';

  @override
  String get sendTest => '发送测试提醒';

  @override
  String get testSent => '测试提醒已发送';

  @override
  String get allow => '允许';

  @override
  String get on => '开启';

  @override
  String get off => '关闭';

  @override
  String get unknown => '未知';

  @override
  String get quietHours => '免打扰时间';

  @override
  String get quietHoursHint => '在静音时段内的提醒将在静音时段结束后送达。';

  @override
  String get from => '从';

  @override
  String get to => '至';

  @override
  String get snooze => '稍后 1 小时';

  @override
  String get dismiss => '忽略';

  @override
  String get soundsTitle => '提醒铃声';

  @override
  String get sndGentleBell => '柔和铃声';

  @override
  String get sndFlowerChime => '花朵鸣响';

  @override
  String get sndMorningBirds => '晨鸟';

  @override
  String get sndSoftPiano => '柔和钢琴';

  @override
  String get sndWaterDrops => '水滴';

  @override
  String get sndRain => '雨声';

  @override
  String get sndOceanWaves => '海浪';

  @override
  String get sndBambooChime => '竹铃';

  @override
  String get sndGardenBreeze => '花园微风';

  @override
  String get sndCalmMelody => '宁静旋律';

  @override
  String get sndStandardAlert => '标准提示音';

  @override
  String get preview => '播放';

  @override
  String get nDiscreet => '给您的一点小提醒。';

  @override
  String get nVoiceDiscreet => '嗨，您有一个 BloomCycle 提醒。';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '您的下次经期预计在 $n 天后。',
      one: '您的下次经期预计在明天。',
      zero: '您的经期可能今天开始。',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => '经期结束了吗？点击更新。';

  @override
  String get nDailyLog => '今天感觉如何？';

  @override
  String get nHydration => '该喝杯水了 💧';

  @override
  String get nWellness => '给自己一点放松的时间。';

  @override
  String get nFertileExplicit => '您的预计易孕期即将开始。';

  @override
  String get nTestBody => '这就是您的提醒样式。';

  @override
  String channelName(String sound) {
    return '$sound 个提醒';
  }

  @override
  String get settingsTitle => '设置';

  @override
  String get secCycle => '您的周期';

  @override
  String get secReminders => '提醒';

  @override
  String get secVoice => '语音';

  @override
  String get secLook => '外观与感觉';

  @override
  String get secPrivacy => '隐私与数据';

  @override
  String get secLearn => '了解';

  @override
  String get secAbout => '关于';

  @override
  String get cycleSettings => '周期设置';

  @override
  String get nickname => '我们该如何称呼您？';

  @override
  String get nicknameHint => '可选';

  @override
  String get usualPeriodLength => '通常经期长度';

  @override
  String get usualCycleLength => '通常周期长度';

  @override
  String get pausePredictions => '暂停预测';

  @override
  String get pausePredictionsHint => '适用于怀孕、产后、荷尔蒙变化，或任何您不想看到预测的时间。';

  @override
  String get pauseReason => '原因（可选，私密）';

  @override
  String get reasonPregnancy => '怀孕';

  @override
  String get reasonPostpartum => '产后';

  @override
  String get reasonHormonal => '激素变化';

  @override
  String get reasonOther => '其他';

  @override
  String get showPhases => '显示周期阶段';

  @override
  String get fertileWindow => '显示易孕期预测';

  @override
  String get fertileWindowHint => '默认关闭。日历预测不可用于避孕，且不能确认排卵。';

  @override
  String get fertileConsentTitle => '关于易孕期估算';

  @override
  String get fertileConsentBody => '这些是基于您过去周期的日历预测。它们可能会有几天的误差，绝不能用于避孕或确认排卵。';

  @override
  String get iUnderstand => '我明白了';

  @override
  String get voiceSettings => '语音设置';

  @override
  String get voiceFeedback => '语音回复';

  @override
  String get voiceSpeed => '说话速度';

  @override
  String get voiceSlow => '较慢';

  @override
  String get voiceFast => '较快';

  @override
  String get voicePick => '语音';

  @override
  String get voiceDefault => '手机默认';

  @override
  String get voiceTest => '嗨！我是 BloomCycle。你今天感觉怎么样？';

  @override
  String get voiceOnDeviceOnly => '仅使用设备端语音';

  @override
  String get voiceOnDeviceOnlyHint => '如果您的手机无法离线识别语音，语音功能将被关闭，而不是使用在线服务。';

  @override
  String get voiceLangNote => '当您的手机支持时，语音将使用应用的语言。';

  @override
  String get appearance => '外观';

  @override
  String get theme => '主题';

  @override
  String get thCherry => '樱花';

  @override
  String get thLavender => '薰衣草之梦';

  @override
  String get thPeach => '桃色绽放';

  @override
  String get thMint => '薄荷花园';

  @override
  String get thOcean => '海洋微风';

  @override
  String get thCream => '极简奶油';

  @override
  String get thMidnight => '午夜绽放';

  @override
  String get darkMode => '深色模式';

  @override
  String get modeSystem => '匹配手机';

  @override
  String get modeLight => '少量';

  @override
  String get modeDark => '深色';

  @override
  String get highContrast => '高对比度';

  @override
  String get reduceMotion => '减少动态效果';

  @override
  String get handedness => '麦克风按钮位置';

  @override
  String get rightHand => '右侧';

  @override
  String get leftHand => '左侧';

  @override
  String get textSizeNote => '文本随手机字体大小设置调整。';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '匹配手机';

  @override
  String get translationNote => '除英语以外的翻译正等待专业审核。';

  @override
  String get privacySecurity => '隐私与安全';

  @override
  String get privateMode => '私密提醒';

  @override
  String get privateModeHint => '通知会显示“给您的一点提醒”，绝不会提及您的经期。';

  @override
  String get explicitConsentTitle => '在通知中显示周期详情？';

  @override
  String get explicitConsentBody => '任何看到您锁屏的人都可能读到诸如 \"您的下次经期预计在三天后。\" 之类的消息。';

  @override
  String get speakSensitive => '朗读周期详情';

  @override
  String get speakSensitiveHint => '关闭时，BloomCycle 会在屏幕上显示周期详情，但不会大声读出来。';

  @override
  String get speakConsentTitle => '大声读出周期详情？';

  @override
  String get speakConsentBody => '您身边的人可能会听到诸如 \"您的下次经期预计在三天后开始。\" 之类的话。';

  @override
  String get appLock => '应用锁';

  @override
  String get lockNone => '关闭';

  @override
  String get lockBiometric => '指纹 / 面部';

  @override
  String get lockPin => 'PIN 码';

  @override
  String get lockTimeout => '锁定时间';

  @override
  String get immediately => '立即';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分钟',
      one: '1 分钟',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => '在最近应用中隐藏应用预览';

  @override
  String get biometricUnavailable => '此手机未设置指纹或面部解锁。';

  @override
  String get setPin => '设置 4–6 位 PIN 码';

  @override
  String get confirmPin => '再次输入';

  @override
  String get pinMismatch => 'PIN 码不匹配。请重试。';

  @override
  String get enterPin => '输入您的 PIN 码';

  @override
  String get wrongPin => 'PIN 码错误。';

  @override
  String get unlock => '解锁';

  @override
  String get unlockReason => '解锁 BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle 已锁定';

  @override
  String get forgotPin => '忘记 PIN 码？';

  @override
  String get forgotPinBody =>
      '出于隐私保护，无法找回遗忘的 PIN 码。您可以清除此手机上的 BloomCycle 数据并重新开始。';

  @override
  String get eraseAndReset => '清除并重新开始';

  @override
  String get consentHistory => '您的选择';

  @override
  String get consentGranted => '已允许';

  @override
  String get consentWithdrawn => '已关闭';

  @override
  String get conSpoken => '语音播报周期详情';

  @override
  String get conExplicit => '详细通知';

  @override
  String get conFertility => '易孕期预测';

  @override
  String get conExport => '已分享导出文件';

  @override
  String get voiceProcessing => '语音处理';

  @override
  String get dataStaysHere =>
      '您的记录已加密，且仅存储在此手机上。BloomCycle 没有账户、没有广告、没有分析，也没有存储您数据的服务器。';

  @override
  String get yourData => '您的数据';

  @override
  String get exportTitle => '导出与报告';

  @override
  String get exportFormat => '格式';

  @override
  String get fmtPdf => 'PDF 报告';

  @override
  String get fmtCsv => '电子表格 (CSV)';

  @override
  String get fmtJson => '备份文件 (JSON)';

  @override
  String get exportRange => '日期范围';

  @override
  String get rangeEverything => '全部';

  @override
  String get exportInclude => '包含';

  @override
  String get incPeriods => '经期历史';

  @override
  String get incCycles => '周期和经期长度';

  @override
  String get incFlow => '经血量';

  @override
  String get incSymptoms => '症状与情绪';

  @override
  String get incNotes => '私密笔记';

  @override
  String get exportButton => '创建并分享';

  @override
  String get exportConfirmTitle => '分享此报告？';

  @override
  String get exportConfirmBody => '其中包含您的个人健康记录。它只会发送到您在下一步选择的位置。';

  @override
  String get reportTitle => 'BloomCycle 健康报告';

  @override
  String get reportDisclaimer => '用户记录的观察结果和估计值。并非医疗诊断。';

  @override
  String reportGenerated(String date) {
    return '创建于 $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return '涵盖 $from – $to';
  }

  @override
  String get colStart => '开始';

  @override
  String get colEnd => '结束';

  @override
  String get colDays => '经期天数';

  @override
  String get colCycle => '周期长度';

  @override
  String get colFlow => '经血量最多';

  @override
  String get backupRestore => '备份与恢复';

  @override
  String get backupHint => '创建一个加密备份，并将其保存在安全的地方，例如您自己的云端硬盘。';

  @override
  String get backupPassphrase => '备份密码';

  @override
  String get backupPassphraseHint => '至少 8 个字符。您在恢复时会需要它 —— 无法找回。';

  @override
  String get createBackup => '创建加密备份';

  @override
  String get restoreBackup => '从备份恢复';

  @override
  String get restoreConfirmTitle => '恢复此备份？';

  @override
  String get restoreConfirmBody => '这将用备份中的记录替换此手机上的记录。';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已恢复 $n 次经期',
      one: '已恢复 1 次经期',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed => '无法恢复该文件。请检查密码并确认其为 BloomCycle 备份。';

  @override
  String get passwordTooShort => '请使用至少8个字符。';

  @override
  String get deleteAll => '删除我的所有数据';

  @override
  String get deleteAllHint => '将擦除此手机上的所有记录、提醒和设置。';

  @override
  String get deleteAllTitle => '删除全部？';

  @override
  String get deleteAllBody =>
      '此手机上的所有经期、日志、笔记、提醒和设置都将被擦除。此操作无法撤销。您在其他地方保存的备份不受影响。';

  @override
  String get deleteAllType => '输入 DELETE 以确认';

  @override
  String get deleteAllDone => '一切已擦除。';

  @override
  String get learnTitle => '了解';

  @override
  String get reviewPending => '教育内容 — 待医疗审核。不构成医疗建议。';

  @override
  String get seeDoctorTitle => '何时就医';

  @override
  String get help => '帮助与支持';

  @override
  String get helpBody =>
      'BloomCycle 可离线使用。如果提醒未送达，请打开“提醒检查”。如有其他问题，请发送邮件至 support@baniantreee.com。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get terms => '使用条款';

  @override
  String get medicalDisclaimer => '医疗免责声明';

  @override
  String version(String v) {
    return '版本 $v';
  }

  @override
  String get shortcutLog => '记录经期';

  @override
  String get shortcutAsk => '问问 BloomCycle';

  @override
  String get errorGeneric => '出错了。请稍后再试。';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => '中心';
}
