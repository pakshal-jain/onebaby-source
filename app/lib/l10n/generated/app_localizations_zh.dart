// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => '退出应用？';

  @override
  String get shellExitAppBody => '确定要退出 OneBaby 吗？';

  @override
  String get shellCancelButton => '取消';

  @override
  String get shellExitButton => '退出';

  @override
  String get shellNavHome => '首页';

  @override
  String get shellNavCry => '哭声分析';

  @override
  String get shellNavSleep => '睡眠';

  @override
  String get shellNavRemind => '提醒';

  @override
  String get shellNavProfile => '个人中心';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI 赋能，科学育儿';

  @override
  String get splashLoading => '加载中...';

  @override
  String get toolCryAnalyzerTitle => '哭声分析';

  @override
  String get toolCryAnalyzerDescription => '利用 AI 识别宝宝哭声的含义。';

  @override
  String get toolSleepPredictionTitle => '睡眠预测';

  @override
  String get toolSleepPredictionDescription => '基于 AI 的下一次睡眠窗口预测。';

  @override
  String get toolTrackerTitle => '记录追踪';

  @override
  String get toolTrackerDescription => '喂养、睡眠、尿布、生长曲线及汇总。';

  @override
  String get toolVaccinationTitle => '疫苗接种';

  @override
  String get toolVaccinationDescription => '疫苗接种计划与完成情况追踪。';

  @override
  String get toolDietChartTitle => '宝宝饮食表';

  @override
  String get toolDietChartDescription => '适合各年龄段的食物添加建议与饮食计划。';

  @override
  String get toolUsefulTipsTitle => '育儿小贴士';

  @override
  String get toolUsefulTipsDescription => '基于科学证据的各年龄段育儿建议。';

  @override
  String get toolMythbustersTitle => '育儿辟谣';

  @override
  String get toolMythbustersDescription => '破解常见的育儿误区。';

  @override
  String get toolHealthRecordsTitle => '健康档案';

  @override
  String get toolHealthRecordsDescription => '宝宝的电子健康记录。';

  @override
  String get toolRemindersTitle => '提醒事项';

  @override
  String get toolRemindersDescription => '安排和管理宝宝的日常提醒。';

  @override
  String get toolSoundsTitle => '安抚声音';

  @override
  String get toolSoundsDescription => '为宝宝准备的白噪音和摇篮曲。';

  @override
  String get toolCommunityChatTitle => '社区交流';

  @override
  String get toolCommunityChatDescription => '与其他家长交流分享。';

  @override
  String get toolMemoriesTitle => '成长回忆';

  @override
  String get toolMemoriesDescription => '记录里程碑和珍贵瞬间。';

  @override
  String get toolMilestonesTitle => '成长里程碑';

  @override
  String get toolMilestonesDescription => '庆祝每一个小进步（第一次微笑、坐、爬……）。';

  @override
  String get allToolsAvailableFeaturesTitle => '可用功能';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count 个自定义模块';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '未找到与 \"$query\" 匹配的模块';
  }

  @override
  String get allToolsScreenTitle => '所有工具';

  @override
  String get allToolsScreenSubtitle => '探索快捷方式与自定义\n育儿功能。';

  @override
  String get allToolsSearchHint => '搜索工具...';

  @override
  String get allToolsUtilityTag => '实用工具';

  @override
  String get milestonesScreenTitle => '成长里程碑';

  @override
  String get milestonesScreenSubtitle => '庆祝每一个小进步 ❤';

  @override
  String get milestoneProgressHeading => '里程碑进度';

  @override
  String get milestonesHeroTitle => '追踪宝宝的特别时刻';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => '已达成里程碑';

  @override
  String get milestonesNoNeedToTypeTitle => '无需打字！';

  @override
  String get milestonesNoNeedToTypeBody => '发生时只需点击一下，我们会为您记录日期。';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days 天';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months 个月 $days 天';
  }

  @override
  String babyAgeDisplayDays(int days) {
    return '$days天大';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    return '$weeks周大';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    return '$months个月大';
  }

  @override
  String babyAgeDisplayYears(int years) {
    return '$years岁';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    return '$years岁$months个月';
  }

  @override
  String get milestoneNotYetLabel => '尚未达成';

  @override
  String get milestoneMarkAsDoneButton => '标记为已完成';

  @override
  String get milestoneFirstSmileTitle => '第一次微笑';

  @override
  String get milestoneFirstSmileSubtitle => '第一次露出笑容';

  @override
  String get milestoneFirstLaughTitle => '第一次大笑';

  @override
  String get milestoneFirstLaughSubtitle => '第一次开怀大笑';

  @override
  String get milestoneRollsOverTitle => '翻身';

  @override
  String get milestoneRollsOverSubtitle => '从腹部翻到背部';

  @override
  String get milestoneFirstSitTitle => '第一次坐';

  @override
  String get milestoneFirstSitSubtitle => '无需支撑独立坐起';

  @override
  String get milestoneFirstCrawlTitle => '第一次爬行';

  @override
  String get milestoneFirstCrawlSubtitle => '手膝着地爬行';

  @override
  String get milestoneFirstStandTitle => '第一次站立';

  @override
  String get milestoneFirstStandSubtitle => '在支撑下站立';

  @override
  String get milestoneWaveByeTitle => '挥手再见';

  @override
  String get milestoneWaveByeSubtitle => '学会挥手说再见';

  @override
  String get milestoneFirstClapTitle => '第一次鼓掌';

  @override
  String get milestoneFirstClapSubtitle => '学会拍手';

  @override
  String get milestoneFirstWordTitle => '第一个词';

  @override
  String get milestoneFirstWordSubtitle => '说出第一个词';

  @override
  String get milestoneFirstStepsTitle => '迈出第一步';

  @override
  String get milestoneFirstStepsSubtitle => '无需支撑独立行走';

  @override
  String get trackerAppBarTitle => '宝宝记录器';

  @override
  String get trackerAppBarSubtitle => '追踪 · 护理 · 成长';

  @override
  String get trackerLogsButton => '记录日志';

  @override
  String get trackerUndoButton => '撤销';

  @override
  String get trackerSectionFeed => '喂养';

  @override
  String trackerCountToday(int count) {
    return '今日 $count 次';
  }

  @override
  String get trackerBreastfeedingHeading => '母乳喂养';

  @override
  String get trackerBottleSolidHeading => '奶瓶与辅食';

  @override
  String get updateRequiredTitle => '更新 One Baby';

  @override
  String get updateRequiredBody => '此版本已过期。请更新后继续使用 One Baby——只需片刻。';

  @override
  String get updateRequiredButton => '立即更新';

  @override
  String get updateRequiredStoreError =>
      '无法打开应用商店。请在 Google Play 中搜索 One Baby。';

  @override
  String get trackerBreastfeedingLeft => '左侧\n母乳';

  @override
  String get trackerBreastfeedingRight => '右侧\n母乳';

  @override
  String get trackerTapToStop => '点击停止';

  @override
  String get trackerTapToStart => '点击开始';

  @override
  String get trackerTapToLog => '点击记录';

  @override
  String get trackerLabelBottle => '奶瓶';

  @override
  String get trackerLabelSolidFood => '辅食';

  @override
  String get trackerLabelSolid => '辅食';

  @override
  String get trackerLabelDiaper => '尿布';

  @override
  String get trackerLabelSleep => '睡眠';

  @override
  String get trackerLabelPump => '吸奶';

  @override
  String get trackerLabelTemperature => '体温';

  @override
  String get trackerPumpUppercase => '吸奶';

  @override
  String get trackerPumpingInProgress => '吸奶中…';

  @override
  String get trackerDiaperUppercase => '尿布';

  @override
  String get trackerSleepUppercase => '睡眠';

  @override
  String get trackerAwake => '清醒';

  @override
  String get trackerSleepingEllipsis => '睡眠中...';

  @override
  String get trackerBabyIsSleepingNow => '宝宝正在睡觉';

  @override
  String get trackerBabyIsCurrentlyAwake => '宝宝目前清醒';

  @override
  String get trackerStartSleepButton => '开始睡眠';

  @override
  String get trackerStopSleepButton => '结束睡眠';

  @override
  String get trackerGrowthUppercase => '生长记录';

  @override
  String get trackerGrowthMetricWeight => '体重';

  @override
  String get trackerGrowthMetricHeight => '身高';

  @override
  String get trackerGrowthMetricHead => '头围';

  @override
  String get trackerHeadCircumference => '头围';

  @override
  String get trackerLatestEntry => '最新记录';

  @override
  String get trackerTemperatureUppercase => '体温';

  @override
  String get trackerTempStatusLow => '偏低';

  @override
  String get trackerTempStatusHigh => '偏高';

  @override
  String get trackerTempStatusNormal => '正常';

  @override
  String get trackerDiaperWet => '尿湿';

  @override
  String get trackerDiaperDirty => '脏污';

  @override
  String get trackerDiaperMixed => '混合';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '已记录 $label';
  }

  @override
  String get trackerSleepDiscardedTooShort => '时间太短 — 睡眠记录已丢弃';

  @override
  String get trackerLogSyncFailedError => '仅保存在此设备上 — 请检查网络连接并重试同步。';

  @override
  String get trackerSleepStarted => '睡眠已开始';

  @override
  String get trackerPumpStarted => '吸奶已开始';

  @override
  String trackerBreastSideStarted(String side) {
    return '开始喂$side边';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return '$side侧母乳';
  }

  @override
  String get trackerPumpSessionLabel => '吸奶记录';

  @override
  String get trackerSleepStreamLabel => '睡眠记录';

  @override
  String get trackerStopButton => '停止';

  @override
  String get trackerLogAFeedTitle => '记录喂养';

  @override
  String get trackerPickLoggingCategory => '选择记录类别';

  @override
  String get trackerStartLeft => '从左侧开始';

  @override
  String get trackerStartRight => '从右侧开始';

  @override
  String get trackerEnterVolume => '输入容量';

  @override
  String get trackerFoodName => '食物名称';

  @override
  String get trackerBottleFeedTitle => '奶瓶喂养';

  @override
  String get trackerHowMuchDidBabyDrink => '宝宝喝了多少？';

  @override
  String get trackerCancelButton => '取消';

  @override
  String get trackerManualFeedTitle => '添加喂养';

  @override
  String get trackerManualFeedSubtitle => '记录已经发生的喂养';

  @override
  String get trackerStartOrManualSubtitle => '你想如何记录?';

  @override
  String get trackerStartTimerLabel => '开始计时';

  @override
  String get trackerStartTimerHint => '从现在起实时记录';

  @override
  String get trackerEnterManuallyLabel => '手动输入';

  @override
  String get trackerEnterManuallyHint => '已经发生 — 选择时间';

  @override
  String get trackerManualPumpTitle => '添加吸奶';

  @override
  String get trackerManualPumpSubtitle => '记录已经发生的吸奶';

  @override
  String get trackerManualSleepTitle => '添加睡眠';

  @override
  String get trackerManualSleepSubtitle => '记录已经发生的睡眠';

  @override
  String trackerManualStartedAt(String time) {
    return '$time 开始';
  }

  @override
  String get trackerManualToday => '今天';

  @override
  String get trackerManualMinutesSuffix => '分钟';

  @override
  String get trackerManualLogButton => '记录';

  @override
  String get trackerManualDurationError => '请输入 1 到 1440 分钟之间的时长';

  @override
  String get trackerSaveDataButton => '保存数据';

  @override
  String get trackerEnterVolumeRangeError => '请输入 1 到 500 毫升之间的容量';

  @override
  String get trackerSolidFoodTitle => '辅食喂养';

  @override
  String get trackerWhatDidBabyEat => '宝宝吃了什么？';

  @override
  String get trackerSolidFoodHint => '例如：香蕉泥、粥';

  @override
  String get trackerSaveLogButton => '保存记录';

  @override
  String get trackerDiaperChangeTitle => '更换尿布';

  @override
  String get trackerWhatKindWasIt => '是什么情况？';

  @override
  String get trackerPumpingSessionCompleteTitle => '吸奶完成';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return '吸了多少？ · $duration';
  }

  @override
  String get trackerSkipVolumeButton => '跳过容量';

  @override
  String get trackerConfirmSaveButton => '确认保存';

  @override
  String get trackerLogGrowthTitle => '记录生长';

  @override
  String get trackerWhichMeasurementAreYouAdding => '您要添加哪项测量数据？';

  @override
  String get trackerSaveButton => '保存';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '请输入 $lo 到 $hi $unit 之间的 $metric';
  }

  @override
  String get trackerLogTemperatureTitle => '记录体温';

  @override
  String get trackerWhatsBabysTemperature => '宝宝体温是多少？';

  @override
  String get trackerLogTemperatureButton => '记录体温';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '请输入 $lo 到 $hi °$unit 之间的体温';
  }

  @override
  String get homeSlideCryAnalyzerTitle => '哭声分析';

  @override
  String get homeSlideCryAnalyzerSubtitle => '通过 AI 洞察了解宝宝的哭声';

  @override
  String get homeSlideCryAnalyzerButton => '立即分析';

  @override
  String get homeSlideHealthRecordTitle => '宝宝健康档案';

  @override
  String get homeSlideTrackerTitle => '宝宝记录器';

  @override
  String get homeQuickToolDietChart => '饮食表';

  @override
  String get homeQuickToolSounds => '安抚声音';

  @override
  String get homeQuickToolVaccination => '疫苗接种';

  @override
  String get homeQuickToolCommunity => '社区';

  @override
  String get homeQuickToolMilestones => '里程碑';

  @override
  String get homeQuickToolMemories => '成长回忆';

  @override
  String get homeGreetingHello => '你好，';

  @override
  String get homeDefaultBabyName => '您的宝宝';

  @override
  String get homeWelcomeGreeting => '欢迎 👋';

  @override
  String get homeSleepPredictionTitle => '睡眠预测';

  @override
  String get homeSleepPredictionPromptDefault => '精准预测宝宝的下一次睡眠窗口。';

  @override
  String get homeViewSleepPredictionButton => '查看睡眠预测';

  @override
  String get homeSmartToolsSectionTitle => '智能工具';

  @override
  String get homeSectionViewAll => '查看全部';

  @override
  String get homeTodaysRhythmTitle => '今日节奏';

  @override
  String get homeTimeAxis12Am => '凌晨 12 点';

  @override
  String get homeTimeAxis6Am => '早上 6 点';

  @override
  String get homeTimeAxis12Pm => '中午 12 点';

  @override
  String get homeTimeAxis6Pm => '下午 6 点';

  @override
  String get homeQuickLogSectionTitle => '快速记录';

  @override
  String get homeQuickLogFeedTitle => '喂养';

  @override
  String get homeQuickLogSleepTitle => '睡眠';

  @override
  String get homeQuickLogPumpTitle => '吸奶';

  @override
  String get homeQuickLogDiaperTitle => '尿布';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
      one: '1 次',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次小睡',
      one: '1 次小睡',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => '今日小贴士';

  @override
  String get homeOpenFullTrackerButton => '打开完整记录器 →';

  @override
  String get homeLogAFeedSheetTitle => '记录喂养';

  @override
  String get homeFeedOptionBreastLeft => '母乳 — 左侧';

  @override
  String get homeFeedLabelBreastLeft => '左侧母乳';

  @override
  String get homeFeedOptionBreastRight => '母乳 — 右侧';

  @override
  String get homeFeedLabelBreastRight => '右侧母乳';

  @override
  String get homeFeedOptionBottle => '奶瓶 — 输入毫升';

  @override
  String get homeBottleFeedSheetTitle => '奶瓶喂养';

  @override
  String get homeFeedLabelBottle => '奶瓶';

  @override
  String get homeFeedOptionSolid => '辅食 — 输入名称';

  @override
  String get homeSolidFoodSheetTitle => '辅食喂养';

  @override
  String get homeSolidFoodHint => '例如：香蕉泥';

  @override
  String get homeFeedLabelSolid => '辅食';

  @override
  String get homeLogPumpingSheetTitle => '记录吸奶';

  @override
  String get homePumpLabel => '吸奶';

  @override
  String get homeLogDiaperSheetTitle => '记录更换尿布';

  @override
  String get homeDiaperKindWet => '尿湿';

  @override
  String get homeDiaperKindDirty => '脏污';

  @override
  String get homeDiaperKindMixed => '混合';

  @override
  String get homeDiaperLabel => '尿布';

  @override
  String get homeAmountVolumeError => '请输入 1 到 500 毫升之间的容量';

  @override
  String get homeGenericSaveButton => '保存';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '已记录 $label · $note';
  }

  @override
  String homeEntryLogged(String label) {
    return '已记录 $label';
  }

  @override
  String get homeTipDailyRoutine => '建立睡前常规有助于宝宝更快入睡。';

  @override
  String get homeTipTummyTime => '清醒时的俯卧时间（Tummy Time）有助于锻炼颈部和肩部肌肉。';

  @override
  String get homeTipHungerCues => '及时响应饥饿信号——吮吸手指和寻乳动作通常早于哭闹。';

  @override
  String get homeTipDimRoom => '夜晚保持房间安静昏暗，有助于宝宝区分昼夜。';

  @override
  String get homeTipTalkSing => '多与宝宝交谈和唱歌——从第一天起就能促进语言发育。';

  @override
  String get homeTipBurping => '喂奶中途及喂完后拍嗝，有助于减少胀气。';

  @override
  String get homeTipWakeWindows => '关注清醒窗口：过度疲劳的宝宝更难入睡。';

  @override
  String get homeTipSkinToSkin => '袋鼠式护理（皮肤接触）能安抚宝宝并调节体温。';

  @override
  String get homeTipSterilise => '每次准备喂奶前，请对奶瓶进行消毒并洗手。';

  @override
  String get homeTipWetDiapers => '追踪尿湿尿布——每天 6 片以上通常意味着喂养充足。';

  @override
  String get homeTipCereal => '除非儿科医生建议，否则不要在奶瓶中添加谷物。';

  @override
  String get homeTipReadDaily => '每天给宝宝读书——即使是新生儿也喜欢你声音的节奏。';

  @override
  String get homeTipOneFoodAtATime => '一次只添加一种新食物，并观察 3 天后再尝试下一种。';

  @override
  String get homeTipBareCrib => '保持婴儿床整洁：不要放置枕头、毯子或玩具，以确保睡眠安全。';

  @override
  String get bottomNavHome => '首页';

  @override
  String get bottomNavCry => '哭声分析';

  @override
  String get bottomNavQuickLog => '快速记录';

  @override
  String get bottomNavReminders => '提醒';

  @override
  String get bottomNavProfile => '个人中心';

  @override
  String get phoneOtpInvalidNumber => '请输入有效的 10 位手机号码';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return '验证码已发送至 +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => '输入验证码';

  @override
  String get phoneOtpLoginTitle => '手机号登录';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return '我们已发送 6 位验证码至 +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle => '我们将发送 6 位验证码以验证您的号码。';

  @override
  String get phoneOtpMobileNumberHint => '手机号码';

  @override
  String get phoneOtpSendCodeButton => '发送验证码';

  @override
  String get phoneOtpVerifyContinueButton => '验证并继续';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds 秒后可重发';
  }

  @override
  String get phoneOtpResendCodeButton => '重新发送验证码';

  @override
  String get phoneOtpChangeNumberButton => '更换号码';

  @override
  String get authEnterEmailFirst => '请先输入邮箱，然后点击“忘记密码”。';

  @override
  String get authResetLinkSentIfExists => '如果该邮箱已注册，重置链接已发送。';

  @override
  String get authResetEmailFailed => '无法发送重置邮件，请重试。';

  @override
  String get authYourNameLabel => '您的姓名';

  @override
  String get authYourNameHint => '例如：张三';

  @override
  String get authNameRequiredError => '姓名必填';

  @override
  String get authEmailAddressLabel => '电子邮箱';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => '邮箱必填';

  @override
  String get authEmailInvalidError => '请输入有效的邮箱地址';

  @override
  String get authPasswordLabel => '密码';

  @override
  String get authPasswordHint => '至少 6 位字符';

  @override
  String get authPasswordRequiredError => '密码必填';

  @override
  String get authPasswordTooShortError => '密码至少需要 8 位字符';

  @override
  String get authPasswordComplexityError => '密码必须包含字母和数字';

  @override
  String get authForgotPasswordLink => '忘记密码？';

  @override
  String get authSignInButton => '登录';

  @override
  String get authSignUpButton => '注册';

  @override
  String get authOrContinueWith => '或通过以下方式继续';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => '手机号';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => '还没有账号？';

  @override
  String get authHaveAccountPrompt => '已有账号？';

  @override
  String get authContinueAsDemo => '以演示模式继续';

  @override
  String get authGoogleSignInUnavailable => 'Google 登录不可用 — 配置缺失。';

  @override
  String get authGoogleSignInFailed => 'Google 登录失败，请重试。';

  @override
  String get authAppleSignInFailed => 'Apple 登录失败，请重试。';

  @override
  String get babyDetailsPhotoPickerError => '无法打开照片选择器';

  @override
  String get babyDetailsSelectDobError => '请选择宝宝的出生日期';

  @override
  String get babyDetailsSelectGenderError => '请选择宝宝的性别';

  @override
  String get babyDetailsDefaultBabyName => '您的宝宝';

  @override
  String get babyDetailsSaveError => '保存失败，请重试。';

  @override
  String get babyDetailsAppBarTitle => '完善宝宝信息';

  @override
  String get babyDetailsAppBarSubtitle => '让我们为您的宝宝定制专属成长之旅';

  @override
  String get babyDetailsNameLabel => '宝宝姓名（可选）';

  @override
  String get babyDetailsNameHint => '例如：小宝';

  @override
  String get babyDetailsBirthDateLabel => '出生日期';

  @override
  String get babyDetailsSelectDatePlaceholder => '选择日期';

  @override
  String get babyDetailsGenderLabel => '性别';

  @override
  String get babyDetailsGenderBoy => '男';

  @override
  String get babyDetailsGenderGirl => '女';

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
  String get babyDetailsDimensionsLabel => '身体数据';

  @override
  String get babyDetailsOptionalTag => '（可选）';

  @override
  String get babyDetailsHeightLabel => '身高';

  @override
  String get babyDetailsWeightLabel => '体重';

  @override
  String get babyDetailsHeadCircumferenceLabel => '头围';

  @override
  String get babyDetailsUnitCm => '厘米';

  @override
  String get babyDetailsUnitKg => '千克';

  @override
  String get babyDetailsUnitLbs => '磅';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => '保存所有信息';

  @override
  String get babyDetailsSkipButton => '暂不设置';

  @override
  String get languageChooseYourLanguageTitle => '选择语言';

  @override
  String get languageChangeAnytimeInSettings => '您可以在设置中随时更改。';

  @override
  String get languageSearchHint => '搜索语言';

  @override
  String get languageNoLanguagesFound => '未找到相关语言';

  @override
  String get languageTrySearchingDifferentKeywords => '尝试使用其他关键词搜索';

  @override
  String get languageRecommendedSectionTitle => '推荐';

  @override
  String get languageIndianLanguagesSectionTitle => '印度语言';

  @override
  String languageCountLanguages(int count) {
    return '$count 种语言';
  }

  @override
  String get languageCountryLanguagesSectionTitle => '国家语言';

  @override
  String languageCountCountries(int count) {
    return '$count 个国家';
  }

  @override
  String get languageShowLess => '收起';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count 种更多语言';
  }

  @override
  String get languageIndianLanguagesLabel => '印度语言';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count 个更多国家';
  }

  @override
  String get languageCountryLanguagesLabel => '国家语言';

  @override
  String get languageContinueButton => '继续';

  @override
  String get languageMoreIndianLanguagesDialogTitle => '更多印度语言';

  @override
  String get languageMoreIndianLanguagesDialogBody => '更多印度语言即将推出！';

  @override
  String get languageMoreCountriesDialogTitle => '更多国家';

  @override
  String get languageMoreCountriesDialogBody => '更多国家即将推出！';

  @override
  String get languageOkButton => '确定';

  @override
  String get adminTabDashboard => '仪表盘';

  @override
  String get adminTabUsers => '用户';

  @override
  String get adminTabMessages => '消息';

  @override
  String get adminTabPrompts => '提示词';

  @override
  String get adminTabSamples => '样本';

  @override
  String get adminTabTools => '工具';

  @override
  String get adminPanelTitle => '管理面板';

  @override
  String get adminNoAccessTitle => '无权限';

  @override
  String get adminAccessRequiredBody => '需要管理员权限';

  @override
  String get adminStatTotalUsers => '总用户数';

  @override
  String get adminStatActiveUsers => '活跃用户';

  @override
  String get adminStatMessages => '消息数';

  @override
  String get adminStatCryAnalyses => '哭声分析次数';

  @override
  String get adminStatPrompts => '提示词数';

  @override
  String get adminStatCrySamples => '哭声样本数';

  @override
  String get adminDashboardHeading => '管理仪表盘';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby 平台概览';

  @override
  String get adminPlatformStatsHeading => '平台统计';

  @override
  String get adminSearchUsersHint => '搜索用户…';

  @override
  String get adminFilterAll => '全部';

  @override
  String get adminFilterAdmins => '管理员';

  @override
  String get adminFilterUsers => '用户';

  @override
  String get adminFilterBanned => '已封禁';

  @override
  String get adminNoUsersFound => '未找到用户';

  @override
  String adminErrorWithMessage(String message) {
    return '错误：$message';
  }

  @override
  String get adminDeleteUserTitle => '删除用户';

  @override
  String adminDeleteUserBody(String name) {
    return '删除 $name？此操作不可撤销。';
  }

  @override
  String get adminCancelButton => '取消';

  @override
  String get adminDeleteButton => '删除';

  @override
  String get adminUnknownLabel => '未知';

  @override
  String get adminBadgeAdmin => '管理员';

  @override
  String get adminBadgeBanned => '已封禁';

  @override
  String get adminMakeAdminAction => '设为管理员';

  @override
  String get adminRemoveAdminAction => '移除管理员';

  @override
  String get adminUnbanUserAction => '解封用户';

  @override
  String get adminBanUserAction => '封禁用户';

  @override
  String adminSelectedCount(int count) {
    return '已选 $count 个';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count 条消息';
  }

  @override
  String get adminSelectAction => '选择';

  @override
  String get adminNoMessages => '暂无消息';

  @override
  String get adminDeleteMessageTitle => '删除消息';

  @override
  String get adminDeleteMessageBody => '删除此消息？此操作不可撤销。';

  @override
  String get adminDeleteMessagesTitle => '删除消息';

  @override
  String adminDeleteMessagesBody(int count) {
    return '删除 $count 条消息？';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => '用户';

  @override
  String adminPromptsCount(int count) {
    return '$count 个提示词';
  }

  @override
  String get adminNewButton => '新建';

  @override
  String get adminNoPrompts => '暂无提示词';

  @override
  String get adminEditPromptTitle => '编辑提示词';

  @override
  String get adminNewPromptTitle => '新建提示词';

  @override
  String get adminNameFieldLabel => '名称';

  @override
  String get adminContentFieldLabel => '内容';

  @override
  String get adminSaveButton => '保存';

  @override
  String get adminDeletePromptTitle => '删除提示词';

  @override
  String adminDeletePromptBody(String name) {
    return '删除 \"$name\"？';
  }

  @override
  String get adminThisPromptFallback => '此提示词';

  @override
  String get adminUntitledLabel => '未命名';

  @override
  String get adminBadgeActive => '活跃';

  @override
  String adminSamplesCount(int count) {
    return '$count 个样本';
  }

  @override
  String get adminNoCrySamples => '暂无哭声样本';

  @override
  String get adminEditSampleTitle => '编辑样本';

  @override
  String get adminNewCrySampleTitle => '新建哭声样本';

  @override
  String get adminLabelFieldHint => '标签（例如：饥饿）';

  @override
  String get adminAudioUrlFieldLabel => '音频 URL';

  @override
  String get adminNotesFieldLabel => '备注';

  @override
  String get adminDeleteSampleTitle => '删除样本';

  @override
  String adminDeleteSampleBody(String label) {
    return '删除 \"$label\"？';
  }

  @override
  String get adminThisSampleFallback => '此样本';

  @override
  String get adminToggleToolVisibilityBody => '切换所有用户的工具可见性';

  @override
  String get adminHiddenToolsSaved => '已保存隐藏工具设置';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return '保存隐藏工具失败：$message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => '哭声分析';

  @override
  String get adminDefaultToolSleepTracker => '睡眠追踪';

  @override
  String get adminDefaultToolDailyTracker => '日常追踪';

  @override
  String get adminDefaultToolVaccination => '疫苗接种';

  @override
  String get adminDefaultToolReminders => '提醒事项';

  @override
  String get adminDefaultToolMemories => '成长回忆';

  @override
  String get adminDefaultToolCommunity => '社区';

  @override
  String get adminDefaultToolSoothingSounds => '安抚声音';

  @override
  String get adminDefaultToolTipsAdvice => '育儿建议';

  @override
  String get adminDefaultToolWaterTracker => '饮水追踪';

  @override
  String get notificationsScreenTitle => '通知';

  @override
  String get notificationsTimeJustNow => '刚刚';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes 分钟前';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours 小时前';
  }

  @override
  String get notificationsTimeYesterday => '昨天';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days 天前';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks 周前';
  }

  @override
  String get notificationsEmptyTitle => '暂无通知';

  @override
  String get notificationsEmptyBody => '您已处理完所有通知！我们会提醒您关于提醒事项、里程碑和实用建议的消息。';

  @override
  String get notificationsSetReminderButton => '设置提醒';

  @override
  String get notificationsErrorTitle => '无法加载通知';

  @override
  String get notificationsErrorBody => '请检查网络连接并重试。';

  @override
  String get notificationsTryAgainButton => '重试';

  @override
  String get communityScreenTitle => '社区';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 个月';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 个月';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 个月';

  @override
  String get communityCategorySleep => '睡眠';

  @override
  String get communityLoadError => '无法加载社区';

  @override
  String get communityComposerHint => '输入内容...';

  @override
  String get communityPostFailed => '发布失败 — 请重试';

  @override
  String get communityHideReplies => '收起回复';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '查看 $count 条更多回复',
      one: '查看 1 条更多回复',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => '家长';

  @override
  String get communityMenuDelete => '删除帖子';

  @override
  String get communityMenuReport => '举报帖子';

  @override
  String get communityMenuBlock => '屏蔽此用户';

  @override
  String get communityDeleteConfirmTitle => '删除这条帖子？';

  @override
  String get communityReportedToast => '感谢举报，我们会审核这条帖子。';

  @override
  String get communityBlockedToast => '你将不再看到此用户的帖子。';

  @override
  String get communityRulesTitle => '社区规则';

  @override
  String get communityRulesBody =>
      '这里是为家长打造的友善互助空间。发帖即表示你同意不分享辱骂、仇恨、色情或骚扰内容，也不发布垃圾信息。违反这些规则的帖子会被删除，你也可以举报或屏蔽任何违规者。';

  @override
  String get communityRulesAgree => '我同意';

  @override
  String get communityPostRejected => '你的帖子包含此处不允许的用语。请修改后重试。';

  @override
  String get communityRetryButton => '重试';

  @override
  String get communityEmptyState => '这里还没有帖子，来打个招呼吧！';

  @override
  String get searchScreenHint => '搜索工具、建议、页面…';

  @override
  String get searchEmptyStateTitle => '您在找什么？';

  @override
  String get searchEmptyStateSubtitle => '一站式搜索工具、页面和实用育儿建议。';

  @override
  String get searchSuggestionSleep => '睡眠';

  @override
  String get searchSuggestionFeed => '喂养';

  @override
  String get searchSuggestionCry => '哭声';

  @override
  String get searchSuggestionVaccine => '疫苗';

  @override
  String get searchSuggestionSounds => '声音';

  @override
  String get searchSuggestionTips => '建议';

  @override
  String searchNoResultsForQuery(String query) {
    return '未找到 \"$query\" 的结果';
  }

  @override
  String get searchNoResultsHint => '尝试其他关键词或浏览“所有工具”。';

  @override
  String get searchBrowseAllToolsButton => '浏览所有工具';

  @override
  String get searchItemCryAnalyzerTitle => '哭声分析';

  @override
  String get searchItemCryAnalyzerSubtitle => '识别宝宝哭声的含义';

  @override
  String get searchItemSleepTrackerTitle => '睡眠追踪';

  @override
  String get searchItemSleepTrackerSubtitle => '记录并监控每一次睡眠';

  @override
  String get searchItemSleepAnalysisTitle => '睡眠分析';

  @override
  String get searchItemSleepAnalysisSubtitle => '基于睡眠数据的图表与洞察';

  @override
  String get searchItemSleepPredictionTitle => '睡眠预测';

  @override
  String get searchItemSleepPredictionSubtitle => 'AI 驱动的下一次睡眠窗口预测';

  @override
  String get searchItemFeedTrackerTitle => '喂养追踪';

  @override
  String get searchItemFeedTrackerSubtitle => '追踪奶瓶喂养、辅食和饮水';

  @override
  String get searchItemBreastfeedingTitle => '母乳喂养';

  @override
  String get searchItemBreastfeedingSubtitle => '记录母乳喂养时长';

  @override
  String get searchItemWaterTrackerTitle => '饮水追踪';

  @override
  String get searchItemWaterTrackerSubtitle => '监控日常饮水与补水情况';

  @override
  String get searchItemVaccinationTitle => '疫苗接种';

  @override
  String get searchItemVaccinationSubtitle => '疫苗接种计划与追踪';

  @override
  String get searchItemDietChartTitle => '饮食表';

  @override
  String get searchItemDietChartSubtitle => '各阶段食物添加建议';

  @override
  String get searchItemMemoriesTitle => '成长回忆';

  @override
  String get searchItemMemoriesSubtitle => '捕捉里程碑与珍贵瞬间';

  @override
  String get searchItemSoundsTitle => '安抚声音';

  @override
  String get searchItemSoundsSubtitle => '为宝宝准备的白噪音与摇篮曲';

  @override
  String get searchItemTipsHelpTitle => '育儿建议';

  @override
  String get searchItemTipsHelpSubtitle => '基于科学的各年龄段育儿建议';

  @override
  String get searchItemMythBustersTitle => '育儿辟谣';

  @override
  String get searchItemMythBustersSubtitle => '破解常见的育儿误区';

  @override
  String get searchItemHelpfulVideosTitle => '实用视频';

  @override
  String get searchItemHelpfulVideosSubtitle => '精选喂养、睡眠等相关视频';

  @override
  String get searchItemReassuranceTitle => '心理慰藉';

  @override
  String get searchItemReassuranceSubtitle => '给新手父母的贴心提醒';

  @override
  String get searchItemCommunityTitle => '社区';

  @override
  String get searchItemCommunitySubtitle => '与其他家长交流分享';

  @override
  String get searchItemRemindersTitle => '提醒事项';

  @override
  String get searchItemRemindersSubtitle => '设置喂养与用药的自定义提醒';

  @override
  String get searchItemHealthRecordsTitle => '健康档案';

  @override
  String get searchItemHealthRecordsSubtitle => '加密的宝宝电子健康记录';

  @override
  String get searchItemMilestonesTitle => '成长里程碑';

  @override
  String get searchItemMilestonesSubtitle => '庆祝每一个小进步';

  @override
  String get searchItemProfileTitle => '个人中心';

  @override
  String get searchItemProfileSubtitle => '查看并更新账户设置';

  @override
  String get searchItemNotificationsTitle => '通知';

  @override
  String get searchItemNotificationsSubtitle => '查看所有近期应用通知';

  @override
  String get ehrCategoryAll => '全部';

  @override
  String get ehrCategoryDoctorVisit => '就诊记录';

  @override
  String get ehrCategoryPrescription => '处方';

  @override
  String get ehrCategoryAllergy => '过敏';

  @override
  String get ehrCategoryLabResults => '化验结果';

  @override
  String get ehrScreenTitle => '健康档案';

  @override
  String get ehrScreenSubtitle => '管理并安全访问您的健康信息';

  @override
  String get ehrAddButton => '添加';

  @override
  String get ehrDataProtectedBanner => '您的数据已受保护并加密';

  @override
  String get ehrPrivacyFooterTitle => '您的隐私，我们的首要任务';

  @override
  String get ehrPrivacyFooterBody => '我们使用行业标准加密技术，确保您的健康信息私密且安全。';

  @override
  String get ehrDeleteRecordTitle => '删除记录？';

  @override
  String ehrDeleteRecordBody(String title) {
    return '移除 \"$title\"？此操作不可撤销。';
  }

  @override
  String get ehrDeleteButton => '删除';

  @override
  String get ehrAttachmentFallback => '附件';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => '未找到匹配记录';

  @override
  String get ehrNoRecordsYetTitle => '暂无健康记录';

  @override
  String get ehrTryDifferentFilterBody => '尝试选择不同的分类过滤器。';

  @override
  String get ehrEmptyStateBody => '添加就诊记录、处方、过敏史和化验结果，方便下次就诊时查看。';

  @override
  String get ehrAddFirstRecordButton => '添加第一条记录';

  @override
  String get ehrGalleryPermissionError => '无法打开相册 — 请检查照片权限';

  @override
  String get ehrFileTooLargeError => '文件过大 — 最大 5 MB';

  @override
  String get ehrPickDocumentError => '无法选择文档';

  @override
  String get ehrTitleRequiredError => '请添加标题';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '请为 $category 添加附件或照片';
  }

  @override
  String get ehrNewRecordTitle => '新建健康记录';

  @override
  String get ehrEditRecordTitle => '编辑记录';

  @override
  String get ehrTitleFieldLabel => '标题';

  @override
  String get ehrTitleFieldHint => '例如：儿科检查';

  @override
  String get ehrCategoryFieldLabel => '分类';

  @override
  String get ehrDateFieldLabel => '日期';

  @override
  String get ehrDetailsFieldLabel => '详情';

  @override
  String get ehrDetailsFieldHint => '备注、剂量、医生姓名等。';

  @override
  String get ehrAttachmentRequiredLabel => '附件（必填）';

  @override
  String get ehrAttachmentOptionalLabel => '附件（可选）';

  @override
  String get ehrAttachedFileFallback => '已添加文件';

  @override
  String get ehrPhotoButton => '照片';

  @override
  String get ehrDocumentButton => '文档';

  @override
  String get cryAnalyzerAppBarSubtitle => '录制哭声，秒级获取 AI 洞察。';

  @override
  String get cryAnalyzerConsentTitle => 'AI 哭声分析';

  @override
  String get cryAnalyzerConsentBody =>
      '我们会录制一段简短的音频并发送至我们的安全服务器，利用 OpenAI 进行分析。\n\n• 音频仅在内存中处理，绝不保存\n• 仅分析结果（如“饥饿”）会保存在您的历史记录中\n• 您可以随时删除历史记录';

  @override
  String get cryAnalyzerConsentCancelButton => '取消';

  @override
  String get cryAnalyzerConsentContinueButton => '继续';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => '喂养已记录 ✓';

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
  String get cryStepsHungry1 => '喂奶——母乳或奶瓶，按宝宝平时的习惯。';

  @override
  String get cryStepsHungry2 => '留意饥饿信号，比如转头找奶或吮吸小手。';

  @override
  String get cryStepsHungry3 => '喂奶中途和喂完后帮宝宝拍嗝。';

  @override
  String get cryStepsSleepy1 => '调暗灯光，让房间保持安静平和。';

  @override
  String get cryStepsSleepy2 => '把宝宝抱在怀里，轻轻摇晃。';

  @override
  String get cryStepsSleepy3 => '趁宝宝犯困但还醒着时，让他仰卧躺下。';

  @override
  String get cryStepsPain1 => '检查尿布，湿了或脏了就换掉。';

  @override
  String get cryStepsPain2 => '竖抱宝宝拍嗝，或轻轻揉揉小肚子。';

  @override
  String get cryStepsPain3 => '确认宝宝不太热也不太冷，衣服不要太紧。';

  @override
  String get cryStepsAttention1 => '把宝宝抱起来，贴近你。';

  @override
  String get cryStepsAttention2 => '轻声说话或唱歌，温柔地看着宝宝的眼睛。';

  @override
  String get cryStepsAttention3 => '如果周围嘈杂或人多，换到更安静的房间。';

  @override
  String get cryStepsUncertain1 => '把宝宝抱在怀里，温柔地安抚。';

  @override
  String get cryStepsUncertain2 => '检查基本情况：尿布、上次喂奶时间和体温。';

  @override
  String get cryStepsUncertain3 => '如果哭声听起来和宝宝平时不一样，请联系儿科医生。';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError => '麦克风权限已关闭。请在设置中开启以录制哭声。';

  @override
  String get cryAnalyzerMicPermissionRequiredError => '需要麦克风权限。';

  @override
  String get cryAnalyzerCouldNotStartRecordingError => '无法开始录音，请重试。';

  @override
  String get cryAnalyzerRecordingTooShortError => '录音时间太短。请至少录制几秒钟的哭声。';

  @override
  String get cryAnalyzerNoCryHeardError => '未检测到哭声 — 请靠近宝宝并重试。';

  @override
  String get cryAnalyzerAnalysisFailedError => '分析哭声时出错，请重试。';

  @override
  String get cryAnalyzerGenericError => '出错了，请重试。';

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
  String get cryAnalyzerTapToRecord => '点击录音';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed 秒 / $max 秒';
  }

  @override
  String get cryAnalyzerHelpTagline => '我们致力于帮助您更好地了解宝宝。';

  @override
  String get cryAnalyzerFeaturePrivateTitle => '隐私保护';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => '您的数据安全可靠';

  @override
  String get cryAnalyzerFeatureTrustedTitle => '值得信赖';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => '深受广大家长喜爱';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '今日剩余 $count 次分析';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => '近期分析';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% 确定';
  }

  @override
  String get cryAnalyzerResultHmm => '嗯…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return '最佳猜测 $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return '宝宝似乎 $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      '哭声不够清晰，无法完全确定 — 请将其作为参考，并相信您的直觉。';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return '也可能是：$secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning => '如果哭声持续或感觉异常，请相信您的直觉并联系儿科医生。';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => '现在该做什么';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => '记录随后的喂养';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => '在记录器中开始睡眠';

  @override
  String get cryAnalyzerFeedbackThanks => '感谢您的反馈！';

  @override
  String get cryAnalyzerFeedbackWasThisRight => '分析准确吗？';

  @override
  String get cryAnalyzerListenAgainButton => '再次收听';

  @override
  String get cryAnalyzerDoneButton => '完成';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return '此为指导建议，非医疗诊断。 · 今日剩余 $count 次';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => '此为指导建议，非医疗诊断。';

  @override
  String get cryAnalyzerTryAgainButton => '重试';

  @override
  String get cryAnalyzerOpenSettingsButton => '打开设置';

  @override
  String get cryAnalyzerTimeAgoJustNow => '刚刚';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes 分钟前';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours 小时前';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days 天前';
  }

  @override
  String get cryAnalyzerLastFedLabel => '上次喂养：';

  @override
  String get memoriesScreenTitle => '成长回忆';

  @override
  String get memoriesScreenSubtitle => '珍藏每一个小瞬间 ⭐';

  @override
  String get memoriesAddMemoryButton => '添加回忆';

  @override
  String get memoriesDeleteConfirmTitle => '删除回忆？';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '移除 \"$title\"？此操作不可撤销。';
  }

  @override
  String get memoriesCancelButton => '取消';

  @override
  String get memoriesDeleteButton => '删除';

  @override
  String get memoriesDeletedToast => '回忆已删除';

  @override
  String get memoriesDeleteFailedToast => '删除回忆失败';

  @override
  String get memoriesSavedToast => '回忆已保存！';

  @override
  String get memoriesSaveFailedToast => '保存失败 — 请检查网络并重试';

  @override
  String get memoriesRetryButton => '重试';

  @override
  String get memoriesNoMemoriesYet => '暂无回忆。点击下方开始记录！';

  @override
  String get memoriesGalleryPermissionError => '无法打开相册 — 请检查照片权限';

  @override
  String get memoriesTakePhoto => '拍照';

  @override
  String get memoriesChooseFromGallery => '从相册选择';

  @override
  String get memoriesCameraError => '无法打开相机。你可以改为从相册选择照片。';

  @override
  String get memoriesTitleRequiredError => '请为这段回忆添加标题';

  @override
  String get memoriesAddNewMemoryTitle => '添加新回忆';

  @override
  String get memoriesTapToAddPhoto => '点击添加照片';

  @override
  String get memoriesPhotoPrivacyNotice => '照片安全存储在您的账户中，仅您可见。请避免上传包含敏感信息的照片。';

  @override
  String get memoriesTitleFieldLabel => '标题 *';

  @override
  String get memoriesTitleFieldHint => '例如：第一次微笑，迈出第一步…';

  @override
  String get memoriesNoteFieldLabel => '备注（可选）';

  @override
  String get memoriesNoteFieldHint => '描述这个特别的时刻…';

  @override
  String get memoriesSaveMemoryButton => '保存回忆';

  @override
  String get memoriesEmptyTitle => '添加您的第一条回忆';

  @override
  String get memoriesEmptyBody => '点击上方的 + 按钮添加\n照片或视频。';

  @override
  String get memoriesFeaturePrivateTitle => '私密安全';

  @override
  String get memoriesFeaturePrivateSubtitle => '只有您能看到您的回忆。';

  @override
  String get memoriesFeatureBackupTitle => '自动备份';

  @override
  String get memoriesFeatureBackupSubtitle => '您的回忆安全无忧。';

  @override
  String get memoriesFeatureTimelineTitle => '成长时间轴';

  @override
  String get memoriesFeatureTimelineSubtitle => '见证宝宝每一天的成长。';

  @override
  String get memoriesSafeFooterTitle => '您的回忆很安全';

  @override
  String get memoriesSafeFooterBody => '我们确保您的回忆私密且安全。';

  @override
  String get userProfileUpdatedSuccess => '个人资料更新成功！';

  @override
  String get userProfileEditTitle => '编辑个人资料';

  @override
  String get userProfileTapToChangePhoto => '点击更换头像';

  @override
  String get userProfileDisplayNameLabel => '显示名称';

  @override
  String get userProfileYourNameHint => '您的姓名';

  @override
  String get userProfileEmailLabel => '邮箱';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => '保存更改';

  @override
  String get userProfileEmptyNameError => '显示名称不能为空';

  @override
  String get userProfileSaveFailedError => '保存个人资料失败，请重试。';

  @override
  String get profileSetUpBabyDetailsFirst => '请先设置宝宝信息';

  @override
  String get profilePhotoUpdated => '头像已更新';

  @override
  String get profilePhotoUpdateFailed => '无法更新头像';

  @override
  String get profileMetricWeight => '体重';

  @override
  String get profileMetricHeight => '身高';

  @override
  String get profileMetricHeadCircumference => '头围';

  @override
  String get profileWeightHint => '例如：5.2';

  @override
  String get profileHeightHint => '例如：62.0';

  @override
  String get profileHeadHint => '例如：40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '更新 $metric';
  }

  @override
  String get profileSignOutTitle => '退出登录';

  @override
  String get profileSignOutConfirmBody => '确定吗？';

  @override
  String get profileSignOutButton => '退出登录';

  @override
  String get profileWeightLabel => '体重';

  @override
  String get profileHeightLabel => '身高';

  @override
  String get profileHeadCircLabel => '头围';

  @override
  String get profileEditBabyDetails => '编辑宝宝信息';

  @override
  String get profileEditBabyDetailsSubtitle => '姓名、生日、身体数据';

  @override
  String get profileNotifications => '通知';

  @override
  String get profileNotificationsSubtitle => '提醒与声音';

  @override
  String get profileLanguage => '语言';

  @override
  String get profileLanguageSubtitle => '英语 (US)';

  @override
  String get profileSettings => '设置';

  @override
  String get profileSettingsSubtitle => '常规偏好';

  @override
  String get addReminderScreenTitle => '添加提醒';

  @override
  String get addReminderScreenSubtitle => '您想添加什么？';

  @override
  String get addReminderCategoryMedicineTitle => '用药';

  @override
  String get addReminderCategoryMedicineSubtitle => '设置用药提醒';

  @override
  String get addReminderCategoryFeedTitle => '喂养';

  @override
  String get addReminderCategoryFeedSubtitle => '设置喂养提醒';

  @override
  String get addReminderCategorySleepTitle => '睡眠';

  @override
  String get addReminderCategorySleepSubtitle => '设置睡眠时间提醒';

  @override
  String get addReminderCategoryDoctorTitle => '医生预约';

  @override
  String get addReminderCategoryDoctorSubtitle => '设置就诊提醒';

  @override
  String get addReminderCategoryCustomTitle => '自定义';

  @override
  String get addReminderCategoryCustomSubtitle => '创建自定义提醒';

  @override
  String get addReminderCategoryCustomDialogTitle => '自定义提醒';

  @override
  String get addReminderDialogTitle => '添加提醒';

  @override
  String get addReminderScheduleTitleLabel => '提醒标题';

  @override
  String get addReminderTitleRequiredError => '标题必填';

  @override
  String get addReminderDateLabel => '日期';

  @override
  String get addReminderTimeLabel => '时间';

  @override
  String get addReminderCustomNoteLabel => '备注（可选）';

  @override
  String get addReminderCustomNoteHint => '例如：饭后服药';

  @override
  String get addReminderRepeatLabel => '重复';

  @override
  String get addReminderRepeatScheduleLabel => '重复计划';

  @override
  String get addReminderRepeatTypeLabel => '重复方式';

  @override
  String get addReminderRepeatNever => '从不';

  @override
  String get addReminderRepeatDaily => '每天';

  @override
  String get addReminderRepeatWeekly => '每周';

  @override
  String get addReminderRepeatMonthly => '每月';

  @override
  String get addReminderSaveButton => '保存提醒';

  @override
  String get addReminderPastTimeError => '时间已过 — 请选择未来的时间';

  @override
  String get addReminderSavedMessage => '提醒已保存';

  @override
  String get addReminderSaveFailedError => '保存提醒失败 — 请检查网络并重试。';

  @override
  String get settingsScreenTitle => '设置';

  @override
  String get settingsAppBarSubtitle => '配置布局、偏好与账户。';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsDarkModeLabel => '深色模式';

  @override
  String get settingsDarkModeSubtitle => '在弱光环境下减少视觉疲劳。';

  @override
  String get settingsDarkModeOnToast => '已开启深色模式';

  @override
  String get settingsDarkModeOffToast => '已关闭深色模式';

  @override
  String get settingsSectionLanguageRegion => '语言与地区';

  @override
  String get settingsAppLanguageLabel => '应用语言';

  @override
  String get settingsAppLanguageSubtitle => '更改本地化设置与格式。';

  @override
  String get settingsSectionPreferences => '偏好设置';

  @override
  String get settingsNotificationsLabel => '通知';

  @override
  String get settingsNotificationsSubtitle => '获取里程碑和配置更新。';

  @override
  String get settingsMetricUnitsLabel => '公制单位';

  @override
  String get settingsMetricUnitsSubtitle => '以（千克/厘米）显示追踪数据。';

  @override
  String get settingsSectionAboutApp => '关于应用';

  @override
  String get settingsAppVersionLabel => '应用版本';

  @override
  String get settingsAppVersionSubtitle => '当前构建版本。';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => '隐私政策';

  @override
  String get settingsPrivacyPolicySubtitle => '我们如何处理宝宝的数据。';

  @override
  String get settingsTermsOfUseLabel => '使用条款';

  @override
  String get settingsTermsOfUseSubtitle => '可接受的使用协议。';

  @override
  String get settingsSectionDangerZone => '危险区域';

  @override
  String get settingsLogoutLabel => '退出登录';

  @override
  String get settingsLogoutSubtitle => '在此设备上退出登录';

  @override
  String get settingsDeleteAccountLabel => '删除账户';

  @override
  String get settingsDeleteAccountSubtitle => '永久删除账户信息及相关日志。';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '无法打开 $url';
  }

  @override
  String get settingsLogoutDialogTitle => '退出登录';

  @override
  String get settingsLogoutDialogBody => '确定要退出登录吗？';

  @override
  String get settingsLogoutButton => '退出登录';

  @override
  String get settingsCancelButton => '取消';

  @override
  String get settingsDeleteAccountDialogTitle => '删除账户';

  @override
  String get settingsDeleteAccountDialogBody => '这将永久删除您的账户及所有数据。此操作不可撤销。';

  @override
  String get settingsDeleteButton => '删除';

  @override
  String get settingsDeleteAccountFailedError => '删除账户失败。请检查网络并重试。';

  @override
  String get settingsConfirmPasswordDialogTitle => '确认密码';

  @override
  String get settingsWrongPasswordError => '密码错误，请重试。';

  @override
  String get settingsConfirmPasswordBody => '输入您的账户密码以永久删除账户。';

  @override
  String get settingsPasswordFieldHint => '密码';

  @override
  String get settingsOptionsLabel => '选项';

  @override
  String get logsScreenTitle => '日志';

  @override
  String get logsScreenSubtitle => '宝宝的所有日常记录';

  @override
  String get logsCalendarTab => '日历';

  @override
  String get logsWeeklyTab => '每周';

  @override
  String get logsSummaryFeeding => '喂养';

  @override
  String get logsSummaryMore => '更多';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/天';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hours小时 $minutes分钟/天';
  }

  @override
  String get logsDailyLogsHeading => '日常日志';

  @override
  String get logsSevenDaysLabel => '7 天';

  @override
  String get logsTodayBadge => '今天';

  @override
  String get logsAmLabel => '上午';

  @override
  String get logsPmLabel => '下午';

  @override
  String get logsKindDiaperChange => '更换尿布';

  @override
  String get logsKindFeedingBottle => '喂养（奶瓶）';

  @override
  String get logsKindSolidFood => '辅食';

  @override
  String get logsKindBreastfeedingLeft => '母乳（左）';

  @override
  String get logsKindBreastfeedingRight => '母乳（右）';

  @override
  String get logsEditFailedError => '无法更新该记录，请重试。';

  @override
  String get logsEditSavedMessage => '时间已更新';

  @override
  String get logsDeleteConfirmTitle => '删除这条记录吗?';

  @override
  String get logsDeleteConfirmBody => '此记录将被永久删除，且无法撤销。';

  @override
  String get logsDeleteConfirmAction => '删除';

  @override
  String get logsDeleteFailedError => '无法删除该记录，请重试。';

  @override
  String get logsKindGrowth => '成长';

  @override
  String get logsKindGeneric => '记录';

  @override
  String logsVolumeMl(num ml) {
    return '$ml 毫升';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hours小时 $minutes分钟';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes分钟';
  }

  @override
  String get logsAddNewLogButton => '添加新日志';

  @override
  String get logsEmptyStateForDay => '当天暂无日志';

  @override
  String get sleepTrackerTitle => '睡眠追踪';

  @override
  String get sleepTrackerHeaderSubtitle => '记录并监控每一次\n宝宝睡眠。';

  @override
  String sleepTrackerStartedAt(String time) {
    return '开始于 $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => '保存中...';

  @override
  String get sleepTrackerStopTracking => '停止追踪';

  @override
  String get sleepTrackerStartLogging => '开始睡眠记录';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return '睡眠记录：$minutes分钟';
  }

  @override
  String get sleepTrackerSaveFailed => '保存睡眠记录失败 — 请检查网络并重试。';

  @override
  String get sleepTrackerTotalTrackedToday => '今日总睡眠时长';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count 条记录';
  }

  @override
  String get sleepTrackerTodaysHistory => '今日睡眠历史';

  @override
  String get sleepTrackerNoEntriesToday => '今日暂无睡眠记录';

  @override
  String get sleepTrackerErrorLoadingData => '加载数据同步管道时出错';

  @override
  String get sleepAnalysisTitle => '睡眠分析';

  @override
  String get sleepAnalysisSubtitle => '追踪宝宝的睡眠模式';

  @override
  String get sleepAnalysisEmptyTitle => '暂无睡眠数据';

  @override
  String get sleepAnalysisEmptySubtitle => '记录一次小睡以查看模式';

  @override
  String get sleepAnalysisPerDayTitle => '每日睡眠';

  @override
  String get sleepAnalysisLast7Days => '过去 7 天';

  @override
  String get sleepAnalysisDailyBreakdownTitle => '每日明细';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => '追踪您的睡眠模式';

  @override
  String get sleepAnalysisAvgPerDayLabel => '平均/天';

  @override
  String get sleepAnalysisTotalNapsLabel => '总小睡次数';

  @override
  String get sleepAnalysisLongestLabel => '最长时长';

  @override
  String get sleepAnalysisTodayLabel => '今天';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次小睡',
      one: '1 次小睡',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => '无同步提醒';

  @override
  String get remindersSyncErrorBody => '您仍可添加提醒 — 点击 + 创建一个。';

  @override
  String get remindersRetryButton => '重试';

  @override
  String get remindersAddReminderButton => '添加提醒';

  @override
  String get remindersNextReminderLabel => '下个提醒';

  @override
  String get remindersCouldNotMarkDone => '无法标记为完成';

  @override
  String get remindersDoneButton => '完成';

  @override
  String get remindersTodaySectionTitle => '今天';

  @override
  String get remindersEmptyStateTitle => '暂无提醒';

  @override
  String get remindersEmptyStateBody => '添加喂养、睡眠、用药及就诊提醒';

  @override
  String get remindersAddFirstReminderButton => '添加第一个提醒';

  @override
  String get remindersCouldNotUpdate => '无法更新提醒';

  @override
  String get remindersUpcomingScheduleHeading => '即将到来的日程';

  @override
  String get remindersCompletedTasksHeading => '已完成任务';

  @override
  String get remindersDeleteDialogTitle => '删除提醒？';

  @override
  String get remindersDeleteButton => '删除';

  @override
  String reminderTimeTodayAt(String time) {
    return '今天 • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return '明天 • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => '宝宝饮食表';

  @override
  String get dietChartAppBarSubtitle => '各阶段健康饮食';

  @override
  String get dietChartStage0To4Label => '0–4 个月';

  @override
  String get dietChartStage0To4Title => '仅母乳/配方奶';

  @override
  String get dietChartStage0To4Feed1 => '按需母乳喂养';

  @override
  String get dietChartStage0To4Feed2 => '按需配方奶喂养';

  @override
  String get dietChartStage0To4Feed3 => '24 小时内喂养 8 到 12 次';

  @override
  String get dietChartStage0To4Tip => '新生儿胃容量很小，频繁喂养有助于生长。';

  @override
  String get dietChartStage4To6Label => '4–6 个月';

  @override
  String get dietChartStage4To6Title => '观察辅食准备情况';

  @override
  String get dietChartStage4To6Feed1 => '母乳或配方奶仍是主要食物';

  @override
  String get dietChartStage4To6Feed2 => '可开始引入单一成分食物';

  @override
  String get dietChartStage4To6Feed3 => '每天 1 到 2 次，少量尝试';

  @override
  String get dietChartStage4To6AvoidCereals => '过早添加谷物';

  @override
  String get dietChartStage4To6AvoidCowMilk => '牛奶';

  @override
  String get dietChartStage4To6Tip => '观察信号：头部控制良好、能支撑坐起、对食物感兴趣。';

  @override
  String get dietChartStage6To8Label => '6–8 个月';

  @override
  String get dietChartStage6To8Title => '开始添加辅食';

  @override
  String get dietChartStage6To8Feed1 => '果泥和蔬菜泥';

  @override
  String get dietChartStage6To8Feed2 => '富含铁的食物，如豆类或谷物';

  @override
  String get dietChartStage6To8Feed3 => '继续母乳或配方奶喂养';

  @override
  String get dietChartStage6To8Tip => '一次添加一种食物，观察 3 天后再尝试下一种。';

  @override
  String get dietChartStage8To12Label => '8–12 个月';

  @override
  String get dietChartStage8To12Title => '手指食物';

  @override
  String get dietChartStage8To12Feed1 => '软质手指食物';

  @override
  String get dietChartStage8To12Feed2 => '鸡蛋、酸奶、奶酪';

  @override
  String get dietChartStage8To12Feed3 => '无调味的家庭食物';

  @override
  String get dietChartStage8To12Tip => '鼓励自主进食以提高运动技能。';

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
  String get dietChartAvoidJuice => '果汁';

  @override
  String get dietChartAvoidSolids => '固体食物';

  @override
  String get dietChartAvoidHoney => '蜂蜜';

  @override
  String get dietChartAvoidSalt => '盐';

  @override
  String get dietChartAvoidSugar => '糖';

  @override
  String get dietChartAvoidWholeNuts => '整颗坚果';

  @override
  String get dietChartAvoidPopcorn => '爆米花';

  @override
  String get dietChartAvoidWholeGrapes => '整颗葡萄';

  @override
  String get dietChartAvoidHardFoods => '坚硬食物';

  @override
  String get dietChartMealPlannerTitle => '饮食计划';

  @override
  String get dietChartMealPlannerSubtitle => '规划餐食与喂养';

  @override
  String get dietChartToggleDaily => '每日';

  @override
  String get dietChartToggleWeekly => '每周';

  @override
  String get dietChartColumnTime => '时间';

  @override
  String get dietChartColumnMeal => '餐次';

  @override
  String get dietChartColumnFood => '食物';

  @override
  String get dietChartColumnQuantity => '份量';

  @override
  String get dietChartColumnAction => '操作';

  @override
  String get dietChartAddMealButton => '添加餐食';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => '早餐';

  @override
  String get dietChartMealSnack => '加餐';

  @override
  String get dietChartMealLunch => '午餐';

  @override
  String get dietChartMealDinner => '晚餐';

  @override
  String get dietChartFoodBananaPuree => '香蕉泥';

  @override
  String get dietChartFoodApplePuree => '苹果泥';

  @override
  String get dietChartFoodRiceCereal => '米粉';

  @override
  String get dietChartFoodPearPuree => '梨泥';

  @override
  String get dietChartFoodMashedVegetables => '蔬菜泥';

  @override
  String get dietChartQty2Tbsp => '2 汤匙';

  @override
  String get dietChartQty3Tbsp => '3 汤匙';

  @override
  String get dietChartAddMealTitle => '添加餐食';

  @override
  String get dietChartEditMealTitle => '编辑餐食';

  @override
  String get dietChartTimeFieldLabel => '时间（例如：09:00 AM）';

  @override
  String get dietChartMealFieldLabel => '餐次（例如：加餐）';

  @override
  String get dietChartFoodFieldLabel => '食物';

  @override
  String get dietChartQuantityFieldLabel => '份量';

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
      '彩色区间显示的是世界卫生组织（WHO）儿童生长标准（2006）中第15至第85百分位——大多数宝宝都落在这个范围内。这只是一个记录工具，并非诊断——关于宝宝的生长发育，儿科医生才是最好的指导。';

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
  String get dietChartDefaultMealName => '餐食';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '已移除 $meal — $food';
  }

  @override
  String get dietChartUndoButton => '撤销';

  @override
  String get dietChartNowBadge => '现在';

  @override
  String get dietChartWhatToFeedLabel => '喂养建议';

  @override
  String get dietChartAvoidLabel => '避免';

  @override
  String get dietChartUniqueBabyTitle => '每个宝宝都是独特的';

  @override
  String get dietChartUniqueBabyBody => '遵循宝宝的信号并咨询您的儿科医生。';

  @override
  String get soundsAppBarTitle => '安抚声音';

  @override
  String get soundsAppBarSubtitle => '温柔地安抚您的宝宝。';

  @override
  String get soundsTabAllSounds => '所有声音';

  @override
  String get soundsTabFavorites => '收藏';

  @override
  String get soundsNoFavoritesYet => '暂无收藏。';

  @override
  String soundsCouldNotPlay(String name) {
    return '无法播放 $name';
  }

  @override
  String get soundsAmbientAudioLabel => '环境音';

  @override
  String get soundsSleepTimerLabel => '睡眠定时器';

  @override
  String get soundsSleepChipOff => '关闭';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get soundsStopButton => '停止';

  @override
  String get soundNameAbcdSong => 'ABCD 字母歌';

  @override
  String get soundNameBaaBaaBlackSheep => '小黑羊';

  @override
  String get soundNameBingo => '宾果小狗';

  @override
  String get soundNameBrahmsLullaby => '勃拉姆斯摇篮曲';

  @override
  String get soundNameCalmingRain => '舒缓雨声';

  @override
  String get soundNameHeadShoulders => '头、肩膀、膝盖和脚';

  @override
  String get soundNameHeartbeat => '心跳声';

  @override
  String get soundNameHeyDiddle => '嘿，滴答滴';

  @override
  String get soundNameHickoryDickory => '滴答滴答钟声响';

  @override
  String get soundNameHumming => '哼鸣声';

  @override
  String get soundNameHushLittleBaby => '嘘，小宝宝';

  @override
  String get soundNameIAmALittleTeapot => '我是一个小茶壶';

  @override
  String get soundNameIfYoureHappy => '如果你感到幸福';

  @override
  String get soundNameIncyWincySpider => '小蜘蛛';

  @override
  String get soundNameLowPinkNoise => '低频粉红噪音';

  @override
  String get soundNameLullaby => '摇篮曲';

  @override
  String get soundNameMaryHadALittleLamb => '玛丽有只小羊羔';

  @override
  String get soundNameOldMacDonald => '老麦克唐纳';

  @override
  String get soundNameOneTwoBuckleMyShoe => '一二扣鞋子';

  @override
  String get soundNamePatACake => '拍拍蛋糕';

  @override
  String get soundNamePeaceRelaxRain => '宁静雨声';

  @override
  String get soundNameRockABye => '摇篮曲';

  @override
  String get soundNameRowRowRowYourBoat => '划船歌';

  @override
  String get soundNameSoftBrownNoise => '柔和棕色噪音';

  @override
  String get soundNameSoftLullabySpanish => '柔和摇篮曲（西班牙语）';

  @override
  String get soundNameSoothingOceanWaves => '舒缓海浪声';

  @override
  String get soundNameTheForestIsDreaming => '森林之梦';

  @override
  String get soundNameTwinkleTwinkle => '一闪一闪小星星';

  @override
  String get soundNameWheelsOnTheBus => '巴士轮子转呀转';

  @override
  String get soundNameWhiteNoise => '白噪音';

  @override
  String get sleepPredictionDiscardedTooShort => '时间太短 — 睡眠记录已丢弃';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return '睡眠记录 · $minutes分钟';
  }

  @override
  String get sleepPredictionPm => '下午';

  @override
  String get sleepPredictionAm => '上午';

  @override
  String sleepPredictionStartedAt(String time) {
    return '开始于 $time';
  }

  @override
  String get sleepPredictionWindowPassed => '窗口已过 — 现在可以安排睡眠';

  @override
  String get sleepPredictionSleepingNowLabel => '睡眠中';

  @override
  String get sleepPredictionBedtimeLabel => '就寝时间';

  @override
  String get sleepPredictionNextNapLabel => '下次小睡';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes 分钟后';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return '最佳窗口：$window';
  }

  @override
  String get sleepPredictionScheduleTitle => '睡眠计划';

  @override
  String get sleepPredictionLearningEllipsis => '学习中…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence 确定性';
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
      '这是参考建议，并非医疗意见。每个宝宝都不一样——请留意宝宝的信号，如有睡眠方面的疑虑请咨询儿科医生。';

  @override
  String get sleepConfidenceHighBadge => '高置信度';

  @override
  String get sleepConfidenceMediumBadge => '中等置信度';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return '下次小睡：$start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return '就寝时间：$start – $end';
  }

  @override
  String get sleepReminderNapTitle => '小睡时间快到了 😴';

  @override
  String get sleepReminderBedtimeTitle => '就寝时间快到了 🌙';

  @override
  String sleepReminderBody(String time) {
    return '宝宝的睡眠时段约在 $time 开始——可以开始安抚了。';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return '睡眠中 $minutes分钟 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window 分钟清醒窗口（个性化）';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window 分钟清醒窗口';
  }

  @override
  String get sleepPredictionLastWakeTitle => '上次清醒';

  @override
  String get sleepPredictionCompletedLabel => '已完成';

  @override
  String get sleepPredictionBedtimeTileTitle => '就寝时间';

  @override
  String get sleepPredictionNextNapTileTitle => '下次小睡';

  @override
  String get sleepPredictionNowLabel => '现在';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes 分钟后';
  }

  @override
  String get sleepPredictionFollowingNapTitle => '随后小睡';

  @override
  String get sleepPredictionEstimatedLabel => '预计';

  @override
  String get sleepPredictionAgeNormsTip => '基于年龄标准 — 记录 3–5 天小睡，预测将更个性化。';

  @override
  String get sleepPredictionWeatherForecastTip =>
      '将其视为天气预报 — 同时观察宝宝的困倦信号：揉眼、打哈欠、发呆。';

  @override
  String get sleepPredictionAwakeTimeTitle => '清醒时间';

  @override
  String get sleepPredictionAwakeTimerPaused => '睡眠中 — 清醒计时器已暂停';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed 分钟 / $window 分钟';
  }

  @override
  String get sleepPredictionStatusSleepingNow => '宝宝正在睡觉 — 醒来时点击下方停止';

  @override
  String get sleepPredictionStatusNoLogYet => '记录一次睡眠以开始追踪清醒时间';

  @override
  String get sleepPredictionStatusOvertired => '已过窗口 — 宝宝可能过度疲劳';

  @override
  String get sleepPredictionStatusSleepySoon => '宝宝可能很快会困';

  @override
  String get sleepPredictionStatusComfortablyAwake => '宝宝目前清醒舒适';

  @override
  String get sleepPredictionTodaysTimelineTitle => '今日时间轴';

  @override
  String get sleepPredictionNoSleepLoggedToday => '今日暂无睡眠记录 — 开始一次小睡以建立时间轴。';

  @override
  String sleepPredictionNapNumber(int number) {
    return '小睡 $number';
  }

  @override
  String get sleepPredictionAwakeLabel => '清醒';

  @override
  String get sleepPredictionNextNapPredictedLabel => '下次小睡（预测）';

  @override
  String get sleepPredictionWatchForCuesTip => '观察打哈欠、揉眼和烦躁 — 真正的信号是宝宝，而不是时钟。';

  @override
  String get sleepPredictionLogMoreNapsTip => '记录更多小睡以提高准确性';

  @override
  String get sleepPredictionLogASleepButton => '记录睡眠';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return '睡眠 $minutes分钟 — 点击停止并记录';
  }

  @override
  String get sleepPredictionStartSleepNow => '立即开始睡眠';

  @override
  String get sleepPredictionSomethingWentWrong => '出错了';

  @override
  String get bfScreenTitle => '母乳喂养';

  @override
  String get bfSessionInProgress => '喂养中...';

  @override
  String get bfTrackNursingSessions => '追踪哺乳记录。';

  @override
  String get bfLogAndStopButton => '记录并停止';

  @override
  String get bfStartSessionButton => '开始喂养';

  @override
  String get bfSelectSideLabel => '选择侧别';

  @override
  String get bfSideLeft => '左侧';

  @override
  String get bfSideRight => '右侧';

  @override
  String get bfSideBoth => '两侧';

  @override
  String get bfAddNotesHint => '添加备注...';

  @override
  String get bfTodaysSessionsHeading => '今日喂养记录';

  @override
  String bfSideLabel(String side) {
    return '$side侧';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get bfErrorLoading => '加载错误';

  @override
  String get bfSaveError => '保存失败 — 请检查网络并重试。';

  @override
  String get mythBustersTitle => '育儿辟谣';

  @override
  String get mythBustersSubtitle => '点击误区揭示真相。';

  @override
  String get mythBustersMythBadge => '误区';

  @override
  String get mythBustersFactBadge => '事实';

  @override
  String get mythCategoryFeeding => '喂养';

  @override
  String get mythCategoryCrying => '哭闹';

  @override
  String get mythCategorySleep => '睡眠';

  @override
  String get mythCategoryHealth => '健康';

  @override
  String get mythCategoryDevelopment => '发育';

  @override
  String get mythBuster1Myth => '给宝宝喂蜂蜜可以缓解肠绞痛或增加口感。';

  @override
  String get mythBuster1Fact =>
      '12 个月以下的宝宝绝对不能喂蜂蜜。它可能含有肉毒杆菌孢子，导致婴儿肉毒中毒，这是一种危及生命的疾病。宝宝的肠道无法像成人那样预防孢子萌发。';

  @override
  String get mythBuster2Myth => '给宝宝喂水有助于补水，尤其是在炎热天气。';

  @override
  String get mythBuster2Fact =>
      '6 个月以下的宝宝从母乳或配方奶中即可获得所需水分。额外喂水会稀释血液中的钠（低钠血症），可能导致癫痫发作，并减少奶量摄入。';

  @override
  String get mythBuster3Myth => '喝配方奶的宝宝比母乳喂养的宝宝睡得更好、更久。';

  @override
  String get mythBuster3Fact =>
      '研究表明，配方奶宝宝早期睡眠时间可能稍长，但这并不意味着整体睡眠质量更好。母乳喂养的宝宝醒得更频繁是因为母乳消化更快，这是生物学上的正常现象，具有保护作用。';

  @override
  String get mythBuster4Myth => '从出生起就让宝宝“哭够了”能培养独立性。';

  @override
  String get mythBuster4Fact =>
      '新生儿在 4–6 个月前在神经学上无法自我安抚。及时响应宝宝的哭声能建立安全依恋和情绪调节能力。研究表明，婴儿期的响应式育儿不会导致孩子产生依赖。';

  @override
  String get mythBuster5Myth => '如果宝宝在哭，那一定是因为饿了。';

  @override
  String get mythBuster5Fact =>
      '饥饿只是哭闹的原因之一。其他原因包括过度疲劳、过度刺激、胀气、温度不适、尿布湿了、需要安抚或疼痛。在喂奶前使用检查清单可以防止过度喂养。';

  @override
  String get mythBuster6Myth => '宝宝应该在 3 个月大时实现整夜睡眠。';

  @override
  String get mythBuster6Fact =>
      '夜间醒来在婴儿第一年及以后是生物学上的正常现象。频繁醒来支持母乳喂养，让父母检查宝宝情况，甚至可能预防婴儿猝死综合征（SIDS）。“整夜睡眠”是文化定义，而非发育里程碑。';

  @override
  String get mythBuster7Myth => '睡前洗个热水澡总能让宝宝入睡。';

  @override
  String get mythBuster7Fact =>
      '洗澡会引起体温升高后迅速下降，这在某些宝宝身上能促进睡眠，但对另一些宝宝则有刺激作用。观察您的宝宝 — 如果洗澡让他们兴奋，请将洗澡时间改到早上。';

  @override
  String get mythBuster8Myth => '出牙会导致高烧和腹泻。';

  @override
  String get mythBuster8Fact =>
      '出牙可能导致轻微流口水、牙龈酸痛和轻微体温升高（低于 38°C）。高于 38°C 的发烧和腹泻不是出牙引起的，它们表明存在感染，需要医疗评估。';

  @override
  String get mythBuster9Myth => '在宝宝眼睛周围涂抹眼影（Kajal）是传统且安全的。';

  @override
  String get mythBuster9Fact =>
      '商业 Kajal/Surma 含有铅，会通过眼粘膜和皮肤直接吸收。铅暴露会导致不可逆的神经损伤和发育迟缓。对婴儿而言，任何剂量的铅都不安全。';

  @override
  String get mythBuster10Myth => '婴儿学步车能帮助宝宝更快学会走路。';

  @override
  String get mythBuster10Fact =>
      '多项研究表明，学步车实际上会将走路时间推迟 3–4 周。它们让宝宝在没有锻炼核心和腿部力量的情况下移动。它们还是导致楼梯跌落伤害的主要原因，在加拿大已被禁止。';

  @override
  String get mythBuster11Myth => '让宝宝接触两种语言会使他们困惑并导致语言发育迟缓。';

  @override
  String get mythBuster11Fact =>
      '研究一致表明，双语接触不会导致语言发育迟缓。双语宝宝可能会短暂混合语言（语码转换），这是能力的体现，而非困惑。他们最终发展的总词汇量与单语同龄人相当。';

  @override
  String get mythBuster12Myth => '用油按摩宝宝可以拉伸四肢，使他们更强壮。';

  @override
  String get mythBuster12Fact =>
      '用椰子油或芝麻油进行温和按摩有益于亲子互动、皮肤保湿和早产儿体重增加。然而，强行拉伸或弯曲四肢（有时称为“Malish”）可能导致骨折、关节损伤和疼痛。按摩应始终保持温和。';

  @override
  String get mythBuster13Myth => '初乳（第一口浓稠的黄色乳汁）很脏，应该丢弃。';

  @override
  String get mythBuster13Fact =>
      '初乳是宝宝一生中最宝贵的食物，被称为“液体黄金”。它富含抗体、蛋白质和白细胞，能保护新生儿肠道免受感染。丢弃它会剥夺宝宝的第一次免疫。';

  @override
  String get mythBuster14Myth => '给新生儿喂糖水、蜂蜜水或 Janam Ghutti 是一种健康的传统。';

  @override
  String get mythBuster14Fact =>
      '在母乳喂养前喂食任何东西都会增加感染风险，干扰母乳喂养，并可能导致危险的血糖波动。WHO 和 IAP 建议前 6 个月除了母乳（或处方配方奶）外，绝对不要喂食其他东西。';

  @override
  String get mythBuster15Myth => '过早添加辅食有助于宝宝整夜睡眠。';

  @override
  String get mythBuster15Fact =>
      '对照研究表明，在 6 个月前添加谷物或辅食并不能改善夜间睡眠。过早添加辅食会增加肠胃不适、过敏和奶量摄入减少的风险。请在 6 个月左右宝宝表现出准备好时开始添加。';

  @override
  String get mythBuster16Myth => '剃光头会让头发长得更浓密、更强壮。';

  @override
  String get mythBuster16Fact =>
      '头发的浓密度由遗传和皮肤下的毛囊决定 — 剃头无法改变。新生儿头发在第一年内会自然脱落并更换。剃头仪式是一种有意义的文化传统，但对未来的发质没有影响。';

  @override
  String get mythBuster17Myth => '发烧的宝宝应该裹得严严实实以“出汗退烧”。';

  @override
  String get mythBuster17Fact =>
      '给发烧的宝宝包裹严实会锁住热量，导致体温更高，这对婴儿很危险。给发烧的宝宝穿轻便衣服，保持房间舒适，多喂奶，并使用医生批准的对乙酰氨基酚剂量。3 个月以下发烧 ≥38°C 需立即就医。';

  @override
  String get mythBuster18Myth => '爽身粉能保持宝宝干爽并预防皮疹。';

  @override
  String get mythBuster18Fact =>
      '吸入爽身粉颗粒会严重损害婴儿肺部，且粉末对预防尿布疹作用甚微。儿科指南现在建议完全避免使用散粉。预防皮疹应使用及时更换、温和擦干和氧化锌护臀膏。';

  @override
  String get mythBuster19Myth => '抱宝宝太多会把他们宠坏。';

  @override
  String get mythBuster19Fact =>
      '您无法通过接触宠坏宝宝。在最初几个月进行响应式拥抱能降低压力荷尔蒙，支持大脑发育，改善喂养，并建立安全依恋。被可靠响应的宝宝实际上会成为更独立的幼儿。';

  @override
  String get mythBuster20Myth => '让宝宝在膝盖上站立或蹦跳会导致 O 型腿。';

  @override
  String get mythBuster20Fact =>
      '轻微的腿部弯曲在所有宝宝中都很正常，通常在 2–3 岁时自然变直。支撑站立和蹦跳不会弯曲骨骼 — 它能增强腿部肌肉，是运动发育的健康部分。';

  @override
  String get historyScreenTitle => '历史记录';

  @override
  String get historyScreenSubtitle => '宝宝的所有追踪活动';

  @override
  String get historyDateToday => '今天';

  @override
  String get historyDateYesterday => '昨天';

  @override
  String get historyNoEntriesYet => '暂无记录';

  @override
  String get historyStartTrackingPrompt => '开始追踪以查看活动';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => '加载历史记录失败';

  @override
  String get historyRetryButton => '重试';

  @override
  String get historyTypeFeed => '喂养';

  @override
  String get historyTypeBreastfeed => '母乳';

  @override
  String get historyTypeBreastLeft => '母乳（左）';

  @override
  String get historyTypeBreastRight => '母乳（右）';

  @override
  String get historyTypeBottle => '奶瓶';

  @override
  String get historyTypeSolidFood => '辅食';

  @override
  String get historyTypePump => '吸奶';

  @override
  String get historyTypeDiaper => '尿布';

  @override
  String get historyTypeSleep => '睡眠';

  @override
  String get historyTypeWater => '饮水';

  @override
  String get historyTypeTemperature => '体温';

  @override
  String get historyTypeGrowth => '生长';

  @override
  String get historyTypeActivity => '活动';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml 奶瓶';
  }

  @override
  String get historyDefaultSolidFood => '辅食';

  @override
  String get historyLeftSide => '左侧';

  @override
  String get historyRightSide => '右侧';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml 吸奶';
  }

  @override
  String get historyPumped => '已吸奶';

  @override
  String historySideLabel(String side) {
    return '$side侧';
  }

  @override
  String get historySleepSession => '睡眠记录';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hours小时 $minutes分钟';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutes分钟';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml 毫升';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — 发烧';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weight公斤 · $height厘米';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weight公斤';
  }

  @override
  String historyHeightCm(String height) {
    return '$height厘米';
  }

  @override
  String get helpTipsAppBarTitle => '育儿建议';

  @override
  String get helpTipsAppBarSubtitle => '给前 12 个月的\n温柔指导。';

  @override
  String get helpTipsSearchHint => '搜索建议...';

  @override
  String get helpTipsCategoryAll => '全部';

  @override
  String get helpTipsCategoryFeeding => '喂养';

  @override
  String get helpTipsCategorySleep => '睡眠';

  @override
  String get helpTipsCategoryCrying => '哭闹';

  @override
  String get helpTipsCategoryGrowth => '生长';

  @override
  String get helpTipsCategoryCare => '护理';

  @override
  String get helpTipsMostPopularSectionTitle => '最受欢迎';

  @override
  String get helpTipsSleepEssentialsSectionTitle => '睡眠基础';

  @override
  String get helpTipsViewAllLink => '查看全部 ›';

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
  String get helpTipsGeneralGuidanceDisclaimer => '仅供参考 — 请始终遵循儿科医生的建议。';

  @override
  String get helpTipsCard1Title => '喂养时间与食物';

  @override
  String get helpTipsCard1Subtitle => '0 到 12 个月的里程碑式喂养。';

  @override
  String get helpTipsCard1Point1 => '0–6 个月：仅母乳或配方奶 — 无需水、果汁或辅食。';

  @override
  String get helpTipsCard1Point2 => '新生儿每天喂养 8–12 次；按需喂养，而非按时。';

  @override
  String get helpTipsCard1Point3 => '6 个月左右：当宝宝能支撑坐起并对食物感兴趣时开始添加辅食。';

  @override
  String get helpTipsCard1Point4 => '首选食物：富含铁的泥状食物，如强化米粉、扁豆、蔬菜泥。';

  @override
  String get helpTipsCard1Point5 => '6–9 个月：每天 2–3 次少量辅食，配合奶类喂养。';

  @override
  String get helpTipsCard1Point6 => '9–12 个月：软质手指食物；让宝宝自主进食以培养技能。';

  @override
  String get helpTipsCard1Point7 => '1 岁前避免蜂蜜，婴儿食品中不要添加盐或糖。';

  @override
  String get helpTipsCard2Title => '过敏与过敏原食物';

  @override
  String get helpTipsCard2Subtitle => '安全引入花生、鸡蛋、乳制品。';

  @override
  String get helpTipsCard2Point1 => '从 6 个月左右开始，一次引入一种过敏原（花生、鸡蛋、乳制品、小麦、鱼）。';

  @override
  String get helpTipsCard2Point2 => '早期引入具有保护作用 — 推迟并不能预防过敏。';

  @override
  String get helpTipsCard2Point3 => '在早上少量尝试，以便在白天观察反应。';

  @override
  String get helpTipsCard2Point4 => '等待 2–3 天后再添加另一种新过敏原。';

  @override
  String get helpTipsCard2Point5 => '轻微反应迹象：嘴周皮疹、荨麻疹、呕吐 — 请致电医生。';

  @override
  String get helpTipsCard2Point6 => '呼吸困难、面部/舌头肿胀或瘫软 = 紧急情况，立即就医。';

  @override
  String get helpTipsCard2Point7 => '定期提供已耐受的过敏原以维持耐受性。';

  @override
  String get helpTipsCard3Title => '母乳喂养帮助';

  @override
  String get helpTipsCard3Subtitle => '含乳、奶量、吸奶、断奶。';

  @override
  String get helpTipsCard3Point1 => '良好的含乳：宝宝嘴张大，下巴接触乳房，上唇上方可见更多乳晕。';

  @override
  String get helpTipsCard3Point2 => '喂养不应感到疼痛 — 持续疼痛通常意味着含乳过浅。';

  @override
  String get helpTipsCard3Point3 => '按需供奶：宝宝喂养（或您吸奶）越频繁，产奶量越多。';

  @override
  String get helpTipsCard3Point4 => '预计傍晚和生长突增期会出现频繁喂养 — 这是正常的，并非奶量不足。';

  @override
  String get helpTipsCard3Point5 => '足够的尿湿尿布（第 5 天后每天 6 片以上）是宝宝摄入充足的最佳标志。';

  @override
  String get helpTipsCard3Point6 => '储存吸出的奶：室温约 4 小时，冰箱 4 天，冷冻 6 个月。';

  @override
  String get helpTipsCard3Point7 => '循序渐进断奶 — 每隔几天减少一次喂养以避免乳腺堵塞。';

  @override
  String get helpTipsCard4Title => '配方奶喂养';

  @override
  String get helpTipsCard4Subtitle => '选择、冲调、储存、节奏喂养。';

  @override
  String get helpTipsCard4Point1 => '任何适合宝宝的强化铁配方奶都可以 — 贵的不一定更好。';

  @override
  String get helpTipsCard4Point2 => '始终遵循罐上的精确水粉比例；切勿稀释或浓缩。';

  @override
  String get helpTipsCard4Point3 => '使用安全的水；对于幼小婴儿，建议煮沸并冷却。';

  @override
  String get helpTipsCard4Point4 => '喂养开始 1 小时后，丢弃室温下剩余的配方奶。';

  @override
  String get helpTipsCard4Point5 => '冲调好的奶瓶在冰箱中可保存 24 小时 — 切勿二次加热。';

  @override
  String get helpTipsCard4Point6 => '尝试节奏喂养：让宝宝直立，奶瓶水平，让宝宝暂停。';

  @override
  String get helpTipsCard4Point7 => '更换品牌很少能解决烦躁问题 — 更换前请咨询医生。';

  @override
  String get helpTipsCard5Title => '睡眠 – 计划与安全';

  @override
  String get helpTipsCard5Subtitle => '各年龄段时长、小睡、夜醒、安全睡眠 ABC。';

  @override
  String get helpTipsCard5Point1 => '安全睡眠 ABC：单独睡、仰卧、在婴儿床内 — 每次睡眠都如此。';

  @override
  String get helpTipsCard5Point2 => '保持婴儿床整洁：第一年内不要放置枕头、毯子、床围或软玩具。';

  @override
  String get helpTipsCard5Point3 => '新生儿睡眠 14–17 小时，分多次；6 个月后许多宝宝夜间睡眠更长。';

  @override
  String get helpTipsCard5Point4 => '关注清醒窗口，而非时钟 — 过度疲劳的宝宝更难入睡。';

  @override
  String get helpTipsCard5Point5 => '简短、一致的睡前常规（洗澡、喂奶、唱歌）预示睡眠即将到来。';

  @override
  String get helpTipsCard5Point6 => '夜醒在第一年内很正常 — 它们会逐渐减少。';

  @override
  String get helpTipsCard5Point7 => '至少前 6 个月同房（不同床）睡眠。';

  @override
  String get helpTipsCard6Title => '理解哭声';

  @override
  String get helpTipsCard6Subtitle => '哭声类型及安抚方法。';

  @override
  String get helpTipsCard6Point1 => '饥饿哭声有节奏且逐渐增强；疼痛哭声突然且尖锐。';

  @override
  String get helpTipsCard6Point2 => '检查清单：饥饿 → 尿布 → 疲劳 → 太热/冷 → 需要安抚。';

  @override
  String get helpTipsCard6Point3 => '5S 安抚法：包裹、侧卧、嘘声、摇晃、吮吸。';

  @override
  String get helpTipsCard6Point4 => '傍晚“魔鬼时刻”哭闹在 6 周时达到顶峰，3–4 个月时缓解。';

  @override
  String get helpTipsCard6Point5 =>
      '肠绞痛 = 健康宝宝每周 3 天以上，每天哭闹 3 小时以上 — 它会过去，不是您的错。';

  @override
  String get helpTipsCard6Point6 => '将宝宝安全放下并休息 5 分钟是可以的。';

  @override
  String get helpTipsCard6Point7 => '哭声异常、虚弱或伴有发烧？联系儿科医生。';

  @override
  String get helpTipsCard7Title => '生长里程碑';

  @override
  String get helpTipsCard7Subtitle => '体重、身高、头围目标。';

  @override
  String get helpTipsCard7Point1 => '大多数宝宝在 2 周内恢复出生体重，并在 5 个月左右翻倍。';

  @override
  String get helpTipsCard7Point2 => '遵循宝宝自己的生长曲线比任何单一数字更重要。';

  @override
  String get helpTipsCard7Point3 => '每次检查时追踪体重、身长和头围。';

  @override
  String get helpTipsCard7Point4 => '生长突增期会出现大幅跳跃：约 3 周、6 周、3 个月、6 个月。';

  @override
  String get helpTipsCard7Point5 => '里程碑范围很广 — 6–11 个月内爬行都是正常的。';

  @override
  String get helpTipsCard7Point6 => '在记录器中记录测量数据以查看曲线。';

  @override
  String get helpTipsCard7Point7 => '跨越两条百分位线？值得与医生讨论。';

  @override
  String get helpTipsCard8Title => '出牙';

  @override
  String get helpTipsCard8Subtitle => '迹象、安抚及非出牙表现。';

  @override
  String get helpTipsCard8Point1 => '第一颗牙通常在 4–10 个月间出现（范围很大）。';

  @override
  String get helpTipsCard8Point2 => '真实迹象：流口水、啃咬一切、牙龈肿胀、轻微烦躁。';

  @override
  String get helpTipsCard8Point3 => '非出牙表现：高烧、腹泻、皮疹 — 请就医。';

  @override
  String get helpTipsCard8Point4 => '用冷藏（非冷冻）的牙胶或干净的冷毛巾安抚。';

  @override
  String get helpTipsCard8Point5 => '避免出牙凝胶/项链 — 它们有风险且益处甚微。';

  @override
  String get helpTipsCard8Point6 => '从第一颗牙开始，用米粒大小的含氟牙膏刷牙。';

  @override
  String get helpTipsCard9Title => '洗澡与皮肤护理';

  @override
  String get helpTipsCard9Subtitle => '洗澡频率、脐带护理、干燥皮肤。';

  @override
  String get helpTipsCard9Point1 => '幼小婴儿每周洗澡 2–3 次足够 — 每天洗澡会使皮肤干燥。';

  @override
  String get helpTipsCard9Point2 => '脐带残端脱落前（1–3 周）进行海绵擦浴；保持残端干燥。';

  @override
  String get helpTipsCard9Point3 => '水温约 37–38°C — 始终先用手腕或手肘测试。';

  @override
  String get helpTipsCard9Point4 => '切勿让宝宝在水中无人看管，哪怕一秒钟。';

  @override
  String get helpTipsCard9Point5 => '洗澡后使用无香保湿霜有助于干燥或脱皮皮肤。';

  @override
  String get helpTipsCard9Point6 => '婴儿痤疮和轻微乳痂很正常，会自行消退。';

  @override
  String get helpTipsCard10Title => '尿布基础';

  @override
  String get helpTipsCard10Subtitle => '更换频率、皮疹预防与护理。';

  @override
  String get helpTipsCard10Point1 => '新生儿期每天预计更换 6–10 次尿布。';

  @override
  String get helpTipsCard10Point2 => '每次排便后尽快更换；夜间除非弄脏，否则喂奶时更换即可。';

  @override
  String get helpTipsCard10Point3 => '预防皮疹：及时更换、擦干，每天留出一些不穿尿布的时间。';

  @override
  String get helpTipsCard10Point4 => '出现红肿迹象时，使用厚厚的氧化锌护臀膏效果最好。';

  @override
  String get helpTipsCard10Point5 => '鲜红、起泡或持续 3 天以上的皮疹需要医生查看。';

  @override
  String get helpTipsCard10Point6 => '从前向后擦拭，尤其是女宝宝。';

  @override
  String get helpTipsCard11Title => '俯卧时间与游戏';

  @override
  String get helpTipsCard11Subtitle => '锻炼强壮颈部与快乐大脑。';

  @override
  String get helpTipsCard11Point1 => '从第一天开始俯卧时间：2–3 分钟，每天几次，始终在清醒和有人看管下。';

  @override
  String get helpTipsCard11Point2 => '到 2–3 个月时，每天累计达到 15–30 分钟。';

  @override
  String get helpTipsCard11Point3 => '宝宝讨厌它？尝试胸对胸俯卧或在腋下垫卷起的毛巾。';

  @override
  String get helpTipsCard11Point4 => '与宝宝交谈、唱歌和读书是最好的大脑构建“玩具”。';

  @override
  String get helpTipsCard11Point5 => '高对比度图案吸引新生儿；简单的家居用品胜过昂贵的玩具。';

  @override
  String get helpTipsCard11Point6 => '18 个月前不要看屏幕（与家人视频通话除外）。';

  @override
  String get helpTipsCard12Title => '何时致电医生';

  @override
  String get helpTipsCard12Subtitle => '每位家长都应知道的危险信号。';

  @override
  String get helpTipsCard12Point1 => '3 个月以下发烧 ≥ 38°C (100.4°F)：立即致电 — 无论昼夜。';

  @override
  String get helpTipsCard12Point2 => '呼吸困难、嘴唇发青或每次呼吸都有咕噜声 = 紧急情况。';

  @override
  String get helpTipsCard12Point3 => '脱水迹象：尿湿尿布减少、无泪、囟门凹陷。';

  @override
  String get helpTipsCard12Point4 => '连续几次拒绝喂养，或呕吐所有食物（尤其是绿色呕吐物）。';

  @override
  String get helpTipsCard12Point5 => '异常瘫软、难以唤醒或无法安抚的尖锐哭声。';

  @override
  String get helpTipsCard12Point6 => '用玻璃杯按压不褪色的皮疹。';

  @override
  String get helpTipsCard12Point7 => '相信您的直觉 — 您最了解宝宝；咨询医生永远不算“打扰”。';

  @override
  String get helpfulVideosScreenTitle => '实用视频';

  @override
  String get helpfulVideosSubtitle => '为新手父母精选的 YouTube 主题';

  @override
  String get helpfulVideosWatchOnYoutube => '在 YouTube 上观看';

  @override
  String get helpfulVideosYoutubeNotInstalled => '无法打开 YouTube。是否已安装？';

  @override
  String get helpfulVideosUnableToConnect => '无法连接到链接平台路由。';

  @override
  String get helpfulVideosCategoryBreastfeeding => '母乳喂养';

  @override
  String get helpfulVideosGoodLatchTitle => '如何实现良好的含乳';

  @override
  String get helpfulVideosGoodLatchDescription =>
      '实现深含乳的分步指南，防止乳头疼痛并确保高效的母乳传递。';

  @override
  String get helpfulVideosIncreaseSupplyTitle => '增加母乳产量';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      '基于证据的增加产奶量技巧，包括哺乳频率和姿势。';

  @override
  String get helpfulVideosPositionsTitle => '母乳喂养姿势';

  @override
  String get helpfulVideosPositionsDescription =>
      '摇篮式、交叉摇篮式、橄榄球式和侧卧式 — 找到最适合您的姿势。';

  @override
  String get helpfulVideosPumpingStoringTitle => '吸奶与储存母乳';

  @override
  String get helpfulVideosPumpingStoringDescription => '如何有效使用吸奶器以及母乳的安全储存指南。';

  @override
  String get helpfulVideosCategoryBabyMassage => '婴儿按摩';

  @override
  String get helpfulVideosIndianMassageTitle => '印度婴儿油按摩';

  @override
  String get helpfulVideosIndianMassageDescription =>
      '使用椰子油或芝麻油的传统按摩技术 — 促进亲子互动、生长和睡眠。';

  @override
  String get helpfulVideosColicMassageTitle => '缓解肠绞痛的婴儿按摩';

  @override
  String get helpfulVideosColicMassageDescription => '温和的腹部按摩手法，有助于缓解婴儿胀气和肠绞痛。';

  @override
  String get helpfulVideosFullBodyMassageTitle => '全身婴儿按摩常规';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      '一套完整的从头到脚的按摩常规，适用于新生儿和幼小婴儿 — 安全舒缓。';

  @override
  String get helpfulVideosCategorySleepTraining => '睡眠训练';

  @override
  String get helpfulVideosBedtimeRoutineTitle => '建立睡前常规';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      '如何建立一致、舒缓的睡前常规，向宝宝大脑发出睡眠信号。';

  @override
  String get helpfulVideosSafeSleepTitle => '安全睡眠指南（预防 SIDS）';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP 安全睡眠建议 — 仰卧、坚硬表面、同房不同床等。';

  @override
  String get helpfulVideosWakeWindowsTitle => '理解清醒窗口';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      '如何根据年龄适当的清醒窗口安排小睡，以防止过度疲劳和夜醒。';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle => '温和的睡眠训练方法';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Ferber 法、渐进法和无哭泣方法的概述 — 优缺点及如何选择。';

  @override
  String get helpfulVideosCategorySoothingCrying => '安抚哭闹';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karp 的 5S 安抚法';

  @override
  String get helpfulVideosFiveSDescription =>
      '包裹、侧卧/俯卧、嘘声、摇晃、吮吸 — 快速安抚烦躁新生儿的验证方法。';

  @override
  String get helpfulVideosSwaddleTitle => '如何包裹新生儿';

  @override
  String get helpfulVideosSwaddleDescription => '正确的包裹技术，保持宝宝舒适、安全且睡眠更长，不会松脱。';

  @override
  String get helpfulVideosColicTitle => '理解肠绞痛';

  @override
  String get helpfulVideosColicDescription => '什么是肠绞痛，成因是什么，以及有助于减少剧烈哭闹的循证策略。';

  @override
  String get helpfulVideosBabywearingTitle => '背带安抚哭闹';

  @override
  String get helpfulVideosBabywearingDescription => '背带如何减少哭闹、支持发育并让您解放双手。';

  @override
  String get helpfulVideosCategoryFirstFoods => '首选食物';

  @override
  String get helpfulVideosStartingSolidsTitle => '6 个月开始添加辅食';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      '辅食准备信号、首选食物以及如何安全引入新口味。';

  @override
  String get helpfulVideosBlwTitle => '婴儿自主进食（BLW）指南';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW 介绍 — 从一开始就提供软质手指食物而非泥状食物，以及如何安全操作。';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => '印度宝宝首选食物';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi、扁豆水、Ragi 粥以及其他适合初次进食的传统印度食物。';

  @override
  String get helpfulVideosAllergensTitle => '安全引入过敏原';

  @override
  String get helpfulVideosAllergensDescription =>
      '如何及何时引入主要过敏原（花生、鸡蛋、乳制品、鱼）以降低过敏风险。';

  @override
  String get reassuranceMsgOverwhelmed => '每位家长有时都会感到不知所措。';

  @override
  String get reassuranceMsgNotPerfect => '您不必完美 — 只要陪伴在身边就好。';

  @override
  String get reassuranceMsgAskForHelp => '寻求帮助是力量的体现。';

  @override
  String get reassuranceMsgBabyKnowsLove => '您的宝宝知道您爱他们。';

  @override
  String get reassuranceMsgPhaseWillPass => '这个阶段终会过去。';

  @override
  String get reassuranceMsgRestWhenYouCan => '有空时多休息。';

  @override
  String get reassuranceMsgYouAreEnough => '您已经做得足够好了。';

  @override
  String get reassuranceMsgTrustInstincts => '相信您的直觉。';

  @override
  String get reassuranceMsgOkayToCry => '您也可以哭泣。';

  @override
  String get reassuranceMsgNotAlone => '您并不孤单。';

  @override
  String get reassuranceMsgWorriedMeansGoodParent => '您会担心，说明您是一位好家长。';

  @override
  String get reassuranceMsgProgressOverPerfection => '每天进步一点点，胜过追求完美。';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala 基金会';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 免费心理健康热线 — 随时致电。';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      '免费心理咨询 — 周一至周六，上午 8 点至晚上 10 点。';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi 热线';

  @override
  String get reassuranceHelplineSnehiDescription =>
      '情感支持与自杀预防 — 周一至周五，上午 8 点至晚上 10 点。';

  @override
  String get reassuranceAppBarTitle => '您做得很好';

  @override
  String get reassuranceSupportHelplinesTitle => '支持热线';

  @override
  String get reassuranceMoreRemindersTitle => '更多提醒';

  @override
  String get reassuranceReminderForYouLabel => '给您的提醒';

  @override
  String get reassuranceTapForNextLabel => '点击获取下一个模板内容';

  @override
  String get reassuranceBreathingExerciseTitle => '呼吸练习';

  @override
  String get reassuranceBoxBreathingSubtitle => '4-4-4 箱式呼吸法，安抚您的神经系统';

  @override
  String get reassuranceReadyLabel => '准备好了';

  @override
  String get reassuranceBreathPhaseBreatheIn => '吸气';

  @override
  String get reassuranceBreathPhaseHold => '屏息';

  @override
  String get reassuranceBreathPhaseBreatheOut => '呼气';

  @override
  String get reassuranceBreathPhaseRest => '休息';

  @override
  String get reassuranceBreathChipIn => '吸';

  @override
  String get reassuranceBreathChipHold => '屏';

  @override
  String get reassuranceBreathChipOut => '呼';

  @override
  String get reassuranceStopExerciseButton => '停止练习';

  @override
  String get reassuranceStartBreathingButton => '开始呼吸';

  @override
  String get reassuranceCallButton => '致电';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return '已完成周期：$cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '无法打开 $number 的拨号器';
  }

  @override
  String get waterTrackerAppBarTitle => '饮水追踪';

  @override
  String get waterTrackerAppBarSubtitle => '保持水分充足。';

  @override
  String get waterTrackerTodaysLogTitle => '今日记录';

  @override
  String get waterTrackerErrorLoadingData => '加载数据错误';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml 毫升';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '目标 ${goal}ml';
  }

  @override
  String get waterTrackerQuickAddTitle => '快速添加';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml 毫升';
  }

  @override
  String get waterTrackerSaveError => '保存失败 — 请检查网络并重试。';

  @override
  String get vaccinationAgeBirth => '出生';

  @override
  String get vaccinationAge6Weeks => '6 周';

  @override
  String get vaccinationAge10Weeks => '10 周';

  @override
  String get vaccinationAge14Weeks => '14 周';

  @override
  String get vaccinationAge6Months => '6 个月';

  @override
  String get vaccinationAge9Months => '9 个月';

  @override
  String get vaccinationAge12Months => '12 个月';

  @override
  String get vaccinationAge15Months => '15 个月';

  @override
  String get vaccinationAge18Months => '18 个月';

  @override
  String get vaccinationAge2Years => '2 岁';

  @override
  String get vaccinationAge4To6Years => '4–6 岁';

  @override
  String get vaccinationScheduleTitle => '疫苗接种计划';

  @override
  String get vaccinationTrackImmunizationSubtitle => '追踪免疫接种里程碑。';

  @override
  String get vaccinationSetupBabyFirstTitle => '请先设置宝宝信息';

  @override
  String get vaccinationSetupBabyFirstBody => '添加宝宝出生日期，以便我们为您制定个性化疫苗接种计划。';

  @override
  String get vaccinationAppBarTitle => '疫苗接种';

  @override
  String get vaccinationAppBarSubtitle => '追踪疫苗接种，保持健康保护';

  @override
  String get vaccinationOnTrackTitle => '接种进度正常';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 种疫苗已逾期',
      one: '1 种疫苗已逾期',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => '目前没有逾期疫苗。';

  @override
  String get vaccinationConsultPediatricianBody => '请咨询您的儿科医生。';

  @override
  String get vaccinationGivenLabel => '已接种疫苗';

  @override
  String get vaccinationCompletedLabel => '已完成';

  @override
  String get vaccinationAgeGroupsTitle => '年龄组';

  @override
  String get vaccinationTrackByAgeSubtitle => '按年龄追踪疫苗';

  @override
  String get vaccinationSearchHint => '搜索疫苗或疾病...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => '该年龄组无疫苗。';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '未找到 \"$query\" 的匹配项。';
  }

  @override
  String get vaccinationDueOnLabel => '到期日';

  @override
  String get vaccinationStatusLabel => '状态';

  @override
  String get vaccinationStatusDone => '已完成';

  @override
  String get vaccinationStatusOverdue => '已逾期';

  @override
  String get vaccinationStatusUpcoming => '即将到来';

  @override
  String get vaccinationNotesLabel => '备注';

  @override
  String get vaccinationAddNoteLabel => '添加备注';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title 已取消标记';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title 已标记为完成';
  }

  @override
  String get vaccinationUndoButton => '撤销';

  @override
  String get vaccinationMarkDoneButton => '标记为完成';

  @override
  String get vaccinationStatusCompleted => '已完成';

  @override
  String get vaccinationStatusDueNow => '立即到期';
}
