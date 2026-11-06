// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maithili (`mai`).
class AppLocalizationsMai extends AppLocalizations {
  AppLocalizationsMai([String locale = 'mai']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'एप सँ बाहर निकलै छी?';

  @override
  String get shellExitAppBody =>
      'की अहाँ सचमुच OneBaby सँ बाहर निकलनाए चाहै छी?';

  @override
  String get shellCancelButton => 'रद्द करू';

  @override
  String get shellExitButton => 'बाहर निकलू';

  @override
  String get shellNavHome => 'होम';

  @override
  String get shellNavCry => 'रुदन';

  @override
  String get shellNavSleep => 'सुतल';

  @override
  String get shellNavRemind => 'याद दिलाबू';

  @override
  String get shellNavProfile => 'प्रोफाइल';

  @override
  String get splashWordmarkOne => 'वन ';

  @override
  String get splashWordmarkBaby => 'बेबी';

  @override
  String get splashTagline => 'बेहतर परवरिश लेल एआई बेबी केयर';

  @override
  String get splashLoading => 'लोड भ रहल अछि...';

  @override
  String get toolCryAnalyzerTitle => 'रुदन विश्लेषक';

  @override
  String get toolCryAnalyzerDescription =>
      'एआई क उपयोग कए पहिचानू जे अहाँक बच्चाक रुदनक की अर्थ छै।';

  @override
  String get toolSleepPredictionTitle => 'निद्रा अनुमान';

  @override
  String get toolSleepPredictionDescription =>
      'एआई द्वारा संचालित अगला सुतीक समयक अनुमान।';

  @override
  String get toolTrackerTitle => 'ट्रैकर';

  @override
  String get toolTrackerDescription =>
      'दूध, सुती, पोटी, बढ़वार चार्ट आओर सारांश।';

  @override
  String get toolVaccinationTitle => 'टीकाकरण ट्रैकर';

  @override
  String get toolVaccinationDescription =>
      'टीकाकरणक समय-सारणी आओर पूरा होमय पर नजरि राखब।';

  @override
  String get toolDietChartTitle => 'बेबी डाइट चार्ट';

  @override
  String get toolDietChartDescription =>
      'उम्र के हिसाब सँ भोजन शुरू करब आओर डाइट प्लान।';

  @override
  String get toolUsefulTipsTitle => 'काजक टिप्स';

  @override
  String get toolUsefulTipsDescription =>
      'उमर क\' आधार पर वैज्ञानिक तरीका स\' पेरेंटिंग टिप्स।';

  @override
  String get toolMythbustersTitle => 'मिथक तोड़क';

  @override
  String get toolMythbustersDescription =>
      'बच्चाक देखरेख स\' जुड़ल आम भ्रम दूर करू।';

  @override
  String get toolHealthRecordsTitle => 'स्वास्थ्य रिकॉर्ड';

  @override
  String get toolHealthRecordsDescription =>
      'बाबू लेल इलेक्ट्रॉनिक स्वास्थ्य रिकॉर्ड।';

  @override
  String get toolRemindersTitle => 'रिमाइंडर';

  @override
  String get toolRemindersDescription =>
      'बाबू क\' रिमाइंडर सेट करू आ प्रबंधित करू।';

  @override
  String get toolSoundsTitle => 'आवाज';

  @override
  String get toolSoundsDescription => 'बाबू लेल शांत करय वाला सफेद शोर आ लोरी।';

  @override
  String get toolCommunityChatTitle => 'कम्युनिटी चैट';

  @override
  String get toolCommunityChatDescription =>
      'दोसर माता-पिता स\' जुड़ू आ अपन अनुभव साझा करू।';

  @override
  String get toolMemoriesTitle => 'यादें';

  @override
  String get toolMemoriesDescription =>
      'महत्वपूर्ण पड़ाव आ प्यारा पल सभकै सहेज क\' राखू।';

  @override
  String get toolMilestonesTitle => 'विकास चरण';

  @override
  String get toolMilestonesDescription =>
      'हर छोट कदमक जसन मनाबू (पहिली मुस्कान, बैठब, रेंगब…)।';

  @override
  String get allToolsAvailableFeaturesTitle => 'उपलब्ध सुविधा सभ';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count अनुकूलित मॉड्यूल';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" स\' मिलैत कोनो मॉड्यूल नै भेटल';
  }

  @override
  String get allToolsScreenTitle => 'सबहि टूल';

  @override
  String get allToolsScreenSubtitle => 'शॉर्टकट आ कस्टम\nपेरेंटिंग फीचर देखू।';

  @override
  String get allToolsSearchHint => 'शॉर्टकट खोजू...';

  @override
  String get allToolsUtilityTag => 'उपयोगिता';

  @override
  String get milestonesScreenTitle => 'विकास चरण';

  @override
  String get milestonesScreenSubtitle => 'हर छोट कदमक जसन मनाबू ❤';

  @override
  String get milestoneProgressHeading => 'विकास प्रगति';

  @override
  String get milestonesHeroTitle => 'अपन बच्चाक विशेष क्षण सभक ट्रैक राखु';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'प्राप्त भेल मील का पत्थर';

  @override
  String get milestonesNoNeedToTypeTitle => 'टाइप करबाक कोनो आवश्यकता नै!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'बस जेना ई घटैत अछि टेप करू। हमरा लोकनिक लगे अहाँक लेल तारीख रहत';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days दिन';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months महिना $days दिन';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिनक',
      one: '1 दिनक',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks सप्ताहक',
      one: '1 सप्ताहक',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months मासक',
      one: '1 मासक',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years बर्खक',
      one: '1 बर्खक',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years बर्ख',
      one: '1 बर्ख',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months मास',
      one: '1 मास',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'अभी नै';

  @override
  String get milestoneMarkAsDoneButton => 'भ गेल रूपे चिह्नित करू';

  @override
  String get milestoneFirstSmileTitle => 'पहिल मुस्कान';

  @override
  String get milestoneFirstSmileSubtitle => 'पहिली बेर मुस्कुराब';

  @override
  String get milestoneFirstLaughTitle => 'पहिल हाँसि';

  @override
  String get milestoneFirstLaughSubtitle => 'जोर-जोर सँ हाँसिब';

  @override
  String get milestoneRollsOverTitle => 'पलटि मारब';

  @override
  String get milestoneRollsOverSubtitle => 'पेट सँ पीठ दिस पलटि मारब';

  @override
  String get milestoneFirstSitTitle => 'पहिल बेर बैसब';

  @override
  String get milestoneFirstSitSubtitle => 'सहारा बिनु बैसब';

  @override
  String get milestoneFirstCrawlTitle => 'पहिल बेर घुरीब';

  @override
  String get milestoneFirstCrawlSubtitle => 'हाथ आ घुटना पर घुरीब';

  @override
  String get milestoneFirstStandTitle => 'पहिल बेर ठाढ़ भेल';

  @override
  String get milestoneFirstStandSubtitle => 'सहारा लऽ कऽ ठाढ़ भेल';

  @override
  String get milestoneWaveByeTitle => 'बाइ-बाइ हाथ हिलाब';

  @override
  String get milestoneWaveByeSubtitle => 'हाथ हिला कऽ बाइ-बाइ कहब';

  @override
  String get milestoneFirstClapTitle => 'पहिल बेर ताली बजवाब';

  @override
  String get milestoneFirstClapSubtitle => 'हात ताली बजवाब';

  @override
  String get milestoneFirstWordTitle => 'पहिल शब्द';

  @override
  String get milestoneFirstWordSubtitle => 'अपन पहिल शब्द कहब';

  @override
  String get milestoneFirstStepsTitle => 'पहिल कदम';

  @override
  String get milestoneFirstStepsSubtitle => 'बिना सहाराक चालब';

  @override
  String get trackerAppBarTitle => 'बच्चा ट्रॅकर';

  @override
  String get trackerAppBarSubtitle => 'ट्रॅक · देखभाल · विकास';

  @override
  String get trackerLogsButton => 'लॉग्स';

  @override
  String get trackerUndoButton => 'पूर्ववत् (UNDO)';

  @override
  String get trackerSectionFeed => 'आहार';

  @override
  String trackerCountToday(int count) {
    return 'आजुक $count';
  }

  @override
  String get trackerBreastfeedingHeading => 'स्तनपान';

  @override
  String get trackerBottleSolidHeading => 'बोतल आ ठोस आहार';

  @override
  String get updateRequiredTitle => 'One Baby अपडेट करू';

  @override
  String get updateRequiredBody =>
      'ई संस्करण पुरान भऽ गेल। One Baby क उपयोग जारी रखबा लेल कृपया अपडेट करू — मात्र एक पल लागत।';

  @override
  String get updateRequiredButton => 'आब अपडेट करू';

  @override
  String get updateRequiredStoreError =>
      'स्टोर नहि खुजि सकल। कृपया Google Play मे One Baby ताकू।';

  @override
  String get trackerBreastfeedingLeft => 'स्तनपान\nबायाँ';

  @override
  String get trackerBreastfeedingRight => 'स्तनपान\nदायाँ';

  @override
  String get trackerTapToStop => 'रैकेक लेल टैप करू';

  @override
  String get trackerTapToStart => 'शुरू करैक लेल टैप करू';

  @override
  String get trackerTapToLog => 'लॉग करैक लेल टैप करू';

  @override
  String get trackerLabelBottle => 'बोतल';

  @override
  String get trackerLabelSolidFood => 'ठोस आहार';

  @override
  String get trackerLabelSolid => 'ठोस';

  @override
  String get trackerLabelDiaper => 'डाईपर';

  @override
  String get trackerLabelSleep => 'सुतल';

  @override
  String get trackerLabelPump => 'पंप';

  @override
  String get trackerLabelTemperature => 'तापमान';

  @override
  String get trackerPumpUppercase => 'पंप';

  @override
  String get trackerPumpingInProgress => 'पंप कएल जा रहल अछि…';

  @override
  String get trackerDiaperUppercase => 'डाइपर';

  @override
  String get trackerSleepUppercase => 'सुती';

  @override
  String get trackerAwake => 'जागा भेल';

  @override
  String get trackerSleepingEllipsis => 'सुतल छै...';

  @override
  String get trackerBabyIsSleepingNow => 'बाबू अहिले सुतल छै';

  @override
  String get trackerBabyIsCurrentlyAwake => 'बाबू अहिले जागा छै';

  @override
  String get trackerStartSleepButton => 'सुतेबा लेल सुरु करू';

  @override
  String get trackerStopSleepButton => 'सुतेबा बन्द करू';

  @override
  String get trackerGrowthUppercase => 'बढोत्तरी';

  @override
  String get trackerGrowthMetricWeight => 'वजन';

  @override
  String get trackerGrowthMetricHeight => 'उचाइ';

  @override
  String get trackerGrowthMetricHead => 'टाउको';

  @override
  String get trackerHeadCircumference => 'टाउकोक गोलाई';

  @override
  String get trackerLatestEntry => 'सबसं हालुक प्रविष्टि';

  @override
  String get trackerTemperatureUppercase => 'तापमान';

  @override
  String get trackerTempStatusLow => 'कम';

  @override
  String get trackerTempStatusHigh => 'बेसी';

  @override
  String get trackerTempStatusNormal => 'सामान्य';

  @override
  String get trackerDiaperWet => 'भिंजल';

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
    return '$label रेकर्ड कएल गेल';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'रेकर्ड करै लेल बहुत छोट — सुती हटाएल गेल';

  @override
  String get trackerLogSyncFailedError =>
      'केवल एहि डिवाइस पर सहेजल गेल — अहाँक कनेक्शन जाँचू आ फेर कोशिश करू।';

  @override
  String get trackerSleepStarted => 'सुती सुरु भेल';

  @override
  String get trackerPumpStarted => 'पंप शुरू भेल';

  @override
  String trackerBreastSideStarted(String side) {
    return 'स्तन $side शुरू भेल';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'स्तन $side';
  }

  @override
  String get trackerPumpSessionLabel => 'पंप सत्र';

  @override
  String get trackerSleepStreamLabel => 'निद्रा धारा';

  @override
  String get trackerStopButton => 'रुकू';

  @override
  String get trackerLogAFeedTitle => 'आहार दर्ज करू';

  @override
  String get trackerPickLoggingCategory => 'एकटा श्रेणी चुनू';

  @override
  String get trackerStartLeft => 'बायाँ शुरू करू';

  @override
  String get trackerStartRight => 'दायाँ शुरू करू';

  @override
  String get trackerEnterVolume => 'मात्रा दर्ज करू';

  @override
  String get trackerFoodName => 'खानाक नाम';

  @override
  String get trackerBottleFeedTitle => 'बोतल सँ आहार';

  @override
  String get trackerHowMuchDidBabyDrink => 'बच्चा कतेक पीएल?';

  @override
  String get trackerCancelButton => 'रद्द करू';

  @override
  String get trackerManualFeedTitle => 'फीड जोड़ू';

  @override
  String get trackerManualFeedSubtitle => 'पहिने भे चुकल फीड लिखू';

  @override
  String get trackerStartOrManualSubtitle => 'एकरा कोना दर्ज करब?';

  @override
  String get trackerStartTimerLabel => 'टाइमर शुरू करू';

  @override
  String get trackerStartTimerHint => 'आब सं लाइव ट्रैक करू';

  @override
  String get trackerEnterManuallyLabel => 'हाथ सं लिखू';

  @override
  String get trackerEnterManuallyHint => 'पहिने भ गेल — समय चुनू';

  @override
  String get trackerManualPumpTitle => 'पंप जोड़ू';

  @override
  String get trackerManualPumpSubtitle => 'पहिने भेल पंप सत्र लिखू';

  @override
  String get trackerManualSleepTitle => 'नींद जोड़ू';

  @override
  String get trackerManualSleepSubtitle => 'पहिने भे चुकल नींद लिखू';

  @override
  String trackerManualStartedAt(String time) {
    return '$time पर शुरू';
  }

  @override
  String get trackerManualToday => 'आइ';

  @override
  String get trackerManualMinutesSuffix => 'मिनट';

  @override
  String get trackerManualLogButton => 'लिखू';

  @override
  String get trackerManualDurationError => '1 सं 1440 मिनट क बीच अवधि दिअ';

  @override
  String get trackerSaveDataButton => 'डेटा सहेजू';

  @override
  String get trackerEnterVolumeRangeError =>
      '१ आ ५०० मिली के बीच के मात्रा दर्ज करू';

  @override
  String get trackerSolidFoodTitle => 'ठोस भोजन';

  @override
  String get trackerWhatDidBabyEat => 'बच्चा की खैलक?';

  @override
  String get trackerSolidFoodHint => 'उदा. मसत केला, दलिया';

  @override
  String get trackerSaveLogButton => 'लॉग सहेजू';

  @override
  String get trackerDiaperChangeTitle => 'डाईपर बदलाव';

  @override
  String get trackerWhatKindWasIt => 'ई कतेक प्रकारक छल?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'पंपिंग सत्र पूरा भेल';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'अहाँ कतेक पंप केलहुँ? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'भोल्यूम छोड़ू';

  @override
  String get trackerConfirmSaveButton => 'सहेजबाक पुष्टि करू';

  @override
  String get trackerLogGrowthTitle => 'बढ़वार दर्ज करू';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'अहाँ कोनो नाप जोड़ रहल छी?';

