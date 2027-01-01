// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class LJa extends L {
  LJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => '自分のペースで咲こう。';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'BloomCycle へようこそ';

  @override
  String get onbWelcomeBody => 'あなたのあらゆるフェーズに、少しのケアを。';

  @override
  String get onbWelcomePrivacy => 'アカウント作成は不要です。すべてこの端末内に保存されます。';

  @override
  String get onbStart => '始めましょう';

  @override
  String get onbLastTitle => '前回の生理はいつ始まりましたか？';

  @override
  String get onbLastHint => '日付をタップしてください。大まかな予測でも大丈夫です。';

  @override
  String get onbLastDontRemember => '覚えていません';

  @override
  String get onbLengthTitle => '生理は通常、何日間続きますか？';

  @override
  String get onbCycleTitle => '生理周期は通常、何日間ですか？';

  @override
  String get onbCycleHint => 'ある生理の初日から、次の生理の初日までを数えます。';

  @override
  String get notSure => 'よくわかりません';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 日',
      one: '1 日',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'どのような方法で通知を受け取りたいですか？';

  @override
  String get onbRemindHint => 'いつでも変更できます。';

  @override
  String get styleSound => 'サウンド';

  @override
  String get styleVoice => '音声';

  @override
  String get styleVibration => 'バイブレーション';

  @override
  String get styleSilent => 'サイレント通知';

  @override
  String get onbReadyTitle => '準備は万端です！';

  @override
  String get onbReadyBody => '好きな時に、好きな内容を記録しましょう。記録を続けるほど、予測の精度が上がります。';

  @override
  String get onbOpen => 'BloomCycle を開く';

  @override
  String get next => '次へ';

  @override
  String get skip => 'スキップ';

  @override
  String get back => '戻る';

  @override
  String get done => '完了';

  @override
  String get save => '保存';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get edit => '編集';

  @override
  String get undo => '元に戻す';

  @override
  String get close => '閉じる';

  @override
  String get yes => 'はい';

  @override
  String get no => 'いいえ';

  @override
  String get continueLabel => '続行';

  @override
  String get learnMore => '詳細を見る';

  @override
  String get navToday => '今日';

  @override
  String get navCalendar => 'カレンダー';

  @override
  String get navInsights => 'インサイト';

  @override
  String get navSettings => '設定';

  @override
  String get askBloom => 'BloomCycleに聞くだけ';

  @override
  String get voiceButtonLabel => '音声アシスタント';

  @override
  String get goodMorning => 'おはよう';

  @override
  String get goodAfternoon => 'こんにちは';

  @override
  String get goodEvening => 'こんばんは';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return '生理 $n 日目です。';
  }

  @override
  String cycleDayLine(int n) {
    return '周期 $n 日目';
  }

  @override
  String get takeItEasy => '今日は自分のペースで過ごしてね。';

  @override
  String get notifications => '通知';

  @override
  String get nextExpectedIn => '次の生理予定日：';

  @override
  String get nextWindow => '次の生理は次の期間に始まる可能性があります';

  @override
  String nextAround(String date) {
    return '約 $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => '生理はいつ始まってもおかしくありません';

  @override
  String get maybeLate => '生理が少し遅れる可能性があります';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 日遅れています',
      one: '予定より 1 日遅れています',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle => 'ストレス、旅行、睡眠など、周期が変わる理由はさまざまです。不安な場合は、医師に相談してください。';

  @override
  String onPeriodTitle(int n) {
    return '生理 $n 日目';
  }

  @override
  String get logEndHint => '終わったら「生理終了」をタップしてください。';

  @override
  String get noDataTitle => 'あなたのリズムを記録しましょう';

  @override
  String get noDataBody => '生理が来たら記録してください。BloomCycle が学習を開始します。';

  @override
  String get pausedTitle => '予測は停止しています';

  @override
  String get pausedBody => '記録は引き続き可能です。予測を再開するには「設定」で行ってください。';

  @override
  String get learningNote => 'あなたのリズムを学習中です。記録が増えるにつれて、予測が変わる場合があります。';

  @override
  String get estimateNote => '記録に基づいた推定であり、保証ではありません。';

  @override
  String get irregularNote => '周期に変動があるため、この範囲は広くなっています。';

  @override
  String get logPeriod => '生理を記録';

  @override
  String get periodEnded => '生理終了';

  @override
  String get phaseMenstrual => '生理';

  @override
  String get phaseFollicular => '卵胞期';

  @override
  String get phaseOvulation => '排卵日（予測）';

  @override
  String get phaseLuteal => '黄体期';

  @override
  String get currentPhase => '現在のフェーズ';

  @override
  String get avgCycleShort => '平均周期';

  @override
  String get howFeeling => '今日の気分はどう？';

  @override
  String get logMore => 'もっと見る';

  @override
  String get upcomingReminder => '次のリマインダー';

  @override
  String get noReminders => 'リマインダーなし';

  @override
  String get addReminder => 'リマインダーを追加';

  @override
  String get water => '水分補給';

  @override
  String get sleep => '睡眠';

  @override
  String get energy => 'エネルギー';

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
  String get tapToLog => 'タップして記録';

  @override
  String get energyLow => '低';

  @override
  String get energyOk => '普通';

  @override
  String get energyHigh => '高';

  @override
  String get logPeriodTitle => '生理を記録';

  @override
  String get periodStartedOn => '開始日';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get pickDate => '日付を選択';

  @override
  String get flow => '経血量';

  @override
  String get flowLight => '少量';

  @override
  String get flowMedium => '中程度';

  @override
  String get flowHeavy => '多い';

  @override
  String get flowVeryHeavy => '非常に多い';

  @override
  String get spotting => '少量出血';

  @override
  String get spottingHint => '少量の出血は、生理とは別に記録されます。';

  @override
  String get periodLogged => '生理を記録しました。今日はご自身を大切に。';

  @override
  String get periodEndedSaved => '生理終了を保存しました。';

  @override
  String alreadyOnPeriod(String date) {
    return '$date に始まった生理は既に記録されています。';
  }

  @override
  String get dateInFuture => '将来の生理を記録することはできません。';

  @override
  String get heavyCare =>
      '非常に激しい出血（1時間ごとにパッドやタンポンを交換する必要がある）や、めまいがする場合は、すぐに医師に相談してください。';

  @override
  String get feelingsTitle => '今日の気分はどうですか？';

  @override
  String get mood => '気分';

  @override
  String get symptoms => '症状';

  @override
  String get lifestyle => 'ライフスタイル';

  @override
  String get notes => 'プライベートメモ';

  @override
  String get notesHint => 'あなただけが見られます。';

  @override
  String get severity => 'どのくらい強い？';

  @override
  String get mild => '軽度';

  @override
  String get moderate => '中程度';

  @override
  String get severe => '重度';

  @override
  String get addCustomSymptom => '自分で追加';

  @override
  String get customSymptomHint => '例：足の痛み';

  @override
  String get saved => '保存済み';

  @override
  String get severePainCare => '日常生活に支障をきたすような激しい痛みは、医師に相談する価値があります。';

  @override
  String get exercise => '運動';

  @override
  String get appetite => '食欲';

  @override
  String get cravings => '食欲（渇望）';

  @override
  String minutes(int n) {
    return '$n 分';
  }

  @override
  String get moodHappy => '幸せ';

  @override
  String get moodCalm => '穏やか';

  @override
  String get moodEnergetic => 'エネルギッシュ';

  @override
  String get moodEmotional => '情緒不安定';

  @override
  String get moodSad => '悲しい';

  @override
  String get moodIrritated => 'イライラ';

  @override
  String get moodStressed => 'ストレス';

  @override
  String get moodTired => '疲れ';

  @override
  String get symCramps => '生理痛';

  @override
  String get symHeadache => '頭痛';

  @override
  String get symBackPain => '腰痛';

  @override
  String get symBloating => '膨満感';

  @override
  String get symAcne => 'ニキビ';

  @override
  String get symFatigue => '倦怠感';

  @override
  String get symNausea => '吐き気';

  @override
  String get symBreastTenderness => '乳房の張り';

  @override
  String get symDizziness => 'めまい';

  @override
  String get calendarTitle => 'カレンダー';

  @override
  String get jumpToday => '今日';

  @override
  String get prevMonth => '先月';

  @override
  String get nextMonth => '来月';

  @override
  String get legendRecorded => '生理';

  @override
  String get legendPredicted => '予測';

  @override
  String get legendSpotting => '少量出血';

  @override
  String get legendSymptoms => '記録済み';

  @override
  String get legendReminder => 'リマインダー';

  @override
  String get legendFertile => '妊娠しやすい時期 (予測)';

  @override
  String get daySummaryEmpty => 'この日の記録はありません。';

  @override
  String get logThisDay => '気分を記録';

  @override
  String get startPeriodHere => '生理開始日';

  @override
  String get endPeriodHere => '生理終了日';

  @override
  String get predictedDay => '予定生理日';

  @override
  String get fertileDay => '妊娠しやすい時期予測 — 避妊には使用しないでください';

  @override
  String get cellRecorded => '生理';

  @override
  String get cellPredicted => '予定生理';

  @override
  String get cellSpotting => '少量の出血';

  @override
  String get cellLogged => 'メモあり';

  @override
  String get cellToday => '今日';

  @override
  String get insightsTitle => 'インサイト';

  @override
  String get range3 => '3ヶ月';

  @override
  String get range6 => '6ヶ月';

  @override
  String get range12 => '1年';

  @override
  String get rangeAll => 'すべて';

  @override
  String get avgCycle => '平均周期';

  @override
  String get avgPeriod => '平均生理期間';

  @override
  String get variability => '変動';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n 日',
      one: '± 1 日',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return '平均周期の長さは $n 日です。';
  }

  @override
  String insightAvgPeriod(int n) {
    return '生理は通常 $n 日前後続きます。';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return '過去 $n 回の生理のうち、$k の期間に $symptom を記録しました。';
  }

  @override
  String insightVaries(int n) {
    return '周期の長さが最大 $n 日変動しています。';
  }

  @override
  String get insightUnusual =>
      '最近の周期が通常の21〜45日の範囲外です。これは個人差として正常な場合もありますが、続く場合は医師に相談することをお勧めします。';

  @override
  String get insightsEmpty => '2回の生理を記録して、最初の周期インサイトを確認しましょう。';

  @override
  String get recentCycles => '最近の周期';

  @override
  String cycleBarLabel(String date, int n) {
    return '周期開始 $date：$n 日間';
  }

  @override
  String get currentCycle => '今';

  @override
  String get commonSymptoms => 'よくある症状';

  @override
  String get moodPatterns => '気分';

  @override
  String get energyPatterns => 'エネルギー';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String get listen => '聴く';

  @override
  String get cycleHistory => '周期履歴';

  @override
  String get notDiagnosis => 'これらは記録に基づいたパターンであり、医学的な結論ではありません。';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 日間の生理',
      one: '生理 1 日目',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => '継続中';

  @override
  String get deletePeriodQ => 'この生理を削除しますか？';

  @override
  String get deletePeriodBody => 'これにより記録が削除され、予測が更新されます。';

  @override
  String get periodDeleted => '生理が削除されました';

  @override
  String get editPeriod => '生理を編集';

  @override
  String get startDate => '開始';

  @override
  String get endDate => '終了';

  @override
  String get noEndYet => '未終了';

  @override
  String get healthReport => '健康レポート';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => '聴いています…';

  @override
  String get voiceTapToSpeak => '花をタップして話してください';

  @override
  String get voiceThinking => '少々お待ちください…';

  @override
  String get voiceTypeInstead => '入力に切り替え';

  @override
  String get voiceTypeHint => '例：今日から生理が始まりました';

  @override
  String get voiceStop => '停止';

  @override
  String get voiceRepeat => '繰り返す';

  @override
  String get voiceStopSpeaking => '話すのを止める';

  @override
  String get voiceUnavailable => 'このデバイスでは現在音声が利用できません。代わりに文字入力が可能です。';

  @override
  String get voiceMicDenied =>
      'マイクへのアクセスがオフになっています。代わりに文字入力するか、電話の設定でマイクを許可してください。';

  @override
  String get voiceOnDevice => '音声はこの電話で処理されます。';

  @override
  String get voiceProvider =>
      '音声はスマートフォンの音声サービス（Google または Apple）によって処理され、インターネットを使用する場合があります。BloomCycle は音声や会話内容を保存しません。';

  @override
  String get voiceExamples => '言ってみてください';

  @override
  String get voiceEx1 => '今日から生理が始まりました';

  @override
  String get voiceEx2 => '次の生理はいつですか？';

  @override
  String get voiceEx3 => '生理痛があります';

  @override
  String get voiceEx4 => '2日前にリマインド';

  @override
  String get rNotUnderstood =>
      'すみません、聞き取れませんでした。「今日から生理が始まりました」や「次の生理はいつですか？」のように言ってみてください。';

  @override
  String rPeriodStarted(String when) {
    return '了解しました。$when からの生理開始を記録しました。お大事に。';
  }

  @override
  String rPeriodEnded(String when) {
    return 'わかりました。$when に生理が終わったことを記録しました。';
  }

  @override
  String get rNoOpenPeriod => '進行中の生理が見つかりませんでした。先に記録を付けますか？';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '次回の生理は $n 日後、$date ごろに始まる予定です。',
      one: '次回の生理は 1 日後、$date ごろに始まる予定です。',
      zero: '次回の生理は今日、$date ごろに始まる予定です。',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return '次回の生理は $from から $to の間に始まる可能性があります。まだあなたのリズムを学習中です。';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '残り約 $n 日です。',
      one: '残り約 1 日です。',
      zero: '今日、生理が始まる可能性があります。',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '生理が少し遅れている可能性があります — 予定より $n 日遅れています。',
      one: '生理が少し遅れている可能性があります — 予定より 1 日遅れています。',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return '生理 $n 日目です。';
  }

  @override
  String get rNoData => 'まだ情報が足りません。生理が始まったら記録してください。予測を開始します。';

  @override
  String get rPaused => '予測は現在一時停止しています。';

  @override
  String get rDiscreet => '画面に表示しました。';

  @override
  String rLoggedSymptom(String what) {
    return '記録しました：今日は $what ですね。お大事に。';
  }

  @override
  String rLoggedMood(String what) {
    return '「$what」と感じていることを記録しました。';
  }

  @override
  String rLoggedFlow(String what) {
    return 'わかりました。今日の $what を記録しました。';
  }

  @override
  String get rLoggedSpotting => '少量の出血を記録しました。';

  @override
  String get rAskTime => '何時にリマインドしますか？';

  @override
  String get rAskDays => '生理が始まる何日前に通知しますか？';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'リマインダーは、生理予定日の $n 日前の $time に設定されました。',
      one: 'リマインダーは、生理予定日の 1 日前の $time に設定されました。',
      zero: 'リマインダーは、生理予定日の $time に設定されました。',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return '$screen を開いています。';
  }

  @override
  String get rPrivateOn => 'プライベートモードがオンです。通知や音声リマインダーで周期に関する内容は話しません。';

  @override
  String get rUndone => '完了 — 取り消しました。';

  @override
  String get rNothingToUndo => '取り消すものはありません。';

  @override
  String get rCancelled => 'はい、キャンセルしました。';

  @override
  String get rSaved => '保存しました。';

  @override
  String get rHelp =>
      '生理の記録、予定の確認、体調の記録、リマインダーの設定、画面の表示などができます。「頭が痛い」や「カレンダーを見せて」と話しかけてみてください。';

  @override
  String get rReportIntro => 'こちらが要約です。';

  @override
  String get rChangeSound => 'リマインダー音です。タップして再生してください。';

  @override
  String get remindersTitle => 'リマインダー';

  @override
  String get remindersEmpty => '必要な時だけ、そっと通知します。';

  @override
  String get newReminder => '新しいリマインダー';

  @override
  String get editReminder => 'リマインダーを編集';

  @override
  String get reminderType => '何のために？';

  @override
  String get kindUpcoming => '生理前';

  @override
  String get kindStart => '生理予定日';

  @override
  String get kindEndCheckin => '生理終了の記録';

  @override
  String get kindDailyLog => 'デイリー記録';

  @override
  String get kindHydration => '水分補給';

  @override
  String get kindMedication => '薬の服用';

  @override
  String get kindWellness => '自分のための時間';

  @override
  String get kindCustom => 'カスタム';

  @override
  String get kindFertile => '妊娠しやすい時期 (予測)';

  @override
  String get whenLabel => 'いつ？';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n日前',
      one: '1日前',
      zero: '予定日に',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => '毎日';

  @override
  String get onDate => '特定の日付';

  @override
  String get timeLabel => '時刻';

  @override
  String get deliveryLabel => 'どのように通知を受け取りますか？';

  @override
  String get soundLabel => 'サウンド';

  @override
  String get labelLabel => '名前 (任意)';

  @override
  String get medicationHint => '例：鉄剤';

  @override
  String get reminderSaved => 'リマインダーを保存しました';

  @override
  String get reminderDeleted => 'リマインダーを削除しました';

  @override
  String get deleteReminderQ => 'このリマインダーを削除しますか？';

  @override
  String get notifPermissionDenied =>
      'BloomCycle の通知がオフになっているため、リマインダーが表示されません。端末の設定からオンにできます。';

  @override
  String get openPhoneSettings => '端末の設定を開く';

  @override
  String get notificationHistory => '通知履歴';

  @override
  String get historyEmpty => '受け取ったリマインダーがここに表示されます。';

  @override
  String get histDelivered => '配信済み';

  @override
  String get histOpened => '開封済み';

  @override
  String get histSnoozed => 'スヌーズ済み';

  @override
  String get histDismissed => '却下済み';

  @override
  String get diagnostics => 'チェックアップのリマインダー';

  @override
  String get diagNotifications => '通知を許可';

  @override
  String get diagExact => '正確なタイミング (アラームとリマインダー)';

  @override
  String get diagExactHint =>
      'これを設定しないと、Android はバッテリーを節約するためにリマインダーの配信が数分遅れることがあります。';

  @override
  String get diagPending => '予定されたリマインダー';

  @override
  String get diagTimezone => 'タイムゾーン';

  @override
  String get diagBattery =>
      'リマインダーが遅れる場合は、電話の設定で BloomCycle のバッテリー使用を「制限なし」に設定してください。';

  @override
  String get diagIosFocus =>
      'iPhone では、集中モードや消音モードによってリマインダーが非表示になったり消音されたりすることがあります。集中モードの設定で BloomCycle を許可できます。';

  @override
  String get sendTest => 'テストリマインダーを送信';

  @override
  String get testSent => 'テスト通知を送信しました';

  @override
  String get allow => '許可';

  @override
  String get on => 'オン';

  @override
  String get off => 'オフ';

  @override
  String get unknown => '不明';

  @override
  String get quietHours => '静音時間';

  @override
  String get quietHoursHint => '静かな時間帯に設定されたリマインダーは、その時間帯が終了したときに届きます。';

  @override
  String get from => '開始';

  @override
  String get to => '終了';

  @override
  String get snooze => '1時間スヌーズ';

  @override
  String get dismiss => '却下';

  @override
  String get soundsTitle => 'リマインダー音';

  @override
  String get sndGentleBell => '優しいベル';

  @override
  String get sndFlowerChime => 'フラワーチャイム';

  @override
  String get sndMorningBirds => '朝の鳥';

  @override
  String get sndSoftPiano => 'ソフトピアノ';

  @override
  String get sndWaterDrops => '水滴';

  @override
  String get sndRain => '雨';

  @override
  String get sndOceanWaves => '波の音';

  @override
  String get sndBambooChime => '竹のチャイム';

  @override
  String get sndGardenBreeze => 'ガーデンブリーズ';

  @override
  String get sndCalmMelody => '穏やかなメロディ';

  @override
  String get sndStandardAlert => '標準アラート';

  @override
  String get preview => '再生';

  @override
  String get nDiscreet => 'あなたへのちょっとしたリマインダー。';

  @override
  String get nVoiceDiscreet => 'こんにちは、BloomCycleのリマインダーがあります。';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '次の生理予定日は $n 日後です。',
      one: '次の生理予定日は明日です。',
      zero: '今日、生理が始まる可能性があります。',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin => '生理は終わりましたか？タップして更新。';

  @override
  String get nDailyLog => '今日の気分はどう？';

  @override
  String get nHydration => 'お水を飲む時間です 💧';

  @override
  String get nWellness => '自分自身のために、少し時間を過ごしましょう。';

  @override
  String get nFertileExplicit => '予定の妊娠しやすい時期がまもなく始まります。';

  @override
  String get nTestBody => 'リマインダーの表示イメージです。';

  @override
  String channelName(String sound) {
    return '$sound 個のリマインダー';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get secCycle => 'あなたの周期';

  @override
  String get secReminders => 'リマインダー';

  @override
  String get secVoice => '音声';

  @override
  String get secLook => '外観と操作感';

  @override
  String get secPrivacy => 'プライバシーとデータ';

  @override
  String get secLearn => '学ぶ';

  @override
  String get secAbout => '詳細';

  @override
  String get cycleSettings => '周期設定';

  @override
  String get nickname => 'お名前は何とお呼びすればいいですか？';

  @override
  String get nicknameHint => '任意';

  @override
  String get usualPeriodLength => '通常の生理期間';

  @override
  String get usualCycleLength => '通常の周期';

  @override
  String get pausePredictions => '予測を一時停止';

  @override
  String get pausePredictionsHint =>
      '妊娠中、出産後、ホルモンバランスの変化時、または予測を表示したくない場合に設定してください。';

  @override
  String get pauseReason => '理由 (任意、プライベート)';

  @override
  String get reasonPregnancy => '妊娠';

  @override
  String get reasonPostpartum => '出産後';

  @override
  String get reasonHormonal => 'ホルモンの変化';

  @override
  String get reasonOther => 'その他';

  @override
  String get showPhases => '周期フェーズを表示';

  @override
  String get fertileWindow => '妊娠しやすい時期予測を表示';

  @override
  String get fertileWindowHint =>
      'デフォルトはオフです。カレンダーによる予測は避妊には信頼できず、排卵を確認するものでもありません。';

  @override
  String get fertileConsentTitle => '妊娠しやすい時期予測について';

  @override
  String get fertileConsentBody =>
      'これらは過去の周期に基づいたカレンダーによる予測です。数日の誤差が生じる可能性があり、避妊や排卵の確認には使用しないでください。';

  @override
  String get iUnderstand => '了解しました';

  @override
  String get voiceSettings => '音声設定';

  @override
  String get voiceFeedback => '音声回答';

  @override
  String get voiceSpeed => '話す速度';

  @override
  String get voiceSlow => '遅め';

  @override
  String get voiceFast => '速め';

  @override
  String get voicePick => '音声';

  @override
  String get voiceDefault => '電話のデフォルト';

  @override
  String get voiceTest => 'こんにちは！BloomCycleです。今日の気分はいかがですか？';

  @override
  String get voiceOnDeviceOnly => 'デバイス上の音声のみを使用';

  @override
  String get voiceOnDeviceOnlyHint =>
      'お使いの電話がオフラインで音声を認識できない場合、オンラインサービスを使用する代わりに音声機能がオフになります。';

  @override
  String get voiceLangNote => 'お使いの電話が対応している場合、音声はアプリの言語で行われます。';

  @override
  String get appearance => '外観';

  @override
  String get theme => 'テーマ';

  @override
  String get thCherry => '桜';

  @override
  String get thLavender => 'ラベンダー・ドリーム';

  @override
  String get thPeach => 'ピーチ・ブルーム';

  @override
  String get thMint => 'ミント・ガーデン';

  @override
  String get thOcean => 'オーシャン・ブリーズ';

  @override
  String get thCream => 'ミニマル・クリーム';

  @override
  String get thMidnight => 'ミッドナイト・ブルーム';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get modeSystem => '端末に合わせる';

  @override
  String get modeLight => '少量';

  @override
  String get modeDark => 'ダーク';

  @override
  String get highContrast => '高コントラスト';

  @override
  String get reduceMotion => '動作を減らす';

  @override
  String get handedness => 'マイクボタンの側';

  @override
  String get rightHand => '右';

  @override
  String get leftHand => '左';

  @override
  String get textSizeNote => 'テキストは電話のフォントサイズ設定に従います。';

  @override
  String get language => '言語';

  @override
  String get languageSystem => '端末に合わせる';

  @override
  String get translationNote => '英語以外の翻訳は専門家による確認待ちです。';

  @override
  String get privacySecurity => 'プライバシーとセキュリティ';

  @override
  String get privateMode => 'プライベートな通知';

  @override
  String get privateModeHint => '通知には「ちょっとしたリマインダーです」と表示され、周期には一切触れません。';

  @override
  String get explicitConsentTitle => '通知に周期の詳細を表示しますか？';

  @override
  String get explicitConsentBody =>
      'ロック画面を見た人は誰でも、「次の生理は3日後に予定されています」といったメッセージを読む可能性があります。';

  @override
  String get speakSensitive => '生理周期の詳細を音声で読み上げる';

  @override
  String get speakSensitiveHint =>
      'オフの場合、BloomCycle は画面に周期の詳細を表示しますが、声に出して読み上げることはありません。';

  @override
  String get speakConsentTitle => '周期の詳細を声に出して読み上げますか？';

  @override
  String get speakConsentBody => '近くにいる人が「次の生理は3日後に始まる予定です」といった声を聞く可能性があります。';

  @override
  String get appLock => 'アプリロック';

  @override
  String get lockNone => 'オフ';

  @override
  String get lockBiometric => '指紋 / 顔認証';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'ロック解除までの時間';

  @override
  String get immediately => 'すぐに';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 分',
      one: '1 分',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview => '最近使ったアプリでアプリのプレビューを非表示にする';

  @override
  String get biometricUnavailable => 'この端末では指紋または顔認証が設定されていません。';

  @override
  String get setPin => '4〜6桁のPINを設定';

  @override
  String get confirmPin => 'もう一度入力';

  @override
  String get pinMismatch => 'PINが一致しません。もう一度お試しください。';

  @override
  String get enterPin => 'PINを入力してください';

  @override
  String get wrongPin => 'PINが正しくありません。';

  @override
  String get unlock => 'ロック解除';

  @override
  String get unlockReason => 'BloomCycleを解除';

  @override
  String get lockedTitle => 'BloomCycleはロックされています';

  @override
  String get forgotPin => 'PINを忘れましたか？';

  @override
  String get forgotPinBody =>
      'プライバシー保護のため、忘れたPINを復元することはできません。この端末のBloomCycleデータを消去して、最初からやり直すことができます。';

  @override
  String get eraseAndReset => '消去してやり直す';

  @override
  String get consentHistory => 'あなたの選択';

  @override
  String get consentGranted => '許可済み';

  @override
  String get consentWithdrawn => 'オフ';

  @override
  String get conSpoken => '周期詳細の音声読み上げ';

  @override
  String get conExplicit => '詳細な通知';

  @override
  String get conFertility => '妊娠しやすい時期の予測';

  @override
  String get conExport => 'エクスポートを共有しました';

  @override
  String get voiceProcessing => '音声処理';

  @override
  String get dataStaysHere =>
      '記録は暗号化され、この端末にのみ保存されます。BloomCycleにはアカウント、広告、分析、およびデータを保持するサーバーはありません。';

  @override
  String get yourData => 'あなたのデータ';

  @override
  String get exportTitle => 'エクスポートとレポート';

  @override
  String get exportFormat => '形式';

  @override
  String get fmtPdf => 'PDFレポート';

  @override
  String get fmtCsv => 'スプレッドシート (CSV)';

  @override
  String get fmtJson => 'バックアップファイル (JSON)';

  @override
  String get exportRange => '日付範囲';

  @override
  String get rangeEverything => 'すべて';

  @override
  String get exportInclude => '含める';

  @override
  String get incPeriods => '生理の履歴';

  @override
  String get incCycles => '周期と生理の長さ';

  @override
  String get incFlow => '経血量';

  @override
  String get incSymptoms => '症状と気分';

  @override
  String get incNotes => 'プライベートメモ';

  @override
  String get exportButton => '作成して共有';

  @override
  String get exportConfirmTitle => 'このレポートを共有しますか？';

  @override
  String get exportConfirmBody => '個人の健康記録が含まれています。次の画面で選んだ場所にだけ送られます。';

  @override
  String get reportTitle => 'BloomCycle 健康レポート';

  @override
  String get reportDisclaimer => 'ユーザーが記録した観察事項と推定値です。医学的診断ではありません。';

  @override
  String reportGenerated(String date) {
    return '$date に作成';
  }

  @override
  String reportPeriod(String from, String to) {
    return '$from ～ $to をカバー';
  }

  @override
  String get colStart => '開始';

  @override
  String get colEnd => '終了';

  @override
  String get colDays => '生理日数';

  @override
  String get colCycle => '周期の長さ';

  @override
  String get colFlow => '最も多い経血量';

  @override
  String get backupRestore => 'バックアップと復元';

  @override
  String get backupHint => '独自のクラウドドライブなど、安全な場所に保管できる暗号化されたバックアップを作成します。';

  @override
  String get backupPassphrase => 'バックアップパスワード';

  @override
  String get backupPassphraseHint => '8文字以上。復元時に必要です。忘れると復元できません。';

  @override
  String get createBackup => '暗号化バックアップを作成';

  @override
  String get restoreBackup => 'バックアップから復元';

  @override
  String get restoreConfirmTitle => 'このバックアップを復元しますか？';

  @override
  String get restoreConfirmBody => 'これにより、この電話の記録がバックアップの内容に置き換わります。';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 回の生理を復元しました',
      one: '1 回の生理を復元しました',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'ファイルを復元できませんでした。パスワードと、それが BloomCycle のバックアップであることを確認してください。';

  @override
  String get passwordTooShort => '8文字以上で入力してね。';

  @override
  String get deleteAll => 'すべてのデータを削除';

  @override
  String get deleteAllHint => 'この電話からすべての記録、リマインダー、設定を消去します。';

  @override
  String get deleteAllTitle => 'すべて削除しますか？';

  @override
  String get deleteAllBody =>
      'すべての生理周期、ログ、メモ、リマインダー、設定がこの電話から消去されます。これは取り消せません。他の場所に保存したバックアップには影響しません。';

  @override
  String get deleteAllType => '確認するには DELETE と入力してください';

  @override
  String get deleteAllDone => 'すべて消去されました。';

  @override
  String get learnTitle => '学ぶ';

  @override
  String get reviewPending => '教育コンテンツ — 医療レビュー待ち。医療的なアドバイスではありません。';

  @override
  String get seeDoctorTitle => '受診のタイミング';

  @override
  String get help => 'ヘルプ＆サポート';

  @override
  String get helpBody =>
      'BloomCycleはオフラインで使用できます。リマインダーが届かない場合は、「リマインダーの確認」を開いてください。その他については、support@baniantreee.com までご連絡ください。';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get terms => '利用規約';

  @override
  String get medicalDisclaimer => '免責事項';

  @override
  String version(String v) {
    return 'バージョン $v';
  }

  @override
  String get shortcutLog => '生理を記録';

  @override
  String get shortcutAsk => 'BloomCycle に質問';

  @override
  String get errorGeneric => '問題が発生しました。もう一度お試しください。';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'センター';
}
