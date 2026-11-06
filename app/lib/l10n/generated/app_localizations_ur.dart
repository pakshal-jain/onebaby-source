// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'ایپ بند کریں؟';

  @override
  String get shellExitAppBody =>
      'کیا آپ واقعی OneBaby سے باہر نکلنا چاہتے ہیں؟';

  @override
  String get shellCancelButton => 'منسوخ کریں';

  @override
  String get shellExitButton => 'باہر نکلیں';

  @override
  String get shellNavHome => 'ہوم';

  @override
  String get shellNavCry => 'رونا';

  @override
  String get shellNavSleep => 'نیند';

  @override
  String get shellNavRemind => 'یاد دہانی';

  @override
  String get shellNavProfile => 'پروفائل';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'بہتر پرورش کے لیے AI بیبی کیئر';

  @override
  String get splashLoading => 'لوڈ ہو رہا ہے...';

  @override
  String get toolCryAnalyzerTitle => 'رونے کی وجہ کا تجزیہ';

  @override
  String get toolCryAnalyzerDescription =>
      'AI کی مدد سے پہچانیں کہ آپ کے بچے کے رونے کا کیا مطلب ہے۔';

  @override
  String get toolSleepPredictionTitle => 'نیند کی پیشگوئی';

  @override
  String get toolSleepPredictionDescription =>
      'AI پر مبنی اگلی نیند کے وقت کی پیشگوئی۔';

  @override
  String get toolTrackerTitle => 'ٹریکر';

  @override
  String get toolTrackerDescription =>
      'دودھ پلانا، نیند، ڈائپر، نشوونما کے چارٹس اور خلاصہ۔';

  @override
  String get toolVaccinationTitle => 'ویکسینیشن ٹریکر';

  @override
  String get toolVaccinationDescription =>
      'ٹیکے لگوانے کا شیڈول اور مکمل ہونے کا ریکارڈ۔';

  @override
  String get toolDietChartTitle => 'بچے کی خوراک کا چارٹ';

  @override
  String get toolDietChartDescription =>
      'عمر کے حساب سے خوراک متعارف کرانے کے طریقے اور ڈائٹ پلان۔';

  @override
  String get toolUsefulTipsTitle => 'کارآمد ٹپس';

  @override
  String get toolUsefulTipsDescription =>
      'عمر کے حساب سے ترتیب دیے گئے سائنسی بنیادوں پر والدین کے لیے مفید مشورے۔';

  @override
  String get toolMythbustersTitle => 'غلط فہمیاں دور کریں';

  @override
  String get toolMythbustersDescription =>
      'بچے کی دیکھ بھال سے متعلق عام غلط فہمیوں کی حقیقت جانیے۔';

  @override
  String get toolHealthRecordsTitle => 'صحت کا ریکارڈ';

  @override
  String get toolHealthRecordsDescription =>
      'آپ کے بچے کا الیکٹرانک ہیلتھ ریکارڈ۔';

  @override
  String get toolRemindersTitle => 'یاد دہانیاں';

  @override
  String get toolRemindersDescription =>
      'بچے کے لیے یاد دہانیاں شیڈول اور منظم کریں۔';

  @override
  String get toolSoundsTitle => 'آوازیں';

  @override
  String get toolSoundsDescription =>
      'آپ کے بچے کے لیے پرسکون آوازیں اور لورییں۔';

  @override
  String get toolCommunityChatTitle => 'کمیونٹی چیٹ';

  @override
  String get toolCommunityChatDescription =>
      'دوسرے والدین سے جڑیں اور اپنے خیالات شیئر کریں۔';

  @override
  String get toolMemoriesTitle => 'یادیں';

  @override
  String get toolMemoriesDescription =>
      'اہم سنگ میل اور پیارے لمحات محفوظ کریں۔';

  @override
  String get toolMilestonesTitle => 'سنگ میل';

  @override
  String get toolMilestonesDescription =>
      'هر ننڍي قدم کي ملهايو (پهريون مسڪرائڻ، ويهڻ، رڙهڻ...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'موجودہ فیچرز';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count کسٹم ماڈیولز';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" سے ملتا جلتا کوئی ماڈیول نہیں ملا';
  }

  @override
  String get allToolsScreenTitle => 'تمام ٹولز';

  @override
  String get allToolsScreenSubtitle =>
      'شارٹ کٹس اور والدین کے لیے خصوصی\nفیچرز دریافت کریں۔';

  @override
  String get allToolsSearchHint => 'شارٹ کٹس تلاش کریں...';

  @override
  String get allToolsUtilityTag => 'یوٹیلیٹی';

  @override
  String get milestonesScreenTitle => 'سنگ میل';

  @override
  String get milestonesScreenSubtitle => 'ہر چھوٹے قدم کا جشن منائیں ❤';

  @override
  String get milestoneProgressHeading => 'سنگ میل کی پیش رفت';

  @override
  String get milestonesHeroTitle => 'اپنے بچے کے خاص لمحات کو ٹریک کریں';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'حاصل کردہ سنگ میل';

  @override
  String get milestonesNoNeedToTypeTitle => 'ٹائپ کرنے کی کوئی ضرورت نہیں!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'بس واقعہ ہونے پر ٹیپ کریں۔ تاریخ ہم خود محفوظ کر لیں گے';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days دن';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months ماہ $days دن';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن کا',
      one: '1 دن کا',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks ہفتوں کا',
      one: '1 ہفتے کا',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months مہینوں کا',
      one: '1 مہینے کا',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سال کا',
      one: '1 سال کا',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سال',
      one: '1 سال',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months مہینے',
      one: '1 مہینے',
    );
    return '$_temp0 $_temp1 کا';
  }

  @override
  String get milestoneNotYetLabel => 'ابھی نہیں';

  @override
  String get milestoneMarkAsDoneButton => 'مکمل شدہ کے طور پر نشان زد کریں';

  @override
  String get milestoneFirstSmileTitle => 'پہلی مسکان';

  @override
  String get milestoneFirstSmileSubtitle => 'پہلی بار مسکرانا';

  @override
  String get milestoneFirstLaughTitle => 'پہلی ہنسی';

  @override
  String get milestoneFirstLaughSubtitle => 'زور سے ہنسنا';

  @override
  String get milestoneRollsOverTitle => 'پلوٹنا';

  @override
  String get milestoneRollsOverSubtitle => 'پیٹ کے بل سے کمر کے بل پلٹنا';

  @override
  String get milestoneFirstSitTitle => 'پہلی نشست';

  @override
  String get milestoneFirstSitSubtitle => 'بغیر سہارے کے بیٹھنا';

  @override
  String get milestoneFirstCrawlTitle => 'پہلا گھٹنوں کے بل چلنا';

  @override
  String get milestoneFirstCrawlSubtitle => 'ہاتھوں اور گھٹنوں کے بل رینگنا';

  @override
  String get milestoneFirstStandTitle => 'پہلا کھڑا ہونا';

  @override
  String get milestoneFirstStandSubtitle => 'سہارے کے ساتھ کھڑا ہونا';

  @override
  String get milestoneWaveByeTitle => 'الوداعی ہاتھ ہلانا';

  @override
  String get milestoneWaveByeSubtitle => 'بای بائے کہنا';

  @override
  String get milestoneFirstClapTitle => 'پہلی تالی';

  @override
  String get milestoneFirstClapSubtitle => 'ہاتھوں سے تالی بجانا';

  @override
  String get milestoneFirstWordTitle => 'پہلا لفظ';

  @override
  String get milestoneFirstWordSubtitle => 'پہلا لفظ بولنا';

  @override
  String get milestoneFirstStepsTitle => 'پہلے قدم';

  @override
  String get milestoneFirstStepsSubtitle => 'بغیر سہارے کے چلنا';

  @override
  String get trackerAppBarTitle => 'بیبی ٹریکر';

  @override
  String get trackerAppBarSubtitle => 'ٹریک کریں  ·  دیکھ بھال  ·  نشوونما';

  @override
  String get trackerLogsButton => 'لاگز';

  @override
  String get trackerUndoButton => 'واپس لیں';

  @override
  String get trackerSectionFeed => 'فیڈ';

  @override
  String trackerCountToday(int count) {
    return 'آج $count';
  }

  @override
  String get trackerBreastfeedingHeading => 'دودھ پلانا';

  @override
  String get trackerBottleSolidHeading => 'بوتل اور ٹھوس غذا';

  @override
  String get updateRequiredTitle => 'One Baby اپ ڈیٹ کریں';

  @override
  String get updateRequiredBody =>
      'یہ ورژن پرانا ہو چکا ہے۔ One Baby استعمال جاری رکھنے کے لیے براہِ کرم اپ ڈیٹ کریں — بس ایک لمحہ لگے گا۔';

  @override
  String get updateRequiredButton => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updateRequiredStoreError =>
      'اسٹور نہیں کھل سکا۔ براہِ کرم Google Play میں One Baby تلاش کریں۔';

  @override
  String get trackerBreastfeedingLeft => 'دودھ پلانا\nبایاں';

  @override
  String get trackerBreastfeedingRight => 'دودھ پلانا\nدایاں';

  @override
  String get trackerTapToStop => 'روکنے کے لیے تھپتھپائیں';

  @override
  String get trackerTapToStart => 'شروع کرنے کے لیے تھپتھپائیں';

  @override
  String get trackerTapToLog => 'لاگ کرنے کے لیے تھپتھپائیں';

  @override
  String get trackerLabelBottle => 'باٹل';

  @override
  String get trackerLabelSolidFood => 'سخت خوراڪ';

  @override
  String get trackerLabelSolid => 'سخت';

  @override
  String get trackerLabelDiaper => 'ڈائپر';

  @override
  String get trackerLabelSleep => 'نیند';

  @override
  String get trackerLabelPump => 'پمپ';

  @override
  String get trackerLabelTemperature => 'درجہ حرارت';

  @override
  String get trackerPumpUppercase => 'پمپ';

  @override
  String get trackerPumpingInProgress => 'پمپنگ جاری ہے…';

  @override
  String get trackerDiaperUppercase => 'ڈایپر';

  @override
  String get trackerSleepUppercase => 'نیند';

  @override
  String get trackerAwake => 'جاگ رہا ہے';

  @override
  String get trackerSleepingEllipsis => 'سو رہا ہے...';

  @override
  String get trackerBabyIsSleepingNow => 'بچہ اس وقت سو رہا ہے';

  @override
  String get trackerBabyIsCurrentlyAwake => 'بچہ اس وقت جاگ رہا ہے';

  @override
  String get trackerStartSleepButton => 'نیند شروع کریں';

  @override
  String get trackerStopSleepButton => 'نیند ختم کریں';

  @override
  String get trackerGrowthUppercase => 'نشوونما';

  @override
  String get trackerGrowthMetricWeight => 'وزن';

  @override
  String get trackerGrowthMetricHeight => 'قد';

  @override
  String get trackerGrowthMetricHead => 'سر';

  @override
  String get trackerHeadCircumference => 'سر کا گھیر';

  @override
  String get trackerLatestEntry => 'آخری اندراج';

  @override
  String get trackerTemperatureUppercase => 'درجہ حرارت';

  @override
  String get trackerTempStatusLow => 'کم';

  @override
  String get trackerTempStatusHigh => 'زیادہ';

  @override
  String get trackerTempStatusNormal => 'نارمل';

  @override
  String get trackerDiaperWet => 'گیلا';

  @override
  String get trackerDiaperDirty => 'گندا';

  @override
  String get trackerDiaperMixed => 'ملا جلا';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label درج ہو گیا';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'درج کرنے کے لیے بہت کم وقت — نیند کو مسترد کر دیا گیا';

  @override
  String get trackerLogSyncFailedError =>
      'صرف اس ڈیوائس پر محفوظ ہوا — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get trackerSleepStarted => 'نیند شروع ہو گئی';

  @override
  String get trackerPumpStarted => 'پمپ شروع ہو گیا';

  @override
  String trackerBreastSideStarted(String side) {
    return 'سینے کا $side سائیڈ شروع ہو گیا';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'سینے کا $side سائیڈ';
  }

  @override
  String get trackerPumpSessionLabel => 'پمپنگ کا سیشن';

  @override
  String get trackerSleepStreamLabel => 'نیند کا سلسلہ';

  @override
  String get trackerStopButton => 'روکیں';

  @override
  String get trackerLogAFeedTitle => 'فیڈ درج کریں';

  @override
  String get trackerPickLoggingCategory => 'ریکارڈ کرنے کے لیے زمرہ منتخب کریں';

  @override
  String get trackerStartLeft => 'بایاں شروع کریں';

  @override
  String get trackerStartRight => 'داہنا شروع کریں';

  @override
  String get trackerEnterVolume => 'مقدار درج کریں';

  @override
  String get trackerFoodName => 'خوراک کا نام';

  @override
  String get trackerBottleFeedTitle => 'بوتل سے فیڈ';

  @override
  String get trackerHowMuchDidBabyDrink => 'ٻار ڪيترو پيتو؟';

  @override
  String get trackerCancelButton => 'منسوخ کریں';

  @override
  String get trackerManualFeedTitle => 'فیڈ شامل کریں';

  @override
  String get trackerManualFeedSubtitle => 'پہلے ہو چکی فیڈ درج کریں';

  @override
  String get trackerStartOrManualSubtitle => 'اسے کیسے درج کرنا ہے؟';

  @override
  String get trackerStartTimerLabel => 'ٹائمر شروع کریں';

  @override
  String get trackerStartTimerHint => 'ابھی سے لائیو ٹریک کریں';

  @override
  String get trackerEnterManuallyLabel => 'دستی درج کریں';

  @override
  String get trackerEnterManuallyHint => 'پہلے ہو چکا — وقت منتخب کریں';

  @override
  String get trackerManualPumpTitle => 'پمپ شامل کریں';

  @override
  String get trackerManualPumpSubtitle => 'پہلے ہو چکا پمپ سیشن درج کریں';

  @override
  String get trackerManualSleepTitle => 'نیند شامل کریں';

  @override
  String get trackerManualSleepSubtitle => 'پہلے ہو چکی نیند درج کریں';

  @override
  String trackerManualStartedAt(String time) {
    return '$time پر شروع';
  }

  @override
  String get trackerManualToday => 'آج';

  @override
  String get trackerManualMinutesSuffix => 'منٹ';

  @override
  String get trackerManualLogButton => 'درج کریں';

  @override
  String get trackerManualDurationError =>
      '1 سے 1440 منٹ کے درمیان دورانیہ درج کریں';

  @override
  String get trackerSaveDataButton => 'ڈیٹا محفوظ کریں';

  @override
  String get trackerEnterVolumeRangeError =>
      '1 سے 500 ملی لیتر کے درمیان مقدار درج کریں';

  @override
  String get trackerSolidFoodTitle => 'ٹھوس غذا';

  @override
  String get trackerWhatDidBabyEat => 'بچے نے کیا کھایا؟';

  @override
  String get trackerSolidFoodHint => 'مثال کے طور پر: کیلے کا گودا، دلیہ';

  @override
  String get trackerSaveLogButton => 'ریکارڈ محفوظ کریں';

  @override
  String get trackerDiaperChangeTitle => 'ڈائپر کی تبدیلی';

  @override
  String get trackerWhatKindWasIt => 'یہ کس قسم کا تھا؟';

  @override
  String get trackerPumpingSessionCompleteTitle => 'پمپنگ کا سیشن مکمل ہو گیا';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'آپ نے کتنا پمپ کیا؟ · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'والیوم چھوڑیں';

  @override
  String get trackerConfirmSaveButton => 'محفوظ کرنے کی تصدیق کریں';

  @override
  String get trackerLogGrowthTitle => 'نشوونما درج کریں';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'آپ کون سا پیمانہ شامل کر رہے ہیں؟';

  @override
  String get trackerSaveButton => 'محفوظ کریں';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo اور $hi $unit کے درمیان ایک $metric درج کریں';
  }

  @override
  String get trackerLogTemperatureTitle => 'درجہ حرارت درج کریں';

  @override
  String get trackerWhatsBabysTemperature => 'ٻار جو گرمي پد ڇا آهي؟';

  @override
  String get trackerLogTemperatureButton => 'درجہ حرارت درج کریں';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo اور $hi °$unit کے درمیان درجہ حرارت درج کریں';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'رونے کا تجزیہ کار';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'AI کی مدد سے اپنے بچے کے رونے کی وجہ سمجھیں';

  @override
  String get homeSlideCryAnalyzerButton => 'ابھی تجزیہ کریں';

  @override
  String get homeSlideHealthRecordTitle => 'بچے کا صحت نامہ';

  @override
  String get homeSlideTrackerTitle => 'بیبی ٹریکر';

  @override
  String get homeQuickToolDietChart => 'خوراک کا چارٹ';

  @override
  String get homeQuickToolSounds => 'آوازیں';

  @override
  String get homeQuickToolVaccination => 'ویکسینیشن';

  @override
  String get homeQuickToolCommunity => 'ڪميونٽي';

  @override
  String get homeQuickToolMilestones => 'اہم سنگ میل';

  @override
  String get homeQuickToolMemories => 'یادیں';

  @override
  String get homeGreetingHello => 'ہیلو،';

  @override
  String get homeDefaultBabyName => 'آپ کا بچہ';

  @override
  String get homeWelcomeGreeting => 'خوش آمدید 👋';

  @override
  String get homeSleepPredictionTitle => 'نیند کی پیشگوئی';

  @override
  String get homeSleepPredictionPromptDefault =>
      'اپنے بچے کے اگلے سونے کے وقت کی درست پیشگوئی کریں۔';

  @override
  String get homeViewSleepPredictionButton => 'سونے کی پیشگوئی دیکھیں';

  @override
  String get homeSmartToolsSectionTitle => 'سمارٹ ٹولز';

  @override
  String get homeSectionViewAll => 'سب دیکھیں';

  @override
  String get homeTodaysRhythmTitle => 'آج کا معمول';

  @override
  String get homeTimeAxis12Am => '12 بجه رات';

  @override
  String get homeTimeAxis6Am => '6 بجه صبح';

  @override
  String get homeTimeAxis12Pm => '12 بجه ڏينهن';

  @override
  String get homeTimeAxis6Pm => '6 بجه شام';

  @override
  String get homeQuickLogSectionTitle => 'فوری اندراج';

  @override
  String get homeQuickLogFeedTitle => 'دودھ';

  @override
  String get homeQuickLogSleepTitle => 'نیند';

  @override
  String get homeQuickLogPumpTitle => 'پمپ';

  @override
  String get homeQuickLogDiaperTitle => 'ڈائپر';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار',
      one: '1 بار',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قیلولے',
      one: '1 قیلولہ',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'آج کا مفید مشورہ';

  @override
  String get homeOpenFullTrackerButton => 'مکمل ٹریکر کھولیں ←';

  @override
  String get homeLogAFeedSheetTitle => 'دودھ پلانے کا اندراج کریں';

  @override
  String get homeFeedOptionBreastLeft => 'بائیں چھاتی سے دودھ پلانا';

  @override
  String get homeFeedLabelBreastLeft => 'بائیں چھاتی';

  @override
  String get homeFeedOptionBreastRight => 'دائیں چھاتی سے دودھ پلانا';

  @override
  String get homeFeedLabelBreastRight => 'دائیں چھاتی';

  @override
  String get homeFeedOptionBottle => 'بوتل — ملی لیٹر درج کریں';

  @override
  String get homeBottleFeedSheetTitle => 'بوتل سے دودھ پلانا';

  @override
  String get homeFeedLabelBottle => 'بوتل';

  @override
  String get homeFeedOptionSolid => 'سخت خوراڪ — نالو لکو';

  @override
  String get homeSolidFoodSheetTitle => 'سخت خوراڪ';

  @override
  String get homeSolidFoodHint => 'مثلاً مسالا ہوا کیلا';

  @override
  String get homeFeedLabelSolid => 'سخت';

  @override
  String get homeLogPumpingSheetTitle => 'پمپنگ درج کریں';

  @override
  String get homePumpLabel => 'پمپ';

  @override
  String get homeLogDiaperSheetTitle => 'ڈائپر بدلنا درج کریں';

  @override
  String get homeDiaperKindWet => 'گیلا';

  @override
  String get homeDiaperKindDirty => 'گندا';

  @override
  String get homeDiaperKindMixed => 'ملا جلا';

  @override
  String get homeDiaperLabel => 'ڈائپر';

  @override
  String get homeAmountVolumeError =>
      '1 اور 500 ملی لیٹر کے درمیان مقدار درج کریں';

  @override
  String get homeGenericSaveButton => 'محفوظ کریں';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note درج ہو گیا';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label درج ہو گیا';
  }

  @override
  String get homeTipDailyRoutine =>
      'اپنے بچے کو جلدی سونے میں مدد دینے کے لیے سونے کا معمول اپنائیں۔';

  @override
  String get homeTipTummyTime =>
      'جاگتے وقت پیٹ کے بل لٹانا گردن اور کندھے کے پٹھے مضبوط بناتا ہے۔';

  @override
  String get homeTipHungerCues =>
      'بھوک کے ابتدائی اشاروں کا جواب دیں — رونے سے پہلے منہ مارنا اور ہاتھ چوسنا شامل ہے۔';

  @override
  String get homeTipDimRoom =>
      'رات کو ایک پرسکون اور مدہم کمرہ آپ کے بچے کو دن اور رات کا فرق سمجھنے میں مدد کرتا ہے۔';

  @override
  String get homeTipTalkSing =>
      'اپنے بچے سے اکثر بات کریں اور گیت سنائیں — یہ پہلے دن سے زبان کی نشوونما کرتا ہے۔';

  @override
  String get homeTipBurping =>
      'گیس کم کرنے کے لیے بچے کو ہر فیڈ کے درمیان اور بعد میں ڈکار ضرور دلائیں۔';

  @override
  String get homeTipWakeWindows =>
      'جاگنے کے وقفوں کا خیال رکھیں: زیادہ تھکا ہوا بچہ جلدی نہیں سو پاتا۔';

  @override
  String get homeTipSkinToSkin =>
      'سکن ٹو سکن رابطہ آپ کے بچے کو پرسکون کرتا ہے اور درجہ حرارت کنٹرول رکھنے میں مدد کرتا ہے۔';

  @override
  String get homeTipSterilise =>
      'ہر فیڈ تیار کرنے سے پہلے بوتلیں جراثیم سے پاک کریں اور ہاتھ دھوئیں۔';

  @override
  String get homeTipWetDiapers =>
      'آلن ڊائپرن تي نظر رکو — ڏينهن ۾ 6 يا ان کان وڌيڪ ڊائپر جو مطلب آهي ته ٻار صحيح طرح کائي/پي رهيو آهي.';

  @override
  String get homeTipCereal =>
      'بوتل میں کبھی بھی سیریل (دلیہ) شامل نہ کریں جب تک کہ آپ کا ڈاکٹر اس کا مشورہ نہ دے۔';

  @override
  String get homeTipReadDaily =>
      'اپنے بچے کو روزانہ پڑھ کر سنائیں — یہاں تک کہ نوزائیدہ بچوں کو بھی آپ کی آواز کا لے اور آہنگ بہت پسند آتا ہے۔';

  @override
  String get homeTipOneFoodAtATime =>
      'ایک وقت میں ایک نئی غذا متعارف کروائیں اور اگلی غذا سے پہلے 3 دن کا انتظار کریں۔';

  @override
  String get homeTipBareCrib =>
      'محفوظ نیند کے لیے پالنے کو خالی رکھیں: اس میں کوئی تکیہ، کمبل یا کھلونا نہ رکھیں۔';

  @override
  String get bottomNavHome => 'ہوم';

  @override
  String get bottomNavCry => 'رونا';

  @override
  String get bottomNavQuickLog => 'فوری لاگ';

  @override
  String get bottomNavReminders => 'یاد دہانیاں';

  @override
  String get bottomNavProfile => 'پروفائل';

  @override
  String get phoneOtpInvalidNumber => 'درست 10 ہندسوں کا موبائل نمبر درج کریں';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'کوڈ +91 $phone پر بھیج دیا گیا ہے';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'کوڈ درج کریں';

  @override
  String get phoneOtpLoginTitle => 'فون کے ذریعے لاگ ان کریں';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'ہم نے +91 $phone پر 6 ہندسوں کا کوڈ بھیج دیا ہے';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'ہم آپ کے نمبر کی تصدیق کے لیے آپ کو 6 ہندسوں کا کوڈ ٹیکسٹ کریں گے۔';

  @override
  String get phoneOtpMobileNumberHint => 'موبایل نمبر';

  @override
  String get phoneOtpSendCodeButton => 'کوڈ بھیجیں';

  @override
  String get phoneOtpVerifyContinueButton => 'تصدیق کریں اور آگے بڑھیں';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds سیکنڈ میں کوڈ دوبارہ بھیجیں';
  }

  @override
  String get phoneOtpResendCodeButton => 'کوڈ دوبارہ بھیجیں';

  @override
  String get phoneOtpChangeNumberButton => 'نمبر تبدیل کریں';

  @override
  String get authEnterEmailFirst =>
      'پہلے اپنا ای میل درج کریں، پھر پاس ورڈ بھول گئے پر ٹیپ کریں۔';

  @override
  String get authResetLinkSentIfExists =>
      'اگر اس ای میل کے لیے کوئی اکاؤنٹ موجود ہے، تو پاس ورڈ ری سیٹ کرنے کا لنک بھیج دیا گیا ہے۔';

  @override
  String get authResetEmailFailed =>
      'ری سیٹ ای میل نہیں بھیجی جا سکی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get authYourNameLabel => 'آپ کا نام';

  @override
  String get authYourNameHint => 'مثلاً عائشہ خان';

  @override
  String get authNameRequiredError => 'نام درج کرنا ضروری ہے';

  @override
  String get authEmailAddressLabel => 'ای میل پتہ';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'ای میل درج کرنا ضروری ہے';

  @override
  String get authEmailInvalidError => 'درست ای میل درج کریں';

  @override
  String get authPasswordLabel => 'پاس ورڈ';

  @override
  String get authPasswordHint => 'کم از کم 6 حروف';

  @override
  String get authPasswordRequiredError => 'پاس ورڈ درج کرنا ضروری ہے';

  @override
  String get authPasswordTooShortError =>
      'پاس ورڈ کم از کم 8 حروف کا ہونا چاہیے';

  @override
  String get authPasswordComplexityError =>
      'پاس ورڈ میں ایک حرف اور ایک نمبر ضرور شامل ہونا چاہیے';

  @override
  String get authForgotPasswordLink => 'پاس ورڈ بھول گئے؟';

  @override
  String get authSignInButton => 'سائن ان کریں';

  @override
  String get authSignUpButton => 'سائن اپ کریں';

  @override
  String get authOrContinueWith => 'یا اس کے ساتھ جاری رکھیں';

  @override
  String get authSocialGoogle => 'گوگل';

  @override
  String get authSocialPhone => 'فون';

  @override
  String get authSocialApple => 'ایپل';

  @override
  String get authNoAccountPrompt => 'اکاؤنٹ نہیں ہے؟ ';

  @override
  String get authHaveAccountPrompt => 'پہلے سے اکاؤنٹ موجود ہے؟ ';

  @override
  String get authContinueAsDemo => 'بطور ڈیمو جاری رکھیں';

  @override
  String get authGoogleSignInUnavailable =>
      'گوگل سائن ان دستیاب نہیں ہے — کنفیگریشن غائب ہے۔';

  @override
  String get authGoogleSignInFailed =>
      'گوگل سائن ان ناکام ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get authAppleSignInFailed =>
      'ایپل سائن ان ناکام ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get babyDetailsPhotoPickerError =>
      'تصویر چننے والا آلہ نہیں کھولا جا سکا';

  @override
  String get babyDetailsSelectDobError =>
      'براہ کرم اپنے بچے کی تاریخ پیدائش منتخب کریں';

  @override
  String get babyDetailsSelectGenderError =>
      'براہ کرم اپنے بچے کی جنس منتخب کریں';

  @override
  String get babyDetailsDefaultBabyName => 'آپ کا بچہ';

  @override
  String get babyDetailsSaveError =>
      'محفوظ نہیں ہو سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get babyDetailsAppBarTitle => 'اپنے بچے کے بارے میں بتائیں';

  @override
  String get babyDetailsAppBarSubtitle =>
      'آئیے آپ کے ننھے منے کے سفر کو مزید ذاتی بنائیں';

  @override
  String get babyDetailsNameLabel => 'بچے کا نام (اختیاری)';

  @override
  String get babyDetailsNameHint => 'میلا';

  @override
  String get babyDetailsBirthDateLabel => 'تاریخ پیدائش';

  @override
  String get babyDetailsSelectDatePlaceholder => 'تاریخ منتخب کریں';

  @override
  String get babyDetailsGenderLabel => 'جنس';

  @override
  String get babyDetailsGenderBoy => 'بیٹا';

  @override
  String get babyDetailsGenderGirl => 'بیٹی';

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
  String get babyDetailsDimensionsLabel => 'پیمائش';

  @override
  String get babyDetailsOptionalTag => '(اختیاری)';

  @override
  String get babyDetailsHeightLabel => 'قد';

  @override
  String get babyDetailsWeightLabel => 'وزن';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'سر کا گھیراؤ';

  @override
  String get babyDetailsUnitCm => 'سینٹی میٹر';

  @override
  String get babyDetailsUnitKg => 'کلوگرام';

  @override
  String get babyDetailsUnitLbs => 'پاؤنڈ';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'تمام تفصیلات محفوظ کریں';

  @override
  String get babyDetailsSkipButton => 'فی الحال چھوڑ دیں';

  @override
  String get languageChooseYourLanguageTitle => 'اپنی زبان منتخب کریں';

  @override
  String get languageChangeAnytimeInSettings =>
      'آپ اسے سیٹنگز میں جب چاہیں تبدیل کر سکتے ہیں۔';

  @override
  String get languageSearchHint => 'زبانیں تلاش کریں';

  @override
  String get languageNoLanguagesFound => 'کوئی زبان نہیں ملی';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'مختلف مطلوبہ الفاظ کے ساتھ تلاش کرنے کی کوشش کریں';

  @override
  String get languageRecommendedSectionTitle => 'تجویز کردہ';

  @override
  String get languageIndianLanguagesSectionTitle => 'ہندوستانی زبانیں';

  @override
  String languageCountLanguages(int count) {
    return '$count زبانیں';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'ملکی زبانیں';

  @override
  String languageCountCountries(int count) {
    return '$count ممالک';
  }

  @override
  String get languageShowLess => 'کم دکھائیں';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count مزید زبانیں';
  }

  @override
  String get languageIndianLanguagesLabel => 'ہندوستانی زبانیں';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count مزید ممالک';
  }

  @override
  String get languageCountryLanguagesLabel => 'ملکی زبانیں';

  @override
  String get languageContinueButton => 'جاری رکھیں';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'مزید ہندوستانی زبانیں';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'مزید ہندوستانی زبانیں جلد دستیاب ہوں گی!';

  @override
  String get languageMoreCountriesDialogTitle => 'مزید ممالک';

  @override
  String get languageMoreCountriesDialogBody => 'مزید ممالک جلد دستیاب ہوں گے!';

  @override
  String get languageOkButton => 'ٹھیک ہے';

  @override
  String get adminTabDashboard => 'ڈیش بورڈ';

  @override
  String get adminTabUsers => 'صارفین';

  @override
  String get adminTabMessages => 'پیغامات';

  @override
  String get adminTabPrompts => 'پرامپٹس';

  @override
  String get adminTabSamples => 'نمونے';

  @override
  String get adminTabTools => 'آلات';

  @override
  String get adminPanelTitle => 'ایڈمن پینل';

  @override
  String get adminNoAccessTitle => 'رسائی نہیں ہے';

  @override
  String get adminAccessRequiredBody => 'ایڈمن رسائی درکار ہے';

  @override
  String get adminStatTotalUsers => 'کل صارفین';

  @override
  String get adminStatActiveUsers => 'فعال صارفین';

  @override
  String get adminStatMessages => 'پیغامات';

  @override
  String get adminStatCryAnalyses => 'رونے کا تجزیہ';

  @override
  String get adminStatPrompts => 'پرامپٹس';

  @override
  String get adminStatCrySamples => 'رونے کے نمونے';

  @override
  String get adminDashboardHeading => 'ايڊمن ڊيش بورڊ';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby پلیٹ فارم کا جائزہ';

  @override
  String get adminPlatformStatsHeading => 'پلیٹ فارم کے اعداد و شمار';

  @override
  String get adminSearchUsersHint => 'صارفین تلاش کریں…';

  @override
  String get adminFilterAll => 'سب';

  @override
  String get adminFilterAdmins => 'ایڈمنز';

  @override
  String get adminFilterUsers => 'صارفین';

  @override
  String get adminFilterBanned => 'پابندی شدہ';

  @override
  String get adminNoUsersFound => 'کوئی صارف نہیں ملا';

  @override
  String adminErrorWithMessage(String message) {
    return 'خرابی: $message';
  }

  @override
  String get adminDeleteUserTitle => 'صارف کو حذف کریں';

  @override
  String adminDeleteUserBody(String name) {
    return '$name کو حذف کریں؟ اس عمل کو واپس نہیں کیا جا سکتا۔';
  }

  @override
  String get adminCancelButton => 'منسوخ کریں';

  @override
  String get adminDeleteButton => 'حذف کریں';

  @override
  String get adminUnknownLabel => 'نامعلوم';

  @override
  String get adminBadgeAdmin => 'ایڈمن';

  @override
  String get adminBadgeBanned => 'پابندی عائد';

  @override
  String get adminMakeAdminAction => 'ایڈمن بنائیں';

  @override
  String get adminRemoveAdminAction => 'ایڈمن ہٹائیں';

  @override
  String get adminUnbanUserAction => 'پابندی ختم کریں';

  @override
  String get adminBanUserAction => 'پابندی عائد کریں';

  @override
  String adminSelectedCount(int count) {
    return '$count منتخب';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count پیغامات';
  }

  @override
  String get adminSelectAction => 'منتخب کریں';

  @override
  String get adminNoMessages => 'کوئی پیغام نہیں';

  @override
  String get adminDeleteMessageTitle => 'پیغام حذف کریں';

  @override
  String get adminDeleteMessageBody =>
      'کیا آپ اس پیغام کو حذف کرنا چاہتے ہیں؟ اسے واپس نہیں کیا جا سکتا۔';

  @override
  String get adminDeleteMessagesTitle => 'پیغامات حذف کریں';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'کیا آپ $count پیغامات حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'صارف';

  @override
  String adminPromptsCount(int count) {
    return '$count پرامپٹس';
  }

  @override
  String get adminNewButton => 'نیا';

  @override
  String get adminNoPrompts => 'کوئی پرامپٹ نہیں';

  @override
  String get adminEditPromptTitle => 'پرامپٹ میں ترمیم کریں';

  @override
  String get adminNewPromptTitle => 'نیا پرامپٹ';

  @override
  String get adminNameFieldLabel => 'نام';

  @override
  String get adminContentFieldLabel => 'مشمول';

  @override
  String get adminSaveButton => 'محفوظ کریں';

  @override
  String get adminDeletePromptTitle => 'پرامپٹ حذف کریں';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" کو حذف کریں؟';
  }

  @override
  String get adminThisPromptFallback => 'یہ پرامپٹ';

  @override
  String get adminUntitledLabel => 'بغیر عنوان';

  @override
  String get adminBadgeActive => 'فعال';

  @override
  String adminSamplesCount(int count) {
    return '$count نمونے';
  }

  @override
  String get adminNoCrySamples => 'رونے کا کوئی نمونہ نہیں';

  @override
  String get adminEditSampleTitle => 'نمونہ میں ترمیم کریں';

  @override
  String get adminNewCrySampleTitle => 'رونے کا نیا نمونہ';

  @override
  String get adminLabelFieldHint => 'لیبل (مثلاً بھوک)';

  @override
  String get adminAudioUrlFieldLabel => 'آڈیو یو آر ایل';

  @override
  String get adminNotesFieldLabel => 'نوٹس';

  @override
  String get adminDeleteSampleTitle => 'نمونہ حذف کریں';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" کو حذف کریں؟';
  }

  @override
  String get adminThisSampleFallback => 'یہ نمونہ';

  @override
  String get adminToggleToolVisibilityBody =>
      'تمام صارفین کے لیے ٹول کی مرئیت تبدیل کریں';

  @override
  String get adminHiddenToolsSaved => 'پوشیدہ ٹولز محفوظ ہو گئے';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'پوشیدہ ٹولز محفوظ کرنے میں ناکامی: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'رونے کی وجہ کا تجزیہ کار';

  @override
  String get adminDefaultToolSleepTracker => 'نیند کا ٹریکر';

  @override
  String get adminDefaultToolDailyTracker => 'روزانہ کا ٹریکر';

  @override
  String get adminDefaultToolVaccination => 'ویکسینیشن';

  @override
  String get adminDefaultToolReminders => 'یاد دہانیاں';

  @override
  String get adminDefaultToolMemories => 'یادیں';

  @override
  String get adminDefaultToolCommunity => 'ڪميونٽي';

  @override
  String get adminDefaultToolSoothingSounds => 'ترغیبی آوازیں';

  @override
  String get adminDefaultToolTipsAdvice => 'تجاویز اور مشورے';

  @override
  String get adminDefaultToolWaterTracker => 'پانی کا ٹریکر';

  @override
  String get notificationsScreenTitle => 'اطلاعات';

  @override
  String get notificationsTimeJustNow => 'ابھی ابھی';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes منٹ پہلے';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours گھنٹے پہلے';
  }

  @override
  String get notificationsTimeYesterday => 'کل';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days دن پہلے';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks ہفتے پہلے';
  }

  @override
  String get notificationsEmptyTitle => 'ابھی تک کوئی اطلاع نہیں';

  @override
  String get notificationsEmptyBody =>
      'آپ سب اپ ٹو ڈیٹ ہیں! ہم آپ کو یاد دہانیوں، سنگ میلوں اور مفید تجاویز کے بارے میں مطلع کریں گے۔';

  @override
  String get notificationsSetReminderButton => 'یاد دہانی سیٹ کریں';

  @override
  String get notificationsErrorTitle => 'اطلاعات لوڈ نہیں ہو سکیں';

  @override
  String get notificationsErrorBody =>
      'اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get notificationsTryAgainButton => 'دوبارہ کوشش کریں';

  @override
  String get communityScreenTitle => 'کمیونٹی';

  @override
  String get communityCategoryZeroToThreeMonths => '0 تا 3 ماہ';

  @override
  String get communityCategoryThreeToSixMonths => '3 تا 6 ماہ';

  @override
  String get communityCategorySixToTwelveMonths => '6 تا 12 ماہ';

  @override
  String get communityCategorySleep => 'نیند';

  @override
  String get communityLoadError => 'کمیونٹی لوڈ نہیں ہو سکی';

  @override
  String get communityComposerHint => 'کچھ لکھیں...';

  @override
  String get communityPostFailed => 'پوسٹ نہیں ہو سکا — دوبارہ کوشش کریں';

  @override
  String get communityHideReplies => 'جوابات چھپائیں';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مزید $count جوابات دیکھیں',
      one: 'مزید 1 جواب دیکھیں',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'والدین';

  @override
  String get communityMenuDelete => 'پوسٹ حذف کریں';

  @override
  String get communityMenuReport => 'پوسٹ کی رپورٹ کریں';

  @override
  String get communityMenuBlock => 'اس صارف کو بلاک کریں';

  @override
  String get communityDeleteConfirmTitle => 'کیا یہ پوسٹ حذف کرنی ہے؟';

  @override
  String get communityReportedToast =>
      'رپورٹ کرنے کا شکریہ۔ ہم اس پوسٹ کا جائزہ لیں گے۔';

  @override
  String get communityBlockedToast =>
      'اب آپ کو اس صارف کی پوسٹس نظر نہیں آئیں گی۔';

  @override
  String get communityRulesTitle => 'کمیونٹی کے اصول';

  @override
  String get communityRulesBody =>
      'یہ والدین کے لیے ایک مہربان اور مددگار جگہ ہے۔ پوسٹ کر کے آپ اتفاق کرتے ہیں کہ آپ توہین آمیز، نفرت انگیز، جنسی یا ہراساں کرنے والا مواد یا اسپام شیئر نہیں کریں گے۔ ان اصولوں کو توڑنے والی پوسٹس ہٹا دی جاتی ہیں، اور اصول توڑنے والے کسی کو بھی آپ رپورٹ یا بلاک کر سکتے ہیں۔';

  @override
  String get communityRulesAgree => 'میں متفق ہوں';

  @override
  String get communityPostRejected =>
      'آپ کی پوسٹ میں ایسی زبان ہے جس کی یہاں اجازت نہیں۔ براہ کرم اس میں ترمیم کر کے دوبارہ کوشش کریں۔';

  @override
  String get communityRetryButton => 'دوبارہ کوشش کریں';

  @override
  String get communityEmptyState =>
      'یہاں ابھی کوئی پوسٹ نہیں ہے۔ سب سے پہلے ہیلو کہیں!';

  @override
  String get searchScreenHint => 'ٹولز، تجاویز اور اسکرینز تلاش کریں...';

  @override
  String get searchEmptyStateTitle => 'آپ کیا تلاش کر رہے ہیں؟';

  @override
  String get searchEmptyStateSubtitle =>
      'ٹولز، اسکرینز اور مفید تجاویز ایک ہی جگہ تلاش کریں۔';

  @override
  String get searchSuggestionSleep => 'نیند';

  @override
  String get searchSuggestionFeed => 'خوراک';

  @override
  String get searchSuggestionCry => 'رونا';

  @override
  String get searchSuggestionVaccine => 'ویکسین';

  @override
  String get searchSuggestionSounds => 'آوازیں';

  @override
  String get searchSuggestionTips => 'تجاویز';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" کے لیے کوئی نتیجہ نہیں ملا';
  }

  @override
  String get searchNoResultsHint =>
      'مختلف الفاظ آزما کر دیکھیں یا تمام ٹولز دیکھیں۔';

  @override
  String get searchBrowseAllToolsButton => 'تمام ٹولز دیکھیں';

  @override
  String get searchItemCryAnalyzerTitle => 'رونے کی وجہ کا تجزیہ';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'پتا لگائیں کہ آپ کے بچے کے رونے کا کیا مطلب ہے';

  @override
  String get searchItemSleepTrackerTitle => 'نیند کا ٹریکر';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'نیند کے ہر سیشن کو ریکارڈ اور مانیٹر کریں';

  @override
  String get searchItemSleepAnalysisTitle => 'نیند کا تجزیہ';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'آپ کے نیند کے ڈیٹا سے حاصل کردہ چارٹس اور معلومات';

  @override
  String get searchItemSleepPredictionTitle => 'نیند کی پیشگوئی';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'اے آئی کی مدد سے اگلے سونے کے وقت کی پیشگوئی';

  @override
  String get searchItemFeedTrackerTitle => 'خوراک کا ٹریکر';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'بوتل سے دودھ پلانے، ٹھوس غذا اور پانی کا ریکارڈ رکھیں';

  @override
  String get searchItemBreastfeedingTitle => 'ماں کا دودھ پلانا';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'ماں کا دودھ پلانے کے سیشنز کا وقت نوٹ کریں اور ریکارڈ رکھیں';

  @override
  String get searchItemWaterTrackerTitle => 'پانی کا ٹریکر';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'روزانہ پانی اور ہائیڈریشن کی نگرانی کریں';

  @override
  String get searchItemVaccinationTitle => 'ویکسینیشن';

  @override
  String get searchItemVaccinationSubtitle =>
      'بچاؤ کے ٹیکوں کا شیڈول اور ٹریکنگ';

  @override
  String get searchItemDietChartTitle => 'خوراک کا چارٹ';

  @override
  String get searchItemDietChartSubtitle =>
      'عمر کے لحاظ سے مناسب غذاؤں کا تعارف';

  @override
  String get searchItemMemoriesTitle => 'یادیں';

  @override
  String get searchItemMemoriesSubtitle =>
      'اہم سنگ میل اور پیارے لمحات محفوظ کریں';

  @override
  String get searchItemSoundsTitle => 'آوازیں';

  @override
  String get searchItemSoundsSubtitle => 'آپ کے بچے کے لیے وائٹ شور اور لوری';

  @override
  String get searchItemTipsHelpTitle => 'تجاویز اور مدد';

  @override
  String get searchItemTipsHelpSubtitle =>
      'عمر کے حساب سے سائنسی والدین کی تجاویز';

  @override
  String get searchItemMythBustersTitle => 'خرافات کا خاتمہ';

  @override
  String get searchItemMythBustersSubtitle =>
      'بچے کی دیکھ بھال سے متعلق عام غلط فہمیوں کا ازالہ';

  @override
  String get searchItemHelpfulVideosTitle => 'فائدہ مند ویڈیوز';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'کھانا کھلانے، سونے اور دیگر موضوعات پر منتخب ویڈیوز';

  @override
  String get searchItemReassuranceTitle => 'تسلی بخش باتیں';

  @override
  String get searchItemReassuranceSubtitle =>
      'پہلی بار والدین بننے والوں کے لیے نرم یاد دہانیاں';

  @override
  String get searchItemCommunityTitle => 'کمیونٹی';

  @override
  String get searchItemCommunitySubtitle =>
      'دیگر والدین سے جڑیں اور تجربات شیئر کریں';

  @override
  String get searchItemRemindersTitle => 'یاد دہانیاں';

  @override
  String get searchItemRemindersSubtitle =>
      'کھانے اور دوائیوں کے لیے حسب ضرورت الرٹس سیٹ کریں';

  @override
  String get searchItemHealthRecordsTitle => 'صحت کا ریکارڈ';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'آپ کے بچے کا محفوظ ڈیجیٹل ہیلتھ ریکارڈ';

  @override
  String get searchItemMilestonesTitle => 'سنگ میل';

  @override
  String get searchItemMilestonesSubtitle =>
      'ہر چھوٹے قدم کا جشن منائیں (پہلی مسکراہٹ، بیٹھنا، رینگنا…)';

  @override
  String get searchItemProfileTitle => 'پروفائيل';

  @override
  String get searchItemProfileSubtitle =>
      'اپنی اکاؤنٹ کی سیٹنگز دیکھیں اور اپ ڈیٹ کریں';

  @override
  String get searchItemNotificationsTitle => 'نوٹیفیکیشنز';

  @override
  String get searchItemNotificationsSubtitle =>
      'اپنی تمام حالیہ ایپ نوٹیفیکیشنز دیکھیں';

  @override
  String get ehrCategoryAll => 'سبھی';

  @override
  String get ehrCategoryDoctorVisit => 'ڈاکتر کا دورہ';

  @override
  String get ehrCategoryPrescription => 'نسخہ';

  @override
  String get ehrCategoryAllergy => 'الرجی';

  @override
  String get ehrCategoryLabResults => 'لیب کے نتائج';

  @override
  String get ehrScreenTitle => 'صحت کا ریکارڈ';

  @override
  String get ehrScreenSubtitle =>
      'اپنی صحت کی معلومات کا انتظام کریں اور محفوظ طریقے سے رسائی حاصل کریں';

  @override
  String get ehrAddButton => 'شامل کریں';

  @override
  String get ehrDataProtectedBanner => 'آپ کا ڈیٹا محفوظ اور انکرپٹڈ ہے';

  @override
  String get ehrPrivacyFooterTitle => 'آپ کی رازداری، ہماری ترجیح';

  @override
  String get ehrPrivacyFooterBody =>
      'ہم آپ کی صحت کی معلومات کو نجی اور محفوظ رکھنے کے لیے انڈسٹری کے معیار کی انکرپشن استعمال کرتے ہیں۔';

  @override
  String get ehrDeleteRecordTitle => 'ریکارڈ حذف کریں؟';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" کو ہٹا دیں؟ اسے واپس نہیں کیا جا سکتا۔';
  }

  @override
  String get ehrDeleteButton => 'حذف کریں';

  @override
  String get ehrAttachmentFallback => 'منسلکہ';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'کوئی مطابقت رکھنے والا ریکارڈ نہیں';

  @override
  String get ehrNoRecordsYetTitle => 'ابھی تک صحت کا کوئی ریکارڈ نہیں ہے';

  @override
  String get ehrTryDifferentFilterBody =>
      'کوئی دوسرا کیٹیگری فلٹر منتخب کرنے کی کوشش کریں۔';

  @override
  String get ehrEmptyStateBody =>
      'ڈاکٹر کے دورے، نسخے، الرجی، اور لیب کے نتائج شامل کریں تاکہ اگلے دورے پر وہ آسانی سے دستیاب ہوں۔';

  @override
  String get ehrAddFirstRecordButton => 'اپنا پہلا ریکارڈ شامل کریں';

  @override
  String get ehrGalleryPermissionError =>
      'گیلری نہیں کھل سکی — براہ کرم فوٹو کی اجازت چیک کریں';

  @override
  String get ehrFileTooLargeError =>
      'فائل بہت بڑی ہے — زیادہ سے زیادہ 5 ایم بی';

  @override
  String get ehrPickDocumentError => 'دستاویز منتخب نہیں کی جا سکی';

  @override
  String get ehrTitleRequiredError => 'براہ کرم عنوان شامل کریں';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'براہ کرم $category کے لیے کوئی دستاویز یا تصویر منسلک کریں';
  }

  @override
  String get ehrNewRecordTitle => 'نیا صحت کا ریکارڈ';

  @override
  String get ehrEditRecordTitle => 'ریکارد میں ترمیم کریں';

  @override
  String get ehrTitleFieldLabel => 'عنوان';

  @override
  String get ehrTitleFieldHint => 'مثلاً بچوں کے ڈاکٹر کا معائنہ';

  @override
  String get ehrCategoryFieldLabel => 'زمرہ';

  @override
  String get ehrDateFieldLabel => 'تاریخ';

  @override
  String get ehrDetailsFieldLabel => 'تفصیلات';

  @override
  String get ehrDetailsFieldHint => 'نوٹس، خوراک، ڈاکٹر کا نام، وغیرہ۔';

  @override
  String get ehrAttachmentRequiredLabel => 'فائل شامل ڪريو (لازمي)';

  @override
  String get ehrAttachmentOptionalLabel => 'منسلکہ (اختیاری)';

  @override
  String get ehrAttachedFileFallback => 'منسلک فائل';

  @override
  String get ehrPhotoButton => 'تصویر';

  @override
  String get ehrDocumentButton => 'دستاویز';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'بچے کے رونے کی آواز ریکارڈ کریں اور سیکنڈوں میں AI سے چلنے والی معلومات حاصل کریں۔';

  @override
  String get cryAnalyzerConsentTitle => 'AI سے چلنے والا رونے کا تجزیہ';

  @override
  String get cryAnalyzerConsentBody =>
      'ہم آڈیو کا ایک مختصر کلپ ریکارڈ کرتے ہیں اور اسے ہمارے محفوظ سرور پر بھیجتے ہیں، جو رونے کا تجزیہ کرنے کے لیے OpenAI کا استعمال کرتا ہے۔\n\n• آڈیو کو صرف میموری میں پراسیس کیا جاتا ہے اور کبھی محفوظ نہیں کیا جاتا\n• صرف نتیجہ (مثلاً \"بھوکا\") آپ کی ہسٹری میں محفوظ رہتا ہے\n• آپ جب چاہیں ہسٹری کی انٹریز کو ڈیلیٹ کر سکتے ہیں';

  @override
  String get cryAnalyzerConsentCancelButton => 'منسوخ کریں';

  @override
  String get cryAnalyzerConsentContinueButton => 'جاری رکھیں';

  @override
  String get cryAnalyzerFeedLoggedConfirmation =>
      'دودھ پلانے کا اندراج ہو گیا ✓';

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
  String get cryStepsHungry1 =>
      'دودھ پلائیں — ماں کا دودھ یا بوتل، جو آپ کا بچہ عام طور پر لیتا ہے۔';

  @override
  String get cryStepsHungry2 =>
      'بھوک کی علامات دیکھیں، جیسے منہ سے تلاش کرنا یا ہاتھ چوسنا۔';

  @override
  String get cryStepsHungry3 =>
      'دودھ پلانے کے دوران اور بعد میں بچے کو ڈکار دلائیں۔';

  @override
  String get cryStepsSleepy1 => 'روشنی مدھم کریں اور کمرہ پرسکون رکھیں۔';

  @override
  String get cryStepsSleepy2 => 'بچے کو قریب پکڑ کر آہستہ آہستہ جھلائیں۔';

  @override
  String get cryStepsSleepy3 =>
      'بچہ غنودگی میں مگر ابھی جاگ رہا ہو تو اسے پیٹھ کے بل لٹائیں۔';

  @override
  String get cryStepsPain1 => 'ڈائپر دیکھیں اور گیلا یا گندا ہو تو بدلیں۔';

  @override
  String get cryStepsPain2 =>
      'ڈکار کے لیے بچے کو سیدھا پکڑیں، یا پیٹ کو نرمی سے سہلائیں۔';

  @override
  String get cryStepsPain3 =>
      'خیال رکھیں کہ بہت گرمی یا سردی نہ لگے اور کپڑے تنگ نہ ہوں۔';

  @override
  String get cryStepsAttention1 => 'بچے کو اٹھا کر قریب رکھیں۔';

  @override
  String get cryStepsAttention2 =>
      'آہستہ بات کریں یا گائیں اور پیار سے آنکھوں میں دیکھیں۔';

  @override
  String get cryStepsAttention3 =>
      'اگر اردگرد ہجوم یا شور ہو تو پرسکون کمرے میں جائیں۔';

  @override
  String get cryStepsUncertain1 => 'بچے کو قریب پکڑ کر نرمی سے بہلائیں۔';

  @override
  String get cryStepsUncertain2 =>
      'بنیادی باتیں دیکھیں: ڈائپر، آخری فیڈ اور درجۂ حرارت۔';

  @override
  String get cryStepsUncertain3 =>
      'اگر رونا آپ کے بچے کے لیے غیر معمولی لگے تو ماہرِ اطفال کو فون کریں۔';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'مائیکروفون تک رسائی بند ہے۔ رونے کی آواز ریکارڈ کرنے کے لیے اسے سیٹنگز میں آن کریں۔';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'مائيڪرو فون جي پرميشن گهربل آهي.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'ریکارڈنگ شروع نہیں ہو سکی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'یہ بہت مختصر تھا۔ کم از کم چند سیکنڈ تک رونے کی آواز ریکارڈ کریں۔';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'رونے کی آواز سنائی نہیں دی — اپنے بچے کے قریب جائیں اور دوبارہ کوشش کریں۔';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'رونے کی آواز کا تجزیہ کرنے میں کوئی خرابی پیش آ گئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get cryAnalyzerGenericError =>
      'کچھ غلط ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔';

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
  String get cryAnalyzerAnalyzingEllipsis => 'تجزیہ کیا جا رہا ہے…';

  @override
  String get cryAnalyzerTapToRecord => 'ریکارڈ کرنے کے لیے ٹیپ کریں';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed سیکنڈ / $max سیکنڈ';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'ہم آپ کے بچے کو بہتر طور پر سمجھنے میں آپ کی مدد کے لیے یہاں موجود ہیں۔';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'پرائیویٹ';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'آپ کا ڈیٹا محفوظ اور نجی رہتا ہے';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'قابل بھروسہ';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'والدین کا پسندیدہ اور استعمال شدہ';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'آج کے لیے $count تجزیے باقی ہیں';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'حالیہ تجزیے';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% یقین';
  }

  @override
  String get cryAnalyzerResultHmm => 'ہمم…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'بہترین اندازہ $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'بچہ لگتا ہے $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'رونے کی آواز اتنی واضح نہیں تھی کہ یقین سے کہا جا سکے — اسے ابتدائی نکتہ سمجھیں اور اپنے جبلت پر بھروسہ کریں۔';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'یہ بھی ہو سکتا ہے: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'اگر یہ رونا جاری رہتا ہے یا آپ کو اپنے بچے کے لیے غیرمعمولی لگتا ہے، تو اپنے جبلت پر بھروسہ کریں اور اپنے پیڈیاٹریشن سے رابطہ کریں۔';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'اب کیا کریں';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'اس کے بعد کی خوراک درج کریں';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'ٹریکر میں نیند شروع کریں';

  @override
  String get cryAnalyzerFeedbackThanks => 'فیڈ بیک کا شکریہ!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'کیا یہ درست تھا؟';

  @override
  String get cryAnalyzerListenAgainButton => 'دوبارہ سنیں';

  @override
  String get cryAnalyzerDoneButton => 'ہو گیا';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'یہ رہنمائی ہے، طبی تشخیص نہیں۔  ·  آج $count باقی ہیں';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => 'یہ رہنمائی ہے، طبی تشخیص نہیں۔';

  @override
  String get cryAnalyzerTryAgainButton => 'دوبارہ کوشش کریں';

  @override
  String get cryAnalyzerOpenSettingsButton => 'سیٹنگز کھولیں';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'ابھی ابھی';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes منٹ پہلے';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours گھنٹے پہلے';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days دن پہلے';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'آخری بار کھلایا گیا:';

  @override
  String get memoriesScreenTitle => 'یادیں';

  @override
  String get memoriesScreenSubtitle => 'ہر چھوٹے لمحے کو سنبھال کر رکھیں ⭐';

  @override
  String get memoriesAddMemoryButton => 'یادگار شامل کریں';

  @override
  String get memoriesDeleteConfirmTitle => 'یادگار حذف کریں؟';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" کو ہٹا دیں؟ اسے واپس نہیں کیا جا سکتا۔';
  }

  @override
  String get memoriesCancelButton => 'منسوخ کریں';

  @override
  String get memoriesDeleteButton => 'حذف کریں';

  @override
  String get memoriesDeletedToast => 'یادگار حذف کر دی گئی';

  @override
  String get memoriesDeleteFailedToast => 'یادگار حذف کرنے میں ناکامی';

  @override
  String get memoriesSavedToast => 'یادگار کامیابی سے محفوظ ہو گئی!';

  @override
  String get memoriesSaveFailedToast =>
      'محفوظ نہیں ہو سکا — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں';

  @override
  String get memoriesRetryButton => 'دوبارہ کوشش کریں';

  @override
  String get memoriesNoMemoriesYet =>
      'ابھی تک کوئی یادگار محفوظ نہیں کی گئی۔ شروع کرنے کے لیے نیچے ٹیپ کریں!';

  @override
  String get memoriesGalleryPermissionError =>
      'گیلری نہیں کھل سکی — فوٹو کی اجازت چیک کریں';

  @override
  String get memoriesTakePhoto => 'تصویر لیں';

  @override
  String get memoriesChooseFromGallery => 'گیلری سے منتخب کریں';

  @override
  String get memoriesCameraError =>
      'کیمرہ نہیں کھل سکا۔ آپ گیلری سے تصویر منتخب کر سکتے ہیں۔';

  @override
  String get memoriesTitleRequiredError =>
      'براہ کرم اس یادگار کے لیے ایک عنوان درج کریں';

  @override
  String get memoriesAddNewMemoryTitle => 'نئی یادگار شامل کریں';

  @override
  String get memoriesTapToAddPhoto => 'تصویر شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'تصاویر آپ کے اکاؤنٹ میں محفوظ طریقے سے رکھی جاتی ہیں اور صرف آپ کو نظر آتی ہیں۔ حساس معلومات والی تصاویر سے پرہیز کریں۔';

  @override
  String get memoriesTitleFieldLabel => 'عنوان *';

  @override
  String get memoriesTitleFieldHint =>
      'مثال کے طور پر: پہلی مسکان، پہلے قدم...';

  @override
  String get memoriesNoteFieldLabel => 'نوٹ (اختیاری)';

  @override
  String get memoriesNoteFieldHint => 'اس خاص لمحے کی وضاحت کریں...';

  @override
  String get memoriesSaveMemoryButton => 'یادگار محفوظ کریں';

  @override
  String get memoriesEmptyTitle => 'اپنی پہلی یادگار شامل کریں';

  @override
  String get memoriesEmptyBody =>
      'تصویر یا ویڈیو شامل کرنے کے لیے\nاوپر دیے گئے + بٹن پر ٹیپ کریں۔';

  @override
  String get memoriesFeaturePrivateTitle => 'نجی اور محفوظ';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'صرف آپ اپنی یادگاریں دیکھ سکتے ہیں۔';

  @override
  String get memoriesFeatureBackupTitle => 'آٹو بیک اپ';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'آپ کی یادگاریں ہمارے پاس محفوظ ہیں۔';

  @override
  String get memoriesFeatureTimelineTitle => 'لمحات کی ٹائم لائن';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'اپنے بچے کو دن بہ دن بڑھتے ہوئے دیکھیں۔';

  @override
  String get memoriesSafeFooterTitle => 'آپ کی یادگاریں محفوظ ہیں';

  @override
  String get memoriesSafeFooterBody =>
      'ہم آپ کی یادگاروں کو نجی اور محفوظ رکھتے ہیں۔';

  @override
  String get userProfileUpdatedSuccess => 'پروفائل کامیابی سے اپ ڈیٹ ہو گئی!';

  @override
  String get userProfileEditTitle => 'پروفائيل ايڊٽ ڪريو';

  @override
  String get userProfileTapToChangePhoto => 'تصویر تبدیل کرنے کے لیے ٹیپ کریں';

  @override
  String get userProfileDisplayNameLabel => 'ظاہر ہونے والا نام';

  @override
  String get userProfileYourNameHint => 'آپ کا نام';

  @override
  String get userProfileEmailLabel => 'ای میل';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'تبدیلیاں محفوظ کریں';

  @override
  String get userProfileEmptyNameError =>
      'ظاہر ہونے والا نام خالی نہیں ہو سکتا';

  @override
  String get userProfileSaveFailedError =>
      'پروفائل محفوظ کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get profileSetUpBabyDetailsFirst => 'پہلے بچے کی تفصیلات درج کریں';

  @override
  String get profilePhotoUpdated => 'تصویر اپ ڈیٹ ہو گئی ہے';

  @override
  String get profilePhotoUpdateFailed => 'تصویر اپ ڈیٹ نہیں ہو سکی';

  @override
  String get profileMetricWeight => 'وزن';

  @override
  String get profileMetricHeight => 'قد';

  @override
  String get profileMetricHeadCircumference => 'سر کا گھیر';

  @override
  String get profileWeightHint => 'مثال کے طور پر 5.2';

  @override
  String get profileHeightHint => 'مثال کے طور پر 62.0';

  @override
  String get profileHeadHint => 'مثال کے طور پر 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric اپ ڈیٹ کریں';
  }

  @override
  String get profileSignOutTitle => 'سائن آؤٹ';

  @override
  String get profileSignOutConfirmBody => 'کیا آپ کو یقین ہے؟';

  @override
  String get profileSignOutButton => 'سائن آؤٹ';

  @override
  String get profileWeightLabel => 'وزن';

  @override
  String get profileHeightLabel => 'قد';

  @override
  String get profileHeadCircLabel => 'سر کا گھیر';

  @override
  String get profileEditBabyDetails => 'بچے کی تفصیلات میں ترمیم کریں';

  @override
  String get profileEditBabyDetailsSubtitle => 'نام، سالگرہ، پیمائش';

  @override
  String get profileNotifications => 'اطلاعات';

  @override
  String get profileNotificationsSubtitle => 'الرٹس اور آوازیں';

  @override
  String get profileLanguage => 'زبان';

  @override
  String get profileLanguageSubtitle => 'English (US)';

  @override
  String get profileSettings => 'ترتیبات';

  @override
  String get profileSettingsSubtitle => 'عمومی ترجیحات';

  @override
  String get addReminderScreenTitle => 'یاد دہانی شامل کریں';

  @override
  String get addReminderScreenSubtitle => 'آپ کیا شامل کرنا چاہتے ہیں؟';

  @override
  String get addReminderCategoryMedicineTitle => 'دوا';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'دوا کی یاد دہانیاں سیٹ کریں';

  @override
  String get addReminderCategoryFeedTitle => 'دودھ پلانا';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'دودھ پلانے کی یاد دہانیاں سیٹ کریں';

  @override
  String get addReminderCategorySleepTitle => 'نیند';

  @override
  String get addReminderCategorySleepSubtitle =>
      'سونے کے وقت کی یاد دہانیاں سیٹ کریں';

  @override
  String get addReminderCategoryDoctorTitle => 'ڈاکٹر کی ملاقات';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'ڈاکٹر کے پاس جانے کی یاد دہانیاں سیٹ کریں';

  @override
  String get addReminderCategoryCustomTitle => 'حسب ضرورت';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'ایک حسب ضرورت یاد دہانی بنائیں';

  @override
  String get addReminderCategoryCustomDialogTitle => 'حسب ضرورت یاد دہانی';

  @override
  String get addReminderDialogTitle => 'یاد دہانی شامل کریں';

  @override
  String get addReminderScheduleTitleLabel => 'شیڈول کا عنوان';

  @override
  String get addReminderTitleRequiredError => 'عنوان لازمی ہے';

  @override
  String get addReminderDateLabel => 'تاریخ';

  @override
  String get addReminderTimeLabel => 'وقت';

  @override
  String get addReminderCustomNoteLabel => 'حصص نوٹ (اختیاری)';

  @override
  String get addReminderCustomNoteHint => 'کھانے کے بعد دوا دیں';

  @override
  String get addReminderRepeatLabel => 'دہرائیں';

  @override
  String get addReminderRepeatScheduleLabel => 'دہرانے کا شیڈول';

  @override
  String get addReminderRepeatTypeLabel => 'دہرانے کی قسم';

  @override
  String get addReminderRepeatNever => 'کبھی نہیں';

  @override
  String get addReminderRepeatDaily => 'روزانہ';

  @override
  String get addReminderRepeatWeekly => 'ہفتہ وار';

  @override
  String get addReminderRepeatMonthly => 'ماہانہ';

  @override
  String get addReminderSaveButton => 'یاد دہانی محفوظ کریں';

  @override
  String get addReminderPastTimeError =>
      'وہ وقت گزر چکا ہے — مستقبل کا کوئی وقت منتخب کریں';

  @override
  String get addReminderSavedMessage => 'یاد دہانی محفوظ ہو گئی';

  @override
  String get addReminderSaveFailedError =>
      'یاد دہانی محفوظ نہیں ہو سکی — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get settingsScreenTitle => 'ترتیبات';

  @override
  String get settingsAppBarSubtitle => 'لے آؤٹ، ترجیحات اور اکاؤنٹس تشکیل دیں۔';

  @override
  String get settingsSectionAppearance => 'ظاہری شکل';

  @override
  String get settingsDarkModeLabel => 'ڈارک موڈ';

  @override
  String get settingsDarkModeSubtitle =>
      'کم روشنی والے ماحول میں آنکھوں کا تناؤ کم کریں۔';

  @override
  String get settingsDarkModeOnToast => 'ڈارک موڈ آن ہے';

  @override
  String get settingsDarkModeOffToast => 'ڈارک موڈ آف ہے';

  @override
  String get settingsSectionLanguageRegion => 'زبان اور علاقہ';

  @override
  String get settingsAppLanguageLabel => 'ایپ کی زبان';

  @override
  String get settingsAppLanguageSubtitle =>
      'مقامی اور علاقائی فارمیٹس تبدیل کریں۔';

  @override
  String get settingsSectionPreferences => 'ترجیحات';

  @override
  String get settingsNotificationsLabel => 'نوٹیفیکیشنز';

  @override
  String get settingsNotificationsSubtitle =>
      'سنگ میل اور کنفیگریشن کی اپ ڈیٹس حاصل کریں۔';

  @override
  String get settingsMetricUnitsLabel => 'میٹرک یونٹس';

  @override
  String get settingsMetricUnitsSubtitle =>
      'ٽريڪنگ جا تفصيل (kg / cm) ۾ ڏيکاريو.';

  @override
  String get settingsSectionAboutApp => 'ایپ کے بارے میں';

  @override
  String get settingsAppVersionLabel => 'ایپ کا ورژن';

  @override
  String get settingsAppVersionSubtitle => 'موجودہ بلڈ میٹا ڈیٹا ورژن ٹریکنگ۔';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'رازداری کی پالیسی';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'ہم آپ کے بچے کا ڈیٹا کیسے سنبھالتے ہیں۔';

  @override
  String get settingsTermsOfUseLabel => 'استعمال کی شرائط';

  @override
  String get settingsTermsOfUseSubtitle => 'قابلِ قبول استعمال کا معاہدہ۔';

  @override
  String get settingsSectionDangerZone => 'خطرناک زون';

  @override
  String get settingsLogoutLabel => 'لاگ آؤٹ';

  @override
  String get settingsLogoutSubtitle => 'اس ڈیوائس سے لاگ آؤٹ کریں';

  @override
  String get settingsDeleteAccountLabel => 'اکاؤنٹ ڈیلیٹ کریں';

  @override
  String get settingsDeleteAccountSubtitle =>
      'اکاؤنٹ کی تفصیلات اور متعلقہ ریکارڈ مستقل طور پر ہٹا دیں۔';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url نہیں کھول سکا';
  }

  @override
  String get settingsLogoutDialogTitle => 'لاگ آؤٹ';

  @override
  String get settingsLogoutDialogBody => 'کیا آپ واقعی لاگ آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get settingsLogoutButton => 'لاگ آؤٹ';

  @override
  String get settingsCancelButton => 'منسوخ کریں';

  @override
  String get settingsDeleteAccountDialogTitle => 'اکاؤنٹ ڈیلیٹ کریں';

  @override
  String get settingsDeleteAccountDialogBody =>
      'اس سے آپ کا اکاؤنٹ اور آپ کا تمام ڈیٹا مستقل طور پر حذف ہو جائے گا۔ اس عمل کو واپس نہیں کیا جا سکتا۔';

  @override
  String get settingsDeleteButton => 'حذف کریں';

  @override
  String get settingsDeleteAccountFailedError =>
      'اکاؤنٹ حذف نہیں ہو سکا۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get settingsConfirmPasswordDialogTitle =>
      'پنهنجي پاسورڊ جي تصديق ڪريو';

  @override
  String get settingsWrongPasswordError =>
      'اهو پاسورڊ غلط هو. براءِ مهرباني ٻيهر ڪوشش ڪريو.';

  @override
  String get settingsConfirmPasswordBody =>
      'اپنے اکاؤنٹ کو مستقل طور پر حذف کرنے کے لیے اپنے اکاؤنٹ کا پاس ورڈ درج کریں۔';

  @override
  String get settingsPasswordFieldHint => 'پاس ورڈ';

  @override
  String get settingsOptionsLabel => 'آپشنز';

  @override
  String get logsScreenTitle => 'لاگز';

  @override
  String get logsScreenSubtitle => 'آپ کے بچے کے تمام روزانہ کے لاگز';

  @override
  String get logsCalendarTab => 'کیلنڈر';

  @override
  String get logsWeeklyTab => 'ہفتہ وار';

  @override
  String get logsSummaryFeeding => 'دودھ پلانا';

  @override
  String get logsSummaryMore => 'مزید';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/دن';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursگھنٹے $minutesمِنٹ/دن';
  }

  @override
  String get logsDailyLogsHeading => 'روزانہ کے لاگز';

  @override
  String get logsSevenDaysLabel => '7 دن';

  @override
  String get logsTodayBadge => 'آج';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'ڈائپر کی تبدیلی';

  @override
  String get logsKindFeedingBottle => 'دودھ پلانا (بوتل)';

  @override
  String get logsKindSolidFood => 'سخت خوراڪ';

  @override
  String get logsKindBreastfeedingLeft => 'دودھ پلانا (بایاں)';

  @override
  String get logsKindBreastfeedingRight => 'دودھ پلانا (دایاں)';

  @override
  String get logsEditFailedError =>
      'اندراج اپ ڈیٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get logsEditSavedMessage => 'وقت اپ ڈیٹ ہو گیا';

  @override
  String get logsDeleteConfirmTitle => 'یہ اندراج حذف کریں؟';

  @override
  String get logsDeleteConfirmBody =>
      'یہ لاگ ہمیشہ کے لیے حذف ہو جائے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get logsDeleteConfirmAction => 'حذف کریں';

  @override
  String get logsDeleteFailedError =>
      'اندراج حذف نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get logsKindGrowth => 'نشوونما';

  @override
  String get logsKindGeneric => 'لاگ';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ملی لیٹر';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursگھنٹے $minutesمِنٹ';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesمِنٹ';
  }

  @override
  String get logsAddNewLogButton => 'نیا لاگ شامل کریں';

  @override
  String get logsEmptyStateForDay => 'اس دن کے لیے ابھی تک کوئی لاگ نہیں ہے';

  @override
  String get sleepTrackerTitle => 'نیند کا ٹریکر';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'بچے کی نیند کے ہر وقت کا\nریکارڈ اور نگرانی کریں۔';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'شروع ہوا $time پر';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'محفوظ ہو رہا ہے...';

  @override
  String get sleepTrackerStopTracking => 'ٹریکنگ بند کریں';

  @override
  String get sleepTrackerStartLogging => 'نیند کی لاگنگ شروع کریں';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'درج شدہ نیند: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'نیند محفوظ نہیں ہو سکی — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get sleepTrackerTotalTrackedToday => 'آج کل ٹریک کی گئی نیند';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count لاگز';
  }

  @override
  String get sleepTrackerTodaysHistory => 'آج کی نیند کی ہسٹری';

  @override
  String get sleepTrackerNoEntriesToday =>
      'آج نیند کا کوئی اندراج نہیں کیا گیا';

  @override
  String get sleepTrackerErrorLoadingData =>
      'ڈیٹا سنک پائپ لائن لوڈ کرنے میں خرابی';

  @override
  String get sleepAnalysisTitle => 'نیند کا تجزیہ';

  @override
  String get sleepAnalysisSubtitle => 'اپنے بچے کے سونے کے طریقوں کو ٹریک کریں';

  @override
  String get sleepAnalysisEmptyTitle => 'ابھی تک نیند کا کوئی ڈیٹا نہیں ہے';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'اپنے پیٹرن دیکھنے کے لیے کوئی قیلولہ (نیپ) لاگ کریں';

  @override
  String get sleepAnalysisPerDayTitle => 'فی دن نیند';

  @override
  String get sleepAnalysisLast7Days => 'پچھلے 7 دن';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'روزانہ کی تفصیلی معلومات';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'اپنے سونے کے پیٹرنز کو ٹریک کریں';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'اوسط/دن';

  @override
  String get sleepAnalysisTotalNapsLabel => 'کل قیلولے (نیپس)';

  @override
  String get sleepAnalysisLongestLabel => 'سب سے طویل';

  @override
  String get sleepAnalysisTodayLabel => 'آج';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قیلولے',
      one: '1 قیلولہ',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'کوئی یاد دہانی مطابقت پذیر نہیں ہوئی';

  @override
  String get remindersSyncErrorBody =>
      'آپ اب بھی یاد دہانیاں شامل کر سکتے ہیں — بنانے کے لیے + پر ٹیپ کریں۔';

  @override
  String get remindersRetryButton => 'دوبارہ کوشش کریں';

  @override
  String get remindersAddReminderButton => 'یاد دہانی شامل کریں';

  @override
  String get remindersNextReminderLabel => 'اگلی یاد دہانی';

  @override
  String get remindersCouldNotMarkDone =>
      'مکمل کے طور پر نشان زد نہیں کیا جا سکا';

  @override
  String get remindersDoneButton => 'مکمل';

  @override
  String get remindersTodaySectionTitle => 'آج';

  @override
  String get remindersEmptyStateTitle => 'ابھی تک کوئی یاد دہانی نہیں ہے';

  @override
  String get remindersEmptyStateBody =>
      'دودھ پلانے، نیند، ادویات اور ڈاکٹر کے دورے شامل کریں';

  @override
  String get remindersAddFirstReminderButton => 'اپنی پہلی یاد دہانی شامل کریں';

  @override
  String get remindersCouldNotUpdate => 'یاد دہانی اپ ڈیٹ نہیں کی جا سکی';

  @override
  String get remindersUpcomingScheduleHeading => 'آنے والا شیڈول';

  @override
  String get remindersCompletedTasksHeading => 'مکمل شدہ کام';

  @override
  String get remindersDeleteDialogTitle => 'یاد دہانی حذف کریں؟';

  @override
  String get remindersDeleteButton => 'حذف کریں';

  @override
  String reminderTimeTodayAt(String time) {
    return 'آج • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'کل • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'بچے کا خوراک کا چارٹ';

  @override
  String get dietChartAppBarSubtitle => 'ہر مرحلے کے لیے صحت بخش کھانے';

  @override
  String get dietChartStage0To4Label => '0–4 ماہ';

  @override
  String get dietChartStage0To4Title => 'صرف دودھ';

  @override
  String get dietChartStage0To4Feed1 => 'طلب پر ماں کا دودھ';

  @override
  String get dietChartStage0To4Feed2 => 'طلب پر فارمولا دودھ';

  @override
  String get dietChartStage0To4Feed3 => '24 گھنٹوں میں 8 سے 12 بار دودھ پلائیں';

  @override
  String get dietChartStage0To4Tip =>
      'نئين ڄاول ٻارن جو پيٽ ننڍو هوندو آهي. بار بار کير پيارڻ سان انهن جي واڌ ويجهه ٿئي ٿي ۽ اهي مطمئن رهن ٿا.';

  @override
  String get dietChartStage4To6Label => '4 تا 6 ماہ';

  @override
  String get dietChartStage4To6Title => 'ٹھوس غذا کی تیاری\nپر نظر رکھیں';

  @override
  String get dietChartStage4To6Feed1 =>
      'ماں کا دودھ یا فارمولا اہم غذا رہتا ہے';

  @override
  String get dietChartStage4To6Feed2 =>
      'آپ ایک اجزاء والی غذائیں شروع کر سکتے ہیں';

  @override
  String get dietChartStage4To6Feed3 => 'دن میں 1 سے 2 بار تھوڑی مقدار میں دیں';

  @override
  String get dietChartStage4To6AvoidCereals => 'تیاری سے پہلے دلیہ یا سیریل';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'گائے کا دودھ';

  @override
  String get dietChartStage4To6Tip =>
      'یہ علامات دیکھیں: گردن پر اچھا کنٹرول، سہارے کے ساتھ بیٹھنا، کھانے میں دلچسپی ظاہر کرنا۔';

  @override
  String get dietChartStage6To8Label => '6 تا 8 ماہ';

  @override
  String get dietChartStage6To8Title => 'پہلی غذائیں شروع کریں';

  @override
  String get dietChartStage6To8Feed1 => 'میش کیے ہوئے پھل اور سبزیاں';

  @override
  String get dietChartStage6To8Feed2 =>
      'آئرن سے بھرپور غذائیں جیسے دال یا سیریل';

  @override
  String get dietChartStage6To8Feed3 => 'ماں کا دودھ یا فارمولا جاری رکھیں';

  @override
  String get dietChartStage6To8Tip =>
      'ایک وقت میں ایک غذا متعارف کروائیں اور دوسری دینے سے پہلے 3 دن انتظار کریں۔';

  @override
  String get dietChartStage8To12Label => '8 تا 12 ماہ';

  @override
  String get dietChartStage8To12Title => 'فنگر فوڈز';

  @override
  String get dietChartStage8To12Feed1 => 'نرم فنگر فوڈز';

  @override
  String get dietChartStage8To12Feed2 => 'انڈے، دہی، پنیر';

  @override
  String get dietChartStage8To12Feed3 => 'بغیر مرچ مصالحے کے گھر کا کھانا';

  @override
  String get dietChartStage8To12Tip =>
      'حرکی صلاحیتوں (موٹر سکلز) کو بہتر بنانے کے لیے بچے کو خود کھانے کی ترغیب دیں۔';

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
  String get dietChartAvoidWater => 'پانی';

  @override
  String get dietChartAvoidJuice => 'جوس';

  @override
  String get dietChartAvoidSolids => 'سخت خوراڪ';

  @override
  String get dietChartAvoidHoney => 'شہد';

  @override
  String get dietChartAvoidSalt => 'نمک';

  @override
  String get dietChartAvoidSugar => 'چینی';

  @override
  String get dietChartAvoidWholeNuts => 'ثابت ميوو (Nuts)';

  @override
  String get dietChartAvoidPopcorn => 'پاپ کارن';

  @override
  String get dietChartAvoidWholeGrapes => 'ثابت انگور';

  @override
  String get dietChartAvoidHardFoods => 'سخت غذائیں';

  @override
  String get dietChartMealPlannerTitle => 'کھانے کا پلانر';

  @override
  String get dietChartMealPlannerSubtitle => 'کھانے اور کھلانے کا پلان بنائیں';

  @override
  String get dietChartToggleDaily => 'روزانہ';

  @override
  String get dietChartToggleWeekly => 'ہفتہ وار';

  @override
  String get dietChartColumnTime => 'وقت';

  @override
  String get dietChartColumnMeal => 'کھانا';

  @override
  String get dietChartColumnFood => 'غذا';

  @override
  String get dietChartColumnQuantity => 'مقدار';

  @override
  String get dietChartColumnAction => 'عمل';

  @override
  String get dietChartAddMealButton => 'کھانا شامل کریں';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'ناشتہ';

  @override
  String get dietChartMealSnack => 'ہلکا ناشتہ';

  @override
  String get dietChartMealLunch => 'دوپہر کا کھانا';

  @override
  String get dietChartMealDinner => 'رات کا کھانا';

  @override
  String get dietChartFoodBananaPuree => 'کیلے کی پوری';

  @override
  String get dietChartFoodApplePuree => 'سیب کی پوری';

  @override
  String get dietChartFoodRiceCereal => 'چاول کا سیرل';

  @override
  String get dietChartFoodPearPuree => 'ناشپاتی کی پوری';

  @override
  String get dietChartFoodMashedVegetables => 'مشی ہوئی سبزیاں';

  @override
  String get dietChartQty2Tbsp => '2 کھانے کے چمچ';

  @override
  String get dietChartQty3Tbsp => '3 کھانے کے چمچ';

  @override
  String get dietChartAddMealTitle => 'کھانا شامل کریں';

  @override
  String get dietChartEditMealTitle => 'کھانا تبدیل کریں';

  @override
  String get dietChartTimeFieldLabel => 'وقت (مثلاً 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'کھانا (مثلاً سنیک)';

  @override
  String get dietChartFoodFieldLabel => 'غذا';

  @override
  String get dietChartQuantityFieldLabel => 'مقدار';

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
      'رنگین پٹی WHO بچوں کی نشوونما کے معیارات (2006) کے 15ویں سے 85ویں پرسنٹائل کو دکھاتی ہے — زیادہ تر بچے اسی کے اندر ہوتے ہیں۔ یہ ٹریک کرنے کا ذریعہ ہے، تشخیص نہیں — آپ کے بچے کی نشوونما کے لیے آپ کا ماہرِ اطفال ہی بہترین رہنما ہے۔';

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
  String get dietChartDefaultMealName => 'کھانا';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'حذف کر دیا گیا $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'واپس لیں';

  @override
  String get dietChartNowBadge => 'ابھی';

  @override
  String get dietChartWhatToFeedLabel => 'کیا کھلائیں';

  @override
  String get dietChartAvoidLabel => 'پرہیز کریں';

  @override
  String get dietChartUniqueBabyTitle => 'ہر بچہ منفرد ہے';

  @override
  String get dietChartUniqueBabyBody =>
      'اپنے بچے کے اشاروں کو سمجھیں اور اپنے پیڈیاٹریشن سے مشورہ کریں۔';

  @override
  String get soundsAppBarTitle => 'آوازیں اور لوریاں';

  @override
  String get soundsAppBarSubtitle => 'اپنے بچے کو پرسکون کریں۔ نرمی سے۔';

  @override
  String get soundsTabAllSounds => 'تمام آوازیں';

  @override
  String get soundsTabFavorites => 'پسندیدہ';

  @override
  String get soundsNoFavoritesYet => 'ابھی تک کوئی پسندیدہ شامل نہیں کیا گیا۔';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name نہیں چل سکا';
  }

  @override
  String get soundsAmbientAudioLabel => 'آس پاس کی آوازیں';

  @override
  String get soundsSleepTimerLabel => 'سلیپ ٹائمر';

  @override
  String get soundsSleepChipOff => 'بند';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get soundsStopButton => 'روکیں';

  @override
  String get soundNameAbcdSong => 'اے بی سی ڈی گیت';

  @override
  String get soundNameBaaBaaBlackSheep => 'با با بلیک شیپ';

  @override
  String get soundNameBingo => 'بنگو';

  @override
  String get soundNameBrahmsLullaby => 'برامز لوری';

  @override
  String get soundNameCalmingRain => 'پرسکون بارش';

  @override
  String get soundNameHeadShoulders => 'Head Shoulders';

  @override
  String get soundNameHeartbeat => 'دل کی دھڑکن';

  @override
  String get soundNameHeyDiddle => 'هے ڈڈل';

  @override
  String get soundNameHickoryDickory => 'هکری ڈکری';

  @override
  String get soundNameHumming => 'گنگنانا';

  @override
  String get soundNameHushLittleBaby => 'ہش لٹل بیبی';

  @override
  String get soundNameIAmALittleTeapot => 'آئی ایم اے لٹل ٹیپٹ';

  @override
  String get soundNameIfYoureHappy => 'اف یو آر ہیپی';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'لو پنک نائز';

  @override
  String get soundNameLullaby => 'لوری';

  @override
  String get soundNameMaryHadALittleLamb => 'میری ہیڈ اے لٹل لیمب';

  @override
  String get soundNameOldMacDonald => 'اولڈ میک ڈونلڈ';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'ون ٹو بکل مائی شو';

  @override
  String get soundNamePatACake => 'پیٹ اے کیک';

  @override
  String get soundNamePeaceRelaxRain => 'پر سکون ریلیکس بارش';

  @override
  String get soundNameRockABye => 'راک اے بائی بیبی';

  @override
  String get soundNameRowRowRowYourBoat => 'رو رو رو یور بوٹ';

  @override
  String get soundNameSoftBrownNoise => 'ہلکا براؤن شور';

  @override
  String get soundNameSoftLullabySpanish => 'نرم لوری (ہسپانوی)';

  @override
  String get soundNameSoothingOceanWaves => 'سمندر کی پر سکون لہریں';

  @override
  String get soundNameTheForestIsDreaming => 'جنگل خواب دیکھ رہا ہے';

  @override
  String get soundNameTwinkleTwinkle => 'ٹم ٹم تارے';

  @override
  String get soundNameWheelsOnTheBus => 'بس کے پہیے';

  @override
  String get soundNameWhiteNoise => 'سیدھا شور';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'ریکارڈ کرنے کے لیے بہت مختصر — نیند حذف کر دی گئی';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'نیند درج ہو گئی · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'شام';

  @override
  String get sleepPredictionAm => 'صبح';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time پر شروع ہوئی';
  }

  @override
  String get sleepPredictionWindowPassed => 'وقت گزر گیا — اب بچے کو سونے دیں';

  @override
  String get sleepPredictionSleepingNowLabel => 'ابھی سو رہا ہے';

  @override
  String get sleepPredictionBedtimeLabel => 'سونے کا وقت';

  @override
  String get sleepPredictionNextNapLabel => 'اگلی نیند';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes منٹ میں';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'بہترین وقت: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'نیند کا شیڈول';

  @override
  String get sleepPredictionLearningEllipsis => 'سیکھ رہا ہے...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return 'اعتماد $confidence';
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
      'یہ رہنمائی ہے، طبی مشورہ نہیں۔ ہر بچہ مختلف ہوتا ہے — اپنے بچے کے اشاروں پر توجہ دیں، اور نیند سے متعلق تشویش کے لیے اپنے بچوں کے ڈاکٹر سے بات کریں۔';

  @override
  String get sleepConfidenceHighBadge => 'زیادہ اعتماد';

  @override
  String get sleepConfidenceMediumBadge => 'درمیانہ اعتماد';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'اگلی نیند کا وقت: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'سونے کا وقت: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'نیند کا وقت جلد 😴';

  @override
  String get sleepReminderBedtimeTitle => 'سونے کا وقت جلد 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'بچے کی نیند کا وقت تقریباً $time پر شروع ہوگا — پرسکون کرنا شروع کریں۔';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'سو رہا ہے ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window منٹ جاگنے کا وقفہ (ذاتی نوعیت کا)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window منٹ جاگنے کا وقفہ';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'آخری بار جاگنا';

  @override
  String get sleepPredictionCompletedLabel => 'مکمل ہو گیا';

  @override
  String get sleepPredictionBedtimeTileTitle => 'سونے کا وقت';

  @override
  String get sleepPredictionNextNapTileTitle => 'اگلی نیند';

  @override
  String get sleepPredictionNowLabel => 'ابھی';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes منٹ میں';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'اس کے بعد کی نیند';

  @override
  String get sleepPredictionEstimatedLabel => 'تخمینہ';

  @override
  String get sleepPredictionAgeNormsTip =>
      'ابھی کے لیے عمر کے معیارات پر مبنی — 3 سے 5 دن تک نیند کا ریکارڈ درج کریں اور یہ پیشگوئی آپ کے بچے کے مطابق ہو جائے گی۔';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'اسے موسم کی پیشگوئی کی طرح سمجھیں — بچے کے نیند کے اشارے بھی دیکھیں جیسے: آنکھیں ملنا، جمائی لینا، یا خلا میں گھات لگانا۔';

  @override
  String get sleepPredictionAwakeTimeTitle => 'جاگنے کا وقت';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'سو رہا ہے — جاگنے کا ٹائمر روک دیا گیا ہے';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$window منٹ میں سے $elapsed منٹ';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'ٻار سُتل آهي — جڏهن هو جاڳي ته هيٺ روڪيو (Stop) تي ٽيپ ڪريو';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'جاگنے کا وقت ٹریک کرنا شروع کرنے کے لیے نیند درج کریں';

  @override
  String get sleepPredictionStatusOvertired =>
      'وقفہ گزر چکا ہے — بچہ زیادہ تھکا ہوا ہو سکتا ہے';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'بچہ جلد ہی نیند محسوس کر سکتا ہے';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'بچے کو آرام سے جاگنا چاہیے';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'آج کا ٹائم لائن';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'آج تک کوئی نیند درج نہیں کی گئی — اپنا ٹائم لائن بنانے کے لیے نیند شروع کریں۔';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'نیند $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'جاگ رہا ہے';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'اگلی نیند (تخمینہ)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'اوٻاسين، اکيون مهٽڻ ۽ بيچيني تي ڌيان ڏيو — اصل اشارو ٻار ڏيندو آهي، گهڙي نه.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'درستگی بہتر بنانے کے لیے مزید نیندیں درج کریں';

  @override
  String get sleepPredictionLogASleepButton => 'نیند درج کریں';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return '$minutes منٹ سو رہا ہے — روکنے اور درج کرنے کے لیے ٹیپ کریں';
  }

  @override
  String get sleepPredictionStartSleepNow => 'ابھی سونا شروع کریں';

  @override
  String get sleepPredictionSomethingWentWrong => 'کچھ غلط ہو گیا';

  @override
  String get bfScreenTitle => 'دودھ پلانا';

  @override
  String get bfSessionInProgress => 'سیشن جاری ہے...';

  @override
  String get bfTrackNursingSessions => 'دودھ پلانے کے سیشنز کو ٹریک کریں۔';

  @override
  String get bfLogAndStopButton => 'درج کریں اور بند کریں';

  @override
  String get bfStartSessionButton => 'سیشن شروع کریں';

  @override
  String get bfSelectSideLabel => 'سائیڈ منتخب کریں';

  @override
  String get bfSideLeft => 'بایاں';

  @override
  String get bfSideRight => 'دایاں';

  @override
  String get bfSideBoth => 'دونوں';

  @override
  String get bfAddNotesHint => 'نوٹس شامل کریں...';

  @override
  String get bfTodaysSessionsHeading => 'آج کے سیشنز';

  @override
  String bfSideLabel(String side) {
    return '$side سائیڈ';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get bfErrorLoading => 'لوڈ کرنے میں خرابی';

  @override
  String get bfSaveError =>
      'محفوظ نہیں ہو سکا — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get mythBustersTitle => 'غلط فہمیاں دور کریں';

  @override
  String get mythBustersSubtitle =>
      'حقیقت جاننے کے لیے کسی غلط فہمی پر ٹیپ کریں۔';

  @override
  String get mythBustersMythBadge => 'مته';

  @override
  String get mythBustersFactBadge => 'حقیقت';

  @override
  String get mythCategoryFeeding => 'غذا کھلانا';

  @override
  String get mythCategoryCrying => 'رونا';

  @override
  String get mythCategorySleep => 'نیند';

  @override
  String get mythCategoryHealth => 'صحت';

  @override
  String get mythCategoryDevelopment => 'نشوونما';

  @override
  String get mythBuster1Myth =>
      'کولک کے آرام یا ذائقے کے لیے بچوں کو شہد دینا چاہیے۔';

  @override
  String get mythBuster1Fact =>
      '12 ماہ سے کم عمر کے بچوں کو کبھی بھی شہد نہیں دینا چاہیے۔ اس میں کلوسٹریڈیا بوٹولینم کے اسپورز ہو سکتے ہیں جو بچوں میں بوٹولیزم کا سبب بنتے ہیں - ایک جان لیوا فالج کی بیماری۔ بچے کا نظام ہاضمہ اسپورز کو بالغوں کی طرح نہیں روک سکتا۔';

  @override
  String get mythBuster2Myth =>
      'پانی پلانے سے بچے کو ہائیڈریٹ رکھنے میں مدد ملتی ہے، خاص طور پر گرم موسم میں۔';

  @override
  String get mythBuster2Fact =>
      '6 ماہ سے کم عمر کے بچوں کو اپنی تمام ہائیڈریشن کا دودھ (ماں کے دودھ یا فارمولا) سے ملتی ہے، جو کہ 87-88 فیصد پانی ہوتا ہے۔ اضافی پانی پلانے سے خون میں سوڈیم کی مقدار کم ہو جاتی ہے (ہائیپوناتریمیا) اور دورے پڑ سکتے ہیں۔ یہ دودھ کی مقدار اور فراہمی کو بھی کم کرتا ہے۔';

  @override
  String get mythBuster3Myth =>
      'فارمولا پینے والے بچے ماں کا دودھ پینے والے بچوں کے مقابلے میں زیادہ اور بہتر سوتے ہیں۔';

  @override
  String get mythBuster3Fact =>
      'مطالعات سے پتہ چلتا ہے کہ فارمولا پینے والے بچے شروع میں تھوڑی دیر زیادہ سو سکتے ہیں، لیکن اس کا مطلب بہتر مجموعی نیند کے نتائج نہیں ہیں۔ ماں کا دودھ پینے والے بچے زیادہ بار جاگتے ہیں کیونکہ ماں کا دودھ تیزی سے ہضم ہوتا ہے - یہ حیاتیاتی طور پر عام اور حفاظتی ہے۔';

  @override
  String get mythBuster4Myth =>
      'پیدائش سے ہی اپنے بچے کو روتے رہنے دینے سے خود انحصاری سکھائی جاتی ہے۔';

  @override
  String get mythBuster4Fact =>
      'نوزائیدہ بچے 4 سے 6 ماہ سے پہلے خود کو پرسکون کرنے کے قابل نہیں ہوتے۔ بچوں کے رونے کا فوری جواب دینے سے مضبوط رشتہ اور جذباتی ضابطہ بنتا ہے۔ تحقیق سے پتہ چلتا ہے کہ بچپن میں ذمہ دارانہ پرورش سے منحصر بچے پیدا نہیں ہوتے۔';

  @override
  String get mythBuster5Myth =>
      'اگر آپ کا بچہ رو رہا ہے، تو اسے بھوک لگی ہوگی۔';

  @override
  String get mythBuster5Fact =>
      'بھوک بچوں کے رونے کی صرف ایک وجہ ہے۔ دیگر وجوہات میں زیادہ تھکاوٹ، ضرورت سے زیادہ تحریک، گیس، درجہ حرارت کی تکلیف، گیلا ڈائپر، رابطے کی ضرورت، یا درد شامل ہیں۔ ہر فیڈ دینے سے پہلے فیڈ چیک لسٹ استعمال کرنے سے زیادہ کھانے سے بچایا جا سکتا ہے۔';

  @override
  String get mythBuster6Myth => 'بچوں کو 3 ماہ کی عمر تک پوری رات سونا چاہیے۔';

  @override
  String get mythBuster6Fact =>
      'پہلے سال اور اس کے بعد بچوں کے لیے رات کو جاگنا حیاتیاتی طور پر عام ہے۔ بار بار جاگنے سے دودھ پلانے میں مدد ملتی ہے، والدین کو بچے کی جانچ کرنے کی اجازت ملتی ہے، اور یہاں تک کہ ایس آئی ڈی ایس (SIDS) سے بھی بچاؤ ہو سکتا ہے۔ \"پوری رات سونا\" ثقافتی طور پر بیان کیا گیا ہے، نہ کہ نشوونما کا سنگ میل۔';

  @override
  String get mythBuster7Myth =>
      'سونے سے پہلے گرم پانی کا غسل ہمیشہ آپ کے بچے کو سلا دے گا۔';

  @override
  String get mythBuster7Fact =>
      'نہانے سے جسم کے درجہ حرارت میں اضافہ اور پھر تیزی سے کمی واقع ہوتی ہے جو کچھ بچوں میں نیند کو فروغ دیتی ہے لیکن دوسروں کو متحرک کر سکتی ہے۔ اپنے بچے کا مشاہدہ کریں - اگر نہانے سے ان میں توانائی آجاتی ہے، تو نہانے کا وقت صبح کو منتقل کریں۔';

  @override
  String get mythBuster8Myth => 'دانت نکلنے سے تیز بخار اور اسہال ہوتا ہے۔';

  @override
  String get mythBuster8Fact =>
      'دانت نکلنے کی وجہ سے ہلکی سی رال بہنا، مسوڑھوں میں درد، اور درجہ حرارت میں ہلکا سا اضافہ (38 ڈگری سینٹی گرید سے کم) ہو سکتا ہے۔ 38 ڈگری سینٹی گرید سے زیادہ بخار اور اسہال دانت نکلنے کی وجہ سے نہیں ہوتے - وہ انفیکشن کی نشاندہی کرتے ہیں اور طبی تشخیص کی ضرورت ہوتی ہے۔ دانت نکلنے کو ہر بیماری کی وجہ بتانا تشخیص میں تاخیر کا سبب بن سکتا ہے۔';

  @override
  String get mythBuster9Myth =>
      'بچے کی آنکھوں میں یا اس کے ارد گرد کاجل لگانا روایتی اور محفوظ ہے۔';

  @override
  String get mythBuster9Fact =>
      'تجارتی کاجل اور سرمہ میں سیسہ ہوتا ہے، جو آنکھوں کے میوکوسا اور جلد کے ذریعے براہ راست جذب ہو جاتا ہے۔ سیسہ لگنے سے دماغی نقصان اور نشوونما میں تاخیر ہوتی ہے۔ بچے کے لیے سیسے کی کوئی بھی مقدار محفوظ نہیں ہے۔ یہ عمل، چاہے کتنی ہی اچھی نیت سے کیا جائے، صحت کے لیے شدید خطرات پیدا کرتا ہے۔';

  @override
  String get mythBuster10Myth =>
      'بے بی واکرز بچوں کو تیزی سے چلنا سیکھنے میں مدد دیتے ہیں۔';

  @override
  String get mythBuster10Fact =>
      'متعدد مطالعات سے پتہ چلتا ہے کہ واکرز دراصل چلنے کے عمل کو 3 سے 4 ہفتے تک تاخیر کا شکار کرتے ہیں۔ یہ بچوں کو اس قابل بناتے ہیں کہ وہ خود مختار چلنے کے لیے درکار بنیادی اور ٹانگوں کی مضبوطی پیدا کیے بغیر حرکت کر سکیں۔ یہ سیڑھیوں سے گرنے کے حادثات کی بھی بڑی وجہ ہیں اور کینیڈا میں ان پر پابندی ہے۔ اس کے بجائے ایک ہی جگہ رہنے والا ایکٹیویٹی سینٹر منتخب کریں۔';

  @override
  String get mythBuster11Myth =>
      'بچے کو دو زبانیں سکھانا اسے الجھن میں ڈالتا ہے اور بولنے میں تاخیر کا باعث بنتا ہے۔';

  @override
  String get mythBuster11Fact =>
      'تحقیق سے مسلسل یہ بات سامنے آئی ہے کہ دو زبانوں سے سابقہ زبان کی تاخیر کا سبب نہیں بنتا۔ دو لسانی بچے تھوڑی دیر کے لیے زبانیں مکس کر سکتے ہیں، جو الجھن نہیں بلکہ مہارت کی علامت ہے۔ وہ ایک زبان بولنے والے ہم عمر بچوں کی طرح دونوں زبانوں میں یکساں کل ذخیرہ الفاظ تیار کرتے ہیں۔';

  @override
  String get mythBuster12Myth =>
      'تیل سے بچے کی مالش کرنے سے اعضاء کھنچتے ہیں اور وہ زیادہ مضبوط ہوتے ہیں۔';

  @override
  String get mythBuster12Fact =>
      'ناریل یا تل کے تیل سے بچے کی ہلکی مالش باؤنڈنگ، جلد کی نمی، اور وقت سے پہلے پیدا ہونے والے بچوں میں وزن بڑھانے کے لیے مفید ہے۔ تاہم، زبردستی اعضاء کو کھینچنا یا موڑنا — ایک ایسا عمل جسے کبھی کبھی مالش کہا جاتا ہے — ہڈیوں کے ٹوٹنے، جوڑوں کی چوٹ، اور درد کا سبب بن سکتا ہے۔ مالش ہمیشہ ہلکے ہاتھوں سے ہونی چاہیے اور بچے کے اشاروں کے مطابق ہونی چاہیے۔';

  @override
  String get mythBuster13Myth =>
      'کولوسٹرم (پہلا گاڑھا پیلا دودھ) گندا ہوتا ہے اور اسے پھینک دینا چاہیے۔';

  @override
  String get mythBuster13Fact =>
      'کولوسٹرم بچے کی زندگی کی سب سے قیمتی خوراک ہے — جسے اکثر \"لیکویڈ گولڈ\" کہا جاتا ہے۔ یہ اینٹی باڈیز، پروٹین اور سفید خون کے خلیات سے بھرپور ہوتا ہے جو نوزائیدہ بچے کی آنتوں کو ڈھانپتے ہیں اور انفیکشن سے بچاتے ہیں۔ اسے ضائع کرنے سے بچہ اس کی پہلی قوت مدافعت سے محروم ہو جاتا ہے۔ جب بھی ممکن ہو پیدائش کے پہلے گھنٹے کے اندر کولوسٹرم پلائیں۔';

  @override
  String get mythBuster14Myth =>
      'نوزائیدہ بچے کو میٹھا پانی، شہد کا پانی، یا جنم گھٹی دینا ایک صحت مند روایت ہے۔';

  @override
  String get mythBuster14Fact =>
      'ماں کے دودھ سے پہلے کی خوراکیں (ماں کے دودھ کے علاوہ کوئی بھی چیز) انفیکشن کے خطرے کو بڑھاتی ہیں، دودھ پلانے میں رکاوٹ بنتی ہیں، اور خون میں شوگر کے خطرناک اتار چڑھاؤ کا باعث بن سکتی ہیں۔ ڈبلیو ایچ او اور آئی اے پی پہلے 6 ماہ کے لیے ماں کے دودھ (یا تجویز کردہ فارمولا) کے علاوہ بالکل کچھ نہ دینے کی سفارش کرتے ہیں۔ شہد 12 ماہ سے کم عمر کے بچوں میں بوٹولزم کا خطرہ بھی رکھتا ہے۔';

  @override
  String get mythBuster15Myth =>
      'ٹھوس غذا جلدی شروع کرنے سے بچہ پوری رات سکون سے سوتا ہے۔';

  @override
  String get mythBuster15Fact =>
      'کنٹرولڈ مطالعات سے پتہ چلتا ہے کہ 6 ماہ سے پہلے سیریل یا ٹھوس غذا شامل کرنے سے رات کی نیند بہتر نہیں ہوتی — رات کو جاگنا نشوونما کی وجہ سے ہوتا ہے، اکیلی بھوک کی وجہ سے نہیں۔ جلدی ٹھوس غذا شروع کرنے سے پیٹ کی خرابی، الرجی، اور دودھ کا کم پینے کے خطرات بڑھ جاتے ہیں۔ تقریباً 6 ماہ کی عمر میں ٹھوس غذا شروع کریں جب بچہ آمادگی کے آثار دکھائے۔';

  @override
  String get mythBuster16Myth =>
      'بچے کا سر مونڈنے سے بال زیادہ گھنے اور مضبوط اگتے ہیں۔';

  @override
  String get mythBuster16Fact =>
      'بالوں کی موٹائی جینیات اور جلد کے اندر موجود فولیکلز سے طے ہوتی ہے — سر مونڈنے سے یہ تبدیل نہیں ہو سکتا۔ نوزائیدہ بچوں کے بال قدرتی طور پر گرتے ہیں اور پہلے سال میں ویسے بھی نئے آجاتے ہیں۔ منڈن کی تقریب ایک بامعنی ثقافتی روایت ہے، لیکن اس کا بالوں کے مستقبل کے معیار پر کوئی اثر نہیں پڑتا، اس لیے ایسا کرنے کی کوئی طبی وجہ نہیں ہے۔';

  @override
  String get mythBuster17Myth =>
      'بخار میں مبتلا بچے کو \"پسینہ نکالنے\" کے لیے گرم کپڑوں میں لپیٹ دینا چاہیے۔';

  @override
  String get mythBuster17Fact =>
      'بخار والے بچے کو زیادہ کپڑے پہنانے سے حرارت اندر قید ہو جاتی ہے اور درجہ حرارت مزید بڑھ جاتا ہے — جو شیرخوار بچوں کے لیے خطرناک ہے۔ بخار میں مبتلا بچے کو ہلکے کپڑے پہنائیں، کمرے کا ماحول خوشگوار رکھیں، اضافی دودھ پلائیں، اور ڈاکٹر کی تجویز کردہ پیراسیٹامول کی خوراک استعمال کریں۔ 3 ماہ سے کم عمر کے بچے کو کوئی بھی بخار ≥38°C ہونے پر فوری طور پر ڈاکٹر کے پاس لے جانے کی ضرورت ہوتی ہے۔';

  @override
  String get mythBuster18Myth =>
      'ٽيلڪم پائوڊر (Talcum powder) ٻار کي خشڪ رکندو آهي ۽ ريش (Rash) کان بچائيندو آهي.';

  @override
  String get mythBuster18Fact =>
      'ٽيلڪم جا ذرا ساهه جي نالي ذريعي ٻارن جي ڦڦڙن کي سخت نقصان پهچائي سگهن ٿا، ۽ پائوڊر ڊائپر جي ريش کي روڪڻ ۾ ڪا خاص مدد نٿو ڪري. ٻارن جي ڊاڪٽرن جي رهنمائي هاڻي پائوڊر جي استعمال کان روڪي ٿي. ريش کان بچڻ لاءِ جلدي ڊائپر تبديل ڪريو، نرميءَ سان خشڪ ڪريو، ۽ زنڪ-آڪسائيڊ (Zinc-oxide) واري ڪريم استعمال ڪريو.';

  @override
  String get mythBuster19Myth =>
      'اپنے بچے کو بہت زیادہ گود میں اٹھانے سے وہ بگڑ جائے گا۔';

  @override
  String get mythBuster19Fact =>
      'آپ بچے کو زیادہ پیار یا گود میں اٹھا کر بگاڑ نہیں سکتے۔ ابتدائی مہینوں میں ذمہ دارانہ انداز میں گود میں اٹھانا تناؤ کے ہارمونز کو کم کرتا ہے، دماغی نشوونما میں مدد کرتا ہے، دودھ پلانے کو بہتر بناتا ہے، اور مضبوط لگاؤ بناتا ہے۔ جن بچوں کو گود میں اٹھایا جاتا ہے اور جن کے ساتھ بھروسہ مند انداز میں ردعمل ظاہر کیا جاتا ہے وہ دراصل کم نہیں بلکہ زیادہ خود مختار چھوٹے بچے بنتے ہیں۔';

  @override
  String get mythBuster20Myth =>
      'بچے کو اپنی گود میں کھڑا کرنے یا اچھالنے سے ٹانگیں ٹیڑھی ہو جاتی ہیں۔';

  @override
  String get mythBuster20Fact =>
      'ٹانگوں کا ہلکا سا خم کھانا تمام بچوں میں عام ہے اور 2 سے 3 سال کی عمر تک قدرتی طور پر سیدھا ہو جاتا ہے۔ سہارے کے ساتھ کھڑا کرنا اور اچھالنا ہڈیوں کو ٹیڑھا نہیں کرتا — یہ ٹانگوں کے پشٹھوں کو مضبوط کرتا ہے اور موٹر نشوونما کا ایک صحت مند حصہ ہے۔ 2 سال کی عمر کے بعد بھی مسلسل یا بگڑتا ہوا خم وہ چیز ہے جس کا ڈاکٹر سے جائزہ لیا جانا چاہیے۔';

  @override
  String get historyScreenTitle => 'تاریخچہ';

  @override
  String get historyScreenSubtitle => 'آپ کی تمام ٹریک کردہ سرگرمیاں';

  @override
  String get historyDateToday => 'آج';

  @override
  String get historyDateYesterday => 'کل';

  @override
  String get historyNoEntriesYet => 'ابھی تک کوئی اندراج نہیں ہے';

  @override
  String get historyStartTrackingPrompt =>
      'یہاں سرگرمی دیکھنے کے لیے ٹریکنگ شروع کریں';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'ہسٹری لوڈ کرنے میں ناکامی';

  @override
  String get historyRetryButton => 'دوبارہ کوشش کریں';

  @override
  String get historyTypeFeed => 'فیڈ';

  @override
  String get historyTypeBreastfeed => 'دودھ پلانا';

  @override
  String get historyTypeBreastLeft => 'چھاتی (بائیں)';

  @override
  String get historyTypeBreastRight => 'چھاتی (دائیں)';

  @override
  String get historyTypeBottle => 'بوتل';

  @override
  String get historyTypeSolidFood => 'سخت خوراڪ';

  @override
  String get historyTypePump => 'پمپ';

  @override
  String get historyTypeDiaper => 'ڈائپر';

  @override
  String get historyTypeSleep => 'نیند';

  @override
  String get historyTypeWater => 'پانی';

  @override
  String get historyTypeTemperature => 'درجہ حرارت';

  @override
  String get historyTypeGrowth => 'نشوونما';

  @override
  String get historyTypeActivity => 'سرگرمی';

  @override
  String historyMlBottle(String ml) {
    return '$ml ملی لیٹر بوتل';
  }

  @override
  String get historyDefaultSolidFood => 'سخت خوراڪ';

  @override
  String get historyLeftSide => 'بائیں طرف';

  @override
  String get historyRightSide => 'دائیں طرف';

  @override
  String historyMlPumped(String ml) {
    return '$ml ملی لیٹر نکالا گیا';
  }

  @override
  String get historyPumped => 'نکالا گیا';

  @override
  String historySideLabel(String side) {
    return 'سائڈ $side';
  }

  @override
  String get historySleepSession => 'نیند کا سیشن';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursگھنٹے $minutesمنٹ';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesمنٹ';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml ملی لیٹر';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — بخار';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weight کلوگرام · $height سینٹی میٹر';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weight کلوگرام';
  }

  @override
  String historyHeightCm(String height) {
    return '$height سینٹی میٹر';
  }

  @override
  String get helpTipsAppBarTitle => 'مدد اور تجاویز';

  @override
  String get helpTipsAppBarSubtitle => 'پہلے 12 مہینوں کے لیے\nنرم رہنمائی۔';

  @override
  String get helpTipsSearchHint => 'تجاویز تلاش کریں...';

  @override
  String get helpTipsCategoryAll => 'سب';

  @override
  String get helpTipsCategoryFeeding => 'دودھ پلانا';

  @override
  String get helpTipsCategorySleep => 'نیند';

  @override
  String get helpTipsCategoryCrying => 'رونا';

  @override
  String get helpTipsCategoryGrowth => 'نشوونما';

  @override
  String get helpTipsCategoryCare => 'سنڀال';

  @override
  String get helpTipsMostPopularSectionTitle => 'سب سے زیادہ مقبول';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'نیند کی بنیادی باتیں';

  @override
  String get helpTipsViewAllLink => 'سب دیکھیں ›';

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
  String get helpTipsGeneralGuidanceDisclaimer =>
      'صرف عام رہنمائی — ہمیشہ اپنے بچوں کے ڈاکٹر کے مشورے پر عمل کریں۔';

  @override
  String get helpTipsCard1Title => 'کھانا کھلانے کا وقت اور کیا کھلائیں';

  @override
  String get helpTipsCard1Subtitle =>
      '0 سے 12 مہینوں تک سنگ میل پر مبنی کھانا کھلانا۔';

  @override
  String get helpTipsCard1Point1 =>
      '0 تا 6 ماہ: صرف ماں کا دودھ یا فارمولا — پانی، جوس یا کسی سخت غذا کی ضرورت نہیں۔';

  @override
  String get helpTipsCard1Point2 =>
      'نوزائیدہ بچے دن میں 8 سے 12 بار دودھ پیتے ہیں؛ گھڑی کے بجائے بچے کی مانگ پر دودھ پلائیں۔';

  @override
  String get helpTipsCard1Point3 =>
      'تقريباً 6 مهينن جي ڄمار: جڏهن ٻار سهاري سان ويهڻ لڳي ۽ خوراڪ ۾ دلچسپي ڏيکاري ته سخت خوراڪ شروع ڪريو.';

  @override
  String get helpTipsCard1Point4 =>
      'پہلی غذائیں: آئرن سے بھرپور پیوری جیسے فورٹیفائیڈ سیریل، دالیں، اور میش کی ہوئی سبزیاں۔';

  @override
  String get helpTipsCard1Point5 =>
      '6 سے 9 ماہ: دودھ کے ساتھ دن میں 2 سے 3 چھوٹی ٹھوس غذا کی خوراکیں۔';

  @override
  String get helpTipsCard1Point6 =>
      '9 سے 12 ماہ: نرم فنگر فوڈز؛ بچے کو خود کھانا کھانے دیں تاکہ اس کی صلاحیتیں بہتر ہوں۔';

  @override
  String get helpTipsCard1Point7 =>
      '1 سال سے کم عمر بچوں کو شہد نہ دیں اور بچوں کے کھانے میں نمک یا چینی شامل کرنے سے گریز کریں۔';

  @override
  String get helpTipsCard2Title => 'الرجی اور الرجی پیدا کرنے والی غذائیں';

  @override
  String get helpTipsCard2Subtitle =>
      'مونگ پھلی، انڈا اور دودھ کی مصنوعات کو محفوظ طریقے سے متعارف کرانا۔';

  @override
  String get helpTipsCard2Point1 =>
      'تقریباً 6 ماہ کی عمر سے الرجین (مونگ پھلی، انڈا، دودھ کی مصنوعات، گندم، مچھلی) ایک وقت میں ایک متعارف کروائیں۔';

  @override
  String get helpTipsCard2Point2 =>
      'جلد متعارف کرانا حفاظت کرتا ہے — تاخیر کرنے سے الرجی سے بچاؤ نہیں ہوتا۔';

  @override
  String get helpTipsCard2Point3 =>
      'صبح کے وقت تھوڑی مقدار دیں تاکہ آپ دن میں ردعمل پر نظر رکھ سکیں۔';

  @override
  String get helpTipsCard2Point4 =>
      'کوئی اور نئی الرجی والی غذا دینے سے پہلے 2 سے 3 دن انتظار کریں۔';

  @override
  String get helpTipsCard2Point5 =>
      'الرجی کی ہلکی علامات: منہ کے گرد دانے، چھپاکی، یا الٹی — اپنے ڈاکٹر سے رابطہ کریں۔';

  @override
  String get helpTipsCard2Point6 =>
      'سانس لینے میں دشواری، چہرے یا زبان کا سوج جانا، یا سستی طاری ہونا = ہنگامی صورتحال، فوراً مدد حاصل کریں۔';

  @override
  String get helpTipsCard2Point7 =>
      'برداشت کی جانے والی الرجین والی غذائیں باقاعدگی سے دینا جاری رکھیں تاکہ برداشت برقرار رہے۔';

  @override
  String get helpTipsCard3Title => 'دودھ پلانے میں مدد';

  @override
  String get helpTipsCard3Subtitle =>
      'بچے کا دودھ پکڑنا، دودھ کی مقدار، پمپ کرنا، اور چھاتی چھڑانا۔';

  @override
  String get helpTipsCard3Point1 =>
      'دودھ پلانے کا صحیح طریقہ: بچے کا منہ پورا کھلا ہو، ٹھوڑی سینے سے لگی ہو، اور اوپری ہونٹ کے اوپر زیادہ اریاولا نظر آئے.';

  @override
  String get helpTipsCard3Point2 =>
      'دودھ پلاتے وقت تکلیف نہیں ہونی چاہیے — مستقل درد کا مطلب عام طور پر غلط طریقہ ہے۔';

  @override
  String get helpTipsCard3Point3 =>
      'دودھ کی فراہمی مانگ پر منحصر ہے: جتنا زیادہ بچہ دودھ پیئے گا (یا آپ پمپ کریں گے)، اتنا ہی زیادہ دودھ بنے گا۔';

  @override
  String get helpTipsCard3Point4 =>
      'شام کے وقت اور تیزی سے بڑھوتری کے دنوں میں بار بار دودھ پلانے کی توقع رکھیں — یہ عام ہے، دودھ کی کمی نہیں۔';

  @override
  String get helpTipsCard3Point5 =>
      'گیلے ڈائپرز کی کافی تعداد (پانچویں دن کے بعد دن میں 6 یا اس سے زیادہ) اس بات کی بہترین علامت ہے کہ بچے کو پورا دودھ مل رہا ہے۔';

  @override
  String get helpTipsCard3Point6 =>
      'نکالا ہوا دودھ محفوظ کریں: کمرے کے درجہ حرارت پر تقریباً 4 گھنٹے، فریج میں 4 دن، فریزر میں 6 ماہ۔';

  @override
  String get helpTipsCard3Point7 =>
      'آہستہ آہستہ دودھ چھڑائیں — سینے میں درد یا سوجن سے بچنے کے لیے ہر چند دنوں میں ایک فیڈ کم کریں۔';

  @override
  String get helpTipsCard4Title => 'فارمولا فیڈنگ';

  @override
  String get helpTipsCard4Subtitle =>
      'انتخاب، ملانا، محفوظ کرنا، آرام سے بوتل دینا۔';

  @override
  String get helpTipsCard4Point1 =>
      'آئرن سے بھرپور کوئی بھی انفینٹ فارمولا جو آپ کے بچے کے لیے موزوں ہو ٹھیک ہے — مہنگا ہونا بہتر ہونے کی علامت نہیں۔';

  @override
  String get helpTipsCard4Point2 =>
      'ڈبے پر دیے گئے پانی اور پاؤڈر کے تناسب پر ہمیشہ سختی سے عمل کریں؛ اسے کبھی پتلا یا گاڑھا نہ کریں۔';

  @override
  String get helpTipsCard4Point3 =>
      'محفوظ پانی استعمال کریں؛ چھوٹے بچوں کے لیے جہاں تجویز کیا گیا ہو، پانی ابال کر ٹھنڈا کر لیں۔';

  @override
  String get helpTipsCard4Point4 =>
      'دودھ پلانا شروع کرنے کے بعد جو فارمولا کمرے کے درجہ حرارت پر 1 گھنٹے سے زیادہ رکھا رہے، اسے ضائع کر دیں۔';

  @override
  String get helpTipsCard4Point5 =>
      'تیار کردہ بوتلیں فریج میں 24 گھنٹے تک رہ سکتی ہیں — انہیں دو بار کبھی گرم نہ کریں۔';

  @override
  String get helpTipsCard4Point6 =>
      'آرام سے بوتل سے پلانے کی کوشش کریں: بچے کو سیدھا بٹھائیں، بوتل افقی رکھیں، اور بچے کو وقفہ لینے دیں۔';

  @override
  String get helpTipsCard4Point7 =>
      'برانڊ تبديل ڪرڻ سان مشڪل سان ئي روئڻ گهٽبو آهي — تبديل ڪرڻ کان اڳ ڊاڪٽر سان ڳالهايو.';

  @override
  String get helpTipsCard5Title => 'نیند – شیڈول اور محفوظ نیند';

  @override
  String get helpTipsCard5Subtitle =>
      'عمر کے حساب سے گھنٹے، دن کی نیند، رات میں جاگنا، محفوظ نیند کے اصول۔';

  @override
  String get helpTipsCard5Point1 =>
      'محفوظ نیند کا اصول: اکیلے، پیٹھ کے بل، پالنے میں — ہر نیند میں، ہر بار۔';

  @override
  String get helpTipsCard5Point2 =>
      'پالنے کو خالی رکھیں: پہلے سال میں کوئی تکیہ، کمبل، سائیڈ پروٹیکٹر یا نرم کھلونے نہ ہوں۔';

  @override
  String get helpTipsCard5Point3 =>
      'نوزائیدہ بچے مختصر وقفوں میں 14-17 گھنٹے سوتے ہیں؛ 6 ماہ تک بہت سے بچے طویل راتیں سونے لگتے ہیں۔';

  @override
  String get helpTipsCard5Point4 =>
      'گھڑی کو نہیں بلکہ جاگنے کے اوقات کو دیکھیں — حد سے زیادہ تھکا ہوا بچہ سونے کے لیے زیادہ مزاحمت کرتا ہے۔';

  @override
  String get helpTipsCard5Point5 =>
      'سونے کا ایک مختصر، مستقل روٹین (غسل، دودھ، لوری) اس بات کا اشارہ ہے کہ نیند آنے والی ہے۔';

  @override
  String get helpTipsCard5Point6 =>
      'پہلے سال کے دوران رات کو جاگنا معمول کی بات ہے — یہ آہستہ آہستہ کم ہوجاتے ہیں۔';

  @override
  String get helpTipsCard5Point7 =>
      'کم از کم پہلے 6 ماہ کے لیے کمرہ شیئر کریں (بستر نہیں)۔';

  @override
  String get helpTipsCard6Title => 'رونے کی وجوہات کو سمجھنا';

  @override
  String get helpTipsCard6Subtitle => 'رونے کی اقسام اور پرسکون کرنے کے طریقےـ';

  @override
  String get helpTipsCard6Point1 =>
      'بھوک کا رونا تالابند اور تیز ہوتا جاتا ہے؛ درد کا رونا اچانک اور اونچی آواز میں ہوتا ہے۔';

  @override
  String get helpTipsCard6Point2 =>
      'چیک لسٹ چیک کریں: بھوک → ڈائپر → تھکاوٹ → بہت گرم/ٹھنڈا → آرام کی ضرورت۔';

  @override
  String get helpTipsCard6Point3 =>
      'پانچ \'S\' زیادہ تر بچوں کو پرسکون کرتے ہیں: لپیٹنا، سائیڈ پر پکڑنا، شش کی آواز نکالنا، ہلانا، چوسنا۔';

  @override
  String get helpTipsCard6Point4 =>
      'شام کے وقت رونے کا دورانیہ تقریباً 6 ہفتوں پر عروج پر ہوتا ہے اور 3 سے 4 ماہ میں کم ہو جاتا ہے۔';

  @override
  String get helpTipsCard6Point5 =>
      'کولک = صحت مند بچے میں ہفتے میں 3+ دن، 3+ گھنٹے رونا — یہ گزر جاتا ہے، اس میں آپ کا کوئی قصور نہیں۔';

  @override
  String get helpTipsCard6Point6 =>
      'بچّے کو محفوظ طریقے سے لٹا کر 5 منٹ کا وقفہ لینا بالکل ٹھیک ہے۔';

  @override
  String get helpTipsCard6Point7 =>
      'رونے کی آواز غیر معمولی، کمزور یا بخار کے ساتھ ہو؟ اپنے ماہرِ اطفال سے رابطہ کریں۔';

  @override
  String get helpTipsCard7Title => 'نشوونما کے سنگِ میل';

  @override
  String get helpTipsCard7Subtitle => 'وزن، قد، اور سر کے گھیر کے اہداف۔';

  @override
  String get helpTipsCard7Point1 =>
      'زیادہ تر بچے 2 ہفتوں تک پیدائشی وزن دوبارہ حاصل کر لیتے ہیں اور ~5 ماہ میں اسے دگنا کر لیتے ہیں۔';

  @override
  String get helpTipsCard7Point2 =>
      'کسی ایک نمبر سے زیادہ اپنے بچّے کے اپنے نشوونما کے گراف کی پیروی کرنا اہم ہے۔';

  @override
  String get helpTipsCard7Point3 =>
      'ہر معائنے پر وزن، لمبائی اور سر کا گھیر ریکارڈ کریں۔';

  @override
  String get helpTipsCard7Point4 =>
      'تیز نشوونما کے دوران بڑی تبدیلیاں آتی ہیں: ~3 ہفتے، 6 ہفتے، 3 ماہ، 6 ماہ۔';

  @override
  String get helpTipsCard7Point5 =>
      'نشوونما کا دائرہ کار وسیع ہے — 6 سے 11 ماہ کے درمیان کسی بھی وقت گھٹنوں کے بل چلنا معمول کی بات ہے۔';

  @override
  String get helpTipsCard7Point6 =>
      'وقت کے ساتھ گراف دیکھنے کے لیے ٹریکر میں پیمائش درج کریں۔';

  @override
  String get helpTipsCard7Point7 =>
      'دو پرسنٹائل لائنوں کا اوپر یا نیچے جانا؟ اپنے ڈاکٹر سے بات کرنا ضروری ہے۔';

  @override
  String get helpTipsCard8Title => 'دانت نکلنا';

  @override
  String get helpTipsCard8Subtitle =>
      'علامات، تسکین، اور کیا دانت نکلنے کی علامت *نہیں* ہے۔';

  @override
  String get helpTipsCard8Point1 =>
      'پہلا دانت عام طور پر 4 سے 10 ماہ کے درمیان نکلتا ہے (یہ ایک طویل عام وقفہ ہے)۔';

  @override
  String get helpTipsCard8Point2 =>
      'اصل نشانيون: وات مان پاڻي وھڻ، ھر شيءِ چٻڻ، مھارون سُڄڻ، ۽ ھلڪي بيچيني.';

  @override
  String get helpTipsCard8Point3 =>
      'دانت نکلنا *نہیں* ہے: تیز بخار، اسہال، دانے — ایسی صورت میں ڈاکٹر سے رجوع کریں۔';

  @override
  String get helpTipsCard8Point4 =>
      'ٹھنڈے (جیسے کہ منجمد نہ ہوں) ٹیتر یا چبانے کے لیے صاف ٹھنڈے کپڑے سے تسکین دیں۔';

  @override
  String get helpTipsCard8Point5 =>
      'دانت نکلنے والے جیلز/ہار سے پرہیز کریں — ان میں حقیقی خطرات ہیں اور فائدہ کم ہے۔';

  @override
  String get helpTipsCard8Point6 =>
      'پہلے دانت سے ہی فلورائیڈ ٹوتھ پیسٹ کی چاول کے دانے جتنی مقدار کے ساتھ برش کرنا شروع کریں۔';

  @override
  String get helpTipsCard9Title => 'نہلانا اور جلد کی دیکھ بھال';

  @override
  String get helpTipsCard9Subtitle =>
      'وھنجارڻ جي فريڪوئنسي، ناف جي سنڀال، خشڪ چمڙي.';

  @override
  String get helpTipsCard9Point1 =>
      'چھوٹے بچوں کے لیے ہفتے میں 2 سے 3 بار نہلانا کافی ہے — روزانہ نہلانے سے جلد خشک ہو جاتی ہے۔';

  @override
  String get helpTipsCard9Point2 =>
      'ناف کا کات گرنے تک (1 سے 3 ہفتے) اسپنچ باتھ دیں؛ کات کو خشک رکھیں۔';

  @override
  String get helpTipsCard9Point3 =>
      'پانی کا درجہ حرارت ~37–38°C — ہمیشہ پہلے اپنی کلائی یا کہنی سے چیک کریں۔';

  @override
  String get helpTipsCard9Point4 =>
      'بچے کو پانی میں ایک لمحے کے لیے بھی اکیلا نہ چھوڑیں۔';

  @override
  String get helpTipsCard9Point5 =>
      'نہانے کے بعد بغیر خوشبو کا موائسچرائزر خشک یا اتری ہوئی جلد کے لیے مددگار ہوتا ہے۔';

  @override
  String get helpTipsCard9Point6 =>
      'بچوں کے دانے (ایکنی) اور ہلکی کریڈل کیپ عام بات ہے اور خود بخود ختم ہو جاتی ہے۔';

  @override
  String get helpTipsCard10Title => 'ڈائپر بدلنے کے بنیادی اصول';

  @override
  String get helpTipsCard10Subtitle =>
      'ڈائپر بدلنے کی فریکوئینسی، ریش سے بچاؤ اور دیکھ بھال۔';

  @override
  String get helpTipsCard10Point1 =>
      'نوزائیدہ بچوں کے پہلے ہفتوں میں دن بھر میں 6 سے 10 بار ڈائپر بدلنے کی توقع رکھیں۔';

  @override
  String get helpTipsCard10Point2 =>
      'ہر بار پاخانہ کرنے کے فوراً بعد ڈائپر بدلیں؛ رات کو، فیڈ کے وقت ڈائپر بدلنا کافی ہے جب تک کہ وہ گندا نہ ہو۔';

  @override
  String get helpTipsCard10Point3 =>
      'ریش سے بچاؤ: فوراً ڈائپر بدلیں، تھپتھپا کر خشک کریں، اور روزانہ کچھ دیر بچے کو بغیر ڈائپر کے رکھیں۔';

  @override
  String get helpTipsCard10Point4 =>
      'ڳاڙھائي ڏسڻ تي زنڪ-آڪسائيڊ جي ٿلھي ڪريم لڳايو.';

  @override
  String get helpTipsCard10Point5 =>
      'ایسا ریش جو گہرا سرخ ہو، دانے بنے ہوں، یا 3 دن سے زیادہ رہے، اسے ڈاکٹر کو دکھانا ضروری ہے۔';

  @override
  String get helpTipsCard10Point6 =>
      'صفائی ہمیشہ آگے سے پیچھے کی طرف کریں، خاص طور پر بچیوں کے لیے۔';

  @override
  String get helpTipsCard11Title => 'پیٹ کے بل لیٹنا اور کھیل';

  @override
  String get helpTipsCard11Subtitle => 'مضبوط گردن اور ذہین دماغ کی تعمیر۔';

  @override
  String get helpTipsCard11Point1 =>
      'پہلے دن سے پیٹ کے بل لٹانے کی مشق شروع کریں: 2 سے 3 منٹ، دن میں چند بار، بشرطیکہ بچہ جاگ رہا ہو اور نگرانی کی جا رہی ہو۔';

  @override
  String get helpTipsCard11Point2 =>
      '2 سے 3 ماہ کی عمر تک اسے بڑھا کر دن بھر میں کل 15 سے 30 منٹ تک لے جائیں۔';

  @override
  String get helpTipsCard11Point3 =>
      'بچہ پسند نہیں کرتا؟ اپنے سینے پر بچے کو پیٹ کے بل لٹا کر کوشش کریں یا بازوؤں کے نیچے تولیہ لپیٹ کر رکھیں۔';

  @override
  String get helpTipsCard11Point4 =>
      'اپنے بچے سے باتیں کرنا، گنگنانا اور کتابیں پڑھنا دماغ کی نشوونما کا سب سے بہترین \"کھلونا\" ہے۔';

  @override
  String get helpTipsCard11Point5 =>
      'زیادہ کنٹراسٹ والے پیٹرن نوزائیدہ بچوں کو متوجہ کرتے ہیں؛ مہنگے کھلونوں کے مقابلے میں گھر کی عام اشیاء زیادہ بہتر ہیں۔';

  @override
  String get helpTipsCard11Point6 =>
      '18 ماہ سے کم عمر کے بچوں کے لیے اسکرین کا استعمال ممنوع ہے (خاندان کے ساتھ ویڈیو کالز ٹھیک ہیں)۔';

  @override
  String get helpTipsCard12Title => 'ڈاکٹر سے کب رابطہ کریں';

  @override
  String get helpTipsCard12Subtitle =>
      'خطرے کی وہ علامتیں جو ہر والدین کو معلوم ہونی چاہئیں۔';

  @override
  String get helpTipsCard12Point1 =>
      '3 ماہ سے کم عمر کا بچہ اور بخار 38°C (100.4°F) یا اس سے زیادہ ہو: فوراً رابطہ کریں — دن ہو یا رات۔';

  @override
  String get helpTipsCard12Point2 =>
      'سانس لینے میں دشواری، نیلے ہونٹ، یا ہر سانس کے ساتھ گھرگھراہٹ کی آواز = ہنگامی صورتحال۔';

  @override
  String get helpTipsCard12Point3 =>
      'ڈی ہائیڈریشن (پانی کی کمی) کی علامات: گیلے ڈائپرز کا کم ہونا، آنسو نہ آنا، سر کا نرم حصہ اندر بیٹھ جانا۔';

  @override
  String get helpTipsCard12Point4 =>
      'لگاتار کئی بار فیڈ نہ لینا، یا ہر چیز الٹی کر دینا (خاص طور پر سبز رنگ کی الٹی)۔';

  @override
  String get helpTipsCard12Point5 =>
      'غیر معمولی طور پر ڈھیلا پڑ جانا، اٹھانے میں مشکل ہونا، یا ایسا رونا جو چپ نہ ہو سکے۔';

  @override
  String get helpTipsCard12Point6 =>
      'ایک ایسا خارش جو گلاس سے دبانے پر بھی مدہم نہ ہو۔';

  @override
  String get helpTipsCard12Point7 =>
      'اپنی جبلت پر بھروسہ رکھیں — آپ اپنے بچے کو سب سے بہتر جانتی ہیں، ڈاکٹر کو تکلیف دینا کبھی بھی \"پریشان کن\" نہیں ہوتا۔';

  @override
  String get helpfulVideosScreenTitle => 'مددگار ویڈیوز';

  @override
  String get helpfulVideosSubtitle =>
      'نئے والدین کے لیے یوٹیوب کے منتخب موضوعات';

  @override
  String get helpfulVideosWatchOnYoutube => 'یوٹیوب پر دیکھیں';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'یوٹیوب نہیں کھول سکا۔ کیا یہ انسٹال ہے؟';

  @override
  String get helpfulVideosUnableToConnect => 'لنڪ کولڻ ۾ ناڪاميابي.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'دودھ پلانا';

  @override
  String get helpfulVideosGoodLatchTitle =>
      'بچے کو صحیح طریقے سے دودھ پلانے کا طریقہ';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'ایک گہرے لچ کو حاصل کرنے کے لیے مرحلہ وار گائیڈ جو نپل کے درد کو روکتی ہے اور دودھ کی موثر ترسیل کو یقینی بناتی ہے۔';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'ماں کے دودھ کی مقدار میں اضافہ';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'دودھ کی پیداوار بڑھانے کے لیے سائنسی بنیادوں پر ثابت شدہ تجاویز جن میں دودھ پلانے کی فریکوئینسی اور پوزیشننگ شامل ہیں۔';

  @override
  String get helpfulVideosPositionsTitle => 'دودھ پلانے کے طریقے';

  @override
  String get helpfulVideosPositionsDescription =>
      'کریڈل ہولڈ، کراس کریڈل، فٹ بال ہولڈ اور سائیڈ لائینگ — اپنے لیے سب سے آرام دہ پوزیشن تلاش کریں۔';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'بریسٹ پمپ کا استعمال اور دودھ محفوظ کرنا';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'بریسٹ پمپ کو مؤثر طریقے سے استعمال کرنے کا طریقہ اور نکالے گئے دودھ کو محفوظ طریقے سے رکھنے کی ہدایات۔';

  @override
  String get helpfulVideosCategoryBabyMassage => 'بچے کی مالش';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'تیل کے ساتھ روایتی بچوں کی مالش';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'ناریل یا تل کے تیل کا استعمال کرتے ہوئے روایتی مالش کی تکنیک — جو لگاؤ، نشوونما اور نیند کو فروغ دیتی ہے۔';

  @override
  String get helpfulVideosColicMassageTitle =>
      'پیٹ کے درد (کولک) سے نجات کے لیے مالش';

  @override
  String get helpfulVideosColicMassageDescription =>
      'پیٹ کی ہلکی مالش جو بچوں میں پھنسی ہوئی گیس اور درد کو دور کرنے میں مدد کرتی ہے۔';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'بچے کی پورے جسم کی مالش کا طریقہ';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'نوزائیدہ اور چھوٹے بچوں کے لیے سر سے پاؤں تک مالش کا مکمل طریقہ — محفوظ اور پرسکون۔';

  @override
  String get helpfulVideosCategorySleepTraining => 'نیند کی تربیت';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'سونے کے وقت کا معمول ترتیب دینا';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'ایک مستقل اور پرسکون سونے کا معمول کیسے بنایا جائے جو آپ کے بچے کے دماغ کو سونے کا اشارہ دے۔';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'محفوظ نیند کی ہدایات (SIDS سے بچاؤ)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP کی محفوظ نیند کی سفارشات — پیٹھ کے بل سُلانا، سخت سطح، ایک کمرے میں سونا اور بہت کچھ۔';

  @override
  String get helpfulVideosWakeWindowsTitle => 'جاگنے کے دورانیے کو سمجھنا';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'بچے کی عمر کے مطابق جاگنے کے اوقات کے ذریعے دن کی نیند کا وقت کیسے مقرر کریں تاکہ بچہ زیادہ تھکے نہیں اور رات کو بار بار نہ جاگے۔';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'نیند سکھانے کے نرم طریقے';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'فربر طریقہ، فیڈنگ کا طریقہ، اور بغیر رلائے نیند سکھانے کے طریقوں کا تعارف — ان کے فوائد، نقصانات اور صحیح انتخاب کا طریقہ۔';

  @override
  String get helpfulVideosCategorySoothingCrying => 'رونے کو پرسکون کرنا';

  @override
  String get helpfulVideosFiveSTitle => 'ہاروی کارپ کے پرسکون کرنے کے 5 طریقے';

  @override
  String get helpfulVideosFiveSDescription =>
      'swaddle, سائیڈ/پیٹ کے بل لیٹانا، شش کرنا، جھلانا، چوسنا — روتے ہوئے نو مولود کو جلدی پرسکون کرنے کا آزمودہ طریقہ۔';

  @override
  String get helpfulVideosSwaddleTitle => 'نومولود کو کپڑے میں لپیٹنے کا طریقہ';

  @override
  String get helpfulVideosSwaddleDescription =>
      'لپیٹنے کی درست تکنیک جو بچے کو آرام دہ، محفوظ اور ڈھیلے ہوئے بغیر زیادہ دیر تک سونے میں مدد دیتی ہے۔';

  @override
  String get helpfulVideosColicTitle => 'پیٹ کے درد (کولک) کو سمجھنا';

  @override
  String get helpfulVideosColicDescription =>
      'کولک کیا ہے، اس کی کیا وجوہات ہیں، اور اس شدید رونے کو کم کرنے میں مددگار ثابت ہونے والی سائنسی حکمت عملی۔';

  @override
  String get helpfulVideosBabywearingTitle =>
      'بچے کو ساتھ باندھ کر رکھنا (Babywearing) تاکہ وہ چپ ہو جائے';

  @override
  String get helpfulVideosBabywearingDescription =>
      'بچے کو کیریئر میں ساتھ رکھنے سے رونا کیسے کم ہوتا ہے، اس کی نشوونما میں مدد ملتی ہے، اور آپ کے ہاتھ بھی آزاد رہتے ہیں۔';

  @override
  String get helpfulVideosCategoryFirstFoods => 'پہلی غذائیں';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      '6 مہینے کی عمر میں ٹھوس غذا کا آغاز';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'ٹھوس غذا کے لیے آمادگی کی علامات، پہلے کیا کھلائیں، اور نئے ذائقے محفوظ طریقے سے کیسے متعارف کروائیں۔';

  @override
  String get helpfulVideosBlwTitle => 'بیبی لیڈ وینگ (BLW) گائیڈ';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW کا تعارف — پیوری کے بجائے شروع سے نرم انگلی جیسی غذائیں دینا، اور اسے محفوظ طریقے سے کرنے کا طریقہ۔';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'بچے کے لیے پہلی ہندوستانی غذائیں';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'کھچڑی، دال کا پانی، راگی کا دلیہ، اور دیگر روایتی ہندوستانی غذائیں جو پہلی بار کھانے والے بچوں کے لیے بہترین ہیں۔';

  @override
  String get helpfulVideosAllergensTitle =>
      'الرجی پیدا کرنے والی غذائیں محفوظ طریقے سے متعارف کرانا';

  @override
  String get helpfulVideosAllergensDescription =>
      'الرجی کے خطرے کو کم کرنے کے لیے اہم الرجینز (مونگ پھلی، انڈے، دودھ کی مصنوعات، مچھلی) کب اور کیسے متعارف کروائیں۔';

  @override
  String get reassuranceMsgOverwhelmed =>
      'ہر والدین کو کبھی نہ کبھی دباؤ محسوس ہوتا ہے۔';

  @override
  String get reassuranceMsgNotPerfect =>
      'آپ کو بہترین ہونے کی ضرورت نہیں ہے — بس موجود رہیں۔';

  @override
  String get reassuranceMsgAskForHelp => 'مدد مانگنا طاقت کی علامت ہے۔';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'آپ کا بچہ جانتا ہے کہ آپ اس سے محبت کرتے ہیں۔';

  @override
  String get reassuranceMsgPhaseWillPass => 'یہ وقت بھی گزر جائے گا۔';

  @override
  String get reassuranceMsgRestWhenYouCan => 'جب موقع ملے، آرام کریں۔';

  @override
  String get reassuranceMsgYouAreEnough => 'آپ جتنے بھی ہیں، بہترین ہیں۔';

  @override
  String get reassuranceMsgTrustInstincts => 'اپنی جبلت پر بھروسہ کریں۔';

  @override
  String get reassuranceMsgOkayToCry => 'رو لینا بھی بالکل ٹھیک ہے۔';

  @override
  String get reassuranceMsgNotAlone => 'آپ اکیلے نہیں ہیں۔';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'آپ کا فکر مند ہونا اس بات کا ثبوت ہے کہ آپ ایک اچھے والدین ہیں۔';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'کمال سے زیادہ ہر روز کی پیشرفت اہم ہے۔';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 مفت ذہنی صحت کی ہیلپ لائن — دن ہو یا رات، کسی بھی وقت کال کریں۔';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'مفت نفسياتي ڪائونسلنگ — سومر-ڇنڇر، صبح 8 کان رات 10 تائين.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi هيلپ لائن';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'جذباتی تعاون اور خودکشی سے بچاؤ — پیر تا جمعہ، صبح 8 بجے سے رات 10 بجے تک۔';

  @override
  String get reassuranceAppBarTitle => 'آپ بہت اچھا کام کر رہے ہیں';

  @override
  String get reassuranceSupportHelplinesTitle => 'مددگار ہیلپ لائنز';

  @override
  String get reassuranceMoreRemindersTitle => 'مزید یاد دہانیاں';

  @override
  String get reassuranceReminderForYouLabel => 'آپ کے لیے ایک یاد دہانی';

  @override
  String get reassuranceTapForNextLabel => 'اگلے پیغام کے لیے ٹیپ کریں';

  @override
  String get reassuranceBreathingExerciseTitle => 'سانس لینے کی ورزش';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'اپنے اعصابی نظام کو پرسکون کرنے کے لیے 4-4-4 باکس بریتھنگ';

  @override
  String get reassuranceReadyLabel => 'تیار';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'سانس اندر لیں';

  @override
  String get reassuranceBreathPhaseHold => 'روکے رکھیں';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'سانس باہر نکالیں';

  @override
  String get reassuranceBreathPhaseRest => 'آرام کریں';

  @override
  String get reassuranceBreathChipIn => 'اندر';

  @override
  String get reassuranceBreathChipHold => 'ہولڈ';

  @override
  String get reassuranceBreathChipOut => 'باہر';

  @override
  String get reassuranceStopExerciseButton => 'ورزش بند کریں';

  @override
  String get reassuranceStartBreathingButton => 'سانس لینے کی مشق شروع کریں';

  @override
  String get reassuranceCallButton => 'کال کریں';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'مکمل ہونے والے چکر: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number کے لیے ڈائلر نہیں کھولا جا سکا';
  }

  @override
  String get waterTrackerAppBarTitle => 'پانی کا ٹریکر';

  @override
  String get waterTrackerAppBarSubtitle => 'پاڻ کي هائيڊريٽيڊ رکو.';

  @override
  String get waterTrackerTodaysLogTitle => 'آج کا ریکارڈ';

  @override
  String get waterTrackerErrorLoadingData => 'ڈیٹا لوڈ کرنے میں خرابی';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml ملی لیٹر';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '$goal ملی لیٹر ہدف کا';
  }

  @override
  String get waterTrackerQuickAddTitle => 'فوراً شامل کریں';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml ملی لیٹر';
  }

  @override
  String get waterTrackerSaveError =>
      'محفوظ نہیں ہو سکا — اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get vaccinationAgeBirth => 'پیدائش';

  @override
  String get vaccinationAge6Weeks => '6 ہفتے';

  @override
  String get vaccinationAge10Weeks => '10 ہفتے';

  @override
  String get vaccinationAge14Weeks => '14 ہفتے';

  @override
  String get vaccinationAge6Months => '6 ماہ';

  @override
  String get vaccinationAge9Months => '9 ماہ';

  @override
  String get vaccinationAge12Months => '12 ماہ';

  @override
  String get vaccinationAge15Months => '15 ماہ';

  @override
  String get vaccinationAge18Months => '18 ماہ';

  @override
  String get vaccinationAge2Years => '2 سال';

  @override
  String get vaccinationAge4To6Years => '4–6 سال';

  @override
  String get vaccinationScheduleTitle => 'ویکسینیشن شیڈول';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'بچوں کی حفاظتی ویکسین کے مراحل کو ٹریک کریں۔';

  @override
  String get vaccinationSetupBabyFirstTitle => 'پہلے بچے کی تفصیلات درج کریں';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'اپنے بچے کی تاریخ پیدائش درج کریں تاکہ ہم آپ کے لیے ویکسینیشن کا ذاتی شیڈول تیار کر سکیں۔';

  @override
  String get vaccinationAppBarTitle => 'ویکسینیشن';

  @override
  String get vaccinationAppBarSubtitle =>
      'اپنے بچے کی ویکسین کو ٹریک کریں اور محفوظ رہیں';

  @override
  String get vaccinationOnTrackTitle => 'آپ کا شیڈول بالکل درست ہے';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ویکسینز کی تاخیر ہو چکی ہے',
      one: '1 ویکسین کی تاخیر ہو چکی ہے',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'فی الحال کوئی ویکسین التوا کا شکار نہیں۔';

  @override
  String get vaccinationConsultPediatricianBody =>
      'براہ کرم اپنے بچوں کے ڈاکٹر (پیڈیاٹریشن) سے رجوع کریں۔';

  @override
  String get vaccinationGivenLabel => 'دی گئی ویکسینز';

  @override
  String get vaccinationCompletedLabel => 'مکمل ہو گیا';

  @override
  String get vaccinationAgeGroupsTitle => 'عمر کے گروپس';

  @override
  String get vaccinationTrackByAgeSubtitle => 'عمر کے لحاظ سے ویکسین ٹریک کریں';

  @override
  String get vaccinationSearchHint => 'ویکسین یا بیماری تلاش کریں...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'اس عمر کے گروپ میں کوئی ویکسین نہیں ہے۔';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" کے لیے کوئی نتیجہ نہیں ملا۔';
  }

  @override
  String get vaccinationDueOnLabel => 'آخری تاریخ';

  @override
  String get vaccinationStatusLabel => 'حالت';

  @override
  String get vaccinationStatusDone => 'ہو گیا';

  @override
  String get vaccinationStatusOverdue => 'تاخیر کا شکار';

  @override
  String get vaccinationStatusUpcoming => 'آنے والا';

  @override
  String get vaccinationNotesLabel => 'نوٹس';

  @override
  String get vaccinationAddNoteLabel => 'نوٹ شامل کریں';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title غیر نشان زد ہو گیا';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title مکمل نشان زد ہو گیا';
  }

  @override
  String get vaccinationUndoButton => 'واپس لیں';

  @override
  String get vaccinationMarkDoneButton => 'مکمل نشان زد کریں';

  @override
  String get vaccinationStatusCompleted => 'مکمل';

  @override
  String get vaccinationStatusDueNow => 'ابھی واجب ہے';
}
