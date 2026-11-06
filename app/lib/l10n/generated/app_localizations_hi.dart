// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'ऐप से बाहर निकलें?';

  @override
  String get shellExitAppBody =>
      'क्या आप वाकई OneBaby से बाहर निकलना चाहते हैं?';

  @override
  String get shellCancelButton => 'रद्द करें';

  @override
  String get shellExitButton => 'बाहर निकलें';

  @override
  String get shellNavHome => 'होम';

  @override
  String get shellNavCry => 'रोना';

  @override
  String get shellNavSleep => 'नींद';

  @override
  String get shellNavRemind => 'रिमाइंडर';

  @override
  String get shellNavProfile => 'प्रोफ़ाइल';

  @override
  String get splashWordmarkOne => 'वन ';

  @override
  String get splashWordmarkBaby => 'बेबी';

  @override
  String get splashTagline => 'बेहतर पेरेंटिंग के लिए AI बेबी केयर';

  @override
  String get splashLoading => 'लोड हो रहा है...';

  @override
  String get toolCryAnalyzerTitle => 'क्राई एनालाइज़र';

  @override
  String get toolCryAnalyzerDescription =>
      'AI का उपयोग करके पहचानें कि आपके बच्चे के रोने का क्या मतलब है।';

  @override
  String get toolSleepPredictionTitle => 'नींद का अनुमान';

  @override
  String get toolSleepPredictionDescription =>
      'AI-संचालित अगली नींद के समय का अनुमान।';

  @override
  String get toolTrackerTitle => 'ट्रैकर';

  @override
  String get toolTrackerDescription =>
      'दूध पिलाना, नींद, डायपर, विकास चार्ट और सारांश।';

  @override
  String get toolVaccinationTitle => 'टीकाकरण ट्रैकर';

  @override
  String get toolVaccinationDescription => 'टीकाकरण का शेड्यूल और ट्रैकिंग।';

  @override
  String get toolDietChartTitle => 'बेबी डाइट चार्ट';

  @override
  String get toolDietChartDescription => 'उम्र के अनुसार भोजन और डाइट प्लान।';

  @override
  String get toolUsefulTipsTitle => 'उपयोगी टिप्स';

  @override
  String get toolUsefulTipsDescription => 'उम्र के अनुसार पेरेंटिंग टिप्स।';

  @override
  String get toolMythbustersTitle => 'मिथक तोड़ें';

  @override
  String get toolMythbustersDescription =>
      'बेबी केयर से जुड़े आम मिथकों की सच्चाई जानें।';

  @override
  String get toolHealthRecordsTitle => 'स्वास्थ्य रिकॉर्ड';

  @override
  String get toolHealthRecordsDescription =>
      'आपके बच्चे के इलेक्ट्रॉनिक स्वास्थ्य रिकॉर्ड।';

  @override
  String get toolRemindersTitle => 'रिमाइंडर';

  @override
  String get toolRemindersDescription =>
      'बच्चे के लिए रिमाइंडर सेट और मैनेज करें।';

  @override
  String get toolSoundsTitle => 'ध्वनियाँ';

  @override
  String get toolSoundsDescription =>
      'बच्चे के लिए सुकून देने वाली आवाज़ें और लोरी।';

  @override
  String get toolCommunityChatTitle => 'कम्युनिटी चैट';

  @override
  String get toolCommunityChatDescription =>
      'अन्य माता-पिता से जुड़ें और अनुभव साझा करें।';

  @override
  String get toolMemoriesTitle => 'यादें';

  @override
  String get toolMemoriesDescription => 'खास पलों और उपलब्धियों को संजोएं।';

  @override
  String get toolMilestonesTitle => 'उपलब्धियाँ';

  @override
  String get toolMilestonesDescription =>
      'हर छोटे कदम का जश्न मनाएं (पहली मुस्कान, बैठना, रेंगना...)।';

  @override
  String get allToolsAvailableFeaturesTitle => 'उपलब्ध फीचर्स';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count कस्टम मॉड्यूल';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" से कोई मॉड्यूल नहीं मिला';
  }

  @override
  String get allToolsScreenTitle => 'सभी टूल्स';

  @override
  String get allToolsScreenSubtitle => 'शॉर्टकट्स और पेरेंटिंग फीचर्स देखें।';

  @override
  String get allToolsSearchHint => 'शॉर्टकट्स खोजें...';

  @override
  String get allToolsUtilityTag => 'यूटिलिटी';

  @override
  String get milestonesScreenTitle => 'उपलब्धियाँ';

  @override
  String get milestonesScreenSubtitle => 'हर छोटे कदम का जश्न मनाएं ❤';

  @override
  String get milestoneProgressHeading => 'प्रगति';

  @override
  String get milestonesHeroTitle => 'बच्चे के खास पलों को ट्रैक करें';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'उपलब्धियाँ पूरी हुईं';

  @override
  String get milestonesNoNeedToTypeTitle => 'टाइप करने की ज़रूरत नहीं!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'बस होने पर टैप करें। हम तारीख नोट कर लेंगे।';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days दिन';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months महीने $days दिन';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन का',
      one: '1 दिन का',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks सप्ताह का',
      one: '1 सप्ताह का',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीने का',
      one: '1 महीने का',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years साल का',
      one: '1 साल का',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years साल',
      one: '1 साल',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीने',
      one: '1 महीने',
    );
    return '$_temp0 $_temp1 का';
  }

  @override
  String get milestoneNotYetLabel => 'अभी नहीं';

  @override
  String get milestoneMarkAsDoneButton => 'पूरा हुआ मार्क करें';

  @override
  String get milestoneFirstSmileTitle => 'पहली मुस्कान';

  @override
  String get milestoneFirstSmileSubtitle => 'पहली बार मुस्कुराना';

  @override
  String get milestoneFirstLaughTitle => 'पहली हंसी';

  @override
  String get milestoneFirstLaughSubtitle => 'ज़ोर से हंसना';

  @override
  String get milestoneRollsOverTitle => 'पलटना';

  @override
  String get milestoneRollsOverSubtitle => 'पेट के बल से पीठ के बल पलटना';

  @override
  String get milestoneFirstSitTitle => 'पहली बार बैठना';

  @override
  String get milestoneFirstSitSubtitle => 'बिना सहारे के बैठना';

  @override
  String get milestoneFirstCrawlTitle => 'पहली बार रेंगना';

  @override
  String get milestoneFirstCrawlSubtitle => 'हाथों और घुटनों के बल रेंगना';

  @override
  String get milestoneFirstStandTitle => 'पहली बार खड़ा होना';

  @override
  String get milestoneFirstStandSubtitle => 'सहारे के साथ खड़ा होना';

  @override
  String get milestoneWaveByeTitle => 'बाय-बाय करना';

  @override
  String get milestoneWaveByeSubtitle => 'हाथ हिलाकर बाय-बाय करना';

  @override
  String get milestoneFirstClapTitle => 'पहली बार ताली बजाना';

  @override
  String get milestoneFirstClapSubtitle => 'हाथों से ताली बजाना';

  @override
  String get milestoneFirstWordTitle => 'पहला शब्द';

  @override
  String get milestoneFirstWordSubtitle => 'पहला शब्द बोलना';

  @override
  String get milestoneFirstStepsTitle => 'पहला कदम';

  @override
  String get milestoneFirstStepsSubtitle => 'बिना सहारे के चलना';

  @override
  String get trackerAppBarTitle => 'बेबी ट्रैकर';

  @override
  String get trackerAppBarSubtitle => 'ट्रैक · देखभाल · विकास';

  @override
  String get trackerLogsButton => 'लॉग्स';

  @override
  String get trackerUndoButton => 'पूर्ववत करें';

  @override
  String get trackerSectionFeed => 'फीडिंग';

  @override
  String trackerCountToday(int count) {
    return 'आज $count';
  }

  @override
  String get trackerBreastfeedingHeading => 'स्तनपान';

  @override
  String get trackerBottleSolidHeading => 'बॉटल और ठोस आहार';

  @override
  String get updateRequiredTitle => 'One Baby अपडेट करें';

  @override
  String get updateRequiredBody =>
      'यह संस्करण पुराना हो चुका है। One Baby इस्तेमाल करते रहने के लिए कृपया अपडेट करें — इसमें बस एक पल लगेगा।';

  @override
  String get updateRequiredButton => 'अभी अपडेट करें';

  @override
  String get updateRequiredStoreError =>
      'स्टोर नहीं खुल सका। कृपया Google Play में One Baby खोजें।';

  @override
  String get trackerBreastfeedingLeft => 'स्तनपान\nबायां';

  @override
  String get trackerBreastfeedingRight => 'स्तनपान\nदायां';

  @override
  String get trackerTapToStop => 'रुकने के लिए टैप करें';

  @override
  String get trackerTapToStart => 'शुरू करने के लिए टैप करें';

  @override
  String get trackerTapToLog => 'लॉग करने के लिए टैप करें';

  @override
  String get trackerLabelBottle => 'बोतल';

  @override
  String get trackerLabelSolidFood => 'ठोस आहार';

  @override
  String get trackerLabelSolid => 'ठोस';

  @override
  String get trackerLabelDiaper => 'डायपर';

  @override
  String get trackerLabelSleep => 'नींद';

  @override
  String get trackerLabelPump => 'पंप';

  @override
  String get trackerLabelTemperature => 'तापमान';

  @override
  String get trackerPumpUppercase => 'पंप';

  @override
  String get trackerPumpingInProgress => 'पंपिंग...';

  @override
  String get trackerDiaperUppercase => 'डायपर';

  @override
  String get trackerSleepUppercase => 'नींद';

  @override
  String get trackerAwake => 'जाग रहा है';

  @override
  String get trackerSleepingEllipsis => 'सो रहा है...';

  @override
  String get trackerBabyIsSleepingNow => 'बच्चा अभी सो रहा है';

  @override
  String get trackerBabyIsCurrentlyAwake => 'बच्चा अभी जाग रहा है';

  @override
  String get trackerStartSleepButton => 'नींद शुरू करें';

  @override
  String get trackerStopSleepButton => 'नींद रोकें';

  @override
  String get trackerGrowthUppercase => 'विकास';

  @override
  String get trackerGrowthMetricWeight => 'वजन';

  @override
  String get trackerGrowthMetricHeight => 'लंबाई';

  @override
  String get trackerGrowthMetricHead => 'सिर';

  @override
  String get trackerHeadCircumference => 'सिर का घेरा';

  @override
  String get trackerLatestEntry => 'नवीनतम प्रविष्टि';

  @override
  String get trackerTemperatureUppercase => 'तापमान';

  @override
  String get trackerTempStatusLow => 'कम';

  @override
  String get trackerTempStatusHigh => 'अधिक';

  @override
  String get trackerTempStatusNormal => 'सामान्य';

  @override
  String get trackerDiaperWet => 'गीला';

  @override
  String get trackerDiaperDirty => 'गंदा';

  @override
  String get trackerDiaperMixed => 'मिश्रित';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label लॉग किया गया';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'बहुत कम समय — नींद लॉग नहीं की गई';

  @override
  String get trackerLogSyncFailedError =>
      'केवल इस डिवाइस पर सेव हुआ — अपना कनेक्शन जांचें और सिंक के लिए फिर से कोशिश करें।';

  @override
  String get trackerSleepStarted => 'नींद शुरू हुई';

  @override
  String get trackerPumpStarted => 'पंपिंग शुरू हुई';

  @override
  String trackerBreastSideStarted(String side) {
    return 'स्तन $side शुरू हुआ';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'स्तन $side';
  }

  @override
  String get trackerPumpSessionLabel => 'पंपिंग सत्र';

  @override
  String get trackerSleepStreamLabel => 'नींद का समय';

  @override
  String get trackerStopButton => 'रुकें';

  @override
  String get trackerLogAFeedTitle => 'फीडिंग लॉग करें';

  @override
  String get trackerPickLoggingCategory => 'श्रेणी चुनें';

  @override
  String get trackerStartLeft => 'बायां शुरू करें';

  @override
  String get trackerStartRight => 'दायां शुरू करें';

  @override
  String get trackerEnterVolume => 'मात्रा दर्ज करें';

  @override
  String get trackerFoodName => 'भोजन का नाम';

  @override
  String get trackerBottleFeedTitle => 'बोतल से फीडिंग';

  @override
  String get trackerHowMuchDidBabyDrink => 'बच्चे ने कितना पिया?';

  @override
  String get trackerCancelButton => 'रद्द करें';

  @override
  String get trackerManualFeedTitle => 'फ़ीड जोड़ें';

  @override
  String get trackerManualFeedSubtitle => 'पहले हो चुकी फ़ीड दर्ज करें';

  @override
  String get trackerStartOrManualSubtitle => 'इसे कैसे दर्ज करना है?';

  @override
  String get trackerStartTimerLabel => 'टाइमर शुरू करें';

  @override
  String get trackerStartTimerHint => 'अभी से लाइव ट्रैक करें';

  @override
  String get trackerEnterManuallyLabel => 'मैन्युअल दर्ज करें';

  @override
  String get trackerEnterManuallyHint => 'पहले हो चुका — समय चुनें';

  @override
  String get trackerManualPumpTitle => 'पंप जोड़ें';

  @override
  String get trackerManualPumpSubtitle => 'पहले हो चुका पंप सत्र दर्ज करें';

  @override
  String get trackerManualSleepTitle => 'नींद जोड़ें';

  @override
  String get trackerManualSleepSubtitle => 'पहले हो चुकी नींद दर्ज करें';

  @override
  String trackerManualStartedAt(String time) {
    return '$time पर शुरू';
  }

  @override
  String get trackerManualToday => 'आज';

  @override
  String get trackerManualMinutesSuffix => 'मिनट';

  @override
  String get trackerManualLogButton => 'दर्ज करें';

  @override
  String get trackerManualDurationError => '1 से 1440 मिनट के बीच अवधि डालें';

  @override
  String get trackerSaveDataButton => 'डेटा सहेजें';

  @override
  String get trackerEnterVolumeRangeError =>
      '1 से 500 मिली के बीच मात्रा दर्ज करें';

  @override
  String get trackerSolidFoodTitle => 'ठोस आहार';

  @override
  String get trackerWhatDidBabyEat => 'बच्चे ने क्या खाया?';

  @override
  String get trackerSolidFoodHint => 'जैसे: मसला हुआ केला, दलिया';

  @override
  String get trackerSaveLogButton => 'लॉग सहेजें';

  @override
  String get trackerDiaperChangeTitle => 'डायपर बदलना';

  @override
  String get trackerWhatKindWasIt => 'किस प्रकार का था?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'पंपिंग सत्र पूरा हुआ';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'कितना पंप किया? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'मात्रा छोड़ें';

  @override
  String get trackerConfirmSaveButton => 'सहेजें';

  @override
  String get trackerLogGrowthTitle => 'विकास लॉग करें';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'आप कौन सा माप जोड़ रहे हैं?';

  @override
  String get trackerSaveButton => 'सहेजें';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo और $hi $unit के बीच $metric दर्ज करें';
  }

  @override
  String get trackerLogTemperatureTitle => 'तापमान लॉग करें';

  @override
  String get trackerWhatsBabysTemperature => 'बच्चे का तापमान क्या है?';

  @override
  String get trackerLogTemperatureButton => 'तापमान लॉग करें';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo और $hi °$unit के बीच तापमान दर्ज करें';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'क्राई एनालाइज़र';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'AI से बच्चे के रोने का मतलब समझें';

  @override
  String get homeSlideCryAnalyzerButton => 'अभी विश्लेषण करें';

  @override
  String get homeSlideHealthRecordTitle => 'बेबी हेल्थ रिकॉर्ड';

  @override
  String get homeSlideTrackerTitle => 'बेबी ट्रैकर';

  @override
  String get homeQuickToolDietChart => 'डाइट चार्ट';

  @override
  String get homeQuickToolSounds => 'ध्वनियाँ';

  @override
  String get homeQuickToolVaccination => 'टीकाकरण';

  @override
  String get homeQuickToolCommunity => 'कम्युनिटी';

  @override
  String get homeQuickToolMilestones => 'उपलब्धियाँ';

  @override
  String get homeQuickToolMemories => 'यादें';

  @override
  String get homeGreetingHello => 'नमस्ते,';

  @override
  String get homeDefaultBabyName => 'आपका बच्चा';

  @override
  String get homeWelcomeGreeting => 'स्वागत है 👋';

  @override
  String get homeSleepPredictionTitle => 'नींद का अनुमान';

  @override
  String get homeSleepPredictionPromptDefault =>
      'सटीकता के साथ बच्चे की अगली नींद का अनुमान लगाएं।';

  @override
  String get homeViewSleepPredictionButton => 'नींद का अनुमान देखें';

  @override
  String get homeSmartToolsSectionTitle => 'स्मार्ट टूल्स';

  @override
  String get homeSectionViewAll => 'सभी देखें';

  @override
  String get homeTodaysRhythmTitle => 'आज की दिनचर्या';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'क्विक लॉग';

  @override
  String get homeQuickLogFeedTitle => 'फीडिंग';

  @override
  String get homeQuickLogSleepTitle => 'नींद';

  @override
  String get homeQuickLogPumpTitle => 'पंप';

  @override
  String get homeQuickLogDiaperTitle => 'डायपर';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार',
      one: '1 बार',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count झपकियाँ',
      one: '1 झपकी',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'आज की टिप';

  @override
  String get homeOpenFullTrackerButton => 'पूरा ट्रैकर खोलें →';

  @override
  String get homeLogAFeedSheetTitle => 'फीडिंग लॉग करें';

  @override
  String get homeFeedOptionBreastLeft => 'स्तनपान — बायां';

  @override
  String get homeFeedLabelBreastLeft => 'स्तन बायां';

  @override
  String get homeFeedOptionBreastRight => 'स्तनपान — दायां';

  @override
  String get homeFeedLabelBreastRight => 'स्तन दायां';

  @override
  String get homeFeedOptionBottle => 'बोतल — मिली दर्ज करें';

  @override
  String get homeBottleFeedSheetTitle => 'बोतल से फीडिंग';

  @override
  String get homeFeedLabelBottle => 'बोतल';

  @override
  String get homeFeedOptionSolid => 'ठोस आहार — नाम दर्ज करें';

  @override
  String get homeSolidFoodSheetTitle => 'ठोस आहार';

  @override
  String get homeSolidFoodHint => 'जैसे: मसला हुआ केला';

  @override
  String get homeFeedLabelSolid => 'ठोस';

  @override
  String get homeLogPumpingSheetTitle => 'पंपिंग लॉग करें';

  @override
  String get homePumpLabel => 'पंप';

  @override
  String get homeLogDiaperSheetTitle => 'डायपर बदलना लॉग करें';

  @override
  String get homeDiaperKindWet => 'गीला';

  @override
  String get homeDiaperKindDirty => 'गंदा';

  @override
  String get homeDiaperKindMixed => 'मिश्रित';

  @override
  String get homeDiaperLabel => 'डायपर';

  @override
  String get homeAmountVolumeError => '1 से 500 मिली के बीच मात्रा दर्ज करें';

  @override
  String get homeGenericSaveButton => 'सहेजें';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note लॉग किया गया';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label लॉग किया गया';
  }

  @override
  String get homeTipDailyRoutine =>
      'बच्चे को जल्दी सुलाने के लिए सोने की दिनचर्या का पालन करें।';

  @override
  String get homeTipTummyTime =>
      'जागते समय पेट के बल लेटाने से गर्दन और कंधे मजबूत होते हैं।';

  @override
  String get homeTipHungerCues =>
      'भूख के शुरुआती संकेतों को पहचानें — रोने से पहले हाथ चूसना या मुंह चलाना।';

  @override
  String get homeTipDimRoom =>
      'रात में शांत और कम रोशनी वाला कमरा बच्चे को दिन-रात का अंतर सिखाता है।';

  @override
  String get homeTipTalkSing =>
      'बच्चे से अक्सर बात करें और गाएं — यह भाषा सीखने में मदद करता है।';

  @override
  String get homeTipBurping =>
      'गैस कम करने के लिए फीडिंग के बीच में और बाद में डकार दिलाएं।';

  @override
  String get homeTipWakeWindows =>
      'जागने के समय पर ध्यान दें: बहुत थका हुआ बच्चा मुश्किल से सोता है।';

  @override
  String get homeTipSkinToSkin =>
      'स्किन-टू-स्किन संपर्क बच्चे को शांत करता है और तापमान नियंत्रित करता है।';

  @override
  String get homeTipSterilise =>
      'फीडिंग से पहले बोतलें स्टरलाइज़ करें और हाथ धोएं।';

  @override
  String get homeTipWetDiapers =>
      'गीले डायपर ट्रैक करें — दिन में 6 या अधिक का मतलब है बच्चा ठीक से खा रहा है।';

  @override
  String get homeTipCereal => 'जब तक डॉक्टर न कहे, बोतल में अनाज न मिलाएं।';

  @override
  String get homeTipReadDaily =>
      'बच्चे को रोज़ पढ़कर सुनाएं — नवजात शिशु भी आपकी आवाज़ की लय पसंद करते हैं।';

  @override
  String get homeTipOneFoodAtATime =>
      'एक बार में एक नया भोजन दें और अगले के लिए 3 दिन रुकें।';

  @override
  String get homeTipBareCrib =>
      'सुरक्षित नींद के लिए पालने में तकिए, कंबल या खिलौने न रखें।';

  @override
  String get bottomNavHome => 'होम';

  @override
  String get bottomNavCry => 'रोना';

  @override
  String get bottomNavQuickLog => 'क्विक लॉग';

  @override
  String get bottomNavReminders => 'रिमाइंडर';

  @override
  String get bottomNavProfile => 'प्रोफ़ाइल';

  @override
  String get phoneOtpInvalidNumber => 'मान्य 10-अंकीय मोबाइल नंबर दर्ज करें';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'कोड +91 $phone पर भेजा गया';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'कोड दर्ज करें';

  @override
  String get phoneOtpLoginTitle => 'फ़ोन से लॉगिन करें';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'हमने +91 $phone पर 6-अंकीय कोड भेजा है';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'नंबर सत्यापित करने के लिए हम आपको 6-अंकीय कोड भेजेंगे।';

  @override
  String get phoneOtpMobileNumberHint => 'मोबाइल नंबर';

  @override
  String get phoneOtpSendCodeButton => 'कोड भेजें';

  @override
  String get phoneOtpVerifyContinueButton => 'सत्यापित करें और जारी रखें';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds सेकंड में कोड फिर से भेजें';
  }

  @override
  String get phoneOtpResendCodeButton => 'कोड फिर से भेजें';

  @override
  String get phoneOtpChangeNumberButton => 'नंबर बदलें';

  @override
  String get authEnterEmailFirst =>
      'अपना ईमेल दर्ज करें, फिर \'पासवर्ड भूल गए\' पर टैप करें।';

  @override
  String get authResetLinkSentIfExists =>
      'यदि उस ईमेल के लिए खाता मौजूद है, तो रीसेट लिंक भेज दिया गया है।';

  @override
  String get authResetEmailFailed =>
      'रीसेट ईमेल नहीं भेजा जा सका। कृपया पुनः प्रयास करें।';

  @override
  String get authYourNameLabel => 'आपका नाम';

  @override
  String get authYourNameHint => 'जैसे: प्रिया शर्मा';

  @override
  String get authNameRequiredError => 'नाम आवश्यक है';

  @override
  String get authEmailAddressLabel => 'ईमेल पता';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'ईमेल आवश्यक है';

  @override
  String get authEmailInvalidError => 'मान्य ईमेल दर्ज करें';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get authPasswordHint => 'न्यूनतम 6 अक्षर';

  @override
  String get authPasswordRequiredError => 'पासवर्ड आवश्यक है';

  @override
  String get authPasswordTooShortError =>
      'पासवर्ड कम से कम 8 अक्षरों का होना चाहिए';

  @override
  String get authPasswordComplexityError =>
      'पासवर्ड में एक अक्षर और एक अंक होना चाहिए';

  @override
  String get authForgotPasswordLink => 'पासवर्ड भूल गए?';

  @override
  String get authSignInButton => 'साइन इन करें';

  @override
  String get authSignUpButton => 'साइन अप करें';

  @override
  String get authOrContinueWith => 'या इसके साथ जारी रखें';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'फ़ोन';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'खाता नहीं है? ';

  @override
  String get authHaveAccountPrompt => 'पहले से खाता है? ';

  @override
  String get authContinueAsDemo => 'डेमो के रूप में जारी रखें';

  @override
  String get authGoogleSignInUnavailable => 'Google साइन-इन उपलब्ध नहीं है।';

  @override
  String get authGoogleSignInFailed =>
      'Google साइन-इन विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get authAppleSignInFailed =>
      'Apple साइन-इन विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get babyDetailsPhotoPickerError => 'फ़ोटो पिकर नहीं खुल सका';

  @override
  String get babyDetailsSelectDobError => 'कृपया बच्चे की जन्म तिथि चुनें';

  @override
  String get babyDetailsSelectGenderError => 'कृपया बच्चे का लिंग चुनें';

  @override
  String get babyDetailsDefaultBabyName => 'आपका बच्चा';

  @override
  String get babyDetailsSaveError => 'सहेज नहीं सका। कृपया पुनः प्रयास करें।';

  @override
  String get babyDetailsAppBarTitle => 'अपने बच्चे के बारे में बताएं';

  @override
  String get babyDetailsAppBarSubtitle => 'बच्चे की यात्रा को पर्सनलाइज़ करें';

  @override
  String get babyDetailsNameLabel => 'बच्चे का नाम (वैकल्पिक)';

  @override
  String get babyDetailsNameHint => 'मिला';

  @override
  String get babyDetailsBirthDateLabel => 'जन्म तिथि';

  @override
  String get babyDetailsSelectDatePlaceholder => 'तारीख चुनें';

  @override
  String get babyDetailsGenderLabel => 'लिंग';

  @override
  String get babyDetailsGenderBoy => 'लड़का';

  @override
  String get babyDetailsGenderGirl => 'लड़की';

  @override
  String get babyDetailsTwinsLabel => 'जुड़वाँ';

  @override
  String get babyDetailsTwinsQuestion => 'क्या आपका शिशु जुड़वाँ है?';

  @override
  String get babyDetailsTwinsYes => 'हाँ';

  @override
  String get babyDetailsTwinsNo => 'नहीं';

  @override
  String get babyDetailsBloodGroupLabel => 'ब्लड ग्रुप';

  @override
  String get babyDetailsBloodGroupPlaceholder => 'चुनें';

  @override
  String get babyDetailsBloodGroupNotSet => 'सेट नहीं है';

  @override
  String get babyDetailsDimensionsLabel => 'माप';

  @override
  String get babyDetailsOptionalTag => '(वैकल्पिक)';

  @override
  String get babyDetailsHeightLabel => 'लंबाई';

  @override
  String get babyDetailsWeightLabel => 'वजन';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'सिर का घेरा';

  @override
  String get babyDetailsUnitCm => 'सेमी';

  @override
  String get babyDetailsUnitKg => 'किग्रा';

  @override
  String get babyDetailsUnitLbs => 'पाउंड';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'सभी विवरण सहेजें';

  @override
  String get babyDetailsSkipButton => 'अभी के लिए छोड़ें';

  @override
  String get languageChooseYourLanguageTitle => 'अपनी भाषा चुनें';

  @override
  String get languageChangeAnytimeInSettings =>
      'आप इसे सेटिंग्स में कभी भी बदल सकते हैं।';

  @override
  String get languageSearchHint => 'भाषाएं खोजें';

  @override
  String get languageNoLanguagesFound => 'कोई भाषा नहीं मिली';

  @override
  String get languageTrySearchingDifferentKeywords => 'अलग कीवर्ड के साथ खोजें';

  @override
  String get languageRecommendedSectionTitle => 'अनुशंसित';

  @override
  String get languageIndianLanguagesSectionTitle => 'भारतीय भाषाएं';

  @override
  String languageCountLanguages(int count) {
    return '$count भाषाएं';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'देश की भाषाएं';

  @override
  String languageCountCountries(int count) {
    return '$count देश';
  }

  @override
  String get languageShowLess => 'कम दिखाएं';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count और भाषाएं';
  }

  @override
  String get languageIndianLanguagesLabel => 'भारतीय भाषाएं';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count और देश';
  }

  @override
  String get languageCountryLanguagesLabel => 'देश की भाषाएं';

  @override
  String get languageContinueButton => 'जारी रखें';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'और भारतीय भाषाएं';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'अतिरिक्त भारतीय भाषाएं जल्द ही उपलब्ध होंगी!';

  @override
  String get languageMoreCountriesDialogTitle => 'और देश';

  @override
  String get languageMoreCountriesDialogBody =>
      'अतिरिक्त देश जल्द ही उपलब्ध होंगे!';

  @override
  String get languageOkButton => 'ठीक है';

  @override
  String get adminTabDashboard => 'डैशबोर्ड';

  @override
  String get adminTabUsers => 'उपयोगकर्ता';

  @override
  String get adminTabMessages => 'संदेश';

  @override
  String get adminTabPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminTabSamples => 'नमूने';

  @override
  String get adminTabTools => 'टूल्स';

  @override
  String get adminPanelTitle => 'एडमिन पैनल';

  @override
  String get adminNoAccessTitle => 'एक्सेस नहीं है';

  @override
  String get adminAccessRequiredBody => 'एडमिन एक्सेस आवश्यक है';

  @override
  String get adminStatTotalUsers => 'कुल उपयोगकर्ता';

  @override
  String get adminStatActiveUsers => 'सक्रिय उपयोगकर्ता';

  @override
  String get adminStatMessages => 'संदेश';

  @override
  String get adminStatCryAnalyses => 'क्राई विश्लेषण';

  @override
  String get adminStatPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminStatCrySamples => 'क्राई नमूने';

  @override
  String get adminDashboardHeading => 'एडमिन डैशबोर्ड';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby प्लेटफॉर्म अवलोकन';

  @override
  String get adminPlatformStatsHeading => 'प्लेटफॉर्म आँकड़े';

  @override
  String get adminSearchUsersHint => 'उपयोगकर्ता खोजें...';

  @override
  String get adminFilterAll => 'सभी';

  @override
  String get adminFilterAdmins => 'एडमिन';

  @override
  String get adminFilterUsers => 'उपयोगकर्ता';

  @override
  String get adminFilterBanned => 'प्रतिबंधित';

  @override
  String get adminNoUsersFound => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String adminErrorWithMessage(String message) {
    return 'त्रुटि: $message';
  }

  @override
  String get adminDeleteUserTitle => 'उपयोगकर्ता हटाएं';

  @override
  String adminDeleteUserBody(String name) {
    return '$name को हटाएं? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get adminCancelButton => 'रद्द करें';

  @override
  String get adminDeleteButton => 'हटाएं';

  @override
  String get adminUnknownLabel => 'अज्ञात';

  @override
  String get adminBadgeAdmin => 'एडमिन';

  @override
  String get adminBadgeBanned => 'प्रतिबंधित';

  @override
  String get adminMakeAdminAction => 'एडमिन बनाएं';

  @override
  String get adminRemoveAdminAction => 'एडमिन हटाएं';

  @override
  String get adminUnbanUserAction => 'प्रतिबंध हटाएं';

  @override
  String get adminBanUserAction => 'प्रतिबंधित करें';

  @override
  String adminSelectedCount(int count) {
    return '$count चयनित';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count संदेश';
  }

  @override
  String get adminSelectAction => 'चुनें';

  @override
  String get adminNoMessages => 'कोई संदेश नहीं';

  @override
  String get adminDeleteMessageTitle => 'संदेश हटाएं';

  @override
  String get adminDeleteMessageBody =>
      'यह संदेश हटाएं? इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get adminDeleteMessagesTitle => 'संदेश हटाएं';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count संदेश हटाएं?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'उपयोगकर्ता';

  @override
  String adminPromptsCount(int count) {
    return '$count प्रॉम्प्ट्स';
  }

  @override
  String get adminNewButton => 'नया';

  @override
  String get adminNoPrompts => 'कोई प्रॉम्प्ट नहीं';

  @override
  String get adminEditPromptTitle => 'प्रॉम्प्ट संपादित करें';

  @override
  String get adminNewPromptTitle => 'नया प्रॉम्प्ट';

  @override
  String get adminNameFieldLabel => 'नाम';

  @override
  String get adminContentFieldLabel => 'सामग्री';

  @override
  String get adminSaveButton => 'सहेजें';

  @override
  String get adminDeletePromptTitle => 'प्रॉम्प्ट हटाएं';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" हटाएं?';
  }

  @override
  String get adminThisPromptFallback => 'यह प्रॉम्प्ट';

  @override
  String get adminUntitledLabel => 'अनाम';

  @override
  String get adminBadgeActive => 'सक्रिय';

  @override
  String adminSamplesCount(int count) {
    return '$count नमूने';
  }

  @override
  String get adminNoCrySamples => 'कोई क्राई नमूना नहीं';

  @override
  String get adminEditSampleTitle => 'नमूना संपादित करें';

  @override
  String get adminNewCrySampleTitle => 'नया क्राई नमूना';

  @override
  String get adminLabelFieldHint => 'लेबल (जैसे: भूख)';

  @override
  String get adminAudioUrlFieldLabel => 'ऑडियो URL';

  @override
  String get adminNotesFieldLabel => 'नोट्स';

  @override
  String get adminDeleteSampleTitle => 'नमूना हटाएं';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" हटाएं?';
  }

  @override
  String get adminThisSampleFallback => 'यह नमूना';

  @override
  String get adminToggleToolVisibilityBody =>
      'सभी उपयोगकर्ताओं के लिए टूल दृश्यता टॉगल करें';

  @override
  String get adminHiddenToolsSaved => 'छिपे हुए टूल्स सहेजे गए';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'छिपे हुए टूल्स सहेजने में विफल: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'क्राई एनालाइज़र';

  @override
  String get adminDefaultToolSleepTracker => 'नींद ट्रैकर';

  @override
  String get adminDefaultToolDailyTracker => 'दैनिक ट्रैकर';

  @override
  String get adminDefaultToolVaccination => 'टीकाकरण';

  @override
  String get adminDefaultToolReminders => 'रिमाइंडर';

  @override
  String get adminDefaultToolMemories => 'यादें';

  @override
  String get adminDefaultToolCommunity => 'कम्युनिटी';

  @override
  String get adminDefaultToolSoothingSounds => 'सुकून देने वाली ध्वनियाँ';

  @override
  String get adminDefaultToolTipsAdvice => 'टिप्स और सलाह';

  @override
  String get adminDefaultToolWaterTracker => 'पानी ट्रैकर';

  @override
  String get notificationsScreenTitle => 'सूचनाएं';

  @override
  String get notificationsTimeJustNow => 'अभी';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours घंटे पहले';
  }

  @override
  String get notificationsTimeYesterday => 'कल';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days दिन पहले';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks सप्ताह पहले';
  }

  @override
  String get notificationsEmptyTitle => 'अभी कोई सूचना नहीं';

  @override
  String get notificationsEmptyBody =>
      'आप अपडेटेड हैं! हम आपको रिमाइंडर, उपलब्धियों और टिप्स के बारे में सूचित करेंगे।';

  @override
  String get notificationsSetReminderButton => 'रिमाइंडर सेट करें';

  @override
  String get notificationsErrorTitle => 'सूचनाएं लोड नहीं हो सकीं';

  @override
  String get notificationsErrorBody =>
      'अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get notificationsTryAgainButton => 'पुनः प्रयास करें';

  @override
  String get communityScreenTitle => 'कम्युनिटी';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 महीने';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 महीने';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 महीने';

  @override
  String get communityCategorySleep => 'नींद';

  @override
  String get communityLoadError => 'कम्युनिटी लोड नहीं हो सकी';

  @override
  String get communityComposerHint => 'कुछ टाइप करें...';

  @override
  String get communityPostFailed => 'पोस्ट नहीं हो सका — पुनः प्रयास करें';

  @override
  String get communityHideReplies => 'जवाब छिपाएं';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और जवाब देखें',
      one: '1 और जवाब देखें',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'अभिभावक';

  @override
  String get communityMenuDelete => 'पोस्ट हटाएँ';

  @override
  String get communityMenuReport => 'पोस्ट की रिपोर्ट करें';

  @override
  String get communityMenuBlock => 'इस उपयोगकर्ता को ब्लॉक करें';

  @override
  String get communityDeleteConfirmTitle => 'यह पोस्ट हटाएँ?';

  @override
  String get communityReportedToast =>
      'रिपोर्ट करने के लिए धन्यवाद। हम इस पोस्ट की समीक्षा करेंगे।';

  @override
  String get communityBlockedToast =>
      'अब आपको इस उपयोगकर्ता की पोस्ट नहीं दिखेंगी।';

  @override
  String get communityRulesTitle => 'कम्युनिटी के नियम';

  @override
  String get communityRulesBody =>
      'यह माता-पिता के लिए एक सहयोगी और सम्मानजनक जगह है। पोस्ट करके आप सहमत होते हैं कि आप अपमानजनक, नफ़रत भरी, अश्लील या परेशान करने वाली सामग्री या स्पैम साझा नहीं करेंगे। इन नियमों को तोड़ने वाली पोस्ट हटा दी जाती हैं, और नियम तोड़ने वाले किसी को भी आप रिपोर्ट या ब्लॉक कर सकते हैं।';

  @override
  String get communityRulesAgree => 'मैं सहमत हूँ';

  @override
  String get communityPostRejected =>
      'आपकी पोस्ट में ऐसी भाषा है जिसकी यहाँ अनुमति नहीं है। कृपया इसे बदलकर फिर से कोशिश करें।';

  @override
  String get communityRetryButton => 'फिर से कोशिश करें';

  @override
  String get communityEmptyState =>
      'यहाँ अभी कोई पोस्ट नहीं है। सबसे पहले नमस्ते कहें!';

  @override
  String get searchScreenHint => 'टूल्स, टिप्स, स्क्रीन खोजें...';

  @override
  String get searchEmptyStateTitle => 'आप क्या ढूंढ रहे हैं?';

  @override
  String get searchEmptyStateSubtitle =>
      'टूल्स, स्क्रीन और टिप्स एक ही जगह खोजें।';

  @override
  String get searchSuggestionSleep => 'नींद';

  @override
  String get searchSuggestionFeed => 'फीडिंग';

  @override
  String get searchSuggestionCry => 'रोना';

  @override
  String get searchSuggestionVaccine => 'टीका';

  @override
  String get searchSuggestionSounds => 'ध्वनियाँ';

  @override
  String get searchSuggestionTips => 'टिप्स';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" के लिए कोई परिणाम नहीं';
  }

  @override
  String get searchNoResultsHint =>
      'अलग कीवर्ड आज़माएं या सभी टूल्स ब्राउज़ करें।';

  @override
  String get searchBrowseAllToolsButton => 'सभी टूल्स ब्राउज़ करें';

  @override
  String get searchItemCryAnalyzerTitle => 'क्राई एनालाइज़र';

  @override
  String get searchItemCryAnalyzerSubtitle => 'बच्चे के रोने का मतलब पहचानें';

  @override
  String get searchItemSleepTrackerTitle => 'नींद ट्रैकर';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'हर नींद सत्र को लॉग और मॉनिटर करें';

  @override
  String get searchItemSleepAnalysisTitle => 'नींद का विश्लेषण';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'नींद डेटा से चार्ट और अंतर्दृष्टि';

  @override
  String get searchItemSleepPredictionTitle => 'नींद का अनुमान';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-संचालित अगली नींद का अनुमान';

  @override
  String get searchItemFeedTrackerTitle => 'फीडिंग ट्रैकर';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'बोतल, ठोस आहार और पानी ट्रैक करें';

  @override
  String get searchItemBreastfeedingTitle => 'स्तनपान';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'स्तनपान सत्रों को समय दें और लॉग करें';

  @override
  String get searchItemWaterTrackerTitle => 'पानी ट्रैकर';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'दैनिक पानी और हाइड्रेशन मॉनिटर करें';

  @override
  String get searchItemVaccinationTitle => 'टीकाकरण';

  @override
  String get searchItemVaccinationSubtitle => 'टीकाकरण शेड्यूल और ट्रैकिंग';

  @override
  String get searchItemDietChartTitle => 'डाइट चार्ट';

  @override
  String get searchItemDietChartSubtitle => 'उम्र के अनुसार भोजन की शुरुआत';

  @override
  String get searchItemMemoriesTitle => 'यादें';

  @override
  String get searchItemMemoriesSubtitle => 'खास पलों को संजोएं';

  @override
  String get searchItemSoundsTitle => 'ध्वनियाँ';

  @override
  String get searchItemSoundsSubtitle => 'बच्चे के लिए व्हाइट नॉइज़ और लोरी';

  @override
  String get searchItemTipsHelpTitle => 'टिप्स और मदद';

  @override
  String get searchItemTipsHelpSubtitle => 'उम्र के अनुसार पेरेंटिंग टिप्स';

  @override
  String get searchItemMythBustersTitle => 'मिथक तोड़ें';

  @override
  String get searchItemMythBustersSubtitle =>
      'बेबी केयर के आम मिथकों की सच्चाई';

  @override
  String get searchItemHelpfulVideosTitle => 'उपयोगी वीडियो';

  @override
  String get searchItemHelpfulVideosSubtitle => 'फीडिंग, नींद आदि पर वीडियो';

  @override
  String get searchItemReassuranceTitle => 'आश्वासन';

  @override
  String get searchItemReassuranceSubtitle => 'नए माता-पिता के लिए रिमाइंडर';

  @override
  String get searchItemCommunityTitle => 'कम्युनिटी';

  @override
  String get searchItemCommunitySubtitle => 'अन्य माता-पिता से जुड़ें';

  @override
  String get searchItemRemindersTitle => 'रिमाइंडर';

  @override
  String get searchItemRemindersSubtitle => 'फीडिंग और दवाओं के लिए अलर्ट';

  @override
  String get searchItemHealthRecordsTitle => 'स्वास्थ्य रिकॉर्ड';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'बच्चे के लिए एन्क्रिप्टेड स्वास्थ्य रिकॉर्ड';

  @override
  String get searchItemMilestonesTitle => 'उपलब्धियाँ';

  @override
  String get searchItemMilestonesSubtitle => 'हर छोटे कदम का जश्न मनाएं';

  @override
  String get searchItemProfileTitle => 'प्रोफ़ाइल';

  @override
  String get searchItemProfileSubtitle => 'खाता सेटिंग्स देखें और अपडेट करें';

  @override
  String get searchItemNotificationsTitle => 'सूचनाएं';

  @override
  String get searchItemNotificationsSubtitle => 'हालिया ऐप सूचनाएं देखें';

  @override
  String get ehrCategoryAll => 'सभी';

  @override
  String get ehrCategoryDoctorVisit => 'डॉक्टर की यात्रा';

  @override
  String get ehrCategoryPrescription => 'प्रिस्क्रिप्शन';

  @override
  String get ehrCategoryAllergy => 'एलर्जी';

  @override
  String get ehrCategoryLabResults => 'लैब परिणाम';

  @override
  String get ehrScreenTitle => 'स्वास्थ्य रिकॉर्ड';

  @override
  String get ehrScreenSubtitle =>
      'स्वास्थ्य जानकारी सुरक्षित रूप से मैनेज करें';

  @override
  String get ehrAddButton => 'जोड़ें';

  @override
  String get ehrDataProtectedBanner => 'आपका डेटा सुरक्षित और एन्क्रिप्टेड है';

  @override
  String get ehrPrivacyFooterTitle => 'आपकी गोपनीयता, हमारी प्राथमिकता';

  @override
  String get ehrPrivacyFooterBody =>
      'हम आपकी स्वास्थ्य जानकारी को निजी और सुरक्षित रखने के लिए एन्क्रिप्शन का उपयोग करते हैं।';

  @override
  String get ehrDeleteRecordTitle => 'रिकॉर्ड हटाएं?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" हटाएं? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get ehrDeleteButton => 'हटाएं';

  @override
  String get ehrAttachmentFallback => 'अटैचमेंट';

  @override
  String get ehrDownloadDialogTitle => 'अटैचमेंट सहेजें';

  @override
  String get ehrDownloadSuccess => 'अटैचमेंट सहेजा गया';

  @override
  String get ehrDownloadFailed =>
      'अटैचमेंट सहेजा नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get ehrNoMatchingRecordsTitle => 'कोई मेल खाता रिकॉर्ड नहीं';

  @override
  String get ehrNoRecordsYetTitle => 'अभी कोई स्वास्थ्य रिकॉर्ड नहीं';

  @override
  String get ehrTryDifferentFilterBody =>
      'अलग श्रेणी फ़िल्टर चुनने का प्रयास करें।';

  @override
  String get ehrEmptyStateBody =>
      'डॉक्टर की यात्रा, प्रिस्क्रिप्शन, एलर्जी और लैब परिणाम जोड़ें ताकि वे अगली अपॉइंटमेंट पर काम आएं।';

  @override
  String get ehrAddFirstRecordButton => 'अपना पहला रिकॉर्ड जोड़ें';

  @override
  String get ehrGalleryPermissionError =>
      'गैलरी नहीं खुल सकी — फ़ोटो अनुमति जांचें';

  @override
  String get ehrFileTooLargeError => 'फ़ाइल बहुत बड़ी है — अधिकतम 5 MB';

  @override
  String get ehrPickDocumentError => 'दस्तावेज़ नहीं चुना जा सका';

  @override
  String get ehrTitleRequiredError => 'कृपया एक शीर्षक जोड़ें';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category के लिए दस्तावेज़ या फ़ोटो संलग्न करें';
  }

  @override
  String get ehrNewRecordTitle => 'नया स्वास्थ्य रिकॉर्ड';

  @override
  String get ehrEditRecordTitle => 'रिकॉर्ड संपादित करें';

  @override
  String get ehrTitleFieldLabel => 'शीर्षक';

  @override
  String get ehrTitleFieldHint => 'जैसे: बाल रोग विशेषज्ञ जांच';

  @override
  String get ehrCategoryFieldLabel => 'श्रेणी';

  @override
  String get ehrDateFieldLabel => 'तारीख';

  @override
  String get ehrDetailsFieldLabel => 'विवरण';

  @override
  String get ehrDetailsFieldHint => 'नोट्स, खुराक, डॉक्टर का नाम, आदि।';

  @override
  String get ehrAttachmentRequiredLabel => 'अटैचमेंट (आवश्यक)';

  @override
  String get ehrAttachmentOptionalLabel => 'अटैचमेंट (वैकल्पिक)';

  @override
  String get ehrAttachedFileFallback => 'संलग्न फ़ाइल';

  @override
  String get ehrPhotoButton => 'फ़ोटो';

  @override
  String get ehrDocumentButton => 'दस्तावेज़';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'रोने को रिकॉर्ड करें और AI से अंतर्दृष्टि प्राप्त करें।';

  @override
  String get cryAnalyzerConsentTitle => 'AI-संचालित क्राई विश्लेषण';

  @override
  String get cryAnalyzerConsentBody =>
      'हम एक छोटा ऑडियो क्लिप रिकॉर्ड करते हैं और उसे हमारे सुरक्षित सर्वर पर भेजते हैं, जो OpenAI का उपयोग करके रोने का विश्लेषण करता है।\n\n• ऑडियो केवल मेमोरी में प्रोसेस होता है और कभी सहेजा नहीं जाता\n• केवल परिणाम (जैसे \"भूखा\") आपके इतिहास में रखा जाता है\n• आप इतिहास प्रविष्टियों को कभी भी हटा सकते हैं';

  @override
  String get cryAnalyzerConsentCancelButton => 'रद्द करें';

  @override
  String get cryAnalyzerConsentContinueButton => 'जारी रखें';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'फीडिंग लॉग की गई ✓';

  @override
  String get cryLabelHungry => 'भूखा';

  @override
  String get cryLabelSleepy => 'नींद आ रही है';

  @override
  String get cryLabelDiscomfort => 'बेचैनी';

  @override
  String get cryLabelBurp => 'डकार चाहिए';

  @override
  String get cryLabelColic => 'शायद पेट दर्द (कोलिक)';

  @override
  String get cryLabelPain => 'शायद दर्द';

  @override
  String get cryLabelOverstimulated => 'ज़्यादा उत्तेजित';

  @override
  String get cryLabelIllness => 'शायद तबीयत ठीक नहीं';

  @override
  String get cryLabelAttention => 'ध्यान चाहिए';

  @override
  String get cryLabelPainDiscomfort => 'दर्द या बेचैनी';

  @override
  String get cryLabelTeething => 'दाँत निकल रहे हैं';

  @override
  String get cryLabelUncertain => 'अभी पक्का नहीं';

  @override
  String get cryAnalyzerQuickLogFailedError =>
      'इसे सहेजा नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get cryStepsHungry1 =>
      'दूध पिलाएँ — स्तनपान या बोतल, जो भी आपका शिशु आमतौर पर लेता है।';

  @override
  String get cryStepsHungry2 =>
      'भूख के संकेतों पर ध्यान दें, जैसे मुँह घुमाकर खोजना या हाथ चूसना।';

  @override
  String get cryStepsHungry3 =>
      'दूध पिलाने के बीच में और बाद में शिशु को डकार दिलाएँ।';

  @override
  String get cryStepsSleepy1 => 'रोशनी धीमी करें और कमरे को शांत रखें।';

  @override
  String get cryStepsSleepy2 => 'शिशु को पास पकड़ें और धीरे-धीरे झुलाएँ।';

  @override
  String get cryStepsSleepy3 =>
      'शिशु को उनींदा लेकिन जागते हुए पीठ के बल लिटाएँ।';

  @override
  String get cryStepsPain1 => 'डायपर देखें और गीला या गंदा हो तो बदलें।';

  @override
  String get cryStepsPain2 =>
      'डकार के लिए शिशु को सीधा पकड़ें, या पेट को धीरे से सहलाएँ।';

  @override
  String get cryStepsPain3 =>
      'ध्यान रखें कि उसे ज़्यादा गर्मी या ठंड न लगे और कपड़े तंग न हों।';

  @override
  String get cryStepsAttention1 => 'शिशु को गोद में उठाकर पास रखें।';

  @override
  String get cryStepsAttention2 =>
      'धीरे से बात करें या गाएँ और प्यार से आँखों में देखें।';

  @override
  String get cryStepsAttention3 =>
      'अगर आसपास भीड़ या शोर है, तो किसी शांत कमरे में जाएँ।';

  @override
  String get cryStepsUncertain1 => 'शिशु को पास पकड़ें और प्यार से शांत कराएँ।';

  @override
  String get cryStepsUncertain2 =>
      'बुनियादी बातें जाँचें: डायपर, पिछली फ़ीड और तापमान।';

  @override
  String get cryStepsUncertain3 =>
      'अगर रोना आपके शिशु के लिए असामान्य लगे, तो बाल रोग विशेषज्ञ को फ़ोन करें।';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'यह रिकॉर्डिंग अपलोड करने के लिए बहुत बड़ी थी। कृपया छोटी रिकॉर्डिंग आज़माएँ।';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'विश्लेषण सेवा अभी उपलब्ध नहीं है। कृपया थोड़ी देर बाद कोशिश करें।';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'माइक्रोफ़ोन एक्सेस बंद है। रोने को रिकॉर्ड करने के लिए सेटिंग्स में इसे सक्षम करें।';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'माइक्रोफ़ोन अनुमति आवश्यक है।';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'रिकॉर्डिंग शुरू नहीं हो सकी। कृपया पुनः प्रयास करें।';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'यह बहुत छोटा था। कम से कम कुछ सेकंड रोने की आवाज़ रिकॉर्ड करें।';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'मुझे रोने की आवाज़ नहीं सुनाई दी — बच्चे के करीब जाएं और पुनः प्रयास करें।';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'रोने का विश्लेषण करने में कुछ गलत हो गया। कृपया पुनः प्रयास करें।';

  @override
  String get cryAnalyzerGenericError =>
      'कुछ गलत हो गया। कृपया पुनः प्रयास करें।';

  @override
  String get cryAnalyzerNoRecordingFoundError =>
      'कोई रिकॉर्डिंग नहीं मिली। कृपया फिर से कोशिश करें।';

  @override
  String get cryAnalyzerEmptyResponseError =>
      'विश्लेषण का कोई नतीजा नहीं आया। कृपया फिर से कोशिश करें।';

  @override
  String get cryAnalyzerDailyLimitError =>
      'आज की विश्लेषण सीमा पूरी हो गई। कल फिर कोशिश करें।';

  @override
  String get cryAnalyzerNotLoggedInError =>
      'क्राई एनालाइज़र इस्तेमाल करने के लिए कृपया लॉग इन करें।';

  @override
  String get cryAnalyzerServiceUpgradingError =>
      'हमारे सर्वर पर क्राई एनालिसिस अपडेट हो रहा है — कृपया बाद में कोशिश करें।';

  @override
  String get cryAnalyzerNetworkError =>
      'विश्लेषण सेवा तक नहीं पहुँच सके। अपना इंटरनेट जाँचें और फिर कोशिश करें।';

  @override
  String get cryAnalyzerAnalyzingEllipsis => 'विश्लेषण हो रहा है...';

  @override
  String get cryAnalyzerTapToRecord => 'रिकॉर्ड करने के लिए टैप करें';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed से / $max से';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'हम आपके बच्चे को बेहतर समझने में आपकी मदद करने के लिए यहाँ हैं।';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'निजी';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'आपका डेटा सुरक्षित रहता है';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'विश्वसनीय';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'माता-पिता द्वारा उपयोग और पसंद किया जाता है';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'आज $count विश्लेषण शेष';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'हालिया विश्लेषण';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% निश्चित';
  }

  @override
  String get cryAnalyzerResultHmm => 'हम्म...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'सबसे सटीक अनुमान $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'बच्चा लग रहा है $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'रोने की आवाज़ स्पष्ट नहीं थी — इसे एक शुरुआती बिंदु मानें और अपनी प्रवृत्ति पर भरोसा करें।';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'यह भी हो सकता है: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'यदि यह रोना जारी रहता है या असामान्य लगता है, तो अपनी प्रवृत्ति पर भरोसा करें और अपने बाल रोग विशेषज्ञ से संपर्क करें।';

  @override
  String get cryAnalyzerRedFlagCallButton => 'मदद के लिए कॉल करें';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'फ़ोन डायलर नहीं खोला जा सका।';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'अब क्या करें';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'बाद में फीडिंग लॉग करें';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'ट्रैकर में नींद शुरू करें';

  @override
  String get cryAnalyzerFeedbackThanks => 'प्रतिक्रिया के लिए धन्यवाद!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'क्या यह सही था?';

  @override
  String get cryAnalyzerListenAgainButton => 'फिर से सुनें';

  @override
  String get cryAnalyzerDoneButton => 'हो गया';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'यह मार्गदर्शन है, चिकित्सा निदान नहीं। · आज $count शेष';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'यह मार्गदर्शन है, चिकित्सा निदान नहीं।';

  @override
  String get cryAnalyzerTryAgainButton => 'पुनः प्रयास करें';

  @override
  String get cryAnalyzerOpenSettingsButton => 'सेटिंग्स खोलें';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'अभी';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours घंटे पहले';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days दिन पहले';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'अंतिम फीडिंग:';

  @override
  String get memoriesScreenTitle => 'यादें';

  @override
  String get memoriesScreenSubtitle => 'हर छोटे पल को संजोएं ⭐';

  @override
  String get memoriesAddMemoryButton => 'याद जोड़ें';

  @override
  String get memoriesDeleteConfirmTitle => 'याद हटाएं?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" हटाएं? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get memoriesCancelButton => 'रद्द करें';

  @override
  String get memoriesDeleteButton => 'हटाएं';

  @override
  String get memoriesDeletedToast => 'याद हटा दी गई';

  @override
  String get memoriesDeleteFailedToast => 'याद हटाने में विफल';

  @override
  String get memoriesSavedToast => 'याद खूबसूरती से सहेजी गई!';

  @override
  String get memoriesSaveFailedToast =>
      'सहेज नहीं सका — अपना कनेक्शन जांचें और पुनः प्रयास करें';

  @override
  String get memoriesRetryButton => 'पुनः प्रयास करें';

  @override
  String get memoriesNoMemoriesYet =>
      'अभी कोई याद नहीं। शुरू करने के लिए नीचे टैप करें!';

  @override
  String get memoriesGalleryPermissionError =>
      'गैलरी नहीं खुल सकी — फ़ोटो अनुमति जांचें';

  @override
  String get memoriesTakePhoto => 'फ़ोटो लें';

  @override
  String get memoriesChooseFromGallery => 'गैलरी से चुनें';

  @override
  String get memoriesCameraError =>
      'कैमरा नहीं खुल सका। आप गैलरी से फ़ोटो चुन सकते हैं।';

  @override
  String get memoriesTitleRequiredError =>
      'कृपया इस याद के लिए एक शीर्षक जोड़ें';

  @override
  String get memoriesAddNewMemoryTitle => 'नई याद जोड़ें';

  @override
  String get memoriesTapToAddPhoto => 'फ़ोटो जोड़ने के लिए टैप करें';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'फ़ोटो आपके खाते में सुरक्षित रूप से संग्रहीत हैं और केवल आपको दिखाई देती हैं। संवेदनशील जानकारी वाली फ़ोटो से बचें।';

  @override
  String get memoriesTitleFieldLabel => 'शीर्षक *';

  @override
  String get memoriesTitleFieldHint => 'जैसे: पहली मुस्कान, पहला कदम...';

  @override
  String get memoriesNoteFieldLabel => 'नोट (वैकल्पिक)';

  @override
  String get memoriesNoteFieldHint => 'इस खास पल का वर्णन करें...';

  @override
  String get memoriesSaveMemoryButton => 'याद सहेजें';

  @override
  String get memoriesEmptyTitle => 'अपनी पहली याद जोड़ें';

  @override
  String get memoriesEmptyBody =>
      'फ़ोटो या वीडियो जोड़ने के लिए\nऊपर + बटन पर टैप करें।';

  @override
  String get memoriesFeaturePrivateTitle => 'निजी और सुरक्षित';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'केवल आप अपनी यादें देख सकते हैं।';

  @override
  String get memoriesFeatureBackupTitle => 'ऑटो बैकअप';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'आपकी यादें हमारे साथ सुरक्षित हैं।';

  @override
  String get memoriesFeatureTimelineTitle => 'पलों की टाइमलाइन';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'बच्चे को दिन-ब-दिन बढ़ते देखें।';

  @override
  String get memoriesSafeFooterTitle => 'आपकी यादें सुरक्षित हैं';

  @override
  String get memoriesSafeFooterBody =>
      'हम आपकी यादों को निजी और सुरक्षित रखते हैं।';

  @override
  String get userProfileUpdatedSuccess => 'प्रोफ़ाइल सफलतापूर्वक अपडेट की गई!';

  @override
  String get userProfileEditTitle => 'प्रोफ़ाइल संपादित करें';

  @override
  String get userProfileTapToChangePhoto => 'फ़ोटो बदलने के लिए टैप करें';

  @override
  String get userProfileDisplayNameLabel => 'प्रदर्शन नाम';

  @override
  String get userProfileYourNameHint => 'आपका नाम';

  @override
  String get userProfileEmailLabel => 'ईमेल';

  @override
  String get userProfilePhoneLabel => 'मोबाइल नंबर';

  @override
  String get userProfileSaveChangesButton => 'परिवर्तन सहेजें';

  @override
  String get userProfileEmptyNameError => 'प्रदर्शन नाम खाली नहीं हो सकता';

  @override
  String get userProfileSaveFailedError =>
      'प्रोफ़ाइल सहेजने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get profileSetUpBabyDetailsFirst => 'पहले बच्चे का विवरण सेट करें';

  @override
  String get profilePhotoUpdated => 'फ़ोटो अपडेट की गई';

  @override
  String get profilePhotoUpdateFailed => 'फ़ोटो अपडेट नहीं हो सकी';

  @override
  String get profileMetricWeight => 'वजन';

  @override
  String get profileMetricHeight => 'लंबाई';

  @override
  String get profileMetricHeadCircumference => 'सिर का घेरा';

  @override
  String get profileWeightHint => 'जैसे: 5.2';

  @override
  String get profileHeightHint => 'जैसे: 62.0';

  @override
  String get profileHeadHint => 'जैसे: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric अपडेट करें';
  }

  @override
  String get profileSignOutTitle => 'साइन आउट';

  @override
  String get profileSignOutConfirmBody => 'क्या आप निश्चित हैं?';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileWeightLabel => 'वजन';

  @override
  String get profileHeightLabel => 'लंबाई';

  @override
  String get profileHeadCircLabel => 'सिर का घेरा';

  @override
  String get profileEditBabyDetails => 'बच्चे का विवरण संपादित करें';

  @override
  String get profileEditBabyDetailsSubtitle => 'नाम, जन्मदिन, माप';

  @override
  String get profileNotifications => 'सूचनाएं';

  @override
  String get profileNotificationsSubtitle => 'अलर्ट और ध्वनियाँ';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileLanguageSubtitle => 'अंग्रेज़ी (US)';

  @override
  String get profileSettings => 'सेटिंग्स';

  @override
  String get profileSettingsSubtitle => 'सामान्य प्राथमिकताएं';

  @override
  String get addReminderScreenTitle => 'रिमाइंडर जोड़ें';

  @override
  String get addReminderScreenSubtitle => 'आप क्या जोड़ना चाहते हैं?';

  @override
  String get addReminderCategoryMedicineTitle => 'दवा';

  @override
  String get addReminderCategoryMedicineSubtitle => 'दवा के रिमाइंडर सेट करें';

  @override
  String get addReminderCategoryFeedTitle => 'फीडिंग';

  @override
  String get addReminderCategoryFeedSubtitle => 'फीडिंग रिमाइंडर सेट करें';

  @override
  String get addReminderCategorySleepTitle => 'नींद';

  @override
  String get addReminderCategorySleepSubtitle =>
      'नींद के समय के रिमाइंडर सेट करें';

  @override
  String get addReminderCategoryDoctorTitle => 'डॉक्टर की अपॉइंटमेंट';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'डॉक्टर की यात्रा के रिमाइंडर सेट करें';

  @override
  String get addReminderCategoryCustomTitle => 'कस्टम';

  @override
  String get addReminderCategoryCustomSubtitle => 'कस्टम रिमाइंडर बनाएं';

  @override
  String get addReminderCategoryCustomDialogTitle => 'कस्टम रिमाइंडर';

  @override
  String get addReminderDialogTitle => 'रिमाइंडर जोड़ें';

  @override
  String get addReminderScheduleTitleLabel => 'शेड्यूल शीर्षक';

  @override
  String get addReminderTitleRequiredError => 'शीर्षक आवश्यक है';

  @override
  String get addReminderDateLabel => 'तारीख';

  @override
  String get addReminderTimeLabel => 'समय';

  @override
  String get addReminderCustomNoteLabel => 'कस्टम नोट (वैकल्पिक)';

  @override
  String get addReminderCustomNoteHint => 'भोजन के बाद दवा दें';

  @override
  String get addReminderRepeatLabel => 'दोहराएं';

  @override
  String get addReminderRepeatScheduleLabel => 'दोहराने का शेड्यूल';

  @override
  String get addReminderRepeatTypeLabel => 'दोहराने का प्रकार';

  @override
  String get addReminderRepeatNever => 'कभी नहीं';

  @override
  String get addReminderRepeatDaily => 'दैनिक';

  @override
  String get addReminderRepeatWeekly => 'साप्ताहिक';

  @override
  String get addReminderRepeatMonthly => 'मासिक';

  @override
  String get addReminderSaveButton => 'रिमाइंडर सहेजें';

  @override
  String get addReminderPastTimeError =>
      'वह समय बीत चुका है — भविष्य का समय चुनें';

  @override
  String get addReminderSavedMessage => 'रिमाइंडर सहेजा गया';

  @override
  String get addReminderSaveFailedError =>
      'रिमाइंडर सहेज नहीं सका — अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get settingsScreenTitle => 'सेटिंग्स';

  @override
  String get settingsAppBarSubtitle =>
      'लेआउट, प्राथमिकताएं और खाते कॉन्फ़िगर करें।';

  @override
  String get settingsSectionAppearance => 'दिखावट';

  @override
  String get settingsDarkModeLabel => 'डार्क मोड';

  @override
  String get settingsDarkModeSubtitle => 'कम रोशनी में आंखों का तनाव कम करें।';

  @override
  String get settingsDarkModeOnToast => 'डार्क मोड चालू';

  @override
  String get settingsDarkModeOffToast => 'डार्क मोड बंद';

  @override
  String get settingsSectionLanguageRegion => 'भाषा और क्षेत्र';

  @override
  String get settingsAppLanguageLabel => 'ऐप भाषा';

  @override
  String get settingsAppLanguageSubtitle =>
      'लोकलाइजेशन और क्षेत्रीय प्रारूप बदलें।';

  @override
  String get settingsSectionPreferences => 'प्राथमिकताएं';

  @override
  String get settingsNotificationsLabel => 'सूचनाएं';

  @override
  String get settingsNotificationsSubtitle =>
      'उपलब्धियों और अपडेट के बारे में अलर्ट प्राप्त करें।';

  @override
  String get settingsMetricUnitsLabel => 'मीट्रिक इकाइयां';

  @override
  String get settingsMetricUnitsSubtitle =>
      'ट्रैकिंग विवरण (किग्रा / सेमी) में दिखाएं।';

  @override
  String get settingsSectionAboutApp => 'ऐप के बारे में';

  @override
  String get settingsAppVersionLabel => 'ऐप संस्करण';

  @override
  String get settingsAppVersionSubtitle =>
      'वर्तमान बिल्ड मेटाडेटा संस्करण ट्रैकिंग।';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'गोपनीयता नीति';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'हम बच्चे के डेटा को कैसे संभालते हैं।';

  @override
  String get settingsTermsOfUseLabel => 'उपयोग की शर्तें';

  @override
  String get settingsTermsOfUseSubtitle => 'स्वीकार्य उपयोग समझौता।';

  @override
  String get settingsSectionDangerZone => 'डेंजर ज़ोन';

  @override
  String get settingsLogoutLabel => 'लॉगआउट';

  @override
  String get settingsLogoutSubtitle => 'इस डिवाइस से लॉगआउट करें';

  @override
  String get settingsDeleteAccountLabel => 'खाता हटाएं';

  @override
  String get settingsDeleteAccountSubtitle =>
      'खाता विवरण और लॉग स्थायी रूप से हटाएं।';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url नहीं खुल सका';
  }

  @override
  String get settingsLogoutDialogTitle => 'लॉगआउट';

  @override
  String get settingsLogoutDialogBody => 'क्या आप वाकई लॉगआउट करना चाहते हैं?';

  @override
  String get settingsLogoutButton => 'लॉगआउट';

  @override
  String get settingsCancelButton => 'रद्द करें';

  @override
  String get settingsDeleteAccountDialogTitle => 'खाता हटाएं';

  @override
  String get settingsDeleteAccountDialogBody =>
      'यह आपके खाते और सभी डेटा को स्थायी रूप से हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get settingsDeleteButton => 'हटाएं';

  @override
  String get settingsDeleteAccountFailedError =>
      'खाता हटाया नहीं जा सका। अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get settingsConfirmPasswordDialogTitle => 'अपना पासवर्ड पुष्टि करें';

  @override
  String get settingsWrongPasswordError =>
      'पासवर्ड गलत था। कृपया पुनः प्रयास करें।';

  @override
  String get settingsConfirmPasswordBody =>
      'अपना खाता स्थायी रूप से हटाने के लिए अपना पासवर्ड दर्ज करें।';

  @override
  String get settingsPasswordFieldHint => 'पासवर्ड';

  @override
  String get settingsOptionsLabel => 'विकल्प';

  @override
  String get logsScreenTitle => 'लॉग्स';

  @override
  String get logsScreenSubtitle => 'बच्चे की सभी दैनिक गतिविधियां';

  @override
  String get logsCalendarTab => 'कैलेंडर';

  @override
  String get logsWeeklyTab => 'साप्ताहिक';

  @override
  String get logsSummaryFeeding => 'फीडिंग';

  @override
  String get logsSummaryMore => 'अधिक';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/दिन';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursघंटे $minutesमिनट/दिन';
  }

  @override
  String get logsDailyLogsHeading => 'दैनिक लॉग्स';

  @override
  String get logsSevenDaysLabel => '7 दिन';

  @override
  String get logsTodayBadge => 'आज';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'डायपर बदलना';

  @override
  String get logsKindFeedingBottle => 'फीडिंग (बोतल)';

  @override
  String get logsKindSolidFood => 'ठोस आहार';

  @override
  String get logsKindBreastfeedingLeft => 'स्तनपान (बायां)';

  @override
  String get logsKindBreastfeedingRight => 'स्तनपान (दायां)';

  @override
  String get logsEditFailedError =>
      'यह प्रविष्टि अपडेट नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get logsEditSavedMessage => 'समय अपडेट हो गया';

  @override
  String get logsDeleteConfirmTitle => 'यह प्रविष्टि हटाएँ?';

  @override
  String get logsDeleteConfirmBody =>
      'यह लॉग हमेशा के लिए हट जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get logsDeleteConfirmAction => 'हटाएँ';

  @override
  String get logsDeleteFailedError =>
      'यह प्रविष्टि हट नहीं सकी। फिर कोशिश करें।';

  @override
  String get logsKindGrowth => 'वृद्धि';

  @override
  String get logsKindGeneric => 'लॉग';

  @override
  String logsVolumeMl(num ml) {
    return '$ml मिली';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursघंटे $minutesमिनट';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesमिनट';
  }

  @override
  String get logsAddNewLogButton => 'नया लॉग जोड़ें';

  @override
  String get logsEmptyStateForDay => 'इस दिन के लिए अभी कोई लॉग नहीं';

  @override
  String get sleepTrackerTitle => 'नींद ट्रैकर';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'बच्चे की हर नींद को\nलॉग और मॉनिटर करें।';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time पर शुरू हुआ';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'सहेज रहा है...';

  @override
  String get sleepTrackerStopTracking => 'ट्रैकिंग रोकें';

  @override
  String get sleepTrackerStartLogging => 'नींद लॉगिंग शुरू करें';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'नींद लॉग की गई: $minutes मिनट';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'नींद सहेज नहीं सका — अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get sleepTrackerTotalTrackedToday => 'आज कुल ट्रैक की गई नींद';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count लॉग्स';
  }

  @override
  String get sleepTrackerTodaysHistory => 'आज का नींद इतिहास';

  @override
  String get sleepTrackerNoEntriesToday => 'आज कोई नींद प्रविष्टि नहीं';

  @override
  String get sleepTrackerErrorLoadingData =>
      'डेटा सिंक पाइपलाइन लोड करने में त्रुटि';

  @override
  String get sleepAnalysisTitle => 'नींद का विश्लेषण';

  @override
  String get sleepAnalysisSubtitle => 'बच्चे के नींद के पैटर्न ट्रैक करें';

  @override
  String get sleepAnalysisEmptyTitle => 'अभी कोई नींद डेटा नहीं';

  @override
  String get sleepAnalysisEmptySubtitle => 'पैटर्न देखने के लिए झपकी लॉग करें';

  @override
  String get sleepAnalysisPerDayTitle => 'प्रति दिन नींद';

  @override
  String get sleepAnalysisLast7Days => 'पिछले 7 दिन';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'दैनिक विवरण';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'नींद के पैटर्न ट्रैक करें';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'औसत/दिन';

  @override
  String get sleepAnalysisTotalNapsLabel => 'कुल झपकियाँ';

  @override
  String get sleepAnalysisLongestLabel => 'सबसे लंबी';

  @override
  String get sleepAnalysisTodayLabel => 'आज';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count झपकियाँ',
      one: '1 झपकी',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'कोई रिमाइंडर सिंक नहीं हुआ';

  @override
  String get remindersSyncErrorBody =>
      'आप अभी भी रिमाइंडर जोड़ सकते हैं — बनाने के लिए + पर टैप करें।';

  @override
  String get remindersRetryButton => 'पुनः प्रयास करें';

  @override
  String get remindersAddReminderButton => 'रिमाइंडर जोड़ें';

  @override
  String get remindersNextReminderLabel => 'अगला रिमाइंडर';

  @override
  String get remindersCouldNotMarkDone => 'पूरा हुआ मार्क नहीं कर सका';

  @override
  String get remindersDoneButton => 'हो गया';

  @override
  String get remindersTodaySectionTitle => 'आज';

  @override
  String get remindersEmptyStateTitle => 'अभी कोई रिमाइंडर नहीं';

  @override
  String get remindersEmptyStateBody =>
      'फीडिंग, नींद, दवाएं और डॉक्टर की यात्राएं जोड़ें';

  @override
  String get remindersAddFirstReminderButton => 'अपना पहला रिमाइंडर जोड़ें';

  @override
  String get remindersCouldNotUpdate => 'रिमाइंडर अपडेट नहीं कर सका';

  @override
  String get remindersUpcomingScheduleHeading => 'आगामी शेड्यूल';

  @override
  String get remindersCompletedTasksHeading => 'पूरे किए गए कार्य';

  @override
  String get remindersDeleteDialogTitle => 'रिमाइंडर हटाएं?';

  @override
  String get remindersDeleteButton => 'हटाएं';

  @override
  String reminderTimeTodayAt(String time) {
    return 'आज • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'कल • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'बेबी डाइट चार्ट';

  @override
  String get dietChartAppBarSubtitle => 'हर चरण के लिए स्वस्थ भोजन';

  @override
  String get dietChartStage0To4Label => '0–4 महीने';

  @override
  String get dietChartStage0To4Title => 'केवल दूध';

  @override
  String get dietChartStage0To4Feed1 => 'मांग पर स्तन का दूध';

  @override
  String get dietChartStage0To4Feed2 => 'मांग पर फॉर्मूला';

  @override
  String get dietChartStage0To4Feed3 => '24 घंटे में 8 से 12 बार फीडिंग';

  @override
  String get dietChartStage0To4Tip =>
      'नवजात शिशुओं का पेट छोटा होता है। बार-बार फीडिंग उन्हें बढ़ने और संतुष्ट रहने में मदद करती है।';

  @override
  String get dietChartStage4To6Label => '4–6 महीने';

  @override
  String get dietChartStage4To6Title => 'ठोस आहार की तैयारी';

  @override
  String get dietChartStage4To6Feed1 =>
      'स्तन का दूध या फॉर्मूला मुख्य भोजन बना रहता है';

  @override
  String get dietChartStage4To6Feed2 =>
      'आप एकल-घटक खाद्य पदार्थ पेश करना शुरू कर सकते हैं';

  @override
  String get dietChartStage4To6Feed3 =>
      'दिन में 1 से 2 बार, थोड़ी मात्रा में दें';

  @override
  String get dietChartStage4To6AvoidCereals => 'तैयारी से पहले अनाज';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'गाय का दूध';

  @override
  String get dietChartStage4To6Tip =>
      'संकेत देखें: अच्छी गर्दन नियंत्रण, सहारे के साथ बैठना, भोजन में रुचि।';

  @override
  String get dietChartStage6To8Label => '6–8 महीने';

  @override
  String get dietChartStage6To8Title => 'पहला ठोस आहार';

  @override
  String get dietChartStage6To8Feed1 => 'मसले हुए फल और सब्जियां';

  @override
  String get dietChartStage6To8Feed2 =>
      'दाल या अनाज जैसे आयरन युक्त खाद्य पदार्थ';

  @override
  String get dietChartStage6To8Feed3 => 'स्तन का दूध या फॉर्मूला जारी रखें';

  @override
  String get dietChartStage6To8Tip =>
      'एक बार में एक भोजन पेश करें और दूसरे के लिए 3 दिन रुकें।';

  @override
  String get dietChartStage8To12Label => '8–12 महीने';

  @override
  String get dietChartStage8To12Title => 'फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed1 => 'नरम फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed2 => 'अंडे, दही, पनीर';

  @override
  String get dietChartStage8To12Feed3 => 'बिना मसाले वाला पारिवारिक भोजन';

  @override
  String get dietChartStage8To12Tip =>
      'मोटर कौशल सुधारने के लिए खुद खाने के लिए प्रोत्साहित करें।';

  @override
  String get dietChartStage0To4Feed4 =>
      'घड़ी के बजाय भूख के संकेतों पर ध्यान दें';

  @override
  String get dietChartStage0To4Feed5 =>
      'विटामिन D की बूँदें, अगर डॉक्टर सलाह दें';

  @override
  String get dietChartStage4To6Feed4 =>
      'एक ही चीज़ की महीन प्यूरी — गाजर, कद्दू या सेब';

  @override
  String get dietChartStage4To6Feed5 =>
      'दूध में पतला किया आयरन युक्त बेबी सीरियल';

  @override
  String get dietChartStage6To8Feed4 => 'मसली हुई खिचड़ी या नरम चावल';

  @override
  String get dietChartStage6To8Feed5 => 'सादा दही और मसला हुआ केला';

  @override
  String get dietChartStage8To12Feed4 =>
      'फल और पके हुए सब्ज़ियों के छोटे नरम टुकड़े';

  @override
  String get dietChartStage8To12Feed5 =>
      'अच्छी तरह पकी दाल, खिचड़ी या नरम रोटी के टुकड़े';

  @override
  String get dietChartStage12PlusLabel => '12+ महीने';

  @override
  String get dietChartStage12PlusTitle => 'घर का खाना';

  @override
  String get dietChartStage12PlusFeed1 =>
      'दिन में तीन बार खाना और 1 से 2 सेहतमंद स्नैक';

  @override
  String get dietChartStage12PlusFeed2 =>
      'घर का नरम खाना — चावल, रोटी, दाल और सब्ज़ी';

  @override
  String get dietChartStage12PlusFeed3 => 'फुल क्रीम दूध, दही, पनीर और चीज़';

  @override
  String get dietChartStage12PlusFeed4 => 'तरह-तरह के फल, सब्ज़ियाँ और प्रोटीन';

  @override
  String get dietChartStage12PlusFeed5 =>
      'बच्चे को चम्मच और कप से खुद खाने दें';

  @override
  String get dietChartStage12PlusTip =>
      'अब आपका बच्चा घर का ज़्यादातर खाना खा सकता है — बस थोड़ा नरम, कम मसालेदार और छोटे टुकड़ों में।';

  @override
  String get dietChartAvoidWater => 'पानी';

  @override
  String get dietChartAvoidJuice => 'जूस';

  @override
  String get dietChartAvoidSolids => 'ठोस आहार';

  @override
  String get dietChartAvoidHoney => 'शहद';

  @override
  String get dietChartAvoidSalt => 'नमक';

  @override
  String get dietChartAvoidSugar => 'चीनी';

  @override
  String get dietChartAvoidWholeNuts => 'साबुत मेवे';

  @override
  String get dietChartAvoidPopcorn => 'पॉपकॉर्न';

  @override
  String get dietChartAvoidWholeGrapes => 'साबुत अंगूर';

  @override
  String get dietChartAvoidHardFoods => 'सख्त खाद्य पदार्थ';

  @override
  String get dietChartMealPlannerTitle => 'मील प्लानर';

  @override
  String get dietChartMealPlannerSubtitle => 'भोजन और फीडिंग प्लान करें';

  @override
  String get dietChartToggleDaily => 'दैनिक';

  @override
  String get dietChartToggleWeekly => 'साप्ताहिक';

  @override
  String get dietChartColumnTime => 'समय';

  @override
  String get dietChartColumnMeal => 'भोजन';

  @override
  String get dietChartColumnFood => 'खाद्य';

  @override
  String get dietChartColumnQuantity => 'मात्रा';

  @override
  String get dietChartColumnAction => 'कार्रवाई';

  @override
  String get dietChartAddMealButton => 'भोजन जोड़ें';

  @override
  String get dietChartViewFullPlanner => 'पूरा प्लानर देखें';

  @override
  String get dietChartMealBreakfast => 'नाश्ता';

  @override
  String get dietChartMealSnack => 'स्नैक';

  @override
  String get dietChartMealLunch => 'दोपहर का भोजन';

  @override
  String get dietChartMealDinner => 'रात का भोजन';

  @override
  String get dietChartFoodBananaPuree => 'केले की प्यूरी';

  @override
  String get dietChartFoodApplePuree => 'सेब की प्यूरी';

  @override
  String get dietChartFoodRiceCereal => 'चावल का अनाज';

  @override
  String get dietChartFoodPearPuree => 'नाशपाती की प्यूरी';

  @override
  String get dietChartFoodMashedVegetables => 'मसली हुई सब्जियां';

  @override
  String get dietChartQty2Tbsp => '2 बड़े चम्मच';

  @override
  String get dietChartQty3Tbsp => '3 बड़े चम्मच';

  @override
  String get dietChartAddMealTitle => 'भोजन जोड़ें';

  @override
  String get dietChartEditMealTitle => 'भोजन संपादित करें';

  @override
  String get dietChartTimeFieldLabel => 'समय (जैसे: 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'भोजन (जैसे: स्नैक)';

  @override
  String get dietChartFoodFieldLabel => 'खाद्य';

  @override
  String get dietChartQuantityFieldLabel => 'मात्रा';

  @override
  String get growthChartTitle => 'ग्रोथ चार्ट';

  @override
  String get growthChartSubtitle => 'समय के साथ लंबाई, सिर की परिधि और वज़न';

  @override
  String get growthChartMetricHeight => 'लंबाई / कद';

  @override
  String get growthChartMetricHead => 'सिर की परिधि';

  @override
  String get growthChartMetricWeight => 'वज़न';

  @override
  String growthChartRangeMonths(int months) {
    return '$months महीने';
  }

  @override
  String growthChartAxisMonthShort(int months) {
    return '$monthsमा';
  }

  @override
  String growthChartLatestValue(String value, String unit) {
    return 'नवीनतम $value $unit';
  }

  @override
  String get growthChartEmpty =>
      'अभी कोई माप दर्ज नहीं है। शुरू करने के लिए अपने शिशु का वज़न, लंबाई या सिर की परिधि जोड़ें।';

  @override
  String get growthChartLogMeasurement => 'माप दर्ज करें';

  @override
  String get growthChartNoDataForMetric =>
      'इस माप के लिए अभी कुछ दर्ज नहीं है।';

  @override
  String get growthChartNeedTwoPoints =>
      'अब तक सिर्फ़ एक माप — कर्व देखने के लिए एक और दर्ज करें।';

  @override
  String get growthChartNoBirthDate =>
      'अपने शिशु की जन्म तिथि जोड़ें ताकि माप उनकी उम्र के हिसाब से दिखाए जा सकें।';

  @override
  String get growthChartAddBirthDate => 'जन्म तिथि जोड़ें';

  @override
  String get growthChartLoadError => 'ग्रोथ माप लोड नहीं हो सके।';

  @override
  String get growthChartBandsPending =>
      'यह चार्ट आपके शिशु के अपने माप दिखाता है। WHO पर्सेंटाइल रेंज अभी नहीं दिखाई गई हैं — अपने शिशु की बढ़त के बारे में अपने बाल रोग विशेषज्ञ से बात करें।';

  @override
  String get growthChartBandsAttribution =>
      'रंगीन पट्टी WHO बाल विकास मानकों (2006) के 15वें से 85वें पर्सेंटाइल को दिखाती है — ज़्यादातर शिशु इसी के भीतर आते हैं। यह ट्रैक करने का साधन है, निदान नहीं — आपके शिशु के विकास के लिए आपके बाल रोग विशेषज्ञ ही सबसे अच्छे मार्गदर्शक हैं।';

  @override
  String get growthChartBandsNeedSex =>
      'WHO पर्सेंटाइल रेंज देखने के लिए अपने शिशु का लिंग जोड़ें — लड़कों और लड़कियों के मानक अलग-अलग होते हैं, इसलिए हम अंदाज़ा नहीं लगाते।';

  @override
  String get growthChartSetSex => 'लिंग जोड़ें';

  @override
  String get dietChartAgeFieldLabel => 'किस उम्र से (जैसे 6+ महीने)';

  @override
  String get dietChartAge4PlusMonths => '4+ महीने';

  @override
  String get dietChartAge6PlusMonths => '6+ महीने';

  @override
  String get dietChartAge1To2Years => '1–2 साल';

  @override
  String get dietChartMealEveningMilk => 'शाम का दूध';

  @override
  String get dietChartFoodOatmeal => 'ओटमील / दलिया';

  @override
  String get dietChartFoodSoftFruit => 'नरम फल के टुकड़े';

  @override
  String get dietChartFoodRotiDal => 'रोटी के साथ दाल';

  @override
  String get dietChartFoodCurdRice => 'दही चावल';

  @override
  String get dietChartFoodMilk => 'दूध';

  @override
  String get dietChartFoodVegKhichdi => 'सब्ज़ी वाली खिचड़ी';

  @override
  String get dietChartQtyHalfCup => '½ कप';

  @override
  String get dietChartQty1SmallBowl => '1 छोटी कटोरी';

  @override
  String get dietChartQty1Roti => '1 छोटी रोटी';

  @override
  String get dietChartQty1Glass => '1 गिलास';

  @override
  String get dietChartDefaultMealName => 'भोजन';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal हटाया गया — $food';
  }

  @override
  String get dietChartUndoButton => 'पूर्ववत करें';

  @override
  String get dietChartNowBadge => 'अभी';

  @override
  String get dietChartWhatToFeedLabel => 'क्या खिलाएं';

  @override
  String get dietChartAvoidLabel => 'बचें';

  @override
  String get dietChartUniqueBabyTitle => 'हर बच्चा अनोखा होता है';

  @override
  String get dietChartUniqueBabyBody =>
      'बच्चे के संकेतों का पालन करें और अपने बाल रोग विशेषज्ञ से परामर्श करें।';

  @override
  String get soundsAppBarTitle => 'ध्वनियाँ और लोरी';

  @override
  String get soundsAppBarSubtitle => 'बच्चे को शांत करें। धीरे से।';

  @override
  String get soundsTabAllSounds => 'सभी ध्वनियाँ';

  @override
  String get soundsTabFavorites => 'पसंदीदा';

  @override
  String get soundsNoFavoritesYet => 'अभी कोई पसंदीदा नहीं जोड़ा गया।';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name नहीं चला सका';
  }

  @override
  String get soundsAmbientAudioLabel => 'एम्बिएंट ऑडियो';

  @override
  String get soundsSleepTimerLabel => 'स्लीप टाइमर';

  @override
  String get soundsSleepChipOff => 'बंद';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get soundsStopButton => 'रुकें';

  @override
  String get soundNameAbcdSong => 'ABCD गीत';

  @override
  String get soundNameBaaBaaBlackSheep => 'बा बा ब्लैक शीप';

  @override
  String get soundNameBingo => 'बिंगो';

  @override
  String get soundNameBrahmsLullaby => 'ब्राह्म्स लोरी';

  @override
  String get soundNameCalmingRain => 'शांत बारिश';

  @override
  String get soundNameHeadShoulders => 'हेड शोल्डर्स';

  @override
  String get soundNameHeartbeat => 'दिल की धड़कन';

  @override
  String get soundNameHeyDiddle => 'हे डिडल';

  @override
  String get soundNameHickoryDickory => 'हिकोरी डिकोरी';

  @override
  String get soundNameHumming => 'गुनगुनाना';

  @override
  String get soundNameHushLittleBaby => 'हश लिटल बेबी';

  @override
  String get soundNameIAmALittleTeapot => 'आई एम अ लिटल टीपॉट';

  @override
  String get soundNameIfYoureHappy => 'इफ यू आर हैप्पी';

  @override
  String get soundNameIncyWincySpider => 'इंसी विंसी स्पाइडर';

  @override
  String get soundNameLowPinkNoise => 'लो पिंक नॉइज़';

  @override
  String get soundNameLullaby => 'लोरी';

  @override
  String get soundNameMaryHadALittleLamb => 'मैरी हैड अ लिटल लैम्ब';

  @override
  String get soundNameOldMacDonald => 'ओल्ड मैकडॉनल्ड';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'वन टू बकल माय शू';

  @override
  String get soundNamePatACake => 'पैट-अ-केक';

  @override
  String get soundNamePeaceRelaxRain => 'शांतिपूर्ण बारिश';

  @override
  String get soundNameRockABye => 'रॉक-अ-बाय बेबी';

  @override
  String get soundNameRowRowRowYourBoat => 'रो रो रो योर बोट';

  @override
  String get soundNameSoftBrownNoise => 'सॉफ्ट ब्राउन नॉइज़';

  @override
  String get soundNameSoftLullabySpanish => 'सॉफ्ट लोरी (स्पेनिश)';

  @override
  String get soundNameSoothingOceanWaves => 'समुद्र की लहरें';

  @override
  String get soundNameTheForestIsDreaming => 'जंगल का सपना';

  @override
  String get soundNameTwinkleTwinkle => 'ट्विंकल ट्विंकल';

  @override
  String get soundNameWheelsOnTheBus => 'व्हील्स ऑन द बस';

  @override
  String get soundNameWhiteNoise => 'व्हाइट नॉइज़';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'बहुत कम समय — नींद लॉग नहीं की गई';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'नींद लॉग की गई · $minutes मिनट';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time पर शुरू हुआ';
  }

  @override
  String get sleepPredictionWindowPassed => 'समय बीत गया — अब सुलाएं';

  @override
  String get sleepPredictionSleepingNowLabel => 'अभी सो रहा है';

  @override
  String get sleepPredictionBedtimeLabel => 'सोने का समय';

  @override
  String get sleepPredictionNextNapLabel => 'अगली झपकी';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes मिनट में';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'सबसे अच्छा समय: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'नींद का शेड्यूल';

  @override
  String get sleepPredictionLearningEllipsis => 'सीख रहा है...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence आत्मविश्वास';
  }

  @override
  String get premiumTitle => 'OneBaby प्रीमियम';

  @override
  String get premiumSubtitle =>
      'स्मार्ट टूल्स और अपने शिशु का पूरा इतिहास अनलॉक करें।';

  @override
  String get premiumFeatureCry =>
      'क्राई एनालाइज़र — समझें कि आपके शिशु को क्या चाहिए';

  @override
  String get premiumFeatureSleep => 'स्लीप प्रेडिक्शन — अगली झपकी का समय जानें';

  @override
  String get premiumFeatureGrowth => 'WHO मानकों पर आधारित ग्रोथ चार्ट';

  @override
  String get premiumFeatureRecords => 'हेल्थ रिकॉर्ड्स — पर्चे और लैब रिपोर्ट';

  @override
  String get premiumFeatureHistory => 'असीमित इतिहास और डेटा एक्सपोर्ट';

  @override
  String premiumFreeHistoryNote(int days) {
    return 'मुफ़्त खातों में पिछले $days दिन रहते हैं।';
  }

  @override
  String get premiumPlanMonthly => 'मासिक';

  @override
  String get premiumPlanAnnual => 'वार्षिक';

  @override
  String get premiumBestValue => 'सबसे किफ़ायती';

  @override
  String get premiumSubscribeButton => 'सब्सक्राइब करें';

  @override
  String get premiumRestoreButton => 'खरीदारी बहाल करें';

  @override
  String get premiumActiveTitle => 'प्रीमियम सक्रिय है';

  @override
  String premiumRenewsOn(String date) {
    return '$date को नवीनीकरण';
  }

  @override
  String premiumEndsOn(String date) {
    return 'एक्सेस $date को खत्म होगा';
  }

  @override
  String get premiumManageNote =>
      'अपने स्टोर खाते में कभी भी प्रबंधित या रद्द करें।';

  @override
  String get premiumStoreUnavailable =>
      'स्टोर अभी उपलब्ध नहीं है। कृपया थोड़ी देर बाद कोशिश करें।';

  @override
  String get premiumVerificationPending =>
      'आपकी खरीदारी हो गई, लेकिन हम अभी इसकी पुष्टि नहीं कर सके। यह अपने आप अनलॉक हो जाएगी — ताज़ा करने के लिए नीचे खींचें।';

  @override
  String get premiumLockedTitle => 'एक प्रीमियम सुविधा';

  @override
  String get premiumLockedCta => 'प्रीमियम देखें';

  @override
  String get premiumHistoryLockedNote =>
      'पुरानी प्रविष्टियाँ प्रीमियम का हिस्सा हैं।';

  @override
  String get sleepPredictionGuidanceDisclaimer =>
      'यह मार्गदर्शन है, चिकित्सकीय सलाह नहीं। हर शिशु अलग होता है — अपने शिशु के संकेतों पर ध्यान दें, और नींद संबंधी चिंताओं के लिए अपने बाल रोग विशेषज्ञ से बात करें।';

  @override
  String get sleepConfidenceHighBadge => 'उच्च विश्वास';

  @override
  String get sleepConfidenceMediumBadge => 'मध्यम विश्वास';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'अगली झपकी का समय: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'सोने का समय: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'झपकी का समय जल्द ही 😴';

  @override
  String get sleepReminderBedtimeTitle => 'सोने का समय जल्द ही 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'शिशु की नींद का समय लगभग $time पर शुरू होगा — शांत करना शुरू करें।';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'सो रहा है $minutes मिनट 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window मिनट जागने का समय (पर्सनलाइज़्ड)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window मिनट जागने का समय';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'अंतिम जागना';

  @override
  String get sleepPredictionCompletedLabel => 'पूरा हुआ';

  @override
  String get sleepPredictionBedtimeTileTitle => 'सोने का समय';

  @override
  String get sleepPredictionNextNapTileTitle => 'अगली झपकी';

  @override
  String get sleepPredictionNowLabel => 'अभी';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes मिनट में';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'अगली झपकी';

  @override
  String get sleepPredictionEstimatedLabel => 'अनुमानित';

  @override
  String get sleepPredictionAgeNormsTip =>
      'अभी उम्र के मानदंडों पर आधारित — 3-5 दिनों तक झपकियां लॉग करें और यह आपके बच्चे के लिए पर्सनलाइज़ हो जाएगा।';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'इसे मौसम के पूर्वानुमान की तरह मानें — नींद के संकेतों पर भी ध्यान दें: आंखें मलना, जम्हाई लेना, खो जाना।';

  @override
  String get sleepPredictionAwakeTimeTitle => 'जागने का समय';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'सो रहा है — जागने का टाइमर रुका हुआ है';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed मिनट / $window मिनट';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'बच्चा सो रहा है — जागने पर नीचे \'रुकें\' पर टैप करें';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'जागने का समय ट्रैक करने के लिए नींद लॉग करें';

  @override
  String get sleepPredictionStatusOvertired =>
      'समय बीत गया — बच्चा बहुत थक गया हो सकता है';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'बच्चा जल्द ही नींद में हो सकता है';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'बच्चा आराम से जाग रहा है';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'आज की टाइमलाइन';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'आज अभी तक कोई नींद लॉग नहीं की गई — टाइमलाइन बनाने के लिए झपकी शुरू करें।';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'झपकी $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'जाग रहा है';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'अगली झपकी (अनुमानित)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'जम्हाई, आंखें मलना और चिड़चिड़ापन देखें — असली संकेत बच्चा है, घड़ी नहीं।';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'सटीकता सुधारने के लिए और झपकियां लॉग करें';

  @override
  String get sleepPredictionLogASleepButton => 'नींद लॉग करें';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'सो रहा है $minutes मिनट — रोकने और लॉग करने के लिए टैप करें';
  }

  @override
  String get sleepPredictionStartSleepNow => 'अभी नींद शुरू करें';

  @override
  String get sleepPredictionSomethingWentWrong => 'कुछ गलत हो गया';

  @override
  String get bfScreenTitle => 'स्तनपान';

  @override
  String get bfSessionInProgress => 'सत्र चल रहा है...';

  @override
  String get bfTrackNursingSessions => 'स्तनपान सत्र ट्रैक करें।';

  @override
  String get bfLogAndStopButton => 'लॉग और रुकें';

  @override
  String get bfStartSessionButton => 'सत्र शुरू करें';

  @override
  String get bfSelectSideLabel => 'पक्ष चुनें';

  @override
  String get bfSideLeft => 'बायां';

  @override
  String get bfSideRight => 'दायां';

  @override
  String get bfSideBoth => 'दोनों';

  @override
  String get bfAddNotesHint => 'नोट्स जोड़ें...';

  @override
  String get bfTodaysSessionsHeading => 'आज के सत्र';

  @override
  String bfSideLabel(String side) {
    return '$side पक्ष';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get bfErrorLoading => 'लोड करने में त्रुटि';

  @override
  String get bfSaveError =>
      'सहेज नहीं सका — अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get mythBustersTitle => 'मिथक तोड़ें';

  @override
  String get mythBustersSubtitle => 'सच्चाई जानने के लिए मिथक पर टैप करें।';

  @override
  String get mythBustersMythBadge => 'मिथक';

  @override
  String get mythBustersFactBadge => 'सच्चाई';

  @override
  String get mythCategoryFeeding => 'फीडिंग';

  @override
  String get mythCategoryCrying => 'रोना';

  @override
  String get mythCategorySleep => 'नींद';

  @override
  String get mythCategoryHealth => 'स्वास्थ्य';

  @override
  String get mythCategoryDevelopment => 'विकास';

  @override
  String get mythBuster1Myth =>
      'शिशुओं को पेट दर्द के लिए या स्वाद के लिए शहद दिया जाना चाहिए।';

  @override
  String get mythBuster1Fact =>
      '12 महीने से कम उम्र के बच्चों को कभी भी शहद नहीं देना चाहिए। इसमें बोटुलिज़्म के बीजाणु हो सकते हैं जो जानलेवा हो सकते हैं।';

  @override
  String get mythBuster2Myth =>
      'पानी देने से बच्चा हाइड्रेटेड रहता है, खासकर गर्मी में।';

  @override
  String get mythBuster2Fact =>
      '6 महीने से कम उम्र के बच्चों को स्तन के दूध या फॉर्मूले से पर्याप्त हाइड्रेशन मिलता है। अतिरिक्त पानी खतरनाक हो सकता है।';

  @override
  String get mythBuster3Myth =>
      'फॉर्मूला पीने वाले बच्चे स्तनपान करने वाले बच्चों से बेहतर सोते हैं।';

  @override
  String get mythBuster3Fact =>
      'अध्ययन बताते हैं कि स्तनपान करने वाले बच्चे अक्सर जागते हैं क्योंकि दूध जल्दी पचता है — यह जैविक रूप से सामान्य है।';

  @override
  String get mythBuster4Myth =>
      'बच्चे को जन्म से ही रोने देने से वह आत्मनिर्भर बनता है।';

  @override
  String get mythBuster4Fact =>
      'नवजात शिशु 4-6 महीने से पहले खुद को शांत करने में असमर्थ होते हैं। रोने पर तुरंत प्रतिक्रिया देने से सुरक्षित लगाव बनता है।';

  @override
  String get mythBuster5Myth => 'यदि बच्चा रो रहा है, तो वह भूखा ही होगा।';

  @override
  String get mythBuster5Fact =>
      'भूख रोने का केवल एक कारण है। अन्य कारणों में थकान, अधिक उत्तेजना, गैस, तापमान या डायपर शामिल हैं।';

  @override
  String get mythBuster6Myth => 'बच्चों को 3 महीने तक रात भर सोना चाहिए।';

  @override
  String get mythBuster6Fact =>
      'रात में जागना पहले वर्ष के दौरान जैविक रूप से सामान्य है।';

  @override
  String get mythBuster7Myth =>
      'सोने से पहले गर्म स्नान हमेशा बच्चे को सुला देगा।';

  @override
  String get mythBuster7Fact =>
      'स्नान शरीर के तापमान को बदलता है जो कुछ बच्चों को सुलाता है लेकिन दूसरों को उत्तेजित कर सकता है।';

  @override
  String get mythBuster8Myth => 'दांत निकलने से तेज बुखार और दस्त होते हैं।';

  @override
  String get mythBuster8Fact =>
      'दांत निकलने से लार आना और मसूड़ों में दर्द हो सकता है, लेकिन तेज बुखार और दस्त संक्रमण के संकेत हैं।';

  @override
  String get mythBuster9Myth =>
      'बच्चे की आंखों में काजल लगाना पारंपरिक और सुरक्षित है।';

  @override
  String get mythBuster9Fact =>
      'काजल में सीसा (lead) होता है, जो तंत्रिका तंत्र को नुकसान पहुंचा सकता है। यह गंभीर स्वास्थ्य जोखिम है।';

  @override
  String get mythBuster10Myth =>
      'बेबी वॉकर बच्चों को जल्दी चलना सीखने में मदद करते हैं।';

  @override
  String get mythBuster10Fact =>
      'अध्ययन बताते हैं कि वॉकर वास्तव में चलने में देरी करते हैं और चोट का कारण बनते हैं।';

  @override
  String get mythBuster11Myth =>
      'दो भाषाएं सिखाने से बच्चा भ्रमित होता है और बोलने में देरी होती है।';

  @override
  String get mythBuster11Fact =>
      'अनुसंधान से पता चलता है कि द्विभाषी संपर्क से भाषा में देरी नहीं होती है।';

  @override
  String get mythBuster12Myth =>
      'तेल से मालिश करने से अंगों में खिंचाव आता है और वे मजबूत होते हैं।';

  @override
  String get mythBuster12Fact =>
      'हल्की मालिश फायदेमंद है, लेकिन अंगों को जबरदस्ती खींचना या मोड़ना फ्रैक्चर और दर्द का कारण बन सकता है।';

  @override
  String get mythBuster13Myth =>
      'कोलोस्ट्रम (पहला पीला दूध) गंदा होता है और इसे फेंक देना चाहिए।';

  @override
  String get mythBuster13Fact =>
      'कोलोस्ट्रम \'तरल सोना\' है। यह एंटीबॉडी से भरपूर है और बच्चे की पहली प्रतिरक्षा है।';

  @override
  String get mythBuster14Myth =>
      'नवजात शिशु को चीनी का पानी या जन्म घुट्टी देना एक स्वस्थ परंपरा है।';

  @override
  String get mythBuster14Fact =>
      'स्तन के दूध के अलावा कुछ भी देना संक्रमण का खतरा बढ़ाता है। WHO केवल 6 महीने तक स्तनपान की सलाह देता है।';

  @override
  String get mythBuster15Myth =>
      'जल्दी ठोस आहार शुरू करने से बच्चा रात भर सोता है।';

  @override
  String get mythBuster15Fact =>
      'अध्ययन बताते हैं कि 6 महीने से पहले ठोस आहार देने से नींद में सुधार नहीं होता, बल्कि एलर्जी का खतरा बढ़ता है।';

  @override
  String get mythBuster16Myth =>
      'बच्चे का सिर मुंडवाने से बाल घने और मजबूत उगते हैं।';

  @override
  String get mythBuster16Fact =>
      'बालों की मोटाई आनुवंशिकी पर निर्भर करती है। मुंडन का भविष्य के बालों की गुणवत्ता पर कोई प्रभाव नहीं पड़ता।';

  @override
  String get mythBuster17Myth =>
      'बुखार वाले बच्चे को गर्म कपड़े पहनाकर पसीना निकालना चाहिए।';

  @override
  String get mythBuster17Fact =>
      'बुखार वाले बच्चे को गर्म कपड़े पहनाने से तापमान और बढ़ सकता है। हल्के कपड़े पहनाएं और डॉक्टर से सलाह लें।';

  @override
  String get mythBuster18Myth =>
      'टैल्कम पाउडर बच्चे को सूखा रखता है और रैशेज रोकता है।';

  @override
  String get mythBuster18Fact =>
      'पाउडर के कण फेफड़ों को नुकसान पहुंचा सकते हैं। रैशेज के लिए पाउडर के बजाय क्रीम का उपयोग करें।';

  @override
  String get mythBuster19Myth =>
      'बच्चे को बहुत ज्यादा गोद में लेने से वह बिगड़ जाता है।';

  @override
  String get mythBuster19Fact =>
      'आप बच्चे को प्यार से बिगाड़ नहीं सकते। गोद में लेने से तनाव कम होता है और सुरक्षित लगाव बनता है।';

  @override
  String get mythBuster20Myth =>
      'गोद में खड़ा करने या उछालने से पैर टेढ़े हो जाते हैं।';

  @override
  String get mythBuster20Fact =>
      'शिशुओं के पैर थोड़े मुड़े हुए होना सामान्य है। खड़ा करने या उछालने से हड्डियां नहीं मुड़तीं, यह मांसपेशियों को मजबूत करता है।';

  @override
  String get historyScreenTitle => 'इतिहास';

  @override
  String get historyScreenSubtitle => 'आपकी सभी ट्रैक की गई गतिविधियां';

  @override
  String get historyDateToday => 'आज';

  @override
  String get historyDateYesterday => 'कल';

  @override
  String get historyNoEntriesYet => 'अभी कोई प्रविष्टि नहीं';

  @override
  String get historyStartTrackingPrompt =>
      'गतिविधि देखने के लिए ट्रैकिंग शुरू करें';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'इतिहास लोड करने में विफल';

  @override
  String get historyRetryButton => 'पुनः प्रयास करें';

  @override
  String get historyTypeFeed => 'फीडिंग';

  @override
  String get historyTypeBreastfeed => 'स्तनपान';

  @override
  String get historyTypeBreastLeft => 'स्तन (बायां)';

  @override
  String get historyTypeBreastRight => 'स्तन (दायां)';

  @override
  String get historyTypeBottle => 'बोतल';

  @override
  String get historyTypeSolidFood => 'ठोस आहार';

  @override
  String get historyTypePump => 'पंप';

  @override
  String get historyTypeDiaper => 'डायपर';

  @override
  String get historyTypeSleep => 'नींद';

  @override
  String get historyTypeWater => 'पानी';

  @override
  String get historyTypeTemperature => 'तापमान';

  @override
  String get historyTypeGrowth => 'विकास';

  @override
  String get historyTypeActivity => 'गतिविधि';

  @override
  String historyMlBottle(String ml) {
    return '$ml मिली बोतल';
  }

  @override
  String get historyDefaultSolidFood => 'ठोस आहार';

  @override
  String get historyLeftSide => 'बायां पक्ष';

  @override
  String get historyRightSide => 'दायां पक्ष';

  @override
  String historyMlPumped(String ml) {
    return '$ml मिली पंप किया गया';
  }

  @override
  String get historyPumped => 'पंप किया गया';

  @override
  String historySideLabel(String side) {
    return 'पक्ष $side';
  }

  @override
  String get historySleepSession => 'नींद सत्र';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursघंटे $minutesमिनट';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesमिनट';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml मिली';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — बुखार';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weightकिग्रा · $heightसेमी';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weightकिग्रा';
  }

  @override
  String historyHeightCm(String height) {
    return '$heightसेमी';
  }

  @override
  String get helpTipsAppBarTitle => 'मदद और टिप्स';

  @override
  String get helpTipsAppBarSubtitle =>
      'पहले 12 महीनों के लिए\nसौम्य मार्गदर्शन।';

  @override
  String get helpTipsSearchHint => 'टिप्स खोजें...';

  @override
  String get helpTipsCategoryAll => 'सभी';

  @override
  String get helpTipsCategoryFeeding => 'फीडिंग';

  @override
  String get helpTipsCategorySleep => 'नींद';

  @override
  String get helpTipsCategoryCrying => 'रोना';

  @override
  String get helpTipsCategoryGrowth => 'विकास';

  @override
  String get helpTipsCategoryCare => 'देखभाल';

  @override
  String get helpTipsMostPopularSectionTitle => 'सबसे लोकप्रिय';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'नींद के आवश्यक टिप्स';

  @override
  String get helpTipsViewAllLink => 'सभी देखें ›';

  @override
  String get helpTipsCard13Title => 'सुरक्षित नींद और SIDS से बचाव';

  @override
  String get helpTipsCard13Subtitle => 'हर बार सोते समय जोखिम कम करें।';

  @override
  String get helpTipsCard13Point1 =>
      'शिशु को हमेशा पीठ के बल सुलाएँ — दिन की झपकी में भी और रात में भी।';

  @override
  String get helpTipsCard13Point2 =>
      'सख़्त, समतल बिस्तर इस्तेमाल करें — पालना या बासीनेट, सिर्फ़ फ़िट चादर के साथ।';

  @override
  String get helpTipsCard13Point3 =>
      'पालना खाली रखें: पहले साल में तकिए, कंबल, बंपर या नरम खिलौने न रखें।';

  @override
  String get helpTipsCard13Point4 =>
      'शिशु को अपने कमरे में रखें (अपनी अलग जगह पर), पर एक ही बिस्तर पर न सुलाएँ।';

  @override
  String get helpTipsCard13Point5 =>
      'ज़्यादा गर्मी से बचें — अपने से बस एक परत ज़्यादा कपड़े पहनाएँ।';

  @override
  String get helpTipsCard13Point6 =>
      'स्तनपान ठीक से शुरू हो जाने के बाद, चाहें तो सोते समय पैसिफ़ायर दे सकते हैं।';

  @override
  String get helpTipsCard14Title => 'बेहतर झपकी और रात की नींद';

  @override
  String get helpTipsCard14Subtitle => 'आसान दिनचर्या, जिससे सबको आराम मिले।';

  @override
  String get helpTipsCard14Point1 =>
      'नींद के संकेत देखें — जम्हाई, आँखें मलना, एकटक देखना — और जल्दी शांत करना शुरू करें।';

  @override
  String get helpTipsCard14Point2 =>
      'सोने से पहले छोटी, एक जैसी दिनचर्या रखें: नहलाना या पोंछना, दूध, रोशनी कम, फिर गोद में।';

  @override
  String get helpTipsCard14Point3 =>
      'शिशु को नींद में पर जागते हुए लिटाएँ, ताकि वे खुद सोना सीखें।';

  @override
  String get helpTipsCard14Point4 =>
      'रात के फ़ीड शांत रखें — हल्की रोशनी, कम बातचीत, और सीधे वापस नींद।';

  @override
  String get helpTipsCard14Point5 =>
      'रात में जागना सामान्य है; पहले साल में रात की नींद धीरे-धीरे लंबी होती है।';

  @override
  String get helpTipsCard14Point6 =>
      'अंधेरा, शांत कमरा और एक जैसी व्हाइट नॉइज़ झपकी लंबी करने में मदद कर सकती है।';

  @override
  String get helpTipsCard15Title => 'रोते शिशु को शांत करना';

  @override
  String get helpTipsCard15Subtitle => 'शांत करने की चेकलिस्ट एक-एक कर देखें।';

  @override
  String get helpTipsCard15Point1 =>
      'पहले बुनियादी बातें देखें: भूख, गीला या गंदा डायपर, ज़्यादा गर्मी या ठंड, थकान।';

  @override
  String get helpTipsCard15Point2 =>
      'छोटे शिशु को त्वचा से त्वचा लगाकर रखें या अच्छी तरह स्वैडल करें, ताकि वे सुरक्षित महसूस करें।';

  @override
  String get helpTipsCard15Point3 =>
      'हल्की हलचल आज़माएँ — झुलाना, टहलाना या प्रैम की सैर — साथ में धीमी \"शू-शू\" आवाज़।';

  @override
  String get helpTipsCard15Point4 =>
      'दूध या पैसिफ़ायर दें; चूसना भूख न होने पर भी शांत करता है।';

  @override
  String get helpTipsCard15Point5 =>
      'उत्तेजना कम करें: रोशनी मद्धिम करें, शोर घटाएँ, शांत कमरे में जाएँ।';

  @override
  String get helpTipsCard15Point6 =>
      'अगर आप थक जाएँ, तो शिशु को सुरक्षित जगह लिटाकर थोड़ी देर ब्रेक लेना ठीक है।';

  @override
  String get helpTipsCard16Title => 'बुखार और डॉक्टर को कब बुलाएँ';

  @override
  String get helpTipsCard16Subtitle =>
      'वे संकेत जानें जिनमें डॉक्टरी मदद चाहिए।';

  @override
  String get helpTipsCard16Point1 =>
      '3 महीने से छोटे शिशु में कोई भी बुखार (100.4°F / 38°C या उससे ज़्यादा) — तुरंत डॉक्टर को फ़ोन करें।';

  @override
  String get helpTipsCard16Point2 =>
      'साँस लेने में तकलीफ़, तेज़ साँस, या होंठ/त्वचा का नीला पड़ना — तुरंत मदद लें।';

  @override
  String get helpTipsCard16Point3 =>
      'दूध न पीना, बहुत कम गीले डायपर, या रोते समय आँसू न आना (डिहाइड्रेशन)।';

  @override
  String get helpTipsCard16Point4 =>
      'बहुत ज़्यादा सुस्ती, ढीलापन, बहुत मुश्किल से जागना, या लगातार तेज़ आवाज़ में रोना।';

  @override
  String get helpTipsCard16Point5 =>
      'ऐसे दाने जो दबाने पर फीके न पड़ें, गर्दन में अकड़न, या सिर का नरम हिस्सा उभरा होना।';

  @override
  String get helpTipsCard16Point6 =>
      'अपनी समझ पर भरोसा रखें — अगर कुछ गंभीर रूप से गलत लगे, तो डॉक्टरी सलाह लें।';

  @override
  String get helpTipsCard17Title => 'घर को शिशु के लिए सुरक्षित बनाना';

  @override
  String get helpTipsCard17Subtitle =>
      'जैसे-जैसे शिशु चलने लगे, हर कमरा सुरक्षित करें।';

  @override
  String get helpTipsCard17Point1 =>
      'भारी फ़र्नीचर और टीवी दीवार से कसकर बाँधें ताकि वे गिर न सकें।';

  @override
  String get helpTipsCard17Point2 =>
      'बिजली के सॉकेट ढकें और तार व परदों की डोरियाँ पहुँच से दूर रखें।';

  @override
  String get helpTipsCard17Point3 =>
      'शिशु के चलने-फिरने लगने पर सीढ़ियों के ऊपर और नीचे सेफ़्टी गेट लगाएँ।';

  @override
  String get helpTipsCard17Point4 =>
      'छोटी चीज़ें, सिक्के, बटन सेल और मैग्नेट पहुँच से दूर रखें।';

  @override
  String get helpTipsCard17Point5 =>
      'दवाइयाँ, सफ़ाई का सामान और धारदार चीज़ें ऊँची या बंद अलमारी में रखें।';

  @override
  String get helpTipsCard17Point6 =>
      'नहलाते समय जलने से बचाने के लिए वॉटर हीटर 120°F (49°C) पर रखें।';

  @override
  String get helpTipsCard18Title => 'टीकाकरण की बुनियादी बातें';

  @override
  String get helpTipsCard18Subtitle => 'अपने शिशु को समय पर सुरक्षित रखें।';

  @override
  String get helpTipsCard18Point1 =>
      'टीके शिशु को गंभीर, रोकी जा सकने वाली बीमारियों से बचाते हैं — तय समय पर लगवाएँ।';

  @override
  String get helpTipsCard18Point2 =>
      'अपने देश का टीकाकरण कार्यक्रम अपनाएँ; समय के बारे में आपके शिशु रोग विशेषज्ञ बताएँगे।';

  @override
  String get helpTipsCard18Point3 =>
      'टीके के बाद एक दिन हल्का बुखार या चिड़चिड़ापन आम है और आमतौर पर हानिरहित।';

  @override
  String get helpTipsCard18Point4 =>
      'सर्दी या मामूली बीमारी आमतौर पर टीका टालने की वजह नहीं होती — डॉक्टर से पूछें।';

  @override
  String get helpTipsCard18Point5 =>
      'हर टीके का रिकॉर्ड रखें और हर मुलाक़ात पर साथ ले जाएँ।';

  @override
  String get helpTipsCard18Point6 =>
      'छूटी हुई खुराक के बारे में डॉक्टर से पूछें — कैच-अप शेड्यूल उपलब्ध हैं।';

  @override
  String get helpTipsGeneralGuidanceDisclaimer =>
      'केवल सामान्य मार्गदर्शन — हमेशा अपने बाल रोग विशेषज्ञ की सलाह का पालन करें।';

  @override
  String get helpTipsCard1Title => 'फीडिंग का समय और क्या खिलाएं';

  @override
  String get helpTipsCard1Subtitle => '0 से 12 महीने तक फीडिंग गाइड।';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 महीने: केवल स्तन का दूध या फॉर्मूला — पानी, जूस या ठोस आहार की आवश्यकता नहीं।';

  @override
  String get helpTipsCard1Point2 =>
      'नवजात शिशु दिन में 8–12 बार फीड करते हैं; घड़ी से नहीं, मांग पर फीड कराएं।';

  @override
  String get helpTipsCard1Point3 =>
      'लगभग 6 महीने: ठोस आहार शुरू करें जब बच्चा सहारे के साथ बैठे और भोजन में रुचि दिखाए।';

  @override
  String get helpTipsCard1Point4 =>
      'पहला भोजन: आयरन युक्त प्यूरी जैसे अनाज, दाल, मसली हुई सब्जियां।';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 महीने: दूध के साथ दिन में 2–3 बार ठोस आहार।';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 महीने: नरम फिंगर फूड्स; कौशल बनाने के लिए बच्चे को खुद खाने दें।';

  @override
  String get helpTipsCard1Point7 =>
      '1 साल से पहले शहद और बेबी फूड में नमक या चीनी न डालें।';

  @override
  String get helpTipsCard2Title => 'एलर्जी और एलर्जेनिक खाद्य पदार्थ';

  @override
  String get helpTipsCard2Subtitle =>
      'मूंगफली, अंडा, डेयरी को सुरक्षित रूप से पेश करना।';

  @override
  String get helpTipsCard2Point1 =>
      'एलर्जेंस (मूंगफली, अंडा, डेयरी, गेहूं, मछली) को ~6 महीने से एक-एक करके पेश करें।';

  @override
  String get helpTipsCard2Point2 =>
      'जल्दी शुरुआत सुरक्षात्मक है — देरी करने से एलर्जी नहीं रुकती।';

  @override
  String get helpTipsCard2Point3 =>
      'सुबह थोड़ी मात्रा में दें ताकि दिन भर प्रतिक्रियाओं पर नज़र रख सकें।';

  @override
  String get helpTipsCard2Point4 =>
      'अगला नया एलर्जेन जोड़ने से पहले 2–3 दिन रुकें।';

  @override
  String get helpTipsCard2Point5 =>
      'हल्की प्रतिक्रिया के संकेत: मुंह के आसपास रैश, पित्ती, उल्टी — डॉक्टर को बुलाएं।';

  @override
  String get helpTipsCard2Point6 =>
      'सांस लेने में कठिनाई, चेहरे/जीभ में सूजन = आपातकाल, तुरंत मदद लें।';

  @override
  String get helpTipsCard2Point7 =>
      'सहनशीलता बनाए रखने के लिए नियमित रूप से एलर्जेंस देते रहें।';

  @override
  String get helpTipsCard3Title => 'स्तनपान में मदद';

  @override
  String get helpTipsCard3Subtitle => 'लैच, आपूर्ति, पंपिंग, वीनिंग।';

  @override
  String get helpTipsCard3Point1 =>
      'अच्छा लैच: बच्चे का मुंह चौड़ा खुला, ठुड्डी स्तन को छू रही हो, ऊपरी होंठ के ऊपर अधिक एरिओला दिखाई दे।';

  @override
  String get helpTipsCard3Point2 =>
      'फीडिंग दर्दनाक नहीं होनी चाहिए — लगातार दर्द का मतलब है गलत लैच।';

  @override
  String get helpTipsCard3Point3 =>
      'आपूर्ति मांग पर काम करती है: जितना अधिक बच्चा फीड करेगा (या आप पंप करेंगी), उतना अधिक दूध बनेगा।';

  @override
  String get helpTipsCard3Point4 =>
      'शाम को और विकास के दौरान क्लस्टर फीडिंग की अपेक्षा करें — यह सामान्य है।';

  @override
  String get helpTipsCard3Point5 =>
      'पर्याप्त गीले डायपर (दिन 5 के बाद 6+ प्रतिदिन) सबसे अच्छा संकेत है कि बच्चा पर्याप्त दूध पा रहा है।';

  @override
  String get helpTipsCard3Point6 =>
      'पंप किए गए दूध का भंडारण: ~4 घंटे कमरे के तापमान पर, 4 दिन फ्रिज में, 6 महीने फ्रीजर में।';

  @override
  String get helpTipsCard3Point7 =>
      'धीरे-धीरे वीन करें — स्तन में भारीपन से बचने के लिए हर कुछ दिनों में एक फीड कम करें।';

  @override
  String get helpTipsCard4Title => 'फॉर्मूला फीडिंग';

  @override
  String get helpTipsCard4Subtitle => 'चुनना, मिलाना, भंडारण, बोतल फीडिंग।';

  @override
  String get helpTipsCard4Point1 =>
      'कोई भी आयरन-फोर्टिफाइड फॉर्मूला जो बच्चे को सूट करे, ठीक है — महंगा ≠ बेहतर।';

  @override
  String get helpTipsCard4Point2 =>
      'हमेशा डिब्बे के सटीक अनुपात का पालन करें; कभी पतला या गाढ़ा न करें।';

  @override
  String get helpTipsCard4Point3 =>
      'सुरक्षित पानी का उपयोग करें; छोटे शिशुओं के लिए पानी उबालकर ठंडा करें।';

  @override
  String get helpTipsCard4Point4 =>
      'फीडिंग शुरू होने के 1 घंटे बाद कमरे के तापमान पर बचा हुआ फॉर्मूला फेंक दें।';

  @override
  String get helpTipsCard4Point5 =>
      'तैयार बोतलें फ्रिज में 24 घंटे तक चलती हैं — कभी दो बार गर्म न करें।';

  @override
  String get helpTipsCard4Point6 =>
      'पेस्ड बोतल फीडिंग आज़माएं: बच्चे को सीधा रखें, बोतल क्षैतिज रखें, बच्चे को रुकने दें।';

  @override
  String get helpTipsCard4Point7 =>
      'ब्रांड बदलने से शायद ही कभी चिड़चिड़ापन ठीक होता है — बदलने से पहले डॉक्टर से बात करें।';

  @override
  String get helpTipsCard5Title => 'नींद – शेड्यूल और सुरक्षित नींद';

  @override
  String get helpTipsCard5Subtitle =>
      'उम्र के अनुसार घंटे, झपकियां, रात में जागना, सुरक्षित नींद।';

  @override
  String get helpTipsCard5Point1 =>
      'सुरक्षित नींद ABC: अकेले, पीठ के बल, पालने में — हर नींद, हर बार।';

  @override
  String get helpTipsCard5Point2 =>
      'पालना खाली रखें: पहले साल में तकिए, कंबल, बंपर या नरम खिलौने न रखें।';

  @override
  String get helpTipsCard5Point3 =>
      'नवजात शिशु 14–17 घंटे सोते हैं; 6 महीने तक कई बच्चे लंबी रातें सोते हैं।';

  @override
  String get helpTipsCard5Point4 =>
      'जागने के समय पर ध्यान दें, घड़ी पर नहीं — बहुत थका हुआ बच्चा नींद से लड़ता है।';

  @override
  String get helpTipsCard5Point5 =>
      'एक छोटी, सुसंगत सोने की दिनचर्या (स्नान, फीड, गाना) नींद का संकेत देती है।';

  @override
  String get helpTipsCard5Point6 =>
      'रात में जागना पहले साल में सामान्य है — वे धीरे-धीरे कम हो जाते हैं।';

  @override
  String get helpTipsCard5Point7 =>
      'कमरा साझा करें (बिस्तर नहीं) कम से कम पहले 6 महीनों के लिए।';

  @override
  String get helpTipsCard6Title => 'रोने को समझना';

  @override
  String get helpTipsCard6Subtitle => 'रोने के प्रकार और शांत करने के तरीके।';

  @override
  String get helpTipsCard6Point1 =>
      'भूख के रोने लयबद्ध होते हैं; दर्द के रोने अचानक और तेज होते हैं।';

  @override
  String get helpTipsCard6Point2 =>
      'चेकलिस्ट चलाएं: भूखा → डायपर → थका हुआ → बहुत गर्म/ठंडा → आराम की जरूरत।';

  @override
  String get helpTipsCard6Point3 =>
      '5 S\'s अधिकांश बच्चों को शांत करते हैं: स्वैडल, साइड-होल्ड, शश, स्विंग, सक।';

  @override
  String get helpTipsCard6Point4 =>
      'शाम का रोना 6 सप्ताह के आसपास चरम पर होता है और 3–4 महीने तक कम हो जाता है।';

  @override
  String get helpTipsCard6Point5 =>
      'कोलिक = 3+ घंटे रोना, हफ्ते में 3+ दिन — यह गुजर जाता है, यह आपकी गलती नहीं है।';

  @override
  String get helpTipsCard6Point6 =>
      'बच्चे को सुरक्षित रूप से नीचे रखना और 5 मिनट का ब्रेक लेना ठीक है।';

  @override
  String get helpTipsCard6Point7 =>
      'रोना असामान्य, कमजोर या बुखार के साथ है? अपने बाल रोग विशेषज्ञ से संपर्क करें।';

  @override
  String get helpTipsCard7Title => 'विकास की उपलब्धियाँ';

  @override
  String get helpTipsCard7Subtitle => 'वजन, लंबाई, सिर का घेरा लक्ष्य।';

  @override
  String get helpTipsCard7Point1 =>
      'अधिकांश बच्चे 2 सप्ताह तक अपना जन्म वजन वापस पा लेते हैं और ~5 महीने तक इसे दोगुना कर लेते हैं।';

  @override
  String get helpTipsCard7Point2 =>
      'किसी भी एक संख्या से अधिक अपने स्वयं के विकास वक्र का पालन करना मायने रखता है।';

  @override
  String get helpTipsCard7Point3 =>
      'हर जांच पर वजन, लंबाई और सिर का घेरा ट्रैक करें।';

  @override
  String get helpTipsCard7Point4 =>
      'विकास के दौरान बड़े उछाल आते हैं: ~3 सप्ताह, 6 सप्ताह, 3 महीने, 6 महीने।';

  @override
  String get helpTipsCard7Point5 =>
      'उपलब्धि की सीमाएं व्यापक हैं — 6–11 महीने में कहीं भी रेंगना सामान्य है।';

  @override
  String get helpTipsCard7Point6 =>
      'समय के साथ वक्र देखने के लिए ट्रैकर में माप लॉग करें।';

  @override
  String get helpTipsCard7Point7 =>
      'दो प्रतिशतक लाइनों को पार करना? अपने डॉक्टर के साथ चर्चा करने लायक है।';

  @override
  String get helpTipsCard8Title => 'दांत निकलना';

  @override
  String get helpTipsCard8Subtitle => 'संकेत, आराम, और जो दांत निकलना नहीं है।';

  @override
  String get helpTipsCard8Point1 =>
      'पहला दांत आमतौर पर 4–10 महीने के बीच आता है (विशाल सामान्य सीमा)।';

  @override
  String get helpTipsCard8Point2 =>
      'असली संकेत: लार आना, सब कुछ चबाना, मसूड़ों में सूजन, हल्की चिड़चिड़ापन।';

  @override
  String get helpTipsCard8Point3 =>
      'दांत निकलना नहीं है: तेज बुखार, दस्त, रैश — उनके लिए डॉक्टर को देखें।';

  @override
  String get helpTipsCard8Point4 =>
      'ठंडे (जमे हुए नहीं) टीथर या साफ ठंडे कपड़े से चबाने के लिए आराम दें।';

  @override
  String get helpTipsCard8Point5 =>
      'टीथिंग जैल/हार से बचें — वे वास्तविक जोखिम उठाते हैं और बहुत कम लाभ देते हैं।';

  @override
  String get helpTipsCard8Point6 =>
      'पहले दांत से ही फ्लोराइड टूथपेस्ट की चावल के दाने जितनी मात्रा के साथ ब्रश करना शुरू करें।';

  @override
  String get helpTipsCard9Title => 'स्नान और त्वचा की देखभाल';

  @override
  String get helpTipsCard9Subtitle =>
      'स्नान की आवृत्ति, कॉर्ड देखभाल, सूखी त्वचा।';

  @override
  String get helpTipsCard9Point1 =>
      'छोटे बच्चों के लिए सप्ताह में 2–3 स्नान पर्याप्त हैं — दैनिक स्नान त्वचा को सुखाते हैं।';

  @override
  String get helpTipsCard9Point2 =>
      'जब तक कॉर्ड स्टंप गिर न जाए (1–3 सप्ताह) स्पंज-स्नान करें; स्टंप को सूखा रखें।';

  @override
  String get helpTipsCard9Point3 =>
      'पानी का तापमान ~37–38°C — हमेशा अपनी कलाई या कोहनी से पहले परीक्षण करें।';

  @override
  String get helpTipsCard9Point4 =>
      'बच्चे को पानी में कभी भी अकेला न छोड़ें, एक पल के लिए भी नहीं।';

  @override
  String get helpTipsCard9Point5 =>
      'स्नान के बाद खुशबू-मुक्त मॉइस्चराइज़र सूखी या पपड़ीदार त्वचा में मदद करता है।';

  @override
  String get helpTipsCard9Point6 =>
      'बेबी एक्ने और हल्की क्रैडल कैप सामान्य हैं और अपने आप ठीक हो जाते हैं।';

  @override
  String get helpTipsCard10Title => 'डायपरिंग के मूल बातें';

  @override
  String get helpTipsCard10Subtitle =>
      'बदलने की आवृत्ति, रैश की रोकथाम और देखभाल।';

  @override
  String get helpTipsCard10Point1 =>
      'नवजात सप्ताहों में दिन में 6–10 डायपर बदलने की अपेक्षा करें।';

  @override
  String get helpTipsCard10Point2 =>
      'हर पॉटी के बाद जल्दी बदलें; रात भर, फीडिंग के समय बदलना पर्याप्त है जब तक कि गंदा न हो।';

  @override
  String get helpTipsCard10Point3 =>
      'रैश रोकें: तुरंत बदलें, थपथपाकर सुखाएं, और कुछ दैनिक डायपर-मुक्त समय दें।';

  @override
  String get helpTipsCard10Point4 =>
      'लालिमा के पहले संकेत पर एक मोटी जिंक-ऑक्साइड बैरियर क्रीम सबसे अच्छा काम करती है।';

  @override
  String get helpTipsCard10Point5 =>
      'रैश जो चमकीला लाल है, छालेदार है, या 3+ दिन रहता है, उसे डॉक्टर को दिखाना चाहिए।';

  @override
  String get helpTipsCard10Point6 =>
      'आगे से पीछे की ओर पोंछें, विशेष रूप से लड़कियों के लिए।';

  @override
  String get helpTipsCard11Title => 'टमी टाइम और खेल';

  @override
  String get helpTipsCard11Subtitle => 'मजबूत गर्दन और खुश दिमाग बनाना।';

  @override
  String get helpTipsCard11Point1 =>
      'पहले दिन से टमी टाइम शुरू करें: 2–3 मिनट, दिन में कुछ बार, हमेशा जागते हुए और निगरानी में।';

  @override
  String get helpTipsCard11Point2 =>
      '2–3 महीने तक दिन में कुल 15–30 मिनट तक बढ़ाएं।';

  @override
  String get helpTipsCard11Point3 =>
      'बच्चा इसे नफरत करता है? चेस्ट-टू-चेस्ट टमी टाइम या बाहों के नीचे एक मुड़ा हुआ तौलिया आज़माएं।';

  @override
  String get helpTipsCard11Point4 =>
      'बच्चे से बात करना, गाना और पढ़ना सबसे अच्छा मस्तिष्क-निर्माण \"खिलौना\" है।';

  @override
  String get helpTipsCard11Point5 =>
      'उच्च-विपरीत पैटर्न नवजात शिशुओं को मोहित करते हैं; साधारण घरेलू वस्तुएं फैंसी खिलौनों को हरा देती हैं।';

  @override
  String get helpTipsCard11Point6 =>
      '18 महीने से पहले स्क्रीन टाइम नहीं (परिवार के साथ वीडियो कॉल ठीक हैं)।';

  @override
  String get helpTipsCard12Title => 'डॉक्टर को कब बुलाएं';

  @override
  String get helpTipsCard12Subtitle =>
      'रेड फ्लैग जो हर माता-पिता को पता होना चाहिए।';

  @override
  String get helpTipsCard12Point1 =>
      '3 महीने से कम उम्र में बुखार ≥ 38°C (100.4°F): तुरंत बुलाएं — दिन या रात।';

  @override
  String get helpTipsCard12Point2 =>
      'सांस लेने में कठिनाई, नीले होंठ, या हर सांस के साथ घुरघुराहट = आपातकाल।';

  @override
  String get helpTipsCard12Point3 =>
      'निर्जलीकरण के संकेत: कम गीले डायपर, आंसू नहीं, धंसा हुआ नरम स्थान।';

  @override
  String get helpTipsCard12Point4 =>
      'लगातार कई फीडिंग के लिए फीड नहीं करेगा, या सब कुछ उल्टी कर देगा (विशेष रूप से हरी उल्टी)।';

  @override
  String get helpTipsCard12Point5 =>
      'असामान्य रूप से सुस्त, जगाने में मुश्किल, या एक असहनीय तेज रोना।';

  @override
  String get helpTipsCard12Point6 =>
      'एक रैश जो कांच से दबाने पर फीका नहीं पड़ता।';

  @override
  String get helpTipsCard12Point7 =>
      'अपनी प्रवृत्ति पर भरोसा करें — आप अपने बच्चे को सबसे अच्छी तरह जानते हैं; डॉक्टर को \"परेशान\" करना कभी नहीं होता।';

  @override
  String get helpfulVideosScreenTitle => 'उपयोगी वीडियो';

  @override
  String get helpfulVideosSubtitle =>
      'नए माता-पिता के लिए क्यूरेटेड YouTube विषय';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTube पर देखें';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'YouTube नहीं खुल सका। क्या यह इंस्टॉल है?';

  @override
  String get helpfulVideosUnableToConnect =>
      'लिंक प्लेटफॉर्म राउटर से कनेक्ट करने में असमर्थ।';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'स्तनपान';

  @override
  String get helpfulVideosGoodLatchTitle => 'अच्छा लैच कैसे प्राप्त करें';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'गहरे लैच को प्राप्त करने के लिए चरण-दर-चरण मार्गदर्शिका जो निप्पल दर्द को रोकता है और कुशल दूध हस्तांतरण सुनिश्चित करता है।';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'स्तन के दूध की आपूर्ति बढ़ाना';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'दूध उत्पादन को बढ़ावा देने के लिए साक्ष्य-आधारित टिप्स, जिसमें नर्सिंग आवृत्ति और स्थिति शामिल है।';

  @override
  String get helpfulVideosPositionsTitle => 'स्तनपान की स्थितियां';

  @override
  String get helpfulVideosPositionsDescription =>
      'क्रैडल होल्ड, क्रॉस-क्रैडल, फुटबॉल होल्ड और साइड-लाइंग — अपने लिए सबसे आरामदायक स्थिति खोजें।';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'स्तन का दूध पंप करना और स्टोर करना';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'ब्रेस्ट पंप का प्रभावी ढंग से उपयोग कैसे करें और व्यक्त दूध के लिए सुरक्षित भंडारण दिशानिर्देश।';

  @override
  String get helpfulVideosCategoryBabyMassage => 'बेबी मसाज';

  @override
  String get helpfulVideosIndianMassageTitle => 'तेल के साथ भारतीय बेबी मसाज';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'नारियल या तिल के तेल का उपयोग करके पारंपरिक मालिश तकनीक — बंधन, विकास और नींद को बढ़ावा देती है।';

  @override
  String get helpfulVideosColicMassageTitle => 'कोलिक राहत के लिए बेबी मसाज';

  @override
  String get helpfulVideosColicMassageDescription =>
      'कोमल पेट की मालिश स्ट्रोक जो शिशुओं में फंसी गैस और कोलिक दर्द को दूर करने में मदद करते हैं।';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'फुल बॉडी बेबी मसाज रूटीन';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'नवजात शिशुओं और छोटे बच्चों के लिए एक पूर्ण सिर-से-पैर तक मालिश रूटीन — सुरक्षित और सुखदायक।';

  @override
  String get helpfulVideosCategorySleepTraining => 'नींद प्रशिक्षण';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'सोने की दिनचर्या स्थापित करना';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'एक सुसंगत, शांत सोने की दिनचर्या कैसे बनाएं जो आपके बच्चे के मस्तिष्क को नींद के समय का संकेत दे।';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'सुरक्षित नींद दिशानिर्देश (SIDS रोकथाम)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP सुरक्षित नींद सिफारिशें — पीठ के बल सोना, दृढ़ सतह, कमरा साझा करना और बहुत कुछ।';

  @override
  String get helpfulVideosWakeWindowsTitle => 'जागने के समय को समझना';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'अत्यधिक थकान और रात में जागने से रोकने के लिए उम्र के अनुसार झपकियों का समय कैसे निर्धारित करें।';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'सौम्य नींद प्रशिक्षण विधियां';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'फ़र्बर विधि, फेडिंग विधि, और नो-क्राई दृष्टिकोण का अवलोकन — फायदे, नुकसान और कैसे चुनें।';

  @override
  String get helpfulVideosCategorySoothingCrying => 'रोने को शांत करना';

  @override
  String get helpfulVideosFiveSTitle => 'हार्वे कार्प के शांत करने के 5 S\'s';

  @override
  String get helpfulVideosFiveSDescription =>
      'स्वैडल, साइड/पेट, शश, स्विंग, सक — एक चिड़चिड़े नवजात शिशु को जल्दी शांत करने के लिए सिद्ध विधि।';

  @override
  String get helpfulVideosSwaddleTitle => 'नवजात शिशु को स्वैडल कैसे करें';

  @override
  String get helpfulVideosSwaddleDescription =>
      'सही स्वैडलिंग तकनीक जो बच्चे को आरामदायक, सुरक्षित और ढीला हुए बिना लंबे समय तक सोने में मदद करती है।';

  @override
  String get helpfulVideosColicTitle => 'कोलिक को समझना';

  @override
  String get helpfulVideosColicDescription =>
      'कोलिक क्या है, इसके कारण क्या हैं, और साक्ष्य-आधारित रणनीतियां जो तीव्र रोने को कम करने में मदद कर सकती हैं।';

  @override
  String get helpfulVideosBabywearingTitle =>
      'रोने को शांत करने के लिए बेबीवियरिंग';

  @override
  String get helpfulVideosBabywearingDescription =>
      'बेबीवियरिंग रोने को कैसे कम करती है, विकास का समर्थन करती है, और आपको हैंड्स-फ्री रहने देती है।';

  @override
  String get helpfulVideosCategoryFirstFoods => 'पहला भोजन';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      '6 महीने पर ठोस आहार शुरू करना';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'ठोस आहार के लिए तत्परता के संकेत, पहले क्या पेश करें, और नए स्वादों को सुरक्षित रूप से कैसे पेश करें।';

  @override
  String get helpfulVideosBlwTitle => 'बेबी-लेड वीनिंग गाइड';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW का परिचय — प्यूरी के बजाय शुरुआत से ही नरम फिंगर फूड्स पेश करना, और इसे सुरक्षित रूप से कैसे करें।';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'बच्चे के लिए भारतीय पहला भोजन';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'खिचड़ी, दाल का पानी, रागी दलिया, और अन्य पारंपरिक भारतीय खाद्य पदार्थ जो पहली बार खाने वालों के लिए एकदम सही हैं।';

  @override
  String get helpfulVideosAllergensTitle =>
      'एलर्जेंस को सुरक्षित रूप से पेश करना';

  @override
  String get helpfulVideosAllergensDescription =>
      'एलर्जी के जोखिम को कम करने के लिए शीर्ष एलर्जेंस (मूंगफली, अंडे, डेयरी, मछली) को कैसे और कब पेश करें।';

  @override
  String get reassuranceMsgOverwhelmed =>
      'हर माता-पिता कभी-कभी अभिभूत महसूस करते हैं।';

  @override
  String get reassuranceMsgNotPerfect =>
      'आपको पूर्ण होने की आवश्यकता नहीं है — बस उपस्थित रहें।';

  @override
  String get reassuranceMsgAskForHelp => 'मदद मांगना ताकत की निशानी है।';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'आपका बच्चा जानता है कि आप उनसे प्यार करते हैं।';

  @override
  String get reassuranceMsgPhaseWillPass => 'यह चरण गुजर जाएगा।';

  @override
  String get reassuranceMsgRestWhenYouCan => 'जब आप कर सकें आराम करें।';

  @override
  String get reassuranceMsgYouAreEnough => 'आप काफी हैं।';

  @override
  String get reassuranceMsgTrustInstincts => 'अपनी प्रवृत्ति पर भरोसा करें।';

  @override
  String get reassuranceMsgOkayToCry => 'रोना भी ठीक है।';

  @override
  String get reassuranceMsgNotAlone => 'आप अकेले नहीं हैं।';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'तथ्य यह है कि आप चिंतित हैं इसका मतलब है कि आप एक अच्छे माता-पिता हैं।';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'पूर्णता से अधिक प्रगति — हर दिन।';

  @override
  String get reassuranceHelplineVandrevalaName => 'वंद्रेवाला फाउंडेशन';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 मुफ्त मानसिक स्वास्थ्य हेल्पलाइन — कभी भी कॉल करें, दिन या रात।';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'मुफ्त मनोवैज्ञानिक परामर्श — सोम–शनि, सुबह 8 बजे से रात 10 बजे तक।';

  @override
  String get reassuranceHelplineSnehiName => 'स्नेही हेल्पलाइन';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'भावनात्मक समर्थन और आत्महत्या रोकथाम — सोम–शुक्र, सुबह 8 बजे से रात 10 बजे तक।';

  @override
  String get reassuranceAppBarTitle => 'आप बहुत अच्छा कर रहे हैं';

  @override
  String get reassuranceSupportHelplinesTitle => 'समर्थन हेल्पलाइन';

  @override
  String get reassuranceMoreRemindersTitle => 'अधिक रिमाइंडर';

  @override
  String get reassuranceReminderForYouLabel => 'आपके लिए एक रिमाइंडर';

  @override
  String get reassuranceTapForNextLabel =>
      'अगले टेम्पलेट संदर्भ के लिए टैप करें';

  @override
  String get reassuranceBreathingExerciseTitle => 'सांस लेने का व्यायाम';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'अपने तंत्रिका तंत्र को शांत करने के लिए 4-4-4 बॉक्स ब्रीदिंग';

  @override
  String get reassuranceReadyLabel => 'तैयार';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'सांस अंदर लें';

  @override
  String get reassuranceBreathPhaseHold => 'रोकें';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'सांस बाहर छोड़ें';

  @override
  String get reassuranceBreathPhaseRest => 'आराम करें';

  @override
  String get reassuranceBreathChipIn => 'अंदर';

  @override
  String get reassuranceBreathChipHold => 'रोकें';

  @override
  String get reassuranceBreathChipOut => 'बाहर';

  @override
  String get reassuranceStopExerciseButton => 'व्यायाम रोकें';

  @override
  String get reassuranceStartBreathingButton => 'सांस लेना शुरू करें';

  @override
  String get reassuranceCallButton => 'कॉल करें';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'चक्र पूरे हुए: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number के लिए डायलर नहीं खुल सका';
  }

  @override
  String get waterTrackerAppBarTitle => 'पानी ट्रैकर';

  @override
  String get waterTrackerAppBarSubtitle => 'खुद को हाइड्रेटेड रखें।';

  @override
  String get waterTrackerTodaysLogTitle => 'आज का लॉग';

  @override
  String get waterTrackerErrorLoadingData => 'डेटा लोड करने में त्रुटि';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml मिली';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '$goal मिली लक्ष्य का';
  }

  @override
  String get waterTrackerQuickAddTitle => 'क्विक ऐड';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml मिली';
  }

  @override
  String get waterTrackerSaveError =>
      'सहेज नहीं सका — अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get vaccinationAgeBirth => 'जन्म';

  @override
  String get vaccinationAge6Weeks => '6 सप्ताह';

  @override
  String get vaccinationAge10Weeks => '10 सप्ताह';

  @override
  String get vaccinationAge14Weeks => '14 सप्ताह';

  @override
  String get vaccinationAge6Months => '6 महीने';

  @override
  String get vaccinationAge9Months => '9 महीने';

  @override
  String get vaccinationAge12Months => '12 महीने';

  @override
  String get vaccinationAge15Months => '15 महीने';

  @override
  String get vaccinationAge18Months => '18 महीने';

  @override
  String get vaccinationAge2Years => '2 साल';

  @override
  String get vaccinationAge4To6Years => '4–6 साल';

  @override
  String get vaccinationScheduleTitle => 'टीकाकरण शेड्यूल';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'टीकाकरण उपलब्धियों को ट्रैक करें।';

  @override
  String get vaccinationSetupBabyFirstTitle => 'पहले बच्चे का विवरण सेट करें';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'बच्चे की जन्म तिथि जोड़ें ताकि हम एक पर्सनलाइज़्ड टीकाकरण शेड्यूल बना सकें।';

  @override
  String get vaccinationAppBarTitle => 'टीकाकरण';

  @override
  String get vaccinationAppBarSubtitle =>
      'बच्चे के टीके ट्रैक करें और सुरक्षित रहें';

  @override
  String get vaccinationOnTrackTitle => 'आप सही रास्ते पर हैं';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टीके बकाया हैं',
      one: '1 टीका बकाया है',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'अभी कोई टीका बकाया नहीं है।';

  @override
  String get vaccinationConsultPediatricianBody =>
      'कृपया अपने बाल रोग विशेषज्ञ से परामर्श करें।';

  @override
  String get vaccinationGivenLabel => 'टीके दिए गए';

  @override
  String get vaccinationCompletedLabel => 'पूरा हुआ';

  @override
  String get vaccinationAgeGroupsTitle => 'आयु समूह';

  @override
  String get vaccinationTrackByAgeSubtitle => 'उम्र के अनुसार टीके ट्रैक करें';

  @override
  String get vaccinationSearchHint => 'टीके या बीमारियां खोजें...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'इस आयु वर्ग में कोई टीका नहीं।';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" के लिए कोई मेल नहीं।';
  }

  @override
  String get vaccinationDueOnLabel => 'देय तिथि';

  @override
  String get vaccinationStatusLabel => 'स्थिति';

  @override
  String get vaccinationStatusDone => 'हो गया';

  @override
  String get vaccinationStatusOverdue => 'बकाया';

  @override
  String get vaccinationStatusUpcoming => 'आगामी';

  @override
  String get vaccinationNotesLabel => 'नोट्स';

  @override
  String get vaccinationAddNoteLabel => 'नोट जोड़ें';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title अनमार्क किया गया';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title पूरा हुआ मार्क किया गया';
  }

  @override
  String get vaccinationUndoButton => 'पूर्ववत करें';

  @override
  String get vaccinationMarkDoneButton => 'पूरा हुआ मार्क करें';

  @override
  String get vaccinationStatusCompleted => 'पूरा हुआ';

  @override
  String get vaccinationStatusDueNow => 'अभी देय';
}