  @override
  String get trackerSaveButton => 'सहेजू';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo आ $hi $unit के बीच के कोनो $metric दर्ज करू';
  }

  @override
  String get trackerLogTemperatureTitle => 'तापमान दर्ज करू';

  @override
  String get trackerWhatsBabysTemperature => 'बच्चाक तापमान कतेक छै?';

  @override
  String get trackerLogTemperatureButton => 'तापमान दर्ज करू';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo आ $hi °$unit के बीच के तापमान दर्ज करू';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'रुदन विश्लेषक';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'AI इन्साइट्सक मद्दतिसँ बच्चाक रुदन बुझू';

  @override
  String get homeSlideCryAnalyzerButton => 'खनिए विश्लेषण करू';

  @override
  String get homeSlideHealthRecordTitle => 'बच्चाक स्वास्थ्य रेकर्ड';

  @override
  String get homeSlideTrackerTitle => 'बच्चा ट्रॅकर';

  @override
  String get homeQuickToolDietChart => 'डाइट चार्ट';

  @override
  String get homeQuickToolSounds => 'आवाज़';

  @override
  String get homeQuickToolVaccination => 'टीकाकरण';

  @override
  String get homeQuickToolCommunity => 'समुदाय';

  @override
  String get homeQuickToolMilestones => 'माइलस्टोन';

  @override
  String get homeQuickToolMemories => 'यादें';

  @override
  String get homeGreetingHello => 'प्रणाम,';

  @override
  String get homeDefaultBabyName => 'अहाँक बच्चा';

  @override
  String get homeWelcomeGreeting => 'स्वागत छै 👋';

  @override
  String get homeSleepPredictionTitle => 'निंदक भविष्यवाणी';

  @override
  String get homeSleepPredictionPromptDefault =>
      'बच्चाक अगिला निन्नक समयक सटीक भविष्यवाणी करू।';

  @override
  String get homeViewSleepPredictionButton => 'निद्रा भविष्यवाणी देखू';

  @override
  String get homeSmartToolsSectionTitle => 'स्मार्ट उपकरण';

  @override
  String get homeSectionViewAll => 'सबटा देखू';

  @override
  String get homeTodaysRhythmTitle => 'आइ केर लय';

  @override
  String get homeTimeAxis12Am => '12 राति';

  @override
  String get homeTimeAxis6Am => '6 सबवे';

  @override
  String get homeTimeAxis12Pm => '12 दिन';

  @override
  String get homeTimeAxis6Pm => '6 साँझ';

  @override
  String get homeQuickLogSectionTitle => 'तुरुन्त लग';

  @override
  String get homeQuickLogFeedTitle => 'दूध';

  @override
  String get homeQuickLogSleepTitle => 'निद्रा';

  @override
  String get homeQuickLogPumpTitle => 'पम्प';

  @override
  String get homeQuickLogDiaperTitle => 'डाइपर';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बेर',
      one: '1 बेर',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count झपकी',
      one: '1 झपकी',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'आइ कऽ सुझाव';

  @override
  String get homeOpenFullTrackerButton => 'पूरा ट्रकर खोलू →';

  @override
  String get homeLogAFeedSheetTitle => 'दूध पियाबक लग करू';

  @override
  String get homeFeedOptionBreastLeft => 'स्तनपान — बायाँ';

  @override
  String get homeFeedLabelBreastLeft => 'बायाँ स्तन';

  @override
  String get homeFeedOptionBreastRight => 'स्तनपान — दायाँ';

  @override
  String get homeFeedLabelBreastRight => 'दायाँ स्तन';

  @override
  String get homeFeedOptionBottle => 'बोतल — मिलीलीटर दर्ज करू';

  @override
  String get homeBottleFeedSheetTitle => 'बोतल सँ दूध पियाबब';

  @override
  String get homeFeedLabelBottle => 'बोतल';

  @override
  String get homeFeedOptionSolid => 'ठोस आहार — नाम प्रविष्ट करू';

  @override
  String get homeSolidFoodSheetTitle => 'ठोस आहार';

  @override
  String get homeSolidFoodHint => 'उदा. मएल केला';

  @override
  String get homeFeedLabelSolid => 'ठोस आहार';

  @override
  String get homeLogPumpingSheetTitle => 'पंपिंग दर्ज करू';

  @override
  String get homePumpLabel => 'पंप';

  @override
  String get homeLogDiaperSheetTitle => 'डाइपर बदलाव दर्ज करू';

  @override
  String get homeDiaperKindWet => 'गीला';

  @override
  String get homeDiaperKindDirty => 'गंदा';

  @override
  String get homeDiaperKindMixed => 'मिश्रित';

  @override
  String get homeDiaperLabel => 'डाइपर';

  @override
  String get homeAmountVolumeError => '1 आ 500 मिली के बीच मात्रा प्रविष्ट करू';

  @override
  String get homeGenericSaveButton => 'सेव करू';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note दर्ज कएल गेल';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label दर्ज कएल गेल';
  }

  @override
  String get homeTipDailyRoutine =>
      'अपन बच्चा के जल्दी सुते में मदद करै लेल सुते के एकटा रूटीन के पालन करू।';

  @override
  String get homeTipTummyTime =>
      'जागैत बेड़ पेट के बल सुते (टमी टाइम) सँ गर्दन आ काँध के मांसपेशी मजबूत होइछ।';

  @override
  String get homeTipHungerCues =>
      'भुक के शुरुआती संकेत के ध्यान राखू — रुदन सँ पहिने मुँह चलौनाय आ हाथ चुसनाय संकेत होइछ।';

  @override
  String get homeTipDimRoom =>
      'रातिके शांत आ हल्का अँध्यार कोठा बच्चा के दिन आ रातिके अंतर समझ में मदद करै छै।';

  @override
  String get homeTipTalkSing =>
      'बच्चा सँ बार-बार बात करू आ गीत गाबू — इ पहिने दिन सँ भाषा विकास करै छै।';

  @override
  String get homeTipBurping =>
      'गैस कम करै लेल खुवाबै के बीच में आ प्रत्येक बेर खुवाबै के बाद बच्चा के डकार जरूर अबवाबू।';

  @override
  String get homeTipWakeWindows =>
      'जागै के समय के ध्यान राखू: बेसी थाकल बच्चा के सुते में कठिनाई होइछ।';

  @override
  String get homeTipSkinToSkin =>
      'त्वचा सँ त्वचा के संपर्क बच्चा के शांत करै छै आ तापमान नियंत्रित करै में मदद करै छै।';

  @override
  String get homeTipSterilise =>
      'प्रत्येक बेर खुवाए सँ पहिने बोतल के स्टरलाइज करू आ हाथ धोउ।';

  @override
  String get homeTipWetDiapers =>
      'भिगाेल डायपरक ट्र्याक राखू — दिन में ६ वा ओहि सँ बेसी डायपरक मतलब अछि जे बच्चा नीक जकाँ दूध पि रहल अछि।';

  @override
  String get homeTipCereal =>
      'बाल रोग विशेषज्ञक सलाह के बिना बोतल में कखनाय सेहो सेरियल (अनाज) नहि मिलाउ।';

  @override
  String get homeTipReadDaily =>
      'प्रतिदिन अपना बच्चा के किछु पढ़ि कऽ सुनाउ — नवजात शिशु के सेहो अहाँक आवाजक लय बहुत निक लगैत अछि।';

  @override
  String get homeTipOneFoodAtATime =>
      'एक बेर में गोटे में एकटा नया भोजन दिअरी आ ओकर बाद दोसर भोजन देबय सँ पहिने ३ दिन धरि प्रतीक्षा करू।';

  @override
  String get homeTipBareCrib =>
      'सुरक्षित सुती लेल पालना (क्रिब) के खाली राखू: कोनो तकिया, कम्बल वा खिलौना नहि राखू।';

  @override
  String get bottomNavHome => 'होम';

  @override
  String get bottomNavCry => 'कानब';

  @override
  String get bottomNavQuickLog => 'त्वरित लग';

  @override
  String get bottomNavReminders => 'अनुस्मारक';

  @override
  String get bottomNavProfile => 'प्रोफाइल';

  @override
  String get phoneOtpInvalidNumber =>
      'एकटा मान्य १०-अंकक मोबाइल नंबर प्रविष्ट करू';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return '+91 $phone पर कोड पठाएल गेल अछि';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'कोड प्रविष्ट करू';

  @override
  String get phoneOtpLoginTitle => 'फोन सँ लॉग इन करू';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'हम अहाँक +91 $phone पर एकटा ६-अंकक कोड पठाए छी';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'अहाँक नंबर सत्यापित करय लेल हम एकटा ६-अंकक कोड टेक्स्ट करताह।';

  @override
  String get phoneOtpMobileNumberHint => 'मोबाइल नंबर';

  @override
  String get phoneOtpSendCodeButton => 'कोड पठाउ';

  @override
  String get phoneOtpVerifyContinueButton => 'सत्यापित करू आ आगू बढ़ू';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '${seconds}s में कोड फेर सँ पठाउ';
  }

  @override
  String get phoneOtpResendCodeButton => 'कोड फेर सँ पठाउ';

  @override
  String get phoneOtpChangeNumberButton => 'नंबर बदलू';

  @override
  String get authEnterEmailFirst =>
      'सँजोने अपना ईमेल प्रविष्ट करू, फेर पासवर्ड भूल गेलहुँ पर टैप करू।';

  @override
  String get authResetLinkSentIfExists =>
      'यदि ओहि ईमेल लेल कोनो खाता मौजुद अछि, तँ पासवर्ड रीसेट करय लेल लिंक पठाएल जा चुकल अछि।';

  @override
  String get authResetEmailFailed =>
      'रीसेट ईमेल नहि पठाएल जा सकल। कृपया फेर सँ प्रयास करू।';

  @override
  String get authYourNameLabel => 'अपन नाम';

  @override
  String get authYourNameHint => 'जहिना - प्रिया शर्मा';

  @override
  String get authNameRequiredError => 'नाम अनिवार्य छै';

  @override
  String get authEmailAddressLabel => 'ईमेल ठेगाना';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'ईमेल अनिवार्य छै';

  @override
  String get authEmailInvalidError => 'एकटा मान्य ईमेल प्रविष्ट करू';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get authPasswordHint => 'न्यूनतम ६ टा अक्षर';

  @override
  String get authPasswordRequiredError => 'पासवर्ड अनिवार्य छै';

  @override
  String get authPasswordTooShortError =>
      'पासवर्ड कम्तीमा ८ टा अक्षरक होनाए चाहिँए';

  @override
  String get authPasswordComplexityError =>
      'पासवर्डमे एकटा अक्षर आ एकटा अंक होनाए अनिवार्य छै';

  @override
  String get authForgotPasswordLink => 'पासवर्ड बिस्म भेल?';

  @override
  String get authSignInButton => 'साइन इन करू';

  @override
  String get authSignUpButton => 'साइन अप करू';

  @override
  String get authOrContinueWith => 'अथवा ई माध्यम सँ आगू बढ़ू';

  @override
  String get authSocialGoogle => 'गूगल';

  @override
  String get authSocialPhone => 'फोन';

  @override
  String get authSocialApple => 'एप्पल';

  @override
  String get authNoAccountPrompt => 'खाता नै छै? ';

  @override
  String get authHaveAccountPrompt => 'पहिले सँ खाता छै? ';

  @override
  String get authContinueAsDemo => 'डेमो रूपमे आगू बढ़ू';

  @override
  String get authGoogleSignInUnavailable =>
      'गूगल साइन-इन उपलब्ध नै छै — कन्फिगरेसन गायब छै।';

  @override
  String get authGoogleSignInFailed =>
      'गूगल साइन-इन असफल भेल। कृपया पुनः प्रयास करू।';

  @override
  String get authAppleSignInFailed =>
      'एप्पल साइन-इन असफल भेल। कृपया पुनः प्रयास करू।';

  @override
  String get babyDetailsPhotoPickerError => 'फोटो पिकर नै खोलि सकल गेल';

  @override
  String get babyDetailsSelectDobError => 'कृपया अपने बच्चाक जन्म तिथि चुनू';

  @override
  String get babyDetailsSelectGenderError => 'कृपया अपने बच्चाक लिंग चुनू';

  @override
  String get babyDetailsDefaultBabyName => 'अहाँक बच्चा';

  @override
  String get babyDetailsSaveError => 'सहेज नहीं सकल। कृपया फेर सँ प्रयास करू।';

  @override
  String get babyDetailsAppBarTitle => 'अहाँक बच्चा के बारे में बताउ';

  @override
  String get babyDetailsAppBarSubtitle =>
      'अहाँक नूनू क यात्रा के व्यक्तिगत बनाउ';

  @override
  String get babyDetailsNameLabel => 'बच्चाक नाम (वैकल्पिक)';

  @override
  String get babyDetailsNameHint => 'मिला';

  @override
  String get babyDetailsBirthDateLabel => 'जन्म तिथि';

  @override
  String get babyDetailsSelectDatePlaceholder => 'तिथि चुनू';

  @override
  String get babyDetailsGenderLabel => 'लिंग';

  @override
  String get babyDetailsGenderBoy => 'बेटा';

  @override
  String get babyDetailsGenderGirl => 'बेटी';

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
  String get babyDetailsDimensionsLabel => 'आकार';

  @override
  String get babyDetailsOptionalTag => '(वैकल्पिक)';

  @override
  String get babyDetailsHeightLabel => 'लम्बाई';

  @override
  String get babyDetailsWeightLabel => 'वजन';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'माथाक गोलाई';

  @override
  String get babyDetailsUnitCm => 'सेमी';

  @override
  String get babyDetailsUnitKg => 'केजी';

  @override
  String get babyDetailsUnitLbs => 'पाउंड';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'सब विवरण सहेजू';

  @override
  String get babyDetailsSkipButton => 'अभी छोड़ू';

  @override
  String get languageChooseYourLanguageTitle => 'अपन भाषा चुनी';

  @override
  String get languageChangeAnytimeInSettings =>
      'अहाँ एकरा सेटिंग्स में कखनूको बदल सकैत छी।';

  @override
  String get languageSearchHint => 'भाषासभ खोजू';

  @override
  String get languageNoLanguagesFound => 'कोनो भाषा नै भेटल';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'कोनो दोसर कीवर्ड्स सँ खोजबाक कोशिश करू';

  @override
  String get languageRecommendedSectionTitle => 'अनुशंसित';

  @override
  String get languageIndianLanguagesSectionTitle => 'भारतीय भाषासभ';

  @override
  String languageCountLanguages(int count) {
    return '$count भाषासभ';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'देश के भाषासभ';

  @override
  String languageCountCountries(int count) {
    return '$count देश';
  }

  @override
  String get languageShowLess => 'कम देखाबू';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count आओर भाषासभ';
  }

  @override
  String get languageIndianLanguagesLabel => 'भारतीय भाषासभ';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count आओर देश';
  }

  @override
  String get languageCountryLanguagesLabel => 'देश के भाषासभ';

  @override
  String get languageContinueButton => 'आगाँ बढ़ू';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'आओर भारतीय भाषासभ';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'आओर भारतीय भाषासभ शीघ्र उपलब्ध हेत!';

  @override
  String get languageMoreCountriesDialogTitle => 'आओर देश';

  @override
  String get languageMoreCountriesDialogBody => 'आओर देश शीघ्र उपलब्ध हेत!';

  @override
  String get languageOkButton => 'ठीक छै';

  @override
  String get adminTabDashboard => 'डैशबोर्ड';

  @override
  String get adminTabUsers => 'यूजर्स';

  @override
  String get adminTabMessages => 'संदेश';

  @override
  String get adminTabPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminTabSamples => 'नमूना सभ';

  @override
  String get adminTabTools => 'उपकरण सभ';

  @override
  String get adminPanelTitle => 'एडमिन पैनल';

  @override
  String get adminNoAccessTitle => 'पहुँच नै छै';

  @override
  String get adminAccessRequiredBody => 'एडमिन पहुँच आवश्यक छै';

  @override
  String get adminStatTotalUsers => 'कुल प्रयोगकर्ता';

  @override
  String get adminStatActiveUsers => 'सक्रिय प्रयोगकर्ता';

  @override
  String get adminStatMessages => 'सन्देश';

  @override
  String get adminStatCryAnalyses => 'कान्दब विश्लेषण';

  @override
  String get adminStatPrompts => 'प्रॉम्प्ट सभ';

  @override
  String get adminStatCrySamples => 'कान्दबक नमूना सभ';

  @override
  String get adminDashboardHeading => 'एडमिन डैशबोर्ड';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby प्लेटफ़ॉर्म सिंहावलोकन';

  @override
  String get adminPlatformStatsHeading => 'प्लेटफ़ॉर्म आँकड़ा';

  @override
  String get adminSearchUsersHint => 'प्रयोगकर्ता खोजू…';

  @override
  String get adminFilterAll => 'सब';

  @override
  String get adminFilterAdmins => 'एडमिन सभ';

  @override
  String get adminFilterUsers => 'प्रयोगकर्ता सभ';

  @override
  String get adminFilterBanned => 'प्रतिबंधित';

  @override
  String get adminNoUsersFound => 'कोनो प्रयोगकर्ता नै भेटल';

  @override
  String adminErrorWithMessage(String message) {
    return 'त्रुटि: $message';
  }

  @override
  String get adminDeleteUserTitle => 'प्रयोगकर्ता मेटाउ';

  @override
  String adminDeleteUserBody(String name) {
    return '$name केँ मेटाउ? ई क्रिया वापस नै कएल जा सकैछ।';
  }

  @override
  String get adminCancelButton => 'रद्द करू';

  @override
  String get adminDeleteButton => 'मेटाउ';

  @override
  String get adminUnknownLabel => 'अज्ञात';

  @override
  String get adminBadgeAdmin => 'प्रशासन';

  @override
  String get adminBadgeBanned => 'प्रतिबंधित';

  @override
  String get adminMakeAdminAction => 'प्रशासन बनाउ';

  @override
  String get adminRemoveAdminAction => 'प्रशासन हटाउ';

  @override
  String get adminUnbanUserAction => 'प्रतिबंध हटाउ';

  @override
  String get adminBanUserAction => 'प्रतिबंधित करू';

  @override
  String adminSelectedCount(int count) {
    return '$count चयन कएल गेल';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count संदेश';
  }

  @override
  String get adminSelectAction => 'चयन करू';

  @override
  String get adminNoMessages => 'कोनो संदेश नहि';

  @override
  String get adminDeleteMessageTitle => 'संदेश मेटाउ';

  @override
  String get adminDeleteMessageBody =>
      'की ई संदेश मेटाबै चाहै छियै? ई क्रिया फेर सँ नहि कएल जा सकै छै।';

  @override
  String get adminDeleteMessagesTitle => 'संदेशसभ मेटाउ';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count संदेश मेटाउ?';
  }

  @override
  String get adminBadgeAi => 'एआई';

  @override
  String get adminBadgeUser => 'प्रयोक्ता';

  @override
  String adminPromptsCount(int count) {
    return '$count प्रम्प्ट';
  }

  @override
  String get adminNewButton => 'नवीन';

  @override
  String get adminNoPrompts => 'कोनो प्रम्प्ट नहि';

  @override
  String get adminEditPromptTitle => 'प्रम्प्ट संपादित करू';

  @override
  String get adminNewPromptTitle => 'नवीन प्रम्प्ट';

  @override
  String get adminNameFieldLabel => 'नाम';

  @override
  String get adminContentFieldLabel => 'सामग्री';

  @override
  String get adminSaveButton => 'सुरक्षित करू';

  @override
  String get adminDeletePromptTitle => 'प्रॉम्प्ट मेटाउ';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" मेटाउ?';
  }

  @override
  String get adminThisPromptFallback => 'ई प्रॉम्प्ट';

  @override
  String get adminUntitledLabel => 'शीर्षकहीन';

  @override
  String get adminBadgeActive => 'सक्रिय';

  @override
  String adminSamplesCount(int count) {
    return '$count नमूना';
  }

  @override
  String get adminNoCrySamples => 'कान्बाक कोनो नमूना नहिसँ';

  @override
  String get adminEditSampleTitle => 'नमूना संपादित करू';

  @override
  String get adminNewCrySampleTitle => 'नवा कान्बाक नमूना';

  @override
  String get adminLabelFieldHint => 'लेबल् (जहिना - भूख)';

  @override
  String get adminAudioUrlFieldLabel => 'ऑडियो यू.आर.एल.';

  @override
  String get adminNotesFieldLabel => 'नोट्स';

  @override
  String get adminDeleteSampleTitle => 'नमूना मेटाउ';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" मेटाउ?';
  }

  @override
  String get adminThisSampleFallback => 'ई नमूना';

  @override
  String get adminToggleToolVisibilityBody =>
      'सबहि उपयोगकर्ता लेल टूलक दृश्यता टॉगल करू';

  @override
  String get adminHiddenToolsSaved => 'लुकएल टूलसभ सुरक्षित भेल';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'लुकएल टूल सुरक्षित करए में असफल: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'कान्बाक विश्लेषक';

  @override
  String get adminDefaultToolSleepTracker => 'निद्रा ट्रॅकर';

  @override
  String get adminDefaultToolDailyTracker => 'दैनिक ट्रॅकर';

  @override
  String get adminDefaultToolVaccination => 'टीकाकरण';

  @override
  String get adminDefaultToolReminders => 'यादगारसभ';

  @override
  String get adminDefaultToolMemories => 'स्मृतियाँ';

  @override
  String get adminDefaultToolCommunity => 'समुदाय';

  @override
  String get adminDefaultToolSoothingSounds => 'शान्त कएनिहार ध्वनि';

  @override
  String get adminDefaultToolTipsAdvice => 'सुझाव आ सलाह';

  @override
  String get adminDefaultToolWaterTracker => 'पानीक ट्रॅकर';

  @override
  String get notificationsScreenTitle => 'अधिसूचनासभ';

  @override
  String get notificationsTimeJustNow => 'एखनहि';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes मिन्ट पहिने';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours घण्टा पहिने';
  }

  @override
  String get notificationsTimeYesterday => 'काल्हि';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days दिन पहिने';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks सप्ताह पहिने';
  }

  @override
  String get notificationsEmptyTitle => 'कोनो अधिसूचना नै अछि';

  @override
  String get notificationsEmptyBody =>
      'अहाँ सब किछु देख चुकल छी! हमर सब याद दिलाबय वाला, माइलस्टोन आ उपयोगी सुझाव पर जानकारी दैत रहब।';

  @override
  String get notificationsSetReminderButton => 'रिमाइन्डर सेट करू';

  @override
  String get notificationsErrorTitle => 'अधिसूचना लोड नै भेल';

  @override
  String get notificationsErrorBody =>
      'अपन इन्टरनेट कनेक्सन जाँचू आ फेर सँ कोशिश करू।';

  @override
  String get notificationsTryAgainButton => 'फेर सँ कोशिश करू';

  @override
  String get communityScreenTitle => 'समुदाय';

  @override
  String get communityCategoryZeroToThreeMonths => '०-३ महिना';

  @override
  String get communityCategoryThreeToSixMonths => '३-६ महिना';

  @override
  String get communityCategorySixToTwelveMonths => '६-१२ महिना';

  @override
  String get communityCategorySleep => 'निन्द';

  @override
  String get communityLoadError => 'समुदाय लोड नै भेल';

  @override
  String get communityComposerHint => 'किछु लिखू...';

  @override
  String get communityPostFailed => 'पोस्ट नै भेल — फेर सँ कोशिश करू';

  @override
  String get communityHideReplies => 'जवाफ लुकाउ';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टा आैर उत्तर देखू',
      one: '1 टा आैर उत्तर देखू',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'अभिभावक';

  @override
  String get communityMenuDelete => 'पोस्ट हटाउ';

  @override
  String get communityMenuReport => 'पोस्टक रिपोर्ट करू';

  @override
  String get communityMenuBlock => 'एहि उपयोगकर्ताकेँ ब्लॉक करू';

  @override
  String get communityDeleteConfirmTitle => 'की ई पोस्ट हटाबी?';

  @override
  String get communityReportedToast =>
      'रिपोर्ट करबाक लेल धन्यवाद। हम सभ एहि पोस्टक समीक्षा करब।';

  @override
  String get communityBlockedToast =>
      'आब अहाँकेँ एहि उपयोगकर्ताक पोस्ट नहि देखाएत।';

  @override
  String get communityRulesTitle => 'समुदायक नियम';

  @override
  String get communityRulesBody =>
      'ई माता-पिताक लेल एकटा स्नेहपूर्ण आ सहयोगी स्थान अछि। पोस्ट कऽ कऽ अहाँ सहमत होइत छी जे अपमानजनक, घृणापूर्ण, अश्लील वा परेशान करयवला सामग्री वा स्पैम साझा नहि करब। एहि नियमकेँ तोड़यवला पोस्ट हटा देल जाइत अछि, आ नियम तोड़यवला केओ केँ अहाँ रिपोर्ट वा ब्लॉक कऽ सकैत छी।';

  @override
  String get communityRulesAgree => 'हम सहमत छी';

  @override
  String get communityPostRejected =>
      'अहाँक पोस्टमे एहन भाषा अछि जकर एतय अनुमति नहि अछि। कृपया एकरा बदलि कऽ फेर प्रयास करू।';

  @override
  String get communityRetryButton => 'फेर प्रयास करू';

  @override
  String get communityEmptyState =>
      'एतय एखन धरि कोनो पोस्ट नहि अछि। सभसँ पहिने नमस्कार कहू!';

  @override
  String get searchScreenHint => 'टूल, टिप्स, स्क्रीन खोजू...';

  @override
  String get searchEmptyStateTitle => 'अहाँ की खोजि रहल छी?';

  @override
  String get searchEmptyStateSubtitle =>
      'टूल, स्क्रीन आैर मददगार टिप्स सभ एकहि ठाउँ पर खोजू।';

  @override
  String get searchSuggestionSleep => 'सुतल';

  @override
  String get searchSuggestionFeed => 'खिआबब';

  @override
  String get searchSuggestionCry => 'रौएब';

  @override
  String get searchSuggestionVaccine => 'टीका';

  @override
  String get searchSuggestionSounds => 'आवाज';

  @override
  String get searchSuggestionTips => 'टिप्स';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" क लेल कोनो परिणाम नहि भेटल';
  }

  @override
  String get searchNoResultsHint => 'दोसर कीवर्ड कोशिश करू वा सबटा टूल देखू।';

  @override
  String get searchBrowseAllToolsButton => 'सबटा टूल देखू';

  @override
  String get searchItemCryAnalyzerTitle => 'रौएब क कारण एनालाइजर';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'पत्ता लगाबू जे अहाँक बच्चा केकरा लेल रौआ रहल छै';

  @override
  String get searchItemSleepTrackerTitle => 'सुतलक ट्रैकर';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'हर एक सुतलक समय क लॉग आैर निगरानी करू';

  @override
  String get searchItemSleepAnalysisTitle => 'सुतलक विश्लेषण';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'अहाँक सुतलक डेटा सँ चार्ट आैर जानकारी';

  @override
  String get searchItemSleepPredictionTitle => 'सुतलक भविष्यवाणी';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI द्वारा अगला सुतलक समय क भविष्यवाणी';

  @override
  String get searchItemFeedTrackerTitle => 'खिआबब ट्रैकर';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'दूध क बोतल, ठोस भोजन आैर पानी क ट्रैक करू';

  @override
  String get searchItemBreastfeedingTitle => 'स्तनपान';

  @override
  String get searchItemBreastfeedingSubtitle => 'स्तनपान क समय आैर लॉग राखू';

  @override
  String get searchItemWaterTrackerTitle => 'पानी ट्रैकर';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'अपन दैनिक पानी आ हाइड्रेशनक निगरानी करू';

  @override
  String get searchItemVaccinationTitle => 'टीकाकरण';

  @override
  String get searchItemVaccinationSubtitle => 'टीकाकरणक तालिका आ ट्रैकिंग';

  @override
  String get searchItemDietChartTitle => 'आहार चार्ट';

  @override
  String get searchItemDietChartSubtitle => 'उम्र के अनुसार भोजन कऽ शुरुआत';

  @override
  String get searchItemMemoriesTitle => 'स्मृति';

  @override
  String get searchItemMemoriesSubtitle => 'माइलस्टोन आ प्यारो क्षण सब कैद करू';

  @override
  String get searchItemSoundsTitle => 'आवाज';

  @override
  String get searchItemSoundsSubtitle => 'बच्चा लेल सफेद शोर आ लोरी';

  @override
  String get searchItemTipsHelpTitle => 'सुझाव आ मदद';

  @override
  String get searchItemTipsHelpSubtitle =>
      'उम्र के हिसाब सँ वैज्ञानिक पेरेंटिंग टिप्स';

  @override
  String get searchItemMythBustersTitle => 'भ्रम निवारण';

  @override
  String get searchItemMythBustersSubtitle =>
      'बच्चाक देखरेख सँ जुड़ल आम भ्रम दूर करू';

  @override
  String get searchItemHelpfulVideosTitle => 'काजक भिडियो';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'खाना, सुतल आ अन्य विषय पर चुनिंदा भिडियो';

  @override
  String get searchItemReassuranceTitle => 'आश्वासन';

  @override
  String get searchItemReassuranceSubtitle =>
      'पहिल बेर माता-पिता बनल लोक लेल नम्र यादृच्छिक';

  @override
  String get searchItemCommunityTitle => 'समुदाय';

  @override
  String get searchItemCommunitySubtitle =>
      'दूक माता-पिता सँ जुड़ू आ अपन अनुभव साझा करू';

  @override
  String get searchItemRemindersTitle => 'अनुस्मारक';

  @override
  String get searchItemRemindersSubtitle =>
      'खाना आ दवा लेल कस्टम अलर्ट सेट करू';

  @override
  String get searchItemHealthRecordsTitle => 'स्वास्थ्य रेकॉर्ड';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'अपन बच्चा लेल एन्क्रिप्टेड इलेक्ट्रॉनिक स्वास्थ्य रेकॉर्ड';

  @override
  String get searchItemMilestonesTitle => 'माइलस्टोन्स';

  @override
  String get searchItemMilestonesSubtitle =>
      'प्रत्येक छोट-छोट कदमक जश्न मनाउ (पहिले मुस्कान, बैसय, घूरय…)';

  @override
  String get searchItemProfileTitle => 'प्रोफाइल';

  @override
  String get searchItemProfileSubtitle => 'अपन खाताक सेटिंग्स देखू आ अपडेट करू';

  @override
  String get searchItemNotificationsTitle => 'सूचनासभ';

  @override
  String get searchItemNotificationsSubtitle => 'अपन सब हालुक एप सूचनासभ देखू';

  @override
  String get ehrCategoryAll => 'सब';

  @override
  String get ehrCategoryDoctorVisit => 'डाक्टरक भेट';

  @override
  String get ehrCategoryPrescription => 'प्रिस्क्रिप्शन';

  @override
  String get ehrCategoryAllergy => 'एर्जी';

  @override
  String get ehrCategoryLabResults => 'ल्याब परिणाम';

  @override
  String get ehrScreenTitle => 'स्वास्थ्य रेकर्ड';

  @override
  String get ehrScreenSubtitle =>
      'अपन स्वास्थ्य जानकारीक प्रबंधन करू आ सुरक्षित रूप सँ पहुँच प्राप्त करू';

  @override
  String get ehrAddButton => 'जोड़ू';

  @override
  String get ehrDataProtectedBanner => 'अँकर डेटा सुरक्षित आ एन्क्रिप्टेड अछि';

  @override
  String get ehrPrivacyFooterTitle => 'अँकर गोपनीयता, हमर पहिल प्राथमिकता';

  @override
  String get ehrPrivacyFooterBody =>
      'अहाँक स्वास्थ्य जानकारीकेँ निजी आ सुरक्षित राखय लेल हमरासब उद्योग-मानक एन्क्रिप्शनक उपयोग करै छी।';

  @override
  String get ehrDeleteRecordTitle => 'रेकर्ड मेटाउ?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" हटाउल जाय? ई क्रिया फेर सँ नहि बदलि सकल जायत।';
  }

  @override
  String get ehrDeleteButton => 'मेटाउ';

  @override
  String get ehrAttachmentFallback => 'संलग्नक';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'कोनो मिलैत-जुलैत रेकर्ड नहि अछि';

  @override
  String get ehrNoRecordsYetTitle => 'धरि कोनो स्वास्थ्य रेकर्ड नहि अछि';

  @override
  String get ehrTryDifferentFilterBody =>
      'कोनो दोसर श्रेणी फिल्टर चयन कऽ केँ देखू।';

  @override
  String get ehrEmptyStateBody =>
      'डाक्टरक भेट, प्रिस्क्रिप्शन, एर्जी, आ ल्याब परिणाम जोड़ू ताकि अगला अपॉइंटमेंटक समय ओहिपर आसानी सँ ध्यान रहए।';

  @override
  String get ehrAddFirstRecordButton => 'अपन पहिल रेकर्ड जोड़ू';

  @override
  String get ehrGalleryPermissionError =>
      'गैलरी नै खोलि सकल — फोटोक अनुमति जाँचू';

  @override
  String get ehrFileTooLargeError => 'फाइल बहुत बड़ छै — अधिकतम 5 MB';

  @override
  String get ehrPickDocumentError => 'कोनो कागजात नै चुन सकल';

  @override
  String get ehrTitleRequiredError => 'कृपा क\' शीर्षक जोड़ू';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category लेल कोनो कागजात वा फोटो संलग्न करू';
  }

  @override
  String get ehrNewRecordTitle => 'नया स्वास्थ्य रेकर्ड';

  @override
  String get ehrEditRecordTitle => 'रेकर्ड संपादित करू';

  @override
  String get ehrTitleFieldLabel => 'शीर्षक';

  @override
  String get ehrTitleFieldHint => 'जेना बाल रोग जाँच';

  @override
  String get ehrCategoryFieldLabel => 'श्रेणी';

  @override
  String get ehrDateFieldLabel => 'तारीख';

  @override
  String get ehrDetailsFieldLabel => 'विवरण';

  @override
  String get ehrDetailsFieldHint => 'नोट्स, खुराक, डाक्टरक नाम, आदि।';

  @override
  String get ehrAttachmentRequiredLabel => 'संलग्नक (आवश्यक)';

  @override
  String get ehrAttachmentOptionalLabel => 'संलग्नक (वैकल्पिक)';

  @override
  String get ehrAttachedFileFallback => 'संलग्न फाइल';

  @override
  String get ehrPhotoButton => 'फोटो';

  @override
  String get ehrDocumentButton => 'कागजात';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'कान्दब रेकर्ड करू आ सेकण्ड्स में एआई-संचालित जानकारी प्राप्त करू।';

  @override
  String get cryAnalyzerConsentTitle => 'एआई-संचालित कान्दब विश्लेषण';

  @override
  String get cryAnalyzerConsentBody =>
      'हम एकटा छोट अडियो क्लिप रेकर्ड करै छियै आ एकरा हमर सुरक्षित सर्वर पर भेजै छियै, जे कान्दबक विश्लेषण करय लेल OpenAI क उपयोग करै छै।\n\n• अडियोक प्रोसेसिंग मेमोरी में होइ छै आ कखनू सेभ नै कएल जाइ छै\n• केवल परिणाम (जेना \"भुखड़\") अहाँक इतिहास में रहै छै\n• अहाँ कखनूरो इतिहासक प्रविष्टि मेटा सकै छियै';

  @override
  String get cryAnalyzerConsentCancelButton => 'रद्द करू';

  @override
  String get cryAnalyzerConsentContinueButton => 'आगाँ बढ़ू';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'फीड दर्ज भेल ✓';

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
      'दूध पियाउ — माइक दूध वा बोतल, जे अहाँक शिशु सामान्यतः लैत अछि।';

  @override
  String get cryStepsHungry2 =>
      'भूखक संकेत देखू, जेना मुँहसँ खोजब वा हाथ चूसब।';

  @override
  String get cryStepsHungry3 => 'दूध पियबैत बीचमे आ बादमे शिशुकेँ डकार दिआउ।';

  @override
  String get cryStepsSleepy1 => 'इजोत मद्धिम करू आ कोठली शांत राखू।';

  @override
  String get cryStepsSleepy2 => 'शिशुकेँ लग पकड़ि धीरे-धीरे झुलाउ।';

  @override
  String get cryStepsSleepy3 =>
      'शिशु उनीन्द मुदा जागल रहए तखने पीठक बले सुताउ।';

  @override
  String get cryStepsPain1 => 'डायपर देखू आ भीजल वा गंदा हो तँ बदलू।';

  @override
  String get cryStepsPain2 =>
      'डकार लेल शिशुकेँ सोझ पकड़ू, वा पेट पर धीरेसँ हाथ फेरू।';

  @override
  String get cryStepsPain3 =>
      'ध्यान राखू जे बेसी गर्मी वा ठंढ नहि लागय आ कपड़ा कसल नहि हो।';

  @override
  String get cryStepsAttention1 => 'शिशुकेँ उठा कऽ लग राखू।';

  @override
  String get cryStepsAttention2 => 'धीरेसँ बाजू वा गाउ आ प्रेमसँ आँखिमे देखू।';

  @override
  String get cryStepsAttention3 =>
      'आसपास भीड़ वा हल्ला हो तँ शांत कोठलीमे जाउ।';

  @override
  String get cryStepsUncertain1 => 'शिशुकेँ लग पकड़ि धीरेसँ चुप कराउ।';

  @override
  String get cryStepsUncertain2 => 'मूल बात जाँचू: डायपर, पछिला दूध आ तापमान।';

  @override
  String get cryStepsUncertain3 =>
      'जँ कानब अहाँक शिशु लेल असामान्य लागय तँ बाल रोग विशेषज्ञकेँ फोन करू।';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'माइक्रोफोनक पहुँच बन्द छै। कान्दब रेकर्ड करय लेल सेटिंग्स में एकरा सक्षम करू।';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'माइक्रोफोनक अनुमति आवश्यक छ।';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'रेकर्डिङ सुरु नै भेल नै सकल। कृपा कऽ फेर सँ प्रयास करू।';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'ई बहुत छोट छल। कम सँ कम किछु सेकेण्डक रुवैनुक रेकर्ड करू।';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'हमर कान पर कोनो रुवै नै पड़ल — बच्चाक नगीच जाय कऽ फेर सँ प्रयास करू।';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'रुवैके जाँच करैत काल किछु गड़बड़ी भेल। कृपा कऽ फेर सँ प्रयास करू।';

  @override
  String get cryAnalyzerGenericError =>
      'किछु गड़बड़ी भेल। कृपा कऽ फेर सँ प्रयास करू।';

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
  String get cryAnalyzerAnalyzingEllipsis => 'जाँच भऽ रहल छै…';

  @override
  String get cryAnalyzerTapToRecord => 'रेकर्ड करबाक लेल टैप करू';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed सेकेण्ड / $max सेकेण्ड';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'अहाँक बच्चाकेँ अछि बेहतर ढंग सँ समझैत मदद करबाक लेल हमर सब हाजिर छी।';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'गोपनीय';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'अहाँक डेटा सुरक्षित आ महफूज़ रहैत छै';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'विश्वसनीय';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'अभिभावकद्वारा प्रयोग कएल गेल आ बहुत पसंद कएल गेल';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'आइयो $count विश्लेषण बाँकी छै';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'हालुक विश्लेषण';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% पक्का';
  }

  @override
  String get cryAnalyzerResultHmm => 'हम्म्…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'सबसँ निक अनुमान $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'बच्चा लागि रहल छै $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'रुवै साफ नै छल जेकर कारण पक्का नै कहल जा सकैछ — एकरा शुरुआत मानू आ अपन अंतःप्रेरणा पर भरोसा रखू।';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'ईयो भऽ सकैछ: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'इ रुवै लगातार भऽ रहल छै वा अहाँक बच्चाक लेल असामान्य लागी रहल छै तँ अपन अंतःप्रेरणा पर भरोसा राखू आ अपन बाल रोग विशेषज्ञ सँ संपर्क करू।';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'आब की करब';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Log the feed that follows';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'ट्रैकरमे निंद शुरू करू';

  @override
  String get cryAnalyzerFeedbackThanks => 'प्रतिक्रिया लेल धन्यवाद!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'की ई सही छल?';

  @override
  String get cryAnalyzerListenAgainButton => 'फेरु सुनू';

  @override
  String get cryAnalyzerDoneButton => 'भेल';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'ई मार्गदर्शन छै, कोनो चिकित्सा निदान नहि। · आजुक लेल $count बाँकी छै';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'ई मार्गदर्शन छै, कोनो चिकित्सा निदान नहि।';

  @override
  String get cryAnalyzerTryAgainButton => 'फेरु कोशिश करू';

  @override
  String get cryAnalyzerOpenSettingsButton => 'सेटिंग्स खोलू';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'अभी-अभी';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes मि. पहिने';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours घंटा पहिने';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days दिन पहिने';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'अन्तिम बेर पिआएल गेल:';

  @override
  String get memoriesScreenTitle => 'यादें';

  @override
  String get memoriesScreenSubtitle => 'Cherish every little moment ⭐';

  @override
  String get memoriesAddMemoryButton => 'याद जोड़ू';

  @override
  String get memoriesDeleteConfirmTitle => 'याद मेटाबू?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" हटाबू? ई फेरु वापस नहि आ सकैत छै।';
  }

  @override
  String get memoriesCancelButton => 'रद्द करू';

  @override
  String get memoriesDeleteButton => 'मेटाबू';

  @override
  String get memoriesDeletedToast => 'याद मेटा देल गेल';

  @override
  String get memoriesDeleteFailedToast => 'याद मेटाबय मे असफल';

  @override
  String get memoriesSavedToast => 'स्मृति सुन्दरता सँ सुरक्षित भेल!';

  @override
  String get memoriesSaveFailedToast =>
      'सुरक्षित नै भऽ सकल — अपना कनेक्सन जाँचू आ फेर सँ प्रयास करू';

  @override
  String get memoriesRetryButton => 'फेर सँ प्रयास करू';

  @override
  String get memoriesNoMemoriesYet =>
      'कोनो स्मृति अहिंसँ सुरक्षित नै भेल अछि। सुरू करबाक लेल नीचाँ टैप करू!';

  @override
  String get memoriesGalleryPermissionError =>
      'गेलरीज नै खोलि सकल — फोटोक अनुमति जाँचू';

  @override
  String get memoriesTakePhoto => 'फोटो लिअ';

  @override
  String get memoriesChooseFromGallery => 'गैलरीसँ चुनू';

  @override
  String get memoriesCameraError =>
      'कैमरा नहि खुजि सकल। अहाँ गैलरीसँ फोटो चुनि सकैत छी।';

  @override
  String get memoriesTitleRequiredError =>
      'कृपा कऽ एहि स्मृतिक लेल एकटा शीर्षक जोड़ू';

  @override
  String get memoriesAddNewMemoryTitle => 'नया स्मृति जोड़ू';

  @override
  String get memoriesTapToAddPhoto => 'फोटो जोड़बाक लेल टैप करू';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'फोटोसभ सुरक्षित रूप सँ अहाँक खाता मे राखल जाइत अछि आ केवल अहाँक देखाइत अछि। संवेदनशील जानकारी वाला फोटोसभ सँ बची।';

  @override
  String get memoriesTitleFieldLabel => 'शीर्षक *';

  @override
  String get memoriesTitleFieldHint => 'जेना, पहिल मुस्कान, पहिल पाँइख…';

  @override
  String get memoriesNoteFieldLabel => 'नोट (वैकल्पिक)';

  @override
  String get memoriesNoteFieldHint => 'एहि खास पलक वर्णन करू…';

  @override
  String get memoriesSaveMemoryButton => 'स्मृति सुरक्षित करू';

  @override
  String get memoriesEmptyTitle => 'अपन पहिल स्मृति जोड़ू';

  @override
  String get memoriesEmptyBody =>
      'फोटो वा भिडियो जोड़बाक लेल\nनीचाँ कऽ + बटन पर टैप करू।';

  @override
  String get memoriesFeaturePrivateTitle => 'निजी आ सुरक्षित';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'केवल अहाँ अपन स्मृति देख सकैत छी।';

  @override
  String get memoriesFeatureBackupTitle => 'स्वतः ब्याकअप';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'अहाँक स्मृति हमर सभ लग सुरक्षित अछि।';

  @override
  String get memoriesFeatureTimelineTitle => 'पलक टाइमलाइन';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'अपन बच्चाक दिन-प्रतिदिन बढ़ैत देखू।';

  @override
  String get memoriesSafeFooterTitle => 'अहाँक स्मृति सुरक्षित अछि';

  @override
  String get memoriesSafeFooterBody =>
      'हम अहाँक स्मृति कऽ निजी आ सुरक्षित रखैत छी।';

  @override
  String get userProfileUpdatedSuccess => 'प्रोफाइल सफलतापूर्वक अपडेट भेल!';

  @override
  String get userProfileEditTitle => 'प्रोफाइल संपादित करू';

  @override
  String get userProfileTapToChangePhoto => 'फोटो बदलय लेल टैप करू';

  @override
  String get userProfileDisplayNameLabel => 'प्रदर्शित नाम';

  @override
  String get userProfileYourNameHint => 'अहाँक नाम';

  @override
  String get userProfileEmailLabel => 'ईमेल';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'बदलाव सेव करू';

  @override
  String get userProfileEmptyNameError => 'प्रदर्शित नाम खाली नै रहि सकैछ';

  @override
  String get userProfileSaveFailedError =>
      'प्रोफाइल सेव करैत काल त्रुटि भेल। कृपया फेर सँ प्रयास करू।';

  @override
  String get profileSetUpBabyDetailsFirst => 'पहिले बच्चाक विवरण सेट करू';

  @override
  String get profilePhotoUpdated => 'फोटो अपडेट भेल';

  @override
  String get profilePhotoUpdateFailed => 'फोटो अपडेट नै भ सकल';

  @override
  String get profileMetricWeight => 'वजन';

  @override
  String get profileMetricHeight => 'लम्बाई';

  @override
  String get profileMetricHeadCircumference => 'टाउक गोलाई';

  @override
  String get profileWeightHint => 'उदा. 5.2';

  @override
  String get profileHeightHint => 'उदा. 62.0';

  @override
  String get profileHeadHint => 'उदा. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric अपडेट करू';
  }

  @override
  String get profileSignOutTitle => 'साइन आउट';

  @override
  String get profileSignOutConfirmBody => 'की अहाँ निश्चित छी?';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileWeightLabel => 'वजन';

  @override
  String get profileHeightLabel => 'लम्बाई';

  @override
  String get profileHeadCircLabel => 'टाउक गोलाई';

  @override
  String get profileEditBabyDetails => 'बच्चाक विवरण संपादित करू';

  @override
  String get profileEditBabyDetailsSubtitle => 'नाम, जन्म तिथि, मापन';

  @override
  String get profileNotifications => 'सूचनासभ';

  @override
  String get profileNotificationsSubtitle => 'चेतावनी आ ध्वनि';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileLanguageSubtitle => 'अंग्रेजी (US)';

  @override
  String get profileSettings => 'सेटिङ्ग्स';

  @override
  String get profileSettingsSubtitle => 'सामान्य प्राथमिकतासभ';

  @override
  String get addReminderScreenTitle => 'रिमाइन्डर जोड़ू';

  @override
  String get addReminderScreenSubtitle => 'अहाँ की जोड़ना चाहैत छी?';

  @override
  String get addReminderCategoryMedicineTitle => 'औषधि';

  @override
  String get addReminderCategoryMedicineSubtitle => 'औषधिकरिमाइन्डर सेट करू';

  @override
  String get addReminderCategoryFeedTitle => 'दूध/खाना';

  @override
  String get addReminderCategoryFeedSubtitle => 'खुवाबय लेल रिमाइन्डर सेट करू';

  @override
  String get addReminderCategorySleepTitle => 'सुती';

  @override
  String get addReminderCategorySleepSubtitle =>
      'सुते के समयक रिमाइन्डर सेट करू';

  @override
  String get addReminderCategoryDoctorTitle => 'डाक्टरक भेट';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'डाक्टरक भेट लेल रिमाइन्डर सेट करू';

  @override
  String get addReminderCategoryCustomTitle => 'कस्टम';

  @override
  String get addReminderCategoryCustomSubtitle => 'एकटा कस्टम रिमाइन्डर बनाउ';

  @override
  String get addReminderCategoryCustomDialogTitle => 'कस्टम रिमाइन्डर';

  @override
  String get addReminderDialogTitle => 'रिमाइन्डर जोड़ू';

  @override
  String get addReminderScheduleTitleLabel => 'सेड्युल शीर्षक';

  @override
  String get addReminderTitleRequiredError => 'शीर्षक आवश्यक छै';

  @override
  String get addReminderDateLabel => 'मिति';

  @override
  String get addReminderTimeLabel => 'समय';

  @override
  String get addReminderCustomNoteLabel => 'कस्टम नोट (वैकल्पिक)';

  @override
  String get addReminderCustomNoteHint => 'खानाक बाद दवा दीियै';

  @override
  String get addReminderRepeatLabel => 'दोहराउ';

  @override
  String get addReminderRepeatScheduleLabel => 'दोहरयबाक समय-सारणी';

  @override
  String get addReminderRepeatTypeLabel => 'दोहरयबाक प्रकार';

  @override
  String get addReminderRepeatNever => 'कहियो नहि';

  @override
  String get addReminderRepeatDaily => 'प्रतिदिन';

  @override
  String get addReminderRepeatWeekly => 'साप्ताहिक';

  @override
  String get addReminderRepeatMonthly => 'मासिक';

  @override
  String get addReminderSaveButton => 'रिमाइन्डर सेभ करू';

  @override
  String get addReminderPastTimeError =>
      'ओहि समय बीत चुकल अछि — कोनो भविष्यक समय चुनियै';

  @override
  String get addReminderSavedMessage => 'रिमाइन्डर सेभ भेल';

  @override
  String get addReminderSaveFailedError =>
      'रिमाइन्डर सेभ नहि भऽ सकल — अपना कनेक्सन जाँच करू आ फेर सँ प्रयास करू।';

  @override
  String get settingsScreenTitle => 'सेटिङ्ग्स';

  @override
  String get settingsAppBarSubtitle => 'लेआउट, प्राथमिकता आ खाता कन्फिगर करू।';

  @override
  String get settingsSectionAppearance => 'रूप-रङ्ग';

  @override
  String get settingsDarkModeLabel => 'डार्क मोड';

  @override
  String get settingsDarkModeSubtitle =>
      'कम प्रकाश मे आँखि पर पड़निहार दबाब कम करू।';

  @override
  String get settingsDarkModeOnToast => 'डार्क मोड अन अछि';

  @override
  String get settingsDarkModeOffToast => 'डार्क मोड बन्द अछि';

  @override
  String get settingsSectionLanguageRegion => 'भाषा आ क्षेत्र';

  @override
  String get settingsAppLanguageLabel => 'एप भाषा';

  @override
  String get settingsAppLanguageSubtitle =>
      'स्थानीयकरण आ क्षेत्रीय प्रारूप बदलू।';

  @override
  String get settingsSectionPreferences => 'प्राथमिकतासभ';

  @override
  String get settingsNotificationsLabel => 'सूचनासभ';

  @override
  String get settingsNotificationsSubtitle =>
      'माइलस्टोन आ कन्फिगरेशन अपडेट प्राप्त करू।';

  @override
  String get settingsMetricUnitsLabel => 'मेट्रिक एकक';

  @override
  String get settingsMetricUnitsSubtitle =>
      'संरचनात्मक ट्रैकिंग विवरण (किग्रा / सेमी) मेँ देखाउ।';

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
      'How we handle your baby\'s data.';

  @override
  String get settingsTermsOfUseLabel => 'उपयोग के शर्त';

  @override
  String get settingsTermsOfUseSubtitle => 'स्वीकार्य उपयोग समझौता।';

  @override
  String get settingsSectionDangerZone => 'खतरा क्षेत्र';

  @override
  String get settingsLogoutLabel => 'लॉग आउट';

  @override
  String get settingsLogoutSubtitle => 'ई डिवाइसे सँ लॉग आउट करू';

  @override
  String get settingsDeleteAccountLabel => 'खाता मेटाउ';

  @override
  String get settingsDeleteAccountSubtitle =>
      'खाता विवरण आ मिलैत-जुळैत लॉग स्थायी रूप सँ मेटाउ।';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url नहि खोलि सकल';
  }

  @override
  String get settingsLogoutDialogTitle => 'लॉग आउट';

  @override
  String get settingsLogoutDialogBody =>
      'की अहाँ निश्चित छी जे अहाँ लॉग आउट करए चाहै छी?';

  @override
  String get settingsLogoutButton => 'लॉग आउट';

  @override
  String get settingsCancelButton => 'रद्द करू';

  @override
  String get settingsDeleteAccountDialogTitle => 'खाता मेटाउ';

  @override
  String get settingsDeleteAccountDialogBody =>
      'एहि सँ अहाँक खाता आ अहाँक सबटा डेटा स्थायी रूप सँ मिटि जाएत। ई क्रिया फेर सँ नहि पलटूएल जा सकै छै।';

  @override
  String get settingsDeleteButton => 'मेटाउ';

  @override
  String get settingsDeleteAccountFailedError =>
      'खाता नहि मेटाएल जा सकल। अपना कनेक्शन के जाँच करू आ फेर सँ कोशिश करू।';

  @override
  String get settingsConfirmPasswordDialogTitle => 'अपना पासवर्ड के पुष्टि करू';

  @override
  String get settingsWrongPasswordError =>
      'पासवर्ड गलत छल। कृपया फेर सँ प्रयास करू।';

  @override
  String get settingsConfirmPasswordBody =>
      'आपन खाता सदाक लेल मेटाबैक लेल अपने खाताक पासवर्ड प्रविष्ट करू।';

  @override
  String get settingsPasswordFieldHint => 'पासवर्ड';

  @override
  String get settingsOptionsLabel => 'विकल्प';

  @override
  String get logsScreenTitle => 'लॉग्स';

  @override
  String get logsScreenSubtitle => 'अहाँक बच्चाक सबटा दैनिक लॉग्स';

  @override
  String get logsCalendarTab => 'कैलेंडर';

  @override
  String get logsWeeklyTab => 'साप्ताहिक';

  @override
  String get logsSummaryFeeding => 'खान-पान';

  @override
  String get logsSummaryMore => 'आर';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/दिन';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursघंटा $minutesमिनट/दिन';
  }

  @override
  String get logsDailyLogsHeading => 'दैनिक लॉग्स';

  @override
  String get logsSevenDaysLabel => '७ दिन';

  @override
  String get logsTodayBadge => 'आजुक दिन';

  @override
  String get logsAmLabel => 'पूर्वाह्न (AM)';

  @override
  String get logsPmLabel => 'अपराह्न (PM)';

  @override
  String get logsKindDiaperChange => 'डाइपर बदलाव';

  @override
  String get logsKindFeedingBottle => 'दूध (बॉटल)';

  @override
  String get logsKindSolidFood => 'ठोस भोजन';

  @override
  String get logsKindBreastfeedingLeft => 'स्तनपान (बायाँ)';

  @override
  String get logsKindBreastfeedingRight => 'स्तनपान (दायाँ)';

  @override
  String get logsEditFailedError => 'प्रविष्टि अपडेट नहि भेल। फेर प्रयास करू।';

  @override
  String get logsEditSavedMessage => 'समय अपडेट भेल';

  @override
  String get logsDeleteConfirmTitle => 'ई प्रविष्टि मेटाउ?';

  @override
  String get logsDeleteConfirmBody =>
      'ई लॉग सदा लेल मेट जाएत। ई घुरा नहि सकैत अछि।';

  @override
  String get logsDeleteConfirmAction => 'मेटाउ';

  @override
  String get logsDeleteFailedError => 'प्रविष्टि नहि मेटल। फेर प्रयास करू।';

  @override
  String get logsKindGrowth => 'बढ़ौतरी';

  @override
  String get logsKindGeneric => 'लॉग';

  @override
  String logsVolumeMl(num ml) {
    return '$ml मिली';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursघंटा $minutesमिनट';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesमिनट';
  }

  @override
  String get logsAddNewLogButton => 'नयाँ लॅग जोड़ू';

  @override
  String get logsEmptyStateForDay => 'एहि दिनक लेल कोनो लॅग नै अछि';

  @override
  String get sleepTrackerTitle => 'सुतीक ट्रॅकर';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'बच्चाक सुतीक प्रत्येक समयक\nट्रॅक आ निगरानी करू।';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'शुरू भेल $time पर';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'बचा रहल अछि...';

  @override
  String get sleepTrackerStopTracking => 'ट्रॅकिङ्ग बन्द करू';

  @override
  String get sleepTrackerStartLogging => 'सुतीक ट्रॅकिङ्ग शुरू करू';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'सुतीक दर्ज कएल गेल: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'सुतीक नहि बचायल जा सकल — अपन कनेक्सन जाँचू आ फेर सँ प्रयास करू।';

  @override
  String get sleepTrackerTotalTrackedToday => 'अहि दिन कुल ट्रॅक कएल गेल सुती';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count लॅग्स';
  }

  @override
  String get sleepTrackerTodaysHistory => 'आइ के सुतीक इतिहास';

  @override
  String get sleepTrackerNoEntriesToday =>
      'आइ कोनो सुतीक प्रविष्टि दर्ज नै कएल गेल अछि';

  @override
  String get sleepTrackerErrorLoadingData =>
      'डेटा सिंक पाइपलाइन लोड करै में त्रुटि';

  @override
  String get sleepAnalysisTitle => 'सुतीक विश्लेषण';

  @override
  String get sleepAnalysisSubtitle => 'अपन बच्चाक सुतीक बानीक ट्रॅक करू';

  @override
  String get sleepAnalysisEmptyTitle => 'अखन कोनो सुतीक डेटा नै अछि';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'अपन बानी देखब लेल एकटा झपकी (नॅप) जोडू';

  @override
  String get sleepAnalysisPerDayTitle => 'प्रतिदिन सुती';

  @override
  String get sleepAnalysisLast7Days => 'पाछिला ७ दिन';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'दैनिक विवरण';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'अपन सुतीक बानीक ट्रॅक करू';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'औसत/दिन';

  @override
  String get sleepAnalysisTotalNapsLabel => 'कुल झपकी';

  @override
  String get sleepAnalysisLongestLabel => 'सँ bisi';

  @override
  String get sleepAnalysisTodayLabel => 'अहिदिन';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टा झपकी',
      one: '1 टा झपकी',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'कोनो अनुस्मारक सिंक नै भेल';

  @override
  String get remindersSyncErrorBody =>
      'अहाँ अखनो अनुस्मारक जोड़ सकैत छी — बनाबय लेल + पर टैप करू।';

  @override
  String get remindersRetryButton => 'पुनः प्रयास करू';

  @override
  String get remindersAddReminderButton => 'अनुस्मारक जोड़ू';

  @override
  String get remindersNextReminderLabel => 'अगिला अनुस्मारक';

  @override
  String get remindersCouldNotMarkDone =>
      'पूरा भेल रूपेँ चिन्हित नै कएल जा सकल';

  @override
  String get remindersDoneButton => 'भेल';

  @override
  String get remindersTodaySectionTitle => 'अहिदिन';

  @override
  String get remindersEmptyStateTitle => 'अखन धरि कोनो अनुस्मारक नै';

  @override
  String get remindersEmptyStateBody =>
      'खान-पान, निद्रा, औषधि आ डाक्टरक भेट जोड़ू';

  @override
  String get remindersAddFirstReminderButton => 'अपन पहिल अनुस्मारक जोड़ू';

  @override
  String get remindersCouldNotUpdate => 'अनुस्मारक अपडेट नै कएल जा सकल';

  @override
  String get remindersUpcomingScheduleHeading => 'आगामी तालिका';

  @override
  String get remindersCompletedTasksHeading => 'पूरा कएल गेल कार्य';

  @override
  String get remindersDeleteDialogTitle => 'अनुस्मारक मेटाबू?';

  @override
  String get remindersDeleteButton => 'मेटाबू';

  @override
  String reminderTimeTodayAt(String time) {
    return 'अहिदिन • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'काल्हि • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'बच्चाक आहार चार्ट';

  @override
  String get dietChartAppBarSubtitle => 'प्रत्येक चरण लेल स्वस्थ भोजन';

  @override
  String get dietChartStage0To4Label => '0–4 महिना';

  @override
  String get dietChartStage0To4Title => 'केवल दूध';

  @override
  String get dietChartStage0To4Feed1 => 'माँग पर स्तनपान';

  @override
  String get dietChartStage0To4Feed2 => 'माँग पर फार्मूला दूध';

  @override
  String get dietChartStage0To4Feed3 => '२४ घंटा में ८ सँ १२ बेर दूध पियाउ';

  @override
  String get dietChartStage0To4Tip =>
      'नवजात शिशु के पेट बहुत छोट होइछ। बार-बार दूध पिये सँ ओकर विकास होइछ आ ओ संतुष्ट रहैछ।';

  @override
  String get dietChartStage4To6Label => '४-६ महिना';

  @override
  String get dietChartStage4To6Title =>
      'ठोस आहार खाए के\nतैयारी पर ध्यान दिअक्ल';

  @override
  String get dietChartStage4To6Feed1 =>
      'स्तनपान वा फार्मूला दूध मुख्य भोजन रहत';

  @override
  String get dietChartStage4To6Feed2 => 'अहाँ एगो-एगो चीज सँ शुरुआत क सकैत छी';

  @override
  String get dietChartStage4To6Feed3 =>
      'दिन में १ वा २ बेर बहुत कम मात्रा में दिअक्ल';

  @override
  String get dietChartStage4To6AvoidCereals => 'तैयारी सँ पहिने अनाज';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'गाइ के दूध';

  @override
  String get dietChartStage4To6Tip =>
      'लक्षण देखी: माड़ी पर नियंत्रण, सहारा ल क बइठब, आ भोजन में रुचि देखलाब।';

  @override
  String get dietChartStage6To8Label => '६-८ महिना';

  @override
  String get dietChartStage6To8Title => 'पहिल भोजन शुरू करू';

  @override
  String get dietChartStage6To8Feed1 => 'मैश कएल गेल फल आ साग-सब्जी';

  @override
  String get dietChartStage6To8Feed2 => 'आयरन सँ भरपूर भोजन जेना दाल वा अनाज';

  @override
  String get dietChartStage6To8Feed3 => 'स्तनपान वा फार्मूला दूध जारी राखू';

  @override
  String get dietChartStage6To8Tip =>
      'एक बेर में एगो भोजन दी आ दोसर भोजन देय सँ पहिने ३ दिन प्रतीक्षा करू।';

  @override
  String get dietChartStage8To12Label => '८-१२ महिना';

  @override
  String get dietChartStage8To12Title => 'हाथ सँ खाए वाला भोजन';

  @override
  String get dietChartStage8To12Feed1 => 'मुलायम भोजन जे बच्चा आसानी सँ धय सकए';

  @override
  String get dietChartStage8To12Feed2 => 'अंडा, दही, पनीर';

  @override
  String get dietChartStage8To12Feed3 => 'बिना मसला के परिवार वाला खाना';

  @override
  String get dietChartStage8To12Tip =>
      'बच्चा के अपने सँ खाए के प्रोत्साहन दी ताकि ओकर शारीरिक कौशल में सुधार होव।';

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
  String get dietChartAvoidWater => 'पाणी';

  @override
  String get dietChartAvoidJuice => 'जूस';

  @override
  String get dietChartAvoidSolids => 'ठोस आहार';

  @override
  String get dietChartAvoidHoney => 'मध';

  @override
  String get dietChartAvoidSalt => 'नुन';

  @override
  String get dietChartAvoidSugar => 'चिनी';

  @override
  String get dietChartAvoidWholeNuts => 'आखा ड्राईफ्रूट्स';

  @override
  String get dietChartAvoidPopcorn => 'पॉपकॉर्न';

  @override
  String get dietChartAvoidWholeGrapes => 'आखा अंगूर';

  @override
  String get dietChartAvoidHardFoods => 'कठोर खाना';

  @override
  String get dietChartMealPlannerTitle => 'खानाक योजना';

  @override
  String get dietChartMealPlannerSubtitle => 'खाना आर खुवाबैक योजना बनाउ';

  @override
  String get dietChartToggleDaily => 'दैनिक';

  @override
  String get dietChartToggleWeekly => 'साप्ताहिक';

  @override
  String get dietChartColumnTime => 'समय';

  @override
  String get dietChartColumnMeal => 'खाना';

  @override
  String get dietChartColumnFood => 'खानाक वस्तु';

  @override
  String get dietChartColumnQuantity => 'मात्रा';

  @override
  String get dietChartColumnAction => 'क्रिया';

  @override
  String get dietChartAddMealButton => 'खाना जोड़ू';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'सुबहुक नाश्ता';

  @override
  String get dietChartMealSnack => 'हलुका नाश्ता';

  @override
  String get dietChartMealLunch => 'दोपहरुक खाना';

  @override
  String get dietChartMealDinner => 'रातिुक खाना';

  @override
  String get dietChartFoodBananaPuree => 'केराक प्यूरी';

  @override
  String get dietChartFoodApplePuree => 'सेबक प्यूरी';

  @override
  String get dietChartFoodRiceCereal => 'चाउरक सिरियल';

  @override
  String get dietChartFoodPearPuree => 'नाशपातीक प्यूरी';

  @override
  String get dietChartFoodMashedVegetables => 'मैश कएल गेल तरकारी';

  @override
  String get dietChartQty2Tbsp => '२ चम्चा';

  @override
  String get dietChartQty3Tbsp => '३ चम्चा';

  @override
  String get dietChartAddMealTitle => 'खाना जोड़ू';

  @override
  String get dietChartEditMealTitle => 'खाना संपादित करू';

  @override
  String get dietChartTimeFieldLabel => 'समय (उदा. 09:00 पूर्वाह्न)';

  @override
  String get dietChartMealFieldLabel => 'खाना (उदा. नाश्ता)';

  @override
  String get dietChartFoodFieldLabel => 'खाना';

  @override
  String get dietChartQuantityFieldLabel => 'मात्रा';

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
      'रंगीन पट्टी WHO बाल विकास मानक (2006) क 15म सँ 85म पर्सेंटाइल देखबैत अछि — बेसी शिशु एहि भीतर अबैत छथि। ई ट्रैक करबाक साधन अछि, निदान नहि — अहाँक शिशुक विकास लेल अहाँक शिशु रोग विशेषज्ञ सभसँ नीक मार्गदर्शक छथि।';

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
  String get dietChartDefaultMealName => 'खाना';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'हटाओल गेल $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'पूर्ववत् करू';

  @override
  String get dietChartNowBadge => 'आब';

  @override
  String get dietChartWhatToFeedLabel => 'की खियाउब';

  @override
  String get dietChartAvoidLabel => 'बचिउ';

  @override
  String get dietChartUniqueBabyTitle => 'प्रत्येक बच्चा अनौठो होई छै';

  @override
  String get dietChartUniqueBabyBody =>
      'अपन बच्चाक इशाराक पालना करू आ अपन बालरोग विशेषज्ञ सँ सल्लाह लेउ।';

  @override
  String get soundsAppBarTitle => 'आवाज़ आ लोरी';

  @override
  String get soundsAppBarSubtitle => 'अपन बच्चाक शांत करू। धीरे-धीरे।';

  @override
  String get soundsTabAllSounds => 'सबहि आवाज़';

  @override
  String get soundsTabFavorites => 'पसंदीदा';

  @override
  String get soundsNoFavoritesYet => 'अखन धरि कोनो पसंदीदा नहि जोड़ल गेल अछि।';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name बजाएल नै सकल गेल';
  }

  @override
  String get soundsAmbientAudioLabel => 'परिवेशी ऑडियो';

  @override
  String get soundsSleepTimerLabel => 'नींदक टाइमर';

  @override
  String get soundsSleepChipOff => 'बन्द';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutesमि';
  }

  @override
  String get soundsStopButton => 'रुकू';

  @override
  String get soundNameAbcdSong => 'एबीसीडी गीत';

  @override
  String get soundNameBaaBaaBlackSheep => 'बा बा ब्लैक शीप';

  @override
  String get soundNameBingo => 'बिंगो';

  @override
  String get soundNameBrahmsLullaby => 'ब्रहम्स लोरी';

  @override
  String get soundNameCalmingRain => 'शान्त करनिहार वर्षा';

  @override
  String get soundNameHeadShoulders => 'हेड शोल्डर्स';

  @override
  String get soundNameHeartbeat => 'हृदय धड़कन';

  @override
  String get soundNameHeyDiddle => 'हे डिडल';

  @override
  String get soundNameHickoryDickory => 'हिकरी डिकरी';

  @override
  String get soundNameHumming => 'गुनगुनाहट';

  @override
  String get soundNameHushLittleBaby => 'हश लिटिल बेबी';

  @override
  String get soundNameIAmALittleTeapot => 'आई एम ए लिटिल टीपॉट';

  @override
  String get soundNameIfYoureHappy => 'इफ यूर हैप्पी';

  @override
  String get soundNameIncyWincySpider => 'इन्सी विन्सी स्पाइडर';

  @override
  String get soundNameLowPinkNoise => 'लो पिंक नोइज';

  @override
  String get soundNameLullaby => 'लोरी';

  @override
  String get soundNameMaryHadALittleLamb => 'मेरी हैड ए लिटिल लैम्ब';

  @override
  String get soundNameOldMacDonald => 'ओल्ड मैकडोनाल्ड';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'वन टू बकल माई शू';

  @override
  String get soundNamePatACake => 'पट-ए-केक';

  @override
  String get soundNamePeaceRelaxRain => 'शान्त आरामदेह वर्षा';

  @override
  String get soundNameRockABye => 'रक-ए-बाइ बेबी';

  @override
  String get soundNameRowRowRowYourBoat => 'रो रो रो योर बोत';

  @override
  String get soundNameSoftBrownNoise => 'कोमल ब्राउन शोर';

  @override
  String get soundNameSoftLullabySpanish => 'कोमल लोरी (स्पैनिश)';

  @override
  String get soundNameSoothingOceanWaves => 'शान्त समुद्रक लहरसभ';

  @override
  String get soundNameTheForestIsDreaming => 'जंगल सुतल अछि';

  @override
  String get soundNameTwinkleTwinkle => 'ट्विंकल ट्विंकल';

  @override
  String get soundNameWheelsOnTheBus => 'व्हील्स ऑन द बस';

  @override
  String get soundNameWhiteNoise => 'सेंत शोर';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'रेकर्ड करब लेल बहुत छोट — निंद हटा देल गेल';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'निंद रेकर्ड भेल · $minutes मि.';
  }

  @override
  String get sleepPredictionPm => 'अपराह्न';

  @override
  String get sleepPredictionAm => 'पूर्वाहन';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time पर शुरू भेल';
  }

  @override
  String get sleepPredictionWindowPassed => 'समय निकल गेल — आब सुताउ';

  @override
  String get sleepPredictionSleepingNowLabel => 'आब सुतल अछि';

  @override
  String get sleepPredictionBedtimeLabel => 'सुतेलाक समय';

  @override
  String get sleepPredictionNextNapLabel => 'अगिला झपकी';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes मि.';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes मिनेट में';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'सबसँ निक समय: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'निंदक तालिका';

  @override
  String get sleepPredictionLearningEllipsis => 'सिखनिहार…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence विश्वास';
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
      'Guidance, not medical advice. Every baby is different — follow your baby\'s cues, and talk to your pediatrician about sleep concerns.';

  @override
  String get sleepConfidenceHighBadge => 'High confidence';

  @override
  String get sleepConfidenceMediumBadge => 'Medium confidence';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Next nap window: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Bedtime window: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Nap window soon 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Bedtime window soon 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Baby\'s sleep window opens around $time — start winding down.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'सुतल ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window मिनट जगल अवधि (व्यक्तिगत)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window मिनट जगल अवधि';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'पछिला बेर जगल';

  @override
  String get sleepPredictionCompletedLabel => 'पूरा भेल';

  @override
  String get sleepPredictionBedtimeTileTitle => 'सुते के समय';

  @override
  String get sleepPredictionNextNapTileTitle => 'अगिला झपकी';

  @override
  String get sleepPredictionNowLabel => 'एखन';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes मिनट में';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'अगिला झपकी';

  @override
  String get sleepPredictionEstimatedLabel => 'अनुमानित';

  @override
  String get sleepPredictionAgeNormsTip =>
      'एखन उमर के मानक पर आधारित — ३-५ दिन धरि झपकी दर्ज करू आ ई भविष्यवाणी अहाँक बच्चा के लेल व्यक्तिगत होइत छै।';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'इकरा मौसम के पूर्वानुमान नियर बूझू — बच्चा के सुस्ती के संकेत जेना आँखि मलयब, जम्हाई लेब, पर ध्यान दिअ।';

  @override
  String get sleepPredictionAwakeTimeTitle => 'जगल समय';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'सुतल छै — जगल समय टिमर रोकल गेल छै';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$window मिनट में सँ $elapsed मिनट';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'बच्चा सुतल छै — जाहिबे ओ जागत, नीचाँ \'रोकू\' पर टिपू';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'जगल समय ट्रैक करै लेल सुतल समय दर्ज करू';

  @override
  String get sleepPredictionStatusOvertired =>
      'समय निकल गेल छै — बच्चा बेसी थाकल भ सकै छै';

  @override
  String get sleepPredictionStatusSleepySoon => 'बच्चा जल्दिये सुस्त भ सकै छै';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'बच्चा आरम सँ जगल होबाक चाही';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'आइ के समयरेखा';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'आइ कोनो सुतल समय दर्ज नहि भेल छै — अपन समयरेखा बनाबै लेल झपकी शुरू करू।';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'झपकी $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'जागल';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'अगिला झपकी (अनुमानित)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'हाइछी लेबए, आँखि मलिबए आ चिड़चिड़ापन पर ध्यान दिअँ — असली संकेत बच्चा छी, घड़ी नहि।';

  @override
  String get sleepPredictionLogMoreNapsTip => 'सटीकता बढ़ाबए लेल अउर झपकी जोडू';

  @override
  String get sleepPredictionLogASleepButton => 'निद्रा जोडू';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return '${minutes}m सुतल अछि — रोकि क\' जोड़े लेल टैप करू';
  }

  @override
  String get sleepPredictionStartSleepNow => 'एखन सुतेब शुरू करू';

  @override
  String get sleepPredictionSomethingWentWrong => 'किछु गड़बड़ भेल';

  @override
  String get bfScreenTitle => 'स्तनपान';

  @override
  String get bfSessionInProgress => 'सत्र चालू अछि...';

  @override
  String get bfTrackNursingSessions => 'स्तनपान सत्र के ट्रैक करू।';

  @override
  String get bfLogAndStopButton => 'सेव करू आ रोकू';

  @override
  String get bfStartSessionButton => 'सत्र शुरू करू';

  @override
  String get bfSelectSideLabel => 'पट्टा चुनू';

  @override
  String get bfSideLeft => 'बायाँ';

  @override
  String get bfSideRight => 'दायाँ';

  @override
  String get bfSideBoth => 'दुनू';

  @override
  String get bfAddNotesHint => 'नोट्स जोडू...';

  @override
  String get bfTodaysSessionsHeading => 'आइ के सत्र';

  @override
  String bfSideLabel(String side) {
    return '$side पाटी';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get bfErrorLoading => 'लोड करै में त्रुटि';

  @override
  String get bfSaveError =>
      'सेव नहि भेल — अपना कनेक्शन के जाँच करू आ फेर कोशिश करू।';

  @override
  String get mythBustersTitle => 'मिथक तोड़ने वाला';

  @override
  String get mythBustersSubtitle => 'सच्चाई जानबए लेल कोनो मिथक पर टैप करू।';

  @override
  String get mythBustersMythBadge => 'मिथक';

  @override
  String get mythBustersFactBadge => 'तथ्य';

  @override
  String get mythCategoryFeeding => 'पोषण';

  @override
  String get mythCategoryCrying => 'रुदन';

  @override
  String get mythCategorySleep => 'निद्रा';

  @override
  String get mythCategoryHealth => 'स्वास्थ्य';

  @override
  String get mythCategoryDevelopment => 'विकास';

  @override
  String get mythBuster1Myth =>
      'पेट के दर्द को कम करने के लिए या स्वाद के वास्ते बच्चों को शहद देना चाहिए।';

  @override
  String get mythBuster1Fact =>
      '12 महीने से कम उम्र के बच्चों को कभी भी शहद नहीं देना चाहिए। इसमें क्लोस्ट्रीडियम बोटुलिनम के बीजाणु हो सकते हैं जो शिशु बोटुलिज़्म का कारण बनते हैं — जो एक जानलेवा पक्षाघात संबंधी बीमारी है। बच्चे की आंत वयस्कों की तरह बीजाणुओं के पनपने को नहीं रोक सकती है।';

  @override
  String get mythBuster2Myth =>
      'विशेषकर गर्म मौसम में, पानी पिलाने से बच्चे में पानी की कमी नहीं होती है।';

  @override
  String get mythBuster2Fact =>
      '6 महीने से छोटे बच्चों को स्तन के दूध या फॉर्मूला से पूरी नमी मिलती है, जिसमें 87-88% पानी होता है। अतिरिक्त पानी देने से खून में सोडियम की मात्रा कम हो जाती है (हाइपोनेट्रेमिया) और दौरे पड़ सकते हैं। इससे दूध का सेवन और आपूर्ति भी कम हो जाती है।';

  @override
  String get mythBuster3Myth =>
      'फॉर्मूला पीने वाले बच्चे स्तनपान करने वाले बच्चों की तुलना में अधिक समय तक और बेहतर सोते हैं।';

  @override
  String get mythBuster3Fact =>
      'अध्ययनों से पता चलता है कि फॉर्मूला पीने वाले बच्चे शुरुआती दौर में थोड़ी देर अधिक सो सकते हैं, लेकिन इसका मतलब यह नहीं है कि वे कुल मिलाकर बेहतर सोते हैं। स्तनपान करने वाले बच्चे अधिक बार जागते हैं क्योंकि स्तन का दूध जल्दी पचता है — यह जैविक रूप से सामान्य और सुरक्षित है।';

  @override
  String get mythBuster4Myth =>
      'अपने बच्चे को जन्म से ही रोने देना उसे आत्मनिर्भरता सिखाता है।';

  @override
  String get mythBuster4Fact =>
      'नवजात शिशु 4-6 महीने की उम्र से पहले खुद को शांत करने में न्यूरोलॉजिकल रूप से असमर्थ होते हैं। शिशु के रोने पर तुरंत प्रतिक्रिया देने से एक मजबूत लगाव और भावनात्मक नियंत्रण बनता है। अनुसंधान से पता चलता है कि बचपन में उत्तरदायी पालन-पोषण से बच्चे पर निर्भर नहीं बनते हैं।';

  @override
  String get mythBuster5Myth => 'यदि आपका बच्चा रो रहा है, तो वह भूखा होगा।';

  @override
  String get mythBuster5Fact =>
      'भूख सिर्फ एक कारण है जिससे बच्चे रोते हैं। अन्य कारणों में अत्यधिक थकान, अत्यधिक उत्तेजना, गैस फंसना, तापमान की असुविधा, गीला डायपर, संपर्क की आवश्यकता या दर्द शामिल हैं। हर बार दूध पिलाने से पहले दूध पिलाने की चेकलिस्ट का उपयोग करने से ओवरफीडिंग से बचा जा सकता है।';

  @override
  String get mythBuster6Myth =>
      'बच्चों को 3 महीने की उम्र तक पूरी रात सोना चाहिए।';

  @override
  String get mythBuster6Fact =>
      'शिशुओं के लिए पहले वर्ष और उसके बाद भी रात में जागना जैविक रूप से सामान्य है। बार-बार जागना स्तनपान में सहायता करता है, माता-पिता को बच्चे की देखभाल करने की अनुमति देता है, और शायद एसआईडीएस (SIDS) से सुरक्षा भी प्रदान करता है। \"पूरी रात सोना\" सांस्कृतिक रूप से परिभाषित है, न कि कोई विकासात्मक मील का पत्थर।';

  @override
  String get mythBuster7Myth =>
      'सोने से पहले गर्म पानी से नहलाने से आपका बच्चा हमेशा सो जाएगा।';

  @override
  String get mythBuster7Fact =>
      'नहलाने से शरीर के तापमान में पहले वृद्धि होती है और फिर तेजी से गिरावट आती है जो कुछ बच्चों में नींद को बढ़ावा देती है लेकिन दूसरों को उत्तेजित कर सकती है। अपने बच्चे का निरीक्षण करें — यदि नहलाने से उनमें ऊर्जा आती है, तो नहलाने का समय सुबह कर दें।';

  @override
  String get mythBuster8Myth => 'दांत निकलने पर तेज बुखार और दस्त हो जाता है।';

  @override
  String get mythBuster8Fact =>
      'दांत निकलने के दौरान हल्की लार आ सकती है, मसूड़ों में दर्द हो सकता है और तापमान में थोड़ी वृद्धि (38°C से नीचे) हो सकती है। 38°C से ऊपर का बुखार और दस्त दांत निकलने के कारण नहीं होते हैं — वे संक्रमण का संकेत देते हैं और चिकित्सीय मूल्यांकन की आवश्यकता होती है। दांत निकलने को हर बीमारी का कारण मानना निदान में देरी कर सकता है।';

  @override
  String get mythBuster9Myth =>
      'बच्चे की आंखों में या उसके आसपास काजल लगाना पारंपरिक और सुरक्षित है।';

  @override
  String get mythBuster9Fact =>
      'व्यापारिक काजल/सुरमा में सीसा (लीड) होता है, जो आंख की श्लेष्कला (म्यूकोसा) और त्वचा के माध्यम से सीधे अवशोषित हो जाता है। सीसे के संपर्क में आने से अपरिवर्तनीय न्यूरोलॉजिकल क्षति और विकास में देरी होती है। एक शिशु के लिए सीसे की कोई भी मात्रा सुरक्षित नहीं है। यह प्रथा, चाहे कितनी भी अच्छी नीयत से क्यों न की जाए, गंभीर स्वास्थ्य जोखिम पैदा करती है।';

  @override
  String get mythBuster10Myth =>
      'बेबी वाकर बच्चा के जल्दी चले सीखबा में मद्द करैत छै।';

  @override
  String get mythBuster10Fact =>
      'गेगो अध्ययन सं ई पता चलैत छै जे वाकर वास्तव में बच्चा के चले के क्षमता के 3-4 सप्ताह धरि पछाड़ दैत छै। ई बच्चा के बिना स्वतंत्र रूप सं चले लेल जरूरी रीढ़ आ गोड़ के मजबूती विकसित केने आगू बढ़ैत छै। ई सीढ़ी सं गिरबाक चोट के मुख्य कारण सेहो छै आ कनाडा में प्रतिबंधित छै। एकरा बजाय स्थिर गतिविधि केंद्र (स्टेशनरी एक्टिविटी सेंटर) चुनू।';

  @override
  String get mythBuster11Myth =>
      'बच्चा के दूटा भाषा सिखाबय सं ओ भ्रमित भ\' जाइत छै आ बोलबा में देरी होइत छै।';

  @override
  String get mythBuster11Fact =>
      'शोध सं लगातार ई देखायल गेल छै जे द्विभाषी संपर्क सं भाषा में देरी नै होइत छै। द्विभाषी बच्चा कुछ समय लेल भाषा के मिला सकैत छै, जे भ्रम के नहि मुदा क्षमता के प्रतीक छै। ओ एकल भाषा वाला बच्चा के नहिं दुनू भाषा में समान कुल शब्दावली विकसित करैत छै।';

  @override
  String get mythBuster12Myth =>
      'तेैल सं बच्चा के मालिश करै से अंग खिंचाइत छै आ मजबूत होइत छै।';

  @override
  String get mythBuster12Fact =>
      'नारियल वा तिल के तेल सं हलुका मालिश बच्चा के साथ जुड़ाव, त्वचा के नमी आ समयपूर्व जन्मे बच्चा के वजन बढ़ाय लेल फायदेमंद छै। मुदा, जबरदस्ती अंग खिंचब वा मोड़ब - जकरा कखनो-कखनो मालिस कहल जाइत छै - फ्रैक्चर, जोड़ में चोट आ दर्द पैदा क\' सकैत छै। मालिश हमेशा हलुका होबाक चाही आ बच्चा के इशारा के पालन करबाक चाही।';

  @override
  String get mythBuster13Myth =>
      'कोलोस्ट्रम (पहिल गाढ़ पियर दूध) गंदा होइत छै आ एकरा फेंक देबाक चाही।';

  @override
  String get mythBuster13Fact =>
      'कोलोस्ट्रम बच्चा के जीवन के सबसं मूल्यवान खुराक छै - जकरा अक्सर \"लिक्विड गोल्ड\" कहल जाइत छै। ई एंटीबॉडी, प्रोटीन आ श्वेत रक्त कोशिका सं भरल होइत छै जे नवजात के आंत के सुरक्षित रखैत छै आ संक्रमण सं बचबैत छै। एकरा फेंकबा सं बच्चा अपन पहिल टीकाकरण सं वंचित भ\' जाइत छै। जखन संभव हुअए, जन्म के पहिल घंटा के भीतर कोलोस्ट्रम जरूर खुआबू।';

  @override
  String get mythBuster14Myth =>
      'नवजात के चीनी पानी, महू पानी वा जनम घुट्टी देब एकटा स्वस्थ परंपरा छै।';

  @override
  String get mythBuster14Fact =>
      'मां के दूध के अलावे पहिने किछुओ खियाबय सं संक्रमण के खतरा बढ़ि जाइत छै, स्तनपान में बाधा आबैत छै आ खतरनाक ब्लड-शुगर उतार-चढ़ाव हो सकैत छै। डब्ल्यूएचओ आ आईएएस पहिला 6 महिना लेल मां के दूध (वा डॉक्टर द्वारा बताएल फार्मूला) के अलावे किछुओ नहि देबाक सलाह दैत छै। 12 महिना से कम उम्र में महू देबामे बोटुलिज़्म के खतरा रहैत छै।';

  @override
  String get mythBuster15Myth =>
      'जल्दी ठोस आहार शुरू करबामे बच्चा राति में नीक सं सोइत छै।';

  @override
  String get mythBuster15Fact =>
      'नियंत्रित अध्ययन सं ई देखायल गेल छै जे 6 महिना से पहिने अनाज वा ठोस आहार देबामे राति के नींद में सुधार नै होइत छै - राति में उठब विकास के कारण होइत छै, सिर्फ भूख के कारण नहि। जल्दी ठोस आहार शुरू करबामे पेट खराब होबाक, एलर्जी आ कम दूध पिएक खतरा बढ़ि जाइत छै। लगभग 6 महिना के बाद ठोस आहार शुरू करू जखन बच्चा तइयारी के संकेत दैत छै।';

  @override
  String get mythBuster16Myth =>
      'बच्चा के मुण्डन करबामे केश बेसी घना आ मजबूत होइत छै।';

  @override
  String get mythBuster16Fact =>
      'केश के मोटाई आनुवंशिकी आ त्वचा के भीतर के फोलिकल द्वारा तय होइत छै - मुण्डन करबामे एकरा बदला नै जा सकैत छै। नवजात के केश स्वाभाविक रूप सं झड़ैत छै आ पहिला साल में अपने आप फेर आबि जाइत छै। मुण्डन एकटा सार्थक सांस्कृतिक परंपरा छै, मुदा एकर भविष्य के केश के गुणवत्ता पर कोनो असर नै पड़ैत छै, तें एकरा करबाक कोनो चिकित्सीय कारण नहि छै।';

  @override
  String get mythBuster17Myth =>
      'बुखार वाला बच्चा के \"पसीना निकालय\" लेल गर्म कपड़ा में लपेट के रखे के चाही।';

  @override
  String get mythBuster17Fact =>
      'बुखार वाला बच्चा के बेसी कपड़ा में लपेटब गर्मी के रोकि रखैत छै आ तापमान के आर बढ़ैत छै - जे नवजात लेल खतरनाक छै। बुखार वाला बच्चा के हल्का कपड़ा पहिनाबू, कमरा के आरामदायक राखू, अतिरिक्त दूध दिअ आ डॉक्टर द्वारा बताएल पेरासिटामोल के खुराक दियौ। 3 महिना से कम उम्र में कोनो भी बुखार ≥38°C रहला पर तुरंत डॉक्टर के देखाय के चाही।';

  @override
  String get mythBuster18Myth =>
      'टैलकम पाउडर बच्चा के सुखल राखैत छै आ रैशेज सं बचबैत छै।';

  @override
  String get mythBuster18Fact =>
      'सांस के साथ अंदर गेल पाउडर के कण नवजात के फेफड़ा के गंभीर नुकसान पहुँचा सकैत छै, आ पाउडर डायपर रैशेज के रोकै में बेसी मदद नै करैत छै। paediatric guidance now advises against loose powders entirely. रैश रोकि लेल तुरंत डायपर बदलू, निक सं सुखाबू आ जिंक-ऑक्साइड बैरियर क्रीम के उपयोग करू।';

  @override
  String get mythBuster19Myth =>
      'बच्चा के बहुत बेसी गोड़ में राखब वा गोद में लेब ओकरा बिगाड़ दैत छै।';

  @override
  String get mythBuster19Fact =>
      'अहां संपर्क सं बच्चा के नहि बिगाड़ सकैत छी। पहिला महिना में जिम्मेदारी के साथ गोद में लेब तनाव हार्मोन के कम करैत छै, मस्तिष्क के विकास में मदद करैत छै, दूध पिए में सुधार करैत छै आ सुरक्षित लगाव बनबैत छै। जे बच्चा के गोद में बेसी राखल जाइत छै आ जकर देखभाल कएल जाइत छै, ओ बच्चा आगू चलि अझरे बेसी स्वतंत्र बच्चा बनैत छै, कम नहि।';

  @override
  String get mythBuster20Myth =>
      'बच्चा के गोड़ पर खड़ा करब वा उछकाबामे गोड़ धनुषाकार (टेढ़ा) होइत छै।';

  @override
  String get mythBuster20Fact =>
      'सब बच्चा में गोड़ के हल्का टेढ़ापन सामान्य छै आ 2-3 साल के उम्र धरि अपने आप सीधा भ\' जाइत छै। सहारा दऽ के खड़ा करब आ उछकाबामे हड्डी नहि मोड़ैत छै - एकरा सं गोड़ के मांसपेशी मजबूत होइत छै आ ई मोटर विकास के एकटा स्वस्थ हिस्सा छै। 2 साल के उम्र के बाद सेहो यदि ई ठीक नहि भेल तँ डॉक्टर के देखाब आवश्यक छै।';

  @override
  String get historyScreenTitle => 'इतिहास';

  @override
  String get historyScreenSubtitle => 'अहाँक सभ ट्रैक कएल गेल गतिविधि';

  @override
  String get historyDateToday => 'आइज';

  @override
  String get historyDateYesterday => 'कल';

  @override
  String get historyNoEntriesYet => 'धरि कोनो प्रविष्टि नै अछि';

  @override
  String get historyStartTrackingPrompt =>
      'एतय गतिविधि देखब लेल ट्र्याकिंग शुरू करू';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'इतिहास लोड करब मे असफल';

  @override
  String get historyRetryButton => 'पुनः प्रयास करू';

  @override
  String get historyTypeFeed => 'आहार';

  @override
  String get historyTypeBreastfeed => 'स्तनपान';

  @override
  String get historyTypeBreastLeft => 'स्तन (बायाँ)';

  @override
  String get historyTypeBreastRight => 'स्तन (दायाँ)';

  @override
  String get historyTypeBottle => 'बोतल';

  @override
  String get historyTypeSolidFood => 'ठोस भोजन';

  @override
  String get historyTypePump => 'पम्प';

  @override
  String get historyTypeDiaper => 'डाइपर';

  @override
  String get historyTypeSleep => 'निद्रा';

  @override
  String get historyTypeWater => 'पानी';

  @override
  String get historyTypeTemperature => 'तापमान';

  @override
  String get historyTypeGrowth => 'बृद्धि';

  @override
  String get historyTypeActivity => 'गतिविधि';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml बोतल';
  }

  @override
  String get historyDefaultSolidFood => 'ठोस भोजन';

  @override
  String get historyLeftSide => 'बायाँ भाग';

  @override
  String get historyRightSide => 'दायाँ भाग';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml पम्प कएल गेल';
  }

  @override
  String get historyPumped => 'पम्प कएल गेल';

  @override
  String historySideLabel(String side) {
    return 'साइड $side';
  }

  @override
  String get historySleepSession => 'शयन सत्र';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursघं $minutesमि';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesमि';
  }

  @override
  String historyMlAmount(String ml) {
    return '$mlमि.ली.';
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
    return '$weightकि.जी. · $heightसे.मी.';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weightकि.जी.';
  }

  @override
  String historyHeightCm(String height) {
    return '$heightसे.मी.';
  }

  @override
  String get helpTipsAppBarTitle => 'मद्दत आ टिप्स';

  @override
  String get helpTipsAppBarSubtitle => 'पहिला 12 महिनाक लेल\nकोमल मार्गदर्शन।';

  @override
  String get helpTipsSearchHint => 'टिप्स खोजू...';

  @override
  String get helpTipsCategoryAll => 'सबटा';

  @override
  String get helpTipsCategoryFeeding => 'खान-पान';

  @override
  String get helpTipsCategorySleep => 'सुत्ब';

  @override
  String get helpTipsCategoryCrying => 'रुएब';

  @override
  String get helpTipsCategoryGrowth => 'बिकास';

  @override
  String get helpTipsCategoryCare => 'देखभाल';

  @override
  String get helpTipsMostPopularSectionTitle => 'सबसँ लोकप्रिय';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'सुत्बक लेल जरूरी';

  @override
  String get helpTipsViewAllLink => 'सब देखू ›';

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
      'केवल सामान्य मार्गदर्शन — हमेशा अपन बाल रोग विशेषज्ञक सलाह मानू।';

  @override
  String get helpTipsCard1Title => 'खान-पानक समय आ की खुआब';

  @override
  String get helpTipsCard1Subtitle => '0 सँ 12 महिनाक बीच चरण-आधारित खान-पान।';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 महिनाक: केवल स्तनपान वा फॉर्मूला — पानी, रस वा ठोस भोजनक कोनो आवश्यकता नै अछि।';

  @override
  String get helpTipsCard1Point2 =>
      'नवजात शिशु दिन में 8–12 बेर खाय छै; घड़ी देखि क\' नै, आवश्यकताक अनुसार खवाउ।';

  @override
  String get helpTipsCard1Point3 =>
      'लगभग 6 महिनाक उमिर में: जब बच्चा सहारा ल\' क\' बैसैत छै आ खाना में रुचि देखाबैत छै तँ ठोस आहार शुरू करू।';

  @override
  String get helpTipsCard1Point4 =>
      'पहिल भोजन: आयरन सँ भरपूर प्यूरी जेना फोर्टिफाइड अनाज, दाल, मस्सी कएल गेल तरकारी।';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 महिनाक: दूधक संग-संग दिन में 2–3 छोट ठोस भोजन।';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 महिनाक: नरम फिंगर फूड्स; बच्चा के कौशल विकसित करय लेल अपने सँ खावय दिअ।';

  @override
  String get helpTipsCard1Point7 =>
      '1 वर्ष सं पहिने मह आ बच्चाक खाना में नून वा चीनी मिलाबय सं बचू।';

  @override
  String get helpTipsCard2Title => 'एलर्जी आ एलर्जेनिक भोजन';

  @override
  String get helpTipsCard2Subtitle =>
      'मूंगफली, अंडा, डेयरी सुरक्षित रूप सं शुरू करनाए।';

  @override
  String get helpTipsCard2Point1 =>
      'लगभग 6 महिनाक सं एक बेर में एकटा एलर्जेन (मूंगफली, अंडा, डेयरी, गेहूं, माछ) शुरू करू।';

  @override
  String get helpTipsCard2Point2 =>
      'शुरुआत में परिचय सुरक्षित रखैत छै — देरी करै सं एलर्जी नै रुकैत छै।';

  @override
  String get helpTipsCard2Point3 =>
      'सबेरे थोरै मात्रा में दिअ ताकि अहाँ दिन में प्रतिक्रिया देख सकू।';

  @override
  String get helpTipsCard2Point4 =>
      'कोनो दोसर नया एलर्जेन जोड़य सं पहिने 2–3 दिन प्रतीक्षा करू।';

  @override
  String get helpTipsCard2Point5 =>
      'हल्का प्रतिक्रियाक लक्षण: मुंह वरिपरि चकत्ता, पित्ती, बान्ता — अपना डॉक्टर के फोन करू।';

  @override
  String get helpTipsCard2Point6 =>
      'सास लेबय में कठिनाई, मुंह/जीभ सुजी जबब वा ढीला पड़ब = आपातकाल, तुरन्त मदद लियू।';

  @override
  String get helpTipsCard2Point7 =>
      'सहन कएल गेल एलर्जेन के सहनशीलता बनानिहार रखय लेल नियमित रूप सं दिअ।';

  @override
  String get helpTipsCard3Title => 'स्तनपान सहायता';

  @override
  String get helpTipsCard3Subtitle =>
      'लेंच, दूधक आपूर्ति, पंपिंग, छुड़वाबय कें तरीका।';

  @override
  String get helpTipsCard3Point1 =>
      'एकटा नीक लेंच: बच्चाक मुंह पैघ खुजल, ठोड़ी स्तन पर स्पर्श करैत, ऊपरक ओठ सं बेसी एरिओला देखाइ देब।';

  @override
  String get helpTipsCard3Point2 =>
      'खवाबैत वक़्त दर्द नै हेबाक चाही — लगातार दर्दक मतलब छै कि लेंच ठीक नै अछि।';

  @override
  String get helpTipsCard3Point3 =>
      'आपूर्ति मांग पर काज करैत छै: बच्चा जतेक बेसी खाइत छै (वा अहाँ पंप करैत छी), ततेक बेसी दूध बनैत छै।';

  @override
  String get helpTipsCard3Point4 =>
      'सांझ में आ वृद्धि कें समय क्लस्टर फीडिंग कें उम्मीद करू — ई सामान्य अछि, कम दूध नै।';

  @override
  String get helpTipsCard3Point5 =>
      'पर्याप्त गीला डायपर (5 दिनक बाद दिन में 6+ बेर) ई सबसं नीक संकेत अछि जे बच्चा के पर्याप्त मिल रहल छै।';

  @override
  String get helpTipsCard3Point6 =>
      'पंप कएल गेल दूध के स्टोर करू: ~4 घंटा कोठाक तापमान पर, 4 दिन फ्रिज में, 6 महिनाक फ्रीजर में।';

  @override
  String get helpTipsCard3Point7 =>
      'धीरे-धीरे छुड़ाउ — स्तन में कड़ापन सं बचय लेल दर प्रति दिन एकटा फीड कम करू।';

  @override
  String get helpTipsCard4Title => 'फॉर्मूला दूध पियाब';

  @override
  String get helpTipsCard4Subtitle =>
      'चुनाब, मिलाब, राखब, आ पैक्ड बोतल से पियाब।';

  @override
  String get helpTipsCard4Point1 =>
      'कोनो भी आयरन-युक्त शिशु फॉर्मूला जे अहाँक बच्चाक लेल निक हो, से नीक अछि — महंग मतलब बेसी निक नै।';

  @override
  String get helpTipsCard4Point2 =>
      'सदा डिब्बा पर लिखल पानी आ पाउडरक सही अनुपातक पालन करू; कखनो ओकरा पतला या गाढ़ा नहि करू।';

  @override
  String get helpTipsCard4Point3 =>
      'सुरक्षित पानीक उपयोग करू; छोट बच्चाक लेल जतय कहल गेल हो ओतय पानी उमाड़ि कय ठण्डा कय लेलियै।';

  @override
  String get helpTipsCard4Point4 =>
      'दूध पियाब शुरू करलाक बाद, जे फॉर्मूला कोठाक तापमान पर 1 घण्टा सँ बेसी समय धरि रहि जाय, ओकरा फेक दिअ।';

  @override
  String get helpTipsCard4Point5 =>
      'तैयार बोतल फ्रिजमे 24 घण्टा धरि रहैत अछि — ओकरा कखनो दुबारा गरम नहि करू।';

  @override
  String get helpTipsCard4Point6 =>
      'पैक्ड बोतल सँ पियाबक प्रयास करू: बच्चाक सीधा राखू, बोतल क्षैतिज राखू, आ बच्चाक रुकैत रहय दिअ।';

  @override
  String get helpTipsCard4Point7 =>
      'ब्रांड बदलिलाक बाद बच्चाक चिड़चिड़ापन विरले कम होइत अछि — बदले सँ पहिने डॉक्टर सँ बात करू।';

  @override
  String get helpTipsCard5Title => 'निंद – समय-सारणी आ सुरक्षित निंद';

  @override
  String get helpTipsCard5Subtitle =>
      'उम्रक हिसाब सँ घंटा, झपकी, राइतमे उठब, आ सुरक्षित निंदक नियम।';

  @override
  String get helpTipsCard5Point1 =>
      'सुरक्षित निंदक नियम: अकेला, पीठ के बल, पालनामे — हर निंदमे, हर बेर।';

  @override
  String get helpTipsCard5Point2 =>
      'पालनाके खाली राखू: पहिल सालमे तकिया, कमरी, बंपर वा नरम खेलौना नहि राखू।';

  @override
  String get helpTipsCard5Point3 =>
      'नवजात बच्चा छोट समयक लेल 14-17 घंटा सोइत अछि; 6 महिना धरि अधिकांश बच्चा राइतमे बेसी देर सोइत अछि।';

  @override
  String get helpTipsCard5Point4 =>
      'घड़ी के नहि, जागल रहैक समय के देखू — अत्यधिक थकल बच्चा निंदक लेल बेसी संघर्ष करैत अछि।';

  @override
  String get helpTipsCard5Point5 =>
      'एकटा छोट, लगातार सुतेलाक नियम (स्नान, दूध, गीत) ई बताबैत अछि जे निंद आबि रहल अछि।';

  @override
  String get helpTipsCard5Point6 =>
      'पहिल सालमे राइतमे उठब सामान्य छै — ई धीरे-धीरे कम होइत जाइत अछि।';

  @override
  String get helpTipsCard5Point7 =>
      'कम से कम पहिल 6 महिना धरि एक संग कमरामे रहू (एक बिस्तर पर नहि)।';

  @override
  String get helpTipsCard6Title => 'रोनाक मतलब समझब';

  @override
  String get helpTipsCard6Subtitle => 'रोनाक प्रकार आ शान्त करैक तरीका।';

  @override
  String get helpTipsCard6Point1 =>
      'भूखक रुआब लयबद्ध होइत अछि आ बढ़ैत जाइत अछि; दर्दक रुआब अचानक आ तेज होइत अछि।';

  @override
  String get helpTipsCard6Point2 =>
      'जाँच सूची देखू: भूख → डायपर → थाकल → बेसी गरम/ठण्डा → आराम चाही।';

  @override
  String get helpTipsCard6Point3 =>
      '5 एस (S) अधिकांश बच्चा के शान्त करैत अछि: लपेटब, काखमे धरिब, श्स-आवाज करब, झुलावब, चुस्सब।';

  @override
  String get helpTipsCard6Point4 =>
      'सांझक \"रोनाक समय\" लगभग 6 सप्ताहमे बढ़ैत अछि आ 3-4 महिनामे ठीक भ जाइत अछि।';

  @override
  String get helpTipsCard6Point5 =>
      'कोलिक (पेट दर्द) = स्वस्थ बच्चामे 3+ घंटा रुआब, हप्तामे 3+ दिन — ई ठीक भ जाइत अछि, इ अहाँक गलती नहि अछि।';

  @override
  String get helpTipsCard6Point6 =>
      'बच्चाकेँ सुरक्षित ठाँव पर राखी क\' 5 मिनट लेल श्वास लेब ठीक अछि।';

  @override
  String get helpTipsCard6Point7 =>
      'रैनाय ककरो अनोखा, कमजोर, या बुखार सँ जुड़ल अछि? अपन बालरोग विशेषज्ञ सँ संपर्क करू।';

  @override
  String get helpTipsCard7Title => 'विकासक चरण';

  @override
  String get helpTipsCard7Subtitle => 'वजन, लंबाई, आ माथाक घेराक लक्ष्य।';

  @override
  String get helpTipsCard7Point1 =>
      'बेसीतर बच्चा 2 हप्ता धरि अपन जन्मक वजन फेर पाबि लैत अछि आ ~5 महिनाम दूगुणा क\' लैत अछि।';

  @override
  String get helpTipsCard7Point2 =>
      'कोनो एकटा अंक सँ बेसी ओकर अपन विकास वक्र (growth curve) देखब महत्वपूर्ण अछि।';

  @override
  String get helpTipsCard7Point3 =>
      'हर जाँच मे वजन, लंबाई आ माथाक घेरा दर्ज करू।';

  @override
  String get helpTipsCard7Point4 =>
      'तेजी सँ विकासक समय पैग बदलाव होइत अछि: ~3 हप्ता, 6 हप्ता, 3 महिना, 6 महिना।';

  @override
  String get helpTipsCard7Point5 =>
      'विकासक सीमा व्यापक अछि — 6–11 महिनाम घिसरब सामान्य अछि।';

  @override
  String get helpTipsCard7Point6 =>
      'समय क\' साथ वक्र देखब लेल ट्रैकर मे माप दर्ज करू।';

  @override
  String get helpTipsCard7Point7 =>
      'की दूटा पर्सेंटाइल लाइन ऊपर वा नीचा जा रहल अछि? डॉक्टर सँ चर्चा करब योग्य अछि।';

  @override
  String get helpTipsCard8Title => 'दाँत निकलव';

  @override
  String get helpTipsCard8Subtitle =>
      'लक्षण, राहत, आ की दाँत निकलव **नाहि** अछि।';

  @override
  String get helpTipsCard8Point1 =>
      'पहिला दाँत आमतौर पर 4–10 महिना बीच अबैत अछि (बड्ड व्यापक सीमा अछि)।';

  @override
  String get helpTipsCard8Point2 =>
      'असली लक्षण: लार गिरब, सब किछ चबाव, मूहड़ सूजप, हलुका चिड़चिड़ापन।';

  @override
  String get helpTipsCard8Point3 =>
      'दाँत निकलव नाहि अछि: तेज बुखार, पाइक, चकत्ता — ओकर लेल डॉक्टरक लग जाऊ।';

  @override
  String get helpTipsCard8Point4 =>
      'ठंडा (फ्रीज नहि कएल गेल) टीथर वा साफ ठंडा कपड़ा चबाबै लेल दऽ क\' राहत दियौ।';

  @override
  String get helpTipsCard8Point5 =>
      'दाँत निकलवक जेल/माला सँ बचू — ओकरा मे वास्तविक जोखिम अछि आ लाभ बहुत कम।';

  @override
  String get helpTipsCard8Point6 =>
      'पहिला दाँते सँ फ्लोराइड टूथपेस्टक एकटा छोट दाना बराबर मात्रा ल\' क\' ब्रश करब शुरू करू।';

  @override
  String get helpTipsCard9Title => 'स्नान आ त्वचा देखभाल';

  @override
  String get helpTipsCard9Subtitle =>
      'स्नानक आवृत्ति, नाभि नालक देखभाल, सुक्खा त्वचा।';

  @override
  String get helpTipsCard9Point1 =>
      'छोट बच्चा लेल हप्ता मे 2–3 बेर नहवाब बहुत अछि — रोज नहवाब सँ त्वचा सुक्खा भ\' जाइत अछि।';

  @override
  String get helpTipsCard9Point2 =>
      'जब धरि नाभि नाल नहि खसतै (1–3 हप्ता) स्पंज बाथ कराबू; नालक भाग सुक्खा राखू।';

  @override
  String get helpTipsCard9Point3 =>
      'पानीक तापमान ~37–38°C हुअत — हमेशा पहिने कलाई वा कुहुनी सँ जाँच करू।';

  @override
  String get helpTipsCard9Point4 =>
      'बच्चाकेँ पानी मे कहियो अकेला नहि छोड़ू, एक पलक लेल सेहो नहि।';

  @override
  String get helpTipsCard9Point5 =>
      'स्नान के बाद सुगंध-मुक्त मॉइस्चराइज़र सुखी वा पपड़ीदार त्वचा में मदद करैत अछि।';

  @override
  String get helpTipsCard9Point6 =>
      'शिशु के मुँहासे आ हल्का क्रैडल कैप सामान्य छै आ अपने आप ठीक होइ जाइत छै।';

  @override
  String get helpTipsCard10Title => 'डाइपर लगाबय के मूल बातें';

  @override
  String get helpTipsCard10Subtitle => 'बदलबाक आवृत्ति, रैश रोकथाम आ देखभाल।';

  @override
  String get helpTipsCard10Point1 =>
      'नवजात शिशु के सप्ताह में प्रतिदिन 6–10 बेर डाइपर बदलबाक उम्मीद राखू।';

  @override
  String get helpTipsCard10Point2 =>
      'प्रत्येक पोटी के तुरंत बाद डाइपर बदलू; रात में, खियाबै के समय बदलबाक काफी छै जब तक कि गंदा नहि भेल होय।';

  @override
  String get helpTipsCard10Point3 =>
      'रैश रोकू: तुरंत बदलू, थपथपा कऽ सुखाबू, आ कुछ दैनिक डाइपर-मुक्त समय दिअ।';

  @override
  String get helpTipsCard10Point4 =>
      'रातिमा के पहिल चिह्न पर एकटा मोट जिंक-ऑक्साइड बैरियर क्रीम सबसे निक काज करैत अछि।';

  @override
  String get helpTipsCard10Point5 =>
      'रैश जे गाढ़ लाल छै, फफोला पड़ल छै, वा 3 दिनसँ बेसी रहैत छै, ओकरा डॉक्टर के देखाबय के जरूरत छै।';

  @override
  String get helpTipsCard10Point6 =>
      'अगाड़ी सं पाछाँ तरफ पोंछू, विशेषकर कुड़िगन लेल।';

  @override
  String get helpTipsCard11Title => 'पेट के बल समय (टमी टाइम) आ खेल';

  @override
  String get helpTipsCard11Subtitle =>
      'मजबूत गर्दन आ खुशमिजाज दिमाग के निर्माण।';

  @override
  String get helpTipsCard11Point1 =>
      'पहिला दिन सं टमी टाइम शुरू करियै: 2-3 मिनट, दिन में किछु बेर, हमेशा जागल आ देखरेख में।';

  @override
  String get helpTipsCard11Point2 =>
      '2-3 महिना धरि कुल 15-30 मिनट प्रतिदिन धरि बढ़ायू।';

  @override
  String get helpTipsCard11Point3 =>
      'शिशु एहि सँ घृणा करैत अछि? छाती-सँ-छाती टमी टाइम वा बांह के नीचे मुड़ल तौलिया के कोशिश करियै।';

  @override
  String get helpTipsCard11Point4 =>
      'अपन शिशु से गप करब, गान गाबब आ पढ़ब सबसँ निक मष्तिष्क-निर्माण \"खिलौना\" छै।';

  @override
  String get helpTipsCard11Point5 =>
      'हाई-कंट्रास्ट पैटर्न नवजात शिशु के मोहित करैत छै; साधारण घरेलू वस्तु फैंसी खिलौना सँ निक होइत छै।';

  @override
  String get helpTipsCard11Point6 =>
      '18 महिना सँ पहिने कोनो स्क्रीन टाइम नहि (परिवार के संगे वीडियो कॉल ठीक छै)।';

  @override
  String get helpTipsCard12Title => 'डॉक्टर के कहिया फोन करब';

  @override
  String get helpTipsCard12Subtitle => 'लाल झंडा जे हर माता-पिता के जनना चाही।';

  @override
  String get helpTipsCard12Point1 =>
      '3 महिना सं कम उम्र में बुखार ≥ 38°C (100.4°F) होय त: तुरंत फोन करियै — दिन हो वा राइत।';

  @override
  String get helpTipsCard12Point2 =>
      'सास लेबय में कठिनाई, नीला ओठ, वा हर सास पर घरघराहट = आपातकालीन स्थिति।';

  @override
  String get helpTipsCard12Point3 =>
      'डाइहाइड्रेशन के लक्षण: कम गीला डाइपर, आंसू नहि, धंसल नरम जगह।';

  @override
  String get helpTipsCard12Point4 =>
      'लगातार कई बेर दूध नहि पियैत छै, वा सब किछु उल्टी करैत छै (विशेषकर हरियर उल्टी)।';

  @override
  String get helpTipsCard12Point5 =>
      'असामान्य रूप सं सुस्त, जागतय में कठिन, वा लगातार असंतोषजनक उच्च स्वर के रोब।';

  @override
  String get helpTipsCard12Point6 =>
      'एकटा रेस जे गिलास सँ दाबलाक बाद सेहो नै म्लान होइत अछि।';

  @override
  String get helpTipsCard12Point7 =>
      'अपन अंतरात्मा पर भरोसा राखू — अहाँ अपन बच्चाकें सबसँ निक तरहें जानै छियै; डाक्टरकें परेशान करब कहियो गलत नै छै।';

  @override
  String get helpfulVideosScreenTitle => 'काम के भिडियोस';

  @override
  String get helpfulVideosSubtitle =>
      'नवा माता-पिता लेल चुनल गेल यूट्यूब विषयसभ';

  @override
  String get helpfulVideosWatchOnYoutube => 'यूट्यूब पर देखू';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'यूट्यूब नै खुलि सकल। की इ इंस्टॉल अछि?';

  @override
  String get helpfulVideosUnableToConnect =>
      'लिंक प्लेटफॉर्म राउटर सँ कनेक्ट करै में असमर्थ।';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'स्तनपान';

  @override
  String get helpfulVideosGoodLatchTitle =>
      'निको तरहें केंना पकड़ब (Latch) सीखी';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'एकटा गहिराह लैच प्राप्त करबाक लेल चरण-दर-चरण मार्गदर्शिका जे निप्पल में दरद सँ बचाबै छै आ दूधक कुशल ट्रांसफर सुनिश्चित करै छै।';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'स्तन दूधक मात्रा केंना बढ़ाउ';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'दूध उत्पादन बढ़ाबै लेल साक्ष्य-आधारित टिप्स, जाहि में स्तनपान की आवृत्ति आ स्थिति शामिल छै।';

  @override
  String get helpfulVideosPositionsTitle => 'स्तनपान की स्थितियाँ';

  @override
  String get helpfulVideosPositionsDescription =>
      'क्रेडल होल्ड, क्रॉस-क्रेडल, फुटबॉल होल्ड आ साइड-लाइंग — अपन लेल सबसँ आरामदायक स्थिति चुनू।';

  @override
  String get helpfulVideosPumpingStoringTitle => 'पंप करब आ स्तन दूधक भंडारण';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'स्तन पंपक प्रभावी ढंग सँ उपयोग केंनाय करब आ निकालल गेल दूधक सुरक्षित भंडारण दिशानिर्देश।';

  @override
  String get helpfulVideosCategoryBabyMassage => 'बच्चाक मालिस';

  @override
  String get helpfulVideosIndianMassageTitle => 'तेल सँ भारतीय बच्चाक मालिस';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'नारियल वा तिलक तेलक उपयोग कय पारंपरिक मालिश तकनीक — जोंक, विकास आ निंदक बढ़ावा दै छै।';

  @override
  String get helpfulVideosColicMassageTitle => 'कोलिक राहत लेल बच्चाक मालिस';

  @override
  String get helpfulVideosColicMassageDescription =>
      'कोमल पेटक मालिश स्ट्रोक जे शिशुसभ में फँसल गैस आ कोलिक दर्द सँ राहत दै में मद्दत करै छै।';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'पूर्ण शरीर बच्चा मालिस दिनचर्या';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'नवजात आ छोट बच्चा लेल माथा सँ पाँव धरि एकटा पूरा मालिश दिनचर्या — सुरक्षित आ सुखदायक।';

  @override
  String get helpfulVideosCategorySleepTraining => 'निंदक प्रशिक्षण';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'सुते के समयक दिनचर्या सेट करब';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'सुत्लाक एकटा स्थिर आ शान्त दिनचर्या कनाय बनाउ जे बच्चाक दिमागकें सुत्लाक संकेत दैछ।';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'सुरक्षित निद्राक दिशानिर्देश (SIDS रोकथाम)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP क सुरक्षित निद्रा सिफारिशसभ — पीठ पर सुत्काबैब, कड़ा सतह, एकहि कोठा मे रहब आ आओर बहुत रास।';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'जागल रहबाक समय (Wake Windows) समझब';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'बच्चाक उमेरक हिसाब सँ जागल रहबाक समयक अनुसार दुपहरक झपकी कनाय ठीक कयल जाय जेकरा सँ बच्चा अति-थकान आ राति मे जागब बन्द होव।';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'कोमल निद्रा प्रशिक्षण विधि';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'फर्बर विधि, फेडिंग विधि, आ बिना-रुलाओल तरीकाक सिंहावलोकन — फायदा, नुकसान आ कनाय चुनी।';

  @override
  String get helpfulVideosCategorySoothingCrying =>
      'रूडा दैत बच्चाकें शांत कनाय';

  @override
  String get helpfulVideosFiveSTitle => 'हार्वे कार्प क शांत कएलाक 5 S\'s';

  @override
  String get helpfulVideosFiveSDescription =>
      'स्वैडल, साइड/पेट, शश, स्विंग, सक — नवजात बच्चाकें झटपट शांत करबाक सिद्ध विधि।';

  @override
  String get helpfulVideosSwaddleTitle =>
      'नवजात बच्चाकें कनाय स्वैडल (कपर मे बेरब) करब';

  @override
  String get helpfulVideosSwaddleDescription =>
      'सही स्वैडलिंग तकनीक जे बच्चाकें सुरक्षित, आरमदेह आ बिना ढीला भेलबेर बेसी समय धरि सुतावय।';

  @override
  String get helpfulVideosColicTitle => 'कोलिक (पेट दर्द सँ रुडैत बच्चा) समझब';

  @override
  String get helpfulVideosColicDescription =>
      'कोलिक की छी, किया होइछ, आ ओहि वैज्ञानिक तरीकासभ जे तेज रुडनाय कम करय मे मदद कए सकैछ।';

  @override
  String get helpfulVideosBabywearingTitle =>
      'बच्चाकें बोइलाक माध्यम सँ शांत करब';

  @override
  String get helpfulVideosBabywearingDescription =>
      'कनाय बेबीवियरिंग रुडनाय कम करैछ, विकासमे मदद करैछ, आ अहाँकें हाथ फ्री रखैछ।';

  @override
  String get helpfulVideosCategoryFirstFoods => 'पहिल खाना';

  @override
  String get helpfulVideosStartingSolidsTitle => '6 महिना मे ठोस आहार शुरू करब';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'ठोस भोजन करबाक लक्षण, पहिने की दिअ\', आ नयाँ स्वाद सुरक्षित रूप सँ कनाय परिचय कराउ।';

  @override
  String get helpfulVideosBlwTitle =>
      'बेबी-लेड वीनिंग गाइड (बच्चा द्वारा खुद खाबय मार्गदर्शिका)';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW क परिचय — प्यूरी क जगह शुरू सँ नरम फिंगर फूड देब, आ एकरा सुरक्षित तरीका सँ कनाय करब।';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'बच्चाक लेल भारतीय पहिल खाना';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'खिचड़ी, दाल पानी, रागी दलिया, आ अन्य पारंपरिक भारतीय खाना जे पहिल बेर खाबयबाला बच्चाक लेल उत्तम छै।';

  @override
  String get helpfulVideosAllergensTitle =>
      'एलर्जी करैबला खाना सुरक्षित रूप सँ परिचय कराउ';

  @override
  String get helpfulVideosAllergensDescription =>
      'एलर्जीक जोखिम कम करबाक लेल मुख्य एलर्जी (मुंगफली, अंडा, डेयरी, मछली) कनाय आ कहिया शुरू करी।';

  @override
  String get reassuranceMsgOverwhelmed =>
      'प्रत्येक माता-पिताकें कहियो-कखियो बोझा महसूस होइत छै।';

  @override
  String get reassuranceMsgNotPerfect =>
      'अहाँकें परफेक्ट होबक जरूरत नहि छै — बस साथ रहू।';

  @override
  String get reassuranceMsgAskForHelp => 'मदद मांगब ताकतुक निशानी छै।';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'अहाँक बच्चा जानै छै जे अहाँ ओकरा प्रेम करैत छी।';

  @override
  String get reassuranceMsgPhaseWillPass => 'ई दौर बित जएत।';

  @override
  String get reassuranceMsgRestWhenYouCan => 'जखन मौका भेटै, आराम करू।';

  @override
  String get reassuranceMsgYouAreEnough => 'अहाँ अपने आप में पर्याप्त छी।';

  @override
  String get reassuranceMsgTrustInstincts => 'अपन अंतःप्रेरणा पर भरोसा रखू।';

  @override
  String get reassuranceMsgOkayToCry => 'रौना सेहो ठीक छै।';

  @override
  String get reassuranceMsgNotAlone => 'अहाँ अकेला नहि छी।';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'चिंता करैत छी एकर मतलब अहाँ एकटा निक माता-पिता छी।';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'परफेक्ट होबएसँ बेसी जरूरी प्रगति छै — हर दिन।';

  @override
  String get reassuranceHelplineVandrevalaName => 'वंद्रेवाला फाउंडेशन';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '२४/७ मुफ्त मानसिक स्वास्थ्य हेल्पलाइन — दिन हो वा राइ, कहियो फोन करू।';

  @override
  String get reassuranceHelplineICallName => 'आईकॉल (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'मुफ्त मनोवैज्ञानिक परामर्श — सोम–शनि, बिहान ८ बजे सं राइ १० बजे धरि।';

  @override
  String get reassuranceHelplineSnehiName => 'स्नेही हेल्पलाइन';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'भावनात्मक सहयोग आ आत्महत्या रोकथाम — सोम–शुक्र, बिहान ८ बजे सं राइ १० बजे धरि।';

  @override
  String get reassuranceAppBarTitle => 'अहाँ बहुत निक कए रहल छी';

  @override
  String get reassuranceSupportHelplinesTitle => 'सहायता हेल्पलाइन';

  @override
  String get reassuranceMoreRemindersTitle => 'आरो रिमाइंडर';

  @override
  String get reassuranceReminderForYouLabel => 'अहाँक लेल एकटा रिमाइंडर';

  @override
  String get reassuranceTapForNextLabel => 'अगला संदर्भ लेल टैप करू';

  @override
  String get reassuranceBreathingExerciseTitle => 'सांस लेबय वाला व्यायाम';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'अपन तंत्रिका तंत्र शांत करय लेल ४-४-४ बॉक्स ब्रीदिंग';

  @override
  String get reassuranceReadyLabel => 'तैयार';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'सास लियू';

  @override
  String get reassuranceBreathPhaseHold => 'रोकू';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'सास छोड़ू';

  @override
  String get reassuranceBreathPhaseRest => 'आराम करू';

  @override
  String get reassuranceBreathChipIn => 'अन्दर';

  @override
  String get reassuranceBreathChipHold => 'रोकू';

  @override
  String get reassuranceBreathChipOut => 'बाहर';

  @override
  String get reassuranceStopExerciseButton => 'व्यायाम बन्द करू';

  @override
  String get reassuranceStartBreathingButton => 'सास लेब शुरू करू';

  @override
  String get reassuranceCallButton => 'कल करू';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'चक्र पूरा भेल: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number लेलडायलर् नै खुइलि सकल';
  }

  @override
  String get waterTrackerAppBarTitle => 'पानीक ट्रैकर';

  @override
  String get waterTrackerAppBarSubtitle => 'अपने आपका हाइड्रेटेड राखू।';

  @override
  String get waterTrackerTodaysLogTitle => 'आइ केर लॉग';

  @override
  String get waterTrackerErrorLoadingData => 'डेटा लोड करैत काल त्रुटि भेल';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '${goal}ml लक्ष्य मे सँ';
  }

  @override
  String get waterTrackerQuickAddTitle => 'त्वरित जोडू';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml ml';
  }

  @override
  String get waterTrackerSaveError =>
      'सहेजैत नहि सकल — अपना कनेक्शन के जाँच करू आ फेर सँ कोशिश करू।';

  @override
  String get vaccinationAgeBirth => 'जनम';

  @override
  String get vaccinationAge6Weeks => '6 सप्ताह';

  @override
  String get vaccinationAge10Weeks => '10 सप्ताह';

  @override
  String get vaccinationAge14Weeks => '14 सप्ताह';

  @override
  String get vaccinationAge6Months => '6 महिना';

  @override
  String get vaccinationAge9Months => '9 महिना';

  @override
  String get vaccinationAge12Months => '12 महिना';

  @override
  String get vaccinationAge15Months => '15 महिना';

  @override
  String get vaccinationAge18Months => '18 महिना';

  @override
  String get vaccinationAge2Years => '2 वर्ष';

  @override
  String get vaccinationAge4To6Years => '4–6 वर्ष';

  @override
  String get vaccinationScheduleTitle => 'टीकाकरण अनुसूची';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'टीकाकरणक चरण सभक ट्रैक करू।';

  @override
  String get vaccinationSetupBabyFirstTitle => 'पहिले बच्चाक विवरण सेट करू';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'अपन बच्चाक जन्म तिथि जोड़ू ताकि हम एकटा व्यक्तिगत टीकाकरण अनुसूची बना सकलौं।';

  @override
  String get vaccinationAppBarTitle => 'टीकाकरण';

  @override
  String get vaccinationAppBarSubtitle =>
      'अपन बच्चाक टीकाक ट्रैक करू आ सुरक्षित रहू';

  @override
  String get vaccinationOnTrackTitle => 'अहाँ सही ट्रॅक पर छी';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countटा टीका देबाक समय पार भ गेल अछि',
      one: '1टा टीका देबाक समय पार भ गेल अछि',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'एखन कोनो टीकाक समय पार नै भेल अछि।';

  @override
  String get vaccinationConsultPediatricianBody =>
      'कृपया अपन बाल रोग विशेषज्ञ सं परामर्श करू।';

  @override
  String get vaccinationGivenLabel => 'टीका देल गेल';

  @override
  String get vaccinationCompletedLabel => 'पूरा भेल';

  @override
  String get vaccinationAgeGroupsTitle => 'उम्र समूह';

  @override
  String get vaccinationTrackByAgeSubtitle => 'उम्र के हिसाब सं टीका ट्रैक करू';

  @override
  String get vaccinationSearchHint => 'टीका वा बीमारी खोजू...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'एहि उम्र समूह में कोनो टीका नै अछि।';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" लेल कोनो मेल नहि भेटल।';
  }

  @override
  String get vaccinationDueOnLabel => 'देय तिथि';

  @override
  String get vaccinationStatusLabel => 'स्थिति';

  @override
  String get vaccinationStatusDone => 'पूरा भेल';

  @override
  String get vaccinationStatusOverdue => 'समय समाप्त';

  @override
  String get vaccinationStatusUpcoming => 'आगामी';

  @override
  String get vaccinationNotesLabel => 'नोट्स';

  @override
  String get vaccinationAddNoteLabel => 'नोट जोड़ू';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title के चिन्हित नहि कएल गेल';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title के पूरा क रूप में चिन्हित कएल गेल';
  }

  @override
  String get vaccinationUndoButton => 'पूर्ववत करू';

  @override
  String get vaccinationMarkDoneButton => 'पूरा भेल चिन्हित करू';

  @override
  String get vaccinationStatusCompleted => 'पूरा भेल';

  @override
  String get vaccinationStatusDueNow => 'एखन देय';
}
