// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'هل تود الخروج من التطبيق؟';

  @override
  String get shellExitAppBody => 'هل أنت متأكد من رغبتك في الخروج من OneBaby؟';

  @override
  String get shellCancelButton => 'إلغاء';

  @override
  String get shellExitButton => 'خروج';

  @override
  String get shellNavHome => 'الرئيسية';

  @override
  String get shellNavCry => 'البكاء';

  @override
  String get shellNavSleep => 'النوم';

  @override
  String get shellNavRemind => 'التذكيرات';

  @override
  String get shellNavProfile => 'الملف الشخصي';

  @override
  String get splashWordmarkOne => 'وان ';

  @override
  String get splashWordmarkBaby => 'بيبي';

  @override
  String get splashTagline => 'رعاية ذكية للطفل باستخدام الذكاء الاصطناعي';

  @override
  String get splashLoading => 'جاري التحميل...';

  @override
  String get toolCryAnalyzerTitle => 'محلل البكاء';

  @override
  String get toolCryAnalyzerDescription =>
      'افهم سبب بكاء طفلك باستخدام الذكاء الاصطناعي.';

  @override
  String get toolSleepPredictionTitle => 'توقع النوم';

  @override
  String get toolSleepPredictionDescription =>
      'توقع نافذة النوم القادمة لطفلك بذكاء.';

  @override
  String get toolTrackerTitle => 'المتتبع';

  @override
  String get toolTrackerDescription =>
      'سجل الرضاعة، النوم، الحفاضات، ومخططات النمو.';

  @override
  String get toolVaccinationTitle => 'متتبع التطعيمات';

  @override
  String get toolVaccinationDescription => 'جدول التطعيمات ومتابعة إتمامها.';

  @override
  String get toolDietChartTitle => 'جدول تغذية الطفل';

  @override
  String get toolDietChartDescription =>
      'إدخال الأطعمة المناسبة لعمر طفلك وخطط التغذية.';

  @override
  String get toolUsefulTipsTitle => 'نصائح مفيدة';

  @override
  String get toolUsefulTipsDescription =>
      'نصائح تربوية موثوقة مرتبة حسب العمر.';

  @override
  String get toolMythbustersTitle => 'تصحيح المفاهيم';

  @override
  String get toolMythbustersDescription =>
      'كشف الخرافات الشائعة حول رعاية الأطفال.';

  @override
  String get toolHealthRecordsTitle => 'السجلات الصحية';

  @override
  String get toolHealthRecordsDescription => 'سجلات صحية إلكترونية لطفلك.';

  @override
  String get toolRemindersTitle => 'التذكيرات';

  @override
  String get toolRemindersDescription => 'جدولة وإدارة تذكيرات الطفل.';

  @override
  String get toolSoundsTitle => 'الأصوات';

  @override
  String get toolSoundsDescription => 'ضوضاء بيضاء وتهويدات لتهدئة طفلك.';

  @override
  String get toolCommunityChatTitle => 'دردشة المجتمع';

  @override
  String get toolCommunityChatDescription =>
      'تواصل وشارك تجاربك مع أولياء أمور آخرين.';

  @override
  String get toolMemoriesTitle => 'الذكريات';

  @override
  String get toolMemoriesDescription => 'وثق الإنجازات واللحظات الثمينة.';

  @override
  String get toolMilestonesTitle => 'الإنجازات';

  @override
  String get toolMilestonesDescription =>
      'احتفل بكل خطوة صغيرة (أول ابتسامة، جلوس، حبو...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'الميزات المتاحة';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count وحدات مخصصة';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'لا توجد وحدات تطابق \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'جميع الأدوات';

  @override
  String get allToolsScreenSubtitle =>
      'استكشف الاختصارات وميزات\nالتربية المخصصة.';

  @override
  String get allToolsSearchHint => 'البحث عن اختصارات...';

  @override
  String get allToolsUtilityTag => 'أدوات';

  @override
  String get milestonesScreenTitle => 'الإنجازات';

  @override
  String get milestonesScreenSubtitle => 'احتفل بكل خطوة صغيرة ❤';

  @override
  String get milestoneProgressHeading => 'تقدم الإنجازات';

  @override
  String get milestonesHeroTitle => 'تتبع لحظات طفلك المميزة';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'الإنجازات المحققة';

  @override
  String get milestonesNoNeedToTypeTitle => 'لا حاجة للكتابة!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'فقط اضغط عند حدوث الأمر. وسنقوم بتسجيل التاريخ لك.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days يوم';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months شهر $days يوم';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يومًا',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks أسابيع',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months أشهر',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سنوات',
      one: 'سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سنوات',
      one: 'سنة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months أشهر',
      one: 'شهر واحد',
    );
    return '$_temp0 و $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'لم يحدث بعد';

  @override
  String get milestoneMarkAsDoneButton => 'تحديد كإنجاز';

  @override
  String get milestoneFirstSmileTitle => 'أول ابتسامة';

  @override
  String get milestoneFirstSmileSubtitle => 'الابتسام لأول مرة';

  @override
  String get milestoneFirstLaughTitle => 'أول ضحكة';

  @override
  String get milestoneFirstLaughSubtitle => 'الضحك بصوت عالٍ';

  @override
  String get milestoneRollsOverTitle => 'التقلب';

  @override
  String get milestoneRollsOverSubtitle => 'التقلب من البطن إلى الظهر';

  @override
  String get milestoneFirstSitTitle => 'أول جلوس';

  @override
  String get milestoneFirstSitSubtitle => 'الجلوس بدون دعم';

  @override
  String get milestoneFirstCrawlTitle => 'أول حبو';

  @override
  String get milestoneFirstCrawlSubtitle => 'الحبو على اليدين والركبتين';

  @override
  String get milestoneFirstStandTitle => 'أول وقوف';

  @override
  String get milestoneFirstStandSubtitle => 'الوقوف مع دعم';

  @override
  String get milestoneWaveByeTitle => 'التلويح بالوداع';

  @override
  String get milestoneWaveByeSubtitle => 'التلويح باليد للوداع';

  @override
  String get milestoneFirstClapTitle => 'أول تصفيق';

  @override
  String get milestoneFirstClapSubtitle => 'التصفيق باليدين';

  @override
  String get milestoneFirstWordTitle => 'أول كلمة';

  @override
  String get milestoneFirstWordSubtitle => 'نطق أول كلمة';

  @override
  String get milestoneFirstStepsTitle => 'أول خطوات';

  @override
  String get milestoneFirstStepsSubtitle => 'المشي بدون دعم';

  @override
  String get trackerAppBarTitle => 'متتبع الطفل';

  @override
  String get trackerAppBarSubtitle => 'تتبع · رعاية · نمو';

  @override
  String get trackerLogsButton => 'السجلات';

  @override
  String get trackerUndoButton => 'تراجع';

  @override
  String get trackerSectionFeed => 'الرضاعة';

  @override
  String trackerCountToday(int count) {
    return '$count اليوم';
  }

  @override
  String get trackerBreastfeedingHeading => 'الرضاعة الطبيعية';

  @override
  String get trackerBottleSolidHeading => 'الرضاعة والطعام الصلب';

  @override
  String get updateRequiredTitle => 'حدّث One Baby';

  @override
  String get updateRequiredBody =>
      'هذا الإصدار قديم. يرجى التحديث لمواصلة استخدام One Baby — لن يستغرق سوى لحظة.';

  @override
  String get updateRequiredButton => 'حدّث الآن';

  @override
  String get updateRequiredStoreError =>
      'تعذّر فتح المتجر. يرجى البحث عن One Baby في Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'الرضاعة\nمن اليسار';

  @override
  String get trackerBreastfeedingRight => 'الرضاعة\nمن اليمين';

  @override
  String get trackerTapToStop => 'اضغط للإيقاف';

  @override
  String get trackerTapToStart => 'اضغط للبدء';

  @override
  String get trackerTapToLog => 'اضغط للتسجيل';

  @override
  String get trackerLabelBottle => 'رضاعة صناعية';

  @override
  String get trackerLabelSolidFood => 'طعام صلب';

  @override
  String get trackerLabelSolid => 'صلب';

  @override
  String get trackerLabelDiaper => 'حفاض';

  @override
  String get trackerLabelSleep => 'نوم';

  @override
  String get trackerLabelPump => 'شفط';

  @override
  String get trackerLabelTemperature => 'درجة الحرارة';

  @override
  String get trackerPumpUppercase => 'شفط';

  @override
  String get trackerPumpingInProgress => 'جاري الشفط...';

  @override
  String get trackerDiaperUppercase => 'حفاض';

  @override
  String get trackerSleepUppercase => 'نوم';

  @override
  String get trackerAwake => 'مستيقظ';

  @override
  String get trackerSleepingEllipsis => 'نائم...';

  @override
  String get trackerBabyIsSleepingNow => 'الطفل نائم الآن';

  @override
  String get trackerBabyIsCurrentlyAwake => 'الطفل مستيقظ حالياً';

  @override
  String get trackerStartSleepButton => 'بدء النوم';

  @override
  String get trackerStopSleepButton => 'إيقاف النوم';

  @override
  String get trackerGrowthUppercase => 'النمو';

  @override
  String get trackerGrowthMetricWeight => 'الوزن';

  @override
  String get trackerGrowthMetricHeight => 'الطول';

  @override
  String get trackerGrowthMetricHead => 'الرأس';

  @override
  String get trackerHeadCircumference => 'محيط الرأس';

  @override
  String get trackerLatestEntry => 'آخر إدخال';

  @override
  String get trackerTemperatureUppercase => 'درجة الحرارة';

  @override
  String get trackerTempStatusLow => 'منخفضة';

  @override
  String get trackerTempStatusHigh => 'مرتفعة';

  @override
  String get trackerTempStatusNormal => 'طبيعية';

  @override
  String get trackerDiaperWet => 'مبلل';

  @override
  String get trackerDiaperDirty => 'متسخ';

  @override
  String get trackerDiaperMixed => 'مختلط';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return 'تم تسجيل $label';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'فترة قصيرة جداً — تم تجاهل النوم';

  @override
  String get trackerLogSyncFailedError =>
      'تم الحفظ على هذا الجهاز فقط — تحقق من اتصالك وحاول المزامنة مرة أخرى.';

  @override
  String get trackerSleepStarted => 'بدأ النوم';

  @override
  String get trackerPumpStarted => 'بدأ الشفط';

  @override
  String trackerBreastSideStarted(String side) {
    return 'بدأت الرضاعة من الثدي $side';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'الثدي $side';
  }

  @override
  String get trackerPumpSessionLabel => 'جلسة شفط';

  @override
  String get trackerSleepStreamLabel => 'فترة النوم';

  @override
  String get trackerStopButton => 'إيقاف';

  @override
  String get trackerLogAFeedTitle => 'تسجيل رضاعة';

  @override
  String get trackerPickLoggingCategory => 'اختر فئة التسجيل';

  @override
  String get trackerStartLeft => 'بدء اليسار';

  @override
  String get trackerStartRight => 'بدء اليمين';

  @override
  String get trackerEnterVolume => 'أدخل الكمية';

  @override
  String get trackerFoodName => 'اسم الطعام';

  @override
  String get trackerBottleFeedTitle => 'رضاعة صناعية';

  @override
  String get trackerHowMuchDidBabyDrink => 'كم شرب الطفل؟';

  @override
  String get trackerCancelButton => 'إلغاء';

  @override
  String get trackerManualFeedTitle => 'إضافة رضعة';

  @override
  String get trackerManualFeedSubtitle => 'سجّل رضعة حدثت بالفعل';

  @override
  String get trackerStartOrManualSubtitle => 'كيف تريد تسجيل ذلك؟';

  @override
  String get trackerStartTimerLabel => 'بدء المؤقّت';

  @override
  String get trackerStartTimerHint => 'تتبّعه مباشرة من الآن';

  @override
  String get trackerEnterManuallyLabel => 'إدخال يدوي';

  @override
  String get trackerEnterManuallyHint => 'حدث بالفعل — حدّد الوقت';

  @override
  String get trackerManualPumpTitle => 'إضافة شفط';

  @override
  String get trackerManualPumpSubtitle => 'سجّل جلسة شفط حدثت بالفعل';

  @override
  String get trackerManualSleepTitle => 'إضافة نوم';

  @override
  String get trackerManualSleepSubtitle => 'سجّل نومًا حدث بالفعل';

  @override
  String trackerManualStartedAt(String time) {
    return 'بدأت $time';
  }

  @override
  String get trackerManualToday => 'اليوم';

  @override
  String get trackerManualMinutesSuffix => 'دقيقة';

  @override
  String get trackerManualLogButton => 'تسجيل';

  @override
  String get trackerManualDurationError => 'أدخل مدة بين 1 و1440 دقيقة';

  @override
  String get trackerSaveDataButton => 'حفظ البيانات';

  @override
  String get trackerEnterVolumeRangeError => 'أدخل كمية بين 1 و 500 مل';

  @override
  String get trackerSolidFoodTitle => 'طعام صلب';

  @override
  String get trackerWhatDidBabyEat => 'ماذا أكل الطفل؟';

  @override
  String get trackerSolidFoodHint => 'مثال: موز مهروس، عصيدة';

  @override
  String get trackerSaveLogButton => 'حفظ السجل';

  @override
  String get trackerDiaperChangeTitle => 'تغيير الحفاض';

  @override
  String get trackerWhatKindWasIt => 'ما نوعه؟';

  @override
  String get trackerPumpingSessionCompleteTitle => 'اكتملت جلسة الشفط';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'كم شفطت؟ · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'تخطي الكمية';

  @override
  String get trackerConfirmSaveButton => 'تأكيد الحفظ';

  @override
  String get trackerLogGrowthTitle => 'تسجيل النمو';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'أي قياس تضيف؟';

  @override
  String get trackerSaveButton => 'حفظ';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'أدخل $metric بين $lo و $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'تسجيل درجة الحرارة';

  @override
  String get trackerWhatsBabysTemperature => 'ما هي درجة حرارة الطفل؟';

  @override
  String get trackerLogTemperatureButton => 'تسجيل الحرارة';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'أدخل درجة حرارة بين $lo و $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'محلل البكاء';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'افهم بكاء طفلك برؤى الذكاء الاصطناعي';

  @override
  String get homeSlideCryAnalyzerButton => 'حلل الآن';

  @override
  String get homeSlideHealthRecordTitle => 'سجل صحة الطفل';

  @override
  String get homeSlideTrackerTitle => 'متتبع الطفل';

  @override
  String get homeQuickToolDietChart => 'جدول التغذية';

  @override
  String get homeQuickToolSounds => 'الأصوات';

  @override
  String get homeQuickToolVaccination => 'التطعيمات';

  @override
  String get homeQuickToolCommunity => 'المجتمع';

  @override
  String get homeQuickToolMilestones => 'الإنجازات';

  @override
  String get homeQuickToolMemories => 'الذكريات';

  @override
  String get homeGreetingHello => 'مرحباً،';

  @override
  String get homeDefaultBabyName => 'طفلك';

  @override
  String get homeWelcomeGreeting => 'أهلاً بك 👋';

  @override
  String get homeSleepPredictionTitle => 'توقع النوم';

  @override
  String get homeSleepPredictionPromptDefault =>
      'توقع نافذة النوم القادمة لطفلك بدقة.';

  @override
  String get homeViewSleepPredictionButton => 'عرض توقع النوم';

  @override
  String get homeSmartToolsSectionTitle => 'أدوات ذكية';

  @override
  String get homeSectionViewAll => 'عرض الكل';

  @override
  String get homeTodaysRhythmTitle => 'إيقاع اليوم';

  @override
  String get homeTimeAxis12Am => '12 ص';

  @override
  String get homeTimeAxis6Am => '6 ص';

  @override
  String get homeTimeAxis12Pm => '12 م';

  @override
  String get homeTimeAxis6Pm => '6 م';

  @override
  String get homeQuickLogSectionTitle => 'تسجيل سريع';

  @override
  String get homeQuickLogFeedTitle => 'رضاعة';

  @override
  String get homeQuickLogSleepTitle => 'نوم';

  @override
  String get homeQuickLogPumpTitle => 'شفط';

  @override
  String get homeQuickLogDiaperTitle => 'حفاض';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مرات',
      one: 'مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيلولة',
      one: 'قيلولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'نصيحة اليوم';

  @override
  String get homeOpenFullTrackerButton => 'فتح المتتبع الكامل →';

  @override
  String get homeLogAFeedSheetTitle => 'تسجيل رضاعة';

  @override
  String get homeFeedOptionBreastLeft => 'رضاعة طبيعية — يسار';

  @override
  String get homeFeedLabelBreastLeft => 'ثدي يسار';

  @override
  String get homeFeedOptionBreastRight => 'رضاعة طبيعية — يمين';

  @override
  String get homeFeedLabelBreastRight => 'ثدي يمين';

  @override
  String get homeFeedOptionBottle => 'رضاعة صناعية — أدخل مل';

  @override
  String get homeBottleFeedSheetTitle => 'رضاعة صناعية';

  @override
  String get homeFeedLabelBottle => 'رضاعة صناعية';

  @override
  String get homeFeedOptionSolid => 'طعام صلب — أدخل الاسم';

  @override
  String get homeSolidFoodSheetTitle => 'طعام صلب';

  @override
  String get homeSolidFoodHint => 'مثال: موز مهروس';

  @override
  String get homeFeedLabelSolid => 'طعام صلب';

  @override
  String get homeLogPumpingSheetTitle => 'تسجيل شفط';

  @override
  String get homePumpLabel => 'شفط';

  @override
  String get homeLogDiaperSheetTitle => 'تسجيل تغيير حفاض';

  @override
  String get homeDiaperKindWet => 'مبلل';

  @override
  String get homeDiaperKindDirty => 'متسخ';

  @override
  String get homeDiaperKindMixed => 'مختلط';

  @override
  String get homeDiaperLabel => 'حفاض';

  @override
  String get homeAmountVolumeError => 'أدخل كمية بين 1 و 500 مل';

  @override
  String get homeGenericSaveButton => 'حفظ';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return 'تم تسجيل $label · $note';
  }

  @override
  String homeEntryLogged(String label) {
    return 'تم تسجيل $label';
  }

  @override
  String get homeTipDailyRoutine =>
      'اتبع روتين نوم لمساعدة طفلك على النوم بشكل أسرع.';

  @override
  String get homeTipTummyTime =>
      'وقت الاستلقاء على البطن أثناء اليقظة يقوي عضلات الرقبة والكتف.';

  @override
  String get homeTipHungerCues =>
      'استجب لإشارات الجوع المبكرة — مص اليد والبحث عن الثدي تسبق البكاء.';

  @override
  String get homeTipDimRoom =>
      'غرفة هادئة ومظلمة ليلاً تساعد طفلك على التمييز بين الليل والنهار.';

  @override
  String get homeTipTalkSing =>
      'تحدث وغنِّ لطفلك كثيراً — هذا يبني اللغة منذ اليوم الأول.';

  @override
  String get homeTipBurping =>
      'جشئ طفلك في منتصف وبعد كل رضاعة لتقليل الغازات.';

  @override
  String get homeTipWakeWindows =>
      'راقب فترات اليقظة: الطفل المرهق يجد صعوبة أكبر في النوم.';

  @override
  String get homeTipSkinToSkin =>
      'التلامس الجلدي يهدئ طفلك ويساعد في تنظيم درجة حرارته.';

  @override
  String get homeTipSterilise => 'عقم الرضاعات واغسل يديك قبل تحضير كل رضعة.';

  @override
  String get homeTipWetDiapers =>
      'تتبع الحفاضات المبللة — 6 أو أكثر يومياً تعني عادةً أن الطفل يرضع جيداً.';

  @override
  String get homeTipCereal =>
      'لا تضف الحبوب أبداً إلى الرضاعة إلا إذا نصح طبيب الأطفال بذلك.';

  @override
  String get homeTipReadDaily =>
      'اقرأ لطفلك يومياً — حتى حديثي الولادة يحبون إيقاع صوتك.';

  @override
  String get homeTipOneFoodAtATime =>
      'قدم طعاماً جديداً واحداً في كل مرة وانتظر 3 أيام قبل التالي.';

  @override
  String get homeTipBareCrib =>
      'اجعل سرير الطفل خالياً: لا وسائد أو بطانيات أو ألعاب لنوم آمن.';

  @override
  String get bottomNavHome => 'الرئيسية';

  @override
  String get bottomNavCry => 'البكاء';

  @override
  String get bottomNavQuickLog => 'تسجيل سريع';

  @override
  String get bottomNavReminders => 'التذكيرات';

  @override
  String get bottomNavProfile => 'الملف الشخصي';

  @override
  String get phoneOtpInvalidNumber => 'أدخل رقم هاتف صالح مكون من 10 أرقام';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'تم إرسال الرمز إلى +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'أدخل الرمز';

  @override
  String get phoneOtpLoginTitle => 'تسجيل الدخول بالهاتف';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'أرسلنا رمزاً مكوناً من 6 أرقام إلى +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'سنرسل لك رمزاً مكوناً من 6 أرقام للتحقق من رقمك.';

  @override
  String get phoneOtpMobileNumberHint => 'رقم الهاتف المحمول';

  @override
  String get phoneOtpSendCodeButton => 'إرسال الرمز';

  @override
  String get phoneOtpVerifyContinueButton => 'تحقق وتابع';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'إعادة إرسال الرمز خلال $seconds ثانية';
  }

  @override
  String get phoneOtpResendCodeButton => 'إعادة إرسال الرمز';

  @override
  String get phoneOtpChangeNumberButton => 'تغيير الرقم';

  @override
  String get authEnterEmailFirst =>
      'أدخل بريدك الإلكتروني أعلاه، ثم اضغط على نسيت كلمة المرور.';

  @override
  String get authResetLinkSentIfExists =>
      'إذا كان هناك حساب مرتبط بهذا البريد، فقد تم إرسال رابط إعادة التعيين.';

  @override
  String get authResetEmailFailed =>
      'تعذر إرسال بريد إعادة التعيين. يرجى المحاولة مرة أخرى.';

  @override
  String get authYourNameLabel => 'اسمك';

  @override
  String get authYourNameHint => 'مثال: Priya Sharma';

  @override
  String get authNameRequiredError => 'الاسم مطلوب';

  @override
  String get authEmailAddressLabel => 'عنوان البريد الإلكتروني';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'البريد الإلكتروني مطلوب';

  @override
  String get authEmailInvalidError => 'أدخل بريداً إلكترونياً صالحاً';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get authPasswordHint => '6 أحرف كحد أدنى';

  @override
  String get authPasswordRequiredError => 'كلمة المرور مطلوبة';

  @override
  String get authPasswordTooShortError =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get authPasswordComplexityError =>
      'يجب أن تحتوي كلمة المرور على حرف ورقم';

  @override
  String get authForgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get authSignInButton => 'تسجيل الدخول';

  @override
  String get authSignUpButton => 'إنشاء حساب';

  @override
  String get authOrContinueWith => 'أو تابع باستخدام';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'الهاتف';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'ليس لديك حساب؟ ';

  @override
  String get authHaveAccountPrompt => 'لديك حساب بالفعل؟ ';

  @override
  String get authContinueAsDemo => 'المتابعة كنسخة تجريبية';

  @override
  String get authGoogleSignInUnavailable =>
      'تسجيل الدخول عبر Google غير متاح — إعدادات مفقودة.';

  @override
  String get authGoogleSignInFailed =>
      'فشل تسجيل الدخول عبر Google. يرجى المحاولة مرة أخرى.';

  @override
  String get authAppleSignInFailed =>
      'فشل تسجيل الدخول عبر Apple. يرجى المحاولة مرة أخرى.';

  @override
  String get babyDetailsPhotoPickerError => 'تعذر فتح اختيار الصور';

  @override
  String get babyDetailsSelectDobError => 'يرجى اختيار تاريخ ميلاد طفلك';

  @override
  String get babyDetailsSelectGenderError => 'يرجى اختيار جنس طفلك';

  @override
  String get babyDetailsDefaultBabyName => 'طفلك';

  @override
  String get babyDetailsSaveError => 'تعذر الحفظ. يرجى المحاولة مرة أخرى.';

  @override
  String get babyDetailsAppBarTitle => 'أخبرنا عن طفلك';

  @override
  String get babyDetailsAppBarSubtitle => 'دعنا نخصص رحلة طفلك';

  @override
  String get babyDetailsNameLabel => 'اسم الطفل (اختياري)';

  @override
  String get babyDetailsNameHint => 'ميلا';

  @override
  String get babyDetailsBirthDateLabel => 'تاريخ الميلاد';

  @override
  String get babyDetailsSelectDatePlaceholder => 'اختر التاريخ';

  @override
  String get babyDetailsGenderLabel => 'الجنس';

  @override
  String get babyDetailsGenderBoy => 'ذكر';

  @override
  String get babyDetailsGenderGirl => 'أنثى';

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
  String get babyDetailsDimensionsLabel => 'الأبعاد';

  @override
  String get babyDetailsOptionalTag => '(اختياري)';

  @override
  String get babyDetailsHeightLabel => 'الطول';

  @override
  String get babyDetailsWeightLabel => 'الوزن';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'محيط الرأس';

  @override
  String get babyDetailsUnitCm => 'سم';

  @override
  String get babyDetailsUnitKg => 'كجم';

  @override
  String get babyDetailsUnitLbs => 'رطل';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'حفظ جميع التفاصيل';

  @override
  String get babyDetailsSkipButton => 'تخطي الآن';

  @override
  String get languageChooseYourLanguageTitle => 'اختر لغتك';

  @override
  String get languageChangeAnytimeInSettings =>
      'يمكنك تغيير هذا في أي وقت من الإعدادات.';

  @override
  String get languageSearchHint => 'البحث عن لغات';

  @override
  String get languageNoLanguagesFound => 'لم يتم العثور على لغات';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'جرب البحث بكلمات مفتاحية مختلفة';

  @override
  String get languageRecommendedSectionTitle => 'موصى به';

  @override
  String get languageIndianLanguagesSectionTitle => 'لغات هندية';

  @override
  String languageCountLanguages(int count) {
    return '$count لغات';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'لغات الدول';

  @override
  String languageCountCountries(int count) {
    return '$count دول';
  }

  @override
  String get languageShowLess => 'عرض أقل';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count لغات أخرى';
  }

  @override
  String get languageIndianLanguagesLabel => 'لغات هندية';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count دول أخرى';
  }

  @override
  String get languageCountryLanguagesLabel => 'لغات الدول';

  @override
  String get languageContinueButton => 'متابعة';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'المزيد من اللغات الهندية';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'ستتوفر لغات هندية إضافية قريباً!';

  @override
  String get languageMoreCountriesDialogTitle => 'المزيد من الدول';

  @override
  String get languageMoreCountriesDialogBody => 'ستتوفر دول إضافية قريباً!';

  @override
  String get languageOkButton => 'موافق';

  @override
  String get adminTabDashboard => 'لوحة التحكم';

  @override
  String get adminTabUsers => 'المستخدمون';

  @override
  String get adminTabMessages => 'الرسائل';

  @override
  String get adminTabPrompts => 'المطالبات';

  @override
  String get adminTabSamples => 'العينات';

  @override
  String get adminTabTools => 'الأدوات';

  @override
  String get adminPanelTitle => 'لوحة الإدارة';

  @override
  String get adminNoAccessTitle => 'لا يوجد وصول';

  @override
  String get adminAccessRequiredBody => 'مطلوب صلاحية مدير';

  @override
  String get adminStatTotalUsers => 'إجمالي المستخدمين';

  @override
  String get adminStatActiveUsers => 'المستخدمون النشطون';

  @override
  String get adminStatMessages => 'الرسائل';

  @override
  String get adminStatCryAnalyses => 'تحليلات البكاء';

  @override
  String get adminStatPrompts => 'المطالبات';

  @override
  String get adminStatCrySamples => 'عينات البكاء';

  @override
  String get adminDashboardHeading => 'لوحة تحكم الإدارة';

  @override
  String get adminPlatformOverviewSubtitle => 'نظرة عامة على منصة One Baby';

  @override
  String get adminPlatformStatsHeading => 'إحصائيات المنصة';

  @override
  String get adminSearchUsersHint => 'البحث عن مستخدمين...';

  @override
  String get adminFilterAll => 'الكل';

  @override
  String get adminFilterAdmins => 'المدراء';

  @override
  String get adminFilterUsers => 'المستخدمون';

  @override
  String get adminFilterBanned => 'محظور';

  @override
  String get adminNoUsersFound => 'لم يتم العثور على مستخدمين';

  @override
  String adminErrorWithMessage(String message) {
    return 'خطأ: $message';
  }

  @override
  String get adminDeleteUserTitle => 'حذف المستخدم';

  @override
  String adminDeleteUserBody(String name) {
    return 'حذف $name؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get adminCancelButton => 'إلغاء';

  @override
  String get adminDeleteButton => 'حذف';

  @override
  String get adminUnknownLabel => 'غير معروف';

  @override
  String get adminBadgeAdmin => 'مدير';

  @override
  String get adminBadgeBanned => 'محظور';

  @override
  String get adminMakeAdminAction => 'تعيين كمدير';

  @override
  String get adminRemoveAdminAction => 'إزالة صلاحية المدير';

  @override
  String get adminUnbanUserAction => 'إلغاء حظر المستخدم';

  @override
  String get adminBanUserAction => 'حظر المستخدم';

  @override
  String adminSelectedCount(int count) {
    return '$count محدد';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count رسائل';
  }

  @override
  String get adminSelectAction => 'تحديد';

  @override
  String get adminNoMessages => 'لا توجد رسائل';

  @override
  String get adminDeleteMessageTitle => 'حذف الرسالة';

  @override
  String get adminDeleteMessageBody =>
      'حذف هذه الرسالة؟ لا يمكن التراجع عن هذا.';

  @override
  String get adminDeleteMessagesTitle => 'حذف الرسائل';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'حذف $count رسائل؟';
  }

  @override
  String get adminBadgeAi => 'ذكاء اصطناعي';

  @override
  String get adminBadgeUser => 'مستخدم';

  @override
  String adminPromptsCount(int count) {
    return '$count مطالبات';
  }

  @override
  String get adminNewButton => 'جديد';

  @override
  String get adminNoPrompts => 'لا توجد مطالبات';

  @override
  String get adminEditPromptTitle => 'تعديل المطالبة';

  @override
  String get adminNewPromptTitle => 'مطالبة جديدة';

  @override
  String get adminNameFieldLabel => 'الاسم';

  @override
  String get adminContentFieldLabel => 'المحتوى';

  @override
  String get adminSaveButton => 'حفظ';

  @override
  String get adminDeletePromptTitle => 'حذف المطالبة';

  @override
  String adminDeletePromptBody(String name) {
    return 'حذف \"$name\"؟';
  }

  @override
  String get adminThisPromptFallback => 'هذه المطالبة';

  @override
  String get adminUntitledLabel => 'بدون عنوان';

  @override
  String get adminBadgeActive => 'نشط';

  @override
  String adminSamplesCount(int count) {
    return '$count عينات';
  }

  @override
  String get adminNoCrySamples => 'لا توجد عينات بكاء';

  @override
  String get adminEditSampleTitle => 'تعديل العينة';

  @override
  String get adminNewCrySampleTitle => 'عينة بكاء جديدة';

  @override
  String get adminLabelFieldHint => 'التصنيف (مثال: جوع)';

  @override
  String get adminAudioUrlFieldLabel => 'رابط الصوت';

  @override
  String get adminNotesFieldLabel => 'ملاحظات';

  @override
  String get adminDeleteSampleTitle => 'حذف العينة';

  @override
  String adminDeleteSampleBody(String label) {
    return 'حذف \"$label\"؟';
  }

  @override
  String get adminThisSampleFallback => 'هذه العينة';

  @override
  String get adminToggleToolVisibilityBody =>
      'تبديل رؤية الأداة لجميع المستخدمين';

  @override
  String get adminHiddenToolsSaved => 'تم حفظ الأدوات المخفية';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'فشل حفظ الأدوات المخفية: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'محلل البكاء';

  @override
  String get adminDefaultToolSleepTracker => 'متتبع النوم';

  @override
  String get adminDefaultToolDailyTracker => 'المتتبع اليومي';

  @override
  String get adminDefaultToolVaccination => 'التطعيمات';

  @override
  String get adminDefaultToolReminders => 'التذكيرات';

  @override
  String get adminDefaultToolMemories => 'الذكريات';

  @override
  String get adminDefaultToolCommunity => 'المجتمع';

  @override
  String get adminDefaultToolSoothingSounds => 'أصوات مهدئة';

  @override
  String get adminDefaultToolTipsAdvice => 'نصائح وإرشادات';

  @override
  String get adminDefaultToolWaterTracker => 'متتبع الماء';

  @override
  String get notificationsScreenTitle => 'الإشعارات';

  @override
  String get notificationsTimeJustNow => 'الآن';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'منذ $minutes دقيقة';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'منذ $hours ساعة';
  }

  @override
  String get notificationsTimeYesterday => 'أمس';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'منذ $days يوم';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'منذ $weeks أسبوع';
  }

  @override
  String get notificationsEmptyTitle => 'لا توجد إشعارات بعد';

  @override
  String get notificationsEmptyBody =>
      'أنت على اطلاع دائم! سنقوم بإخطارك بالتذكيرات، الإنجازات، والنصائح المفيدة.';

  @override
  String get notificationsSetReminderButton => 'ضبط تذكير';

  @override
  String get notificationsErrorTitle => 'تعذر تحميل الإشعارات';

  @override
  String get notificationsErrorBody => 'تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get notificationsTryAgainButton => 'حاول مرة أخرى';

  @override
  String get communityScreenTitle => 'المجتمع';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 أشهر';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 أشهر';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 شهر';

  @override
  String get communityCategorySleep => 'النوم';

  @override
  String get communityLoadError => 'تعذر تحميل المجتمع';

  @override
  String get communityComposerHint => 'اكتب شيئاً...';

  @override
  String get communityPostFailed => 'تعذر النشر — حاول مرة أخرى';

  @override
  String get communityHideReplies => 'إخفاء الردود';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count ردود إضافية',
      one: 'عرض رد واحد إضافي',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'أحد الوالدين';

  @override
  String get communityMenuDelete => 'حذف المنشور';

  @override
  String get communityMenuReport => 'الإبلاغ عن المنشور';

  @override
  String get communityMenuBlock => 'حظر هذا المستخدم';

  @override
  String get communityDeleteConfirmTitle => 'هل تريد حذف هذا المنشور؟';

  @override
  String get communityReportedToast => 'شكرًا على الإبلاغ. سنراجع هذا المنشور.';

  @override
  String get communityBlockedToast => 'لن ترى منشورات هذا المستخدم بعد الآن.';

  @override
  String get communityRulesTitle => 'قواعد المجتمع';

  @override
  String get communityRulesBody =>
      'هذه مساحة لطيفة وداعمة للآباء والأمهات. بالنشر، توافق على عدم مشاركة أي محتوى مسيء أو يحض على الكراهية أو جنسي أو فيه تحرش، أو أي رسائل مزعجة. تُحذف المنشورات التي تخالف هذه القواعد، ويمكنك الإبلاغ عن أي شخص يخالفها أو حظره.';

  @override
  String get communityRulesAgree => 'أوافق';

  @override
  String get communityPostRejected =>
      'يحتوي منشورك على كلمات غير مسموح بها هنا. يرجى تعديله والمحاولة مرة أخرى.';

  @override
  String get communityRetryButton => 'إعادة المحاولة';

  @override
  String get communityEmptyState =>
      'لا توجد منشورات بعد. كن أول من يقول مرحبًا!';

  @override
  String get searchScreenHint => 'البحث عن أدوات، نصائح، شاشات...';

  @override
  String get searchEmptyStateTitle => 'عن ماذا تبحث؟';

  @override
  String get searchEmptyStateSubtitle =>
      'ابحث عن الأدوات، الشاشات، والنصائح المفيدة في مكان واحد.';

  @override
  String get searchSuggestionSleep => 'نوم';

  @override
  String get searchSuggestionFeed => 'رضاعة';

  @override
  String get searchSuggestionCry => 'بكاء';

  @override
  String get searchSuggestionVaccine => 'تطعيم';

  @override
  String get searchSuggestionSounds => 'أصوات';

  @override
  String get searchSuggestionTips => 'نصائح';

  @override
  String searchNoResultsForQuery(String query) {
    return 'لا توجد نتائج لـ \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'جرب كلمات مفتاحية مختلفة أو تصفح جميع الأدوات.';

  @override
  String get searchBrowseAllToolsButton => 'تصفح جميع الأدوات';

  @override
  String get searchItemCryAnalyzerTitle => 'محلل البكاء';

  @override
  String get searchItemCryAnalyzerSubtitle => 'حدد سبب بكاء طفلك';

  @override
  String get searchItemSleepTrackerTitle => 'متتبع النوم';

  @override
  String get searchItemSleepTrackerSubtitle => 'سجل وراقب كل جلسة نوم';

  @override
  String get searchItemSleepAnalysisTitle => 'تحليل النوم';

  @override
  String get searchItemSleepAnalysisSubtitle => 'مخططات ورؤى من بيانات نومك';

  @override
  String get searchItemSleepPredictionTitle => 'توقع النوم';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'توقع نافذة النوم القادمة بذكاء';

  @override
  String get searchItemFeedTrackerTitle => 'متتبع الرضاعة';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'تتبع الرضاعة الصناعية، الصلبة، والماء';

  @override
  String get searchItemBreastfeedingTitle => 'الرضاعة الطبيعية';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'وقت وسجل جلسات الرضاعة الطبيعية';

  @override
  String get searchItemWaterTrackerTitle => 'متتبع الماء';

  @override
  String get searchItemWaterTrackerSubtitle => 'راقب شرب الماء والترطيب اليومي';

  @override
  String get searchItemVaccinationTitle => 'التطعيمات';

  @override
  String get searchItemVaccinationSubtitle => 'جدول التطعيمات والمتابعة';

  @override
  String get searchItemDietChartTitle => 'جدول التغذية';

  @override
  String get searchItemDietChartSubtitle => 'إدخال الأطعمة المناسبة للعمر';

  @override
  String get searchItemMemoriesTitle => 'الذكريات';

  @override
  String get searchItemMemoriesSubtitle => 'وثق الإنجازات واللحظات الثمينة';

  @override
  String get searchItemSoundsTitle => 'الأصوات';

  @override
  String get searchItemSoundsSubtitle => 'ضوضاء بيضاء وتهويدات لطفلك';

  @override
  String get searchItemTipsHelpTitle => 'نصائح ومساعدة';

  @override
  String get searchItemTipsHelpSubtitle => 'نصائح تربوية موثوقة حسب العمر';

  @override
  String get searchItemMythBustersTitle => 'تصحيح المفاهيم';

  @override
  String get searchItemMythBustersSubtitle =>
      'كشف الخرافات الشائعة حول رعاية الأطفال';

  @override
  String get searchItemHelpfulVideosTitle => 'فيديوهات مفيدة';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'فيديوهات مختارة حول الرضاعة، النوم والمزيد';

  @override
  String get searchItemReassuranceTitle => 'طمأنة';

  @override
  String get searchItemReassuranceSubtitle => 'تذكيرات لطيفة للآباء الجدد';

  @override
  String get searchItemCommunityTitle => 'المجتمع';

  @override
  String get searchItemCommunitySubtitle => 'تواصل وشارك مع أولياء أمور آخرين';

  @override
  String get searchItemRemindersTitle => 'التذكيرات';

  @override
  String get searchItemRemindersSubtitle =>
      'ضبط تنبيهات مخصصة للرضاعة والأدوية';

  @override
  String get searchItemHealthRecordsTitle => 'السجلات الصحية';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'سجلات صحية إلكترونية مشفرة لطفلك';

  @override
  String get searchItemMilestonesTitle => 'الإنجازات';

  @override
  String get searchItemMilestonesSubtitle =>
      'احتفل بكل خطوة صغيرة (أول ابتسامة، جلوس، حبو...)';

  @override
  String get searchItemProfileTitle => 'الملف الشخصي';

  @override
  String get searchItemProfileSubtitle => 'عرض وتحديث إعدادات حسابك';

  @override
  String get searchItemNotificationsTitle => 'الإشعارات';

  @override
  String get searchItemNotificationsSubtitle =>
      'شاهد جميع إشعارات تطبيقك الأخيرة';

  @override
  String get ehrCategoryAll => 'الكل';

  @override
  String get ehrCategoryDoctorVisit => 'زيارة طبيب';

  @override
  String get ehrCategoryPrescription => 'وصفة طبية';

  @override
  String get ehrCategoryAllergy => 'حساسية';

  @override
  String get ehrCategoryLabResults => 'نتائج مخبرية';

  @override
  String get ehrScreenTitle => 'السجلات الصحية';

  @override
  String get ehrScreenSubtitle => 'إدارة والوصول الآمن لمعلوماتك الصحية';

  @override
  String get ehrAddButton => 'إضافة';

  @override
  String get ehrDataProtectedBanner => 'بياناتك محمية ومشفرة';

  @override
  String get ehrPrivacyFooterTitle => 'خصوصيتك، أولويتنا';

  @override
  String get ehrPrivacyFooterBody =>
      'نستخدم تشفيراً بمعايير الصناعة للحفاظ على خصوصية وأمان معلوماتك الصحية.';

  @override
  String get ehrDeleteRecordTitle => 'حذف السجل؟';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'إزالة \"$title\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get ehrDeleteButton => 'حذف';

  @override
  String get ehrAttachmentFallback => 'مرفق';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'لا توجد سجلات مطابقة';

  @override
  String get ehrNoRecordsYetTitle => 'لا توجد سجلات صحية بعد';

  @override
  String get ehrTryDifferentFilterBody => 'جرب اختيار فلتر فئة مختلف.';

  @override
  String get ehrEmptyStateBody =>
      'أضف زيارات الطبيب، الوصفات الطبية، الحساسية، والنتائج المخبرية لتكون في متناول يدك في الموعد القادم.';

  @override
  String get ehrAddFirstRecordButton => 'أضف سجلك الأول';

  @override
  String get ehrGalleryPermissionError =>
      'تعذر فتح المعرض — تحقق من إذن الوصول للصور';

  @override
  String get ehrFileTooLargeError => 'الملف كبير جداً — الحد الأقصى 5 ميجابايت';

  @override
  String get ehrPickDocumentError => 'تعذر اختيار مستند';

  @override
  String get ehrTitleRequiredError => 'يرجى إضافة عنوان';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'يرجى إرفاق مستند أو صورة لـ $category';
  }

  @override
  String get ehrNewRecordTitle => 'سجل صحي جديد';

  @override
  String get ehrEditRecordTitle => 'تعديل السجل';

  @override
  String get ehrTitleFieldLabel => 'العنوان';

  @override
  String get ehrTitleFieldHint => 'مثال: فحص طبيب الأطفال';

  @override
  String get ehrCategoryFieldLabel => 'الفئة';

  @override
  String get ehrDateFieldLabel => 'التاريخ';

  @override
  String get ehrDetailsFieldLabel => 'التفاصيل';

  @override
  String get ehrDetailsFieldHint => 'ملاحظات، جرعة، اسم الطبيب، إلخ.';

  @override
  String get ehrAttachmentRequiredLabel => 'مرفق (مطلوب)';

  @override
  String get ehrAttachmentOptionalLabel => 'مرفق (اختياري)';

  @override
  String get ehrAttachedFileFallback => 'ملف مرفق';

  @override
  String get ehrPhotoButton => 'صورة';

  @override
  String get ehrDocumentButton => 'مستند';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'سجل بكاء واحصل على رؤى الذكاء الاصطناعي في ثوانٍ.';

  @override
  String get cryAnalyzerConsentTitle => 'تحليل البكاء بالذكاء الاصطناعي';

  @override
  String get cryAnalyzerConsentBody =>
      'نقوم بتسجيل مقطع صوتي قصير وإرساله إلى خادمنا الآمن، الذي يستخدم OpenAI لتحليل البكاء.\n\n• تتم معالجة الصوت في الذاكرة ولا يتم حفظه أبداً\n• يتم الاحتفاظ بالنتيجة فقط (مثال: \"جائع\") في سجلك\n• يمكنك حذف إدخالات السجل في أي وقت';

  @override
  String get cryAnalyzerConsentCancelButton => 'إلغاء';

  @override
  String get cryAnalyzerConsentContinueButton => 'متابعة';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'تم تسجيل الرضاعة ✓';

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
      'قدّمي له رضعة، طبيعية أو بالزجاجة، حسب ما اعتاد عليه طفلك.';

  @override
  String get cryStepsHungry2 =>
      'راقبي علامات الجوع، مثل البحث عن الثدي بفمه أو مص يديه.';

  @override
  String get cryStepsHungry3 => 'ساعدي طفلك على التجشؤ أثناء الرضعة وبعدها.';

  @override
  String get cryStepsSleepy1 => 'خففي الإضاءة وحافظي على هدوء الغرفة.';

  @override
  String get cryStepsSleepy2 => 'احضني طفلك وهزّيه برفق.';

  @override
  String get cryStepsSleepy3 =>
      'ضعي طفلك على ظهره وهو نعسان لكن ما زال مستيقظًا.';

  @override
  String get cryStepsPain1 => 'افحصي الحفاض وغيّريه إن كان مبللًا أو متسخًا.';

  @override
  String get cryStepsPain2 => 'احملي طفلك منتصبًا ليتجشأ، أو دلّكي بطنه برفق.';

  @override
  String get cryStepsPain3 =>
      'تأكدي أنه لا يشعر بحر أو برد شديد وأن ملابسه ليست ضيقة.';

  @override
  String get cryStepsAttention1 => 'احملي طفلك وضمّيه إليك.';

  @override
  String get cryStepsAttention2 =>
      'تحدثي أو غنّي بصوت هادئ وانظري في عينيه بحنان.';

  @override
  String get cryStepsAttention3 =>
      'إن كان المكان مزدحمًا أو صاخبًا، انتقلي إلى غرفة أهدأ.';

  @override
  String get cryStepsUncertain1 => 'ضمّي طفلك إليك وهدّئيه برفق.';

  @override
  String get cryStepsUncertain2 =>
      'تحققي من الأساسيات: الحفاض وآخر رضعة ودرجة الحرارة.';

  @override
  String get cryStepsUncertain3 =>
      'إن بدا البكاء غير معتاد لطفلك، اتصلي بطبيب الأطفال.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'تم إيقاف الوصول للميكروفون. قم بتمكينه في الإعدادات لتسجيل البكاء.';

  @override
  String get cryAnalyzerMicPermissionRequiredError => 'إذن الميكروفون مطلوب.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'تعذر بدء التسجيل. يرجى المحاولة مرة أخرى.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'كان ذلك قصيراً جداً. سجل بضع ثوانٍ على الأقل من البكاء.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'لم أسمع بكاءً — اقترب من طفلك وحاول مرة أخرى.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'حدث خطأ أثناء تحليل البكاء. يرجى المحاولة مرة أخرى.';

  @override
  String get cryAnalyzerGenericError => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'جاري التحليل...';

  @override
  String get cryAnalyzerTapToRecord => 'اضغط للتسجيل';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed ث / $max ث';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'نحن هنا لمساعدتك على فهم طفلك بشكل أفضل.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'خاص';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'بياناتك تبقى آمنة ومحمية';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'موثوق';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'مستخدم ومحبوب من قبل الآباء';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count تحليلات متبقية اليوم';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'التحليلات الأخيرة';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% متأكد';
  }

  @override
  String get cryAnalyzerResultHmm => 'هممم...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'أفضل تخمين $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'يبدو أن الطفل $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'البكاء لم يكن واضحاً بما يكفي للتأكد — اعتبر هذا نقطة بداية وثق بحدسك.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'قد يكون أيضاً: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'إذا استمر هذا البكاء أو بدا غير معتاد لطفلك، ثق بحدسك واتصل بطبيب الأطفال.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'ماذا تفعل الآن';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'سجل الرضاعة التي تلي ذلك';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'بدء النوم في المتتبع';

  @override
  String get cryAnalyzerFeedbackThanks => 'شكراً على ملاحظاتك!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'هل كان هذا صحيحاً؟';

  @override
  String get cryAnalyzerListenAgainButton => 'استمع مرة أخرى';

  @override
  String get cryAnalyzerDoneButton => 'تم';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'هذا توجيه، وليس تشخيصاً طبياً. · $count متبقي اليوم';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => 'هذا توجيه، وليس تشخيصاً طبياً.';

  @override
  String get cryAnalyzerTryAgainButton => 'حاول مرة أخرى';

  @override
  String get cryAnalyzerOpenSettingsButton => 'فتح الإعدادات';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'الآن';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'منذ $minutes دقيقة';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'منذ $hours ساعة';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'منذ $days يوم';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'آخر رضاعة:';

  @override
  String get memoriesScreenTitle => 'الذكريات';

  @override
  String get memoriesScreenSubtitle => 'اعتز بكل لحظة صغيرة ⭐';

  @override
  String get memoriesAddMemoryButton => 'إضافة ذكرى';

  @override
  String get memoriesDeleteConfirmTitle => 'حذف الذكرى؟';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'إزالة \"$title\"؟ لا يمكن التراجع عن هذا.';
  }

  @override
  String get memoriesCancelButton => 'إلغاء';

  @override
  String get memoriesDeleteButton => 'حذف';

  @override
  String get memoriesDeletedToast => 'تم حذف الذكرى';

  @override
  String get memoriesDeleteFailedToast => 'فشل حذف الذكرى';

  @override
  String get memoriesSavedToast => 'تم حفظ الذكرى بشكل جميل!';

  @override
  String get memoriesSaveFailedToast =>
      'تعذر الحفظ — تحقق من اتصالك وحاول مرة أخرى';

  @override
  String get memoriesRetryButton => 'إعادة المحاولة';

  @override
  String get memoriesNoMemoriesYet => 'لا توجد ذكريات بعد. اضغط أدناه للبدء!';

  @override
  String get memoriesGalleryPermissionError =>
      'تعذر فتح المعرض — تحقق من إذن الوصول للصور';

  @override
  String get memoriesTakePhoto => 'التقاط صورة';

  @override
  String get memoriesChooseFromGallery => 'اختيار من المعرض';

  @override
  String get memoriesCameraError =>
      'تعذّر فتح الكاميرا. يمكنك اختيار صورة من المعرض بدلًا من ذلك.';

  @override
  String get memoriesTitleRequiredError => 'يرجى إضافة عنوان لهذه الذكرى';

  @override
  String get memoriesAddNewMemoryTitle => 'إضافة ذكرى جديدة';

  @override
  String get memoriesTapToAddPhoto => 'اضغط لإضافة صورة';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'يتم تخزين الصور بشكل آمن مع حسابك وهي مرئية لك فقط. تجنب الصور التي تحتوي على معلومات حساسة.';

  @override
  String get memoriesTitleFieldLabel => 'العنوان *';

  @override
  String get memoriesTitleFieldHint => 'مثال: أول ابتسامة، أول خطوات...';

  @override
  String get memoriesNoteFieldLabel => 'ملاحظة (اختياري)';

  @override
  String get memoriesNoteFieldHint => 'صف هذه اللحظة المميزة...';

  @override
  String get memoriesSaveMemoryButton => 'حفظ الذكرى';

  @override
  String get memoriesEmptyTitle => 'أضف ذكراك الأولى';

  @override
  String get memoriesEmptyBody => 'اضغط على زر + أعلاه لإضافة\nصورة أو فيديو.';

  @override
  String get memoriesFeaturePrivateTitle => 'خاص وآمن';

  @override
  String get memoriesFeaturePrivateSubtitle => 'أنت فقط من يمكنه رؤية ذكرياتك.';

  @override
  String get memoriesFeatureBackupTitle => 'نسخ احتياطي تلقائي';

  @override
  String get memoriesFeatureBackupSubtitle => 'ذكرياتك في أمان معنا.';

  @override
  String get memoriesFeatureTimelineTitle => 'جدول زمني للحظات';

  @override
  String get memoriesFeatureTimelineSubtitle => 'شاهد طفلك ينمو يوماً بعد يوم.';

  @override
  String get memoriesSafeFooterTitle => 'ذكرياتك في أمان';

  @override
  String get memoriesSafeFooterBody => 'نحافظ على خصوصية وأمان ذكرياتك.';

  @override
  String get userProfileUpdatedSuccess => 'تم تحديث الملف الشخصي بنجاح!';

  @override
  String get userProfileEditTitle => 'تعديل الملف الشخصي';

  @override
  String get userProfileTapToChangePhoto => 'اضغط لتغيير الصورة';

  @override
  String get userProfileDisplayNameLabel => 'اسم العرض';

  @override
  String get userProfileYourNameHint => 'اسمك';

  @override
  String get userProfileEmailLabel => 'البريد الإلكتروني';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'حفظ التغييرات';

  @override
  String get userProfileEmptyNameError => 'لا يمكن أن يكون اسم العرض فارغاً';

  @override
  String get userProfileSaveFailedError =>
      'فشل حفظ الملف الشخصي. يرجى المحاولة مرة أخرى.';

  @override
  String get profileSetUpBabyDetailsFirst => 'قم بإعداد تفاصيل الطفل أولاً';

  @override
  String get profilePhotoUpdated => 'تم تحديث الصورة';

  @override
  String get profilePhotoUpdateFailed => 'تعذر تحديث الصورة';

  @override
  String get profileMetricWeight => 'الوزن';

  @override
  String get profileMetricHeight => 'الطول';

  @override
  String get profileMetricHeadCircumference => 'محيط الرأس';

  @override
  String get profileWeightHint => 'مثال: 5.2';

  @override
  String get profileHeightHint => 'مثال: 62.0';

  @override
  String get profileHeadHint => 'مثال: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'تحديث $metric';
  }

  @override
  String get profileSignOutTitle => 'تسجيل الخروج';

  @override
  String get profileSignOutConfirmBody => 'هل أنت متأكد؟';

  @override
  String get profileSignOutButton => 'تسجيل الخروج';

  @override
  String get profileWeightLabel => 'الوزن';

  @override
  String get profileHeightLabel => 'الطول';

  @override
  String get profileHeadCircLabel => 'محيط الرأس';

  @override
  String get profileEditBabyDetails => 'تعديل تفاصيل الطفل';

  @override
  String get profileEditBabyDetailsSubtitle => 'الاسم، تاريخ الميلاد، القياسات';

  @override
  String get profileNotifications => 'الإشعارات';

  @override
  String get profileNotificationsSubtitle => 'تنبيهات وأصوات';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileLanguageSubtitle => 'الإنجليزية (الولايات المتحدة)';

  @override
  String get profileSettings => 'الإعدادات';

  @override
  String get profileSettingsSubtitle => 'تفضيلات عامة';

  @override
  String get addReminderScreenTitle => 'إضافة تذكير';

  @override
  String get addReminderScreenSubtitle => 'ما الذي تود إضافته؟';

  @override
  String get addReminderCategoryMedicineTitle => 'دواء';

  @override
  String get addReminderCategoryMedicineSubtitle => 'ضبط تذكيرات الدواء';

  @override
  String get addReminderCategoryFeedTitle => 'رضاعة';

  @override
  String get addReminderCategoryFeedSubtitle => 'ضبط تذكيرات الرضاعة';

  @override
  String get addReminderCategorySleepTitle => 'نوم';

  @override
  String get addReminderCategorySleepSubtitle => 'ضبط تذكيرات وقت النوم';

  @override
  String get addReminderCategoryDoctorTitle => 'موعد طبيب';

  @override
  String get addReminderCategoryDoctorSubtitle => 'ضبط تذكيرات زيارة الطبيب';

  @override
  String get addReminderCategoryCustomTitle => 'مخصص';

  @override
  String get addReminderCategoryCustomSubtitle => 'إنشاء تذكير مخصص';

  @override
  String get addReminderCategoryCustomDialogTitle => 'تذكير مخصص';

  @override
  String get addReminderDialogTitle => 'إضافة تذكير';

  @override
  String get addReminderScheduleTitleLabel => 'عنوان الجدول';

  @override
  String get addReminderTitleRequiredError => 'العنوان مطلوب';

  @override
  String get addReminderDateLabel => 'التاريخ';

  @override
  String get addReminderTimeLabel => 'الوقت';

  @override
  String get addReminderCustomNoteLabel => 'ملاحظة مخصصة (اختياري)';

  @override
  String get addReminderCustomNoteHint => 'أعطِ الدواء بعد الطعام';

  @override
  String get addReminderRepeatLabel => 'تكرار';

  @override
  String get addReminderRepeatScheduleLabel => 'جدول التكرار';

  @override
  String get addReminderRepeatTypeLabel => 'نوع التكرار';

  @override
  String get addReminderRepeatNever => 'أبداً';

  @override
  String get addReminderRepeatDaily => 'يومياً';

  @override
  String get addReminderRepeatWeekly => 'أسبوعياً';

  @override
  String get addReminderRepeatMonthly => 'شهرياً';

  @override
  String get addReminderSaveButton => 'حفظ التذكير';

  @override
  String get addReminderPastTimeError =>
      'لقد مر ذلك الوقت — اختر وقتاً مستقبلياً';

  @override
  String get addReminderSavedMessage => 'تم حفظ التذكير';

  @override
  String get addReminderSaveFailedError =>
      'تعذر حفظ التذكير — تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get settingsScreenTitle => 'الإعدادات';

  @override
  String get settingsAppBarSubtitle => 'تكوين التخطيطات، التفضيلات والحسابات.';

  @override
  String get settingsSectionAppearance => 'المظهر';

  @override
  String get settingsDarkModeLabel => 'الوضع الداكن';

  @override
  String get settingsDarkModeSubtitle =>
      'تقليل إجهاد العين في بيئات الإضاءة المنخفضة.';

  @override
  String get settingsDarkModeOnToast => 'تم تفعيل الوضع الداكن';

  @override
  String get settingsDarkModeOffToast => 'تم إيقاف الوضع الداكن';

  @override
  String get settingsSectionLanguageRegion => 'اللغة والمنطقة';

  @override
  String get settingsAppLanguageLabel => 'لغة التطبيق';

  @override
  String get settingsAppLanguageSubtitle =>
      'تغيير التوطين والتنسيقات الإقليمية.';

  @override
  String get settingsSectionPreferences => 'التفضيلات';

  @override
  String get settingsNotificationsLabel => 'الإشعارات';

  @override
  String get settingsNotificationsSubtitle =>
      'احصل على تحديثات الإنجازات والتكوين.';

  @override
  String get settingsMetricUnitsLabel => 'وحدات القياس المترية';

  @override
  String get settingsMetricUnitsSubtitle =>
      'عرض تفاصيل التتبع الهيكلية بـ (كجم / سم).';

  @override
  String get settingsSectionAboutApp => 'حول التطبيق';

  @override
  String get settingsAppVersionLabel => 'إصدار التطبيق';

  @override
  String get settingsAppVersionSubtitle => 'تتبع إصدار البناء الحالي.';

  @override
  String get settingsAppVersionFallback => 'الإصدار 1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'سياسة الخصوصية';

  @override
  String get settingsPrivacyPolicySubtitle => 'كيف نتعامل مع بيانات طفلك.';

  @override
  String get settingsTermsOfUseLabel => 'شروط الاستخدام';

  @override
  String get settingsTermsOfUseSubtitle => 'اتفاقية الاستخدام المقبولة.';

  @override
  String get settingsSectionDangerZone => 'منطقة الخطر';

  @override
  String get settingsLogoutLabel => 'تسجيل الخروج';

  @override
  String get settingsLogoutSubtitle => 'تسجيل الخروج من هذا الجهاز';

  @override
  String get settingsDeleteAccountLabel => 'حذف الحساب';

  @override
  String get settingsDeleteAccountSubtitle =>
      'إزالة تفاصيل الحساب والسجلات المطابقة بشكل دائم.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'تعذر فتح $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'تسجيل الخروج';

  @override
  String get settingsLogoutDialogBody =>
      'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

  @override
  String get settingsLogoutButton => 'تسجيل الخروج';

  @override
  String get settingsCancelButton => 'إلغاء';

  @override
  String get settingsDeleteAccountDialogTitle => 'حذف الحساب';

  @override
  String get settingsDeleteAccountDialogBody =>
      'سيؤدي هذا إلى حذف حسابك وجميع بياناتك بشكل دائم. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get settingsDeleteButton => 'حذف';

  @override
  String get settingsDeleteAccountFailedError =>
      'تعذر حذف الحساب. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'تأكيد كلمة المرور';

  @override
  String get settingsWrongPasswordError =>
      'كلمة المرور غير صحيحة. يرجى المحاولة مرة أخرى.';

  @override
  String get settingsConfirmPasswordBody =>
      'أدخل كلمة مرور حسابك لحذف حسابك بشكل دائم.';

  @override
  String get settingsPasswordFieldHint => 'كلمة المرور';

  @override
  String get settingsOptionsLabel => 'خيارات';

  @override
  String get logsScreenTitle => 'السجلات';

  @override
  String get logsScreenSubtitle => 'جميع سجلات طفلك اليومية';

  @override
  String get logsCalendarTab => 'التقويم';

  @override
  String get logsWeeklyTab => 'أسبوعياً';

  @override
  String get logsSummaryFeeding => 'الرضاعة';

  @override
  String get logsSummaryMore => 'المزيد';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/يوم';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursس $minutesد/يوم';
  }

  @override
  String get logsDailyLogsHeading => 'السجلات اليومية';

  @override
  String get logsSevenDaysLabel => '7 أيام';

  @override
  String get logsTodayBadge => 'اليوم';

  @override
  String get logsAmLabel => 'ص';

  @override
  String get logsPmLabel => 'م';

  @override
  String get logsKindDiaperChange => 'تغيير حفاض';

  @override
  String get logsKindFeedingBottle => 'رضاعة (صناعية)';

  @override
  String get logsKindSolidFood => 'طعام صلب';

  @override
  String get logsKindBreastfeedingLeft => 'رضاعة طبيعية (يسار)';

  @override
  String get logsKindBreastfeedingRight => 'رضاعة طبيعية (يمين)';

  @override
  String get logsEditFailedError => 'تعذّر تحديث السجل. حاول مرة أخرى.';

  @override
  String get logsEditSavedMessage => 'تم تحديث الوقت';

  @override
  String get logsDeleteConfirmTitle => 'حذف هذا السجل؟';

  @override
  String get logsDeleteConfirmBody =>
      'سيُحذف هذا السجل نهائيًا ولا يمكن التراجع عن ذلك.';

  @override
  String get logsDeleteConfirmAction => 'حذف';

  @override
  String get logsDeleteFailedError => 'تعذّر حذف السجل. حاول مرة أخرى.';

  @override
  String get logsKindGrowth => 'النمو';

  @override
  String get logsKindGeneric => 'سجل';

  @override
  String logsVolumeMl(num ml) {
    return '$ml مل';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesد';
  }

  @override
  String get logsAddNewLogButton => 'إضافة سجل جديد';

  @override
  String get logsEmptyStateForDay => 'لا توجد سجلات لهذا اليوم بعد';

  @override
  String get sleepTrackerTitle => 'متتبع النوم';

  @override
  String get sleepTrackerHeaderSubtitle => 'سجل وراقب كل\nنافذة نوم للطفل.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'بدأ في $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'جاري الحفظ...';

  @override
  String get sleepTrackerStopTracking => 'إيقاف التتبع';

  @override
  String get sleepTrackerStartLogging => 'بدء تسجيل النوم';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'النوم المسجل: $minutesد';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'تعذر حفظ النوم — تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get sleepTrackerTotalTrackedToday => 'إجمالي النوم المتتبع اليوم';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count سجلات';
  }

  @override
  String get sleepTrackerTodaysHistory => 'سجل نوم اليوم';

  @override
  String get sleepTrackerNoEntriesToday => 'لم يتم تسجيل أي نوم اليوم';

  @override
  String get sleepTrackerErrorLoadingData => 'خطأ في تحميل بيانات خط التزامن';

  @override
  String get sleepAnalysisTitle => 'تحليل النوم';

  @override
  String get sleepAnalysisSubtitle => 'تتبع أنماط نوم طفلك';

  @override
  String get sleepAnalysisEmptyTitle => 'لا توجد بيانات نوم بعد';

  @override
  String get sleepAnalysisEmptySubtitle => 'سجل قيلولة لرؤية أنماطك';

  @override
  String get sleepAnalysisPerDayTitle => 'النوم في اليوم';

  @override
  String get sleepAnalysisLast7Days => 'آخر 7 أيام';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'تفصيل يومي';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'تتبع أنماط نومك';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'متوسط/يوم';

  @override
  String get sleepAnalysisTotalNapsLabel => 'إجمالي القيلولات';

  @override
  String get sleepAnalysisLongestLabel => 'الأطول';

  @override
  String get sleepAnalysisTodayLabel => 'اليوم';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيلولة',
      one: 'قيلولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'لا توجد تذكيرات متزامنة';

  @override
  String get remindersSyncErrorBody =>
      'لا يزال بإمكانك إضافة تذكيرات — اضغط + لإنشاء واحد.';

  @override
  String get remindersRetryButton => 'إعادة المحاولة';

  @override
  String get remindersAddReminderButton => 'إضافة تذكير';

  @override
  String get remindersNextReminderLabel => 'التذكير القادم';

  @override
  String get remindersCouldNotMarkDone => 'تعذر التحديد كتم';

  @override
  String get remindersDoneButton => 'تم';

  @override
  String get remindersTodaySectionTitle => 'اليوم';

  @override
  String get remindersEmptyStateTitle => 'لا توجد تذكيرات بعد';

  @override
  String get remindersEmptyStateBody => 'أضف رضاعات، نوم، أدوية وزيارات طبيب';

  @override
  String get remindersAddFirstReminderButton => 'أضف تذكيرك الأول';

  @override
  String get remindersCouldNotUpdate => 'تعذر تحديث التذكير';

  @override
  String get remindersUpcomingScheduleHeading => 'الجدول القادم';

  @override
  String get remindersCompletedTasksHeading => 'المهام المكتملة';

  @override
  String get remindersDeleteDialogTitle => 'حذف التذكير؟';

  @override
  String get remindersDeleteButton => 'حذف';

  @override
  String reminderTimeTodayAt(String time) {
    return 'اليوم • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'غداً • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'جدول تغذية الطفل';

  @override
  String get dietChartAppBarSubtitle => 'وجبات صحية لكل مرحلة';

  @override
  String get dietChartStage0To4Label => '0–4 أشهر';

  @override
  String get dietChartStage0To4Title => 'حليب فقط';

  @override
  String get dietChartStage0To4Feed1 => 'حليب الأم عند الطلب';

  @override
  String get dietChartStage0To4Feed2 => 'حليب صناعي عند الطلب';

  @override
  String get dietChartStage0To4Feed3 => 'رضاعة 8 إلى 12 مرة في 24 ساعة';

  @override
  String get dietChartStage0To4Tip =>
      'معدة حديثي الولادة صغيرة. الرضاعة المتكررة تساعدهم على النمو والشبع.';

  @override
  String get dietChartStage4To6Label => '4–6 أشهر';

  @override
  String get dietChartStage4To6Title => 'راقب الاستعداد\nللطعام الصلب';

  @override
  String get dietChartStage4To6Feed1 =>
      'حليب الأم أو الصناعي يظل الغذاء الرئيسي';

  @override
  String get dietChartStage4To6Feed2 =>
      'يمكنك البدء بتقديم أطعمة أحادية المكون';

  @override
  String get dietChartStage4To6Feed3 => 'قدم كميات صغيرة، 1 إلى 2 مرة يومياً';

  @override
  String get dietChartStage4To6AvoidCereals => 'الحبوب قبل الاستعداد';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'حليب البقر';

  @override
  String get dietChartStage4To6Tip =>
      'ابحث عن علامات: تحكم جيد في الرأس، جلوس مع دعم، إظهار اهتمام بالطعام.';

  @override
  String get dietChartStage6To8Label => '6–8 أشهر';

  @override
  String get dietChartStage6To8Title => 'ابدأ الأطعمة الأولى';

  @override
  String get dietChartStage6To8Feed1 => 'فواكه وخضروات مهروسة';

  @override
  String get dietChartStage6To8Feed2 =>
      'أطعمة غنية بالحديد مثل العدس أو الحبوب';

  @override
  String get dietChartStage6To8Feed3 => 'استمر في حليب الأم أو الصناعي';

  @override
  String get dietChartStage6To8Tip =>
      'قدم طعاماً واحداً في كل مرة وانتظر 3 أيام قبل تجربة آخر.';

  @override
  String get dietChartStage8To12Label => '8–12 شهر';

  @override
  String get dietChartStage8To12Title => 'أطعمة الأصابع';

  @override
  String get dietChartStage8To12Feed1 => 'أطعمة أصابع طرية';

  @override
  String get dietChartStage8To12Feed2 => 'بيض، زبادي، جبن';

  @override
  String get dietChartStage8To12Feed3 => 'أطعمة العائلة بدون توابل';

  @override
  String get dietChartStage8To12Tip =>
      'شجع الطفل على الأكل بنفسه لتحسين المهارات الحركية.';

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
  String get dietChartAvoidWater => 'ماء';

  @override
  String get dietChartAvoidJuice => 'عصير';

  @override
  String get dietChartAvoidSolids => 'أطعمة صلبة';

  @override
  String get dietChartAvoidHoney => 'عسل';

  @override
  String get dietChartAvoidSalt => 'ملح';

  @override
  String get dietChartAvoidSugar => 'سكر';

  @override
  String get dietChartAvoidWholeNuts => 'مكسرات كاملة';

  @override
  String get dietChartAvoidPopcorn => 'فشار';

  @override
  String get dietChartAvoidWholeGrapes => 'عنب كامل';

  @override
  String get dietChartAvoidHardFoods => 'أطعمة صلبة';

  @override
  String get dietChartMealPlannerTitle => 'مخطط الوجبات';

  @override
  String get dietChartMealPlannerSubtitle => 'خطط للوجبات والرضاعة';

  @override
  String get dietChartToggleDaily => 'يومياً';

  @override
  String get dietChartToggleWeekly => 'أسبوعياً';

  @override
  String get dietChartColumnTime => 'الوقت';

  @override
  String get dietChartColumnMeal => 'الوجبة';

  @override
  String get dietChartColumnFood => 'الطعام';

  @override
  String get dietChartColumnQuantity => 'الكمية';

  @override
  String get dietChartColumnAction => 'إجراء';

  @override
  String get dietChartAddMealButton => 'إضافة وجبة';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'إفطار';

  @override
  String get dietChartMealSnack => 'وجبة خفيفة';

  @override
  String get dietChartMealLunch => 'غداء';

  @override
  String get dietChartMealDinner => 'عشاء';

  @override
  String get dietChartFoodBananaPuree => 'مهروس الموز';

  @override
  String get dietChartFoodApplePuree => 'مهروس التفاح';

  @override
  String get dietChartFoodRiceCereal => 'حبوب الأرز';

  @override
  String get dietChartFoodPearPuree => 'مهروس الكمثرى';

  @override
  String get dietChartFoodMashedVegetables => 'خضروات مهروسة';

  @override
  String get dietChartQty2Tbsp => '2 ملعقة كبيرة';

  @override
  String get dietChartQty3Tbsp => '3 ملعقة كبيرة';

  @override
  String get dietChartAddMealTitle => 'إضافة وجبة';

  @override
  String get dietChartEditMealTitle => 'تعديل وجبة';

  @override
  String get dietChartTimeFieldLabel => 'الوقت (مثال: 09:00 ص)';

  @override
  String get dietChartMealFieldLabel => 'الوجبة (مثال: وجبة خفيفة)';

  @override
  String get dietChartFoodFieldLabel => 'الطعام';

  @override
  String get dietChartQuantityFieldLabel => 'الكمية';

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
      'يوضح الشريط الملوّن النطاق من المئين 15 إلى المئين 85 وفق معايير نمو الطفل لمنظمة الصحة العالمية (2006) — ويقع معظم الأطفال ضمنه. هذه أداة للمتابعة وليست تشخيصًا — طبيب الأطفال هو أفضل مرشد لنمو طفلك.';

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
  String get dietChartDefaultMealName => 'وجبة';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'تمت إزالة $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'تراجع';

  @override
  String get dietChartNowBadge => 'الآن';

  @override
  String get dietChartWhatToFeedLabel => 'ماذا تقدم';

  @override
  String get dietChartAvoidLabel => 'تجنب';

  @override
  String get dietChartUniqueBabyTitle => 'كل طفل فريد';

  @override
  String get dietChartUniqueBabyBody => 'اتبع إشارات طفلك واستشر طبيب الأطفال.';

  @override
  String get soundsAppBarTitle => 'أصوات وتهويدات';

  @override
  String get soundsAppBarSubtitle => 'هدئ طفلك. بلطف.';

  @override
  String get soundsTabAllSounds => 'جميع الأصوات';

  @override
  String get soundsTabFavorites => 'المفضلة';

  @override
  String get soundsNoFavoritesYet => 'لا توجد مفضلة مضافة بعد.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'تعذر تشغيل $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'صوت محيط';

  @override
  String get soundsSleepTimerLabel => 'مؤقت النوم';

  @override
  String get soundsSleepChipOff => 'إيقاف';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutesد';
  }

  @override
  String get soundsStopButton => 'إيقاف';

  @override
  String get soundNameAbcdSong => 'أغنية ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'أغنية Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'أغنية Bingo';

  @override
  String get soundNameBrahmsLullaby => 'تهويدة برامز';

  @override
  String get soundNameCalmingRain => 'مطر مهدئ';

  @override
  String get soundNameHeadShoulders => 'أغنية الرأس والكتفين';

  @override
  String get soundNameHeartbeat => 'نبضات القلب';

  @override
  String get soundNameHeyDiddle => 'أغنية Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'أغنية Hickory Dickory';

  @override
  String get soundNameHumming => 'همهمة';

  @override
  String get soundNameHushLittleBaby => 'تهويدة Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'أغنية إبريق الشاي الصغير';

  @override
  String get soundNameIfYoureHappy => 'أغنية إذا كنت سعيداً';

  @override
  String get soundNameIncyWincySpider => 'أغنية العنكبوت';

  @override
  String get soundNameLowPinkNoise => 'ضوضاء وردية منخفضة';

  @override
  String get soundNameLullaby => 'تهويدة';

  @override
  String get soundNameMaryHadALittleLamb => 'أغنية ماري والحمل الصغير';

  @override
  String get soundNameOldMacDonald => 'أغنية المزارع ماكدونالد';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'أغنية 1 2 اربط حذائي';

  @override
  String get soundNamePatACake => 'أغنية Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'مطر الاسترخاء';

  @override
  String get soundNameRockABye => 'تهويدة Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'أغنية التجديف';

  @override
  String get soundNameSoftBrownNoise => 'ضوضاء بنية ناعمة';

  @override
  String get soundNameSoftLullabySpanish => 'تهويدة ناعمة (إسبانية)';

  @override
  String get soundNameSoothingOceanWaves => 'أمواج المحيط المهدئة';

  @override
  String get soundNameTheForestIsDreaming => 'الغابة تحلم';

  @override
  String get soundNameTwinkleTwinkle => 'أغنية Twinkle Twinkle';

  @override
  String get soundNameWheelsOnTheBus => 'أغنية عجلات الحافلة';

  @override
  String get soundNameWhiteNoise => 'ضوضاء بيضاء';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'فترة قصيرة جداً — تم تجاهل النوم';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'النوم المسجل · $minutesد';
  }

  @override
  String get sleepPredictionPm => 'م';

  @override
  String get sleepPredictionAm => 'ص';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'بدأ في $time';
  }

  @override
  String get sleepPredictionWindowPassed => 'انتهت النافذة — قدم النوم الآن';

  @override
  String get sleepPredictionSleepingNowLabel => 'نائم الآن';

  @override
  String get sleepPredictionBedtimeLabel => 'وقت النوم';

  @override
  String get sleepPredictionNextNapLabel => 'القيلولة القادمة';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutesد';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'خلال $minutes دقيقة';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'أفضل نافذة: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'جدول النوم';

  @override
  String get sleepPredictionLearningEllipsis => 'جاري التعلم...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence ثقة';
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
      'هذا إرشاد وليس نصيحة طبية. كل طفل مختلف — اتبع إشارات طفلك، وتحدث مع طبيب الأطفال بشأن مخاوف النوم.';

  @override
  String get sleepConfidenceHighBadge => 'ثقة عالية';

  @override
  String get sleepConfidenceMediumBadge => 'ثقة متوسطة';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'وقت القيلولة التالية: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'وقت النوم: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'وقت القيلولة قريبًا 😴';

  @override
  String get sleepReminderBedtimeTitle => 'وقت النوم قريبًا 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'يبدأ وقت نوم الطفل حوالي $time — ابدأ بالتهدئة.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'نائم $minutesد 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window دقيقة نافذة يقظة (مخصصة)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window دقيقة نافذة يقظة';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'آخر يقظة';

  @override
  String get sleepPredictionCompletedLabel => 'مكتمل';

  @override
  String get sleepPredictionBedtimeTileTitle => 'وقت النوم';

  @override
  String get sleepPredictionNextNapTileTitle => 'القيلولة القادمة';

  @override
  String get sleepPredictionNowLabel => 'الآن';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'خلال $minutes دقيقة';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'القيلولة التالية';

  @override
  String get sleepPredictionEstimatedLabel => 'مقدر';

  @override
  String get sleepPredictionAgeNormsTip =>
      'بناءً على معايير العمر حالياً — سجل القيلولات لمدة 3–5 أيام وسيتخصص هذا التوقع لطفلك.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'تعامل مع هذا مثل توقعات الطقس — راقب أيضاً إشارات النعاس: فرك العين، التثاؤب، الشرود.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'وقت اليقظة';

  @override
  String get sleepPredictionAwakeTimerPaused => 'نائم — مؤقت اليقظة متوقف';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed دقيقة من $window دقيقة';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'الطفل نائم — اضغط إيقاف أدناه عندما يستيقظ';

  @override
  String get sleepPredictionStatusNoLogYet => 'سجل نوماً لبدء تتبع وقت اليقظة';

  @override
  String get sleepPredictionStatusOvertired =>
      'تجاوزت النافذة — قد يكون الطفل مرهقاً جداً';

  @override
  String get sleepPredictionStatusSleepySoon => 'قد يصبح الطفل ناعساً قريباً';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'يجب أن يكون الطفل مستيقظاً براحة';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'جدول اليوم الزمني';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'لم يتم تسجيل نوم اليوم بعد — ابدأ قيلولة لبناء جدولك الزمني.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'قيلولة $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'مستيقظ';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'القيلولة القادمة (متوقعة)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'راقب التثاؤب، فرك العين والتململ — الإشارة الحقيقية هي الطفل، وليس الساعة.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'سجل المزيد من القيلولات لتحسين الدقة';

  @override
  String get sleepPredictionLogASleepButton => 'تسجيل نوم';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'نائم $minutesد — اضغط للإيقاف والتسجيل';
  }

  @override
  String get sleepPredictionStartSleepNow => 'بدء النوم الآن';

  @override
  String get sleepPredictionSomethingWentWrong => 'حدث خطأ ما';

  @override
  String get bfScreenTitle => 'الرضاعة الطبيعية';

  @override
  String get bfSessionInProgress => 'الجلسة قيد التقدم...';

  @override
  String get bfTrackNursingSessions => 'تتبع جلسات الرضاعة.';

  @override
  String get bfLogAndStopButton => 'سجل وأوقف';

  @override
  String get bfStartSessionButton => 'بدء الجلسة';

  @override
  String get bfSelectSideLabel => 'اختر الجانب';

  @override
  String get bfSideLeft => 'يسار';

  @override
  String get bfSideRight => 'يمين';

  @override
  String get bfSideBoth => 'كلاهما';

  @override
  String get bfAddNotesHint => 'أضف ملاحظات...';

  @override
  String get bfTodaysSessionsHeading => 'جلسات اليوم';

  @override
  String bfSideLabel(String side) {
    return 'الجانب $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get bfErrorLoading => 'خطأ في التحميل';

  @override
  String get bfSaveError => 'تعذر الحفظ — تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get mythBustersTitle => 'تصحيح المفاهيم';

  @override
  String get mythBustersSubtitle => 'اضغط على خرافة لكشف الحقيقة.';

  @override
  String get mythBustersMythBadge => 'خرافة';

  @override
  String get mythBustersFactBadge => 'حقيقة';

  @override
  String get mythCategoryFeeding => 'الرضاعة';

  @override
  String get mythCategoryCrying => 'البكاء';

  @override
  String get mythCategorySleep => 'النوم';

  @override
  String get mythCategoryHealth => 'الصحة';

  @override
  String get mythCategoryDevelopment => 'النمو';

  @override
  String get mythBuster1Myth =>
      'يجب إعطاء العسل للأطفال لتهدئة المغص أو للطعم.';

  @override
  String get mythBuster1Fact =>
      'يجب ألا يُعطى العسل أبداً للأطفال دون سن 12 شهراً. يمكن أن يحتوي على أبواغ تسبب التسمم الوشيقي — وهو مرض شلل يهدد الحياة. أمعاء الطفل لا يمكنها منع إنبات الأبواغ كما يفعل البالغون.';

  @override
  String get mythBuster2Myth =>
      'إعطاء الماء يساعد في الحفاظ على رطوبة الطفل، خاصة في الطقس الحار.';

  @override
  String get mythBuster2Fact =>
      'يحصل الأطفال دون سن 6 أشهر على كل الترطيب الذي يحتاجونه من حليب الأم أو الصناعي، والذي يتكون من 87–88% ماء. إعطاء ماء إضافي يخفف الصوديوم في الدم (نقص صوديوم الدم) ويمكن أن يسبب نوبات. كما أنه يقلل من تناول الحليب.';

  @override
  String get mythBuster3Myth =>
      'الأطفال الذين يرضعون صناعياً ينامون لفترة أطول وأفضل من الأطفال الذين يرضعون طبيعياً.';

  @override
  String get mythBuster3Fact =>
      'تظهر الدراسات أن الأطفال الذين يرضعون صناعياً قد ينامون لفترات أطول قليلاً في البداية، لكن هذا لا يترجم إلى نتائج نوم أفضل بشكل عام. يستيقظ الأطفال الذين يرضعون طبيعياً بشكل متكرر لأن حليب الأم يهضم بشكل أسرع — هذا طبيعي بيولوجياً ووقائي.';

  @override
  String get mythBuster4Myth =>
      'ترك طفلك يبكي حتى ينام منذ الولادة يعلمه الاستقلالية.';

  @override
  String get mythBuster4Fact =>
      'حديثو الولادة غير قادرين عصبياً على تهدئة أنفسهم قبل 4–6 أشهر. الاستجابة الفورية لبكاء الرضيع تبني ارتباطاً آمناً وتنظيماً عاطفياً. تظهر الأبحاث أن التربية المستجيبة في الرضاعة لا تنتج أطفالاً معتمدين على غيرهم.';

  @override
  String get mythBuster5Myth => 'إذا كان طفلك يبكي، فلا بد أنه جائع.';

  @override
  String get mythBuster5Fact =>
      'الجوع هو مجرد سبب واحد لبكاء الأطفال. تشمل الأسباب الأخرى الإرهاق، التحفيز الزائد، الغازات المحبوسة، عدم الراحة من الحرارة، حفاض مبلل، الحاجة للتلامس، أو الألم. استخدام قائمة مراجعة قبل تقديم كل رضعة يمنع الإفراط في التغذية.';

  @override
  String get mythBuster6Myth =>
      'يجب أن ينام الأطفال طوال الليل بحلول عمر 3 أشهر.';

  @override
  String get mythBuster6Fact =>
      'الاستيقاظ ليلاً طبيعي بيولوجياً للرضع طوال السنة الأولى وما بعدها. الاستيقاظ المتكرر يدعم الرضاعة الطبيعية، ويسمح للآباء بالاطمئنان على الطفل، وقد يكون وقائياً ضد متلازمة موت الرضيع المفاجئ. \"النوم طوال الليل\" تعريف ثقافي، وليس إنجازاً تنموياً.';

  @override
  String get mythBuster7Myth => 'حمام دافئ قبل النوم سيجعل طفلك ينام دائماً.';

  @override
  String get mythBuster7Fact =>
      'يؤدي الاستحمام إلى ارتفاع ثم انخفاض سريع في درجة حرارة الجسم مما يعزز النوم لدى بعض الأطفال ولكنه قد يحفز آخرين. راقب طفلك — إذا كانت الحمامات تنشطهم، انقل وقت الاستحمام إلى الصباح.';

  @override
  String get mythBuster8Myth => 'التسنين يسبب حمى عالية وإسهالاً.';

  @override
  String get mythBuster8Fact =>
      'قد يسبب التسنين سيلان لعاب خفيف، ألم في اللثة، وارتفاع طفيف في درجة الحرارة (أقل من 38 درجة مئوية). الحمى فوق 38 درجة مئوية والإسهال لا يسببهما التسنين — بل يشيران إلى عدوى ويتطلبان تقييماً طبياً. استخدام التسنين كتفسير شامل يمكن أن يؤخر التشخيص.';

  @override
  String get mythBuster9Myth => 'وضع الكحل في أو حول عيون الطفل تقليد آمن.';

  @override
  String get mythBuster9Fact =>
      'يحتوي الكحل التجاري على الرصاص، الذي يتم امتصاصه مباشرة عبر غشاء العين والجلد. يسبب التعرض للرصاص ضرراً عصبياً لا رجعة فيه وتأخراً في النمو. لا توجد كمية آمنة من الرصاص للرضيع. هذه الممارسة، مهما كانت حسنة النية، تشكل مخاطر صحية خطيرة.';

  @override
  String get mythBuster10Myth =>
      'مشايات الأطفال تساعد الأطفال على تعلم المشي بشكل أسرع.';

  @override
  String get mythBuster10Fact =>
      'تظهر دراسات متعددة أن المشايات تؤخر المشي بالفعل لمدة تصل إلى 3–4 أسابيع. فهي تسمح للأطفال بالتحرك دون تطوير قوة الجذع والساق اللازمة للمشي المستقل. كما أنها السبب الرئيسي لإصابات السقوط على الدرج ومحظورة في كندا. اختر مركز نشاط ثابت بدلاً من ذلك.';

  @override
  String get mythBuster11Myth => 'تعريض الطفل للغتين يربكه ويؤخر الكلام.';

  @override
  String get mythBuster11Fact =>
      'تظهر الأبحاث باستمرار أن التعرض للغتين لا يسبب تأخراً لغوياً. قد يخلط الأطفال ثنائيي اللغة بين اللغات لفترة وجيزة (تبديل الرموز)، وهو علامة على الكفاءة، وليس الارتباك. إنهم يطورون نفس المفردات الإجمالية عبر كلتا اللغتين مثل أقرانهم أحاديي اللغة.';

  @override
  String get mythBuster12Myth =>
      'تدليك الطفل بالزيت يمدد الأطراف ويجعلها أقوى.';

  @override
  String get mythBuster12Fact =>
      'تدليك الطفل اللطيف بزيت جوز الهند أو السمسم مفيد للترابط، ترطيب الجلد، وزيادة الوزن لدى الأطفال الخدج. ومع ذلك، فإن تمديد أو ثني الأطراف بقوة — وهي ممارسة تسمى أحياناً \"ماليش\" — يمكن أن تسبب كسوراً، إصابات المفاصل، والألم. يجب أن يكون التدليك دائماً لطيفاً ويتبع إشارات الطفل.';

  @override
  String get mythBuster13Myth =>
      'اللبأ (أول حليب أصفر سميك) متسخ ويجب التخلص منه.';

  @override
  String get mythBuster13Fact =>
      'اللبأ هو أغلى رضعة في حياة الطفل — وغالباً ما يسمى \"الذهب السائل\". إنه مليء بالأجسام المضادة، البروتين، وخلايا الدم البيضاء التي تغلف أمعاء الرضيع وتحمي من العدوى. التخلص منه يحرم الطفل من تحصينه الأول. أرضع اللبأ خلال الساعة الأولى من الولادة كلما أمكن ذلك.';

  @override
  String get mythBuster14Myth =>
      'إعطاء ماء السكر، ماء العسل، أو جانام غوتي لحديث الولادة تقليد صحي.';

  @override
  String get mythBuster14Fact =>
      'تزيد الرضعات السابقة للولادة (أي شيء قبل حليب الأم) من خطر العدوى، وتتداخل مع الرضاعة الطبيعية، ويمكن أن تسبب تقلبات خطيرة في سكر الدم. توصي منظمة الصحة العالمية و IAP بعدم إعطاء أي شيء سوى حليب الأم (أو الحليب الصناعي الموصوف) للأشهر الستة الأولى. العسل يحمل أيضاً خطر التسمم الوشيقي تحت 12 شهراً.';

  @override
  String get mythBuster15Myth =>
      'بدء الأطعمة الصلبة مبكراً يساعد الطفل على النوم طوال الليل.';

  @override
  String get mythBuster15Fact =>
      'تظهر الدراسات المضبوطة أن إضافة الحبوب أو الأطعمة الصلبة قبل 6 أشهر لا يحسن النوم ليلاً — الاستيقاظ ليلاً مدفوع بالنمو، وليس الجوع وحده. تزيد الأطعمة الصلبة المبكرة من خطر اضطرابات المعدة، الحساسية، وتقليل تناول الحليب. ابدأ الأطعمة الصلبة حوالي 6 أشهر عندما يظهر الطفل علامات الاستعداد.';

  @override
  String get mythBuster16Myth =>
      'حلاقة رأس الطفل تجعل الشعر ينمو أكثر سمكاً وقوة.';

  @override
  String get mythBuster16Fact =>
      'يتم تحديد سمك الشعر عن طريق الجينات والبصيلات تحت الجلد — الحلاقة لا يمكنها تغيير ذلك. يتساقط شعر حديثي الولادة بشكل طبيعي ويتم استبداله في السنة الأولى بغض النظر. حفل الموندان تقليد ثقافي ذو مغزى، لكن ليس له أي تأثير على جودة الشعر المستقبلية، لذا لا يوجد سبب طبي للقيام بذلك.';

  @override
  String get mythBuster17Myth =>
      'يجب لف الطفل المصاب بالحمى جيداً لـ \"تعريقها\".';

  @override
  String get mythBuster17Fact =>
      'لف الطفل المصاب بالحمى يحبس الحرارة ويدفع درجة الحرارة للارتفاع — وهو أمر خطير عند الرضع. ألبس الطفل المصاب بالحمى ملابس خفيفة، حافظ على راحة الغرفة، قدم رضعات إضافية، واستخدم جرعات الباراسيتامول المعتمدة من الطبيب. أي حمى ≥38 درجة مئوية تحت 3 أشهر تحتاج إلى طبيب فوراً.';

  @override
  String get mythBuster18Myth =>
      'بودرة التلك تحافظ على جفاف الطفل وتمنع الطفح الجلدي.';

  @override
  String get mythBuster18Fact =>
      'يمكن لجزيئات التلك المستنشقة أن تضر رئتي الرضيع بشكل خطير، ولا تفعل البودرة الكثير لمنع طفح الحفاض. تنصح التوجيهات الطبية الآن بعدم استخدام البودرة السائبة تماماً. لمنع الطفح الجلدي، استخدم التغييرات الفورية، التجفيف اللطيف، وكريم حاجز أكسيد الزنك بدلاً من ذلك.';

  @override
  String get mythBuster19Myth => 'حمل طفلك كثيراً سيفسده.';

  @override
  String get mythBuster19Fact =>
      'لا يمكنك إفساد طفل بالتلامس. الحمل المستجيب في الأشهر الأولى يخفض هرمونات التوتر، ويدعم نمو الدماغ، ويحسن الرضاعة، ويبني ارتباطاً آمناً. الأطفال الذين يتم حملهم والاستجابة لهم بشكل موثوق يصبحون في الواقع أطفالاً أكثر استقلالية، وليس العكس.';

  @override
  String get mythBuster20Myth =>
      'ترك الطفل يقف أو يقفز على حجرك يسبب تقوس الساقين.';

  @override
  String get mythBuster20Fact =>
      'التقوس الخفيف للساقين طبيعي عند جميع الأطفال ويستقيم بشكل طبيعي بحلول سن 2–3 سنوات. الوقوف والقفز المدعوم لا يثني العظام — بل يقوي عضلات الساق وهو جزء صحي من النمو الحركي. التقوس المستمر أو المتفاقم بعد سن 2 هو ما يستحق مراجعة الطبيب.';

  @override
  String get historyScreenTitle => 'السجل';

  @override
  String get historyScreenSubtitle => 'جميع أنشطتك المتتبعة';

  @override
  String get historyDateToday => 'اليوم';

  @override
  String get historyDateYesterday => 'أمس';

  @override
  String get historyNoEntriesYet => 'لا توجد إدخالات بعد';

  @override
  String get historyStartTrackingPrompt => 'ابدأ التتبع لرؤية النشاط هنا';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'فشل تحميل السجل';

  @override
  String get historyRetryButton => 'إعادة المحاولة';

  @override
  String get historyTypeFeed => 'رضاعة';

  @override
  String get historyTypeBreastfeed => 'رضاعة طبيعية';

  @override
  String get historyTypeBreastLeft => 'ثدي (يسار)';

  @override
  String get historyTypeBreastRight => 'ثدي (يمين)';

  @override
  String get historyTypeBottle => 'رضاعة صناعية';

  @override
  String get historyTypeSolidFood => 'طعام صلب';

  @override
  String get historyTypePump => 'شفط';

  @override
  String get historyTypeDiaper => 'حفاض';

  @override
  String get historyTypeSleep => 'نوم';

  @override
  String get historyTypeWater => 'ماء';

  @override
  String get historyTypeTemperature => 'درجة الحرارة';

  @override
  String get historyTypeGrowth => 'نمو';

  @override
  String get historyTypeActivity => 'نشاط';

  @override
  String historyMlBottle(String ml) {
    return '$mlمل رضاعة';
  }

  @override
  String get historyDefaultSolidFood => 'طعام صلب';

  @override
  String get historyLeftSide => 'الجانب الأيسر';

  @override
  String get historyRightSide => 'الجانب الأيمن';

  @override
  String historyMlPumped(String ml) {
    return '$mlمل شفط';
  }

  @override
  String get historyPumped => 'شفط';

  @override
  String historySideLabel(String side) {
    return 'الجانب $side';
  }

  @override
  String get historySleepSession => 'جلسة نوم';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesد';
  }

  @override
  String historyMlAmount(String ml) {
    return '$mlمل';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°م';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°م — حمى';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weightكجم · $heightسم';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weightكجم';
  }

  @override
  String historyHeightCm(String height) {
    return '$heightسم';
  }

  @override
  String get helpTipsAppBarTitle => 'مساعدة ونصائح';

  @override
  String get helpTipsAppBarSubtitle => 'توجيه لطيف لـ\nالأشهر الـ 12 الأولى.';

  @override
  String get helpTipsSearchHint => 'البحث عن نصائح...';

  @override
  String get helpTipsCategoryAll => 'الكل';

  @override
  String get helpTipsCategoryFeeding => 'الرضاعة';

  @override
  String get helpTipsCategorySleep => 'النوم';

  @override
  String get helpTipsCategoryCrying => 'البكاء';

  @override
  String get helpTipsCategoryGrowth => 'النمو';

  @override
  String get helpTipsCategoryCare => 'الرعاية';

  @override
  String get helpTipsMostPopularSectionTitle => 'الأكثر شيوعاً';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'أساسيات النوم';

  @override
  String get helpTipsViewAllLink => 'عرض الكل ›';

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
      'توجيه عام فقط — اتبع دائماً نصيحة طبيب الأطفال.';

  @override
  String get helpTipsCard1Title => 'وقت الرضاعة وماذا تقدم';

  @override
  String get helpTipsCard1Subtitle =>
      'رضاعة قائمة على الإنجازات من 0 إلى 12 شهراً.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 أشهر: حليب الأم أو الصناعي فقط — لا حاجة لماء، عصير أو أطعمة صلبة.';

  @override
  String get helpTipsCard1Point2 =>
      'حديثو الولادة يرضعون 8–12 مرة يومياً؛ أرضع عند الطلب، وليس حسب الساعة.';

  @override
  String get helpTipsCard1Point3 =>
      'حوالي 6 أشهر: ابدأ الأطعمة الصلبة عندما يجلس الطفل مع دعم ويظهر اهتماماً بالطعام.';

  @override
  String get helpTipsCard1Point4 =>
      'الأطعمة الأولى: مهروس غني بالحديد مثل الحبوب المدعمة، العدس، الخضروات المهروسة.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 أشهر: 2–3 وجبات صلبة صغيرة يومياً بجانب رضعات الحليب.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 شهر: أطعمة أصابع طرية؛ دع الطفل يأكل بنفسه لبناء المهارات.';

  @override
  String get helpTipsCard1Point7 =>
      'تجنب العسل قبل سن 1 والملح أو السكر المضاف في طعام الطفل.';

  @override
  String get helpTipsCard2Title => 'الحساسية والأطعمة المسببة للحساسية';

  @override
  String get helpTipsCard2Subtitle =>
      'تقديم الفول السوداني، البيض، الألبان بأمان.';

  @override
  String get helpTipsCard2Point1 =>
      'قدم مسببات الحساسية (فول سوداني، بيض، ألبان، قمح، سمك) واحداً تلو الآخر من عمر ~6 أشهر.';

  @override
  String get helpTipsCard2Point2 =>
      'التقديم المبكر وقائي — التأخير لا يمنع الحساسية.';

  @override
  String get helpTipsCard2Point3 =>
      'قدم كمية صغيرة في الصباح حتى تتمكن من مراقبة ردود الفعل خلال اليوم.';

  @override
  String get helpTipsCard2Point4 =>
      'انتظر 2–3 أيام قبل إضافة مسبب حساسية جديد آخر.';

  @override
  String get helpTipsCard2Point5 =>
      'علامات رد الفعل الخفيف: طفح جلدي حول الفم، خلايا، قيء — اتصل بطبيبك.';

  @override
  String get helpTipsCard2Point6 =>
      'صعوبة التنفس، تورم الوجه/اللسان أو الارتخاء = طوارئ، اطلب المساعدة فوراً.';

  @override
  String get helpTipsCard2Point7 =>
      'استمر في تقديم مسببات الحساسية التي يتحملها الطفل بانتظام للحفاظ على التحمل.';

  @override
  String get helpTipsCard3Title => 'مساعدة الرضاعة الطبيعية';

  @override
  String get helpTipsCard3Subtitle => 'الالتقام، الإمداد، الشفط، الفطام.';

  @override
  String get helpTipsCard3Point1 =>
      'التقام جيد: فم الطفل مفتوح على اتساعه، الذقن يلمس الثدي، هالة الثدي مرئية أكثر فوق الشفة العليا.';

  @override
  String get helpTipsCard3Point2 =>
      'يجب ألا تكون الرضاعة مؤلمة — الألم المستمر يعني عادةً التقاماً سطحياً.';

  @override
  String get helpTipsCard3Point3 =>
      'الإمداد يعمل عند الطلب: كلما رضع الطفل (أو شفطت)، زاد إنتاج الحليب.';

  @override
  String get helpTipsCard3Point4 =>
      'توقع رضاعة مكثفة في المساء وخلال طفرات النمو — هذا طبيعي، وليس نقصاً في الإمداد.';

  @override
  String get helpTipsCard3Point5 =>
      'الحفاضات المبللة الكافية (6+ يومياً بعد اليوم الخامس) هي أفضل علامة على أن الطفل يحصل على ما يكفي.';

  @override
  String get helpTipsCard3Point6 =>
      'تخزين الحليب المشفوط: ~4 ساعات في درجة حرارة الغرفة، 4 أيام في الثلاجة، 6 أشهر في الفريزر.';

  @override
  String get helpTipsCard3Point7 =>
      'افطم تدريجياً — قلل رضعة واحدة كل بضعة أيام لتجنب الاحتقان.';

  @override
  String get helpTipsCard4Title => 'الرضاعة الصناعية';

  @override
  String get helpTipsCard4Subtitle =>
      'الاختيار، الخلط، التخزين، الرضاعة الموزونة.';

  @override
  String get helpTipsCard4Point1 =>
      'أي حليب رضيع مدعم بالحديد يناسب طفلك جيداً — الغالي لا يعني الأفضل.';

  @override
  String get helpTipsCard4Point2 =>
      'اتبع دائماً نسبة الماء إلى المسحوق الدقيقة على العلبة؛ لا تخفف أو تركز أبداً.';

  @override
  String get helpTipsCard4Point3 =>
      'استخدم ماءً آمناً؛ للرضع الصغار اغلي الماء وبرده حيثما نصح بذلك.';

  @override
  String get helpTipsCard4Point4 =>
      'تخلص من الحليب المتروك في درجة حرارة الغرفة لأكثر من ساعة بعد بدء الرضاعة.';

  @override
  String get helpTipsCard4Point5 =>
      'الرضاعات المحضرة تبقى حتى 24 ساعة في الثلاجة — لا تسخنها مرتين أبداً.';

  @override
  String get helpTipsCard4Point6 =>
      'جرب الرضاعة الموزونة: اجعل الطفل في وضع مستقيم، الرضاعة أفقية، دع الطفل يتوقف.';

  @override
  String get helpTipsCard4Point7 =>
      'تغيير العلامات التجارية نادراً ما يحل التململ — تحدث إلى طبيبك قبل التغيير.';

  @override
  String get helpTipsCard5Title => 'النوم – الجداول والنوم الآمن';

  @override
  String get helpTipsCard5Subtitle =>
      'ساعات حسب العمر، القيلولات، الاستيقاظ الليلي، أساسيات النوم الآمن.';

  @override
  String get helpTipsCard5Point1 =>
      'أساسيات النوم الآمن: وحيداً، على الظهر، في سرير — كل نوم، في كل مرة.';

  @override
  String get helpTipsCard5Point2 =>
      'اجعل السرير خالياً: لا وسائد، بطانيات، حواجز أو ألعاب طرية في السنة الأولى.';

  @override
  String get helpTipsCard5Point3 =>
      'ينام حديثو الولادة 14–17 ساعة في فترات قصيرة؛ بحلول 6 أشهر ينام الكثيرون ليالٍ أطول.';

  @override
  String get helpTipsCard5Point4 =>
      'راقب فترات اليقظة، وليس الساعة — الطفل المرهق جداً يقاوم النوم بقوة أكبر.';

  @override
  String get helpTipsCard5Point5 =>
      'روتين نوم قصير وثابت (حمام، رضاعة، أغنية) يشير إلى أن النوم قادم.';

  @override
  String get helpTipsCard5Point6 =>
      'الاستيقاظ الليلي طبيعي جيداً في السنة الأولى — تقل تدريجياً.';

  @override
  String get helpTipsCard5Point7 =>
      'شارك الغرفة (لا تشارك السرير) لمدة 6 أشهر على الأقل.';

  @override
  String get helpTipsCard6Title => 'فهم البكاء';

  @override
  String get helpTipsCard6Subtitle => 'أنواع البكاء وكيفية التهدئة.';

  @override
  String get helpTipsCard6Point1 =>
      'بكاء الجوع إيقاعي ويتصاعد؛ بكاء الألم مفاجئ وعالي النبرة.';

  @override
  String get helpTipsCard6Point2 =>
      'راجع القائمة: جائع ← حفاض ← متعب ← حار/بارد جداً ← يحتاج راحة.';

  @override
  String get helpTipsCard6Point3 =>
      'الـ 5 S\'s تهدئ معظم الأطفال: قماط، وضع جانبي، همس، أرجحة، مص.';

  @override
  String get helpTipsCard6Point4 =>
      'بكاء \"ساعة السحر\" المسائية يبلغ ذروته حوالي 6 أسابيع ويهدأ بحلول 3–4 أشهر.';

  @override
  String get helpTipsCard6Point5 =>
      'المغص = 3+ ساعات بكاء، 3+ أيام في الأسبوع في طفل سليم — يمر، وليس خطأك.';

  @override
  String get helpTipsCard6Point6 =>
      'لا بأس بوضع الطفل بأمان وأخذ استراحة لمدة 5 دقائق.';

  @override
  String get helpTipsCard6Point7 =>
      'صوت البكاء غير معتاد، ضعيف، أو مع حمى؟ اتصل بطبيب الأطفال.';

  @override
  String get helpTipsCard7Title => 'إنجازات النمو';

  @override
  String get helpTipsCard7Subtitle => 'أهداف الوزن، الطول، محيط الرأس.';

  @override
  String get helpTipsCard7Point1 =>
      'معظم الأطفال يستعيدون وزن ولادتهم بحلول أسبوعين ويضاعفونه بحلول ~5 أشهر.';

  @override
  String get helpTipsCard7Point2 =>
      'اتباع منحنى نموهم الخاص يهم أكثر من أي رقم واحد.';

  @override
  String get helpTipsCard7Point3 => 'تتبع الوزن، الطول ومحيط الرأس في كل فحص.';

  @override
  String get helpTipsCard7Point4 =>
      'تحدث قفزات كبيرة حول طفرات النمو: ~3 أسابيع، 6 أسابيع، 3 أشهر، 6 أشهر.';

  @override
  String get helpTipsCard7Point5 =>
      'نطاقات الإنجازات واسعة — الحبو في أي وقت 6–11 شهراً طبيعي.';

  @override
  String get helpTipsCard7Point6 =>
      'سجل القياسات في المتتبع لرؤية المنحنى بمرور الوقت.';

  @override
  String get helpTipsCard7Point7 =>
      'عبور خطي مئويتين للأعلى أو للأسفل؟ يستحق المناقشة مع طبيبك.';

  @override
  String get helpTipsCard8Title => 'التسنين';

  @override
  String get helpTipsCard8Subtitle => 'العلامات، التهدئة، وما ليس تسنيناً.';

  @override
  String get helpTipsCard8Point1 =>
      'أول سن يظهر عادةً بين 4–10 أشهر (نطاق طبيعي ضخم).';

  @override
  String get helpTipsCard8Point2 =>
      'علامات حقيقية: سيلان لعاب، مضغ كل شيء، تورم اللثة، تململ خفيف.';

  @override
  String get helpTipsCard8Point3 =>
      'ليس تسنيناً: حمى عالية، إسهال، طفح جلدي — راجع طبيباً لذلك.';

  @override
  String get helpTipsCard8Point4 =>
      'هدئ باستخدام عضاضة مبردة (غير مجمدة) أو قطعة قماش نظيفة باردة للمضغ.';

  @override
  String get helpTipsCard8Point5 =>
      'تجنب جل/قلائد التسنين — تحمل مخاطر حقيقية وفوائد قليلة.';

  @override
  String get helpTipsCard8Point6 =>
      'ابدأ التنظيف من أول سن بمسحة بحجم حبة الأرز من معجون أسنان بالفلورايد.';

  @override
  String get helpTipsCard9Title => 'الاستحمام والعناية بالبشرة';

  @override
  String get helpTipsCard9Subtitle =>
      'تكرار الاستحمام، العناية بالحبل السري، البشرة الجافة.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 حمامات أسبوعياً كافية للأطفال الصغار — الحمامات اليومية تجفف البشرة.';

  @override
  String get helpTipsCard9Point2 =>
      'استحم بالإسفنج حتى يسقط جذع الحبل السري (1–3 أسابيع)؛ حافظ على جفاف الجذع.';

  @override
  String get helpTipsCard9Point3 =>
      'درجة حرارة الماء ~37–38°م — اختبر دائماً بمعصمك أو مرفقك أولاً.';

  @override
  String get helpTipsCard9Point4 =>
      'لا تترك الطفل دون مراقبة في الماء، ولو للحظة.';

  @override
  String get helpTipsCard9Point5 =>
      'مرطب خالٍ من العطور بعد الحمامات يساعد البشرة الجافة أو المتقشرة.';

  @override
  String get helpTipsCard9Point6 =>
      'حب الشباب عند الأطفال وقبعة المهد الخفيفة طبيعية وتزول من تلقاء نفسها.';

  @override
  String get helpTipsCard10Title => 'أساسيات الحفاضات';

  @override
  String get helpTipsCard10Subtitle => 'تكرار التغيير، منع الطفح والعناية.';

  @override
  String get helpTipsCard10Point1 =>
      'توقع 6–10 تغييرات للحفاض يومياً في أسابيع حديثي الولادة.';

  @override
  String get helpTipsCard10Point2 =>
      'غير الحفاض بعد كل تبرز؛ ليلاً، تغيير وقت الرضاعة كافٍ ما لم يتسخ.';

  @override
  String get helpTipsCard10Point3 =>
      'منع الطفح: غير فوراً، جفف بالتربيت، وامنح بعض الوقت اليومي بدون حفاض.';

  @override
  String get helpTipsCard10Point4 =>
      'كريم حاجز سميك من أكسيد الزنك عند أول علامة احمرار يعمل بشكل أفضل.';

  @override
  String get helpTipsCard10Point5 =>
      'الطفح الذي يكون أحمر زاهياً، متقرحاً، أو يستمر 3+ أيام يحتاج نظرة طبيب.';

  @override
  String get helpTipsCard10Point6 => 'امسح من الأمام إلى الخلف، خاصة للفتيات.';

  @override
  String get helpTipsCard11Title => 'وقت البطن واللعب';

  @override
  String get helpTipsCard11Subtitle => 'بناء رقاب قوية وعقول سعيدة.';

  @override
  String get helpTipsCard11Point1 =>
      'ابدأ وقت البطن من اليوم الأول: 2–3 دقائق، بضع مرات يومياً، دائماً مستيقظاً ومراقباً.';

  @override
  String get helpTipsCard11Point2 =>
      'ابنِ ما يصل إلى 15–30 دقيقة إجمالية يومياً بحلول 2–3 أشهر.';

  @override
  String get helpTipsCard11Point3 =>
      'الطفل يكره ذلك؟ جرب وقت البطن من الصدر إلى الصدر أو منشفة ملفوفة تحت الذراعين.';

  @override
  String get helpTipsCard11Point4 =>
      'التحدث، الغناء والقراءة لطفلك هي أفضل \"لعبة\" لبناء الدماغ.';

  @override
  String get helpTipsCard11Point5 =>
      'الأنماط عالية التباين تبهر حديثي الولادة؛ الأدوات المنزلية البسيطة تتفوق على الألعاب الفاخرة.';

  @override
  String get helpTipsCard11Point6 =>
      'لا وقت للشاشات قبل 18 شهراً (مكالمات الفيديو مع العائلة جيدة).';

  @override
  String get helpTipsCard12Title => 'متى تتصل بالطبيب';

  @override
  String get helpTipsCard12Subtitle => 'علامات حمراء يجب أن يعرفها كل أب.';

  @override
  String get helpTipsCard12Point1 =>
      'تحت 3 أشهر مع حمى ≥ 38°م (100.4°ف): اتصل فوراً — ليلاً أو نهاراً.';

  @override
  String get helpTipsCard12Point2 =>
      'صعوبة التنفس، شفاه زرقاء، أو أنين مع كل نفس = طوارئ.';

  @override
  String get helpTipsCard12Point3 =>
      'علامات الجفاف: حفاضات مبللة أقل، لا دموع، بقعة ناعمة غائرة.';

  @override
  String get helpTipsCard12Point4 =>
      'لا يرضع لعدة رضعات متتالية، أو يتقيأ كل شيء (خاصة القيء الأخضر).';

  @override
  String get helpTipsCard12Point5 =>
      'ارتخاء غير عادي، صعوبة في الاستيقاظ، أو بكاء عالي النبرة لا يمكن تهدئته.';

  @override
  String get helpTipsCard12Point6 => 'طفح جلدي لا يبهت عند الضغط عليه بكوب.';

  @override
  String get helpTipsCard12Point7 =>
      'ثق بحدسك — أنت تعرف طفلك بشكل أفضل؛ لا \"تزعج\" الطبيب أبداً.';

  @override
  String get helpfulVideosScreenTitle => 'فيديوهات مفيدة';

  @override
  String get helpfulVideosSubtitle => 'مواضيع يوتيوب مختارة للآباء الجدد';

  @override
  String get helpfulVideosWatchOnYoutube => 'شاهد على يوتيوب';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'تعذر فتح يوتيوب. هل هو مثبت؟';

  @override
  String get helpfulVideosUnableToConnect =>
      'تعذر الاتصال بموجهات منصة الرابط.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'الرضاعة الطبيعية';

  @override
  String get helpfulVideosGoodLatchTitle => 'كيفية الحصول على التقام جيد';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'دليل خطوة بخطوة لتحقيق التقام عميق يمنع ألم الحلمة ويضمن نقل الحليب بكفاءة.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'زيادة إمداد حليب الأم';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'نصائح قائمة على الأدلة لتعزيز إنتاج الحليب بما في ذلك تكرار الرضاعة والوضعية.';

  @override
  String get helpfulVideosPositionsTitle => 'وضعيات الرضاعة الطبيعية';

  @override
  String get helpfulVideosPositionsDescription =>
      'حمل المهد، المهد المتقاطع، حمل كرة القدم والاستلقاء الجانبي — ابحث عن الوضعية الأكثر راحة لك.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'شفط وتخزين حليب الأم';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'كيفية استخدام مضخة الثدي بفعالية وإرشادات التخزين الآمن للحليب المشفوط.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'تدليك الطفل';

  @override
  String get helpfulVideosIndianMassageTitle => 'تدليك الطفل الهندي بالزيت';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'تقنية الماليش التقليدية باستخدام زيت جوز الهند أو السمسم — تعزز الترابط، النمو والنوم.';

  @override
  String get helpfulVideosColicMassageTitle => 'تدليك الطفل لتخفيف المغص';

  @override
  String get helpfulVideosColicMassageDescription =>
      'ضربات تدليك بطن لطيفة تساعد في تخفيف الغازات المحبوسة وألم المغص عند الرضع.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'روتين تدليك كامل للجسم';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'روتين تدليك كامل من الرأس إلى أخمص القدمين لحديثي الولادة والأطفال الصغار — آمن ومهدئ.';

  @override
  String get helpfulVideosCategorySleepTraining => 'تدريب النوم';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'إعداد روتين وقت النوم';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'كيفية إنشاء روتين وقت نوم ثابت ومهدئ يشير إلى وقت النوم لدماغ طفلك.';

  @override
  String get helpfulVideosSafeSleepTitle => 'إرشادات النوم الآمن (منع SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'توصيات النوم الآمن AAP — العودة للنوم، سطح ثابت، مشاركة الغرفة والمزيد.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'فهم فترات اليقظة';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'كيفية توقيت القيلولات حسب فترات اليقظة المناسبة للعمر لمنع الإرهاق والاستيقاظ الليلي.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'طرق تدريب النوم اللطيفة';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'نظرة عامة على طريقة فيربر، طريقة التلاشي، ونهج عدم البكاء — الإيجابيات، السلبيات وكيفية الاختيار.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'تهدئة البكاء';

  @override
  String get helpfulVideosFiveSTitle => 'طرق هارفي كارب الـ 5 للتهدئة';

  @override
  String get helpfulVideosFiveSDescription =>
      'قماط، جانب/بطن، همس، أرجحة، مص — الطريقة المثبتة لتهدئة رضيع متململ بسرعة.';

  @override
  String get helpfulVideosSwaddleTitle => 'كيفية تقميط حديث الولادة';

  @override
  String get helpfulVideosSwaddleDescription =>
      'تقنية التقميط الصحيحة التي تبقي الطفل مريحاً، آمناً ونائماً لفترة أطول دون ارتخاء.';

  @override
  String get helpfulVideosColicTitle => 'فهم المغص';

  @override
  String get helpfulVideosColicDescription =>
      'ما هو المغص، ما الذي يسببه، واستراتيجيات قائمة على الأدلة يمكن أن تساعد في تقليل البكاء الشديد.';

  @override
  String get helpfulVideosBabywearingTitle => 'حمل الطفل لتهدئة البكاء';

  @override
  String get helpfulVideosBabywearingDescription =>
      'كيف يقلل حمل الطفل من البكاء، يدعم النمو، ويسمح لك بالبقاء حراً اليدين.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'الأطعمة الأولى';

  @override
  String get helpfulVideosStartingSolidsTitle => 'بدء الأطعمة الصلبة في 6 أشهر';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'علامات الاستعداد للأطعمة الصلبة، ما الذي يجب تقديمه أولاً، وكيفية تقديم نكهات جديدة بأمان.';

  @override
  String get helpfulVideosBlwTitle => 'دليل الفطام بقيادة الطفل';

  @override
  String get helpfulVideosBlwDescription =>
      'مقدمة إلى BLW — تقديم أطعمة أصابع طرية من البداية بدلاً من المهروس، وكيفية القيام بذلك بأمان.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'أطعمة الطفل الهندية الأولى';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'كشري، ماء العدس، عصيدة راجي، وغيرها من الأطعمة الهندية التقليدية المثالية للأطفال لأول مرة.';

  @override
  String get helpfulVideosAllergensTitle => 'تقديم مسببات الحساسية بأمان';

  @override
  String get helpfulVideosAllergensDescription =>
      'كيف ومتى تقدم أهم مسببات الحساسية (فول سوداني، بيض، ألبان، سمك) لتقليل خطر الحساسية.';

  @override
  String get reassuranceMsgOverwhelmed => 'كل أب يشعر بالإرهاق أحياناً.';

  @override
  String get reassuranceMsgNotPerfect =>
      'لا يجب أن تكون مثالياً — فقط كن حاضراً.';

  @override
  String get reassuranceMsgAskForHelp => 'طلب المساعدة علامة على القوة.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'طفلك يعرف أنك تحبه.';

  @override
  String get reassuranceMsgPhaseWillPass => 'هذه المرحلة ستمر.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'استرح عندما تستطيع.';

  @override
  String get reassuranceMsgYouAreEnough => 'أنت كافٍ.';

  @override
  String get reassuranceMsgTrustInstincts => 'ثق بحدسك.';

  @override
  String get reassuranceMsgOkayToCry => 'لا بأس أن تبكي أنت أيضاً.';

  @override
  String get reassuranceMsgNotAlone => 'أنت لست وحدك.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'حقيقة أنك قلق تعني أنك أب جيد.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'التقدم فوق الكمال — كل يوم.';

  @override
  String get reassuranceHelplineVandrevalaName => 'مؤسسة فاندريفالا';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'خط مساعدة مجاني للصحة النفسية 24/7 — اتصل في أي وقت، ليلاً أو نهاراً.';

  @override
  String get reassuranceHelplineICallName => 'آي-كول (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'استشارة نفسية مجانية — من الاثنين إلى السبت، 8 ص إلى 10 م.';

  @override
  String get reassuranceHelplineSnehiName => 'خط مساعدة سنيحي';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'دعم عاطفي ومنع الانتحار — من الاثنين إلى الجمعة، 8 ص إلى 10 م.';

  @override
  String get reassuranceAppBarTitle => 'أنت تقوم بعمل رائع';

  @override
  String get reassuranceSupportHelplinesTitle => 'خطوط مساعدة الدعم';

  @override
  String get reassuranceMoreRemindersTitle => 'المزيد من التذكيرات';

  @override
  String get reassuranceReminderForYouLabel => 'تذكير لك';

  @override
  String get reassuranceTapForNextLabel => 'اضغط لسياق القالب التالي';

  @override
  String get reassuranceBreathingExerciseTitle => 'تمرين تنفس';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'تنفس الصندوق 4-4-4 لتهدئة جهازك العصبي';

  @override
  String get reassuranceReadyLabel => 'جاهز';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'شهيق';

  @override
  String get reassuranceBreathPhaseHold => 'حبس';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'زفير';

  @override
  String get reassuranceBreathPhaseRest => 'راحة';

  @override
  String get reassuranceBreathChipIn => 'شهيق';

  @override
  String get reassuranceBreathChipHold => 'حبس';

  @override
  String get reassuranceBreathChipOut => 'زفير';

  @override
  String get reassuranceStopExerciseButton => 'إيقاف التمرين';

  @override
  String get reassuranceStartBreathingButton => 'بدء التنفس';

  @override
  String get reassuranceCallButton => 'اتصال';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'الدورات المكتملة: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'تعذر فتح طالب الأرقام لـ $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'متتبع الماء';

  @override
  String get waterTrackerAppBarSubtitle => 'حافظ على رطوبتك.';

  @override
  String get waterTrackerTodaysLogTitle => 'سجل اليوم';

  @override
  String get waterTrackerErrorLoadingData => 'خطأ في تحميل البيانات';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$mlمل';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'من هدف $goalمل';
  }

  @override
  String get waterTrackerQuickAddTitle => 'إضافة سريعة';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$mlمل';
  }

  @override
  String get waterTrackerSaveError =>
      'تعذر الحفظ — تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get vaccinationAgeBirth => 'ولادة';

  @override
  String get vaccinationAge6Weeks => '6 أسابيع';

  @override
  String get vaccinationAge10Weeks => '10 أسابيع';

  @override
  String get vaccinationAge14Weeks => '14 أسبوع';

  @override
  String get vaccinationAge6Months => '6 أشهر';

  @override
  String get vaccinationAge9Months => '9 أشهر';

  @override
  String get vaccinationAge12Months => '12 شهر';

  @override
  String get vaccinationAge15Months => '15 شهر';

  @override
  String get vaccinationAge18Months => '18 شهر';

  @override
  String get vaccinationAge2Years => 'سنتان';

  @override
  String get vaccinationAge4To6Years => '4–6 سنوات';

  @override
  String get vaccinationScheduleTitle => 'جدول التطعيمات';

  @override
  String get vaccinationTrackImmunizationSubtitle => 'تتبع إنجازات التحصين.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'قم بإعداد تفاصيل الطفل أولاً';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'أضف تاريخ ميلاد طفلك حتى نتمكن من بناء جدول تطعيمات مخصص.';

  @override
  String get vaccinationAppBarTitle => 'التطعيمات';

  @override
  String get vaccinationAppBarSubtitle => 'تتبع لقاحات طفلك وابق محمياً';

  @override
  String get vaccinationOnTrackTitle => 'أنت على المسار الصحيح';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لقاحات متأخرة',
      one: 'لقاح واحد متأخر',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'لا توجد لقاحات متأخرة الآن.';

  @override
  String get vaccinationConsultPediatricianBody => 'يرجى استشارة طبيب الأطفال.';

  @override
  String get vaccinationGivenLabel => 'لقاحات معطاة';

  @override
  String get vaccinationCompletedLabel => 'مكتمل';

  @override
  String get vaccinationAgeGroupsTitle => 'الفئات العمرية';

  @override
  String get vaccinationTrackByAgeSubtitle => 'تتبع اللقاحات حسب العمر';

  @override
  String get vaccinationSearchHint => 'البحث عن لقاحات أو أمراض...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'لا توجد لقاحات في هذه الفئة العمرية.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'لا توجد نتائج لـ \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'مستحق في';

  @override
  String get vaccinationStatusLabel => 'الحالة';

  @override
  String get vaccinationStatusDone => 'تم';

  @override
  String get vaccinationStatusOverdue => 'متأخر';

  @override
  String get vaccinationStatusUpcoming => 'قادم';

  @override
  String get vaccinationNotesLabel => 'ملاحظات';

  @override
  String get vaccinationAddNoteLabel => 'إضافة ملاحظة';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return 'تم إلغاء تحديد $title';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return 'تم تحديد $title كتم';
  }

  @override
  String get vaccinationUndoButton => 'تراجع';

  @override
  String get vaccinationMarkDoneButton => 'تحديد كتم';

  @override
  String get vaccinationStatusCompleted => 'مكتمل';

  @override
  String get vaccinationStatusDueNow => 'مستحق الآن';
}
