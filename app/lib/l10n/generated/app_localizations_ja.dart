// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'アプリを終了しますか？';

  @override
  String get shellExitAppBody => '本当にOne Babyを終了しますか？';

  @override
  String get shellCancelButton => 'キャンセル';

  @override
  String get shellExitButton => '終了';

  @override
  String get shellNavHome => 'ホーム';

  @override
  String get shellNavCry => '泣き声分析';

  @override
  String get shellNavSleep => '睡眠';

  @override
  String get shellNavRemind => 'リマインダー';

  @override
  String get shellNavProfile => 'プロフィール';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AIで賢い育児をサポート';

  @override
  String get splashLoading => '読み込み中...';

  @override
  String get toolCryAnalyzerTitle => '泣き声分析';

  @override
  String get toolCryAnalyzerDescription => 'AIで赤ちゃんの泣き声の意味を分析します。';

  @override
  String get toolSleepPredictionTitle => '睡眠予測';

  @override
  String get toolSleepPredictionDescription => 'AIが次の睡眠タイミングを予測します。';

  @override
  String get toolTrackerTitle => 'トラッカー';

  @override
  String get toolTrackerDescription => '授乳、睡眠、おむつ、成長記録を管理。';

  @override
  String get toolVaccinationTitle => '予防接種管理';

  @override
  String get toolVaccinationDescription => '予防接種スケジュールと完了状況を管理。';

  @override
  String get toolDietChartTitle => '離乳食チャート';

  @override
  String get toolDietChartDescription => '月齢に合わせた食事の進め方と献立。';

  @override
  String get toolUsefulTipsTitle => '育児のヒント';

  @override
  String get toolUsefulTipsDescription => '月齢別の科学的根拠に基づいた育児アドバイス。';

  @override
  String get toolMythbustersTitle => '育児の迷信を解明';

  @override
  String get toolMythbustersDescription => '育児に関するよくある誤解を正します。';

  @override
  String get toolHealthRecordsTitle => '健康記録';

  @override
  String get toolHealthRecordsDescription => '赤ちゃんの健康記録を電子管理。';

  @override
  String get toolRemindersTitle => 'リマインダー';

  @override
  String get toolRemindersDescription => '育児の予定をスケジュール管理。';

  @override
  String get toolSoundsTitle => 'サウンド';

  @override
  String get toolSoundsDescription => '赤ちゃんを落ち着かせるホワイトノイズや子守唄。';

  @override
  String get toolCommunityChatTitle => 'コミュニティ';

  @override
  String get toolCommunityChatDescription => '他の親たちと交流・情報共有。';

  @override
  String get toolMemoriesTitle => '思い出';

  @override
  String get toolMemoriesDescription => '成長の記録や大切な瞬間を保存。';

  @override
  String get toolMilestonesTitle => '成長の節目';

  @override
  String get toolMilestonesDescription => '初めての笑顔、お座りなど、小さな成長を記録。';

  @override
  String get allToolsAvailableFeaturesTitle => '利用可能な機能';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count 個のカスタムモジュール';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" に一致するモジュールはありません';
  }

  @override
  String get allToolsScreenTitle => 'すべてのツール';

  @override
  String get allToolsScreenSubtitle => '便利な育児ツールや\nショートカットを活用しましょう。';

  @override
  String get allToolsSearchHint => 'ツールを検索...';

  @override
  String get allToolsUtilityTag => 'ユーティリティ';

  @override
  String get milestonesScreenTitle => '成長の節目';

  @override
  String get milestonesScreenSubtitle => '小さな成長を一つずつお祝いしましょう ❤';

  @override
  String get milestoneProgressHeading => '成長の進捗';

  @override
  String get milestonesHeroTitle => '赤ちゃんの特別な瞬間を記録';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => '達成した節目';

  @override
  String get milestonesNoNeedToTypeTitle => '入力不要！';

  @override
  String get milestonesNoNeedToTypeBody => '達成した時にタップするだけ。日付を自動で記録します。';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days日';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$monthsヶ月 $days日';
  }

  @override
  String babyAgeDisplayDays(int days) {
    return '生後$days日';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    return '生後$weeks週';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    return '生後$monthsか月';
  }

  @override
  String babyAgeDisplayYears(int years) {
    return '$years歳';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    return '$years歳$monthsか月';
  }

  @override
  String get milestoneNotYetLabel => '未達成';

  @override
  String get milestoneMarkAsDoneButton => '達成として記録';

  @override
  String get milestoneFirstSmileTitle => '初めての笑顔';

  @override
  String get milestoneFirstSmileSubtitle => '初めてニコッと笑った日';

  @override
  String get milestoneFirstLaughTitle => '初めての笑い声';

  @override
  String get milestoneFirstLaughSubtitle => '声を出して笑った日';

  @override
  String get milestoneRollsOverTitle => '寝返り';

  @override
  String get milestoneRollsOverSubtitle => 'うつ伏せから仰向けへ';

  @override
  String get milestoneFirstSitTitle => 'お座り';

  @override
  String get milestoneFirstSitSubtitle => '支えなしで座れた日';

  @override
  String get milestoneFirstCrawlTitle => 'ハイハイ';

  @override
  String get milestoneFirstCrawlSubtitle => '手と膝で移動し始めた日';

  @override
  String get milestoneFirstStandTitle => 'つかまり立ち';

  @override
  String get milestoneFirstStandSubtitle => '支えを使って立った日';

  @override
  String get milestoneWaveByeTitle => 'バイバイ';

  @override
  String get milestoneWaveByeSubtitle => '手を振ってバイバイした日';

  @override
  String get milestoneFirstClapTitle => '拍手';

  @override
  String get milestoneFirstClapSubtitle => 'パチパチと手を叩いた日';

  @override
  String get milestoneFirstWordTitle => '初めての言葉';

  @override
  String get milestoneFirstWordSubtitle => '初めて言葉を発した日';

  @override
  String get milestoneFirstStepsTitle => 'あんよ';

  @override
  String get milestoneFirstStepsSubtitle => '支えなしで歩いた日';

  @override
  String get trackerAppBarTitle => '育児トラッカー';

  @override
  String get trackerAppBarSubtitle => '記録 · ケア · 成長';

  @override
  String get trackerLogsButton => 'ログ一覧';

  @override
  String get trackerUndoButton => '取り消し';

  @override
  String get trackerSectionFeed => '授乳';

  @override
  String trackerCountToday(int count) {
    return '今日 $count 回';
  }

  @override
  String get trackerBreastfeedingHeading => '母乳';

  @override
  String get trackerBottleSolidHeading => '哺乳瓶と離乳食';

  @override
  String get updateRequiredTitle => 'One Baby を更新';

  @override
  String get updateRequiredBody =>
      'このバージョンは古くなっています。One Baby を使い続けるには更新してください。すぐに終わります。';

  @override
  String get updateRequiredButton => '今すぐ更新';

  @override
  String get updateRequiredStoreError =>
      'ストアを開けませんでした。Google Play で One Baby を検索してください。';

  @override
  String get trackerBreastfeedingLeft => '左側';

  @override
  String get trackerBreastfeedingRight => '右側';

  @override
  String get trackerTapToStop => 'タップして停止';

  @override
  String get trackerTapToStart => 'タップして開始';

  @override
  String get trackerTapToLog => 'タップして記録';

  @override
  String get trackerLabelBottle => '哺乳瓶';

  @override
  String get trackerLabelSolidFood => '離乳食';

  @override
  String get trackerLabelSolid => '離乳食';

  @override
  String get trackerLabelDiaper => 'おむつ';

  @override
  String get trackerLabelSleep => '睡眠';

  @override
  String get trackerLabelPump => '搾乳';

  @override
  String get trackerLabelTemperature => '体温';

  @override
  String get trackerPumpUppercase => '搾乳';

  @override
  String get trackerPumpingInProgress => '搾乳中…';

  @override
  String get trackerDiaperUppercase => 'おむつ';

  @override
  String get trackerSleepUppercase => '睡眠';

  @override
  String get trackerAwake => '起きている';

  @override
  String get trackerSleepingEllipsis => '睡眠中...';

  @override
  String get trackerBabyIsSleepingNow => '赤ちゃんは現在睡眠中です';

  @override
  String get trackerBabyIsCurrentlyAwake => '赤ちゃんは現在起きています';

  @override
  String get trackerStartSleepButton => '睡眠を開始';

  @override
  String get trackerStopSleepButton => '睡眠を終了';

  @override
  String get trackerGrowthUppercase => '成長';

  @override
  String get trackerGrowthMetricWeight => '体重';

  @override
  String get trackerGrowthMetricHeight => '身長';

  @override
  String get trackerGrowthMetricHead => '頭囲';

  @override
  String get trackerHeadCircumference => '頭囲';

  @override
  String get trackerLatestEntry => '最新の記録';

  @override
  String get trackerTemperatureUppercase => '体温';

  @override
  String get trackerTempStatusLow => '低い';

  @override
  String get trackerTempStatusHigh => '高い';

  @override
  String get trackerTempStatusNormal => '正常';

  @override
  String get trackerDiaperWet => 'おしっこ';

  @override
  String get trackerDiaperDirty => 'うんち';

  @override
  String get trackerDiaperMixed => '両方';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label を記録しました';
  }

  @override
  String get trackerSleepDiscardedTooShort => '短すぎるため記録されませんでした';

  @override
  String get trackerLogSyncFailedError => 'この端末にのみ保存されました。接続を確認してもう一度同期してください。';

  @override
  String get trackerSleepStarted => '睡眠を開始しました';

  @override
  String get trackerPumpStarted => '搾乳を開始しました';

  @override
  String trackerBreastSideStarted(String side) {
    return '左側 $side の授乳を開始しました';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return '$side 側';
  }

  @override
  String get trackerPumpSessionLabel => '搾乳セッション';

  @override
  String get trackerSleepStreamLabel => '睡眠記録';

  @override
  String get trackerStopButton => '停止';

  @override
  String get trackerLogAFeedTitle => '授乳を記録';

  @override
  String get trackerPickLoggingCategory => 'カテゴリーを選択';

  @override
  String get trackerStartLeft => '左から開始';

  @override
  String get trackerStartRight => '右から開始';

  @override
  String get trackerEnterVolume => '量を入力';

  @override
  String get trackerFoodName => '食品名';

  @override
  String get trackerBottleFeedTitle => '哺乳瓶授乳';

  @override
  String get trackerHowMuchDidBabyDrink => 'どれくらい飲みましたか？';

  @override
  String get trackerCancelButton => 'キャンセル';

  @override
  String get trackerManualFeedTitle => '授乳を追加';

  @override
  String get trackerManualFeedSubtitle => 'すでに終わった授乳を記録';

  @override
  String get trackerStartOrManualSubtitle => 'どのように記録しますか?';

  @override
  String get trackerStartTimerLabel => 'タイマーを開始';

  @override
  String get trackerStartTimerHint => '今からリアルタイムで記録';

  @override
  String get trackerEnterManuallyLabel => '手動で入力';

  @override
  String get trackerEnterManuallyHint => 'すでに終了 — 時刻を選択';

  @override
  String get trackerManualPumpTitle => '搾乳を追加';

  @override
  String get trackerManualPumpSubtitle => 'すでに終わった搾乳を記録';

  @override
  String get trackerManualSleepTitle => '睡眠を追加';

  @override
  String get trackerManualSleepSubtitle => 'すでに終わった睡眠を記録';

  @override
  String trackerManualStartedAt(String time) {
    return '$time 開始';
  }

  @override
  String get trackerManualToday => '今日';

  @override
  String get trackerManualMinutesSuffix => '分';

  @override
  String get trackerManualLogButton => '記録';

  @override
  String get trackerManualDurationError => '1〜1440分の範囲で入力してください';

  @override
  String get trackerSaveDataButton => '保存';

  @override
  String get trackerEnterVolumeRangeError => '1〜500mlの間で入力してください';

  @override
  String get trackerSolidFoodTitle => '離乳食';

  @override
  String get trackerWhatDidBabyEat => '何を食べましたか？';

  @override
  String get trackerSolidFoodHint => '例：バナナペースト、おかゆ';

  @override
  String get trackerSaveLogButton => '保存';

  @override
  String get trackerDiaperChangeTitle => 'おむつ交換';

  @override
  String get trackerWhatKindWasIt => '種類は何でしたか？';

  @override
  String get trackerPumpingSessionCompleteTitle => '搾乳完了';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return '搾乳量は？ · $duration';
  }

  @override
  String get trackerSkipVolumeButton => '量をスキップ';

  @override
  String get trackerConfirmSaveButton => '保存を確定';

  @override
  String get trackerLogGrowthTitle => '成長を記録';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'どの項目を記録しますか？';

  @override
  String get trackerSaveButton => '保存';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$metric を $lo 〜 $hi $unit の間で入力してください';
  }

  @override
  String get trackerLogTemperatureTitle => '体温を記録';

  @override
  String get trackerWhatsBabysTemperature => '赤ちゃんの体温は？';

  @override
  String get trackerLogTemperatureButton => '体温を記録';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '体温を $lo 〜 $hi °$unit の間で入力してください';
  }

  @override
  String get homeSlideCryAnalyzerTitle => '泣き声分析';

  @override
  String get homeSlideCryAnalyzerSubtitle => 'AIで赤ちゃんの泣き声の理由を理解';

  @override
  String get homeSlideCryAnalyzerButton => '今すぐ分析';

  @override
  String get homeSlideHealthRecordTitle => '健康記録';

  @override
  String get homeSlideTrackerTitle => '育児トラッカー';

  @override
  String get homeQuickToolDietChart => '離乳食';

  @override
  String get homeQuickToolSounds => 'サウンド';

  @override
  String get homeQuickToolVaccination => '予防接種';

  @override
  String get homeQuickToolCommunity => 'コミュニティ';

  @override
  String get homeQuickToolMilestones => '成長の節目';

  @override
  String get homeQuickToolMemories => '思い出';

  @override
  String get homeGreetingHello => 'こんにちは、';

  @override
  String get homeDefaultBabyName => '赤ちゃん';

  @override
  String get homeWelcomeGreeting => 'ようこそ 👋';

  @override
  String get homeSleepPredictionTitle => '睡眠予測';

  @override
  String get homeSleepPredictionPromptDefault => '赤ちゃんの次の睡眠タイミングを予測します。';

  @override
  String get homeViewSleepPredictionButton => '睡眠予測を見る';

  @override
  String get homeSmartToolsSectionTitle => 'スマートツール';

  @override
  String get homeSectionViewAll => 'すべて見る';

  @override
  String get homeTodaysRhythmTitle => '今日のスケジュール';

  @override
  String get homeTimeAxis12Am => '0時';

  @override
  String get homeTimeAxis6Am => '6時';

  @override
  String get homeTimeAxis12Pm => '12時';

  @override
  String get homeTimeAxis6Pm => '18時';

  @override
  String get homeQuickLogSectionTitle => 'クイックログ';

  @override
  String get homeQuickLogFeedTitle => '授乳';

  @override
  String get homeQuickLogSleepTitle => '睡眠';

  @override
  String get homeQuickLogPumpTitle => '搾乳';

  @override
  String get homeQuickLogDiaperTitle => 'おむつ';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => '今日のヒント';

  @override
  String get homeOpenFullTrackerButton => 'トラッカーを開く →';

  @override
  String get homeLogAFeedSheetTitle => '授乳を記録';

  @override
  String get homeFeedOptionBreastLeft => '母乳 — 左';

  @override
  String get homeFeedLabelBreastLeft => '左側';

  @override
  String get homeFeedOptionBreastRight => '母乳 — 右';

  @override
  String get homeFeedLabelBreastRight => '右側';

  @override
  String get homeFeedOptionBottle => '哺乳瓶 — mlを入力';

  @override
  String get homeBottleFeedSheetTitle => '哺乳瓶授乳';

  @override
  String get homeFeedLabelBottle => '哺乳瓶';

  @override
  String get homeFeedOptionSolid => '離乳食 — 名前を入力';

  @override
  String get homeSolidFoodSheetTitle => '離乳食';

  @override
  String get homeSolidFoodHint => '例：バナナペースト';

  @override
  String get homeFeedLabelSolid => '離乳食';

  @override
  String get homeLogPumpingSheetTitle => '搾乳を記録';

  @override
  String get homePumpLabel => '搾乳';

  @override
  String get homeLogDiaperSheetTitle => 'おむつ交換を記録';

  @override
  String get homeDiaperKindWet => 'おしっこ';

  @override
  String get homeDiaperKindDirty => 'うんち';

  @override
  String get homeDiaperKindMixed => '両方';

  @override
  String get homeDiaperLabel => 'おむつ';

  @override
  String get homeAmountVolumeError => '1〜500mlの間で入力してください';

  @override
  String get homeGenericSaveButton => '保存';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note を記録しました';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label を記録しました';
  }

  @override
  String get homeTipDailyRoutine => '就寝ルーチンを作ると、赤ちゃんが早く眠りやすくなります。';

  @override
  String get homeTipTummyTime => '起きている時のタミータイムは、首と肩の筋肉を鍛えます。';

  @override
  String get homeTipHungerCues => '泣く前の空腹サイン（指しゃぶりなど）に早めに気づいてあげましょう。';

  @override
  String get homeTipDimRoom => '夜は部屋を暗くして、昼夜の区別を教えましょう。';

  @override
  String get homeTipTalkSing => 'たくさん話しかけたり歌ったりして、言葉の発達を促しましょう。';

  @override
  String get homeTipBurping => '授乳の途中や後にげっぷをさせて、ガスを減らしましょう。';

  @override
  String get homeTipWakeWindows => '起きている時間を意識しましょう。疲れすぎると寝つきが悪くなります。';

  @override
  String get homeTipSkinToSkin => '肌と肌の触れ合いは、赤ちゃんを落ち着かせ体温調節を助けます。';

  @override
  String get homeTipSterilise => '授乳の準備前に、哺乳瓶の消毒と手洗いを徹底しましょう。';

  @override
  String get homeTipWetDiapers => 'おしっこの回数を記録しましょう。1日6回以上が目安です。';

  @override
  String get homeTipCereal => '医師の指示がない限り、哺乳瓶にシリアルを入れないでください。';

  @override
  String get homeTipReadDaily => '毎日読み聞かせをしましょう。赤ちゃんの脳の発達に効果的です。';

  @override
  String get homeTipOneFoodAtATime => '新しい食材は1種類ずつ試し、3日間様子を見ましょう。';

  @override
  String get homeTipBareCrib => '安全な睡眠のため、ベビーベッドには枕やぬいぐるみなどを置かないでください。';

  @override
  String get bottomNavHome => 'ホーム';

  @override
  String get bottomNavCry => '泣き声';

  @override
  String get bottomNavQuickLog => '記録';

  @override
  String get bottomNavReminders => 'リマインダー';

  @override
  String get bottomNavProfile => 'プロフィール';

  @override
  String get phoneOtpInvalidNumber => '有効な10桁の電話番号を入力してください';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return '+91 $phone にコードを送信しました';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'コードを入力';

  @override
  String get phoneOtpLoginTitle => '電話番号でログイン';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return '+91 $phone に6桁のコードを送信しました';
  }

  @override
  String get phoneOtpLoginSubtitle => '認証用の6桁のコードを送信します。';

  @override
  String get phoneOtpMobileNumberHint => '携帯電話番号';

  @override
  String get phoneOtpSendCodeButton => 'コードを送信';

  @override
  String get phoneOtpVerifyContinueButton => '認証して続ける';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds秒後に再送可能';
  }

  @override
  String get phoneOtpResendCodeButton => 'コードを再送';

  @override
  String get phoneOtpChangeNumberButton => '番号を変更';

  @override
  String get authEnterEmailFirst => 'メールアドレスを入力し、「パスワードを忘れた場合」をタップしてください。';

  @override
  String get authResetLinkSentIfExists => 'アカウントが存在する場合、リセットリンクを送信しました。';

  @override
  String get authResetEmailFailed => 'リセットメールを送信できませんでした。もう一度お試しください。';

  @override
  String get authYourNameLabel => 'お名前';

  @override
  String get authYourNameHint => '例：山田 太郎';

  @override
  String get authNameRequiredError => '名前は必須です';

  @override
  String get authEmailAddressLabel => 'メールアドレス';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'メールアドレスは必須です';

  @override
  String get authEmailInvalidError => '有効なメールアドレスを入力してください';

  @override
  String get authPasswordLabel => 'パスワード';

  @override
  String get authPasswordHint => '6文字以上';

  @override
  String get authPasswordRequiredError => 'パスワードは必須です';

  @override
  String get authPasswordTooShortError => '8文字以上で入力してください';

  @override
  String get authPasswordComplexityError => '英字と数字を含めてください';

  @override
  String get authForgotPasswordLink => 'パスワードを忘れた場合';

  @override
  String get authSignInButton => 'ログイン';

  @override
  String get authSignUpButton => '新規登録';

  @override
  String get authOrContinueWith => 'または以下で続ける';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => '電話番号';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'アカウントをお持ちでないですか？ ';

  @override
  String get authHaveAccountPrompt => 'アカウントをお持ちですか？ ';

  @override
  String get authContinueAsDemo => 'デモとして続ける';

  @override
  String get authGoogleSignInUnavailable => 'Googleログインは利用できません。';

  @override
  String get authGoogleSignInFailed => 'Googleログインに失敗しました。もう一度お試しください。';

  @override
  String get authAppleSignInFailed => 'Appleログインに失敗しました。もう一度お試しください。';

  @override
  String get babyDetailsPhotoPickerError => '写真を選択できませんでした';

  @override
  String get babyDetailsSelectDobError => '生年月日を選択してください';

  @override
  String get babyDetailsSelectGenderError => '性別を選択してください';

  @override
  String get babyDetailsDefaultBabyName => '赤ちゃん';

  @override
  String get babyDetailsSaveError => '保存できませんでした。もう一度お試しください。';

  @override
  String get babyDetailsAppBarTitle => '赤ちゃんの情報を入力';

  @override
  String get babyDetailsAppBarSubtitle => '赤ちゃんの成長記録をパーソナライズしましょう';

  @override
  String get babyDetailsNameLabel => '赤ちゃんの名前（任意）';

  @override
  String get babyDetailsNameHint => '例：みら';

  @override
  String get babyDetailsBirthDateLabel => '生年月日';

  @override
  String get babyDetailsSelectDatePlaceholder => '日付を選択';

  @override
  String get babyDetailsGenderLabel => '性別';

  @override
  String get babyDetailsGenderBoy => '男の子';

  @override
  String get babyDetailsGenderGirl => '女の子';

  @override
  String get babyDetailsTwinsLabel => 'Twins';

  @override
  String get babyDetailsTwinsQuestion => 'Is your baby a twin?';

  @override
  String get babyDetailsTwinsYes => 'Yes';

  @override
  String get babyDetailsTwinsNo => 'No';

  @override
  String get babyDetailsBloodGroupLabel => 'Blood group';

  @override
  String get babyDetailsBloodGroupPlaceholder => 'Select';

  @override
  String get babyDetailsBloodGroupNotSet => 'Not set';

  @override
  String get babyDetailsDimensionsLabel => '身体情報';

  @override
  String get babyDetailsOptionalTag => '（任意）';

  @override
  String get babyDetailsHeightLabel => '身長';

  @override
  String get babyDetailsWeightLabel => '体重';

  @override
  String get babyDetailsHeadCircumferenceLabel => '頭囲';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => '保存';

  @override
  String get babyDetailsSkipButton => '今はスキップ';

  @override
  String get languageChooseYourLanguageTitle => '言語を選択';

  @override
  String get languageChangeAnytimeInSettings => '設定からいつでも変更可能です。';

  @override
  String get languageSearchHint => '言語を検索';

  @override
  String get languageNoLanguagesFound => '言語が見つかりません';

  @override
  String get languageTrySearchingDifferentKeywords => '別のキーワードで検索してください';

  @override
  String get languageRecommendedSectionTitle => 'おすすめ';

  @override
  String get languageIndianLanguagesSectionTitle => 'インドの言語';

  @override
  String languageCountLanguages(int count) {
    return '$count 言語';
  }

  @override
  String get languageCountryLanguagesSectionTitle => '各国の言語';

  @override
  String languageCountCountries(int count) {
    return '$count か国';
  }

  @override
  String get languageShowLess => '表示を減らす';

  @override
  String languageMoreLanguagesCount(int count) {
    return '他 $count 言語';
  }

  @override
  String get languageIndianLanguagesLabel => 'インドの言語';

  @override
  String languageMoreCountriesCount(int count) {
    return '他 $count か国';
  }

  @override
  String get languageCountryLanguagesLabel => '各国の言語';

  @override
  String get languageContinueButton => '続ける';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'その他のインドの言語';

  @override
  String get languageMoreIndianLanguagesDialogBody => 'その他の言語も順次追加予定です！';

  @override
  String get languageMoreCountriesDialogTitle => 'その他の国';

  @override
  String get languageMoreCountriesDialogBody => 'その他の国も順次追加予定です！';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'ダッシュボード';

  @override
  String get adminTabUsers => 'ユーザー';

  @override
  String get adminTabMessages => 'メッセージ';

  @override
  String get adminTabPrompts => 'プロンプト';

  @override
  String get adminTabSamples => 'サンプル';

  @override
  String get adminTabTools => 'ツール';

  @override
  String get adminPanelTitle => '管理パネル';

  @override
  String get adminNoAccessTitle => 'アクセス権限なし';

  @override
  String get adminAccessRequiredBody => '管理者権限が必要です';

  @override
  String get adminStatTotalUsers => '総ユーザー数';

  @override
  String get adminStatActiveUsers => 'アクティブユーザー数';

  @override
  String get adminStatMessages => 'メッセージ数';

  @override
  String get adminStatCryAnalyses => '泣き声分析数';

  @override
  String get adminStatPrompts => 'プロンプト数';

  @override
  String get adminStatCrySamples => '泣き声サンプル数';

  @override
  String get adminDashboardHeading => '管理ダッシュボード';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby プラットフォーム概要';

  @override
  String get adminPlatformStatsHeading => 'プラットフォーム統計';

  @override
  String get adminSearchUsersHint => 'ユーザーを検索…';

  @override
  String get adminFilterAll => 'すべて';

  @override
  String get adminFilterAdmins => '管理者';

  @override
  String get adminFilterUsers => 'ユーザー';

  @override
  String get adminFilterBanned => '利用停止';

  @override
  String get adminNoUsersFound => 'ユーザーが見つかりません';

  @override
  String adminErrorWithMessage(String message) {
    return 'エラー: $message';
  }

  @override
  String get adminDeleteUserTitle => 'ユーザーを削除';

  @override
  String adminDeleteUserBody(String name) {
    return '$name を削除しますか？この操作は取り消せません。';
  }

  @override
  String get adminCancelButton => 'キャンセル';

  @override
  String get adminDeleteButton => '削除';

  @override
  String get adminUnknownLabel => '不明';

  @override
  String get adminBadgeAdmin => '管理者';

  @override
  String get adminBadgeBanned => '利用停止';

  @override
  String get adminMakeAdminAction => '管理者に昇格';

  @override
  String get adminRemoveAdminAction => '管理者から降格';

  @override
  String get adminUnbanUserAction => '利用停止を解除';

  @override
  String get adminBanUserAction => '利用停止にする';

  @override
  String adminSelectedCount(int count) {
    return '$count 件選択中';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count 件のメッセージ';
  }

  @override
  String get adminSelectAction => '選択';

  @override
  String get adminNoMessages => 'メッセージなし';

  @override
  String get adminDeleteMessageTitle => 'メッセージを削除';

  @override
  String get adminDeleteMessageBody => 'このメッセージを削除しますか？';

  @override
  String get adminDeleteMessagesTitle => 'メッセージを削除';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count 件のメッセージを削除しますか？';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'ユーザー';

  @override
  String adminPromptsCount(int count) {
    return '$count 件のプロンプト';
  }

  @override
  String get adminNewButton => '新規';

  @override
  String get adminNoPrompts => 'プロンプトなし';

  @override
  String get adminEditPromptTitle => 'プロンプトを編集';

  @override
  String get adminNewPromptTitle => '新規プロンプト';

  @override
  String get adminNameFieldLabel => '名前';

  @override
  String get adminContentFieldLabel => '内容';

  @override
  String get adminSaveButton => '保存';

  @override
  String get adminDeletePromptTitle => 'プロンプトを削除';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" を削除しますか？';
  }

  @override
  String get adminThisPromptFallback => 'このプロンプト';

  @override
  String get adminUntitledLabel => 'タイトルなし';

  @override
  String get adminBadgeActive => '有効';

  @override
  String adminSamplesCount(int count) {
    return '$count 件のサンプル';
  }

  @override
  String get adminNoCrySamples => '泣き声サンプルなし';

  @override
  String get adminEditSampleTitle => 'サンプルを編集';

  @override
  String get adminNewCrySampleTitle => '新規泣き声サンプル';

  @override
  String get adminLabelFieldHint => 'ラベル（例：空腹）';

  @override
  String get adminAudioUrlFieldLabel => '音声URL';

  @override
  String get adminNotesFieldLabel => 'メモ';

  @override
  String get adminDeleteSampleTitle => 'サンプルを削除';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" を削除しますか？';
  }

  @override
  String get adminThisSampleFallback => 'このサンプル';

  @override
  String get adminToggleToolVisibilityBody => '全ユーザーのツール表示を切り替え';

  @override
  String get adminHiddenToolsSaved => '非表示ツールを保存しました';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return '保存に失敗しました: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => '泣き声分析';

  @override
  String get adminDefaultToolSleepTracker => '睡眠トラッカー';

  @override
  String get adminDefaultToolDailyTracker => 'デイリートラッカー';

  @override
  String get adminDefaultToolVaccination => '予防接種';

  @override
  String get adminDefaultToolReminders => 'リマインダー';

  @override
  String get adminDefaultToolMemories => '思い出';

  @override
  String get adminDefaultToolCommunity => 'コミュニティ';

  @override
  String get adminDefaultToolSoothingSounds => '癒しのサウンド';

  @override
  String get adminDefaultToolTipsAdvice => '育児のヒント';

  @override
  String get adminDefaultToolWaterTracker => '水分補給トラッカー';

  @override
  String get notificationsScreenTitle => '通知';

  @override
  String get notificationsTimeJustNow => 'たった今';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes分前';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours時間前';
  }

  @override
  String get notificationsTimeYesterday => '昨日';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days日前';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks週間前';
  }

  @override
  String get notificationsEmptyTitle => '通知はありません';

  @override
  String get notificationsEmptyBody =>
      '最新情報はありません。リマインダーや成長の節目、役立つヒントをお知らせします。';

  @override
  String get notificationsSetReminderButton => 'リマインダーを設定';

  @override
  String get notificationsErrorTitle => '通知を読み込めませんでした';

  @override
  String get notificationsErrorBody => '接続を確認して再試行してください。';

  @override
  String get notificationsTryAgainButton => '再試行';

  @override
  String get communityScreenTitle => 'コミュニティ';

  @override
  String get communityCategoryZeroToThreeMonths => '0〜3ヶ月';

  @override
  String get communityCategoryThreeToSixMonths => '3〜6ヶ月';

  @override
  String get communityCategorySixToTwelveMonths => '6〜12ヶ月';

  @override
  String get communityCategorySleep => '睡眠';

  @override
  String get communityLoadError => 'コミュニティを読み込めませんでした';

  @override
  String get communityComposerHint => '投稿を入力...';

  @override
  String get communityPostFailed => '投稿に失敗しました';

  @override
  String get communityHideReplies => '返信を隠す';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '返信を$count件表示',
      one: '返信を1件表示',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => '保護者';

  @override
  String get communityMenuDelete => '投稿を削除';

  @override
  String get communityMenuReport => '投稿を報告';

  @override
  String get communityMenuBlock => 'このユーザーをブロック';

  @override
  String get communityDeleteConfirmTitle => 'この投稿を削除しますか？';

  @override
  String get communityReportedToast => '報告ありがとうございます。この投稿を確認します。';

  @override
  String get communityBlockedToast => 'このユーザーの投稿は表示されなくなります。';

  @override
  String get communityRulesTitle => 'コミュニティのルール';

  @override
  String get communityRulesBody =>
      'ここは保護者のための、思いやりと支え合いの場です。投稿することで、攻撃的・差別的・性的・嫌がらせにあたる内容やスパムを共有しないことに同意したものとみなされます。ルールに違反する投稿は削除され、違反した人を報告またはブロックできます。';

  @override
  String get communityRulesAgree => '同意する';

  @override
  String get communityPostRejected =>
      '投稿にここでは使用できない表現が含まれています。編集してもう一度お試しください。';

  @override
  String get communityRetryButton => '再試行';

  @override
  String get communityEmptyState => 'まだ投稿がありません。最初にあいさつしてみましょう！';

  @override
  String get searchScreenHint => 'ツール、ヒント、画面を検索…';

  @override
  String get searchEmptyStateTitle => '何をお探しですか？';

  @override
  String get searchEmptyStateSubtitle => 'ツールやヒントをまとめて検索できます。';

  @override
  String get searchSuggestionSleep => '睡眠';

  @override
  String get searchSuggestionFeed => '授乳';

  @override
  String get searchSuggestionCry => '泣き声';

  @override
  String get searchSuggestionVaccine => '予防接種';

  @override
  String get searchSuggestionSounds => 'サウンド';

  @override
  String get searchSuggestionTips => 'ヒント';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" の検索結果はありません';
  }

  @override
  String get searchNoResultsHint => '別のキーワードで検索するか、すべてのツールを参照してください。';

  @override
  String get searchBrowseAllToolsButton => 'すべてのツールを見る';

  @override
  String get searchItemCryAnalyzerTitle => '泣き声分析';

  @override
  String get searchItemCryAnalyzerSubtitle => '泣き声の理由を特定';

  @override
  String get searchItemSleepTrackerTitle => '睡眠トラッカー';

  @override
  String get searchItemSleepTrackerSubtitle => '睡眠セッションを記録・監視';

  @override
  String get searchItemSleepAnalysisTitle => '睡眠分析';

  @override
  String get searchItemSleepAnalysisSubtitle => '睡眠データのグラフと分析';

  @override
  String get searchItemSleepPredictionTitle => '睡眠予測';

  @override
  String get searchItemSleepPredictionSubtitle => 'AIによる睡眠タイミング予測';

  @override
  String get searchItemFeedTrackerTitle => '授乳トラッカー';

  @override
  String get searchItemFeedTrackerSubtitle => '授乳、離乳食、水分補給を記録';

  @override
  String get searchItemBreastfeedingTitle => '母乳授乳';

  @override
  String get searchItemBreastfeedingSubtitle => '授乳時間を記録';

  @override
  String get searchItemWaterTrackerTitle => '水分補給トラッカー';

  @override
  String get searchItemWaterTrackerSubtitle => '日々の水分摂取を監視';

  @override
  String get searchItemVaccinationTitle => '予防接種';

  @override
  String get searchItemVaccinationSubtitle => '接種スケジュールと管理';

  @override
  String get searchItemDietChartTitle => '離乳食チャート';

  @override
  String get searchItemDietChartSubtitle => '月齢別の食事の進め方';

  @override
  String get searchItemMemoriesTitle => '思い出';

  @override
  String get searchItemMemoriesSubtitle => '大切な瞬間を保存';

  @override
  String get searchItemSoundsTitle => 'サウンド';

  @override
  String get searchItemSoundsSubtitle => 'ホワイトノイズと子守唄';

  @override
  String get searchItemTipsHelpTitle => '育児のヒント';

  @override
  String get searchItemTipsHelpSubtitle => '月齢別の育児アドバイス';

  @override
  String get searchItemMythBustersTitle => '育児の迷信を解明';

  @override
  String get searchItemMythBustersSubtitle => 'よくある誤解を正す';

  @override
  String get searchItemHelpfulVideosTitle => '役立つ動画';

  @override
  String get searchItemHelpfulVideosSubtitle => '授乳や睡眠などの動画';

  @override
  String get searchItemReassuranceTitle => '安心サポート';

  @override
  String get searchItemReassuranceSubtitle => '初めての親への優しいアドバイス';

  @override
  String get searchItemCommunityTitle => 'コミュニティ';

  @override
  String get searchItemCommunitySubtitle => '他の親たちと交流';

  @override
  String get searchItemRemindersTitle => 'リマインダー';

  @override
  String get searchItemRemindersSubtitle => '授乳や薬の通知を設定';

  @override
  String get searchItemHealthRecordsTitle => '健康記録';

  @override
  String get searchItemHealthRecordsSubtitle => '赤ちゃんの健康記録を管理';

  @override
  String get searchItemMilestonesTitle => '成長の節目';

  @override
  String get searchItemMilestonesSubtitle => '小さな成長を記録';

  @override
  String get searchItemProfileTitle => 'プロフィール';

  @override
  String get searchItemProfileSubtitle => 'アカウント設定の確認と更新';

  @override
  String get searchItemNotificationsTitle => '通知';

  @override
  String get searchItemNotificationsSubtitle => '最近の通知を確認';

  @override
  String get ehrCategoryAll => 'すべて';

  @override
  String get ehrCategoryDoctorVisit => '通院';

  @override
  String get ehrCategoryPrescription => '処方箋';

  @override
  String get ehrCategoryAllergy => 'アレルギー';

  @override
  String get ehrCategoryLabResults => '検査結果';

  @override
  String get ehrScreenTitle => '健康記録';

  @override
  String get ehrScreenSubtitle => '健康情報を安全に管理';

  @override
  String get ehrAddButton => '追加';

  @override
  String get ehrDataProtectedBanner => 'データは暗号化され保護されています';

  @override
  String get ehrPrivacyFooterTitle => 'プライバシーを最優先に';

  @override
  String get ehrPrivacyFooterBody => '業界標準の暗号化技術で情報を保護しています。';

  @override
  String get ehrDeleteRecordTitle => '記録を削除しますか？';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" を削除しますか？この操作は取り消せません。';
  }

  @override
  String get ehrDeleteButton => '削除';

  @override
  String get ehrAttachmentFallback => '添付ファイル';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => '一致する記録はありません';

  @override
  String get ehrNoRecordsYetTitle => '健康記録はまだありません';

  @override
  String get ehrTryDifferentFilterBody => '別のカテゴリーで検索してください。';

  @override
  String get ehrEmptyStateBody => '通院記録や処方箋、アレルギー情報を追加して、診察時に役立てましょう。';

  @override
  String get ehrAddFirstRecordButton => '最初の記録を追加';

  @override
  String get ehrGalleryPermissionError => 'ギャラリーを開けませんでした。権限を確認してください。';

  @override
  String get ehrFileTooLargeError => 'ファイルが大きすぎます（最大5MB）';

  @override
  String get ehrPickDocumentError => 'ドキュメントを選択できませんでした';

  @override
  String get ehrTitleRequiredError => 'タイトルを追加してください';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category のドキュメントまたは写真を添付してください';
  }

  @override
  String get ehrNewRecordTitle => '新規健康記録';

  @override
  String get ehrEditRecordTitle => '記録を編集';

  @override
  String get ehrTitleFieldLabel => 'タイトル';

  @override
  String get ehrTitleFieldHint => '例：小児科検診';

  @override
  String get ehrCategoryFieldLabel => 'カテゴリー';

  @override
  String get ehrDateFieldLabel => '日付';

  @override
  String get ehrDetailsFieldLabel => '詳細';

  @override
  String get ehrDetailsFieldHint => 'メモ、用量、医師名など';

  @override
  String get ehrAttachmentRequiredLabel => '添付ファイル（必須）';

  @override
  String get ehrAttachmentOptionalLabel => '添付ファイル（任意）';

  @override
  String get ehrAttachedFileFallback => '添付ファイル';

  @override
  String get ehrPhotoButton => '写真';

  @override
  String get ehrDocumentButton => 'ドキュメント';

  @override
  String get cryAnalyzerAppBarSubtitle => '泣き声を録音してAIで分析。';

  @override
  String get cryAnalyzerConsentTitle => 'AIによる泣き声分析';

  @override
  String get cryAnalyzerConsentBody =>
      '短い音声を録音し、安全なサーバーで分析します。\n\n• 音声はメモリ内で処理され、保存されません\n• 結果（例：「空腹」）のみが履歴に残ります\n• 履歴はいつでも削除可能です';

  @override
  String get cryAnalyzerConsentCancelButton => 'キャンセル';

  @override
  String get cryAnalyzerConsentContinueButton => '続ける';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => '授乳を記録しました ✓';

  @override
  String get cryLabelHungry => 'Hungry';

  @override
  String get cryLabelSleepy => 'Sleepy';

  @override
  String get cryLabelDiscomfort => 'Discomfort';

  @override
  String get cryLabelBurp => 'Needs to burp';

  @override
  String get cryLabelColic => 'Possible colic';

  @override
  String get cryLabelPain => 'Possible pain';

  @override
  String get cryLabelOverstimulated => 'Overstimulated';

  @override
  String get cryLabelIllness => 'Maybe unwell';

  @override
  String get cryLabelAttention => 'Needs attention';

  @override
  String get cryLabelPainDiscomfort => 'Pain or discomfort';

  @override
  String get cryLabelTeething => 'Teething';

  @override
  String get cryLabelUncertain => 'Not sure yet';

  @override
  String get cryAnalyzerQuickLogFailedError =>
      'Couldn\'t save that. Please try again.';

  @override
  String get cryStepsHungry1 => '授乳しましょう。母乳でもミルクでも、いつもの方法で。';

  @override
  String get cryStepsHungry2 => '口で探す、手を吸うなどの空腹のサインを見てあげましょう。';

  @override
  String get cryStepsHungry3 => '授乳の途中と後にげっぷをさせましょう。';

  @override
  String get cryStepsSleepy1 => '明かりを落として、部屋を静かで落ち着いた状態にしましょう。';

  @override
  String get cryStepsSleepy2 => '赤ちゃんを抱っこして、やさしく揺らしましょう。';

  @override
  String get cryStepsSleepy3 => 'うとうとしていて、まだ起きているうちに仰向けに寝かせましょう。';

  @override
  String get cryStepsPain1 => 'おむつを確認し、ぬれていたり汚れていたら替えましょう。';

  @override
  String get cryStepsPain2 => '縦抱きにしてげっぷをさせるか、おなかをやさしくさすりましょう。';

  @override
  String get cryStepsPain3 => '暑すぎたり寒すぎたりしないか、服がきつくないか確認しましょう。';

  @override
  String get cryStepsAttention1 => '赤ちゃんを抱き上げて、ぎゅっと寄り添いましょう。';

  @override
  String get cryStepsAttention2 => 'やさしく話しかけたり歌ったりして、目を見つめてあげましょう。';

  @override
  String get cryStepsAttention3 => 'にぎやかでうるさい場所なら、静かな部屋に移りましょう。';

  @override
  String get cryStepsUncertain1 => '赤ちゃんを抱っこして、やさしくあやしましょう。';

  @override
  String get cryStepsUncertain2 => 'おむつ、前回の授乳、体温などの基本を確認しましょう。';

  @override
  String get cryStepsUncertain3 => 'いつもと違う泣き方に聞こえたら、小児科医に電話しましょう。';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'マイクへのアクセスがオフです。設定から有効にしてください。';

  @override
  String get cryAnalyzerMicPermissionRequiredError => 'マイクの権限が必要です。';

  @override
  String get cryAnalyzerCouldNotStartRecordingError => '録音を開始できませんでした。';

  @override
  String get cryAnalyzerRecordingTooShortError => '短すぎます。数秒間録音してください。';

  @override
  String get cryAnalyzerNoCryHeardError => '泣き声が聞こえませんでした。赤ちゃんに近づけて再試行してください。';

  @override
  String get cryAnalyzerAnalysisFailedError => '分析に失敗しました。もう一度お試しください。';

  @override
  String get cryAnalyzerGenericError => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get cryAnalyzerNoRecordingFoundError =>
      'No recording found. Please try again.';

  @override
  String get cryAnalyzerEmptyResponseError =>
      'The analysis came back empty. Please try again.';

  @override
  String get cryAnalyzerDailyLimitError =>
      'Daily analysis limit reached. Try again tomorrow.';

  @override
  String get cryAnalyzerNotLoggedInError =>
      'Please log in to use the cry analyzer.';

  @override
  String get cryAnalyzerServiceUpgradingError =>
      'Cry analysis is being upgraded on our servers — please try again later.';

  @override
  String get cryAnalyzerNetworkError =>
      'Could not reach the analysis service. Check your internet and try again.';

  @override
  String get cryAnalyzerAnalyzingEllipsis => '分析中…';

  @override
  String get cryAnalyzerTapToRecord => 'タップして録音';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed秒 / $max秒';
  }

  @override
  String get cryAnalyzerHelpTagline => '赤ちゃんの気持ちを理解するお手伝いをします。';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'プライベート';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'データは安全に保護されます';

  @override
  String get cryAnalyzerFeatureTrustedTitle => '信頼性';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => '多くの親に愛用されています';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '今日の残り分析回数: $count';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => '最近の分析';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% の確信度';
  }

  @override
  String get cryAnalyzerResultHmm => 'うーん…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return '推測 $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return '赤ちゃんは $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      '確実ではないため、あくまで参考として直感を大切にしてください。';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return '他の可能性: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning => '泣き声が続く場合や異常を感じる場合は、医師に相談してください。';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => '次のステップ';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => '授乳を記録';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => '睡眠を記録';

  @override
  String get cryAnalyzerFeedbackThanks => 'フィードバックありがとうございます！';

  @override
  String get cryAnalyzerFeedbackWasThisRight => '正解でしたか？';

  @override
  String get cryAnalyzerListenAgainButton => 'もう一度聞く';

  @override
  String get cryAnalyzerDoneButton => '完了';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'これは診断ではなくアドバイスです。 · 残り $count 回';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => 'これは診断ではなくアドバイスです。';

  @override
  String get cryAnalyzerTryAgainButton => '再試行';

  @override
  String get cryAnalyzerOpenSettingsButton => '設定を開く';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'たった今';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes分前';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours時間前';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days日前';
  }

  @override
  String get cryAnalyzerLastFedLabel => '最終授乳:';

  @override
  String get memoriesScreenTitle => '思い出';

  @override
  String get memoriesScreenSubtitle => '大切な瞬間を大切に ⭐';

  @override
  String get memoriesAddMemoryButton => '思い出を追加';

  @override
  String get memoriesDeleteConfirmTitle => '削除しますか？';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" を削除しますか？この操作は取り消せません。';
  }

  @override
  String get memoriesCancelButton => 'キャンセル';

  @override
  String get memoriesDeleteButton => '削除';

  @override
  String get memoriesDeletedToast => '削除しました';

  @override
  String get memoriesDeleteFailedToast => '削除に失敗しました';

  @override
  String get memoriesSavedToast => '保存しました！';

  @override
  String get memoriesSaveFailedToast => '保存できませんでした。接続を確認してください。';

  @override
  String get memoriesRetryButton => '再試行';

  @override
  String get memoriesNoMemoriesYet => '思い出はまだありません。下をタップして追加！';

  @override
  String get memoriesGalleryPermissionError => 'ギャラリーを開けませんでした。';

  @override
  String get memoriesTakePhoto => '写真を撮る';

  @override
  String get memoriesChooseFromGallery => 'ギャラリーから選ぶ';

  @override
  String get memoriesCameraError => 'カメラを開けませんでした。ギャラリーから写真を選べます。';

  @override
  String get memoriesTitleRequiredError => 'タイトルを入力してください';

  @override
  String get memoriesAddNewMemoryTitle => '思い出を追加';

  @override
  String get memoriesTapToAddPhoto => 'タップして写真を追加';

  @override
  String get memoriesPhotoPrivacyNotice => '写真は安全に保存され、あなただけが見ることができます。';

  @override
  String get memoriesTitleFieldLabel => 'タイトル *';

  @override
  String get memoriesTitleFieldHint => '例：初めての笑顔、あんよ…';

  @override
  String get memoriesNoteFieldLabel => 'メモ（任意）';

  @override
  String get memoriesNoteFieldHint => '特別な瞬間を説明…';

  @override
  String get memoriesSaveMemoryButton => '保存';

  @override
  String get memoriesEmptyTitle => '最初の思い出を追加';

  @override
  String get memoriesEmptyBody => '+ ボタンをタップして\n写真や動画を追加しましょう。';

  @override
  String get memoriesFeaturePrivateTitle => 'プライベート＆安全';

  @override
  String get memoriesFeaturePrivateSubtitle => 'あなただけが見ることができます。';

  @override
  String get memoriesFeatureBackupTitle => '自動バックアップ';

  @override
  String get memoriesFeatureBackupSubtitle => '思い出は安全に保管されます。';

  @override
  String get memoriesFeatureTimelineTitle => 'タイムライン';

  @override
  String get memoriesFeatureTimelineSubtitle => '成長を日々確認できます。';

  @override
  String get memoriesSafeFooterTitle => '思い出は安全です';

  @override
  String get memoriesSafeFooterBody => 'プライバシーを保護し、安全に保管します。';

  @override
  String get userProfileUpdatedSuccess => 'プロフィールを更新しました！';

  @override
  String get userProfileEditTitle => 'プロフィール編集';

  @override
  String get userProfileTapToChangePhoto => 'タップして写真を変更';

  @override
  String get userProfileDisplayNameLabel => '表示名';

  @override
  String get userProfileYourNameHint => 'あなたのお名前';

  @override
  String get userProfileEmailLabel => 'メールアドレス';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => '変更を保存';

  @override
  String get userProfileEmptyNameError => '名前を入力してください';

  @override
  String get userProfileSaveFailedError => '保存に失敗しました。';

  @override
  String get profileSetUpBabyDetailsFirst => '先に赤ちゃんの情報を設定してください';

  @override
  String get profilePhotoUpdated => '写真を更新しました';

  @override
  String get profilePhotoUpdateFailed => '写真の更新に失敗しました';

  @override
  String get profileMetricWeight => '体重';

  @override
  String get profileMetricHeight => '身長';

  @override
  String get profileMetricHeadCircumference => '頭囲';

  @override
  String get profileWeightHint => '例：5.2';

  @override
  String get profileHeightHint => '例：62.0';

  @override
  String get profileHeadHint => '例：40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric を更新';
  }

  @override
  String get profileSignOutTitle => 'サインアウト';

  @override
  String get profileSignOutConfirmBody => 'よろしいですか？';

  @override
  String get profileSignOutButton => 'サインアウト';

  @override
  String get profileWeightLabel => '体重';

  @override
  String get profileHeightLabel => '身長';

  @override
  String get profileHeadCircLabel => '頭囲';

  @override
  String get profileEditBabyDetails => '赤ちゃんの情報を編集';

  @override
  String get profileEditBabyDetailsSubtitle => '名前、誕生日、身体情報';

  @override
  String get profileNotifications => '通知';

  @override
  String get profileNotificationsSubtitle => 'アラートとサウンド';

  @override
  String get profileLanguage => '言語';

  @override
  String get profileLanguageSubtitle => '日本語';

  @override
  String get profileSettings => '設定';

  @override
  String get profileSettingsSubtitle => '全般設定';

  @override
  String get addReminderScreenTitle => 'リマインダー追加';

  @override
  String get addReminderScreenSubtitle => '何を追加しますか？';

  @override
  String get addReminderCategoryMedicineTitle => '薬';

  @override
  String get addReminderCategoryMedicineSubtitle => '薬の通知を設定';

  @override
  String get addReminderCategoryFeedTitle => '授乳';

  @override
  String get addReminderCategoryFeedSubtitle => '授乳の通知を設定';

  @override
  String get addReminderCategorySleepTitle => '睡眠';

  @override
  String get addReminderCategorySleepSubtitle => '睡眠の通知を設定';

  @override
  String get addReminderCategoryDoctorTitle => '通院';

  @override
  String get addReminderCategoryDoctorSubtitle => '通院の通知を設定';

  @override
  String get addReminderCategoryCustomTitle => 'カスタム';

  @override
  String get addReminderCategoryCustomSubtitle => 'カスタムリマインダーを作成';

  @override
  String get addReminderCategoryCustomDialogTitle => 'カスタムリマインダー';

  @override
  String get addReminderDialogTitle => 'リマインダー追加';

  @override
  String get addReminderScheduleTitleLabel => 'タイトル';

  @override
  String get addReminderTitleRequiredError => 'タイトルは必須です';

  @override
  String get addReminderDateLabel => '日付';

  @override
  String get addReminderTimeLabel => '時間';

  @override
  String get addReminderCustomNoteLabel => 'メモ（任意）';

  @override
  String get addReminderCustomNoteHint => '食後に薬を飲ませる';

  @override
  String get addReminderRepeatLabel => '繰り返し';

  @override
  String get addReminderRepeatScheduleLabel => '繰り返しのスケジュール';

  @override
  String get addReminderRepeatTypeLabel => '繰り返しの種類';

  @override
  String get addReminderRepeatNever => 'なし';

  @override
  String get addReminderRepeatDaily => '毎日';

  @override
  String get addReminderRepeatWeekly => '毎週';

  @override
  String get addReminderRepeatMonthly => '毎月';

  @override
  String get addReminderSaveButton => '保存';

  @override
  String get addReminderPastTimeError => '過去の時間です。未来の時間を選択してください。';

  @override
  String get addReminderSavedMessage => '保存しました';

  @override
  String get addReminderSaveFailedError => '保存できませんでした。';

  @override
  String get settingsScreenTitle => '設定';

  @override
  String get settingsAppBarSubtitle => 'レイアウトや設定を構成。';

  @override
  String get settingsSectionAppearance => '外観';

  @override
  String get settingsDarkModeLabel => 'ダークモード';

  @override
  String get settingsDarkModeSubtitle => '暗い場所での目の負担を軽減。';

  @override
  String get settingsDarkModeOnToast => 'ダークモードをオンにしました';

  @override
  String get settingsDarkModeOffToast => 'ダークモードをオフにしました';

  @override
  String get settingsSectionLanguageRegion => '言語と地域';

  @override
  String get settingsAppLanguageLabel => 'アプリの言語';

  @override
  String get settingsAppLanguageSubtitle => '言語と地域フォーマットを変更。';

  @override
  String get settingsSectionPreferences => '環境設定';

  @override
  String get settingsNotificationsLabel => '通知';

  @override
  String get settingsNotificationsSubtitle => '成長の節目や更新情報。';

  @override
  String get settingsMetricUnitsLabel => 'メートル法';

  @override
  String get settingsMetricUnitsSubtitle => 'kg / cm で表示。';

  @override
  String get settingsSectionAboutApp => 'アプリについて';

  @override
  String get settingsAppVersionLabel => 'アプリバージョン';

  @override
  String get settingsAppVersionSubtitle => '現在のビルドバージョン。';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'プライバシーポリシー';

  @override
  String get settingsPrivacyPolicySubtitle => 'データの取り扱いについて。';

  @override
  String get settingsTermsOfUseLabel => '利用規約';

  @override
  String get settingsTermsOfUseSubtitle => '利用に関する同意。';

  @override
  String get settingsSectionDangerZone => '危険区域';

  @override
  String get settingsLogoutLabel => 'ログアウト';

  @override
  String get settingsLogoutSubtitle => 'このデバイスからログアウト';

  @override
  String get settingsDeleteAccountLabel => 'アカウント削除';

  @override
  String get settingsDeleteAccountSubtitle => 'アカウントとログを完全に削除。';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url を開けませんでした';
  }

  @override
  String get settingsLogoutDialogTitle => 'ログアウト';

  @override
  String get settingsLogoutDialogBody => 'ログアウトしますか？';

  @override
  String get settingsLogoutButton => 'ログアウト';

  @override
  String get settingsCancelButton => 'キャンセル';

  @override
  String get settingsDeleteAccountDialogTitle => 'アカウント削除';

  @override
  String get settingsDeleteAccountDialogBody =>
      'アカウントとすべてのデータを完全に削除します。この操作は取り消せません。';

  @override
  String get settingsDeleteButton => '削除';

  @override
  String get settingsDeleteAccountFailedError => '削除できませんでした。';

  @override
  String get settingsConfirmPasswordDialogTitle => 'パスワードを確認';

  @override
  String get settingsWrongPasswordError => 'パスワードが間違っています。';

  @override
  String get settingsConfirmPasswordBody => 'アカウントを削除するにはパスワードを入力してください。';

  @override
  String get settingsPasswordFieldHint => 'パスワード';

  @override
  String get settingsOptionsLabel => 'オプション';

  @override
  String get logsScreenTitle => 'ログ';

  @override
  String get logsScreenSubtitle => '日々の記録';

  @override
  String get logsCalendarTab => 'カレンダー';

  @override
  String get logsWeeklyTab => '週間';

  @override
  String get logsSummaryFeeding => '授乳';

  @override
  String get logsSummaryMore => 'その他';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/日';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hours時間$minutes分/日';
  }

  @override
  String get logsDailyLogsHeading => '日次ログ';

  @override
  String get logsSevenDaysLabel => '7日間';

  @override
  String get logsTodayBadge => '今日';

  @override
  String get logsAmLabel => '午前';

  @override
  String get logsPmLabel => '午後';

  @override
  String get logsKindDiaperChange => 'おむつ交換';

  @override
  String get logsKindFeedingBottle => '授乳（哺乳瓶）';

  @override
  String get logsKindSolidFood => '離乳食';

  @override
  String get logsKindBreastfeedingLeft => '母乳（左）';

  @override
  String get logsKindBreastfeedingRight => '母乳（右）';

  @override
  String get logsEditFailedError => '記録を更新できませんでした。もう一度お試しください。';

  @override
  String get logsEditSavedMessage => '時刻を更新しました';

  @override
  String get logsDeleteConfirmTitle => 'この記録を削除しますか?';

  @override
  String get logsDeleteConfirmBody => 'この記録は完全に削除され、元に戻せません。';

  @override
  String get logsDeleteConfirmAction => '削除';

  @override
  String get logsDeleteFailedError => '記録を削除できませんでした。もう一度お試しください。';

  @override
  String get logsKindGrowth => '成長';

  @override
  String get logsKindGeneric => '記録';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get logsAddNewLogButton => 'ログを追加';

  @override
  String get logsEmptyStateForDay => 'この日の記録はありません';

  @override
  String get sleepTrackerTitle => '睡眠トラッカー';

  @override
  String get sleepTrackerHeaderSubtitle => '睡眠時間を\n記録・監視。';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time に開始';
  }

  @override
  String get sleepTrackerSavingEllipsis => '保存中...';

  @override
  String get sleepTrackerStopTracking => '記録を停止';

  @override
  String get sleepTrackerStartLogging => '睡眠を記録開始';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return '睡眠時間: $minutes分';
  }

  @override
  String get sleepTrackerSaveFailed => '保存できませんでした。';

  @override
  String get sleepTrackerTotalTrackedToday => '今日の合計睡眠時間';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count 件のログ';
  }

  @override
  String get sleepTrackerTodaysHistory => '今日の睡眠履歴';

  @override
  String get sleepTrackerNoEntriesToday => '今日の睡眠記録はありません';

  @override
  String get sleepTrackerErrorLoadingData => 'データ読み込みエラー';

  @override
  String get sleepAnalysisTitle => '睡眠分析';

  @override
  String get sleepAnalysisSubtitle => '睡眠パターンを追跡';

  @override
  String get sleepAnalysisEmptyTitle => '睡眠データなし';

  @override
  String get sleepAnalysisEmptySubtitle => '昼寝を記録してパターンを確認';

  @override
  String get sleepAnalysisPerDayTitle => '日別睡眠時間';

  @override
  String get sleepAnalysisLast7Days => '過去7日間';

  @override
  String get sleepAnalysisDailyBreakdownTitle => '日次内訳';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => '睡眠パターンを追跡';

  @override
  String get sleepAnalysisAvgPerDayLabel => '平均/日';

  @override
  String get sleepAnalysisTotalNapsLabel => '合計昼寝回数';

  @override
  String get sleepAnalysisLongestLabel => '最長';

  @override
  String get sleepAnalysisTodayLabel => '今日';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'リマインダーが同期されていません';

  @override
  String get remindersSyncErrorBody => '+ をタップして作成してください。';

  @override
  String get remindersRetryButton => '再試行';

  @override
  String get remindersAddReminderButton => 'リマインダー追加';

  @override
  String get remindersNextReminderLabel => '次のリマインダー';

  @override
  String get remindersCouldNotMarkDone => '完了にできませんでした';

  @override
  String get remindersDoneButton => '完了';

  @override
  String get remindersTodaySectionTitle => '今日';

  @override
  String get remindersEmptyStateTitle => 'リマインダーなし';

  @override
  String get remindersEmptyStateBody => '授乳、睡眠、薬、通院を追加';

  @override
  String get remindersAddFirstReminderButton => '最初のリマインダーを追加';

  @override
  String get remindersCouldNotUpdate => '更新できませんでした';

  @override
  String get remindersUpcomingScheduleHeading => '今後の予定';

  @override
  String get remindersCompletedTasksHeading => '完了したタスク';

  @override
  String get remindersDeleteDialogTitle => '削除しますか？';

  @override
  String get remindersDeleteButton => '削除';

  @override
  String reminderTimeTodayAt(String time) {
    return '今日 • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return '明日 • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => '離乳食チャート';

  @override
  String get dietChartAppBarSubtitle => '成長に合わせた健康的な食事';

  @override
  String get dietChartStage0To4Label => '0〜4ヶ月';

  @override
  String get dietChartStage0To4Title => '母乳・ミルクのみ';

  @override
  String get dietChartStage0To4Feed1 => '母乳を欲しがるだけ';

  @override
  String get dietChartStage0To4Feed2 => 'ミルクを欲しがるだけ';

  @override
  String get dietChartStage0To4Feed3 => '24時間で8〜12回';

  @override
  String get dietChartStage0To4Tip => '新生児の胃は小さいです。頻回授乳が成長を助けます。';

  @override
  String get dietChartStage4To6Label => '4〜6ヶ月';

  @override
  String get dietChartStage4To6Title => '離乳食の準備';

  @override
  String get dietChartStage4To6Feed1 => '母乳またはミルクが主食';

  @override
  String get dietChartStage4To6Feed2 => '単一食材から開始';

  @override
  String get dietChartStage4To6Feed3 => '1日1〜2回、少量から';

  @override
  String get dietChartStage4To6AvoidCereals => '準備前のシリアル';

  @override
  String get dietChartStage4To6AvoidCowMilk => '牛乳';

  @override
  String get dietChartStage4To6Tip => '首がすわり、支えで座れるようになったら開始のサイン。';

  @override
  String get dietChartStage6To8Label => '6〜8ヶ月';

  @override
  String get dietChartStage6To8Title => '最初の食事';

  @override
  String get dietChartStage6To8Feed1 => '果物や野菜のペースト';

  @override
  String get dietChartStage6To8Feed2 => '鉄分豊富な食材（豆類など）';

  @override
  String get dietChartStage6To8Feed3 => '母乳またはミルクを継続';

  @override
  String get dietChartStage6To8Tip => '新しい食材は1種類ずつ試し、3日間様子を見ましょう。';

  @override
  String get dietChartStage8To12Label => '8〜12ヶ月';

  @override
  String get dietChartStage8To12Title => '手づかみ食べ';

  @override
  String get dietChartStage8To12Feed1 => '柔らかい手づかみ食材';

  @override
  String get dietChartStage8To12Feed2 => '卵、ヨーグルト、パニール';

  @override
  String get dietChartStage8To12Feed3 => '味付けなしの家族の食事';

  @override
  String get dietChartStage8To12Tip => '自分で食べることを促し、運動能力を伸ばしましょう。';

  @override
  String get dietChartStage0To4Feed4 =>
      'Watch for hunger cues rather than the clock';

  @override
  String get dietChartStage0To4Feed5 =>
      'Vitamin D drops if your doctor recommends them';

  @override
  String get dietChartStage4To6Feed4 =>
      'Smooth single purees — carrot, pumpkin, or apple';

  @override
  String get dietChartStage4To6Feed5 =>
      'Iron-fortified baby cereal thinned with milk';

  @override
  String get dietChartStage6To8Feed4 => 'Mashed khichdi or soft rice';

  @override
  String get dietChartStage6To8Feed5 => 'Plain yogurt and mashed banana';

  @override
  String get dietChartStage8To12Feed4 =>
      'Small soft pieces of fruit and cooked vegetables';

  @override
  String get dietChartStage8To12Feed5 =>
      'Well-cooked dal, khichdi, or soft roti pieces';

  @override
  String get dietChartStage12PlusLabel => '12+ months';

  @override
  String get dietChartStage12PlusTitle => 'Family foods';

  @override
  String get dietChartStage12PlusFeed1 =>
      'Three meals plus 1 to 2 healthy snacks a day';

  @override
  String get dietChartStage12PlusFeed2 =>
      'Soft family meals — rice, roti, dal, and sabzi';

  @override
  String get dietChartStage12PlusFeed3 =>
      'Whole milk, yogurt, paneer, and cheese';

  @override
  String get dietChartStage12PlusFeed4 =>
      'A variety of fruits, vegetables, and proteins';

  @override
  String get dietChartStage12PlusFeed5 =>
      'Let your child self-feed with a spoon and cup';

  @override
  String get dietChartStage12PlusTip =>
      'Your toddler can now share most family meals — just softer, less spicy, and cut into small pieces.';

  @override
  String get dietChartAvoidWater => '水';

  @override
  String get dietChartAvoidJuice => 'ジュース';

  @override
  String get dietChartAvoidSolids => '固形物';

  @override
  String get dietChartAvoidHoney => 'はちみつ';

  @override
  String get dietChartAvoidSalt => '塩';

  @override
  String get dietChartAvoidSugar => '砂糖';

  @override
  String get dietChartAvoidWholeNuts => 'ナッツ類';

  @override
  String get dietChartAvoidPopcorn => 'ポップコーン';

  @override
  String get dietChartAvoidWholeGrapes => 'ぶどう（丸ごと）';

  @override
  String get dietChartAvoidHardFoods => '硬い食べ物';

  @override
  String get dietChartMealPlannerTitle => '食事プランナー';

  @override
  String get dietChartMealPlannerSubtitle => '食事の計画';

  @override
  String get dietChartToggleDaily => '日次';

  @override
  String get dietChartToggleWeekly => '週間';

  @override
  String get dietChartColumnTime => '時間';

  @override
  String get dietChartColumnMeal => '食事';

  @override
  String get dietChartColumnFood => '食品';

  @override
  String get dietChartColumnQuantity => '量';

  @override
  String get dietChartColumnAction => '操作';

  @override
  String get dietChartAddMealButton => '食事を追加';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => '朝食';

  @override
  String get dietChartMealSnack => '間食';

  @override
  String get dietChartMealLunch => '昼食';

  @override
  String get dietChartMealDinner => '夕食';

  @override
  String get dietChartFoodBananaPuree => 'バナナペースト';

  @override
  String get dietChartFoodApplePuree => 'りんごペースト';

  @override
  String get dietChartFoodRiceCereal => '米シリアル';

  @override
  String get dietChartFoodPearPuree => '梨ペースト';

  @override
  String get dietChartFoodMashedVegetables => '野菜ペースト';

  @override
  String get dietChartQty2Tbsp => '大さじ2';

  @override
  String get dietChartQty3Tbsp => '大さじ3';

  @override
  String get dietChartAddMealTitle => '食事を追加';

  @override
  String get dietChartEditMealTitle => '食事を編集';

  @override
  String get dietChartTimeFieldLabel => '時間（例：09:00 AM）';

  @override
  String get dietChartMealFieldLabel => '食事（例：間食）';

  @override
  String get dietChartFoodFieldLabel => '食品';

  @override
  String get dietChartQuantityFieldLabel => '量';

  @override
  String get growthChartTitle => 'Growth Chart';

  @override
  String get growthChartSubtitle =>
      'Length, head circumference and weight over time';

  @override
  String get growthChartMetricHeight => 'Length / Height';

  @override
  String get growthChartMetricHead => 'Head circumference';

  @override
  String get growthChartMetricWeight => 'Weight';

  @override
  String growthChartRangeMonths(int months) {
    return '$months mo';
  }

  @override
  String growthChartAxisMonthShort(int months) {
    return '${months}m';
  }

  @override
  String growthChartLatestValue(String value, String unit) {
    return 'Latest $value $unit';
  }

  @override
  String get growthChartEmpty =>
      'No measurements logged yet. Add your baby\'s weight, length or head circumference to start the chart.';

  @override
  String get growthChartLogMeasurement => 'Log a measurement';

  @override
  String get growthChartNoDataForMetric =>
      'Nothing logged for this measurement yet.';

  @override
  String get growthChartNeedTwoPoints =>
      'One measurement so far — log another to see a curve.';

  @override
  String get growthChartNoBirthDate =>
      'Add your baby\'s birth date so measurements can be plotted against their age.';

  @override
  String get growthChartAddBirthDate => 'Add birth date';

  @override
  String get growthChartLoadError => 'Couldn\'t load the growth measurements.';

  @override
  String get growthChartBandsPending =>
      'This chart shows your baby\'s own measurements. WHO percentile ranges aren\'t shown yet — talk to your pediatrician about how your baby\'s growth compares.';

  @override
  String get growthChartBandsAttribution =>
      '色付きの帯は、WHO子どもの成長基準（2006）の15〜85パーセンタイルを示しています。ほとんどの赤ちゃんはこの範囲に入ります。これは記録のためのツールであり、診断ではありません。赤ちゃんの成長については、かかりつけの小児科医にご相談ください。';

  @override
  String get growthChartBandsNeedSex =>
      'Add your baby\'s sex to see the WHO percentile ranges — the standards differ for boys and girls, so we don\'t show a blended curve.';

  @override
  String get growthChartSetSex => 'Add sex';

  @override
  String get dietChartAgeFieldLabel => 'From age (e.g. 6+ months)';

  @override
  String get dietChartAge4PlusMonths => '4+ months';

  @override
  String get dietChartAge6PlusMonths => '6+ months';

  @override
  String get dietChartAge1To2Years => '1–2 years';

  @override
  String get dietChartMealEveningMilk => 'Evening milk';

  @override
  String get dietChartFoodOatmeal => 'Oatmeal / porridge';

  @override
  String get dietChartFoodSoftFruit => 'Soft fruit pieces';

  @override
  String get dietChartFoodRotiDal => 'Roti with dal';

  @override
  String get dietChartFoodCurdRice => 'Curd rice';

  @override
  String get dietChartFoodMilk => 'Milk';

  @override
  String get dietChartFoodVegKhichdi => 'Veg khichdi';

  @override
  String get dietChartQtyHalfCup => '½ cup';

  @override
  String get dietChartQty1SmallBowl => '1 small bowl';

  @override
  String get dietChartQty1Roti => '1 small roti';

  @override
  String get dietChartQty1Glass => '1 glass';

  @override
  String get dietChartDefaultMealName => '食事';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal — $food を削除しました';
  }

  @override
  String get dietChartUndoButton => '取り消し';

  @override
  String get dietChartNowBadge => '今';

  @override
  String get dietChartWhatToFeedLabel => '与えるもの';

  @override
  String get dietChartAvoidLabel => '避けるもの';

  @override
  String get dietChartUniqueBabyTitle => '赤ちゃんはみんなユニーク';

  @override
  String get dietChartUniqueBabyBody => '赤ちゃんの様子を見て、医師に相談してください。';

  @override
  String get soundsAppBarTitle => 'サウンドと子守唄';

  @override
  String get soundsAppBarSubtitle => '赤ちゃんを優しく落ち着かせます。';

  @override
  String get soundsTabAllSounds => 'すべてのサウンド';

  @override
  String get soundsTabFavorites => 'お気に入り';

  @override
  String get soundsNoFavoritesYet => 'お気に入りはまだありません。';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name を再生できませんでした';
  }

  @override
  String get soundsAmbientAudioLabel => '環境音';

  @override
  String get soundsSleepTimerLabel => 'スリープタイマー';

  @override
  String get soundsSleepChipOff => 'オフ';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get soundsStopButton => '停止';

  @override
  String get soundNameAbcdSong => 'ABCDの歌';

  @override
  String get soundNameBaaBaaBlackSheep => 'メーメー黒ひつじ';

  @override
  String get soundNameBingo => 'ビンゴ';

  @override
  String get soundNameBrahmsLullaby => 'ブラームスの子守唄';

  @override
  String get soundNameCalmingRain => '雨の音';

  @override
  String get soundNameHeadShoulders => '頭・肩・膝・足';

  @override
  String get soundNameHeartbeat => '心音';

  @override
  String get soundNameHeyDiddle => 'ヘイ・ディドル・ディドル';

  @override
  String get soundNameHickoryDickory => 'ヒッコリー・ディッコリー・ドック';

  @override
  String get soundNameHumming => 'ハミング';

  @override
  String get soundNameHushLittleBaby => 'ハッシュ・リトル・ベイビー';

  @override
  String get soundNameIAmALittleTeapot => '私は小さなティーポット';

  @override
  String get soundNameIfYoureHappy => '幸せなら手を叩こう';

  @override
  String get soundNameIncyWincySpider => 'インシー・ウィンシー・スパイダー';

  @override
  String get soundNameLowPinkNoise => 'ピンクノイズ（低）';

  @override
  String get soundNameLullaby => '子守唄';

  @override
  String get soundNameMaryHadALittleLamb => 'メリーさんのひつじ';

  @override
  String get soundNameOldMacDonald => 'ゆかいな牧場';

  @override
  String get soundNameOneTwoBuckleMyShoe => '1, 2, 靴を履こう';

  @override
  String get soundNamePatACake => 'パット・ア・ケーキ';

  @override
  String get soundNamePeaceRelaxRain => 'リラックス雨音';

  @override
  String get soundNameRockABye => 'ロック・ア・バイ・ベイビー';

  @override
  String get soundNameRowRowRowYourBoat => '漕げ漕げボート';

  @override
  String get soundNameSoftBrownNoise => 'ブラウンノイズ（ソフト）';

  @override
  String get soundNameSoftLullabySpanish => '子守唄（スペイン語）';

  @override
  String get soundNameSoothingOceanWaves => '波の音';

  @override
  String get soundNameTheForestIsDreaming => '森の夢';

  @override
  String get soundNameTwinkleTwinkle => 'きらきら星';

  @override
  String get soundNameWheelsOnTheBus => 'バスの歌';

  @override
  String get soundNameWhiteNoise => 'ホワイトノイズ';

  @override
  String get sleepPredictionDiscardedTooShort => '短すぎるため記録されませんでした';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return '睡眠記録 · $minutes分';
  }

  @override
  String get sleepPredictionPm => '午後';

  @override
  String get sleepPredictionAm => '午前';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time に開始';
  }

  @override
  String get sleepPredictionWindowPassed => '時間が過ぎました — 寝かせてあげましょう';

  @override
  String get sleepPredictionSleepingNowLabel => '睡眠中';

  @override
  String get sleepPredictionBedtimeLabel => '就寝時間';

  @override
  String get sleepPredictionNextNapLabel => '次の昼寝';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes分';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes分後';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return '最適な時間: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => '睡眠スケジュール';

  @override
  String get sleepPredictionLearningEllipsis => '学習中…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence の確信度';
  }

  @override
  String get premiumTitle => 'OneBaby Premium';

  @override
  String get premiumSubtitle =>
      'Unlock the smart tools and your baby\'s full history.';

  @override
  String get premiumFeatureCry =>
      'Cry Analyzer — understand what your baby needs';

  @override
  String get premiumFeatureSleep =>
      'Sleep Prediction — know the next nap window';

  @override
  String get premiumFeatureGrowth => 'Growth charts on WHO standards';

  @override
  String get premiumFeatureRecords =>
      'Health Records — prescriptions and lab results';

  @override
  String get premiumFeatureHistory => 'Unlimited history and data export';

  @override
  String premiumFreeHistoryNote(int days) {
    return 'Free accounts keep the last $days days.';
  }

  @override
  String get premiumPlanMonthly => 'Monthly';

  @override
  String get premiumPlanAnnual => 'Annual';

  @override
  String get premiumBestValue => 'Best value';

  @override
  String get premiumSubscribeButton => 'Subscribe';

  @override
  String get premiumRestoreButton => 'Restore purchases';

  @override
  String get premiumActiveTitle => 'Premium is active';

  @override
  String premiumRenewsOn(String date) {
    return 'Renews on $date';
  }

  @override
  String premiumEndsOn(String date) {
    return 'Access ends on $date';
  }

  @override
  String get premiumManageNote =>
      'Manage or cancel any time in your store account.';

  @override
  String get premiumStoreUnavailable =>
      'The store isn\'t reachable right now. Please try again shortly.';

  @override
  String get premiumVerificationPending =>
      'Your purchase went through, but we couldn\'t confirm it yet. It will unlock automatically — pull to refresh.';

  @override
  String get premiumLockedTitle => 'A Premium feature';

  @override
  String get premiumLockedCta => 'See Premium';

  @override
  String get premiumHistoryLockedNote => 'Older entries are part of Premium.';

  @override
  String get sleepPredictionGuidanceDisclaimer =>
      'これは目安であり、医学的な助言ではありません。赤ちゃんはそれぞれ違います。赤ちゃんのサインを大切にし、睡眠について心配なことは小児科医にご相談ください。';

  @override
  String get sleepConfidenceHighBadge => '信頼度：高';

  @override
  String get sleepConfidenceMediumBadge => '信頼度：中';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return '次のお昼寝：$start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return '就寝時間：$start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'まもなくお昼寝の時間 😴';

  @override
  String get sleepReminderBedtimeTitle => 'まもなく就寝の時間 🌙';

  @override
  String sleepReminderBody(String time) {
    return '赤ちゃんの睡眠の時間は$timeごろです。そろそろ寝かしつけの準備を。';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return '睡眠中 $minutes分 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window 分 起きている時間（パーソナライズ）';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window 分 起きている時間';
  }

  @override
  String get sleepPredictionLastWakeTitle => '最後に起きた時間';

  @override
  String get sleepPredictionCompletedLabel => '完了';

  @override
  String get sleepPredictionBedtimeTileTitle => '就寝時間';

  @override
  String get sleepPredictionNextNapTileTitle => '次の昼寝';

  @override
  String get sleepPredictionNowLabel => '今';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes分後';
  }

  @override
  String get sleepPredictionFollowingNapTitle => '次の昼寝';

  @override
  String get sleepPredictionEstimatedLabel => '予測';

  @override
  String get sleepPredictionAgeNormsTip => '月齢の目安です。3〜5日記録するとパーソナライズされます。';

  @override
  String get sleepPredictionWeatherForecastTip =>
      '天気予報のように捉え、あくびなどのサインを見逃さないようにしましょう。';

  @override
  String get sleepPredictionAwakeTimeTitle => '起きている時間';

  @override
  String get sleepPredictionAwakeTimerPaused => '睡眠中 — タイマー一時停止';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed 分 / $window 分';
  }

  @override
  String get sleepPredictionStatusSleepingNow => '睡眠中です — 起きたら停止をタップ';

  @override
  String get sleepPredictionStatusNoLogYet => '睡眠を記録して追跡を開始';

  @override
  String get sleepPredictionStatusOvertired => '時間が過ぎました — 疲れすぎている可能性があります';

  @override
  String get sleepPredictionStatusSleepySoon => 'もうすぐ眠くなるかもしれません';

  @override
  String get sleepPredictionStatusComfortablyAwake => '快適に起きています';

  @override
  String get sleepPredictionTodaysTimelineTitle => '今日のタイムライン';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      '睡眠記録がありません — 昼寝を記録してタイムラインを作成';

  @override
  String sleepPredictionNapNumber(int number) {
    return '昼寝 $number';
  }

  @override
  String get sleepPredictionAwakeLabel => '起きている';

  @override
  String get sleepPredictionNextNapPredictedLabel => '次の昼寝（予測）';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'あくびや目のこすりを見逃さないで — 時計より赤ちゃんがサインです。';

  @override
  String get sleepPredictionLogMoreNapsTip => '記録を増やすと精度が上がります';

  @override
  String get sleepPredictionLogASleepButton => '睡眠を記録';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return '睡眠 $minutes分 — タップして停止＆記録';
  }

  @override
  String get sleepPredictionStartSleepNow => '今すぐ睡眠を開始';

  @override
  String get sleepPredictionSomethingWentWrong => 'エラーが発生しました';

  @override
  String get bfScreenTitle => '母乳授乳';

  @override
  String get bfSessionInProgress => 'セッション進行中...';

  @override
  String get bfTrackNursingSessions => '授乳セッションを追跡。';

  @override
  String get bfLogAndStopButton => '記録して停止';

  @override
  String get bfStartSessionButton => 'セッション開始';

  @override
  String get bfSelectSideLabel => '側を選択';

  @override
  String get bfSideLeft => '左';

  @override
  String get bfSideRight => '右';

  @override
  String get bfSideBoth => '両方';

  @override
  String get bfAddNotesHint => 'メモを追加...';

  @override
  String get bfTodaysSessionsHeading => '今日のセッション';

  @override
  String bfSideLabel(String side) {
    return '$side 側';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes 分';
  }

  @override
  String get bfErrorLoading => '読み込みエラー';

  @override
  String get bfSaveError => '保存できませんでした。';

  @override
  String get mythBustersTitle => '育児の迷信を解明';

  @override
  String get mythBustersSubtitle => 'タップして真実を確認。';

  @override
  String get mythBustersMythBadge => '迷信';

  @override
  String get mythBustersFactBadge => '事実';

  @override
  String get mythCategoryFeeding => '授乳';

  @override
  String get mythCategoryCrying => '泣き声';

  @override
  String get mythCategorySleep => '睡眠';

  @override
  String get mythCategoryHealth => '健康';

  @override
  String get mythCategoryDevelopment => '発達';

  @override
  String get mythBuster1Myth => 'はちみつは colic（疝痛）を和らげる。';

  @override
  String get mythBuster1Fact =>
      '1歳未満の赤ちゃんには絶対にはちみつを与えないでください。乳児ボツリヌス症の原因となります。';

  @override
  String get mythBuster2Myth => '暑い日は水分補給に水を与える。';

  @override
  String get mythBuster2Fact =>
      '6ヶ月未満の赤ちゃんは母乳やミルクから十分な水分を得ています。水はナトリウム濃度を下げ危険です。';

  @override
  String get mythBuster3Myth => 'ミルク育児の方が母乳よりよく眠る。';

  @override
  String get mythBuster3Fact => 'ミルクの方が消化が遅いため長く寝ることもありますが、睡眠の質が良いとは限りません。';

  @override
  String get mythBuster4Myth => '泣かせっぱなしにすると自立心が育つ。';

  @override
  String get mythBuster4Fact => '新生児は自分で落ち着く能力がありません。泣きに応えることで愛着が形成されます。';

  @override
  String get mythBuster5Myth => '赤ちゃんが泣くのは空腹だから。';

  @override
  String get mythBuster5Fact => '空腹以外にも、疲れ、刺激過多、ガス、温度、おむつなど多くの理由があります。';

  @override
  String get mythBuster6Myth => '3ヶ月で夜通し眠るべき。';

  @override
  String get mythBuster6Fact => '夜間の目覚めは生物学的に正常です。1歳を過ぎてもよくあることです。';

  @override
  String get mythBuster7Myth => '寝る前の温かいお風呂は必ず眠りを誘う。';

  @override
  String get mythBuster7Fact => 'お風呂で興奮する子もいます。様子を見て朝風呂に変えるのも手です。';

  @override
  String get mythBuster8Myth => '歯が生える時は高熱や下痢になる。';

  @override
  String get mythBuster8Fact => '歯が生えることによる発熱や下痢はありません。感染症の可能性があるため医師に相談を。';

  @override
  String get mythBuster9Myth => '目にカジャル（アイライン）を塗るのは伝統的で安全。';

  @override
  String get mythBuster9Fact => 'カジャルには鉛が含まれていることがあり、神経障害を引き起こす危険があります。';

  @override
  String get mythBuster10Myth => '歩行器は歩く練習になる。';

  @override
  String get mythBuster10Fact => '歩行器は逆に歩く発達を遅らせます。階段からの転落事故も多く危険です。';

  @override
  String get mythBuster11Myth => '二ヶ国語は混乱を招き、言葉の発達を遅らせる。';

  @override
  String get mythBuster11Fact => '二ヶ国語の環境は言葉の発達を遅らせません。むしろ脳に良い刺激となります。';

  @override
  String get mythBuster12Myth => 'オイルマッサージで手足を伸ばすと強くなる。';

  @override
  String get mythBuster12Fact => '優しく撫でるマッサージは良いですが、無理に伸ばすのは骨折や関節損傷の危険があります。';

  @override
  String get mythBuster13Myth => '初乳は汚いので捨てるべき。';

  @override
  String get mythBuster13Fact => '初乳は「黄金の液体」と呼ばれ、免疫成分が詰まった最も貴重な栄養源です。';

  @override
  String get mythBuster14Myth => '新生児に砂糖水やはちみつ水を与えるのは伝統。';

  @override
  String get mythBuster14Fact =>
      '母乳以外のものは感染リスクを高めます。6ヶ月までは母乳（またはミルク）のみにしてください。';

  @override
  String get mythBuster15Myth => '早く離乳食を始めると夜よく眠る。';

  @override
  String get mythBuster15Fact => '6ヶ月前の離乳食は睡眠改善に効果はなく、アレルギーや消化不良のリスクを高めます。';

  @override
  String get mythBuster16Myth => '頭を剃ると髪が濃くなる。';

  @override
  String get mythBuster16Fact => '髪の質は遺伝で決まります。剃っても髪質は変わりません。';

  @override
  String get mythBuster17Myth => '熱がある時は厚着させて汗をかかせる。';

  @override
  String get mythBuster17Fact => '厚着は熱を閉じ込め危険です。軽装にして室温を調整してください。';

  @override
  String get mythBuster18Myth => 'ベビーパウダーはあせもを防ぐ。';

  @override
  String get mythBuster18Fact => 'パウダーの吸入は肺を傷つける恐れがあります。現在は使用を推奨していません。';

  @override
  String get mythBuster19Myth => '抱っこしすぎると甘やかしてしまう。';

  @override
  String get mythBuster19Fact => '抱っこはストレスを減らし、愛着を形成します。甘やかしにはなりません。';

  @override
  String get mythBuster20Myth => '膝の上で立たせるとO脚になる。';

  @override
  String get mythBuster20Fact => 'O脚は成長過程で自然に治ります。立たせる練習は足の筋力を鍛えます。';

  @override
  String get historyScreenTitle => '履歴';

  @override
  String get historyScreenSubtitle => 'すべての活動記録';

  @override
  String get historyDateToday => '今日';

  @override
  String get historyDateYesterday => '昨日';

  @override
  String get historyNoEntriesYet => '記録なし';

  @override
  String get historyStartTrackingPrompt => '記録を開始して活動を表示';

  @override
  String historyEntryCount(int count) {
    return '$count 件';
  }

  @override
  String get historyFailedToLoad => '読み込み失敗';

  @override
  String get historyRetryButton => '再試行';

  @override
  String get historyTypeFeed => '授乳';

  @override
  String get historyTypeBreastfeed => '母乳';

  @override
  String get historyTypeBreastLeft => '母乳（左）';

  @override
  String get historyTypeBreastRight => '母乳（右）';

  @override
  String get historyTypeBottle => '哺乳瓶';

  @override
  String get historyTypeSolidFood => '離乳食';

  @override
  String get historyTypePump => '搾乳';

  @override
  String get historyTypeDiaper => 'おむつ';

  @override
  String get historyTypeSleep => '睡眠';

  @override
  String get historyTypeWater => '水分';

  @override
  String get historyTypeTemperature => '体温';

  @override
  String get historyTypeGrowth => '成長';

  @override
  String get historyTypeActivity => '活動';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml 哺乳瓶';
  }

  @override
  String get historyDefaultSolidFood => '離乳食';

  @override
  String get historyLeftSide => '左側';

  @override
  String get historyRightSide => '右側';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml 搾乳';
  }

  @override
  String get historyPumped => '搾乳';

  @override
  String historySideLabel(String side) {
    return '$side 側';
  }

  @override
  String get historySleepSession => '睡眠セッション';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String historyMlAmount(String ml) {
    return '${ml}ml';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — 発熱';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '${weight}kg · ${height}cm';
  }

  @override
  String historyWeightKg(String weight) {
    return '${weight}kg';
  }

  @override
  String historyHeightCm(String height) {
    return '${height}cm';
  }

  @override
  String get helpTipsAppBarTitle => '育児のヒント';

  @override
  String get helpTipsAppBarSubtitle => '最初の12ヶ月の優しいガイド。';

  @override
  String get helpTipsSearchHint => 'ヒントを検索...';

  @override
  String get helpTipsCategoryAll => 'すべて';

  @override
  String get helpTipsCategoryFeeding => '授乳';

  @override
  String get helpTipsCategorySleep => '睡眠';

  @override
  String get helpTipsCategoryCrying => '泣き声';

  @override
  String get helpTipsCategoryGrowth => '成長';

  @override
  String get helpTipsCategoryCare => 'ケア';

  @override
  String get helpTipsMostPopularSectionTitle => '人気';

  @override
  String get helpTipsSleepEssentialsSectionTitle => '睡眠の基本';

  @override
  String get helpTipsViewAllLink => 'すべて見る ›';

  @override
  String get helpTipsCard13Title => 'Safe Sleep & SIDS Prevention';

  @override
  String get helpTipsCard13Subtitle =>
      'Lower the risk every time your baby sleeps.';

  @override
  String get helpTipsCard13Point1 =>
      'Always place your baby on their BACK to sleep, for naps and at night.';

  @override
  String get helpTipsCard13Point2 =>
      'Use a firm, flat sleep surface — a crib or bassinet with a fitted sheet only.';

  @override
  String get helpTipsCard13Point3 =>
      'Keep the crib bare: no pillows, blankets, bumpers or soft toys in the first year.';

  @override
  String get helpTipsCard13Point4 =>
      'Room-share (baby in your room, own sleep space) but do not bed-share.';

  @override
  String get helpTipsCard13Point5 =>
      'Avoid overheating — dress your baby in one light layer more than you wear.';

  @override
  String get helpTipsCard13Point6 =>
      'Offer a pacifier at sleep time once breastfeeding is established, if you choose to.';

  @override
  String get helpTipsCard14Title => 'Better Naps & Night Sleep';

  @override
  String get helpTipsCard14Subtitle =>
      'Gentle routines that help everyone rest.';

  @override
  String get helpTipsCard14Point1 =>
      'Watch for sleepy cues — yawning, rubbing eyes, staring — and start winding down early.';

  @override
  String get helpTipsCard14Point2 =>
      'Keep a short, consistent bedtime routine: bath or wipe, feed, dim lights, cuddle.';

  @override
  String get helpTipsCard14Point3 =>
      'Put your baby down drowsy but awake so they learn to settle themselves.';

  @override
  String get helpTipsCard14Point4 =>
      'Keep night feeds calm and quiet — low light, little talking, straight back to sleep.';

  @override
  String get helpTipsCard14Point5 =>
      'Expect wake-ups; night sleep gradually lengthens over the first year.';

  @override
  String get helpTipsCard14Point6 =>
      'A dark, quiet room and steady white noise can help lengthen naps.';

  @override
  String get helpTipsCard15Title => 'Soothing a Crying Baby';

  @override
  String get helpTipsCard15Subtitle => 'Work through the calm-down checklist.';

  @override
  String get helpTipsCard15Point1 =>
      'Run the basics first: hungry, wet or dirty diaper, too hot or cold, tired.';

  @override
  String get helpTipsCard15Point2 =>
      'Hold skin-to-skin or swaddle a young baby snugly to help them feel secure.';

  @override
  String get helpTipsCard15Point3 =>
      'Try gentle motion — rocking, a walk, or a stroller ride — with soft shushing.';

  @override
  String get helpTipsCard15Point4 =>
      'Offer a feed or a pacifier; sucking is calming even when not hungry.';

  @override
  String get helpTipsCard15Point5 =>
      'Reduce stimulation: dim the lights, lower noise, move to a quiet room.';

  @override
  String get helpTipsCard15Point6 =>
      'If you feel overwhelmed, it is okay to place baby safely down and take a short break.';

  @override
  String get helpTipsCard16Title => 'Fever & When to Call the Doctor';

  @override
  String get helpTipsCard16Subtitle => 'Know the signs that need medical help.';

  @override
  String get helpTipsCard16Point1 =>
      'Any fever in a baby under 3 months (100.4°F / 38°C or higher) — call the doctor right away.';

  @override
  String get helpTipsCard16Point2 =>
      'Trouble breathing, fast breathing, or blue lips or skin — seek help immediately.';

  @override
  String get helpTipsCard16Point3 =>
      'Refusing feeds, far fewer wet diapers, or no tears when crying (dehydration).';

  @override
  String get helpTipsCard16Point4 =>
      'Unusually drowsy, floppy, or very hard to wake, or a high-pitched persistent cry.';

  @override
  String get helpTipsCard16Point5 =>
      'A rash that does not fade when pressed, a stiff neck, or a bulging soft spot.';

  @override
  String get helpTipsCard16Point6 =>
      'Trust your instincts — if something feels seriously wrong, get medical advice.';

  @override
  String get helpTipsCard17Title => 'Baby-Proofing Your Home';

  @override
  String get helpTipsCard17Subtitle =>
      'Make each room safe as your baby moves.';

  @override
  String get helpTipsCard17Point1 =>
      'Secure heavy furniture and TVs to the wall so they cannot tip over.';

  @override
  String get helpTipsCard17Point2 =>
      'Cover electrical outlets and keep cords and blind pulls out of reach.';

  @override
  String get helpTipsCard17Point3 =>
      'Use safety gates at the top and bottom of stairs once baby is mobile.';

  @override
  String get helpTipsCard17Point4 =>
      'Keep small objects, coins, button batteries and magnets well out of reach.';

  @override
  String get helpTipsCard17Point5 =>
      'Store medicines, cleaners and sharp items in locked or high cabinets.';

  @override
  String get helpTipsCard17Point6 =>
      'Set your water heater to 120°F (49°C) to prevent bath scalds.';

  @override
  String get helpTipsCard18Title => 'Vaccination Basics';

  @override
  String get helpTipsCard18Subtitle => 'Keep your baby protected on schedule.';

  @override
  String get helpTipsCard18Point1 =>
      'Vaccines protect your baby from serious, preventable illnesses — keep to the schedule.';

  @override
  String get helpTipsCard18Point2 =>
      'Follow your country\'s immunization schedule; your pediatrician will guide the timing.';

  @override
  String get helpTipsCard18Point3 =>
      'Mild fever or fussiness for a day after a shot is common and usually harmless.';

  @override
  String get helpTipsCard18Point4 =>
      'A cold or minor illness is usually not a reason to delay a vaccine — ask your doctor.';

  @override
  String get helpTipsCard18Point5 =>
      'Keep a record of every vaccine and bring it to each visit.';

  @override
  String get helpTipsCard18Point6 =>
      'Ask your doctor about any missed doses — catch-up schedules are available.';

  @override
  String get helpTipsGeneralGuidanceDisclaimer => '一般的なアドバイスです。医師の指示に従ってください。';

  @override
  String get helpTipsCard1Title => '授乳のタイミングと内容';

  @override
  String get helpTipsCard1Subtitle => '0〜12ヶ月の授乳ガイド。';

  @override
  String get helpTipsCard1Point1 => '0〜6ヶ月：母乳またはミルクのみ。水やジュースは不要。';

  @override
  String get helpTipsCard1Point2 => '新生児は1日8〜12回。時計ではなく赤ちゃんの欲求に合わせて。';

  @override
  String get helpTipsCard1Point3 => '6ヶ月頃：支えで座り、食べ物に興味を示したら離乳食開始。';

  @override
  String get helpTipsCard1Point4 => '最初の食事：鉄分豊富なペースト（シリアル、豆、野菜）。';

  @override
  String get helpTipsCard1Point5 => '6〜9ヶ月：母乳に加え、1日2〜3回の離乳食。';

  @override
  String get helpTipsCard1Point6 => '9〜12ヶ月：手づかみ食べを促し、スキルを向上。';

  @override
  String get helpTipsCard1Point7 => '1歳まではちみつは厳禁。塩や砂糖も控えて。';

  @override
  String get helpTipsCard2Title => 'アレルギーとアレルゲン';

  @override
  String get helpTipsCard2Subtitle => 'ピーナッツ、卵、乳製品の安全な導入。';

  @override
  String get helpTipsCard2Point1 => '6ヶ月頃から、アレルゲンを1つずつ導入。';

  @override
  String get helpTipsCard2Point2 => '早期導入はアレルギー予防に役立ちます。';

  @override
  String get helpTipsCard2Point3 => '反応を確認するため、午前中に少量から。';

  @override
  String get helpTipsCard2Point4 => '新しい食材は2〜3日空けてから。';

  @override
  String get helpTipsCard2Point5 => '軽度の反応（発疹、嘔吐）があれば医師に相談。';

  @override
  String get helpTipsCard2Point6 => '呼吸困難や顔の腫れは緊急事態。すぐに救急へ。';

  @override
  String get helpTipsCard2Point7 => '耐性を維持するため、定期的に与えましょう。';

  @override
  String get helpTipsCard3Title => '母乳授乳のサポート';

  @override
  String get helpTipsCard3Subtitle => 'ラッチ、供給、搾乳、卒乳。';

  @override
  String get helpTipsCard3Point1 => '良いラッチ：口を大きく開け、顎が乳房に触れている。';

  @override
  String get helpTipsCard3Point2 => '授乳は痛くないはず。痛みが続く場合はラッチが浅い可能性。';

  @override
  String get helpTipsCard3Point3 => '需要と供給：吸わせる（または搾乳する）ほど母乳は作られます。';

  @override
  String get helpTipsCard3Point4 => '夕方の頻回授乳は成長の証。母乳不足ではありません。';

  @override
  String get helpTipsCard3Point5 => 'おしっこの回数（1日6回以上）が十分なら母乳は足りています。';

  @override
  String get helpTipsCard3Point6 => '搾乳保存：常温4時間、冷蔵4日、冷凍6ヶ月。';

  @override
  String get helpTipsCard3Point7 => '卒乳は徐々に。授乳回数を減らして調整。';

  @override
  String get helpTipsCard4Title => 'ミルク授乳';

  @override
  String get helpTipsCard4Subtitle => '選択、混合、保存、ペース授乳。';

  @override
  String get helpTipsCard4Point1 => '鉄分強化ミルクならどれでもOK。高価＝良いとは限りません。';

  @override
  String get helpTipsCard4Point2 => '粉と水の比率は厳守。濃くしたり薄くしたりしないで。';

  @override
  String get helpTipsCard4Point3 => '安全な水を使用。必要に応じて煮沸して冷ます。';

  @override
  String get helpTipsCard4Point4 => '飲み残しは1時間以内に破棄。';

  @override
  String get helpTipsCard4Point5 => '冷蔵したミルクは24時間以内。再加熱は一度だけ。';

  @override
  String get helpTipsCard4Point6 => 'ペース授乳：赤ちゃんを立て、哺乳瓶を水平に。';

  @override
  String get helpTipsCard4Point7 => 'ブランド変更は慎重に。医師に相談を。';

  @override
  String get helpTipsCard5Title => '睡眠 — スケジュールと安全';

  @override
  String get helpTipsCard5Subtitle => '月齢別の時間、昼寝、夜泣き、安全な睡眠。';

  @override
  String get helpTipsCard5Point1 => '安全な睡眠：仰向け、ベビーベッド、一人で。';

  @override
  String get helpTipsCard5Point2 => 'ベッドには枕やぬいぐるみは置かない。';

  @override
  String get helpTipsCard5Point3 => '新生児は14〜17時間。6ヶ月で夜間睡眠が長くなる。';

  @override
  String get helpTipsCard5Point4 => '時計より起きている時間を意識。疲れすぎると寝つきが悪くなる。';

  @override
  String get helpTipsCard5Point5 => '就寝ルーチン（風呂、授乳、歌）で睡眠を教える。';

  @override
  String get helpTipsCard5Point6 => '夜泣きは1歳過ぎまで正常。徐々に減ります。';

  @override
  String get helpTipsCard5Point7 => '最初の6ヶ月は同室で寝る（ベッドは別）。';

  @override
  String get helpTipsCard6Title => '泣き声の理解';

  @override
  String get helpTipsCard6Subtitle => '泣き声の種類とあやし方。';

  @override
  String get helpTipsCard6Point1 => '空腹はリズムがある。痛みは突然で高い声。';

  @override
  String get helpTipsCard6Point2 => 'チェックリスト：空腹→おむつ→疲れ→温度→安心感。';

  @override
  String get helpTipsCard6Point3 => '5つのS：おくるみ、横向き、シュー音、揺れ、吸う。';

  @override
  String get helpTipsCard6Point4 => '夕方の泣きは6週でピーク、3〜4ヶ月で落ち着く。';

  @override
  String get helpTipsCard6Point5 => '疝痛（コリック）は健康な子でも起こる。あなたのせいではありません。';

  @override
  String get helpTipsCard6Point6 => '赤ちゃんを安全な場所に置き、5分休憩してもOK。';

  @override
  String get helpTipsCard6Point7 => '異常な泣き声や発熱は医師へ。';

  @override
  String get helpTipsCard7Title => '成長の節目';

  @override
  String get helpTipsCard7Subtitle => '体重、身長、頭囲の目標。';

  @override
  String get helpTipsCard7Point1 => '2週間で出生体重に戻り、5ヶ月で倍になる。';

  @override
  String get helpTipsCard7Point2 => '平均より、赤ちゃんの成長曲線が重要。';

  @override
  String get helpTipsCard7Point3 => '検診ごとに記録を。';

  @override
  String get helpTipsCard7Point4 => '成長スパート：3週、6週、3ヶ月、6ヶ月。';

  @override
  String get helpTipsCard7Point5 => 'ハイハイは6〜11ヶ月と幅がある。';

  @override
  String get helpTipsCard7Point6 => 'トラッカーで成長曲線を確認。';

  @override
  String get helpTipsCard7Point7 => '曲線が大きく外れる場合は医師に相談。';

  @override
  String get helpTipsCard8Title => '歯の生え始め';

  @override
  String get helpTipsCard8Subtitle => 'サイン、あやし方、歯ではないもの。';

  @override
  String get helpTipsCard8Point1 => '最初の歯は4〜10ヶ月頃。';

  @override
  String get helpTipsCard8Point2 => 'サイン：よだれ、噛む、歯茎の腫れ。';

  @override
  String get helpTipsCard8Point3 => '高熱や下痢は歯のせいではない。医師へ。';

  @override
  String get helpTipsCard8Point4 => '冷やした歯固めや清潔な布で落ち着かせる。';

  @override
  String get helpTipsCard8Point5 => '歯固めジェルやネックレスは避ける。';

  @override
  String get helpTipsCard8Point6 => '最初の歯からフッ素入り歯磨き粉を米粒分。';

  @override
  String get helpTipsCard9Title => 'お風呂とスキンケア';

  @override
  String get helpTipsCard9Subtitle => '頻度、へその緒、乾燥肌。';

  @override
  String get helpTipsCard9Point1 => '週2〜3回で十分。毎日だと乾燥する。';

  @override
  String get helpTipsCard9Point2 => 'へその緒が取れるまではスポンジバスで。';

  @override
  String get helpTipsCard9Point3 => '水温37〜38°C。手首で確認。';

  @override
  String get helpTipsCard9Point4 => '目を離さない。';

  @override
  String get helpTipsCard9Point5 => '無香料の保湿剤で乾燥を防ぐ。';

  @override
  String get helpTipsCard9Point6 => '乳児湿疹は自然に治る。';

  @override
  String get helpTipsCard10Title => 'おむつの基本';

  @override
  String get helpTipsCard10Subtitle => '頻度、かぶれ予防。';

  @override
  String get helpTipsCard10Point1 => '新生児は1日6〜10回。';

  @override
  String get helpTipsCard10Point2 => 'うんちはすぐ交換。夜間は汚れていなければ授乳時のみ。';

  @override
  String get helpTipsCard10Point3 => 'かぶれ予防：こまめな交換、乾燥、おむつなし時間。';

  @override
  String get helpTipsCard10Point4 => '赤くなったら亜鉛華軟膏を。';

  @override
  String get helpTipsCard10Point5 => 'ひどいかぶれは医師へ。';

  @override
  String get helpTipsCard10Point6 => '女の子は前から後ろへ拭く。';

  @override
  String get helpTipsCard11Title => 'タミータイムと遊び';

  @override
  String get helpTipsCard11Subtitle => '首を鍛え、脳を育てる。';

  @override
  String get helpTipsCard11Point1 => '初日から開始：数分間、起きている時に。';

  @override
  String get helpTipsCard11Point2 => '2〜3ヶ月で合計15〜30分。';

  @override
  String get helpTipsCard11Point3 => '嫌がるなら胸の上で。';

  @override
  String get helpTipsCard11Point4 => '話しかけ、歌い、読み聞かせが最高の遊び。';

  @override
  String get helpTipsCard11Point5 => 'コントラストの強い模様や日用品で十分。';

  @override
  String get helpTipsCard11Point6 => '18ヶ月までスクリーンタイムは避ける。';

  @override
  String get helpTipsCard12Title => '医師に相談すべき時';

  @override
  String get helpTipsCard12Subtitle => '親が知っておくべき危険信号。';

  @override
  String get helpTipsCard12Point1 => '3ヶ月未満で38°C以上の熱：すぐに医師へ。';

  @override
  String get helpTipsCard12Point2 => '呼吸困難、唇が青い、うめき声は緊急事態。';

  @override
  String get helpTipsCard12Point3 => '脱水：おしっこが少ない、涙が出ない、大泉門のへこみ。';

  @override
  String get helpTipsCard12Point4 => '授乳拒否や激しい嘔吐。';

  @override
  String get helpTipsCard12Point5 => 'ぐったりしている、泣き止まない。';

  @override
  String get helpTipsCard12Point6 => '押しても消えない発疹。';

  @override
  String get helpTipsCard12Point7 => '直感を信じて。医師に相談して損はありません。';

  @override
  String get helpfulVideosScreenTitle => '役立つ動画';

  @override
  String get helpfulVideosSubtitle => '新米パパママのためのYouTube動画';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTubeで見る';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'YouTubeが開けません。インストールされていますか？';

  @override
  String get helpfulVideosUnableToConnect => '接続できません。';

  @override
  String get helpfulVideosCategoryBreastfeeding => '母乳授乳';

  @override
  String get helpfulVideosGoodLatchTitle => '正しいラッチの仕方';

  @override
  String get helpfulVideosGoodLatchDescription => '痛みを防ぎ、効率的に授乳するためのステップガイド。';

  @override
  String get helpfulVideosIncreaseSupplyTitle => '母乳量を増やす';

  @override
  String get helpfulVideosIncreaseSupplyDescription => '授乳頻度や姿勢など、母乳量を増やすヒント。';

  @override
  String get helpfulVideosPositionsTitle => '授乳の姿勢';

  @override
  String get helpfulVideosPositionsDescription => '快適な授乳姿勢を見つけましょう。';

  @override
  String get helpfulVideosPumpingStoringTitle => '搾乳と保存';

  @override
  String get helpfulVideosPumpingStoringDescription => '搾乳器の使い方と安全な保存ガイド。';

  @override
  String get helpfulVideosCategoryBabyMassage => 'ベビーマッサージ';

  @override
  String get helpfulVideosIndianMassageTitle => 'インド式ベビーマッサージ';

  @override
  String get helpfulVideosIndianMassageDescription => '絆を深め、成長を促す伝統的なマッサージ。';

  @override
  String get helpfulVideosColicMassageTitle => '疝痛（コリック）緩和マッサージ';

  @override
  String get helpfulVideosColicMassageDescription => 'ガスを出し、痛みを和らげるお腹のマッサージ。';

  @override
  String get helpfulVideosFullBodyMassageTitle => '全身マッサージ';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      '新生児のための安全な全身マッサージルーチン。';

  @override
  String get helpfulVideosCategorySleepTraining => '睡眠トレーニング';

  @override
  String get helpfulVideosBedtimeRoutineTitle => '就寝ルーチンの設定';

  @override
  String get helpfulVideosBedtimeRoutineDescription => '睡眠を教えるための落ち着いたルーチン作り。';

  @override
  String get helpfulVideosSafeSleepTitle => '安全な睡眠ガイド';

  @override
  String get helpfulVideosSafeSleepDescription => 'SIDS予防のための安全な睡眠の推奨事項。';

  @override
  String get helpfulVideosWakeWindowsTitle => '起きている時間の理解';

  @override
  String get helpfulVideosWakeWindowsDescription => '疲れすぎを防ぐための昼寝のタイミング。';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle => '睡眠トレーニング方法';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      '様々な睡眠トレーニング手法の概要。';

  @override
  String get helpfulVideosCategorySoothingCrying => '泣き止ませ方';

  @override
  String get helpfulVideosFiveSTitle => '5つのSで落ち着かせる';

  @override
  String get helpfulVideosFiveSDescription => '泣き止ませるための実証済みの方法。';

  @override
  String get helpfulVideosSwaddleTitle => 'おくるみの巻き方';

  @override
  String get helpfulVideosSwaddleDescription => '赤ちゃんを安全に包む正しい方法。';

  @override
  String get helpfulVideosColicTitle => '疝痛（コリック）の理解';

  @override
  String get helpfulVideosColicDescription => 'コリックの原因と緩和戦略。';

  @override
  String get helpfulVideosBabywearingTitle => '抱っこ紐で泣き止ませる';

  @override
  String get helpfulVideosBabywearingDescription => '抱っこ紐が泣き止ませに役立つ理由。';

  @override
  String get helpfulVideosCategoryFirstFoods => '最初の離乳食';

  @override
  String get helpfulVideosStartingSolidsTitle => '6ヶ月からの離乳食';

  @override
  String get helpfulVideosStartingSolidsDescription => '開始のサインと最初の食材。';

  @override
  String get helpfulVideosBlwTitle => '手づかみ食べガイド';

  @override
  String get helpfulVideosBlwDescription => 'ペーストを使わない手づかみ食べの導入。';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'インドの最初の離乳食';

  @override
  String get helpfulVideosIndianFirstFoodsDescription => 'キチュリやダルなど、伝統的な離乳食。';

  @override
  String get helpfulVideosAllergensTitle => 'アレルゲンの安全な導入';

  @override
  String get helpfulVideosAllergensDescription => 'アレルギーリスクを減らすための導入方法。';

  @override
  String get reassuranceMsgOverwhelmed => '圧倒されるのは当然です。';

  @override
  String get reassuranceMsgNotPerfect => '完璧でなくていい、そばにいるだけで十分。';

  @override
  String get reassuranceMsgAskForHelp => '助けを求めるのは強さの証。';

  @override
  String get reassuranceMsgBabyKnowsLove => '赤ちゃんはあなたの愛を知っています。';

  @override
  String get reassuranceMsgPhaseWillPass => 'この時期は必ず過ぎ去ります。';

  @override
  String get reassuranceMsgRestWhenYouCan => '休める時に休んで。';

  @override
  String get reassuranceMsgYouAreEnough => 'あなたは十分頑張っています。';

  @override
  String get reassuranceMsgTrustInstincts => '直感を信じて。';

  @override
  String get reassuranceMsgOkayToCry => '泣いても大丈夫。';

  @override
  String get reassuranceMsgNotAlone => 'あなたは一人ではありません。';

  @override
  String get reassuranceMsgWorriedMeansGoodParent => '心配するのは良い親の証拠。';

  @override
  String get reassuranceMsgProgressOverPerfection => '完璧より進歩を。';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription => '24時間無料メンタルヘルス相談。';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription => '無料心理カウンセリング。';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Helpline';

  @override
  String get reassuranceHelplineSnehiDescription => '感情サポートと自殺予防。';

  @override
  String get reassuranceAppBarTitle => 'よく頑張っています';

  @override
  String get reassuranceSupportHelplinesTitle => '相談窓口';

  @override
  String get reassuranceMoreRemindersTitle => 'その他のリマインダー';

  @override
  String get reassuranceReminderForYouLabel => 'あなたへのリマインダー';

  @override
  String get reassuranceTapForNextLabel => 'タップして次へ';

  @override
  String get reassuranceBreathingExerciseTitle => '呼吸エクササイズ';

  @override
  String get reassuranceBoxBreathingSubtitle => '4-4-4呼吸法で神経を落ち着かせる';

  @override
  String get reassuranceReadyLabel => '準備完了';

  @override
  String get reassuranceBreathPhaseBreatheIn => '吸う';

  @override
  String get reassuranceBreathPhaseHold => '止める';

  @override
  String get reassuranceBreathPhaseBreatheOut => '吐く';

  @override
  String get reassuranceBreathPhaseRest => '休む';

  @override
  String get reassuranceBreathChipIn => '吸う';

  @override
  String get reassuranceBreathChipHold => '止める';

  @override
  String get reassuranceBreathChipOut => '吐く';

  @override
  String get reassuranceStopExerciseButton => '停止';

  @override
  String get reassuranceStartBreathingButton => '呼吸を開始';

  @override
  String get reassuranceCallButton => '電話';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return '完了サイクル: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number のダイヤラーを開けませんでした';
  }

  @override
  String get waterTrackerAppBarTitle => '水分補給トラッカー';

  @override
  String get waterTrackerAppBarSubtitle => '水分補給を忘れずに。';

  @override
  String get waterTrackerTodaysLogTitle => '今日のログ';

  @override
  String get waterTrackerErrorLoadingData => '読み込みエラー';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '/ ${goal}ml 目標';
  }

  @override
  String get waterTrackerQuickAddTitle => 'クイック追加';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError => '保存できませんでした。';

  @override
  String get vaccinationAgeBirth => '出生時';

  @override
  String get vaccinationAge6Weeks => '6週';

  @override
  String get vaccinationAge10Weeks => '10週';

  @override
  String get vaccinationAge14Weeks => '14週';

  @override
  String get vaccinationAge6Months => '6ヶ月';

  @override
  String get vaccinationAge9Months => '9ヶ月';

  @override
  String get vaccinationAge12Months => '12ヶ月';

  @override
  String get vaccinationAge15Months => '15ヶ月';

  @override
  String get vaccinationAge18Months => '18ヶ月';

  @override
  String get vaccinationAge2Years => '2歳';

  @override
  String get vaccinationAge4To6Years => '4〜6歳';

  @override
  String get vaccinationScheduleTitle => '予防接種スケジュール';

  @override
  String get vaccinationTrackImmunizationSubtitle => '接種状況を追跡。';

  @override
  String get vaccinationSetupBabyFirstTitle => '先に赤ちゃんの情報を設定';

  @override
  String get vaccinationSetupBabyFirstBody => '生年月日を入力してスケジュールを作成。';

  @override
  String get vaccinationAppBarTitle => '予防接種';

  @override
  String get vaccinationAppBarSubtitle => '接種状況を管理';

  @override
  String get vaccinationOnTrackTitle => '順調です';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の接種が遅れています',
      one: '1件の接種が遅れています',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => '遅れている接種はありません。';

  @override
  String get vaccinationConsultPediatricianBody => '医師に相談してください。';

  @override
  String get vaccinationGivenLabel => '接種済み';

  @override
  String get vaccinationCompletedLabel => '完了';

  @override
  String get vaccinationAgeGroupsTitle => '年齢グループ';

  @override
  String get vaccinationTrackByAgeSubtitle => '年齢別に追跡';

  @override
  String get vaccinationSearchHint => 'ワクチンや病気を検索...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'この年齢グループのワクチンはありません。';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" に一致するものはありません。';
  }

  @override
  String get vaccinationDueOnLabel => '予定日';

  @override
  String get vaccinationStatusLabel => 'ステータス';

  @override
  String get vaccinationStatusDone => '完了';

  @override
  String get vaccinationStatusOverdue => '期限切れ';

  @override
  String get vaccinationStatusUpcoming => '予定';

  @override
  String get vaccinationNotesLabel => 'メモ';

  @override
  String get vaccinationAddNoteLabel => 'メモを追加';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title を未完了にしました';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title を完了にしました';
  }

  @override
  String get vaccinationUndoButton => '取り消し';

  @override
  String get vaccinationMarkDoneButton => '完了にする';

  @override
  String get vaccinationStatusCompleted => '完了';

  @override
  String get vaccinationStatusDueNow => '今すぐ';
}
