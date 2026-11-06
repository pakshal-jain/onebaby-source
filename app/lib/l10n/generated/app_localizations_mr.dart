// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'अॅपमधून बाहेर पडायचे आहे का?';

  @override
  String get shellExitAppBody =>
      'तुम्हाला खात्री आहे की तुम्हाला OneBaby मधून बाहेर पडायचे आहे?';

  @override
  String get shellCancelButton => 'रद्द करा';

  @override
  String get shellExitButton => 'बाहेर पडा';

  @override
  String get shellNavHome => 'होम';

  @override
  String get shellNavCry => 'रडणे';

  @override
  String get shellNavSleep => 'झोप';

  @override
  String get shellNavRemind => 'रिमाइंडर';

  @override
  String get shellNavProfile => 'प्रोफाइल';

  @override
  String get splashWordmarkOne => 'वन ';

  @override
  String get splashWordmarkBaby => 'बेबी';

  @override
  String get splashTagline => 'स्मार्ट पालकत्वासाठी एआय बेबी केअर';

  @override
  String get splashLoading => 'लोड होत आहे...';

  @override
  String get toolCryAnalyzerTitle => 'रडण्याचे विश्लेषण';

  @override
  String get toolCryAnalyzerDescription =>
      'एआय वापरून तुमचे बाळ का रडत आहे ते ओळखा.';

  @override
  String get toolSleepPredictionTitle => 'झोपेचा अंदाज';

  @override
  String get toolSleepPredictionDescription =>
      'एआय-आधारित बाळाच्या पुढच्या झोपेच्या वेळेचा अंदाज.';

  @override
  String get toolTrackerTitle => 'ट्रॅकर';

  @override
  String get toolTrackerDescription =>
      'आहार, झोप, डायपर, वाढीचे तक्ते आणि सारांश.';

  @override
  String get toolVaccinationTitle => 'लसीकरण ट्रॅकर';

  @override
  String get toolVaccinationDescription =>
      'लसीकरणाचे वेळापत्रक आणि पूर्णत्वाचा मागोवा.';

  @override
  String get toolDietChartTitle => 'बाळाचा आहार तक्ता';

  @override
  String get toolDietChartDescription => 'वयानुसार योग्य आहार आणि आहार योजना.';

  @override
  String get toolUsefulTipsTitle => 'उपयुक्त टिप्स';

  @override
  String get toolUsefulTipsDescription =>
      'वयानुसार आयोजित पुराव्यावर आधारित पालकत्वाच्या टिप्स.';

  @override
  String get toolMythbustersTitle => 'गैरसमज दूर करा';

  @override
  String get toolMythbustersDescription =>
      'बाळाच्या काळजीबद्दलचे सामान्य गैरसमज दूर करा.';

  @override
  String get toolHealthRecordsTitle => 'आरोग्य नोंदी';

  @override
  String get toolHealthRecordsDescription =>
      'तुमच्या बाळाच्या इलेक्ट्रॉनिक आरोग्य नोंदी.';

  @override
  String get toolRemindersTitle => 'रिमाइंडर';

  @override
  String get toolRemindersDescription =>
      'बाळाच्या कामांचे वेळापत्रक आणि व्यवस्थापन.';

  @override
  String get toolSoundsTitle => 'आवाज';

  @override
  String get toolSoundsDescription =>
      'बाळाला शांत करण्यासाठी व्हाईट नॉइज आणि अंगाई गीते.';

  @override
  String get toolCommunityChatTitle => 'कम्युनिटी चॅट';

  @override
  String get toolCommunityChatDescription =>
      'इतर पालकांशी जोडा आणि संवाद साधा.';

  @override
  String get toolMemoriesTitle => 'आठवणी';

  @override
  String get toolMemoriesDescription =>
      'महत्त्वाचे टप्पे आणि खास क्षण जतन करा.';

  @override
  String get toolMilestonesTitle => 'महत्त्वाचे टप्पे';

  @override
  String get toolMilestonesDescription =>
      'प्रत्येक लहान पाऊल साजरे करा (पहिले हसू, बसणे, रांगणे...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'उपलब्ध फीचर्स';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count कस्टम मॉड्यूल्स';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" शी जुळणारे कोणतेही मॉड्यूल नाही';
  }

  @override
  String get allToolsScreenTitle => 'सर्व टूल्स';

  @override
  String get allToolsScreenSubtitle =>
      'शॉर्टकट्स आणि कस्टम\nपालकत्व फीचर्स एक्सप्लोर करा.';

  @override
  String get allToolsSearchHint => 'शॉर्टकट्स शोधा...';

  @override
  String get allToolsUtilityTag => 'युटिलिटी';

  @override
  String get milestonesScreenTitle => 'महत्त्वाचे टप्पे';

  @override
  String get milestonesScreenSubtitle => 'प्रत्येक लहान पाऊल साजरे करा ❤';

  @override
  String get milestoneProgressHeading => 'प्रगती';

  @override
  String get milestonesHeroTitle => 'तुमच्या बाळाचे खास क्षण ट्रॅक करा';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'टप्पे गाठले';

  @override
  String get milestonesNoNeedToTypeTitle => 'टाईप करण्याची गरज नाही!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'जेव्हा घडेल तेव्हा फक्त टॅप करा. आम्ही तारीख नोंदवून घेऊ.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days दिवस';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months महिने $days दिवस';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिवसांचे',
      one: '1 दिवसांचे',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks आठवड्यांचे',
      one: '1 आठवड्याचे',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महिन्यांचे',
      one: '1 महिन्याचे',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years वर्षांचे',
      one: '1 वर्षाचे',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years वर्षे',
      one: '1 वर्ष',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महिन्यांचे',
      one: '1 महिन्याचे',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'अजून नाही';

  @override
  String get milestoneMarkAsDoneButton => 'पूर्ण म्हणून चिन्हांकित करा';

  @override
  String get milestoneFirstSmileTitle => 'पहिले हसू';

  @override
  String get milestoneFirstSmileSubtitle => 'पहिल्यांदा हसणे';

  @override
  String get milestoneFirstLaughTitle => 'पहिले हास्य';

  @override
  String get milestoneFirstLaughSubtitle => 'मोठ्याने हसणे';

  @override
  String get milestoneRollsOverTitle => 'कुशीवर वळणे';

  @override
  String get milestoneRollsOverSubtitle => 'पोटावरून पाठीवर वळणे';

  @override
  String get milestoneFirstSitTitle => 'पहिले बसणे';

  @override
  String get milestoneFirstSitSubtitle => 'आधार न घेता बसणे';

  @override
  String get milestoneFirstCrawlTitle => 'पहिले रांगणे';

  @override
  String get milestoneFirstCrawlSubtitle => 'हात आणि गुडघ्यांवर रांगणे';

  @override
  String get milestoneFirstStandTitle => 'पहिले उभे राहणे';

  @override
  String get milestoneFirstStandSubtitle => 'आधार घेऊन उभे राहणे';

  @override
  String get milestoneWaveByeTitle => 'बाय-बाय करणे';

  @override
  String get milestoneWaveByeSubtitle => 'हात हलवून बाय-बाय करणे';

  @override
  String get milestoneFirstClapTitle => 'पहिली टाळी';

  @override
  String get milestoneFirstClapSubtitle => 'हात वाजवून टाळी देणे';

  @override
  String get milestoneFirstWordTitle => 'पहिला शब्द';

  @override
  String get milestoneFirstWordSubtitle => 'पहिला शब्द बोलणे';

  @override
  String get milestoneFirstStepsTitle => 'पहिली पावले';

  @override
  String get milestoneFirstStepsSubtitle => 'आधार न घेता चालणे';

  @override
  String get trackerAppBarTitle => 'बेबी ट्रॅकर';

  @override
  String get trackerAppBarSubtitle => 'ट्रॅक · काळजी · वाढ';

  @override
  String get trackerLogsButton => 'लॉग्स';

  @override
  String get trackerUndoButton => 'पूर्ववत करा';

  @override
  String get trackerSectionFeed => 'आहार';

  @override
  String trackerCountToday(int count) {
    return 'आज $count';
  }

  @override
  String get trackerBreastfeedingHeading => 'स्तनपान';

  @override
  String get trackerBottleSolidHeading => 'बाटली व घन आहार';

  @override
  String get updateRequiredTitle => 'One Baby अपडेट करा';

  @override
  String get updateRequiredBody =>
      'ही आवृत्ती जुनी आहे. One Baby वापरत राहण्यासाठी कृपया अपडेट करा — फक्त एक क्षण लागेल.';

  @override
  String get updateRequiredButton => 'आता अपडेट करा';

  @override
  String get updateRequiredStoreError =>
      'स्टोअर उघडता आले नाही. कृपया Google Play वर One Baby शोधा.';

  @override
  String get trackerBreastfeedingLeft => 'स्तनपान\nडावी बाजू';

  @override
  String get trackerBreastfeedingRight => 'स्तनपान\nउजवी बाजू';

  @override
  String get trackerTapToStop => 'थांबवण्यासाठी टॅप करा';

  @override
  String get trackerTapToStart => 'सुरू करण्यासाठी टॅप करा';

  @override
  String get trackerTapToLog => 'नोंद करण्यासाठी टॅप करा';

  @override
  String get trackerLabelBottle => 'बाटली';

  @override
  String get trackerLabelSolidFood => 'घन आहार';

  @override
  String get trackerLabelSolid => 'घन';

  @override
  String get trackerLabelDiaper => 'डायपर';

  @override
  String get trackerLabelSleep => 'झोप';

  @override
  String get trackerLabelPump => 'पंप';

  @override
  String get trackerLabelTemperature => 'तापमान';

  @override
  String get trackerPumpUppercase => 'पंप';

  @override
  String get trackerPumpingInProgress => 'पंपिंग सुरू आहे...';

  @override
  String get trackerDiaperUppercase => 'डायपर';

  @override
  String get trackerSleepUppercase => 'झोप';

  @override
  String get trackerAwake => 'जागे';

  @override
  String get trackerSleepingEllipsis => 'झोपले आहे...';

  @override
  String get trackerBabyIsSleepingNow => 'बाळ आता झोपले आहे';

  @override
  String get trackerBabyIsCurrentlyAwake => 'बाळ सध्या जागे आहे';

  @override
  String get trackerStartSleepButton => 'झोप सुरू करा';

  @override
  String get trackerStopSleepButton => 'झोप थांबवा';

  @override
  String get trackerGrowthUppercase => 'वाढ';

  @override
  String get trackerGrowthMetricWeight => 'वजन';

  @override
  String get trackerGrowthMetricHeight => 'उंची';

  @override
  String get trackerGrowthMetricHead => 'डोके';

  @override
  String get trackerHeadCircumference => 'डोक्याचा घेर';

  @override
  String get trackerLatestEntry => 'नवीनतम नोंद';

  @override
  String get trackerTemperatureUppercase => 'तापमान';

  @override
  String get trackerTempStatusLow => 'कमी';

  @override
  String get trackerTempStatusHigh => 'जास्त';

  @override
  String get trackerTempStatusNormal => 'सामान्य';

  @override
  String get trackerDiaperWet => 'ओले';

  @override
  String get trackerDiaperDirty => 'घाण';

  @override
  String get trackerDiaperMixed => 'मिश्र';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label नोंदवले';
  }

  @override
  String get trackerSleepDiscardedTooShort => 'खूप कमी वेळ — झोप नोंदवली नाही';

  @override
  String get trackerLogSyncFailedError =>
      'फक्त या डिव्हाइसवर सेव्ह झाले — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get trackerSleepStarted => 'झोप सुरू झाली';

  @override
  String get trackerPumpStarted => 'पंपिंग सुरू झाली';

  @override
  String trackerBreastSideStarted(String side) {
    return 'स्तन $side सुरू झाले';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'स्तन $side';
  }

  @override
  String get trackerPumpSessionLabel => 'पंपिंग सत्र';

  @override
  String get trackerSleepStreamLabel => 'झोप सत्र';

  @override
  String get trackerStopButton => 'थांबवा';

  @override
  String get trackerLogAFeedTitle => 'आहाराची नोंद करा';

  @override
  String get trackerPickLoggingCategory => 'नोंदणी श्रेणी निवडा';

  @override
  String get trackerStartLeft => 'डावीकडून सुरू करा';

  @override
  String get trackerStartRight => 'उजवीकडून सुरू करा';

  @override
  String get trackerEnterVolume => 'प्रमाण प्रविष्ट करा';

  @override
  String get trackerFoodName => 'अन्नाचे नाव';

  @override
  String get trackerBottleFeedTitle => 'बाटलीने दूध पाजणे';

  @override
  String get trackerHowMuchDidBabyDrink => 'बाळाने किती दूध प्यायले?';

  @override
  String get trackerCancelButton => 'रद्द करा';

  @override
  String get trackerManualFeedTitle => 'आहार जोडा';

  @override
  String get trackerManualFeedSubtitle => 'आधी झालेला आहार नोंदवा';

  @override
  String get trackerStartOrManualSubtitle => 'हे कसे नोंदवायचे?';

  @override
  String get trackerStartTimerLabel => 'टाइमर सुरू करा';

  @override
  String get trackerStartTimerHint => 'आतापासून लाइव्ह ट्रॅक करा';

  @override
  String get trackerEnterManuallyLabel => 'स्वतः नोंदवा';

  @override
  String get trackerEnterManuallyHint => 'आधी झाले — वेळ निवडा';

  @override
  String get trackerManualPumpTitle => 'पंप जोडा';

  @override
  String get trackerManualPumpSubtitle => 'आधी झालेले पंप सत्र नोंदवा';

  @override
  String get trackerManualSleepTitle => 'झोप जोडा';

  @override
  String get trackerManualSleepSubtitle => 'आधी झालेली झोप नोंदवा';

  @override
  String trackerManualStartedAt(String time) {
    return '$time ला सुरू';
  }

  @override
  String get trackerManualToday => 'आज';

  @override
  String get trackerManualMinutesSuffix => 'मिनिटे';

  @override
  String get trackerManualLogButton => 'नोंदवा';

  @override
  String get trackerManualDurationError =>
      '1 ते 1440 मिनिटांदरम्यान कालावधी द्या';

  @override
  String get trackerSaveDataButton => 'डेटा जतन करा';

  @override
  String get trackerEnterVolumeRangeError =>
      '१ ते ५०० मिली दरम्यान प्रमाण प्रविष्ट करा';

  @override
  String get trackerSolidFoodTitle => 'घन आहार';

  @override
  String get trackerWhatDidBabyEat => 'बाळाने काय खाल्ले?';

  @override
  String get trackerSolidFoodHint => 'उदा. केळीचे प्युरी, लापशी';

  @override
  String get trackerSaveLogButton => 'लॉग जतन करा';

  @override
  String get trackerDiaperChangeTitle => 'डायपर बदलणे';

  @override
  String get trackerWhatKindWasIt => 'ते कोणत्या प्रकारचे होते?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'पंपिंग सत्र पूर्ण';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'तुम्ही किती पंप केले? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'प्रमाण वगळा';

  @override
  String get trackerConfirmSaveButton => 'जतन करण्याची पुष्टी करा';

  @override
  String get trackerLogGrowthTitle => 'वाढीची नोंद करा';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'तुम्ही कोणते मोजमाप जोडत आहात?';

  @override
  String get trackerSaveButton => 'जतन करा';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo आणि $hi $unit दरम्यान $metric प्रविष्ट करा';
  }

  @override
  String get trackerLogTemperatureTitle => 'तापमानाची नोंद करा';

  @override
  String get trackerWhatsBabysTemperature => 'बाळाचे तापमान किती आहे?';

  @override
  String get trackerLogTemperatureButton => 'तापमान नोंदवा';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo आणि $hi °$unit दरम्यान तापमान प्रविष्ट करा';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'रडण्याचे विश्लेषण';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'एआय इनसाइट्ससह बाळाचे रडणे समजून घ्या';

  @override
  String get homeSlideCryAnalyzerButton => 'आता विश्लेषण करा';

  @override
  String get homeSlideHealthRecordTitle => 'बाळाची आरोग्य नोंद';

  @override
  String get homeSlideTrackerTitle => 'बेबी ट्रॅकर';

  @override
  String get homeQuickToolDietChart => 'आहार तक्ता';

  @override
  String get homeQuickToolSounds => 'आवाज';

  @override
  String get homeQuickToolVaccination => 'लसीकरण';

  @override
  String get homeQuickToolCommunity => 'कम्युनिटी';

  @override
  String get homeQuickToolMilestones => 'महत्त्वाचे टप्पे';

  @override
  String get homeQuickToolMemories => 'आठवणी';

  @override
  String get homeGreetingHello => 'नमस्कार,';

  @override
  String get homeDefaultBabyName => 'तुमचे बाळ';

  @override
  String get homeWelcomeGreeting => 'स्वागत आहे 👋';

  @override
  String get homeSleepPredictionTitle => 'झोपेचा अंदाज';

  @override
  String get homeSleepPredictionPromptDefault =>
      'तुमच्या बाळाच्या पुढच्या झोपेच्या वेळेचा अचूक अंदाज घ्या.';

  @override
  String get homeViewSleepPredictionButton => 'झोपेचा अंदाज पहा';

  @override
  String get homeSmartToolsSectionTitle => 'स्मार्ट टूल्स';

  @override
  String get homeSectionViewAll => 'सर्व पहा';

  @override
  String get homeTodaysRhythmTitle => 'आजचे वेळापत्रक';

  @override
  String get homeTimeAxis12Am => '१२ AM';

  @override
  String get homeTimeAxis6Am => '६ AM';

  @override
  String get homeTimeAxis12Pm => '१२ PM';

  @override
  String get homeTimeAxis6Pm => '६ PM';

  @override
  String get homeQuickLogSectionTitle => 'क्विक लॉग';

  @override
  String get homeQuickLogFeedTitle => 'आहार';

  @override
  String get homeQuickLogSleepTitle => 'झोप';

  @override
  String get homeQuickLogPumpTitle => 'पंप';

  @override
  String get homeQuickLogDiaperTitle => 'डायपर';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वेळा',
      one: '१ वेळ',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुलक्या',
      one: '१ डुलकी',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'आजची टीप';

  @override
  String get homeOpenFullTrackerButton => 'पूर्ण ट्रॅकर उघडा →';

  @override
  String get homeLogAFeedSheetTitle => 'आहाराची नोंद करा';

  @override
  String get homeFeedOptionBreastLeft => 'स्तनपान — डावी बाजू';

  @override
  String get homeFeedLabelBreastLeft => 'स्तन डावी बाजू';

  @override
  String get homeFeedOptionBreastRight => 'स्तनपान — उजवी बाजू';

  @override
  String get homeFeedLabelBreastRight => 'स्तन उजवी बाजू';

  @override
  String get homeFeedOptionBottle => 'बाटली — मिली प्रविष्ट करा';

  @override
  String get homeBottleFeedSheetTitle => 'बाटलीने दूध पाजणे';

  @override
  String get homeFeedLabelBottle => 'बाटली';

  @override
  String get homeFeedOptionSolid => 'घन आहार — नाव प्रविष्ट करा';

  @override
  String get homeSolidFoodSheetTitle => 'घन आहार';

  @override
  String get homeSolidFoodHint => 'उदा. केळीचे प्युरी';

  @override
  String get homeFeedLabelSolid => 'घन आहार';

  @override
  String get homeLogPumpingSheetTitle => 'पंपिंगची नोंद करा';

  @override
  String get homePumpLabel => 'पंप';

  @override
  String get homeLogDiaperSheetTitle => 'डायपर बदलण्याची नोंद करा';

  @override
  String get homeDiaperKindWet => 'ओले';

  @override
  String get homeDiaperKindDirty => 'घाण';

  @override
  String get homeDiaperKindMixed => 'मिश्र';

  @override
  String get homeDiaperLabel => 'डायपर';

  @override
  String get homeAmountVolumeError =>
      '१ ते ५०० मिली दरम्यान प्रमाण प्रविष्ट करा';

  @override
  String get homeGenericSaveButton => 'जतन करा';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note नोंदवले';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label नोंदवले';
  }

  @override
  String get homeTipDailyRoutine =>
      'बाळाला लवकर झोपायला मदत करण्यासाठी झोपण्यापूर्वीची दिनचर्या पाळा.';

  @override
  String get homeTipTummyTime =>
      'जागे असताना पोटावर झोपवल्याने मानेचे आणि खांद्याचे स्नायू मजबूत होतात.';

  @override
  String get homeTipHungerCues =>
      'भुकेच्या सुरुवातीच्या संकेतांना प्रतिसाद द्या — रडण्यापूर्वी बाळ हात चोखणे किंवा तोंड हलवणे असे संकेत देते.';

  @override
  String get homeTipDimRoom =>
      'रात्री शांत आणि अंधारलेली खोली बाळाला दिवस आणि रात्र यातला फरक ओळखण्यास मदत करते.';

  @override
  String get homeTipTalkSing =>
      'बाळाशी बोला आणि गाणी म्हणा — यामुळे पहिल्या दिवसापासून भाषेचा विकास होतो.';

  @override
  String get homeTipBurping =>
      'गॅस कमी करण्यासाठी प्रत्येक आहारानंतर आणि मध्ये बाळाला ढेकर काढायला लावा.';

  @override
  String get homeTipWakeWindows =>
      'जागे राहण्याचा कालावधी पहा: जास्त थकलेले बाळ झोपायला संघर्ष करते.';

  @override
  String get homeTipSkinToSkin =>
      'त्वचेचा स्पर्श बाळाला शांत करतो आणि तापमान नियंत्रित करण्यास मदत करतो.';

  @override
  String get homeTipSterilise =>
      'प्रत्येक आहार तयार करण्यापूर्वी बाटल्या निर्जंतुक करा आणि हात धुवा.';

  @override
  String get homeTipWetDiapers =>
      'ओल्या डायपरचा मागोवा घ्या — दिवसातून ६ किंवा अधिक ओले डायपर म्हणजे बाळ व्यवस्थित दूध पीत आहे.';

  @override
  String get homeTipCereal =>
      'बालरोगतज्ज्ञांच्या सल्ल्याशिवाय बाटलीमध्ये कधीही तृणधान्ये (सेरेलॅक) घालू नका.';

  @override
  String get homeTipReadDaily =>
      'बाळाला रोज वाचून दाखवा — नवजात बालकांनाही तुमच्या आवाजाचा लय आवडतो.';

  @override
  String get homeTipOneFoodAtATime =>
      'एक वेळी एकच नवीन पदार्थ द्या आणि पुढचा पदार्थ देण्यापूर्वी ३ दिवस थांबा.';

  @override
  String get homeTipBareCrib =>
      'झोपण्यासाठी सुरक्षित जागा ठेवा: उशी, ब्लँकेट किंवा खेळणी ठेवू नका.';

  @override
  String get bottomNavHome => 'होम';

  @override
  String get bottomNavCry => 'रडणे';

  @override
  String get bottomNavQuickLog => 'क्विक लॉग';

  @override
  String get bottomNavReminders => 'रिमाइंडर';

  @override
  String get bottomNavProfile => 'प्रोफाइल';

  @override
  String get phoneOtpInvalidNumber => 'वैध १०-अंकी मोबाईल नंबर प्रविष्ट करा';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'कोड +९१ $phone वर पाठवला आहे';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'कोड प्रविष्ट करा';

  @override
  String get phoneOtpLoginTitle => 'फोनद्वारे लॉगिन करा';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'आम्ही +९१ $phone वर ६-अंकी कोड पाठवला आहे';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'तुमचा नंबर सत्यापित करण्यासाठी आम्ही तुम्हाला ६-अंकी कोड पाठवू.';

  @override
  String get phoneOtpMobileNumberHint => 'मोबाईल नंबर';

  @override
  String get phoneOtpSendCodeButton => 'कोड पाठवा';

  @override
  String get phoneOtpVerifyContinueButton => 'सत्यापित करा आणि सुरू ठेवा';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds सेकंदात पुन्हा कोड पाठवा';
  }

  @override
  String get phoneOtpResendCodeButton => 'कोड पुन्हा पाठवा';

  @override
  String get phoneOtpChangeNumberButton => 'नंबर बदला';

  @override
  String get authEnterEmailFirst =>
      'तुमचा ईमेल वर प्रविष्ट करा, त्यानंतर \'पासवर्ड विसरलात\' वर टॅप करा.';

  @override
  String get authResetLinkSentIfExists =>
      'जर त्या ईमेलसाठी खाते अस्तित्वात असेल, तर रिसेट लिंक पाठवली गेली आहे.';

  @override
  String get authResetEmailFailed =>
      'रिसेट ईमेल पाठवता आला नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get authYourNameLabel => 'तुमचे नाव';

  @override
  String get authYourNameHint => 'उदा. प्रिया शर्मा';

  @override
  String get authNameRequiredError => 'नाव आवश्यक आहे';

  @override
  String get authEmailAddressLabel => 'ईमेल पत्ता';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'ईमेल आवश्यक आहे';

  @override
  String get authEmailInvalidError => 'वैध ईमेल प्रविष्ट करा';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get authPasswordHint => 'किमान ६ अक्षरे';

  @override
  String get authPasswordRequiredError => 'पासवर्ड आवश्यक आहे';

  @override
  String get authPasswordTooShortError => 'पासवर्ड किमान ८ अक्षरांचा असावा';

  @override
  String get authPasswordComplexityError =>
      'पासवर्डमध्ये एक अक्षर आणि एक अंक असावा';

  @override
  String get authForgotPasswordLink => 'पासवर्ड विसरलात?';

  @override
  String get authSignInButton => 'साइन इन';

  @override
  String get authSignUpButton => 'साइन अप';

  @override
  String get authOrContinueWith => 'किंवा यासह सुरू ठेवा';

  @override
  String get authSocialGoogle => 'गूगल';

  @override
  String get authSocialPhone => 'फोन';

  @override
  String get authSocialApple => 'अ‍ॅपल';

  @override
  String get authNoAccountPrompt => 'खाते नाही का? ';

  @override
  String get authHaveAccountPrompt => 'आधीच खाते आहे का? ';

  @override
  String get authContinueAsDemo => 'डेमो म्हणून सुरू ठेवा';

  @override
  String get authGoogleSignInUnavailable =>
      'Google साइन-इन अनुपलब्ध — कॉन्फिगरेशन गहाळ आहे.';

  @override
  String get authGoogleSignInFailed =>
      'Google साइन-इन अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get authAppleSignInFailed =>
      'Apple साइन-इन अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get babyDetailsPhotoPickerError => 'फोटो पिकर उघडता आला नाही';

  @override
  String get babyDetailsSelectDobError =>
      'कृपया तुमच्या बाळाची जन्मतारीख निवडा';

  @override
  String get babyDetailsSelectGenderError => 'कृपया तुमच्या बाळाचे लिंग निवडा';

  @override
  String get babyDetailsDefaultBabyName => 'तुमचे बाळ';

  @override
  String get babyDetailsSaveError =>
      'जतन करता आले नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get babyDetailsAppBarTitle => 'तुमच्या बाळाबद्दल सांगा';

  @override
  String get babyDetailsAppBarSubtitle =>
      'तुमच्या बाळाचा प्रवास वैयक्तिकृत करूया';

  @override
  String get babyDetailsNameLabel => 'बाळाचे नाव (पर्यायी)';

  @override
  String get babyDetailsNameHint => 'मिला';

  @override
  String get babyDetailsBirthDateLabel => 'जन्मतारीख';

  @override
  String get babyDetailsSelectDatePlaceholder => 'तारीख निवडा';

  @override
  String get babyDetailsGenderLabel => 'लिंग';

  @override
  String get babyDetailsGenderBoy => 'मुलगा';

  @override
  String get babyDetailsGenderGirl => 'मुलगी';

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
  String get babyDetailsDimensionsLabel => 'परिमाणे';

  @override
  String get babyDetailsOptionalTag => '(पर्यायी)';

  @override
  String get babyDetailsHeightLabel => 'उंची';

  @override
  String get babyDetailsWeightLabel => 'वजन';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'डोक्याचा घेर';

  @override
  String get babyDetailsUnitCm => 'सेमी';

  @override
  String get babyDetailsUnitKg => 'किग्रॅ';

  @override
  String get babyDetailsUnitLbs => 'पौंड';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'सर्व तपशील जतन करा';

  @override
  String get babyDetailsSkipButton => 'आत्तासाठी वगळा';

  @override
  String get languageChooseYourLanguageTitle => 'तुमची भाषा निवडा';

  @override
  String get languageChangeAnytimeInSettings =>
      'तुम्ही हे सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get languageSearchHint => 'भाषा शोधा';

  @override
  String get languageNoLanguagesFound => 'कोणतीही भाषा सापडली नाही';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'वेगळ्या कीवर्डसह शोधण्याचा प्रयत्न करा';

  @override
  String get languageRecommendedSectionTitle => 'शिफारस केलेले';

  @override
  String get languageIndianLanguagesSectionTitle => 'भारतीय भाषा';

  @override
  String languageCountLanguages(int count) {
    return '$count भाषा';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'देशाच्या भाषा';

  @override
  String languageCountCountries(int count) {
    return '$count देश';
  }

  @override
  String get languageShowLess => 'कमी दाखवा';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count अधिक भाषा';
  }

  @override
  String get languageIndianLanguagesLabel => 'भारतीय भाषा';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count अधिक देश';
  }

  @override
  String get languageCountryLanguagesLabel => 'देशाच्या भाषा';

  @override
  String get languageContinueButton => 'सुरू ठेवा';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'अधिक भारतीय भाषा';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'अतिरिक्त भारतीय भाषा लवकरच उपलब्ध होतील!';

  @override
  String get languageMoreCountriesDialogTitle => 'अधिक देश';

  @override
  String get languageMoreCountriesDialogBody =>
      'अतिरिक्त देश लवकरच उपलब्ध होतील!';

  @override
  String get languageOkButton => 'ठीक आहे';

  @override
  String get adminTabDashboard => 'डॅशबोर्ड';

  @override
  String get adminTabUsers => 'वापरकर्ते';

  @override
  String get adminTabMessages => 'संदेश';

  @override
  String get adminTabPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminTabSamples => 'नमुने';

  @override
  String get adminTabTools => 'टूल्स';

  @override
  String get adminPanelTitle => 'अ‍ॅडमिन पॅनेल';

  @override
  String get adminNoAccessTitle => 'प्रवेश नाही';

  @override
  String get adminAccessRequiredBody => 'अ‍ॅडमिन प्रवेश आवश्यक आहे';

  @override
  String get adminStatTotalUsers => 'एकूण वापरकर्ते';

  @override
  String get adminStatActiveUsers => 'सक्रिय वापरकर्ते';

  @override
  String get adminStatMessages => 'संदेश';

  @override
  String get adminStatCryAnalyses => 'रडण्याचे विश्लेषण';

  @override
  String get adminStatPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminStatCrySamples => 'रडण्याचे नमुने';

  @override
  String get adminDashboardHeading => 'अ‍ॅडमिन डॅशबोर्ड';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby प्लॅटफॉर्म विहंगावलोकन';

  @override
  String get adminPlatformStatsHeading => 'प्लॅटफॉर्म सांख्यिकी';

  @override
  String get adminSearchUsersHint => 'वापरकर्ते शोधा...';

  @override
  String get adminFilterAll => 'सर्व';

  @override
  String get adminFilterAdmins => 'अ‍ॅडमिन्स';

  @override
  String get adminFilterUsers => 'वापरकर्ते';

  @override
  String get adminFilterBanned => 'बॅन केलेले';

  @override
  String get adminNoUsersFound => 'वापरकर्ते सापडले नाहीत';

  @override
  String adminErrorWithMessage(String message) {
    return 'त्रुटी: $message';
  }

  @override
  String get adminDeleteUserTitle => 'वापरकर्ता हटवा';

  @override
  String adminDeleteUserBody(String name) {
    return '$name ला हटवायचे आहे का? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get adminCancelButton => 'रद्द करा';

  @override
  String get adminDeleteButton => 'हटवा';

  @override
  String get adminUnknownLabel => 'अज्ञात';

  @override
  String get adminBadgeAdmin => 'अ‍ॅडमिन';

  @override
  String get adminBadgeBanned => 'बॅन केलेले';

  @override
  String get adminMakeAdminAction => 'अ‍ॅडमिन बनवा';

  @override
  String get adminRemoveAdminAction => 'अ‍ॅडमिन काढा';

  @override
  String get adminUnbanUserAction => 'बॅन काढा';

  @override
  String get adminBanUserAction => 'बॅन करा';

  @override
  String adminSelectedCount(int count) {
    return '$count निवडले';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count संदेश';
  }

  @override
  String get adminSelectAction => 'निवडा';

  @override
  String get adminNoMessages => 'संदेश नाहीत';

  @override
  String get adminDeleteMessageTitle => 'संदेश हटवा';

  @override
  String get adminDeleteMessageBody =>
      'हा संदेश हटवायचा आहे का? हे पूर्ववत करता येणार नाही.';

  @override
  String get adminDeleteMessagesTitle => 'संदेश हटवा';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count संदेश हटवायचे आहेत का?';
  }

  @override
  String get adminBadgeAi => 'एआय';

  @override
  String get adminBadgeUser => 'वापरकर्ता';

  @override
  String adminPromptsCount(int count) {
    return '$count प्रॉम्प्ट्स';
  }

  @override
  String get adminNewButton => 'नवीन';

  @override
  String get adminNoPrompts => 'प्रॉम्प्ट्स नाहीत';

  @override
  String get adminEditPromptTitle => 'प्रॉम्प्ट संपादित करा';

  @override
  String get adminNewPromptTitle => 'नवीन प्रॉम्प्ट';

  @override
  String get adminNameFieldLabel => 'नाव';

  @override
  String get adminContentFieldLabel => 'सामग्री';

  @override
  String get adminSaveButton => 'जतन करा';

  @override
  String get adminDeletePromptTitle => 'प्रॉम्प्ट हटवा';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" हटवायचे आहे का?';
  }

  @override
  String get adminThisPromptFallback => 'हा प्रॉम्प्ट';

  @override
  String get adminUntitledLabel => 'शीर्षकहीन';

  @override
  String get adminBadgeActive => 'सक्रिय';

  @override
  String adminSamplesCount(int count) {
    return '$count नमुने';
  }

  @override
  String get adminNoCrySamples => 'रडण्याचे नमुने नाहीत';

  @override
  String get adminEditSampleTitle => 'नमुना संपादित करा';

  @override
  String get adminNewCrySampleTitle => 'नवीन रडण्याचा नमुना';

  @override
  String get adminLabelFieldHint => 'लेबल (उदा. भूक)';

  @override
  String get adminAudioUrlFieldLabel => 'ऑडिओ URL';

  @override
  String get adminNotesFieldLabel => 'नोट्स';

  @override
  String get adminDeleteSampleTitle => 'नमुना हटवा';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" हटवायचे आहे का?';
  }

  @override
  String get adminThisSampleFallback => 'हा नमुना';

  @override
  String get adminToggleToolVisibilityBody =>
      'सर्व वापरकर्त्यांसाठी टूल दृश्यमानता टॉगल करा';

  @override
  String get adminHiddenToolsSaved => 'लपवलेली टूल्स जतन केली';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'लपवलेली टूल्स जतन करण्यात अयशस्वी: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'रडण्याचे विश्लेषण';

  @override
  String get adminDefaultToolSleepTracker => 'झोप ट्रॅकर';

  @override
  String get adminDefaultToolDailyTracker => 'दैनंदिन ट्रॅकर';

  @override
  String get adminDefaultToolVaccination => 'लसीकरण';

  @override
  String get adminDefaultToolReminders => 'रिमाइंडर';

  @override
  String get adminDefaultToolMemories => 'आठवणी';

  @override
  String get adminDefaultToolCommunity => 'कम्युनिटी';

  @override
  String get adminDefaultToolSoothingSounds => 'शांत करणारे आवाज';

  @override
  String get adminDefaultToolTipsAdvice => 'टिप्स आणि सल्ला';

  @override
  String get adminDefaultToolWaterTracker => 'पाणी ट्रॅकर';

  @override
  String get notificationsScreenTitle => 'सूचना';

  @override
  String get notificationsTimeJustNow => 'आत्ताच';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes मिनिटांपूर्वी';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours तासांपूर्वी';
  }

  @override
  String get notificationsTimeYesterday => 'काल';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days दिवसांपूर्वी';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks आठवड्यांपूर्वी';
  }

  @override
  String get notificationsEmptyTitle => 'अजून कोणतीही सूचना नाही';

  @override
  String get notificationsEmptyBody =>
      'तुम्ही सर्व अपडेट्स पाहिले आहेत! आम्ही तुम्हाला रिमाइंडर, टप्पे आणि उपयुक्त टिप्सबद्दल सूचित करू.';

  @override
  String get notificationsSetReminderButton => 'रिमाइंडर सेट करा';

  @override
  String get notificationsErrorTitle => 'सूचना लोड करता आल्या नाहीत';

  @override
  String get notificationsErrorBody =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get notificationsTryAgainButton => 'पुन्हा प्रयत्न करा';

  @override
  String get communityScreenTitle => 'कम्युनिटी';

  @override
  String get communityCategoryZeroToThreeMonths => '०-३ महिने';

  @override
  String get communityCategoryThreeToSixMonths => '३-६ महिने';

  @override
  String get communityCategorySixToTwelveMonths => '६-१२ महिने';

  @override
  String get communityCategorySleep => 'झोप';

  @override
  String get communityLoadError => 'कम्युनिटी लोड करता आली नाही';

  @override
  String get communityComposerHint => 'काहीतरी टाईप करा...';

  @override
  String get communityPostFailed => 'पोस्ट करता आली नाही — पुन्हा प्रयत्न करा';

  @override
  String get communityHideReplies => 'प्रत्युत्तरे लपवा';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अधिक प्रत्युत्तरे पहा',
      one: '१ अधिक प्रत्युत्तर पहा',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'पालक';

  @override
  String get communityMenuDelete => 'पोस्ट हटवा';

  @override
  String get communityMenuReport => 'पोस्टची तक्रार करा';

  @override
  String get communityMenuBlock => 'या वापरकर्त्याला ब्लॉक करा';

  @override
  String get communityDeleteConfirmTitle => 'ही पोस्ट हटवायची?';

  @override
  String get communityReportedToast =>
      'तक्रार केल्याबद्दल धन्यवाद. आम्ही ही पोस्ट तपासू.';

  @override
  String get communityBlockedToast =>
      'आता तुम्हाला या वापरकर्त्याच्या पोस्ट दिसणार नाहीत.';

  @override
  String get communityRulesTitle => 'समुदायाचे नियम';

  @override
  String get communityRulesBody =>
      'ही पालकांसाठी एक प्रेमळ आणि आधार देणारी जागा आहे. पोस्ट करून, तुम्ही अपमानास्पद, द्वेषपूर्ण, लैंगिक किंवा त्रास देणारा मजकूर किंवा स्पॅम शेअर न करण्यास सहमती देता. हे नियम मोडणाऱ्या पोस्ट काढून टाकल्या जातात, आणि नियम मोडणाऱ्या कोणाचीही तुम्ही तक्रार करू शकता किंवा त्यांना ब्लॉक करू शकता.';

  @override
  String get communityRulesAgree => 'मी सहमत आहे';

  @override
  String get communityPostRejected =>
      'तुमच्या पोस्टमध्ये अशी भाषा आहे जिला इथे परवानगी नाही. कृपया ती बदलून पुन्हा प्रयत्न करा.';

  @override
  String get communityRetryButton => 'पुन्हा प्रयत्न करा';

  @override
  String get communityEmptyState =>
      'येथे अजून कोणतीही पोस्ट नाही. सर्वात आधी नमस्कार म्हणा!';

  @override
  String get searchScreenHint => 'टूल्स, टिप्स, स्क्रीन शोधा...';

  @override
  String get searchEmptyStateTitle => 'तुम्ही काय शोधत आहात?';

  @override
  String get searchEmptyStateSubtitle =>
      'टूल्स, स्क्रीन आणि उपयुक्त टिप्स एकाच ठिकाणी शोधा.';

  @override
  String get searchSuggestionSleep => 'झोप';

  @override
  String get searchSuggestionFeed => 'आहार';

  @override
  String get searchSuggestionCry => 'रडणे';

  @override
  String get searchSuggestionVaccine => 'लस';

  @override
  String get searchSuggestionSounds => 'आवाज';

  @override
  String get searchSuggestionTips => 'टिप्स';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" साठी कोणतेही निकाल नाहीत';
  }

  @override
  String get searchNoResultsHint =>
      'वेगळे कीवर्ड वापरून पहा किंवा सर्व टूल्स ब्राउझ करा.';

  @override
  String get searchBrowseAllToolsButton => 'सर्व टूल्स ब्राउझ करा';

  @override
  String get searchItemCryAnalyzerTitle => 'रडण्याचे विश्लेषण';

  @override
  String get searchItemCryAnalyzerSubtitle => 'बाळाचे रडणे कशासाठी आहे ते ओळखा';

  @override
  String get searchItemSleepTrackerTitle => 'झोप ट्रॅकर';

  @override
  String get searchItemSleepTrackerSubtitle => 'प्रत्येक झोप सत्राची नोंद करा';

  @override
  String get searchItemSleepAnalysisTitle => 'झोप विश्लेषण';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'झोपेच्या डेटावरून चार्ट्स आणि इनसाइट्स';

  @override
  String get searchItemSleepPredictionTitle => 'झोपेचा अंदाज';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'एआय-आधारित पुढच्या झोपेचा अंदाज';

  @override
  String get searchItemFeedTrackerTitle => 'आहार ट्रॅकर';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'बाटली, घन आहार आणि पाण्याचा मागोवा घ्या';

  @override
  String get searchItemBreastfeedingTitle => 'स्तनपान';

  @override
  String get searchItemBreastfeedingSubtitle => 'स्तनपान सत्रांची वेळ आणि नोंद';

  @override
  String get searchItemWaterTrackerTitle => 'पाणी ट्रॅकर';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'दैनंदिन पाणी आणि हायड्रेशनचे निरीक्षण करा';

  @override
  String get searchItemVaccinationTitle => 'लसीकरण';

  @override
  String get searchItemVaccinationSubtitle => 'लसीकरणाचे वेळापत्रक आणि मागोवा';

  @override
  String get searchItemDietChartTitle => 'आहार तक्ता';

  @override
  String get searchItemDietChartSubtitle => 'वयानुसार योग्य आहार';

  @override
  String get searchItemMemoriesTitle => 'आठवणी';

  @override
  String get searchItemMemoriesSubtitle =>
      'महत्त्वाचे टप्पे आणि खास क्षण जतन करा';

  @override
  String get searchItemSoundsTitle => 'आवाज';

  @override
  String get searchItemSoundsSubtitle => 'व्हाईट नॉइज आणि अंगाई गीते';

  @override
  String get searchItemTipsHelpTitle => 'टिप्स आणि मदत';

  @override
  String get searchItemTipsHelpSubtitle =>
      'वयानुसार पुराव्यावर आधारित पालकत्व टिप्स';

  @override
  String get searchItemMythBustersTitle => 'गैरसमज दूर करा';

  @override
  String get searchItemMythBustersSubtitle =>
      'बाळाच्या काळजीबद्दलचे सामान्य गैरसमज';

  @override
  String get searchItemHelpfulVideosTitle => 'उपयुक्त व्हिडिओ';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'आहार, झोप आणि अधिक विषयांवर क्युरेटेड व्हिडिओ';

  @override
  String get searchItemReassuranceTitle => 'आश्वासन';

  @override
  String get searchItemReassuranceSubtitle => 'नवीन पालकांसाठी सौम्य रिमाइंडर';

  @override
  String get searchItemCommunityTitle => 'कम्युनिटी';

  @override
  String get searchItemCommunitySubtitle => 'इतर पालकांशी जोडा आणि संवाद साधा';

  @override
  String get searchItemRemindersTitle => 'रिमाइंडर';

  @override
  String get searchItemRemindersSubtitle =>
      'आहार आणि औषधांसाठी कस्टम अलर्ट सेट करा';

  @override
  String get searchItemHealthRecordsTitle => 'आरोग्य नोंदी';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'तुमच्या बाळाच्या एनक्रिप्टेड आरोग्य नोंदी';

  @override
  String get searchItemMilestonesTitle => 'महत्त्वाचे टप्पे';

  @override
  String get searchItemMilestonesSubtitle => 'प्रत्येक लहान पाऊल साजरे करा';

  @override
  String get searchItemProfileTitle => 'प्रोफाइल';

  @override
  String get searchItemProfileSubtitle =>
      'तुमचे खाते सेटिंग्ज पहा आणि अपडेट करा';

  @override
  String get searchItemNotificationsTitle => 'सूचना';

  @override
  String get searchItemNotificationsSubtitle =>
      'तुमच्या अलीकडील सर्व सूचना पहा';

  @override
  String get ehrCategoryAll => 'सर्व';

  @override
  String get ehrCategoryDoctorVisit => 'डॉक्टर भेट';

  @override
  String get ehrCategoryPrescription => 'प्रिस्क्रिप्शन';

  @override
  String get ehrCategoryAllergy => 'ऍलर्जी';

  @override
  String get ehrCategoryLabResults => 'लॅब निकाल';

  @override
  String get ehrScreenTitle => 'आरोग्य नोंदी';

  @override
  String get ehrScreenSubtitle =>
      'तुमची आरोग्य माहिती सुरक्षितपणे व्यवस्थापित करा';

  @override
  String get ehrAddButton => 'जोडा';

  @override
  String get ehrDataProtectedBanner =>
      'तुमचा डेटा सुरक्षित आणि एनक्रिप्टेड आहे';

  @override
  String get ehrPrivacyFooterTitle => 'तुमची गोपनीयता, आमची प्राथमिकता';

  @override
  String get ehrPrivacyFooterBody =>
      'आम्ही तुमची आरोग्य माहिती खाजगी आणि सुरक्षित ठेवण्यासाठी इंडस्ट्री-स्टँडर्ड एनक्रिप्शन वापरतो.';

  @override
  String get ehrDeleteRecordTitle => 'नोंद हटवायची आहे का?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" काढायचे आहे का? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get ehrDeleteButton => 'हटवा';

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
  String get ehrNoMatchingRecordsTitle => 'जुळणाऱ्या नोंदी नाहीत';

  @override
  String get ehrNoRecordsYetTitle => 'अजून आरोग्य नोंदी नाहीत';

  @override
  String get ehrTryDifferentFilterBody => 'वेगळा श्रेणी फिल्टर निवडून पहा.';

  @override
  String get ehrEmptyStateBody =>
      'डॉक्टर भेटी, प्रिस्क्रिप्शन, ऍलर्जी आणि लॅब निकाल जोडा जेणेकरून ते पुढील भेटीच्या वेळी हाताशी असतील.';

  @override
  String get ehrAddFirstRecordButton => 'तुमची पहिली नोंद जोडा';

  @override
  String get ehrGalleryPermissionError =>
      'गॅलरी उघडता आली नाही — फोटो परवानगी तपासा';

  @override
  String get ehrFileTooLargeError => 'फाईल खूप मोठी आहे — कमाल ५ MB';

  @override
  String get ehrPickDocumentError => 'दस्तऐवज निवडता आला नाही';

  @override
  String get ehrTitleRequiredError => 'कृपया शीर्षक जोडा';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category साठी दस्तऐवज किंवा फोटो जोडा';
  }

  @override
  String get ehrNewRecordTitle => 'नवीन आरोग्य नोंद';

  @override
  String get ehrEditRecordTitle => 'नोंद संपादित करा';

  @override
  String get ehrTitleFieldLabel => 'शीर्षक';

  @override
  String get ehrTitleFieldHint => 'उदा. बालरोगतज्ज्ञ तपासणी';

  @override
  String get ehrCategoryFieldLabel => 'श्रेणी';

  @override
  String get ehrDateFieldLabel => 'तारीख';

  @override
  String get ehrDetailsFieldLabel => 'तपशील';

  @override
  String get ehrDetailsFieldHint => 'नोट्स, डोस, डॉक्टरांचे नाव इ.';

  @override
  String get ehrAttachmentRequiredLabel => 'संलग्नक (आवश्यक)';

  @override
  String get ehrAttachmentOptionalLabel => 'संलग्नक (पर्यायी)';

  @override
  String get ehrAttachedFileFallback => 'संलग्न फाईल';

  @override
  String get ehrPhotoButton => 'फोटो';

  @override
  String get ehrDocumentButton => 'दस्तऐवज';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'रडणे रेकॉर्ड करा आणि काही सेकंदात एआय-आधारित इनसाइट्स मिळवा.';

  @override
  String get cryAnalyzerConsentTitle => 'एआय-आधारित रडण्याचे विश्लेषण';

  @override
  String get cryAnalyzerConsentBody =>
      'आम्ही एक छोटा ऑडिओ क्लिप रेकॉर्ड करतो आणि आमच्या सुरक्षित सर्व्हरवर पाठवतो, जो रडण्याचे विश्लेषण करण्यासाठी OpenAI वापरतो.\n\n• ऑडिओ मेमरीमध्ये प्रक्रिया केला जातो आणि कधीही जतन केला जात नाही\n• फक्त निकाल (उदा. \"भूक लागली आहे\") तुमच्या इतिहासात ठेवला जातो\n• तुम्ही इतिहासातील नोंदी कधीही हटवू शकता';

  @override
  String get cryAnalyzerConsentCancelButton => 'रद्द करा';

  @override
  String get cryAnalyzerConsentContinueButton => 'सुरू ठेवा';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'आहार नोंदवला ✓';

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
      'दूध पाजा — स्तनपान किंवा बाटली, तुमचं बाळ नेहमी जे घेतं ते.';

  @override
  String get cryStepsHungry2 =>
      'भुकेच्या खुणांकडे लक्ष द्या, जसं तोंडाने शोधणं किंवा हात चोखणं.';

  @override
  String get cryStepsHungry3 => 'दूध पाजताना मध्ये आणि नंतर बाळाला ढेकर काढा.';

  @override
  String get cryStepsSleepy1 => 'दिवे मंद करा आणि खोली शांत ठेवा.';

  @override
  String get cryStepsSleepy2 => 'बाळाला जवळ धरा आणि हळूहळू झुलवा.';

  @override
  String get cryStepsSleepy3 => 'बाळ पेंगुळलेलं पण जागं असतानाच पाठीवर झोपवा.';

  @override
  String get cryStepsPain1 => 'डायपर तपासा आणि ओला किंवा घाण असल्यास बदला.';

  @override
  String get cryStepsPain2 =>
      'ढेकरासाठी बाळाला सरळ धरा, किंवा पोटावर हलकेच हात फिरवा.';

  @override
  String get cryStepsPain3 =>
      'बाळाला जास्त गरम किंवा थंड होत नाही आणि कपडे घट्ट नाहीत याची खात्री करा.';

  @override
  String get cryStepsAttention1 => 'बाळाला उचलून जवळ धरा.';

  @override
  String get cryStepsAttention2 =>
      'हळू आवाजात बोला किंवा गा आणि प्रेमाने डोळ्यांत पाहा.';

  @override
  String get cryStepsAttention3 =>
      'आजूबाजूला गर्दी किंवा आवाज असल्यास शांत खोलीत जा.';

  @override
  String get cryStepsUncertain1 => 'बाळाला जवळ धरा आणि हळुवारपणे शांत करा.';

  @override
  String get cryStepsUncertain2 =>
      'मूलभूत गोष्टी तपासा: डायपर, शेवटचं दूध आणि तापमान.';

  @override
  String get cryStepsUncertain3 =>
      'रडणं तुमच्या बाळासाठी असामान्य वाटल्यास बालरोगतज्ज्ञांना फोन करा.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'मायक्रोफोन प्रवेश बंद आहे. रडणे रेकॉर्ड करण्यासाठी सेटिंग्जमध्ये ते सक्षम करा.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'मायक्रोफोन परवानगी आवश्यक आहे.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'रेकॉर्डिंग सुरू करता आले नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'ते खूप कमी होते. किमान काही सेकंद रडणे रेकॉर्ड करा.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'मला रडण्याचा आवाज ऐकू आला नाही — बाळाच्या जवळ जा आणि पुन्हा प्रयत्न करा.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'रडण्याचे विश्लेषण करताना काहीतरी चूक झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get cryAnalyzerGenericError =>
      'काहीतरी चूक झाली. कृपया पुन्हा प्रयत्न करा.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'विश्लेषण करत आहे...';

  @override
  String get cryAnalyzerTapToRecord => 'रेकॉर्ड करण्यासाठी टॅप करा';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed से / $max से';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'तुमचे बाळ अधिक चांगल्या प्रकारे समजून घेण्यास आम्ही तुम्हाला मदत करण्यासाठी येथे आहोत.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'खाजगी';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'तुमचा डेटा सुरक्षित आणि खाजगी राहतो';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'विश्वासार्ह';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'पालकांद्वारे वापरले आणि आवडले';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'आज $count विश्लेषणे शिल्लक आहेत';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'अलीकडील विश्लेषणे';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% खात्री';
  }

  @override
  String get cryAnalyzerResultHmm => 'हम्म...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'सर्वोत्तम अंदाज $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'बाळ असे वाटते $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'रडणे पुरेसे स्पष्ट नव्हते — याला सुरुवात म्हणून घ्या आणि तुमच्या अंतर्ज्ञानावर विश्वास ठेवा.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'हे देखील असू शकते: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'जर हे रडणे सुरूच राहिले किंवा तुमच्या बाळासाठी असामान्य वाटत असेल, तर तुमच्या अंतर्ज्ञानावर विश्वास ठेवा आणि तुमच्या बालरोगतज्ज्ञांशी संपर्क साधा.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'आता काय करावे';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'त्यानंतरचा आहार नोंदवा';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'ट्रॅकरमध्ये झोप सुरू करा';

  @override
  String get cryAnalyzerFeedbackThanks => 'तुमच्या अभिप्रायाबद्दल धन्यवाद!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'हे बरोबर होते का?';

  @override
  String get cryAnalyzerListenAgainButton => 'पुन्हा ऐका';

  @override
  String get cryAnalyzerDoneButton => 'पूर्ण';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'हे मार्गदर्शन आहे, वैद्यकीय निदान नाही. · आज $count शिल्लक';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'हे मार्गदर्शन आहे, वैद्यकीय निदान नाही.';

  @override
  String get cryAnalyzerTryAgainButton => 'पुन्हा प्रयत्न करा';

  @override
  String get cryAnalyzerOpenSettingsButton => 'सेटिंग्ज उघडा';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'आत्ताच';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes मिनिटांपूर्वी';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours तासांपूर्वी';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days दिवसांपूर्वी';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'शेवटचे दूध पाजले:';

  @override
  String get memoriesScreenTitle => 'आठवणी';

  @override
  String get memoriesScreenSubtitle => 'प्रत्येक लहान क्षण जतन करा ⭐';

  @override
  String get memoriesAddMemoryButton => 'आठवण जोडा';

  @override
  String get memoriesDeleteConfirmTitle => 'आठवण हटवायची आहे का?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" काढायचे आहे का? हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get memoriesCancelButton => 'रद्द करा';

  @override
  String get memoriesDeleteButton => 'हटवा';

  @override
  String get memoriesDeletedToast => 'आठवण हटवली';

  @override
  String get memoriesDeleteFailedToast => 'आठवण हटवण्यात अयशस्वी';

  @override
  String get memoriesSavedToast => 'आठवण सुंदरपणे जतन केली!';

  @override
  String get memoriesSaveFailedToast =>
      'जतन करता आले नाही — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा';

  @override
  String get memoriesRetryButton => 'पुन्हा प्रयत्न करा';

  @override
  String get memoriesNoMemoriesYet =>
      'अजून कोणतीही आठवण जतन केलेली नाही. सुरू करण्यासाठी खाली टॅप करा!';

  @override
  String get memoriesGalleryPermissionError =>
      'गॅलरी उघडता आली नाही — फोटो परवानगी तपासा';

  @override
  String get memoriesTakePhoto => 'फोटो काढा';

  @override
  String get memoriesChooseFromGallery => 'गॅलरीमधून निवडा';

  @override
  String get memoriesCameraError =>
      'कॅमेरा उघडता आला नाही. तुम्ही गॅलरीमधून फोटो निवडू शकता.';

  @override
  String get memoriesTitleRequiredError => 'कृपया या आठवणीसाठी शीर्षक जोडा';

  @override
  String get memoriesAddNewMemoryTitle => 'नवीन आठवण जोडा';

  @override
  String get memoriesTapToAddPhoto => 'फोटो जोडण्यासाठी टॅप करा';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'फोटो तुमच्या खात्यासह सुरक्षितपणे साठवले जातात आणि फक्त तुम्हाला दिसतात. संवेदनशील माहिती असलेले फोटो टाळा.';

  @override
  String get memoriesTitleFieldLabel => 'शीर्षक *';

  @override
  String get memoriesTitleFieldHint => 'उदा. पहिले हसू, पहिली पावले...';

  @override
  String get memoriesNoteFieldLabel => 'नोट (पर्यायी)';

  @override
  String get memoriesNoteFieldHint => 'या खास क्षणाचे वर्णन करा...';

  @override
  String get memoriesSaveMemoryButton => 'आठवण जतन करा';

  @override
  String get memoriesEmptyTitle => 'तुमची पहिली आठवण जोडा';

  @override
  String get memoriesEmptyBody =>
      'फोटो किंवा व्हिडिओ जोडण्यासाठी\nवरील + बटणावर टॅप करा.';

  @override
  String get memoriesFeaturePrivateTitle => 'खाजगी आणि सुरक्षित';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'फक्त तुम्हीच तुमच्या आठवणी पाहू शकता.';

  @override
  String get memoriesFeatureBackupTitle => 'ऑटो बॅकअप';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'तुमच्या आठवणी आमच्याकडे सुरक्षित आहेत.';

  @override
  String get memoriesFeatureTimelineTitle => 'क्षण टाइमलाइन';

  @override
  String get memoriesFeatureTimelineSubtitle => 'तुमच्या बाळाची दररोज वाढ पहा.';

  @override
  String get memoriesSafeFooterTitle => 'तुमच्या आठवणी सुरक्षित आहेत';

  @override
  String get memoriesSafeFooterBody =>
      'आम्ही तुमच्या आठवणी खाजगी आणि सुरक्षित ठेवतो.';

  @override
  String get userProfileUpdatedSuccess => 'प्रोफाइल यशस्वीरित्या अपडेट केली!';

  @override
  String get userProfileEditTitle => 'प्रोफाइल संपादित करा';

  @override
  String get userProfileTapToChangePhoto => 'फोटो बदलण्यासाठी टॅप करा';

  @override
  String get userProfileDisplayNameLabel => 'प्रदर्शन नाव';

  @override
  String get userProfileYourNameHint => 'तुमचे नाव';

  @override
  String get userProfileEmailLabel => 'ईमेल';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'बदल जतन करा';

  @override
  String get userProfileEmptyNameError => 'प्रदर्शन नाव रिकामे असू शकत नाही';

  @override
  String get userProfileSaveFailedError =>
      'प्रोफाइल जतन करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get profileSetUpBabyDetailsFirst => 'प्रथम बाळाचे तपशील सेट करा';

  @override
  String get profilePhotoUpdated => 'फोटो अपडेट केला';

  @override
  String get profilePhotoUpdateFailed => 'फोटो अपडेट करता आला नाही';

  @override
  String get profileMetricWeight => 'वजन';

  @override
  String get profileMetricHeight => 'उंची';

  @override
  String get profileMetricHeadCircumference => 'डोक्याचा घेर';

  @override
  String get profileWeightHint => 'उदा. ५.२';

  @override
  String get profileHeightHint => 'उदा. ६२.०';

  @override
  String get profileHeadHint => 'उदा. ४०.०';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric अपडेट करा';
  }

  @override
  String get profileSignOutTitle => 'साइन आउट';

  @override
  String get profileSignOutConfirmBody => 'तुम्हाला खात्री आहे का?';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileWeightLabel => 'वजन';

  @override
  String get profileHeightLabel => 'उंची';

  @override
  String get profileHeadCircLabel => 'डोक्याचा घेर';

  @override
  String get profileEditBabyDetails => 'बाळाचे तपशील संपादित करा';

  @override
  String get profileEditBabyDetailsSubtitle => 'नाव, वाढदिवस, मोजमाप';

  @override
  String get profileNotifications => 'सूचना';

  @override
  String get profileNotificationsSubtitle => 'अलर्ट आणि आवाज';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileLanguageSubtitle => 'इंग्रजी (US)';

  @override
  String get profileSettings => 'सेटिंग्ज';

  @override
  String get profileSettingsSubtitle => 'सामान्य प्राधान्ये';

  @override
  String get addReminderScreenTitle => 'रिमाइंडर जोडा';

  @override
  String get addReminderScreenSubtitle => 'तुम्हाला काय जोडायचे आहे?';

  @override
  String get addReminderCategoryMedicineTitle => 'औषध';

  @override
  String get addReminderCategoryMedicineSubtitle => 'औषध रिमाइंडर सेट करा';

  @override
  String get addReminderCategoryFeedTitle => 'आहार';

  @override
  String get addReminderCategoryFeedSubtitle => 'आहार रिमाइंडर सेट करा';

  @override
  String get addReminderCategorySleepTitle => 'झोप';

  @override
  String get addReminderCategorySleepSubtitle =>
      'झोपेच्या वेळेचे रिमाइंडर सेट करा';

  @override
  String get addReminderCategoryDoctorTitle => 'डॉक्टर भेट';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'डॉक्टर भेटीचे रिमाइंडर सेट करा';

  @override
  String get addReminderCategoryCustomTitle => 'कस्टम';

  @override
  String get addReminderCategoryCustomSubtitle => 'कस्टम रिमाइंडर तयार करा';

  @override
  String get addReminderCategoryCustomDialogTitle => 'कस्टम रिमाइंडर';

  @override
  String get addReminderDialogTitle => 'रिमाइंडर जोडा';

  @override
  String get addReminderScheduleTitleLabel => 'रिमाइंडर शीर्षक';

  @override
  String get addReminderTitleRequiredError => 'शीर्षक आवश्यक आहे';

  @override
  String get addReminderDateLabel => 'तारीख';

  @override
  String get addReminderTimeLabel => 'वेळ';

  @override
  String get addReminderCustomNoteLabel => 'कस्टम नोट (पर्यायी)';

  @override
  String get addReminderCustomNoteHint => 'जेवणानंतर औषध द्या';

  @override
  String get addReminderRepeatLabel => 'पुनरावृत्ती';

  @override
  String get addReminderRepeatScheduleLabel => 'पुनरावृत्तीचे वेळापत्रक';

  @override
  String get addReminderRepeatTypeLabel => 'पुनरावृत्तीचा प्रकार';

  @override
  String get addReminderRepeatNever => 'कधीही नाही';

  @override
  String get addReminderRepeatDaily => 'दररोज';

  @override
  String get addReminderRepeatWeekly => 'साप्ताहिक';

  @override
  String get addReminderRepeatMonthly => 'मासिक';

  @override
  String get addReminderSaveButton => 'रिमाइंडर जतन करा';

  @override
  String get addReminderPastTimeError =>
      'ती वेळ निघून गेली आहे — भविष्यातील वेळ निवडा';

  @override
  String get addReminderSavedMessage => 'रिमाइंडर जतन केला';

  @override
  String get addReminderSaveFailedError =>
      'रिमाइंडर जतन करता आला नाही — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get settingsScreenTitle => 'सेटिंग्ज';

  @override
  String get settingsAppBarSubtitle =>
      'लेआउट, प्राधान्ये आणि खाती कॉन्फिगर करा.';

  @override
  String get settingsSectionAppearance => 'देखावा';

  @override
  String get settingsDarkModeLabel => 'डार्क मोड';

  @override
  String get settingsDarkModeSubtitle =>
      'कमी प्रकाशात डोळ्यांवरील ताण कमी करा.';

  @override
  String get settingsDarkModeOnToast => 'डार्क मोड चालू';

  @override
  String get settingsDarkModeOffToast => 'डार्क मोड बंद';

  @override
  String get settingsSectionLanguageRegion => 'भाषा आणि प्रदेश';

  @override
  String get settingsAppLanguageLabel => 'अ‍ॅप भाषा';

  @override
  String get settingsAppLanguageSubtitle =>
      'स्थानिकीकरण आणि प्रादेशिक स्वरूप बदला.';

  @override
  String get settingsSectionPreferences => 'प्राधान्ये';

  @override
  String get settingsNotificationsLabel => 'सूचना';

  @override
  String get settingsNotificationsSubtitle =>
      'टप्पे आणि कॉन्फिगरेशन अपडेट्स मिळवा.';

  @override
  String get settingsMetricUnitsLabel => 'मेट्रिक युनिट्स';

  @override
  String get settingsMetricUnitsSubtitle =>
      'ट्रॅकिंग तपशील (किग्रॅ / सेमी) मध्ये प्रदर्शित करा.';

  @override
  String get settingsSectionAboutApp => 'अ‍ॅपबद्दल';

  @override
  String get settingsAppVersionLabel => 'अ‍ॅप आवृत्ती';

  @override
  String get settingsAppVersionSubtitle =>
      'सध्याची बिल्ड मेटाडेटा आवृत्ती ट्रॅकिंग.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'गोपनीयता धोरण';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'आम्ही तुमच्या बाळाचा डेटा कसा हाताळतो.';

  @override
  String get settingsTermsOfUseLabel => 'वापराच्या अटी';

  @override
  String get settingsTermsOfUseSubtitle => 'स्वीकार्य वापर करार.';

  @override
  String get settingsSectionDangerZone => 'धोकादायक क्षेत्र';

  @override
  String get settingsLogoutLabel => 'लॉगआउट';

  @override
  String get settingsLogoutSubtitle => 'या डिव्हाइसवरून लॉगआउट करा';

  @override
  String get settingsDeleteAccountLabel => 'खाते हटवा';

  @override
  String get settingsDeleteAccountSubtitle =>
      'खात्याचे तपशील आणि जुळणारे लॉग कायमचे काढून टाका.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url उघडता आले नाही';
  }

  @override
  String get settingsLogoutDialogTitle => 'लॉगआउट';

  @override
  String get settingsLogoutDialogBody =>
      'तुम्हाला खात्री आहे का, तुम्हाला लॉगआउट करायचे आहे.';

  @override
  String get settingsLogoutButton => 'लॉगआउट';

  @override
  String get settingsCancelButton => 'रद्द करा';

  @override
  String get settingsDeleteAccountDialogTitle => 'खाते हटवा';

  @override
  String get settingsDeleteAccountDialogBody =>
      'हे तुमचे खाते आणि तुमचा सर्व डेटा कायमचा हटवेल. ही क्रिया पूर्ववत करता येणार नाही.';

  @override
  String get settingsDeleteButton => 'हटवा';

  @override
  String get settingsDeleteAccountFailedError =>
      'खाते हटवता आले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'तुमचा पासवर्ड कन्फर्म करा';

  @override
  String get settingsWrongPasswordError =>
      'तो पासवर्ड चुकीचा होता. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get settingsConfirmPasswordBody =>
      'तुमचे खाते कायमचे हटवण्यासाठी तुमच्या खात्याचा पासवर्ड प्रविष्ट करा.';

  @override
  String get settingsPasswordFieldHint => 'पासवर्ड';

  @override
  String get settingsOptionsLabel => 'पर्याय';

  @override
  String get logsScreenTitle => 'लॉग्स';

  @override
  String get logsScreenSubtitle => 'तुमच्या बाळाचे सर्व दैनंदिन लॉग्स';

  @override
  String get logsCalendarTab => 'कॅलेंडर';

  @override
  String get logsWeeklyTab => 'साप्ताहिक';

  @override
  String get logsSummaryFeeding => 'आहार';

  @override
  String get logsSummaryMore => 'अधिक';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/दिवस';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursता $minutesमि/दिवस';
  }

  @override
  String get logsDailyLogsHeading => 'दैनंदिन लॉग्स';

  @override
  String get logsSevenDaysLabel => '७ दिवस';

  @override
  String get logsTodayBadge => 'आज';

  @override
  String get logsAmLabel => 'सकाळी';

  @override
  String get logsPmLabel => 'संध्याकाळी';

  @override
  String get logsKindDiaperChange => 'डायपर बदलणे';

  @override
  String get logsKindFeedingBottle => 'आहार (बाटली)';

  @override
  String get logsKindSolidFood => 'घन आहार';

  @override
  String get logsKindBreastfeedingLeft => 'स्तनपान (L)';

  @override
  String get logsKindBreastfeedingRight => 'स्तनपान (R)';

  @override
  String get logsEditFailedError =>
      'नोंद अपडेट होऊ शकली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get logsEditSavedMessage => 'वेळ अपडेट झाली';

  @override
  String get logsDeleteConfirmTitle => 'ही नोंद हटवायची?';

  @override
  String get logsDeleteConfirmBody =>
      'ही नोंद कायमची हटेल. ती परत मिळणार नाही.';

  @override
  String get logsDeleteConfirmAction => 'हटवा';

  @override
  String get logsDeleteFailedError =>
      'नोंद हटवता आली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get logsKindGrowth => 'वाढ';

  @override
  String get logsKindGeneric => 'लॉग';

  @override
  String logsVolumeMl(num ml) {
    return '$ml मिली';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursता $minutesमि';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesमि';
  }

  @override
  String get logsAddNewLogButton => 'नवीन लॉग जोडा';

  @override
  String get logsEmptyStateForDay => 'या दिवसासाठी अजून कोणतेही लॉग नाहीत';

  @override
  String get sleepTrackerTitle => 'झोप ट्रॅकर';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'प्रत्येक बाळाच्या झोपेच्या\nकालावधीचे निरीक्षण करा.';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time वाजता सुरू झाले';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'जतन करत आहे...';

  @override
  String get sleepTrackerStopTracking => 'ट्रॅकिंग थांबवा';

  @override
  String get sleepTrackerStartLogging => 'झोप नोंदवणे सुरू करा';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'झोप नोंदवली: $minutesमि';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'झोप जतन करता आली नाही — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get sleepTrackerTotalTrackedToday => 'आज एकूण ट्रॅक केलेली झोप';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count लॉग्स';
  }

  @override
  String get sleepTrackerTodaysHistory => 'आजचा झोपेचा इतिहास';

  @override
  String get sleepTrackerNoEntriesToday => 'आज झोपेच्या नोंदी नाहीत';

  @override
  String get sleepTrackerErrorLoadingData =>
      'डेटा सिंक पाइपलाइन लोड करताना त्रुटी';

  @override
  String get sleepAnalysisTitle => 'झोप विश्लेषण';

  @override
  String get sleepAnalysisSubtitle =>
      'तुमच्या बाळाच्या झोपेच्या पॅटर्नचा मागोवा घ्या';

  @override
  String get sleepAnalysisEmptyTitle => 'अजून झोपेचा डेटा नाही';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'पॅटर्न पाहण्यासाठी डुलकीची नोंद करा';

  @override
  String get sleepAnalysisPerDayTitle => 'दररोजची झोप';

  @override
  String get sleepAnalysisLast7Days => 'गेले ७ दिवस';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'दैनंदिन ब्रेकडाउन';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'तुमच्या झोपेच्या पॅटर्नचा मागोवा घ्या';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'सरासरी/दिवस';

  @override
  String get sleepAnalysisTotalNapsLabel => 'एकूण डुलक्या';

  @override
  String get sleepAnalysisLongestLabel => 'सर्वात जास्त';

  @override
  String get sleepAnalysisTodayLabel => 'आज';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुलक्या',
      one: '१ डुलकी',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'कोणतेही रिमाइंडर सिंक झाले नाहीत';

  @override
  String get remindersSyncErrorBody =>
      'तुम्ही अजूनही रिमाइंडर जोडू शकता — तयार करण्यासाठी + वर टॅप करा.';

  @override
  String get remindersRetryButton => 'पुन्हा प्रयत्न करा';

  @override
  String get remindersAddReminderButton => 'रिमाइंडर जोडा';

  @override
  String get remindersNextReminderLabel => 'पुढील रिमाइंडर';

  @override
  String get remindersCouldNotMarkDone =>
      'पूर्ण म्हणून चिन्हांकित करता आले नाही';

  @override
  String get remindersDoneButton => 'पूर्ण';

  @override
  String get remindersTodaySectionTitle => 'आज';

  @override
  String get remindersEmptyStateTitle => 'अजून कोणतेही रिमाइंडर नाहीत';

  @override
  String get remindersEmptyStateBody => 'आहार, झोप, औषधे आणि डॉक्टर भेटी जोडा';

  @override
  String get remindersAddFirstReminderButton => 'तुमचा पहिला रिमाइंडर जोडा';

  @override
  String get remindersCouldNotUpdate => 'रिमाइंडर अपडेट करता आला नाही';

  @override
  String get remindersUpcomingScheduleHeading => 'आगामी वेळापत्रक';

  @override
  String get remindersCompletedTasksHeading => 'पूर्ण केलेली कामे';

  @override
  String get remindersDeleteDialogTitle => 'रिमाइंडर हटवायचा आहे का?';

  @override
  String get remindersDeleteButton => 'हटवा';

  @override
  String reminderTimeTodayAt(String time) {
    return 'आज • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'उद्या • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'बाळाचा आहार तक्ता';

  @override
  String get dietChartAppBarSubtitle => 'प्रत्येक टप्प्यासाठी सकस आहार';

  @override
  String get dietChartStage0To4Label => '०-४ महिने';

  @override
  String get dietChartStage0To4Title => 'फक्त दूध';

  @override
  String get dietChartStage0To4Feed1 => 'मागणीनुसार आईचे दूध';

  @override
  String get dietChartStage0To4Feed2 => 'मागणीनुसार फॉर्म्युला';

  @override
  String get dietChartStage0To4Feed3 => '२४ तासांत ८ ते १२ वेळा पाजा';

  @override
  String get dietChartStage0To4Tip =>
      'नवजात बालकांचे पोट लहान असते. वारंवार पाजल्याने त्यांना वाढण्यास आणि समाधानी राहण्यास मदत होते.';

  @override
  String get dietChartStage4To6Label => '४-६ महिने';

  @override
  String get dietChartStage4To6Title => 'घन आहाराची तयारी';

  @override
  String get dietChartStage4To6Feed1 =>
      'आईचे दूध किंवा फॉर्म्युला मुख्य आहार राहतो';

  @override
  String get dietChartStage4To6Feed2 => 'तुम्ही एक-घटक पदार्थ सुरू करू शकता';

  @override
  String get dietChartStage4To6Feed3 =>
      'दिवसातून १ ते २ वेळा, कमी प्रमाणात द्या';

  @override
  String get dietChartStage4To6AvoidCereals => 'तयारीपूर्वी तृणधान्ये';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'गाईचे दूध';

  @override
  String get dietChartStage4To6Tip =>
      'संकेत पहा: चांगले डोके नियंत्रण, आधारासह बसणे, अन्नात रस दाखवणे.';

  @override
  String get dietChartStage6To8Label => '६-८ महिने';

  @override
  String get dietChartStage6To8Title => 'पहिला घन आहार';

  @override
  String get dietChartStage6To8Feed1 => 'मॅश केलेली फळे आणि भाज्या';

  @override
  String get dietChartStage6To8Feed2 =>
      'डाळ किंवा तृणधान्यांसारखे लोहयुक्त पदार्थ';

  @override
  String get dietChartStage6To8Feed3 => 'आईचे दूध किंवा फॉर्म्युला सुरू ठेवा';

  @override
  String get dietChartStage6To8Tip =>
      'एक वेळी एक पदार्थ द्या आणि दुसरा देण्यापूर्वी ३ दिवस थांबा.';

  @override
  String get dietChartStage8To12Label => '८-१२ महिने';

  @override
  String get dietChartStage8To12Title => 'फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed1 => 'मऊ फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed2 => 'अंडी, दही, पनीर';

  @override
  String get dietChartStage8To12Feed3 => 'मसाल्याशिवाय घरचे जेवण';

  @override
  String get dietChartStage8To12Tip =>
      'मोटर कौशल्ये सुधारण्यासाठी स्वतः खाण्यास प्रोत्साहित करा.';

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
  String get dietChartAvoidJuice => 'ज्यूस';

  @override
  String get dietChartAvoidSolids => 'घन पदार्थ';

  @override
  String get dietChartAvoidHoney => 'मध';

  @override
  String get dietChartAvoidSalt => 'मीठ';

  @override
  String get dietChartAvoidSugar => 'साखर';

  @override
  String get dietChartAvoidWholeNuts => 'अख्खे नट्स';

  @override
  String get dietChartAvoidPopcorn => 'पॉपकॉर्न';

  @override
  String get dietChartAvoidWholeGrapes => 'अख्खी द्राक्षे';

  @override
  String get dietChartAvoidHardFoods => 'कठोर पदार्थ';

  @override
  String get dietChartMealPlannerTitle => 'जेवण नियोजक';

  @override
  String get dietChartMealPlannerSubtitle => 'जेवण आणि आहार नियोजित करा';

  @override
  String get dietChartToggleDaily => 'दैनंदिन';

  @override
  String get dietChartToggleWeekly => 'साप्ताहिक';

  @override
  String get dietChartColumnTime => 'वेळ';

  @override
  String get dietChartColumnMeal => 'जेवण';

  @override
  String get dietChartColumnFood => 'अन्न';

  @override
  String get dietChartColumnQuantity => 'प्रमाण';

  @override
  String get dietChartColumnAction => 'कृती';

  @override
  String get dietChartAddMealButton => 'जेवण जोडा';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'नाश्ता';

  @override
  String get dietChartMealSnack => 'स्नॅक';

  @override
  String get dietChartMealLunch => 'दुपारचे जेवण';

  @override
  String get dietChartMealDinner => 'रात्रीचे जेवण';

  @override
  String get dietChartFoodBananaPuree => 'केळीचे प्युरी';

  @override
  String get dietChartFoodApplePuree => 'सफरचंदाचे प्युरी';

  @override
  String get dietChartFoodRiceCereal => 'तांदळाची लापशी';

  @override
  String get dietChartFoodPearPuree => 'पेअर प्युरी';

  @override
  String get dietChartFoodMashedVegetables => 'मॅश केलेल्या भाज्या';

  @override
  String get dietChartQty2Tbsp => '२ चमचे';

  @override
  String get dietChartQty3Tbsp => '३ चमचे';

  @override
  String get dietChartAddMealTitle => 'जेवण जोडा';

  @override
  String get dietChartEditMealTitle => 'जेवण संपादित करा';

  @override
  String get dietChartTimeFieldLabel => 'वेळ (उदा. ०९:०० AM)';

  @override
  String get dietChartMealFieldLabel => 'जेवण (उदा. स्नॅक)';

  @override
  String get dietChartFoodFieldLabel => 'अन्न';

  @override
  String get dietChartQuantityFieldLabel => 'प्रमाण';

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
      'रंगीत पट्टा WHO बाल वाढ मानकांनुसार (2006) 15व्या ते 85व्या पर्सेंटाइलची श्रेणी दाखवतो — बहुतेक बाळे याच श्रेणीत असतात. हे मागोवा घेण्याचे साधन आहे, निदान नाही — तुमच्या बाळाच्या वाढीसाठी तुमचे बालरोगतज्ज्ञच सर्वोत्तम मार्गदर्शक आहेत.';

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
  String get dietChartDefaultMealName => 'जेवण';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal काढले — $food';
  }

  @override
  String get dietChartUndoButton => 'पूर्ववत करा';

  @override
  String get dietChartNowBadge => 'आता';

  @override
  String get dietChartWhatToFeedLabel => 'काय खाऊ घालावे';

  @override
  String get dietChartAvoidLabel => 'टाळा';

  @override
  String get dietChartUniqueBabyTitle => 'प्रत्येक बाळ वेगळे असते';

  @override
  String get dietChartUniqueBabyBody =>
      'तुमच्या बाळाच्या संकेतांचे अनुसरण करा आणि तुमच्या बालरोगतज्ज्ञांचा सल्ला घ्या.';

  @override
  String get soundsAppBarTitle => 'आवाज आणि अंगाई गीते';

  @override
  String get soundsAppBarSubtitle => 'तुमच्या बाळाला शांत करा. हळूवारपणे.';

  @override
  String get soundsTabAllSounds => 'सर्व आवाज';

  @override
  String get soundsTabFavorites => 'आवडते';

  @override
  String get soundsNoFavoritesYet => 'अजून कोणतेही आवडते जोडलेले नाहीत.';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name वाजवता आले नाही';
  }

  @override
  String get soundsAmbientAudioLabel => 'अँबियंट ऑडिओ';

  @override
  String get soundsSleepTimerLabel => 'स्लीप टाइमर';

  @override
  String get soundsSleepChipOff => 'बंद';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutesमि';
  }

  @override
  String get soundsStopButton => 'थांबवा';

  @override
  String get soundNameAbcdSong => 'ABCD गाणे';

  @override
  String get soundNameBaaBaaBlackSheep => 'बा बा ब्लॅक शीप';

  @override
  String get soundNameBingo => 'बिंगो';

  @override
  String get soundNameBrahmsLullaby => 'ब्रह्म्स अंगाई गीत';

  @override
  String get soundNameCalmingRain => 'शांत करणारा पाऊस';

  @override
  String get soundNameHeadShoulders => 'हेड शोल्डर्स';

  @override
  String get soundNameHeartbeat => 'हृदयाचे ठोके';

  @override
  String get soundNameHeyDiddle => 'हे डिडल';

  @override
  String get soundNameHickoryDickory => 'हिकोरी डिकोरी';

  @override
  String get soundNameHumming => 'गुणगुणणे';

  @override
  String get soundNameHushLittleBaby => 'हश लिटल बेबी';

  @override
  String get soundNameIAmALittleTeapot => 'आय अ‍ॅम अ लिटल टीपॉट';

  @override
  String get soundNameIfYoureHappy => 'इफ यूअर हॅपी';

  @override
  String get soundNameIncyWincySpider => 'इन्सी विन्सी स्पायडर';

  @override
  String get soundNameLowPinkNoise => 'लो पिंक नॉईज';

  @override
  String get soundNameLullaby => 'अंगाई गीत';

  @override
  String get soundNameMaryHadALittleLamb => 'मेरी हॅड अ लिटल लॅम्ब';

  @override
  String get soundNameOldMacDonald => 'ओल्ड मॅकडोनाल्ड';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'वन टू बकल माय शू';

  @override
  String get soundNamePatACake => 'पॅट-अ-केक';

  @override
  String get soundNamePeaceRelaxRain => 'शांत करणारा पाऊस';

  @override
  String get soundNameRockABye => 'रॉक-अ-बाय बेबी';

  @override
  String get soundNameRowRowRowYourBoat => 'रो रो रो युवर बोट';

  @override
  String get soundNameSoftBrownNoise => 'सॉफ्ट ब्राऊन नॉईज';

  @override
  String get soundNameSoftLullabySpanish => 'सौम्य अंगाई गीत (स्पॅनिश)';

  @override
  String get soundNameSoothingOceanWaves =>
      'शांत करणारे समुद्राच्या लाटांचे आवाज';

  @override
  String get soundNameTheForestIsDreaming => 'द फॉरेस्ट इज ड्रीमिंग';

  @override
  String get soundNameTwinkleTwinkle => 'ट्विंकल ट्विंकल';

  @override
  String get soundNameWheelsOnTheBus => 'व्हील्स ऑन द बस';

  @override
  String get soundNameWhiteNoise => 'व्हाईट नॉइज';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'खूप कमी वेळ — झोप नोंदवली नाही';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'झोप नोंदवली · $minutesमि';
  }

  @override
  String get sleepPredictionPm => 'संध्याकाळी';

  @override
  String get sleepPredictionAm => 'सकाळी';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time वाजता सुरू झाले';
  }

  @override
  String get sleepPredictionWindowPassed => 'वेळ निघून गेली — आता झोप द्या';

  @override
  String get sleepPredictionSleepingNowLabel => 'आता झोपले आहे';

  @override
  String get sleepPredictionBedtimeLabel => 'झोपण्याची वेळ';

  @override
  String get sleepPredictionNextNapLabel => 'पुढची डुलकी';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutesमि';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes मिनिटांत';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'सर्वोत्तम वेळ: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'झोपेचे वेळापत्रक';

  @override
  String get sleepPredictionLearningEllipsis => 'शिकत आहे...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence खात्री';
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
      'हे मार्गदर्शन आहे, वैद्यकीय सल्ला नाही. प्रत्येक बाळ वेगळे असते — आपल्या बाळाच्या संकेतांचे अनुसरण करा आणि झोपेच्या चिंतांसाठी बालरोगतज्ज्ञांशी बोला.';

  @override
  String get sleepConfidenceHighBadge => 'उच्च विश्वास';

  @override
  String get sleepConfidenceMediumBadge => 'मध्यम विश्वास';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'पुढील डुलकीची वेळ: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'झोपण्याची वेळ: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'डुलकीची वेळ लवकरच 😴';

  @override
  String get sleepReminderBedtimeTitle => 'झोपण्याची वेळ लवकरच 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'बाळाच्या झोपेची वेळ सुमारे $time वाजता सुरू होईल — शांत करायला सुरुवात करा.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'झोपले आहे $minutesमि 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window मि जागे राहण्याचा कालावधी (वैयक्तिकृत)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window मि जागे राहण्याचा कालावधी';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'शेवटचे जागे राहणे';

  @override
  String get sleepPredictionCompletedLabel => 'पूर्ण';

  @override
  String get sleepPredictionBedtimeTileTitle => 'झोपण्याची वेळ';

  @override
  String get sleepPredictionNextNapTileTitle => 'पुढची डुलकी';

  @override
  String get sleepPredictionNowLabel => 'आता';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes मिनिटांत';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'पुढील डुलकी';

  @override
  String get sleepPredictionEstimatedLabel => 'अंदाजित';

  @override
  String get sleepPredictionAgeNormsTip =>
      'वयानुसार मानकांवर आधारित — ३-५ दिवस डुलक्यांची नोंद करा आणि हा अंदाज तुमच्या बाळासाठी वैयक्तिकृत होईल.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'याला हवामानाचा अंदाज समजा — झोपेचे संकेतही पहा: डोळे चोळणे, जांभई देणे, लक्ष विचलित होणे.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'जागे राहण्याची वेळ';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'झोपले आहे — जागे राहण्याचा टाइमर थांबवला';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed मि पैकी $window मि';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'बाळ झोपले आहे — उठल्यावर खाली थांबा टॅप करा';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'जागे राहण्याचा कालावधी ट्रॅक करण्यासाठी झोपेची नोंद करा';

  @override
  String get sleepPredictionStatusOvertired =>
      'वेळ निघून गेली — बाळ जास्त थकलेले असू शकते';

  @override
  String get sleepPredictionStatusSleepySoon => 'बाळ लवकरच झोपू शकते';

  @override
  String get sleepPredictionStatusComfortablyAwake => 'बाळ आरामात जागे असावे';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'आजची टाइमलाइन';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'आज अजून झोपेची नोंद नाही — टाइमलाइन तयार करण्यासाठी डुलकी सुरू करा.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'डुलकी $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'जागे';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'पुढची डुलकी (अंदाजित)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'जांभई, डोळे चोळणे आणि चिडचिड होणे पहा — खरा संकेत बाळ आहे, घड्याळ नाही.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'अचूकता सुधारण्यासाठी अधिक डुलक्यांची नोंद करा';

  @override
  String get sleepPredictionLogASleepButton => 'झोपेची नोंद करा';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'झोपले आहे $minutesमि — थांबवण्यासाठी आणि नोंदवण्यासाठी टॅप करा';
  }

  @override
  String get sleepPredictionStartSleepNow => 'आता झोप सुरू करा';

  @override
  String get sleepPredictionSomethingWentWrong => 'काहीतरी चूक झाली';

  @override
  String get bfScreenTitle => 'स्तनपान';

  @override
  String get bfSessionInProgress => 'सत्र सुरू आहे...';

  @override
  String get bfTrackNursingSessions => 'स्तनपान सत्रांचा मागोवा घ्या.';

  @override
  String get bfLogAndStopButton => 'नोंद करा आणि थांबवा';

  @override
  String get bfStartSessionButton => 'सत्र सुरू करा';

  @override
  String get bfSelectSideLabel => 'बाजू निवडा';

  @override
  String get bfSideLeft => 'डावी';

  @override
  String get bfSideRight => 'उजवी';

  @override
  String get bfSideBoth => 'दोन्ही';

  @override
  String get bfAddNotesHint => 'नोट्स जोडा...';

  @override
  String get bfTodaysSessionsHeading => 'आजची सत्रे';

  @override
  String bfSideLabel(String side) {
    return '$side बाजू';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes मि';
  }

  @override
  String get bfErrorLoading => 'लोड करताना त्रुटी';

  @override
  String get bfSaveError =>
      'जतन करता आले नाही — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get mythBustersTitle => 'गैरसमज दूर करा';

  @override
  String get mythBustersSubtitle =>
      'सत्य जाणून घेण्यासाठी एका गैरसमजावर टॅप करा.';

  @override
  String get mythBustersMythBadge => 'गैरसमज';

  @override
  String get mythBustersFactBadge => 'सत्य';

  @override
  String get mythCategoryFeeding => 'आहार';

  @override
  String get mythCategoryCrying => 'रडणे';

  @override
  String get mythCategorySleep => 'झोप';

  @override
  String get mythCategoryHealth => 'आरोग्य';

  @override
  String get mythCategoryDevelopment => 'विकास';

  @override
  String get mythBuster1Myth =>
      'बाळाला पोटदुखी शांत करण्यासाठी किंवा चवीसाठी मध द्यावा.';

  @override
  String get mythBuster1Fact =>
      '१२ महिन्यांपेक्षा कमी वयाच्या बाळांना मध कधीही देऊ नये. त्यात क्लॉस्ट्रिडियम बोट्युलिनम बीजाणू असू शकतात जे इन्फंट बोट्युलिझम - एक जीवघेणा आजार - निर्माण करू शकतात.';

  @override
  String get mythBuster2Myth =>
      'पाणी दिल्याने बाळ हायड्रेटेड राहते, विशेषतः उष्ण हवामानात.';

  @override
  String get mythBuster2Fact =>
      '६ महिन्यांपेक्षा कमी वयाच्या बाळांना आईचे दूध किंवा फॉर्म्युला मधून सर्व हायड्रेशन मिळते. अतिरिक्त पाणी रक्तातील सोडियम कमी करू शकते.';

  @override
  String get mythBuster3Myth =>
      'फॉर्म्युला पिणारी बाळे आईचे दूध पिणाऱ्या बाळांपेक्षा जास्त वेळ आणि चांगली झोपतात.';

  @override
  String get mythBuster3Fact =>
      'अभ्यासानुसार, आईचे दूध लवकर पचते, त्यामुळे बाळ वारंवार उठते — हे जैविक दृष्ट्या सामान्य आणि संरक्षणात्मक आहे.';

  @override
  String get mythBuster4Myth =>
      'बाळाला जन्मापासून रडू दिल्याने ते स्वावलंबी बनते.';

  @override
  String get mythBuster4Fact =>
      'नवजात बालके ४-६ महिन्यांपूर्वी स्वतःला शांत करण्यास असमर्थ असतात. रडण्याला त्वरित प्रतिसाद दिल्याने सुरक्षित नाते निर्माण होते.';

  @override
  String get mythBuster5Myth => 'जर बाळ रडत असेल, तर त्याला भूक लागली असेल.';

  @override
  String get mythBuster5Fact =>
      'भूक हे रडण्याचे एक कारण आहे. इतर कारणांमध्ये थकवा, जास्त उत्तेजना, गॅस, तापमान किंवा डायपर ओले असणे यांचा समावेश होतो.';

  @override
  String get mythBuster6Myth =>
      'बाळाने ३ महिन्यांपर्यंत रात्रीची झोप पूर्ण करावी.';

  @override
  String get mythBuster6Fact =>
      'रात्री उठणे हे पहिल्या वर्षात जैविक दृष्ट्या सामान्य आहे. हे स्तनपानास मदत करते आणि SIDS विरुद्ध संरक्षणात्मक असू शकते.';

  @override
  String get mythBuster7Myth =>
      'झोपण्यापूर्वी कोमट पाण्याने अंघोळ केल्याने बाळ नेहमी झोपते.';

  @override
  String get mythBuster7Fact =>
      'अंघोळीमुळे शरीराचे तापमान वाढते आणि नंतर कमी होते, जे काही बाळांना झोपवते तर काहींना उत्तेजित करते.';

  @override
  String get mythBuster8Myth => 'दात येताना उच्च ताप आणि जुलाब होतात.';

  @override
  String get mythBuster8Fact =>
      'दात येताना लाळ गळणे, हिरड्या दुखणे होऊ शकते. ३८°C पेक्षा जास्त ताप आणि जुलाब हे संसर्गाचे लक्षण आहेत.';

  @override
  String get mythBuster9Myth =>
      'बाळाच्या डोळ्यांत किंवा आजूबाजूला काजळ लावणे पारंपारिक आणि सुरक्षित आहे.';

  @override
  String get mythBuster9Fact =>
      'काजळात शिसे (lead) असते, जे डोळ्यांतून शोषले जाते आणि मज्जासंस्थेचे नुकसान करते. हे अत्यंत धोकादायक आहे.';

  @override
  String get mythBuster10Myth => 'बेबी वॉकरमुळे बाळ लवकर चालायला शिकते.';

  @override
  String get mythBuster10Fact =>
      'वॉकरमुळे चालणे ३-४ आठवडे उशिरा सुरू होते. ते स्नायूंच्या विकासात अडथळा आणतात आणि अपघातांना निमंत्रण देतात.';

  @override
  String get mythBuster11Myth =>
      'बाळाला दोन भाषा शिकवल्याने ते गोंधळतात आणि बोलण्यास उशीर होतो.';

  @override
  String get mythBuster11Fact =>
      'संशोधनानुसार, द्विभाषिक वातावरणामुळे भाषेचा विकास उशिरा होत नाही. बाळे दोन्ही भाषा सहज शिकू शकतात.';

  @override
  String get mythBuster12Myth =>
      'तेलाने मालिश केल्याने बाळाचे हातपाय ताणले जातात आणि ते मजबूत होतात.';

  @override
  String get mythBuster12Fact =>
      'हळूवार मालिश फायदेशीर आहे, परंतु जबरदस्तीने हातपाय ताणल्याने हाडे मोडू शकतात किंवा सांध्यांना इजा होऊ शकते.';

  @override
  String get mythBuster13Myth =>
      'कोलोस्ट्रम (पहिले पिवळे दूध) घाणेरडे असते आणि ते फेकून द्यावे.';

  @override
  String get mythBuster13Fact =>
      'कोलोस्ट्रम हे बाळाच्या आयुष्यातील सर्वात मौल्यवान आहार आहे. ते प्रतिपिंडांनी (antibodies) भरलेले असते आणि संसर्गापासून संरक्षण करते.';

  @override
  String get mythBuster14Myth =>
      'नवजात बाळाला साखर पाणी, मध पाणी किंवा जन्म घुट्टी देणे ही एक आरोग्यदायी परंपरा आहे.';

  @override
  String get mythBuster14Fact =>
      'आईच्या दुधाव्यतिरिक्त काहीही दिल्याने संसर्गाचा धोका वाढतो. WHO आणि IAP ६ महिन्यांपर्यंत फक्त आईचे दूध देण्याची शिफारस करतात.';

  @override
  String get mythBuster15Myth =>
      'लवकर घन आहार सुरू केल्याने बाळ रात्री चांगली झोपते.';

  @override
  String get mythBuster15Fact =>
      '६ महिन्यांपूर्वी घन आहार सुरू केल्याने झोप सुधारत नाही, उलट पोटाचे विकार आणि ऍलर्जीचा धोका वाढतो.';

  @override
  String get mythBuster16Myth =>
      'बाळाचे मुंडन केल्याने केस दाट आणि मजबूत येतात.';

  @override
  String get mythBuster16Fact =>
      'केसांची जाडी जनुकीय असते. मुंडन केल्याने केसांच्या गुणवत्तेवर कोणताही परिणाम होत नाही.';

  @override
  String get mythBuster17Myth =>
      'ताप असलेल्या बाळाला उबदार कपड्यांत गुंडाळून ठेवावे जेणेकरून घाम येईल.';

  @override
  String get mythBuster17Fact =>
      'ताप असलेल्या बाळाला गुंडाळल्याने शरीराचे तापमान वाढते, जे धोकादायक आहे. हलके कपडे वापरा.';

  @override
  String get mythBuster18Myth =>
      'टॅल्कम पावडर बाळाला कोरडे ठेवते आणि रॅशेस टाळते.';

  @override
  String get mythBuster18Fact =>
      'पावडरचे कण फुफ्फुसांना इजा करू शकतात. रॅशेस टाळण्यासाठी डायपर वेळेवर बदला आणि क्रीम वापरा.';

  @override
  String get mythBuster19Myth => 'बाळाला जास्त उचलल्याने ते बिघडते.';

  @override
  String get mythBuster19Fact =>
      'बाळाला उचलल्याने ते बिघडत नाही. प्रतिसाद देण्यामुळे सुरक्षित नाते निर्माण होते आणि बाळ अधिक स्वावलंबी बनते.';

  @override
  String get mythBuster20Myth => 'बाळाला मांडीवर उभे केल्याने पाय वाकडे होतात.';

  @override
  String get mythBuster20Fact =>
      'बाळाचे पाय नैसर्गिकरित्या वाकडे असतात आणि २-३ वर्षांपर्यंत सरळ होतात. उभे राहण्याने पाय वाकडे होत नाहीत.';

  @override
  String get historyScreenTitle => 'इतिहास';

  @override
  String get historyScreenSubtitle => 'तुमच्या सर्व ट्रॅक केलेल्या क्रियाकलाप';

  @override
  String get historyDateToday => 'आज';

  @override
  String get historyDateYesterday => 'काल';

  @override
  String get historyNoEntriesYet => 'अजून नोंदी नाहीत';

  @override
  String get historyStartTrackingPrompt =>
      'येथे क्रियाकलाप पाहण्यासाठी ट्रॅकिंग सुरू करा';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'इतिहास लोड करण्यात अयशस्वी';

  @override
  String get historyRetryButton => 'पुन्हा प्रयत्न करा';

  @override
  String get historyTypeFeed => 'आहार';

  @override
  String get historyTypeBreastfeed => 'स्तनपान';

  @override
  String get historyTypeBreastLeft => 'स्तन (L)';

  @override
  String get historyTypeBreastRight => 'स्तन (R)';

  @override
  String get historyTypeBottle => 'बाटली';

  @override
  String get historyTypeSolidFood => 'घन आहार';

  @override
  String get historyTypePump => 'पंप';

  @override
  String get historyTypeDiaper => 'डायपर';

  @override
  String get historyTypeSleep => 'झोप';

  @override
  String get historyTypeWater => 'पाणी';

  @override
  String get historyTypeTemperature => 'तापमान';

  @override
  String get historyTypeGrowth => 'वाढ';

  @override
  String get historyTypeActivity => 'क्रियाकलाप';

  @override
  String historyMlBottle(String ml) {
    return '$ml मिली बाटली';
  }

  @override
  String get historyDefaultSolidFood => 'घन आहार';

  @override
  String get historyLeftSide => 'डावी बाजू';

  @override
  String get historyRightSide => 'उजवी बाजू';

  @override
  String historyMlPumped(String ml) {
    return '$ml मिली पंप केले';
  }

  @override
  String get historyPumped => 'पंप केले';

  @override
  String historySideLabel(String side) {
    return 'बाजू $side';
  }

  @override
  String get historySleepSession => 'झोप सत्र';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursता $minutesमि';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesमि';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml मिली';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°से';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — ताप';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weightकिग्रॅ · $heightसेमी';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weightकिग्रॅ';
  }

  @override
  String historyHeightCm(String height) {
    return '$heightसेमी';
  }

  @override
  String get helpTipsAppBarTitle => 'मदत आणि टिप्स';

  @override
  String get helpTipsAppBarSubtitle =>
      'पहिल्या १२ महिन्यांसाठी\nसौम्य मार्गदर्शन.';

  @override
  String get helpTipsSearchHint => 'टिप्स शोधा...';

  @override
  String get helpTipsCategoryAll => 'सर्व';

  @override
  String get helpTipsCategoryFeeding => 'आहार';

  @override
  String get helpTipsCategorySleep => 'झोप';

  @override
  String get helpTipsCategoryCrying => 'रडणे';

  @override
  String get helpTipsCategoryGrowth => 'वाढ';

  @override
  String get helpTipsCategoryCare => 'काळजी';

  @override
  String get helpTipsMostPopularSectionTitle => 'सर्वात लोकप्रिय';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'झोपेची आवश्यकता';

  @override
  String get helpTipsViewAllLink => 'सर्व पहा ›';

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
      'केवळ सामान्य मार्गदर्शन — नेहमी तुमच्या बालरोगतज्ज्ञांचा सल्ला पाळा.';

  @override
  String get helpTipsCard1Title => 'आहाराची वेळ आणि काय खाऊ घालावे';

  @override
  String get helpTipsCard1Subtitle => '० ते १२ महिने वयानुसार आहार.';

  @override
  String get helpTipsCard1Point1 =>
      '०-६ महिने: फक्त आईचे दूध किंवा फॉर्म्युला — पाणी, ज्यूस किंवा घन आहाराची गरज नाही.';

  @override
  String get helpTipsCard1Point2 =>
      'नवजात बालके दिवसातून ८-१२ वेळा दूध पितात; मागणीनुसार पाजा, घड्याळाप्रमाणे नाही.';

  @override
  String get helpTipsCard1Point3 =>
      'सुमारे ६ महिने: जेव्हा बाळ आधारासह बसते आणि अन्नात रस दाखवते तेव्हा घन आहार सुरू करा.';

  @override
  String get helpTipsCard1Point4 =>
      'पहिले पदार्थ: लोहयुक्त प्युरी जसे की तृणधान्ये, डाळ, मॅश केलेल्या भाज्या.';

  @override
  String get helpTipsCard1Point5 =>
      '६-९ महिने: दुधासोबत दिवसातून २-३ वेळा थोडे घन जेवण.';

  @override
  String get helpTipsCard1Point6 =>
      '९-१२ महिने: मऊ फिंगर फूड्स; कौशल्ये विकसित करण्यासाठी बाळाला स्वतः खाऊ द्या.';

  @override
  String get helpTipsCard1Point7 =>
      '१ वर्षापूर्वी मध आणि बाळाच्या आहारात मीठ किंवा साखर टाळा.';

  @override
  String get helpTipsCard2Title => 'ऍलर्जी आणि ऍलर्जेनिक पदार्थ';

  @override
  String get helpTipsCard2Subtitle =>
      'शेंगदाणे, अंडी, दुग्धजन्य पदार्थ सुरक्षितपणे सुरू करणे.';

  @override
  String get helpTipsCard2Point1 =>
      'ऍलर्जेन (शेंगदाणे, अंडी, दुग्धजन्य पदार्थ, गहू, मासे) ६ महिन्यांपासून एक-एक करून सुरू करा.';

  @override
  String get helpTipsCard2Point2 =>
      'लवकर सुरुवात करणे संरक्षणात्मक आहे — उशीर केल्याने ऍलर्जी टाळता येत नाही.';

  @override
  String get helpTipsCard2Point3 =>
      'सकाळी थोडे प्रमाण द्या जेणेकरून तुम्ही दिवसभरात प्रतिक्रिया पाहू शकाल.';

  @override
  String get helpTipsCard2Point4 =>
      'दुसरा नवीन ऍलर्जेन देण्यापूर्वी २-३ दिवस थांबा.';

  @override
  String get helpTipsCard2Point5 =>
      'सौम्य प्रतिक्रिया: तोंडाभोवती रॅश, पित्त, उलट्या — डॉक्टरांना कॉल करा.';

  @override
  String get helpTipsCard2Point6 =>
      'श्वास घेण्यास त्रास, चेहरा/जीभ सुजणे = आणीबाणी, त्वरित मदत घ्या.';

  @override
  String get helpTipsCard2Point7 =>
      'सहनशीलता टिकवून ठेवण्यासाठी नियमितपणे ऍलर्जेन देत राहा.';

  @override
  String get helpTipsCard3Title => 'स्तनपान मदत';

  @override
  String get helpTipsCard3Subtitle => 'लॅच, पुरवठा, पंपिंग, दूध सोडणे.';

  @override
  String get helpTipsCard3Point1 =>
      'चांगला लॅच: बाळाचे तोंड पूर्ण उघडे, हनुवटी स्तनाला स्पर्श करणारी, वरच्या ओठाच्या वर जास्त एरिओला दिसणे.';

  @override
  String get helpTipsCard3Point2 =>
      'स्तनपान वेदनादायक नसावे — सतत वेदना म्हणजे लॅच चुकीचा आहे.';

  @override
  String get helpTipsCard3Point3 =>
      'पुरवठा मागणीवर अवलंबून असतो: बाळ जितके जास्त दूध पिते (किंवा तुम्ही पंप करता), तितके जास्त दूध तयार होते.';

  @override
  String get helpTipsCard3Point4 =>
      'संध्याकाळी आणि वाढीच्या टप्प्यात बाळ जास्त दूध पिते — हे सामान्य आहे.';

  @override
  String get helpTipsCard3Point5 =>
      'पुरेसे ओले डायपर (दिवसातून ६+) हे बाळ पुरेसे दूध पीत असल्याचे सर्वोत्तम लक्षण आहे.';

  @override
  String get helpTipsCard3Point6 =>
      'पंप केलेले दूध साठवा: ~४ तास खोलीच्या तापमानावर, ४ दिवस फ्रीजमध्ये, ६ महिने फ्रीझरमध्ये.';

  @override
  String get helpTipsCard3Point7 =>
      'हळूहळू दूध सोडवा — स्तन फुगणे टाळण्यासाठी काही दिवसांनी एक आहार कमी करा.';

  @override
  String get helpTipsCard4Title => 'फॉर्म्युला फीडिंग';

  @override
  String get helpTipsCard4Subtitle => 'निवडणे, मिसळणे, साठवणे, बाटलीने पाजणे.';

  @override
  String get helpTipsCard4Point1 =>
      'कोणताही लोहयुक्त फॉर्म्युला जो बाळाला सूट होतो तो ठीक आहे — महाग म्हणजे चांगले असे नाही.';

  @override
  String get helpTipsCard4Point2 =>
      'नेहमी डब्यावरील अचूक पाणी-पावडर प्रमाण पाळा; कधीही पातळ किंवा घट्ट करू नका.';

  @override
  String get helpTipsCard4Point3 =>
      'सुरक्षित पाणी वापरा; लहान मुलांसाठी जिथे शिफारस केली आहे तिथे पाणी उकळून थंड करा.';

  @override
  String get helpTipsCard4Point4 =>
      'आहार सुरू झाल्यानंतर १ तासापेक्षा जास्त वेळ खोलीच्या तापमानावर राहिलेला फॉर्म्युला फेकून द्या.';

  @override
  String get helpTipsCard4Point5 =>
      'तयार बाटल्या फ्रीजमध्ये २४ तासांपर्यंत टिकतात — कधीही दोनदा गरम करू नका.';

  @override
  String get helpTipsCard4Point6 =>
      'पेस्ड बॉटल फीडिंग वापरून पहा: बाळ सरळ ठेवा, बाटली आडवी धरा, बाळाला थांबायला वेळ द्या.';

  @override
  String get helpTipsCard4Point7 =>
      'ब्रँड बदलल्याने क्वचितच चिडचिड थांबते — बदलण्यापूर्वी डॉक्टरांशी बोला.';

  @override
  String get helpTipsCard5Title => 'झोप – वेळापत्रक आणि सुरक्षित झोप';

  @override
  String get helpTipsCard5Subtitle =>
      'वयानुसार तास, डुलक्या, रात्री उठणे, सुरक्षित झोपेचे नियम.';

  @override
  String get helpTipsCard5Point1 =>
      'सुरक्षित झोप: एकटे, पाठीवर, पाळण्यात — प्रत्येक झोप, प्रत्येक वेळी.';

  @override
  String get helpTipsCard5Point2 =>
      'पाळणा रिकामा ठेवा: पहिल्या वर्षात उशी, ब्लँकेट, खेळणी ठेवू नका.';

  @override
  String get helpTipsCard5Point3 =>
      'नवजात बालके १४-१७ तास झोपतात; ६ महिन्यांपर्यंत अनेक बाळे रात्री जास्त वेळ झोपतात.';

  @override
  String get helpTipsCard5Point4 =>
      'घड्याळ नाही, जागे राहण्याचा कालावधी पहा — जास्त थकलेले बाळ झोपायला संघर्ष करते.';

  @override
  String get helpTipsCard5Point5 =>
      'झोपण्यापूर्वीची छोटी, सुसंगत दिनचर्या (अंघोळ, आहार, गाणे) झोपेचे संकेत देते.';

  @override
  String get helpTipsCard5Point6 =>
      'रात्री उठणे पहिल्या वर्षात सामान्य आहे — ते हळूहळू कमी होते.';

  @override
  String get helpTipsCard5Point7 =>
      'किमान ६ महिन्यांपर्यंत खोली शेअर करा (पण बेड शेअर करू नका).';

  @override
  String get helpTipsCard6Title => 'रडणे समजून घेणे';

  @override
  String get helpTipsCard6Subtitle => 'रडण्याचे प्रकार आणि शांत करण्याचे उपाय.';

  @override
  String get helpTipsCard6Point1 =>
      'भुकेचे रडणे लयबद्ध असते; वेदनेचे रडणे अचानक आणि उच्च स्वरात असते.';

  @override
  String get helpTipsCard6Point2 =>
      'चेकलिस्ट: भूक → डायपर → थकवा → जास्त गरम/थंड → आराम हवा.';

  @override
  String get helpTipsCard6Point3 =>
      '५ S\'s बाळाला शांत करतात: swaddle, side-hold, shush, swing, suck.';

  @override
  String get helpTipsCard6Point4 =>
      'संध्याकाळचे रडणे ६ आठवड्यांत वाढते आणि ३-४ महिन्यांत कमी होते.';

  @override
  String get helpTipsCard6Point5 =>
      'कोलिक = ३+ तास रडणे, आठवड्यातून ३+ दिवस — हे निघून जाते, ही तुमची चूक नाही.';

  @override
  String get helpTipsCard6Point6 =>
      'बाळाला सुरक्षित ठिकाणी ठेवून ५ मिनिटे विश्रांती घेणे ठीक आहे.';

  @override
  String get helpTipsCard6Point7 =>
      'रडणे असामान्य, कमकुवत किंवा तापासोबत आहे? बालरोगतज्ज्ञांशी संपर्क साधा.';

  @override
  String get helpTipsCard7Title => 'वाढीचे टप्पे';

  @override
  String get helpTipsCard7Subtitle => 'वजन, उंची, डोक्याचा घेर लक्ष्य.';

  @override
  String get helpTipsCard7Point1 =>
      'बहुतेक बाळे २ आठवड्यांत त्यांचे जन्माचे वजन परत मिळवतात आणि ~५ महिन्यांत दुप्पट करतात.';

  @override
  String get helpTipsCard7Point2 =>
      'कोणत्याही एका आकड्यापेक्षा स्वतःच्या वाढीच्या वक्ररेषेचे अनुसरण करणे महत्त्वाचे आहे.';

  @override
  String get helpTipsCard7Point3 =>
      'प्रत्येक तपासणीत वजन, लांबी आणि डोक्याचा घेर ट्रॅक करा.';

  @override
  String get helpTipsCard7Point4 =>
      'वाढीचे झटके ~३ आठवडे, ६ आठवडे, ३ महिने, ६ महिन्यांत येतात.';

  @override
  String get helpTipsCard7Point5 =>
      'टप्प्यांची श्रेणी मोठी असते — ६-११ महिन्यांत कधीही रांगणे सामान्य आहे.';

  @override
  String get helpTipsCard7Point6 =>
      'वक्ररेषा पाहण्यासाठी ट्रॅकरमध्ये मोजमाप नोंदवा.';

  @override
  String get helpTipsCard7Point7 =>
      'दोन टक्केवारी रेषा वर किंवा खाली जात आहेत? डॉक्टरांशी चर्चा करा.';

  @override
  String get helpTipsCard8Title => 'दात येणे';

  @override
  String get helpTipsCard8Subtitle => 'संकेत, शांत करणे आणि काय दात येणे नाही.';

  @override
  String get helpTipsCard8Point1 =>
      'पहिला दात सहसा ४-१० महिन्यांत येतो (मोठी सामान्य श्रेणी).';

  @override
  String get helpTipsCard8Point2 =>
      'खरे संकेत: लाळ गळणे, सर्व काही चावणे, हिरड्या सुजणे, सौम्य चिडचिड.';

  @override
  String get helpTipsCard8Point3 =>
      'दात येणे नाही: उच्च ताप, जुलाब, रॅश — त्यासाठी डॉक्टरांना भेटा.';

  @override
  String get helpTipsCard8Point4 =>
      'थंड (गोठलेले नाही) टीथर किंवा स्वच्छ थंड कपड्याने शांत करा.';

  @override
  String get helpTipsCard8Point5 =>
      'टीथिंग जेल/हार टाळा — ते धोकादायक आहेत आणि कमी फायदे देतात.';

  @override
  String get helpTipsCard8Point6 =>
      'पहिल्या दातापासूनच फ्लोराईड टूथपेस्टच्या तांदळाच्या दाण्याइतक्या प्रमाणात ब्रश करणे सुरू करा.';

  @override
  String get helpTipsCard9Title => 'अंघोळ आणि त्वचेची काळजी';

  @override
  String get helpTipsCard9Subtitle =>
      'अंघोळीची वारंवारता, नाळेची काळजी, कोरडी त्वचा.';

  @override
  String get helpTipsCard9Point1 =>
      'लहान बाळांना आठवड्यातून २-३ वेळा अंघोळ पुरेशी आहे — दररोज अंघोळीने त्वचा कोरडी होते.';

  @override
  String get helpTipsCard9Point2 =>
      'नाळ पडेपर्यंत (१-३ आठवडे) स्पंज बाथ द्या; नाळ कोरडी ठेवा.';

  @override
  String get helpTipsCard9Point3 =>
      'पाण्याचे तापमान ~३७-३८°C — नेहमी मनगटाने किंवा कोपराच्या आत तपासा.';

  @override
  String get helpTipsCard9Point4 => 'बाळाला पाण्यात कधीही एकटे सोडू नका.';

  @override
  String get helpTipsCard9Point5 =>
      'अंघोळीनंतर सुगंधमुक्त मॉइश्चरायझर कोरड्या त्वचेसाठी मदत करते.';

  @override
  String get helpTipsCard9Point6 =>
      'बाळाचे मुरुम आणि सौम्य क्रॅडल कॅप सामान्य आहेत आणि स्वतःहून निघून जातात.';

  @override
  String get helpTipsCard10Title => 'डायपरिंगची मूलभूत माहिती';

  @override
  String get helpTipsCard10Subtitle =>
      'बदलण्याची वारंवारता, रॅश प्रतिबंध आणि काळजी.';

  @override
  String get helpTipsCard10Point1 =>
      'नवजात काळात दिवसातून ६-१० डायपर बदलण्याची अपेक्षा ठेवा.';

  @override
  String get helpTipsCard10Point2 =>
      'प्रत्येक शौचानंतर लवकर बदला; रात्री, डायपर घाणेरडे नसेल तर आहार देताना बदलणे पुरेसे आहे.';

  @override
  String get helpTipsCard10Point3 =>
      'रॅश टाळा: त्वरित बदला, कोरडे करा आणि दररोज काही वेळ डायपर-मुक्त ठेवा.';

  @override
  String get helpTipsCard10Point4 =>
      'लालसरपणाच्या पहिल्या चिन्हावर जाड झिंक-ऑक्साइड बॅरियर क्रीम सर्वोत्तम काम करते.';

  @override
  String get helpTipsCard10Point5 =>
      'गडद लाल, फोड आलेले किंवा ३+ दिवस टिकणारे रॅश डॉक्टरांना दाखवा.';

  @override
  String get helpTipsCard10Point6 => 'पुढून मागे पुसा, विशेषतः मुलींसाठी.';

  @override
  String get helpTipsCard11Title => 'पोटावर झोपवणे आणि खेळ';

  @override
  String get helpTipsCard11Subtitle => 'मजबूत मान आणि आनंदी मेंदू तयार करणे.';

  @override
  String get helpTipsCard11Point1 =>
      'पहिल्या दिवसापासून पोटावर झोपवणे सुरू करा: २-३ मिनिटे, दिवसातून काही वेळा, नेहमी जागे असताना आणि देखरेखीखाली.';

  @override
  String get helpTipsCard11Point2 =>
      '२-३ महिन्यांपर्यंत दिवसातून एकूण १५-३० मिनिटांपर्यंत वाढवा.';

  @override
  String get helpTipsCard11Point3 =>
      'बाळाला आवडत नाही? छातीवर पोटावर झोपवणे किंवा हाताखाली गुंडाळलेला टॉवेल वापरून पहा.';

  @override
  String get helpTipsCard11Point4 =>
      'बाळाशी बोलणे, गाणे आणि वाचणे हे सर्वोत्तम मेंदू-बांधणीचे \"खेळणे\" आहे.';

  @override
  String get helpTipsCard11Point5 =>
      'उच्च-कॉन्ट्रास्ट पॅटर्न नवजात बालकांना आकर्षित करतात; साध्या घरातील वस्तू महागड्या खेळण्यांपेक्षा चांगल्या असतात.';

  @override
  String get helpTipsCard11Point6 =>
      '१८ महिन्यांपूर्वी स्क्रीन टाइम नको (कुटुंबासोबत व्हिडिओ कॉल ठीक आहेत).';

  @override
  String get helpTipsCard12Title => 'डॉक्टरांना कधी कॉल करावा';

  @override
  String get helpTipsCard12Subtitle =>
      'प्रत्येक पालकाला माहित असावे असे धोक्याचे संकेत.';

  @override
  String get helpTipsCard12Point1 =>
      '३ महिन्यांपेक्षा कमी वयाचे बाळ आणि ताप ≥ ३८°C (१००.४°F): त्वरित कॉल करा — दिवस असो वा रात्र.';

  @override
  String get helpTipsCard12Point2 =>
      'श्वास घेण्यास त्रास, निळे ओठ किंवा प्रत्येक श्वासासह गुरगुरणे = आणीबाणी.';

  @override
  String get helpTipsCard12Point3 =>
      'निर्जलीकरणाची चिन्हे: कमी ओले डायपर, अश्रू नसणे, टाळू खोल जाणे.';

  @override
  String get helpTipsCard12Point4 =>
      'सलग अनेक वेळा दूध न पिणे किंवा सर्व काही उलटणे (विशेषतः हिरवी उलटी).';

  @override
  String get helpTipsCard12Point5 =>
      'असामान्यपणे लुळे पडणे, उठवणे कठीण असणे किंवा न थांबणारे उच्च स्वरातील रडणे.';

  @override
  String get helpTipsCard12Point6 => 'काचेने दाबल्यावर न जाणारा रॅश.';

  @override
  String get helpTipsCard12Point7 =>
      'तुमच्या अंतर्ज्ञानावर विश्वास ठेवा — तुम्हाला तुमचे बाळ सर्वोत्तम माहित आहे; डॉक्टरांना \"त्रास\" देणे असे काही नसते.';

  @override
  String get helpfulVideosScreenTitle => 'उपयुक्त व्हिडिओ';

  @override
  String get helpfulVideosSubtitle => 'नवीन पालकांसाठी क्युरेटेड YouTube विषय';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTube वर पहा';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'YouTube उघडता आले नाही. ते इन्स्टॉल आहे का?';

  @override
  String get helpfulVideosUnableToConnect =>
      'लिंक प्लॅटफॉर्म राउटरशी कनेक्ट करण्यात अक्षम.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'स्तनपान';

  @override
  String get helpfulVideosGoodLatchTitle => 'चांगला लॅच कसा मिळवावा';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'स्तनाग्र वेदना टाळणारा आणि कार्यक्षम दूध हस्तांतरण सुनिश्चित करणारा डीप लॅच मिळवण्यासाठी स्टेप-बाय-स्टेप मार्गदर्शक.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'आईच्या दुधाचा पुरवठा वाढवणे';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'दूध उत्पादन वाढवण्यासाठी पुराव्यावर आधारित टिप्स, ज्यामध्ये स्तनपानाची वारंवारता आणि स्थिती समाविष्ट आहे.';

  @override
  String get helpfulVideosPositionsTitle => 'स्तनपानाच्या स्थिती';

  @override
  String get helpfulVideosPositionsDescription =>
      'क्रॅडल होल्ड, क्रॉस-क्रॅडल, फुटबॉल होल्ड आणि साइड-लाइंग — तुमच्यासाठी सर्वात सोयीस्कर स्थिती शोधा.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'आईचे दूध पंप करणे आणि साठवणे';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'ब्रेस्ट पंप प्रभावीपणे कसा वापरावा आणि काढलेल्या दुधासाठी सुरक्षित साठवणूक मार्गदर्शक तत्त्वे.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'बाळाची मालिश';

  @override
  String get helpfulVideosIndianMassageTitle => 'तेलाने भारतीय बाळाची मालिश';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'खोबरेल किंवा तिळाच्या तेलाचा वापर करून पारंपारिक मालिश तंत्र — नाते, वाढ आणि झोप वाढवते.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'पोटदुखी (Colic) आराम करण्यासाठी मालिश';

  @override
  String get helpfulVideosColicMassageDescription =>
      'हळूवार पोटाची मालिश जी बाळांमधील गॅस आणि पोटदुखी कमी करण्यास मदत करते.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'पूर्ण शरीराची मालिश दिनचर्या';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'नवजात आणि लहान बाळांसाठी डोक्यापासून पायापर्यंतची मालिश दिनचर्या — सुरक्षित आणि शांत करणारी.';

  @override
  String get helpfulVideosCategorySleepTraining => 'झोपेचे प्रशिक्षण';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'झोपण्यापूर्वीची दिनचर्या सेट करणे';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'तुमच्या बाळाच्या मेंदूला झोपेचे संकेत देणारी सुसंगत, शांत दिनचर्या कशी तयार करावी.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'सुरक्षित झोपेची मार्गदर्शक तत्त्वे (SIDS प्रतिबंध)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP सुरक्षित झोपेच्या शिफारसी — पाठीवर झोपणे, कडक पृष्ठभाग, खोली शेअर करणे आणि बरेच काही.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'जागे राहण्याचा कालावधी समजून घेणे';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'जास्त थकवा आणि रात्री उठणे टाळण्यासाठी वयानुसार डुलक्यांची वेळ कशी ठरवावी.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'सौम्य झोप प्रशिक्षण पद्धती';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'फर्बर पद्धत, फेडिंग पद्धत आणि नो-क्राय दृष्टिकोनांचे विहंगावलोकन — फायदे, तोटे आणि निवड कशी करावी.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'रडणे शांत करणे';

  @override
  String get helpfulVideosFiveSTitle => 'हार्वे कार्पची शांत करण्यासाठी ५ S\'s';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — चिडचिड करणाऱ्या नवजात बाळाला लवकर शांत करण्याची सिद्ध पद्धत.';

  @override
  String get helpfulVideosSwaddleTitle => 'नवजात बाळाला स्वॅडल कसे करावे';

  @override
  String get helpfulVideosSwaddleDescription =>
      'योग्य स्वॅडलिंग तंत्र जे बाळाला उबदार, सुरक्षित आणि सैल न होता जास्त वेळ झोपवते.';

  @override
  String get helpfulVideosColicTitle => 'पोटदुखी (Colic) समजून घेणे';

  @override
  String get helpfulVideosColicDescription =>
      'कोलिक म्हणजे काय, त्याची कारणे आणि तीव्र रडणे कमी करण्यास मदत करणाऱ्या पुराव्यावर आधारित धोरणे.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'रडणे शांत करण्यासाठी बेबीवेअरिंग';

  @override
  String get helpfulVideosBabywearingDescription =>
      'बेबीवेअरिंग रडणे कसे कमी करते, विकासास मदत करते आणि तुम्हाला हात मोकळे ठेवण्यास मदत करते.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'पहिले घन पदार्थ';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      '६ महिन्यांत घन आहार सुरू करणे';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'घन आहारासाठी तयारीचे संकेत, काय द्यावे आणि नवीन चव सुरक्षितपणे कशी सुरू करावी.';

  @override
  String get helpfulVideosBlwTitle => 'बेबी-लेड वीनिंग मार्गदर्शक';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW ची ओळख — प्युरीऐवजी सुरुवातीपासून मऊ फिंगर फूड्स देणे आणि ते सुरक्षितपणे कसे करावे.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'बाळासाठी भारतीय पहिले पदार्थ';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'खिचडी, डाळीचे पाणी, नाचणीची लापशी आणि इतर पारंपारिक भारतीय पदार्थ जे पहिल्यांदा खाणाऱ्या बाळांसाठी उत्तम आहेत.';

  @override
  String get helpfulVideosAllergensTitle => 'ऍलर्जेन सुरक्षितपणे सुरू करणे';

  @override
  String get helpfulVideosAllergensDescription =>
      'ऍलर्जीचा धोका कमी करण्यासाठी शीर्ष ऍलर्जेन (शेंगदाणे, अंडी, दुग्धजन्य पदार्थ, मासे) कसे आणि कधी सुरू करावे.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'प्रत्येक पालकाला कधीकधी ओव्हरव्हेल्म्ड वाटते.';

  @override
  String get reassuranceMsgNotPerfect =>
      'तुम्ही परिपूर्ण असण्याची गरज नाही — फक्त उपस्थित राहा.';

  @override
  String get reassuranceMsgAskForHelp => 'मदत मागणे हे शक्तीचे लक्षण आहे.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'तुमच्या बाळाला माहित आहे की तुम्ही त्यांच्यावर प्रेम करता.';

  @override
  String get reassuranceMsgPhaseWillPass => 'हा टप्पा निघून जाईल.';

  @override
  String get reassuranceMsgRestWhenYouCan =>
      'जेव्हा शक्य असेल तेव्हा विश्रांती घ्या.';

  @override
  String get reassuranceMsgYouAreEnough => 'तुम्ही पुरेसे आहात.';

  @override
  String get reassuranceMsgTrustInstincts =>
      'तुमच्या अंतर्ज्ञानावर विश्वास ठेवा.';

  @override
  String get reassuranceMsgOkayToCry => 'रडणेही ठीक आहे.';

  @override
  String get reassuranceMsgNotAlone => 'तुम्ही एकटे नाही आहात.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'तुम्ही काळजी करता याचा अर्थ तुम्ही एक चांगले पालक आहात.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'परिपूर्णतेपेक्षा प्रगती — दररोज.';

  @override
  String get reassuranceHelplineVandrevalaName => 'वंद्रेवाला फाउंडेशन';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '२४/७ मोफत मानसिक आरोग्य हेल्पलाइन — कधीही कॉल करा, दिवस असो वा रात्र.';

  @override
  String get reassuranceHelplineICallName => 'आयकॉल (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'मोफत मानसिक समुपदेशन — सोम-शनि, सकाळी ८ ते रात्री १०.';

  @override
  String get reassuranceHelplineSnehiName => 'स्नेही हेल्पलाइन';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'भावनिक आधार आणि आत्महत्या प्रतिबंध — सोम-शुक्र, सकाळी ८ ते रात्री १०.';

  @override
  String get reassuranceAppBarTitle => 'तुम्ही खूप छान करत आहात';

  @override
  String get reassuranceSupportHelplinesTitle => 'सपोर्ट हेल्पलाइन';

  @override
  String get reassuranceMoreRemindersTitle => 'अधिक रिमाइंडर';

  @override
  String get reassuranceReminderForYouLabel => 'तुमच्यासाठी एक रिमाइंडर';

  @override
  String get reassuranceTapForNextLabel => 'पुढील टेम्पलेट संदर्भासाठी टॅप करा';

  @override
  String get reassuranceBreathingExerciseTitle => 'श्वासोच्छवासाचा व्यायाम';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'तुमची मज्जासंस्था शांत करण्यासाठी ४-४-४ बॉक्स ब्रीदिंग';

  @override
  String get reassuranceReadyLabel => 'तयार';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'श्वास घ्या';

  @override
  String get reassuranceBreathPhaseHold => 'थांबा';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'श्वास सोडा';

  @override
  String get reassuranceBreathPhaseRest => 'विश्रांती';

  @override
  String get reassuranceBreathChipIn => 'इन';

  @override
  String get reassuranceBreathChipHold => 'होल्ड';

  @override
  String get reassuranceBreathChipOut => 'आउट';

  @override
  String get reassuranceStopExerciseButton => 'व्यायाम थांबवा';

  @override
  String get reassuranceStartBreathingButton => 'श्वास घेणे सुरू करा';

  @override
  String get reassuranceCallButton => 'कॉल करा';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'सायकल पूर्ण: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number साठी डायलर उघडता आला नाही';
  }

  @override
  String get waterTrackerAppBarTitle => 'पाणी ट्रॅकर';

  @override
  String get waterTrackerAppBarSubtitle => 'स्वतःला हायड्रेटेड ठेवा.';

  @override
  String get waterTrackerTodaysLogTitle => 'आजचा लॉग';

  @override
  String get waterTrackerErrorLoadingData => 'डेटा लोड करताना त्रुटी';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml मिली';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '$goal मिली लक्ष्यापैकी';
  }

  @override
  String get waterTrackerQuickAddTitle => 'क्विक ॲड';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml मिली';
  }

  @override
  String get waterTrackerSaveError =>
      'जतन करता आले नाही — तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get vaccinationAgeBirth => 'जन्म';

  @override
  String get vaccinationAge6Weeks => '६ आठवडे';

  @override
  String get vaccinationAge10Weeks => '१० आठवडे';

  @override
  String get vaccinationAge14Weeks => '१४ आठवडे';

  @override
  String get vaccinationAge6Months => '६ महिने';

  @override
  String get vaccinationAge9Months => '९ महिने';

  @override
  String get vaccinationAge12Months => '१२ महिने';

  @override
  String get vaccinationAge15Months => '१५ महिने';

  @override
  String get vaccinationAge18Months => '१८ महिने';

  @override
  String get vaccinationAge2Years => '२ वर्षे';

  @override
  String get vaccinationAge4To6Years => '४-६ वर्षे';

  @override
  String get vaccinationScheduleTitle => 'लसीकरण वेळापत्रक';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'लसीकरणाच्या टप्प्यांचा मागोवा घ्या.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'प्रथम बाळाचे तपशील सेट करा';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'तुमच्या बाळाची जन्मतारीख जोडा जेणेकरून आम्ही वैयक्तिक लसीकरण वेळापत्रक तयार करू शकू.';

  @override
  String get vaccinationAppBarTitle => 'लसीकरण';

  @override
  String get vaccinationAppBarSubtitle =>
      'तुमच्या मुलाच्या लसींचा मागोवा घ्या आणि सुरक्षित राहा';

  @override
  String get vaccinationOnTrackTitle => 'तुम्ही ट्रॅकवर आहात';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लसी थकीत आहेत',
      one: '१ लस थकीत आहे',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'सध्या कोणतीही लस थकीत नाही.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'कृपया तुमच्या बालरोगतज्ज्ञांचा सल्ला घ्या.';

  @override
  String get vaccinationGivenLabel => 'दिलेल्या लसी';

  @override
  String get vaccinationCompletedLabel => 'पूर्ण';

  @override
  String get vaccinationAgeGroupsTitle => 'वयोगट';

  @override
  String get vaccinationTrackByAgeSubtitle => 'वयानुसार लसींचा मागोवा घ्या';

  @override
  String get vaccinationSearchHint => 'लसी किंवा आजार शोधा...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'या वयोगटात कोणतीही लस नाही.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" साठी कोणतेही निकाल नाहीत.';
  }

  @override
  String get vaccinationDueOnLabel => 'देय तारीख';

  @override
  String get vaccinationStatusLabel => 'स्थिती';

  @override
  String get vaccinationStatusDone => 'पूर्ण';

  @override
  String get vaccinationStatusOverdue => 'थकीत';

  @override
  String get vaccinationStatusUpcoming => 'आगामी';

  @override
  String get vaccinationNotesLabel => 'नोट्स';

  @override
  String get vaccinationAddNoteLabel => 'नोट जोडा';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title अनमार्क केले';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title पूर्ण म्हणून चिन्हांकित केले';
  }

  @override
  String get vaccinationUndoButton => 'पूर्ववत करा';

  @override
  String get vaccinationMarkDoneButton => 'पूर्ण म्हणून चिन्हांकित करा';

  @override
  String get vaccinationStatusCompleted => 'पूर्ण';

  @override
  String get vaccinationStatusDueNow => 'आता देय';
}
