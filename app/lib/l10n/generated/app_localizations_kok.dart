// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Konkani (`kok`).
class AppLocalizationsKok extends AppLocalizations {
  AppLocalizationsKok([String locale = 'kok']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'App band korchi?';

  @override
  String get shellExitAppBody =>
      'Tumka OneBaby band korunk zai mhunn khatri asa?';

  @override
  String get shellCancelButton => 'Radd korat';

  @override
  String get shellExitButton => 'Band korat';

  @override
  String get shellNavHome => 'Ghor';

  @override
  String get shellNavCry => 'Roddop';

  @override
  String get shellNavSleep => 'Nid';

  @override
  String get shellNavRemind => 'Uddas korat';

  @override
  String get shellNavProfile => 'प्रोफायल';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'हुशार पालकांखातीर AI भुरग्यांची जतनाय';

  @override
  String get splashLoading => 'LOAD ZATA...';

  @override
  String get toolCryAnalyzerTitle => 'Roddop Vishleshan';

  @override
  String get toolCryAnalyzerDescription =>
      'AI vaprun tumchea bhurgeachea roddpacho orth somzun gheat.';

  @override
  String get toolSleepPredictionTitle => 'Nidechi bhavishyavani';

  @override
  String get toolSleepPredictionDescription =>
      'AI-adarith fuddlea nidechea vellar nidechi bhavishyavani.';

  @override
  String get toolTrackerTitle => 'ट्रॅकर';

  @override
  String get toolTrackerDescription => 'Khavop, nid, diaper, vadd ani summary.';

  @override
  String get toolVaccinationTitle => 'Loshikaran Tracker';

  @override
  String get toolVaccinationDescription =>
      'Loshikaranachem velapatrak ani puray zallea kamachi nond.';

  @override
  String get toolDietChartTitle => 'Bhurgeacho Diet Chart';

  @override
  String get toolDietChartDescription => 'Piraye-promann khann ani diet plans.';

  @override
  String get toolUsefulTipsTitle => 'Upkarache Tips';

  @override
  String get toolUsefulTipsDescription => 'Piraye-promann palokponnache tips.';

  @override
  String get toolMythbustersTitle => 'Gomti-bhoram nistavop';

  @override
  String get toolMythbustersDescription =>
      'Bhurgeachea sambhalavishim aslele gair-somoz dur korat.';

  @override
  String get toolHealthRecordsTitle => 'Arogya Records';

  @override
  String get toolHealthRecordsDescription =>
      'Tumchea bhurgeache electronic arogya records.';

  @override
  String get toolRemindersTitle => 'याद (Reminders)';

  @override
  String get toolRemindersDescription => 'Bhurgeache reminders manage korat.';

  @override
  String get toolSoundsTitle => 'Avoz';

  @override
  String get toolSoundsDescription =>
      'Bhurgeak nidunk shant korpi avoz ani lullabies.';

  @override
  String get toolCommunityChatTitle => 'कम्युनिटी चॅट';

  @override
  String get toolCommunityChatDescription =>
      'Her palokam-kodde ulounn ani mahiti vanttat.';

  @override
  String get toolMemoriesTitle => 'Yadi';

  @override
  String get toolMemoriesDescription =>
      'Bhurgeache kherit kshan ani yadi sambhallun dovorat.';

  @override
  String get toolMilestonesTitle => 'मत्वाचे टप्पे (Milestones)';

  @override
  String get toolMilestonesDescription =>
      'Dor ek lhan pavlacho utsov korat (poilem hasop, bosop, crawl...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Upolobdh Features';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count कस्टमायझ मोड्युल्स';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" khatir kainch mellunk na';
  }

  @override
  String get allToolsScreenTitle => 'Soglim Tools';

  @override
  String get allToolsScreenSubtitle =>
      'Shortcuts ani custom palokponnache features sodhun kaddat.';

  @override
  String get allToolsSearchHint => 'Shortcuts sodhat...';

  @override
  String get allToolsUtilityTag => 'उपयोग';

  @override
  String get milestonesScreenTitle => 'मत्वाचे टप्पे';

  @override
  String get milestonesScreenSubtitle => 'Dor ek lhan pavlacho utsov korat ❤';

  @override
  String get milestoneProgressHeading => 'टप्प्यांची प्रगती';

  @override
  String get milestonesHeroTitle =>
      'Tumchea bhurgeache kherit kshan track korat';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Milestones puray zale';

  @override
  String get milestonesNoNeedToTypeTitle => 'Type korchi goroz na!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Kshan ghoddlo ki fott tap korat. Ami tachi tarikh dovor-teli.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days dis';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months mhoine $days dis';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिसांचें',
      one: '1 दिसाचें',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks सप्तकांचें',
      one: '1 सप्तकाचें',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months म्हयन्यांचें',
      one: '1 म्हयन्याचें',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years वर्सांचें',
      one: '1 वर्साचें',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years वर्सां',
      one: '1 वर्स',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months म्हयने',
      one: '1 म्हयनो',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Anink na';

  @override
  String get milestoneMarkAsDoneButton => 'Puray zala mhunn mark korat';

  @override
  String get milestoneFirstSmileTitle => 'Poilem Hasop';

  @override
  String get milestoneFirstSmileSubtitle => 'Poilech pavtti hasop';

  @override
  String get milestoneFirstLaughTitle => 'Poilem Khellop';

  @override
  String get milestoneFirstLaughSubtitle => 'Motan hasop';

  @override
  String get milestoneRollsOverTitle => 'Rolls Over';

  @override
  String get milestoneRollsOverSubtitle => 'Pottar-thavn pathir roll zavop';

  @override
  String get milestoneFirstSitTitle => 'Poilem Bosop';

  @override
  String get milestoneFirstSitSubtitle => 'Adhar nastana bosop';

  @override
  String get milestoneFirstCrawlTitle => 'Poilem Crawl';

  @override
  String get milestoneFirstCrawlSubtitle => 'Hat ani payancher crawl korop';

  @override
  String get milestoneFirstStandTitle => 'Poilem Ubem Ravop';

  @override
  String get milestoneFirstStandSubtitle => 'Adhar gheun ubem ravop';

  @override
  String get milestoneWaveByeTitle => 'Bye Bye korop';

  @override
  String get milestoneWaveByeSubtitle => 'Hat haloun bye bye korop';

  @override
  String get milestoneFirstClapTitle => 'Poilem Talli Vajop';

  @override
  String get milestoneFirstClapSubtitle => 'Hat vajop';

  @override
  String get milestoneFirstWordTitle => 'Poilem Utor';

  @override
  String get milestoneFirstWordSubtitle => 'Poilem utor uloup';

  @override
  String get milestoneFirstStepsTitle => 'Poili Pavlam';

  @override
  String get milestoneFirstStepsSubtitle => 'Adhar nastana cholop';

  @override
  String get trackerAppBarTitle => 'भुरग्यांचो ट्रॅकर';

  @override
  String get trackerAppBarSubtitle => 'Track · Sambhal · Vadd';

  @override
  String get trackerLogsButton => 'नोंदी (Logs)';

  @override
  String get trackerUndoButton => 'रद्द करात (UNDO)';

  @override
  String get trackerSectionFeed => 'KHAVOP';

  @override
  String trackerCountToday(int count) {
    return '$count aiz';
  }

  @override
  String get trackerBreastfeedingHeading => 'अंगावेलें दूध (Breastfeeding)';

  @override
  String get trackerBottleSolidHeading => 'बाटली आनी घट्ट जेवण';

  @override
  String get updateRequiredTitle => 'One Baby अपडेट करात';

  @override
  String get updateRequiredBody =>
      'ही आवृत्ती पोरनी जाल्या. One Baby वापरपाक फुडें वचपाक कृपा करून अपडेट करात — फकत एक खीण लागता.';

  @override
  String get updateRequiredButton => 'आतां अपडेट करात';

  @override
  String get updateRequiredStoreError =>
      'स्टोअर उगडूंक जालो ना. कृपा करून Google Play चेर One Baby सोदात.';

  @override
  String get trackerBreastfeedingLeft => 'अंगावेलें दूध\nदावें';

  @override
  String get trackerBreastfeedingRight => 'अंगावेलें दूध\nउजवें';

  @override
  String get trackerTapToStop => 'Thambunk tap korat';

  @override
  String get trackerTapToStart => 'Suru korunk tap korat';

  @override
  String get trackerTapToLog => 'Log korunk tap korat';

  @override
  String get trackerLabelBottle => 'बॉटल';

  @override
  String get trackerLabelSolidFood => 'घट्ट अन्न';

  @override
  String get trackerLabelSolid => 'घट्ट';

  @override
  String get trackerLabelDiaper => 'डायपर';

  @override
  String get trackerLabelSleep => 'Nid';

  @override
  String get trackerLabelPump => 'पंप (Pump)';

  @override
  String get trackerLabelTemperature => 'Tapman';

  @override
  String get trackerPumpUppercase => 'पंप';

  @override
  String get trackerPumpingInProgress => 'पंपिंग सुरू आसा…';

  @override
  String get trackerDiaperUppercase => 'डायपर';

  @override
  String get trackerSleepUppercase => 'NID';

  @override
  String get trackerAwake => 'Zago';

  @override
  String get trackerSleepingEllipsis => 'Nidta...';

  @override
  String get trackerBabyIsSleepingNow => 'Bhurgo atam nidta';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Bhurgo atam zago asa';

  @override
  String get trackerStartSleepButton => 'Nid suru korat';

  @override
  String get trackerStopSleepButton => 'Nid thamboyat';

  @override
  String get trackerGrowthUppercase => 'VADD';

  @override
  String get trackerGrowthMetricWeight => 'Vozon';

  @override
  String get trackerGrowthMetricHeight => 'Unchay';

  @override
  String get trackerGrowthMetricHead => 'Doxem';

  @override
  String get trackerHeadCircumference => 'Doxeacho gher';

  @override
  String get trackerLatestEntry => 'Nimni nond';

  @override
  String get trackerTemperatureUppercase => 'TAPMAN';

  @override
  String get trackerTempStatusLow => 'उणें';

  @override
  String get trackerTempStatusHigh => 'चड';

  @override
  String get trackerTempStatusNormal => 'सामान्य';

  @override
  String get trackerDiaperWet => 'Olem';

  @override
  String get trackerDiaperDirty => 'Ghan';

  @override
  String get trackerDiaperMixed => 'भरसल्लें (Mixed)';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label नोंद केलें';
  }

  @override
  String get trackerSleepDiscardedTooShort => 'Khub lhan — nid discard keli';

  @override
  String get trackerLogSyncFailedError =>
      'फकत ह्या साधनांत सेव जालां — तुमचें कनेक्शन तपासून परत सिंक करात.';

  @override
  String get trackerSleepStarted => 'Nid suru zali';

  @override
  String get trackerPumpStarted => 'Pump suru zale';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Breast $side suru zali';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return '$side स्तन';
  }

  @override
  String get trackerPumpSessionLabel => 'पंप सत्र';

  @override
  String get trackerSleepStreamLabel => 'न्हीद स्ट्रिम';

  @override
  String get trackerStopButton => 'THAMBOYAT';

  @override
  String get trackerLogAFeedTitle => 'Khavop log korat';

  @override
  String get trackerPickLoggingCategory => 'Logging category vinchat';

  @override
  String get trackerStartLeft => 'Left suru korat';

  @override
  String get trackerStartRight => 'Right suru korat';

  @override
  String get trackerEnterVolume => 'Volume ghatat';

  @override
  String get trackerFoodName => 'Khannachem nanv';

  @override
  String get trackerBottleFeedTitle => 'बॉटल जेवण';

  @override
  String get trackerHowMuchDidBabyDrink => 'Bhurgean kitle piyele?';

  @override
  String get trackerCancelButton => 'Radd korat';

  @override
  String get trackerManualFeedTitle => 'जेवण जोडात';

  @override
  String get trackerManualFeedSubtitle => 'आदींच जाल्लें जेवण नोंद करात';

  @override
  String get trackerStartOrManualSubtitle => 'हें कशें नोंद करपाचें?';

  @override
  String get trackerStartTimerLabel => 'टायमर सुरू करात';

  @override
  String get trackerStartTimerHint => 'आतां सावन लायव्ह ट्रॅक करात';

  @override
  String get trackerEnterManuallyLabel => 'हातान नोंद करात';

  @override
  String get trackerEnterManuallyHint => 'आदींच जालें — वेळ निवडात';

  @override
  String get trackerManualPumpTitle => 'पंप जोडात';

  @override
  String get trackerManualPumpSubtitle => 'आदींच जाल्लें पंप सत्र नोंद करात';

  @override
  String get trackerManualSleepTitle => 'न्हीद जोडात';

  @override
  String get trackerManualSleepSubtitle => 'आदींच जाल्ली न्हीद नोंद करात';

  @override
  String trackerManualStartedAt(String time) {
    return '$time वाजता सुरू';
  }

  @override
  String get trackerManualToday => 'आयज';

  @override
  String get trackerManualMinutesSuffix => 'मिनटां';

  @override
  String get trackerManualLogButton => 'नोंद करात';

  @override
  String get trackerManualDurationError => '1 ते 1440 मिनटां मदीं वेळ दियात';

  @override
  String get trackerSaveDataButton => 'Data sambhallat';

  @override
  String get trackerEnterVolumeRangeError => '1 ani 500 ml modlo volume ghatat';

  @override
  String get trackerSolidFoodTitle => 'घट्ट अन्न';

  @override
  String get trackerWhatDidBabyEat => 'Bhurgean kitem khayle?';

  @override
  String get trackerSolidFoodHint => 'ud. Mashed banana, porridge';

  @override
  String get trackerSaveLogButton => 'Log sambhallat';

  @override
  String get trackerDiaperChangeTitle => 'Diaper bodlop';

  @override
  String get trackerWhatKindWasIt => 'Kitem aslem?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Pumping Session puray zali';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Kitle pump kele? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Volume skip korat';

  @override
  String get trackerConfirmSaveButton => 'Save korunk khatri korat';

  @override
  String get trackerLogGrowthTitle => 'Vadd log korat';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Kitem measurement add korta?';

  @override
  String get trackerSaveButton => 'Sambhallat';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo ani $hi $unit modlo $metric ghatat';
  }

  @override
  String get trackerLogTemperatureTitle => 'Tapman log korat';

  @override
  String get trackerWhatsBabysTemperature => 'Bhurgeachem tapman kitle asa?';

  @override
  String get trackerLogTemperatureButton => 'Tapman log korat';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo ani $hi °$unit modlo tapman ghatat';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Roddop Vishleshan';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'AI insights vaprun bhurgeachea roddpacho orth somzun gheat';

  @override
  String get homeSlideCryAnalyzerButton => 'Atam vishleshan korat';

  @override
  String get homeSlideHealthRecordTitle => 'Bhurgeacho Arogya Record';

  @override
  String get homeSlideTrackerTitle => 'बेबी ट्रॅकर';

  @override
  String get homeQuickToolDietChart => 'डायट चार्ट';

  @override
  String get homeQuickToolSounds => 'Avoz';

  @override
  String get homeQuickToolVaccination => 'Loshikaran';

  @override
  String get homeQuickToolCommunity => 'कम्युनिटी';

  @override
  String get homeQuickToolMilestones => 'मत्वाचे टप्पे';

  @override
  String get homeQuickToolMemories => 'Yadi';

  @override
  String get homeGreetingHello => 'Namaskar,';

  @override
  String get homeDefaultBabyName => 'Tumcho Bhurgo';

  @override
  String get homeWelcomeGreeting => 'येवकार 👋';

  @override
  String get homeSleepPredictionTitle => 'Nidechi bhavishyavani';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Tumchea bhurgeachi fuddli nid kiti asot ti sodhun kaddat.';

  @override
  String get homeViewSleepPredictionButton => 'Nidechi bhavishyavani polleat';

  @override
  String get homeSmartToolsSectionTitle => 'स्मार्ट साधनां';

  @override
  String get homeSectionViewAll => 'Soglim polleat';

  @override
  String get homeTodaysRhythmTitle => 'Aizacho Rhythm';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'वेगींची नोंद (QUICK LOG)';

  @override
  String get homeQuickLogFeedTitle => 'Khavop';

  @override
  String get homeQuickLogSleepTitle => 'Nid';

  @override
  String get homeQuickLogPumpTitle => 'पंप';

  @override
  String get homeQuickLogDiaperTitle => 'डायपर';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pavtti',
      one: '1 pavtti',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count न्हीदो',
      one: '1 न्हीद',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Aizacho Tip';

  @override
  String get homeOpenFullTrackerButton => 'Full tracker ugdat →';

  @override
  String get homeLogAFeedSheetTitle => 'Khavop log korat';

  @override
  String get homeFeedOptionBreastLeft => 'अंगावेलें दूध — दावें';

  @override
  String get homeFeedLabelBreastLeft => 'दावें स्तन';

  @override
  String get homeFeedOptionBreastRight => 'अंगावेलें दूध — उजवें';

  @override
  String get homeFeedLabelBreastRight => 'उजवें स्तन';

  @override
  String get homeFeedOptionBottle => 'Bottle — ml ghatat';

  @override
  String get homeBottleFeedSheetTitle => 'बॉटल जेवण';

  @override
  String get homeFeedLabelBottle => 'बॉटल';

  @override
  String get homeFeedOptionSolid => 'Solid food — nanv ghatat';

  @override
  String get homeSolidFoodSheetTitle => 'घट्ट अन्न';

  @override
  String get homeSolidFoodHint => 'ud. Mashed banana';

  @override
  String get homeFeedLabelSolid => 'घट्ट';

  @override
  String get homeLogPumpingSheetTitle => 'Pumping log korat';

  @override
  String get homePumpLabel => 'पंप';

  @override
  String get homeLogDiaperSheetTitle => 'Diaper bodlop log korat';

  @override
  String get homeDiaperKindWet => 'Olem';

  @override
  String get homeDiaperKindDirty => 'Ghan';

  @override
  String get homeDiaperKindMixed => 'भरसल्लें';

  @override
  String get homeDiaperLabel => 'डायपर';

  @override
  String get homeAmountVolumeError => '1 ani 500 ml modlo volume ghatat';

  @override
  String get homeGenericSaveButton => 'Sambhallat';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note नोंद केलें';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label नोंद केलें';
  }

  @override
  String get homeTipDailyRoutine =>
      'Bhurgeak lhou nidunk bed-time routine palat.';

  @override
  String get homeTipTummyTime =>
      'Zago astana tummy time dilian man ani khande majbut zatat.';

  @override
  String get homeTipHungerCues =>
      'Bhurgeak bhuk laglea mhunn kollta, roddpachea adim hat chabop adi lakshat gheat.';

  @override
  String get homeTipDimRoom =>
      'Rati shant ani lhou ujvadd asleli kholi bhurgeak dis ani rat somzun ghevunk adhar dita.';

  @override
  String get homeTipTalkSing =>
      'Bhurgeak-kodde ulounn ani gaunn korat — poilea disasaun bhas vaddta.';

  @override
  String get homeTipBurping =>
      'Khavop zalea uprant bhurgeak burp korunk diun gas komi korat.';

  @override
  String get homeTipWakeWindows =>
      'Wake windows lakshat gheat: bhurgo khub thaklo zalear nidunk chodd tras zata.';

  @override
  String get homeTipSkinToSkin =>
      'Skin-to-skin contact bhurgeak shant korta ani tapman control korta.';

  @override
  String get homeTipSterilise =>
      'Bottle sterilise korat ani khavop toyar korche adim hat dhuvat.';

  @override
  String get homeTipWetDiapers =>
      'Oli diaper track korat — disak 6 vo chodd zalear bhurgo borobar khata.';

  @override
  String get homeTipCereal =>
      'Doctoran sangina zalear bottle-nt cereal ghalum naka.';

  @override
  String get homeTipReadDaily =>
      'Bhurgeak dor dis vachun dakoyat — tumcho avoz bhurgeak avodta.';

  @override
  String get homeTipOneFoodAtATime =>
      'Ek navin khann ek pavtti diun 3 dis vat polleat.';

  @override
  String get homeTipBareCrib =>
      'Crib-nt kainch naka: takye, kamboll vo khellni naka.';

  @override
  String get bottomNavHome => 'Ghor';

  @override
  String get bottomNavCry => 'Roddop';

  @override
  String get bottomNavQuickLog => 'वेगींची नोंद';

  @override
  String get bottomNavReminders => 'याद (Reminders)';

  @override
  String get bottomNavProfile => 'प्रोफायल';

  @override
  String get phoneOtpInvalidNumber => 'Valid 10-digit mobile number ghatat';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Code +91 $phone kade dhaddla';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Code ghatat';

  @override
  String get phoneOtpLoginTitle => 'Phone-an login korat';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Ami +91 $phone kade 6-digit code dhaddla';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Tumcho number verify korunk ami 6-digit code dhaddteli.';

  @override
  String get phoneOtpMobileNumberHint => 'मोबाईल नंबर';

  @override
  String get phoneOtpSendCodeButton => 'Code dhaddat';

  @override
  String get phoneOtpVerifyContinueButton => 'तपासात आनी फुडें वचात';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '${seconds}s modim code porot dhaddat';
  }

  @override
  String get phoneOtpResendCodeButton => 'Code porot dhaddat';

  @override
  String get phoneOtpChangeNumberButton => 'Number bodlat';

  @override
  String get authEnterEmailFirst =>
      'Adim tumcho email ghatat, magir Forgot password tap korat.';

  @override
  String get authResetLinkSentIfExists => 'Email aslear, reset link dhaddla.';

  @override
  String get authResetEmailFailed =>
      'Reset email dhaddunk zaina. Porot prayatn korat.';

  @override
  String get authYourNameLabel => 'Tumchem Nanv';

  @override
  String get authYourNameHint => 'ud. Priya Sharma';

  @override
  String get authNameRequiredError => 'Nanv gorjechem';

  @override
  String get authEmailAddressLabel => 'इमेल पतो';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'Email gorjechem';

  @override
  String get authEmailInvalidError => 'Valid email ghatat';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get authPasswordHint => 'उण्यांत उणे 6 अक्षरां';

  @override
  String get authPasswordRequiredError => 'Password gorjechem';

  @override
  String get authPasswordTooShortError => 'Password 8 characters asunk zai';

  @override
  String get authPasswordComplexityError =>
      'Password-nt ek akshar ani ek number asunk zai';

  @override
  String get authForgotPasswordLink => 'Password visarle?';

  @override
  String get authSignInButton => 'साइन इन (Sign In)';

  @override
  String get authSignUpButton => 'साइन अप (Sign Up)';

  @override
  String get authOrContinueWith => 'vo continue korat';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'फोन';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Account na? ';

  @override
  String get authHaveAccountPrompt => 'Account asa? ';

  @override
  String get authContinueAsDemo => 'Demo mhunn continue korat';

  @override
  String get authGoogleSignInUnavailable => 'Google sign-in upolobdh na.';

  @override
  String get authGoogleSignInFailed =>
      'Google sign-in failed. Porot prayatn korat.';

  @override
  String get authAppleSignInFailed =>
      'Apple sign-in failed. Porot prayatn korat.';

  @override
  String get babyDetailsPhotoPickerError => 'Photo picker ugdunk zaina';

  @override
  String get babyDetailsSelectDobError => 'Bhurgeachi janm-tarikh vinchat';

  @override
  String get babyDetailsSelectGenderError => 'Bhurgeachem ling vinchat';

  @override
  String get babyDetailsDefaultBabyName => 'Tumcho Bhurgo';

  @override
  String get babyDetailsSaveError => 'Sambhallunk zaina. Porot prayatn korat.';

  @override
  String get babyDetailsAppBarTitle => 'Tumchea bhurgeavishim sanga';

  @override
  String get babyDetailsAppBarSubtitle => 'Bhurgeacho pravas personalize korat';

  @override
  String get babyDetailsNameLabel => 'Bhurgeachem nanv (optional)';

  @override
  String get babyDetailsNameHint => 'मिला';

  @override
  String get babyDetailsBirthDateLabel => 'Janm-tarikh';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Tarikh vinchat';

  @override
  String get babyDetailsGenderLabel => 'Ling';

  @override
  String get babyDetailsGenderBoy => 'Bhurgo';

  @override
  String get babyDetailsGenderGirl => 'Bhurgi';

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
  String get babyDetailsDimensionsLabel => 'मापां';

  @override
  String get babyDetailsOptionalTag => '(विकल्पीक)';

  @override
  String get babyDetailsHeightLabel => 'Unchay';

  @override
  String get babyDetailsWeightLabel => 'Vozon';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Doxeacho gher';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Soglim details sambhallat';

  @override
  String get babyDetailsSkipButton => 'Atam skip korat';

  @override
  String get languageChooseYourLanguageTitle => 'Tumchi bhas vinchat';

  @override
  String get languageChangeAnytimeInSettings =>
      'Tumhi Settings-nt kaddich bhas bodlu yeta.';

  @override
  String get languageSearchHint => 'Bhas sodhat';

  @override
  String get languageNoLanguagesFound => 'Bhas mellunk na';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Her keywords vaprun sodhat';

  @override
  String get languageRecommendedSectionTitle => 'शिफारस केल्लीं (RECOMMENDED)';

  @override
  String get languageIndianLanguagesSectionTitle => 'भारतीय भासो';

  @override
  String languageCountLanguages(int count) {
    return '$count bhaso';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'देशाच्यो भासो';

  @override
  String languageCountCountries(int count) {
    return '$count des';
  }

  @override
  String get languageShowLess => 'उणें दाखोवयात';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count chodd bhaso';
  }

  @override
  String get languageIndianLanguagesLabel => 'भारतीय भासो';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count chodd des';
  }

  @override
  String get languageCountryLanguagesLabel => 'देशाच्यो भासो';

  @override
  String get languageContinueButton => 'फुडें वचात';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Anink Indian Bhaso';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Anink Indian bhaso lhou-lhou yeteli!';

  @override
  String get languageMoreCountriesDialogTitle => 'Anink Des';

  @override
  String get languageMoreCountriesDialogBody => 'Anink des lhou-lhou yeteli!';

  @override
  String get languageOkButton => 'बरें (OK)';

  @override
  String get adminTabDashboard => 'डॅशबोर्ड';

  @override
  String get adminTabUsers => 'वापरपी (Users)';

  @override
  String get adminTabMessages => 'संदेश (Messages)';

  @override
  String get adminTabPrompts => 'प्रॉम्प्ट्स (Prompts)';

  @override
  String get adminTabSamples => 'सॅम्पल्स';

  @override
  String get adminTabTools => 'साधनां';

  @override
  String get adminPanelTitle => 'अॅडमिन पॅनल';

  @override
  String get adminNoAccessTitle => 'अॅक्सेस ना';

  @override
  String get adminAccessRequiredBody => 'Admin access gorjechem';

  @override
  String get adminStatTotalUsers => 'एकूण वापरपी';

  @override
  String get adminStatActiveUsers => 'अॅक्टिव वापरपी';

  @override
  String get adminStatMessages => 'संदेश';

  @override
  String get adminStatCryAnalyses => 'रडपाचें विश्लेषण';

  @override
  String get adminStatPrompts => 'प्रॉम्प्ट्स';

  @override
  String get adminStatCrySamples => 'रडपाचे सॅम्पल';

  @override
  String get adminDashboardHeading => 'अॅडमिन डॅशबोर्ड';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby प्लॅटफॉर्म ओव्हरव्ह्यू';

  @override
  String get adminPlatformStatsHeading => 'प्लॅटफॉर्म स्टॅट्स';

  @override
  String get adminSearchUsersHint => 'Users sodhat…';

  @override
  String get adminFilterAll => 'Soglim';

  @override
  String get adminFilterAdmins => 'अॅडमिन्स';

  @override
  String get adminFilterUsers => 'वापरपी';

  @override
  String get adminFilterBanned => 'बॅन केल्ले';

  @override
  String get adminNoUsersFound => 'Users mellunk na';

  @override
  String adminErrorWithMessage(String message) {
    return 'चूक: $message';
  }

  @override
  String get adminDeleteUserTitle => 'User delete korat';

  @override
  String adminDeleteUserBody(String name) {
    return '$name delete korat? Hem porot korunk zaina.';
  }

  @override
  String get adminCancelButton => 'Radd korat';

  @override
  String get adminDeleteButton => 'काडून उडयात';

  @override
  String get adminUnknownLabel => 'अज्ञात';

  @override
  String get adminBadgeAdmin => 'अॅडमिन';

  @override
  String get adminBadgeBanned => 'बॅन केल्ले';

  @override
  String get adminMakeAdminAction => 'अॅडमिन करात';

  @override
  String get adminRemoveAdminAction => 'अॅडमिन काडून उडयात';

  @override
  String get adminUnbanUserAction => 'वापरप्याक अनबॅन (Unban) करात';

  @override
  String get adminBanUserAction => 'वापरप्याक बॅन करात';

  @override
  String adminSelectedCount(int count) {
    return '$count vinchle';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count संदेश';
  }

  @override
  String get adminSelectAction => 'वेंचून काडात';

  @override
  String get adminNoMessages => 'Messages na';

  @override
  String get adminDeleteMessageTitle => 'Message delete korat';

  @override
  String get adminDeleteMessageBody =>
      'Ho message delete korat? Hem porot korunk zaina.';

  @override
  String get adminDeleteMessagesTitle => 'Messages delete korat';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count messages delete korat?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'वापरपी';

  @override
  String adminPromptsCount(int count) {
    return '$count प्रॉम्प्ट्स';
  }

  @override
  String get adminNewButton => 'नवें';

  @override
  String get adminNoPrompts => 'Prompts na';

  @override
  String get adminEditPromptTitle => 'Prompt edit korat';

  @override
  String get adminNewPromptTitle => 'नवो प्रॉम्प्ट';

  @override
  String get adminNameFieldLabel => 'Nanv';

  @override
  String get adminContentFieldLabel => 'सामग्री (Content)';

  @override
  String get adminSaveButton => 'Sambhallat';

  @override
  String get adminDeletePromptTitle => 'Prompt delete korat';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" delete korat?';
  }

  @override
  String get adminThisPromptFallback => 'ho prompt';

  @override
  String get adminUntitledLabel => 'शीर्षक नाशिल्लें (Untitled)';

  @override
  String get adminBadgeActive => 'अॅक्टिव';

  @override
  String adminSamplesCount(int count) {
    return '$count सॅम्पल्स';
  }

  @override
  String get adminNoCrySamples => 'Cry samples na';

  @override
  String get adminEditSampleTitle => 'Sample edit korat';

  @override
  String get adminNewCrySampleTitle => 'नवो रडपाचो सॅम्पल';

  @override
  String get adminLabelFieldHint => 'Label (ud. Hunger)';

  @override
  String get adminAudioUrlFieldLabel => 'ऑडिओ URL';

  @override
  String get adminNotesFieldLabel => 'नोंदी (Notes)';

  @override
  String get adminDeleteSampleTitle => 'Sample delete korat';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" delete korat?';
  }

  @override
  String get adminThisSampleFallback => 'ho sample';

  @override
  String get adminToggleToolVisibilityBody =>
      'Soglea users khatir tool visibility toggle korat';

  @override
  String get adminHiddenToolsSaved => 'Hidden tools sambhallat';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Hidden tools sambhallunk zaina: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'क्राय अॅनालायझर';

  @override
  String get adminDefaultToolSleepTracker => 'स्लीप ट्रॅकर';

  @override
  String get adminDefaultToolDailyTracker => 'डेली ट्रॅकर';

  @override
  String get adminDefaultToolVaccination => 'लसीकरण';

  @override
  String get adminDefaultToolReminders => 'याद (Reminders)';

  @override
  String get adminDefaultToolMemories => 'यादी';

  @override
  String get adminDefaultToolCommunity => 'कम्युनिटी';

  @override
  String get adminDefaultToolSoothingSounds => 'शांत करपी आवाज';

  @override
  String get adminDefaultToolTipsAdvice => 'टिप्स आनी सल्लो';

  @override
  String get adminDefaultToolWaterTracker => 'वॉटर ट्रॅकर';

  @override
  String get notificationsScreenTitle => 'नोटीफिकेशन्स (Notifications)';

  @override
  String get notificationsTimeJustNow => 'आत्तांच';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes मिणटां पयलीं';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours वरां पयलीं';
  }

  @override
  String get notificationsTimeYesterday => 'काल';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days दीस पयलीं';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks सप्तकां पयलीं';
  }

  @override
  String get notificationsEmptyTitle => 'Notifications na';

  @override
  String get notificationsEmptyBody =>
      'Tumka soglim mahiti mellta! Ami reminders, milestones ani tips khatir notify korteli.';

  @override
  String get notificationsSetReminderButton => 'Reminder set korat';

  @override
  String get notificationsErrorTitle => 'Notifications load korunk zaina';

  @override
  String get notificationsErrorBody =>
      'Connection check korat ani porot prayatn korat.';

  @override
  String get notificationsTryAgainButton => 'Porot prayatn korat';

  @override
  String get communityScreenTitle => 'कम्युनिटी';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 mhoine';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 mhoine';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 mhoine';

  @override
  String get communityCategorySleep => 'Nid';

  @override
  String get communityLoadError => 'Community load korunk zaina';

  @override
  String get communityComposerHint => 'Kitem tori type korat...';

  @override
  String get communityPostFailed => 'Post korunk zaina — porot prayatn korat';

  @override
  String get communityHideReplies => 'Replies lipoyat';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies polleat',
      one: '1 reply polleat',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'पालक';

  @override
  String get communityMenuDelete => 'पोस्ट काडून उडयात';

  @override
  String get communityMenuReport => 'पोस्टाची तक्रार करात';

  @override
  String get communityMenuBlock => 'ह्या वापरप्याक ब्लॉक करात';

  @override
  String get communityDeleteConfirmTitle => 'ही पोस्ट काडून उडोवची?';

  @override
  String get communityReportedToast =>
      'तक्रार केल्ल्या खातीर देव बरें करूं. आमी ही पोस्ट तपासतले.';

  @override
  String get communityBlockedToast =>
      'आतां तुमकां ह्या वापरप्याच्यो पोस्ट दिसचो नात.';

  @override
  String get communityRulesTitle => 'समुदायाचे नेम';

  @override
  String get communityRulesBody =>
      'ही आवय-बापायखातीर एक मायाळू आनी आदार दिवपी सुवात. पोस्ट करून, तुमी अपमानकारक, द्वेशपूर्ण, लैंगीक वा त्रास दिवपी मजकूर वा स्पॅम वांटून घेवचो ना हाका मान्यताय दितात. हे नेम मोडपी पोस्ट काडून उडयतात, आनी नेम मोडपी कोणाचीय तुमी तक्रार करूं येता वा ताका ब्लॉक करूं येता.';

  @override
  String get communityRulesAgree => 'हांव मान्य करतां';

  @override
  String get communityPostRejected =>
      'तुमच्या पोस्टांत हांगा परवानगी नाशिल्ली भास आसा. उपकार करून ती बदलून परत यत्न करात.';

  @override
  String get communityRetryButton => 'परत यत्न करात';

  @override
  String get communityEmptyState =>
      'हांगा अजून खंयचीच पोस्ट ना. पयलीं नमस्कार म्हणात!';

  @override
  String get searchScreenHint => 'Tools, tips, screens sodhat…';

  @override
  String get searchEmptyStateTitle => 'Tumka kitem zai?';

  @override
  String get searchEmptyStateSubtitle =>
      'Tools, screens ani tips ekach zagear sodhat.';

  @override
  String get searchSuggestionSleep => 'Nid';

  @override
  String get searchSuggestionFeed => 'Khavop';

  @override
  String get searchSuggestionCry => 'Roddop';

  @override
  String get searchSuggestionVaccine => 'लस';

  @override
  String get searchSuggestionSounds => 'Avoz';

  @override
  String get searchSuggestionTips => 'टिप्स';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" khatir kainch mellunk na';
  }

  @override
  String get searchNoResultsHint =>
      'Her keywords vaprun sodhat vo All Tools polleat.';

  @override
  String get searchBrowseAllToolsButton => 'Soglim Tools polleat';

  @override
  String get searchItemCryAnalyzerTitle => 'क्राय अॅनालायझर';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Bhurgeachea roddpacho orth somzun gheat';

  @override
  String get searchItemSleepTrackerTitle => 'स्लीप ट्रॅकर';

  @override
  String get searchItemSleepTrackerSubtitle => 'Dor ek nid track korat';

  @override
  String get searchItemSleepAnalysisTitle => 'न्हीदेचें विश्लेषण';

  @override
  String get searchItemSleepAnalysisSubtitle => 'Nidechi mahiti ani charts';

  @override
  String get searchItemSleepPredictionTitle => 'न्हीदेचो अदमास';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-adarith fuddlea nidechi bhavishyavani';

  @override
  String get searchItemFeedTrackerTitle => 'फीड ट्रॅकर';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Bottle feeds, solids ani udak track korat';

  @override
  String get searchItemBreastfeedingTitle => 'अंगावेलें दूध (Breastfeeding)';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Breastfeeding sessions track korat';

  @override
  String get searchItemWaterTrackerTitle => 'वॉटर ट्रॅकर';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Disachi udkachi garaz track korat';

  @override
  String get searchItemVaccinationTitle => 'लसीकरण';

  @override
  String get searchItemVaccinationSubtitle => 'Loshikaranachem velapatrak';

  @override
  String get searchItemDietChartTitle => 'डायट चार्ट';

  @override
  String get searchItemDietChartSubtitle => 'Piraye-promann khann';

  @override
  String get searchItemMemoriesTitle => 'यादी';

  @override
  String get searchItemMemoriesSubtitle => 'Kherit kshan sambhallat';

  @override
  String get searchItemSoundsTitle => 'Avoz';

  @override
  String get searchItemSoundsSubtitle => 'White noise ani lullabies';

  @override
  String get searchItemTipsHelpTitle => 'टिप्स आनी मदत';

  @override
  String get searchItemTipsHelpSubtitle => 'Palokponnache tips';

  @override
  String get searchItemMythBustersTitle => 'गैरसमज पयस करात';

  @override
  String get searchItemMythBustersSubtitle => 'Gair-somoz dur korat';

  @override
  String get searchItemHelpfulVideosTitle => 'उपयुक्त व्हिडिओ';

  @override
  String get searchItemHelpfulVideosSubtitle => 'Khavop, nid ani her mahiti';

  @override
  String get searchItemReassuranceTitle => 'दिलासो (Reassurance)';

  @override
  String get searchItemReassuranceSubtitle => 'Palokank adhar';

  @override
  String get searchItemCommunityTitle => 'कम्युनिटी';

  @override
  String get searchItemCommunitySubtitle => 'Her palokam-kodde ulounn';

  @override
  String get searchItemRemindersTitle => 'याद (Reminders)';

  @override
  String get searchItemRemindersSubtitle => 'Khavop ani meds khatir alerts';

  @override
  String get searchItemHealthRecordsTitle => 'भलायकेची नोंद';

  @override
  String get searchItemHealthRecordsSubtitle => 'Bhurgeache arogya records';

  @override
  String get searchItemMilestonesTitle => 'मत्वाचे टप्पे';

  @override
  String get searchItemMilestonesSubtitle => 'Lhan pavlam celebrate korat';

  @override
  String get searchItemProfileTitle => 'प्रोफायल';

  @override
  String get searchItemProfileSubtitle => 'Account settings update korat';

  @override
  String get searchItemNotificationsTitle => 'नोटीफिकेशन्स';

  @override
  String get searchItemNotificationsSubtitle => 'App notifications polleat';

  @override
  String get ehrCategoryAll => 'Soglim';

  @override
  String get ehrCategoryDoctorVisit => 'दोतोराक भेट';

  @override
  String get ehrCategoryPrescription => 'प्रिस्क्रिप्शन';

  @override
  String get ehrCategoryAllergy => 'अॅलर्जी';

  @override
  String get ehrCategoryLabResults => 'लॅब रिझल्ट्स';

  @override
  String get ehrScreenTitle => 'भलायकेची नोंद';

  @override
  String get ehrScreenSubtitle => 'Arogya mahiti manage korat';

  @override
  String get ehrAddButton => 'अॅड (Add) करात';

  @override
  String get ehrDataProtectedBanner =>
      'Tumcho data protected ani encrypted asa';

  @override
  String get ehrPrivacyFooterTitle => 'Tumchi privacy, amchi priority';

  @override
  String get ehrPrivacyFooterBody =>
      'Ami tumchi arogya mahiti private ani secure dovorunk encryption vaprat.';

  @override
  String get ehrDeleteRecordTitle => 'Record delete korat?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" kaddat? Hem porot korunk zaina.';
  }

  @override
  String get ehrDeleteButton => 'काडून उडयात (Delete)';

  @override
  String get ehrAttachmentFallback => 'अटॅचमेंट';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Records mellunk na';

  @override
  String get ehrNoRecordsYetTitle => 'Health records na';

  @override
  String get ehrTryDifferentFilterBody => 'Her category vinchat.';

  @override
  String get ehrEmptyStateBody =>
      'Doctor visits, prescriptions, allergies add korat.';

  @override
  String get ehrAddFirstRecordButton => 'Poilo record add korat';

  @override
  String get ehrGalleryPermissionError =>
      'Gallery ugdunk zaina — permission check korat';

  @override
  String get ehrFileTooLargeError => 'File khub vhodd — max 5 MB';

  @override
  String get ehrPickDocumentError => 'Document vinchunk zaina';

  @override
  String get ehrTitleRequiredError => 'Title add korat';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category khatir document vo photo attach korat';
  }

  @override
  String get ehrNewRecordTitle => 'नवी भलायकेची नोंद';

  @override
  String get ehrEditRecordTitle => 'नोंद संपादित करात';

  @override
  String get ehrTitleFieldLabel => 'शीर्षक (Title)';

  @override
  String get ehrTitleFieldHint => 'ud. Pediatric checkup';

  @override
  String get ehrCategoryFieldLabel => 'विभाग';

  @override
  String get ehrDateFieldLabel => 'Tarikh';

  @override
  String get ehrDetailsFieldLabel => 'तपशील';

  @override
  String get ehrDetailsFieldHint => 'Notes, dosage, doctor nanv, adi.';

  @override
  String get ehrAttachmentRequiredLabel => 'Attachment (gorjechem)';

  @override
  String get ehrAttachmentOptionalLabel => 'अटॅचमेंट (विकल्पीक)';

  @override
  String get ehrAttachedFileFallback => 'अटॅच केल्ली फायल';

  @override
  String get ehrPhotoButton => 'फोटो';

  @override
  String get ehrDocumentButton => 'डॉक्युमेंट';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Roddop record korat ani AI insights gheat.';

  @override
  String get cryAnalyzerConsentTitle => 'AI-आधारीत क्राय अॅनालिसिस';

  @override
  String get cryAnalyzerConsentBody =>
      'Ami lhan audio clip record korun OpenAI-k dhaddtat.\n\n• Audio save zaina\n• Result (ud. \"Hungry\") history-nt urta\n• Tumhi history kaddich delete korunk yeta';

  @override
  String get cryAnalyzerConsentCancelButton => 'Radd korat';

  @override
  String get cryAnalyzerConsentContinueButton => 'फुडें वचात';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'जेवण नोंद केलें ✓';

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
      'दूद दियात — आवयचें दूद वा बाटली, तुमचें भुरगें सदांच जें घेता तें.';

  @override
  String get cryStepsHungry2 =>
      'भुकेच्यो खुणो पळयात, जशें तोंडान सोदप वा हात चोखप.';

  @override
  String get cryStepsHungry3 =>
      'दूद दितना मदीं आनी उपरांत भुरग्याक ढेंकर काडयात.';

  @override
  String get cryStepsSleepy1 => 'उजवाड मंद करात आनी कूड शांत दवरात.';

  @override
  String get cryStepsSleepy2 => 'भुरग्याक लागीं धरून हळूच झुलयात.';

  @override
  String get cryStepsSleepy3 =>
      'भुरगें न्हिदेंत आसून लेगीत जागें आसतना पाठीर न्हिदयात.';

  @override
  String get cryStepsPain1 => 'डायपर पळयात आनी ओलें वा मेळें आसल्यार बदलात.';

  @override
  String get cryStepsPain2 =>
      'ढेंकराखातीर भुरग्याक सरळ धरात, वा पोटार हळूच हात फिरयात.';

  @override
  String get cryStepsPain3 =>
      'चड हून वा थंड ना आनी कपडे घट्ट नात हाची खात्री करात.';

  @override
  String get cryStepsAttention1 => 'भुरग्याक उखलून लागीं धरात.';

  @override
  String get cryStepsAttention2 =>
      'हळूच उलयात वा गायात आनी मोगान दोळ्यांत पळयात.';

  @override
  String get cryStepsAttention3 =>
      'भोंवतणी गर्दी वा आवाज आसल्यार शांत कुडींत वचात.';

  @override
  String get cryStepsUncertain1 => 'भुरग्याक लागीं धरून हळूच शांत करात.';

  @override
  String get cryStepsUncertain2 =>
      'मुळावीं गजालीं तपासात: डायपर, निमणें दूद आनी तापमान.';

  @override
  String get cryStepsUncertain3 =>
      'रडप तुमच्या भुरग्याखातीर असामान्य दिसल्यार भुरग्यांच्या दोतोराक फोन करात.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Microphone access off asa. Settings-nt enable korat.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Microphone permission gorjechem.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Recording suru korunk zaina. Porot prayatn korat.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Khub lhan. Thodde second record korat.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Roddop aikunk na — bhurgeak lagim haddun porot prayatn korat.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Analysis korunk zaina. Porot prayatn korat.';

  @override
  String get cryAnalyzerGenericError =>
      'Kitem tori chukla. Porot prayatn korat.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'विश्लेषण करता…';

  @override
  String get cryAnalyzerTapToRecord => 'Record korunk tap korat';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Ami tumka bhurgeak somzun ghevunk adhar ditat.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'खाजगी (Private)';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'Tumcho data safe asa';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'विस्वासी';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Palokam-ni avodlele';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'Aiz $count analyses urleat';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'हालिंचीं विश्लेषणां';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% खात्री';
  }

  @override
  String get cryAnalyzerResultHmm => 'हंम्म…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'बरो अदमास $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'भुरगें अशें दिसता $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Roddop spast na — tumchea instincts-cher visvas dovorat.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Hea-i asunk yeta: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Roddop chalu urlear vo bhurgeak tras zata oxem dislear doctorak contact korat.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Atam kitem korunk zai';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Feed log korat';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Nid suru korat';

  @override
  String get cryAnalyzerFeedbackThanks => 'Feedback khatir dhanyavad!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Hem borobar aslem?';

  @override
  String get cryAnalyzerListenAgainButton => 'Porot aikun gheat';

  @override
  String get cryAnalyzerDoneButton => 'जालें';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Hem guidance asa, medical diagnosis nhoi. · $count urleat';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Hem guidance asa, medical diagnosis nhoi.';

  @override
  String get cryAnalyzerTryAgainButton => 'Porot prayatn korat';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Settings ugdat';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'आत्तांच';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes मिणटां पयलीं';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours वरां पयलीं';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days दीस पयलीं';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Nimne khavop:';

  @override
  String get memoriesScreenTitle => 'Yadi';

  @override
  String get memoriesScreenSubtitle => 'Dor ek kshan sambhallat ⭐';

  @override
  String get memoriesAddMemoryButton => 'Yadi add korat';

  @override
  String get memoriesDeleteConfirmTitle => 'Yadi delete korat?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" kaddat? Hem porot korunk zaina.';
  }

  @override
  String get memoriesCancelButton => 'Radd korat';

  @override
  String get memoriesDeleteButton => 'काडून उडयात';

  @override
  String get memoriesDeletedToast => 'Yadi delete zali';

  @override
  String get memoriesDeleteFailedToast => 'Yadi delete korunk zaina';

  @override
  String get memoriesSavedToast => 'Yadi sambhalli!';

  @override
  String get memoriesSaveFailedToast =>
      'Sambhallunk zaina — connection check korat';

  @override
  String get memoriesRetryButton => 'Porot prayatn korat';

  @override
  String get memoriesNoMemoriesYet => 'Yadi na. Suru korunk khala tap korat!';

  @override
  String get memoriesGalleryPermissionError =>
      'Gallery ugdunk zaina — permission check korat';

  @override
  String get memoriesTakePhoto => 'फोटो काडात';

  @override
  String get memoriesChooseFromGallery => 'गॅलरींतल्यान वेंचात';

  @override
  String get memoriesCameraError =>
      'कॅमेरा उगडूंक जालो ना. तुमी गॅलरींतल्यान फोटो वेंचूं येता.';

  @override
  String get memoriesTitleRequiredError => 'Yadi khatir title add korat';

  @override
  String get memoriesAddNewMemoryTitle => 'New Yadi';

  @override
  String get memoriesTapToAddPhoto => 'Photo add korunk tap korat';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Photos secure asat. Sensitive photos add korum naka.';

  @override
  String get memoriesTitleFieldLabel => 'शीर्षक *';

  @override
  String get memoriesTitleFieldHint => 'ud., Poilem hasop, poili pavlam…';

  @override
  String get memoriesNoteFieldLabel => 'नोंद (विकल्पीक)';

  @override
  String get memoriesNoteFieldHint => 'Hea kshanavishim sanga…';

  @override
  String get memoriesSaveMemoryButton => 'Yadi sambhallat';

  @override
  String get memoriesEmptyTitle => 'Poili yadi add korat';

  @override
  String get memoriesEmptyBody =>
      'Photo vo video add korunk + button tap korat.';

  @override
  String get memoriesFeaturePrivateTitle => 'खाजगी आनी सुरक्षित';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Fokot tumka tumche yadi distat.';

  @override
  String get memoriesFeatureBackupTitle => 'ऑटो बॅकअप';

  @override
  String get memoriesFeatureBackupSubtitle => 'Tumche yadi safe asat.';

  @override
  String get memoriesFeatureTimelineTitle => 'क्षणांची टायमलाइन';

  @override
  String get memoriesFeatureTimelineSubtitle => 'Bhurgeachi vadd polleat.';

  @override
  String get memoriesSafeFooterTitle => 'Tumche yadi safe asat';

  @override
  String get memoriesSafeFooterBody =>
      'Ami tumche yadi private ani secure dovoratat.';

  @override
  String get userProfileUpdatedSuccess => 'Profile update zali!';

  @override
  String get userProfileEditTitle => 'प्रोफायल संपादित करात';

  @override
  String get userProfileTapToChangePhoto => 'Photo bodlunk tap korat';

  @override
  String get userProfileDisplayNameLabel => 'दाखोवपाचें नांव';

  @override
  String get userProfileYourNameHint => 'Tumchem nanv';

  @override
  String get userProfileEmailLabel => 'इमेल';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'बदल सेव्ह करात';

  @override
  String get userProfileEmptyNameError => 'Display name khali asunk zaina';

  @override
  String get userProfileSaveFailedError =>
      'Profile save korunk zaina. Porot prayatn korat.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Adim bhurgeachi details set korat';

  @override
  String get profilePhotoUpdated => 'Photo update zali';

  @override
  String get profilePhotoUpdateFailed => 'Photo update korunk zaina';

  @override
  String get profileMetricWeight => 'Vozon';

  @override
  String get profileMetricHeight => 'Unchay';

  @override
  String get profileMetricHeadCircumference => 'Doxeacho gher';

  @override
  String get profileWeightHint => 'ud. 5.2';

  @override
  String get profileHeightHint => 'ud. 62.0';

  @override
  String get profileHeadHint => 'ud. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric अपडेट करात';
  }

  @override
  String get profileSignOutTitle => 'साइन आउट (Sign out)';

  @override
  String get profileSignOutConfirmBody => 'Tumka khatri asa?';

  @override
  String get profileSignOutButton => 'साइन आउट';

  @override
  String get profileWeightLabel => 'VOZON';

  @override
  String get profileHeightLabel => 'UNCHAY';

  @override
  String get profileHeadCircLabel => 'DOXEACHO GHER';

  @override
  String get profileEditBabyDetails => 'भुरग्याची म्हायती संपादित करात';

  @override
  String get profileEditBabyDetailsSubtitle =>
      'Nanv, janm-tarikh, measurements';

  @override
  String get profileNotifications => 'नोटीफिकेशन्स';

  @override
  String get profileNotificationsSubtitle => 'अॅलर्ट आनी आवाज';

  @override
  String get profileLanguage => 'Bhas';

  @override
  String get profileLanguageSubtitle => 'इंग्लीश (US)';

  @override
  String get profileSettings => 'सेटींग्स (Settings)';

  @override
  String get profileSettingsSubtitle => 'सर्वसादारण पसंती';

  @override
  String get addReminderScreenTitle => 'याद (Reminder) अ‍ॅड करात';

  @override
  String get addReminderScreenSubtitle => 'Kitem add korunk zai?';

  @override
  String get addReminderCategoryMedicineTitle => 'वखद';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Medicine reminders';

  @override
  String get addReminderCategoryFeedTitle => 'Khavop';

  @override
  String get addReminderCategoryFeedSubtitle => 'Khavop reminders';

  @override
  String get addReminderCategorySleepTitle => 'Nid';

  @override
  String get addReminderCategorySleepSubtitle => 'Nideche reminders';

  @override
  String get addReminderCategoryDoctorTitle => 'दोतोराची अपॉइंटमेंट';

  @override
  String get addReminderCategoryDoctorSubtitle => 'Doctor visit reminders';

  @override
  String get addReminderCategoryCustomTitle => 'कस्टम (Custom)';

  @override
  String get addReminderCategoryCustomSubtitle => 'Custom reminder';

  @override
  String get addReminderCategoryCustomDialogTitle => 'कस्टम याद';

  @override
  String get addReminderDialogTitle => 'याद (Reminder) अ‍ॅड करात';

  @override
  String get addReminderScheduleTitleLabel => 'वेळापत्रकाचें शीर्षक';

  @override
  String get addReminderTitleRequiredError => 'Title gorjechem';

  @override
  String get addReminderDateLabel => 'Tarikh';

  @override
  String get addReminderTimeLabel => 'Vell';

  @override
  String get addReminderCustomNoteLabel => 'कस्टम नोंद (विकल्पीक)';

  @override
  String get addReminderCustomNoteHint => 'Khavop zalea uprant medicine diat';

  @override
  String get addReminderRepeatLabel => 'परत करात (Repeat)';

  @override
  String get addReminderRepeatScheduleLabel => 'परतून करपाचें वेळापत्रक';

  @override
  String get addReminderRepeatTypeLabel => 'परतून करपाचो प्रकार';

  @override
  String get addReminderRepeatNever => 'Kaddich na';

  @override
  String get addReminderRepeatDaily => 'Dor dis';

  @override
  String get addReminderRepeatWeekly => 'Dor satollem';

  @override
  String get addReminderRepeatMonthly => 'Dor mhoine';

  @override
  String get addReminderSaveButton => 'Reminder sambhallat';

  @override
  String get addReminderPastTimeError => 'Vell gello — fuddlo vell vinchat';

  @override
  String get addReminderSavedMessage => 'Reminder sambhallat';

  @override
  String get addReminderSaveFailedError =>
      'Reminder sambhallunk zaina — connection check korat.';

  @override
  String get settingsScreenTitle => 'सेटींग्स';

  @override
  String get settingsAppBarSubtitle =>
      'Layouts, preferences & accounts configure korat.';

  @override
  String get settingsSectionAppearance => 'रूप (Appearance)';

  @override
  String get settingsDarkModeLabel => 'डार्क मोड';

  @override
  String get settingsDarkModeSubtitle =>
      'Low-light environments-nt eye strain komi korat.';

  @override
  String get settingsDarkModeOnToast => 'डार्क मोड ऑन';

  @override
  String get settingsDarkModeOffToast => 'डार्क मोड ऑफ';

  @override
  String get settingsSectionLanguageRegion => 'भास आनी प्रदेश';

  @override
  String get settingsAppLanguageLabel => 'अॅपची भास';

  @override
  String get settingsAppLanguageSubtitle => 'Localization bodlat.';

  @override
  String get settingsSectionPreferences => 'पसंती (Preferences)';

  @override
  String get settingsNotificationsLabel => 'नोटीफिकेशन्स';

  @override
  String get settingsNotificationsSubtitle => 'Milestones ani updates.';

  @override
  String get settingsMetricUnitsLabel => 'मॅट्रिक युनिट्स';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Tracking details (kg / cm) display korat.';

  @override
  String get settingsSectionAboutApp => 'अॅप विशीं';

  @override
  String get settingsAppVersionLabel => 'अॅप वर्शन';

  @override
  String get settingsAppVersionSubtitle => 'Current build version.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'प्राइव्हसी पॉलिसी';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Bhurgeacho data koso handle korta.';

  @override
  String get settingsTermsOfUseLabel => 'वापराच्या अटी';

  @override
  String get settingsTermsOfUseSubtitle => 'Usage agreement.';

  @override
  String get settingsSectionDangerZone => 'धोक्याचो वाठार';

  @override
  String get settingsLogoutLabel => 'लॉग आउट';

  @override
  String get settingsLogoutSubtitle => 'Logout korat';

  @override
  String get settingsDeleteAccountLabel => 'अकावंट काडून उडयात (Delete)';

  @override
  String get settingsDeleteAccountSubtitle => 'Account ani logs kaddat.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url ugdunk zaina';
  }

  @override
  String get settingsLogoutDialogTitle => 'लॉग आउट';

  @override
  String get settingsLogoutDialogBody => 'Tumka logout korunk zai?';

  @override
  String get settingsLogoutButton => 'लॉग आउट';

  @override
  String get settingsCancelButton => 'Radd korat';

  @override
  String get settingsDeleteAccountDialogTitle => 'अकावंट काडून उडयात';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Tumcho account ani data delete zateli. Hem porot korunk zaina.';

  @override
  String get settingsDeleteButton => 'काडून उडयात';

  @override
  String get settingsDeleteAccountFailedError =>
      'Account delete korunk zaina. Connection check korat.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Password confirm korat';

  @override
  String get settingsWrongPasswordError =>
      'Password chukla. Porot prayatn korat.';

  @override
  String get settingsConfirmPasswordBody =>
      'Account delete korunk password ghatat.';

  @override
  String get settingsPasswordFieldHint => 'पासवर्ड';

  @override
  String get settingsOptionsLabel => 'पर्याय (Options)';

  @override
  String get logsScreenTitle => 'नोंदी (Logs)';

  @override
  String get logsScreenSubtitle => 'Bhurgeache soglim logs';

  @override
  String get logsCalendarTab => 'कॅलेंडर';

  @override
  String get logsWeeklyTab => 'सप्तकाचें';

  @override
  String get logsSummaryFeeding => 'जेवण (Feeding)';

  @override
  String get logsSummaryMore => 'आनीक';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dis';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/dis';
  }

  @override
  String get logsDailyLogsHeading => 'दिसाळ्यो नोंदी';

  @override
  String get logsSevenDaysLabel => '7 dis';

  @override
  String get logsTodayBadge => 'Aiz';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'डायपर बदलप';

  @override
  String get logsKindFeedingBottle => 'जेवण (बॉटल)';

  @override
  String get logsKindSolidFood => 'घट्ट अन्न';

  @override
  String get logsKindBreastfeedingLeft => 'अंगावेलें दूध (L)';

  @override
  String get logsKindBreastfeedingRight => 'अंगावेलें दूध (R)';

  @override
  String get logsEditFailedError => 'नोंद अपडेट जावंक ना. परत यत्न करात.';

  @override
  String get logsEditSavedMessage => 'वेळ अपडेट जालो';

  @override
  String get logsDeleteConfirmTitle => 'ही नोंद काडून उडोवपाची?';

  @override
  String get logsDeleteConfirmBody =>
      'हो लॉग सदाकाळ काडून उडयतले. तो परतो मेळचो ना.';

  @override
  String get logsDeleteConfirmAction => 'काडून उडयात';

  @override
  String get logsDeleteFailedError =>
      'नोंद काडून उडोवंक जाली ना. परत यत्न करात.';

  @override
  String get logsKindGrowth => 'वाड';

  @override
  String get logsKindGeneric => 'नोंद';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get logsAddNewLogButton => 'New Log add korat';

  @override
  String get logsEmptyStateForDay => 'Hea disak logs na';

  @override
  String get sleepTrackerTitle => 'स्लीप ट्रॅकर';

  @override
  String get sleepTrackerHeaderSubtitle => 'Bhurgeachi nid track korat.';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time suru zali';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'सेव्ह करता...';

  @override
  String get sleepTrackerStopTracking => 'Tracking thamboyat';

  @override
  String get sleepTrackerStartLogging => 'Nid log korunk suru korat';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Nid logged: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Nid sambhallunk zaina — connection check korat.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Aiz track zalleli nid';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count नोंदी';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Aizachi nid';

  @override
  String get sleepTrackerNoEntriesToday => 'Aiz nid logged na';

  @override
  String get sleepTrackerErrorLoadingData => 'Data load korunk zaina';

  @override
  String get sleepAnalysisTitle => 'न्हीदेचें विश्लेषण';

  @override
  String get sleepAnalysisSubtitle => 'Bhurgeachi nid track korat';

  @override
  String get sleepAnalysisEmptyTitle => 'Nidechi mahiti na';

  @override
  String get sleepAnalysisEmptySubtitle => 'Nid log korat';

  @override
  String get sleepAnalysisPerDayTitle => 'Nid per Dis';

  @override
  String get sleepAnalysisLast7Days => 'Nimle 7 dis';

  @override
  String get sleepAnalysisDailyBreakdownTitle =>
      'दिसाळें विश्लेषण (Daily Breakdown)';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Nideche patterns track korat';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Avg/Dis';

  @override
  String get sleepAnalysisTotalNapsLabel => 'एकूण न्हीदो';

  @override
  String get sleepAnalysisLongestLabel => 'सगळ्यांत लांब';

  @override
  String get sleepAnalysisTodayLabel => 'Aiz';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count न्हीदो',
      one: '1 न्हीद',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Reminders sync zaina';

  @override
  String get remindersSyncErrorBody =>
      'Tumhi reminders add korunk yeta — + tap korat.';

  @override
  String get remindersRetryButton => 'Porot prayatn korat';

  @override
  String get remindersAddReminderButton => 'याद (Reminder) अ‍ॅड करात';

  @override
  String get remindersNextReminderLabel => 'Fuddlo Reminder';

  @override
  String get remindersCouldNotMarkDone => 'Done mark korunk zaina';

  @override
  String get remindersDoneButton => 'जालें';

  @override
  String get remindersTodaySectionTitle => 'Aiz';

  @override
  String get remindersEmptyStateTitle => 'Reminders na';

  @override
  String get remindersEmptyStateBody => 'Khavop, nid, meds add korat';

  @override
  String get remindersAddFirstReminderButton => 'Poilo reminder add korat';

  @override
  String get remindersCouldNotUpdate => 'Reminder update korunk zaina';

  @override
  String get remindersUpcomingScheduleHeading => 'मुखावयलें वेळापत्रक';

  @override
  String get remindersCompletedTasksHeading => 'पूर्ण जाल्लीं कामां';

  @override
  String get remindersDeleteDialogTitle => 'Reminder delete korat?';

  @override
  String get remindersDeleteButton => 'काडून उडयात';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Aiz • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Faleam • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'भुरग्यांचो डायट चार्ट';

  @override
  String get dietChartAppBarSubtitle => 'Healthy meals';

  @override
  String get dietChartStage0To4Label => '0–4 mhoine';

  @override
  String get dietChartStage0To4Title => 'Fokot dud';

  @override
  String get dietChartStage0To4Feed1 => 'Breast milk';

  @override
  String get dietChartStage0To4Feed2 => 'Formula';

  @override
  String get dietChartStage0To4Feed3 => '24 voram-nt 8 te 12 pavtti';

  @override
  String get dietChartStage0To4Tip =>
      'Bhurgeanche pott lhan asta. Frequent feeds adhar dita.';

  @override
  String get dietChartStage4To6Label => '4–6 mhoine';

  @override
  String get dietChartStage4To6Title => 'Solid readiness';

  @override
  String get dietChartStage4To6Feed1 => 'Breast milk vo formula';

  @override
  String get dietChartStage4To6Feed2 => 'Single-ingredient foods';

  @override
  String get dietChartStage4To6Feed3 => 'Disak 1 te 2 pavtti';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereals';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'गोंयचें दूध';

  @override
  String get dietChartStage4To6Tip =>
      'Lakshat gheat: man control, bosop, khannachi icha.';

  @override
  String get dietChartStage6To8Label => '6–8 mhoine';

  @override
  String get dietChartStage6To8Title => 'Poilem khann';

  @override
  String get dietChartStage6To8Feed1 => 'Mashed fruits ani vegetables';

  @override
  String get dietChartStage6To8Feed2 => 'Dal vo cereals';

  @override
  String get dietChartStage6To8Feed3 => 'Breast milk vo formula';

  @override
  String get dietChartStage6To8Tip =>
      'Ek navin khann ek pavtti diun 3 dis vat polleat.';

  @override
  String get dietChartStage8To12Label => '8–12 mhoine';

  @override
  String get dietChartStage8To12Title => 'फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed1 => 'मोव फिंगर फूड्स';

  @override
  String get dietChartStage8To12Feed2 => 'तांतयां, दंय, पनीर';

  @override
  String get dietChartStage8To12Feed3 => 'Family foods (spice nastana)';

  @override
  String get dietChartStage8To12Tip => 'Self-feeding encourage korat.';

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
  String get dietChartAvoidWater => 'Udak';

  @override
  String get dietChartAvoidJuice => 'ज्यूस';

  @override
  String get dietChartAvoidSolids => 'घट्ट अन्न';

  @override
  String get dietChartAvoidHoney => 'Mhov';

  @override
  String get dietChartAvoidSalt => 'Mith';

  @override
  String get dietChartAvoidSugar => 'Sakor';

  @override
  String get dietChartAvoidWholeNuts => 'आख्खीं काजू/बदाम';

  @override
  String get dietChartAvoidPopcorn => 'पॉपकॉर्न';

  @override
  String get dietChartAvoidWholeGrapes => 'आख्खे द्राक्ष';

  @override
  String get dietChartAvoidHardFoods => 'घट्ट/कठिण पदार्थ';

  @override
  String get dietChartMealPlannerTitle => 'जेवणाची येवजण (Meal Planner)';

  @override
  String get dietChartMealPlannerSubtitle => 'Plan meals';

  @override
  String get dietChartToggleDaily => 'रोजचें';

  @override
  String get dietChartToggleWeekly => 'सप्तकाचें';

  @override
  String get dietChartColumnTime => 'Vell';

  @override
  String get dietChartColumnMeal => 'जेवण';

  @override
  String get dietChartColumnFood => 'Khann';

  @override
  String get dietChartColumnQuantity => 'प्रमाण';

  @override
  String get dietChartColumnAction => 'कृती';

  @override
  String get dietChartAddMealButton => 'जेवण अ‍ॅड करात';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'न्हारी';

  @override
  String get dietChartMealSnack => 'स्नॅक';

  @override
  String get dietChartMealLunch => 'दुपारचें जेवण';

  @override
  String get dietChartMealDinner => 'रातीचें जेवण';

  @override
  String get dietChartFoodBananaPuree => 'केळ्याची प्युरी';

  @override
  String get dietChartFoodApplePuree => 'सफरचंदाची प्युरी';

  @override
  String get dietChartFoodRiceCereal => 'तांदळाचें सिरियल';

  @override
  String get dietChartFoodPearPuree => 'पेराची प्युरी';

  @override
  String get dietChartFoodMashedVegetables => 'चिड्डल्ल्यो भाज्यो';

  @override
  String get dietChartQty2Tbsp => '2 चमचे (tbsp)';

  @override
  String get dietChartQty3Tbsp => '3 चमचे (tbsp)';

  @override
  String get dietChartAddMealTitle => 'जेवण अ‍ॅड करात';

  @override
  String get dietChartEditMealTitle => 'जेवण संपादित करात';

  @override
  String get dietChartTimeFieldLabel => 'Vell (ud. 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Meal (ud. Snack)';

  @override
  String get dietChartFoodFieldLabel => 'Khann';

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
      'रंगीत पट्टो WHO भुरग्यांच्या वाडीच्या मानकां (2006) प्रमाण 15व्या थावन 85व्या पर्सेंटायलमेरेन दाखयता — चड करून भुरगीं हाच्या भितर आसतात. हें मागोवो घेवपाचें साधन, निदान न्हय — तुमच्या भुरग्याच्या वाडीखातीर तुमचो भुरग्यांचो दोतोरूच सगळ्यांत बरो मार्गदर्शक.';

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
    return 'काडून उडयलें $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'रद्द करात (Undo)';

  @override
  String get dietChartNowBadge => 'आतां';

  @override
  String get dietChartWhatToFeedLabel => 'Kitem diunk zai';

  @override
  String get dietChartAvoidLabel => 'टाळात';

  @override
  String get dietChartUniqueBabyTitle => 'Dor bhurgo kherit asta';

  @override
  String get dietChartUniqueBabyBody =>
      'Bhurgeache cues palat ani doctorak vicharat.';

  @override
  String get soundsAppBarTitle => 'आवाज आनी अंगाई गीत';

  @override
  String get soundsAppBarSubtitle => 'Bhurgeak shant korat.';

  @override
  String get soundsTabAllSounds => 'Soglim Avoz';

  @override
  String get soundsTabFavorites => 'फेवरेट्स';

  @override
  String get soundsNoFavoritesYet => 'Favorites na.';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name play korunk zaina';
  }

  @override
  String get soundsAmbientAudioLabel => 'अॅम्बियंट ऑडिओ';

  @override
  String get soundsSleepTimerLabel => 'स्लीप टायमर';

  @override
  String get soundsSleepChipOff => 'बंद';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Thamboyat';

  @override
  String get soundNameAbcdSong => 'ABCD Song';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms Lullaby';

  @override
  String get soundNameCalmingRain => 'शांत करपी पावस';

  @override
  String get soundNameHeadShoulders => 'Head Shoulders';

  @override
  String get soundNameHeartbeat => 'काळजाचे ठोके (Heartbeat)';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'गुणगुणप (Humming)';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'लो पिंक नॉइझ';

  @override
  String get soundNameLullaby => 'अंगाई गीत (Lullaby)';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'शांती शांत पावस';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'सॉफ्ट ब्राऊन नॉइझ';

  @override
  String get soundNameSoftLullabySpanish => 'मोव अंगाई गीत (Spanish)';

  @override
  String get soundNameSoothingOceanWaves => 'शांत करपी दर्याच्यो लाटां';

  @override
  String get soundNameTheForestIsDreaming => 'रान न्हिदलां';

  @override
  String get soundNameTwinkleTwinkle => 'Twinkle Twinkle';

  @override
  String get soundNameWheelsOnTheBus => 'Wheels On The Bus';

  @override
  String get soundNameWhiteNoise => 'व्हाइट नॉइझ';

  @override
  String get sleepPredictionDiscardedTooShort => 'Khub lhan — nid discard keli';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Nid logged · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time suru zali';
  }

  @override
  String get sleepPredictionWindowPassed => 'window passed — nid diat';

  @override
  String get sleepPredictionSleepingNowLabel => 'आतां न्हिदलां';

  @override
  String get sleepPredictionBedtimeLabel => 'न्हिदपाचो वेळ (BEDTIME)';

  @override
  String get sleepPredictionNextNapLabel => 'फुडली न्हीद';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes min-nt';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'उत्तम वेळ: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'न्हीदेचें वेळापत्रक';

  @override
  String get sleepPredictionLearningEllipsis => 'शिकत आसा…';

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
    return 'Nidta ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window मिणटां जागें रावपाचो वेळ (पर्सनलाइज्ड)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window मिणटां जागें रावपाचो वेळ';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'निमाणें जागें';

  @override
  String get sleepPredictionCompletedLabel => 'पूर्ण जालें';

  @override
  String get sleepPredictionBedtimeTileTitle => 'न्हिदपाचो वेळ';

  @override
  String get sleepPredictionNextNapTileTitle => 'फुडली न्हीद';

  @override
  String get sleepPredictionNowLabel => 'आतां';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes मिणटांनी';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'फाटल्यान येवपी न्हीद';

  @override
  String get sleepPredictionEstimatedLabel => 'अदमास';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Age norms-cher adarith — 3–5 dis nap log korat.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Weather forecast-bhaxen polleat — sleepy cues lakshat gheat.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'जागें रावपाचो वेळ';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Nidta — awake timer paused';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$window मिणटांतले $elapsed मिणटां';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bhurgo nidta — zago zalea uprant Stop tap korat';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Awake time track korunk nid log korat';

  @override
  String get sleepPredictionStatusOvertired =>
      'Window gelli — bhurgo thaklo asunk yeta';

  @override
  String get sleepPredictionStatusSleepySoon => 'Bhurgo lhou nidteli';

  @override
  String get sleepPredictionStatusComfortablyAwake => 'Bhurgo borobar zago asa';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Aizachi Timeline';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Aiz nid logged na — nap suru korat.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'न्हीद $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'जागें';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'फुडली न्हीद (अदमास)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Yawning, eye rubbing lakshat gheat.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Accuracy khatir chodd naps log korat';

  @override
  String get sleepPredictionLogASleepButton => 'Nid log korat';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Nidta ${minutes}m — thambunk tap korat';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Nid suru korat';

  @override
  String get sleepPredictionSomethingWentWrong => 'Kitem tori chukla';

  @override
  String get bfScreenTitle => 'अंगावेलें दूध (Breastfeeding)';

  @override
  String get bfSessionInProgress => 'Session chalu asa...';

  @override
  String get bfTrackNursingSessions => 'Nursing sessions track korat.';

  @override
  String get bfLogAndStopButton => 'नोंद करात आनी रावोवयात';

  @override
  String get bfStartSessionButton => 'सत्र सुरू करात';

  @override
  String get bfSelectSideLabel => 'Side vinchat';

  @override
  String get bfSideLeft => 'दावें';

  @override
  String get bfSideRight => 'उजवें';

  @override
  String get bfSideBoth => 'दोनीय';

  @override
  String get bfAddNotesHint => 'Notes add korat...';

  @override
  String get bfTodaysSessionsHeading => 'Aizachi Sessions';

  @override
  String bfSideLabel(String side) {
    return '$side बाजू';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'लोड करतना चूक';

  @override
  String get bfSaveError => 'Sambhallunk zaina — connection check korat.';

  @override
  String get mythBustersTitle => 'गैरसमज पयस करात';

  @override
  String get mythBustersSubtitle => 'Truth polleat.';

  @override
  String get mythBustersMythBadge => 'गैरसमज (MYTH)';

  @override
  String get mythBustersFactBadge => 'खरें (FACT)';

  @override
  String get mythCategoryFeeding => 'जेवण';

  @override
  String get mythCategoryCrying => 'रडप';

  @override
  String get mythCategorySleep => 'न्हीद';

  @override
  String get mythCategoryHealth => 'भलायकी';

  @override
  String get mythCategoryDevelopment => 'विकास';

  @override
  String get mythBuster1Myth => 'Bhurgeank mhov diunk zai.';

  @override
  String get mythBuster1Fact =>
      '12 mhoine-ntlea bhurgeank mhov kaddich diunk naka. Botulism risk asta.';

  @override
  String get mythBuster2Myth => 'Udak diun bhurgeak hydrated dovorunk yeta.';

  @override
  String get mythBuster2Fact =>
      '6 mhoine-ntlea bhurgeank breast milk vo formula puray asta.';

  @override
  String get mythBuster3Myth => 'Formula-fed bhurge nidtat.';

  @override
  String get mythBuster3Fact =>
      'Breastfed bhurge chodd uttat — hem normal asa.';

  @override
  String get mythBuster4Myth => 'Roddop soddlear bhurgo independent zata.';

  @override
  String get mythBuster4Fact =>
      '4–6 mhoine-ntlea bhurgeank self-soothing zaina.';

  @override
  String get mythBuster5Myth => 'Roddop mhollear bhuk.';

  @override
  String get mythBuster5Fact => 'Roddop her karannank-i asunk yeta.';

  @override
  String get mythBuster6Myth => '3 mhoine-nt bhurge rat-bhar nidtat.';

  @override
  String get mythBuster6Fact => 'Night-waking normal asa.';

  @override
  String get mythBuster7Myth => 'Nide adim bath dilian bhurgo nidteli.';

  @override
  String get mythBuster7Fact => 'Bath dilian bhurgo shant vo zago-i zata.';

  @override
  String get mythBuster8Myth => 'Teething-an fever yeta.';

  @override
  String get mythBuster8Fact => 'Teething-an fever yena.';

  @override
  String get mythBuster9Myth => 'Kajal safe asa.';

  @override
  String get mythBuster9Fact => 'Kajal-nt lead asta — dangerous asa.';

  @override
  String get mythBuster10Myth => 'Walkers-an bhurgo cholunk xikta.';

  @override
  String get mythBuster10Fact => 'Walkers-an cholop delay zata.';

  @override
  String get mythBuster11Myth => 'Don bhaso xiklear bhurgo confuse zata.';

  @override
  String get mythBuster11Fact => 'Bilingual exposure delay korina.';

  @override
  String get mythBuster12Myth => 'Malish-an bhurgo majbut zata.';

  @override
  String get mythBuster12Fact => 'Malish gentle asunk zai.';

  @override
  String get mythBuster13Myth => 'Colostrum dirty asa.';

  @override
  String get mythBuster13Fact => 'Colostrum \'liquid gold\' asa.';

  @override
  String get mythBuster14Myth => 'Sugar water tradition asa.';

  @override
  String get mythBuster14Fact => 'Pre-lacteal feeds infection risk vaddtat.';

  @override
  String get mythBuster15Myth => 'Solids-an bhurgo nidteli.';

  @override
  String get mythBuster15Fact => 'Solids-an nid sudharna.';

  @override
  String get mythBuster16Myth => 'Shaving-an hair vaddta.';

  @override
  String get mythBuster16Fact => 'Hair genetics-cher adarith.';

  @override
  String get mythBuster17Myth => 'Fever aslear bhurgeak kambollan ghalat.';

  @override
  String get mythBuster17Fact => 'Fever aslear kambollan ghalunk naka.';

  @override
  String get mythBuster18Myth => 'Talcum powder safe asa.';

  @override
  String get mythBuster18Fact => 'Talcum powder lungs-k tras korta.';

  @override
  String get mythBuster19Myth => 'Holding-an bhurgo spoil zata.';

  @override
  String get mythBuster19Fact => 'Holding-an bhurgo spoil zaina.';

  @override
  String get mythBuster20Myth => 'Standing-an bow legs zatat.';

  @override
  String get mythBuster20Fact => 'Bow legs normal asat.';

  @override
  String get historyScreenTitle => 'हिस्टरी';

  @override
  String get historyScreenSubtitle => 'Soglim activities';

  @override
  String get historyDateToday => 'Aiz';

  @override
  String get historyDateYesterday => 'Faleam';

  @override
  String get historyNoEntriesYet => 'Entries na';

  @override
  String get historyStartTrackingPrompt => 'Tracking suru korat';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Load korunk zaina';

  @override
  String get historyRetryButton => 'Porot prayatn korat';

  @override
  String get historyTypeFeed => 'जेवण';

  @override
  String get historyTypeBreastfeed => 'अंगावेलें दूध';

  @override
  String get historyTypeBreastLeft => 'अंगावेलें दूध (L)';

  @override
  String get historyTypeBreastRight => 'अंगावेलें दूध (R)';

  @override
  String get historyTypeBottle => 'बॉटल';

  @override
  String get historyTypeSolidFood => 'घट्ट अन्न';

  @override
  String get historyTypePump => 'पंप';

  @override
  String get historyTypeDiaper => 'डायपर';

  @override
  String get historyTypeSleep => 'Nid';

  @override
  String get historyTypeWater => 'Udak';

  @override
  String get historyTypeTemperature => 'Tapman';

  @override
  String get historyTypeGrowth => 'Vadd';

  @override
  String get historyTypeActivity => 'हालचाल (Activity)';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml बॉटल';
  }

  @override
  String get historyDefaultSolidFood => 'घट्ट अन्न';

  @override
  String get historyLeftSide => 'दावी बाजू';

  @override
  String get historyRightSide => 'उजवी बाजू';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml पंप केलें';
  }

  @override
  String get historyPumped => 'पंप केलें';

  @override
  String historySideLabel(String side) {
    return 'बाजू $side';
  }

  @override
  String get historySleepSession => 'न्हीदेचें सत्र';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '${minutes}m';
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
    return '$celsius°C — ताप';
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
  String get helpTipsAppBarTitle => 'मदत आनी टिप्स';

  @override
  String get helpTipsAppBarSubtitle => 'Gentle guidance.';

  @override
  String get helpTipsSearchHint => 'Tips sodhat...';

  @override
  String get helpTipsCategoryAll => 'Soglim';

  @override
  String get helpTipsCategoryFeeding => 'जेवण';

  @override
  String get helpTipsCategorySleep => 'Nid';

  @override
  String get helpTipsCategoryCrying => 'Roddop';

  @override
  String get helpTipsCategoryGrowth => 'Vadd';

  @override
  String get helpTipsCategoryCare => 'जतनाय';

  @override
  String get helpTipsMostPopularSectionTitle => 'सगळ्यांत लोकप्रिय';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'न्हीदेविशीं गरजेचें';

  @override
  String get helpTipsViewAllLink => 'Soglim polleat ›';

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
      'General guidance — doctorak vicharat.';

  @override
  String get helpTipsCard1Title => 'Feeding Time';

  @override
  String get helpTipsCard1Subtitle => '0 to 12 mhoine.';

  @override
  String get helpTipsCard1Point1 => '0–6 mhoine: breast milk vo formula.';

  @override
  String get helpTipsCard1Point2 => '8–12 pavtti disak.';

  @override
  String get helpTipsCard1Point3 => '6 mhoine: solids suru korat.';

  @override
  String get helpTipsCard1Point4 => 'First foods: purees.';

  @override
  String get helpTipsCard1Point5 => '6–9 mhoine: 2–3 meals.';

  @override
  String get helpTipsCard1Point6 => '9–12 mhoine: finger foods.';

  @override
  String get helpTipsCard1Point7 => 'Mhov naka.';

  @override
  String get helpTipsCard2Title => 'Allergies';

  @override
  String get helpTipsCard2Subtitle => 'Allergens safely.';

  @override
  String get helpTipsCard2Point1 => '6 mhoine: allergens.';

  @override
  String get helpTipsCard2Point2 => 'Early introduction safe.';

  @override
  String get helpTipsCard2Point3 => 'Sakalim diat.';

  @override
  String get helpTipsCard2Point4 => '3 dis vat polleat.';

  @override
  String get helpTipsCard2Point5 => 'Reaction: doctorak call korat.';

  @override
  String get helpTipsCard2Point6 => 'Emergency: help gheat.';

  @override
  String get helpTipsCard2Point7 => 'Regularly diat.';

  @override
  String get helpTipsCard3Title => 'अंगावेल्या दुधाविशीं मदत';

  @override
  String get helpTipsCard3Subtitle => 'Latch, supply.';

  @override
  String get helpTipsCard3Point1 => 'Good latch.';

  @override
  String get helpTipsCard3Point2 => 'Pain nastana.';

  @override
  String get helpTipsCard3Point3 => 'Supply works on demand.';

  @override
  String get helpTipsCard3Point4 => 'Cluster feeding normal.';

  @override
  String get helpTipsCard3Point5 => 'Wet diapers.';

  @override
  String get helpTipsCard3Point6 => 'Store milk.';

  @override
  String get helpTipsCard3Point7 => 'Wean gradually.';

  @override
  String get helpTipsCard4Title => 'फॉर्म्युला फीडिंग';

  @override
  String get helpTipsCard4Subtitle => 'Mixing, storing.';

  @override
  String get helpTipsCard4Point1 => 'Iron-fortified formula.';

  @override
  String get helpTipsCard4Point2 => 'Ratio palat.';

  @override
  String get helpTipsCard4Point3 => 'Safe water.';

  @override
  String get helpTipsCard4Point4 => '1 voram-nt discard korat.';

  @override
  String get helpTipsCard4Point5 => 'Fridge-nt 24 voram.';

  @override
  String get helpTipsCard4Point6 => 'Paced bottle feeding.';

  @override
  String get helpTipsCard4Point7 => 'Doctorak vicharat.';

  @override
  String get helpTipsCard5Title => 'Sleep';

  @override
  String get helpTipsCard5Subtitle => 'Schedules.';

  @override
  String get helpTipsCard5Point1 => 'Safe sleep ABC.';

  @override
  String get helpTipsCard5Point2 => 'Cot bare.';

  @override
  String get helpTipsCard5Point3 => '14–17h nid.';

  @override
  String get helpTipsCard5Point4 => 'Wake windows.';

  @override
  String get helpTipsCard5Point5 => 'Bedtime routine.';

  @override
  String get helpTipsCard5Point6 => 'Night wakings normal.';

  @override
  String get helpTipsCard5Point7 => 'Room-share.';

  @override
  String get helpTipsCard6Title => 'रडप समजून घेवप';

  @override
  String get helpTipsCard6Subtitle => 'Types of cries.';

  @override
  String get helpTipsCard6Point1 => 'Hunger cries.';

  @override
  String get helpTipsCard6Point2 => 'Checklist.';

  @override
  String get helpTipsCard6Point3 => '5 S\'s.';

  @override
  String get helpTipsCard6Point4 => 'Evening crying.';

  @override
  String get helpTipsCard6Point5 => 'Colic.';

  @override
  String get helpTipsCard6Point6 => 'Breather gheat.';

  @override
  String get helpTipsCard6Point7 => 'Contact pediatrician.';

  @override
  String get helpTipsCard7Title => 'वाडीचे मत्वाचे टप्पे (Growth Milestones)';

  @override
  String get helpTipsCard7Subtitle => 'Targets.';

  @override
  String get helpTipsCard7Point1 => 'Birth weight.';

  @override
  String get helpTipsCard7Point2 => 'Growth curve.';

  @override
  String get helpTipsCard7Point3 => 'Track measurements.';

  @override
  String get helpTipsCard7Point4 => 'Growth spurts.';

  @override
  String get helpTipsCard7Point5 => 'Milestone ranges.';

  @override
  String get helpTipsCard7Point6 => 'Log measurements.';

  @override
  String get helpTipsCard7Point7 => 'Discuss with doctor.';

  @override
  String get helpTipsCard8Title => 'दांत येवप (Teething)';

  @override
  String get helpTipsCard8Subtitle => 'Signs.';

  @override
  String get helpTipsCard8Point1 => '4–10 mhoine.';

  @override
  String get helpTipsCard8Point2 => 'Real signs.';

  @override
  String get helpTipsCard8Point3 => 'NOT teething.';

  @override
  String get helpTipsCard8Point4 => 'Soothe.';

  @override
  String get helpTipsCard8Point5 => 'Avoid gels.';

  @override
  String get helpTipsCard8Point6 => 'Brushing.';

  @override
  String get helpTipsCard9Title => 'न्हाणप आनी कातीची जतनाय';

  @override
  String get helpTipsCard9Subtitle => 'Care.';

  @override
  String get helpTipsCard9Point1 => '2–3 baths.';

  @override
  String get helpTipsCard9Point2 => 'Sponge-bathe.';

  @override
  String get helpTipsCard9Point3 => 'Water temp.';

  @override
  String get helpTipsCard9Point4 => 'Never unattended.';

  @override
  String get helpTipsCard9Point5 => 'Moisturizer.';

  @override
  String get helpTipsCard9Point6 => 'Acne normal.';

  @override
  String get helpTipsCard10Title => 'डायपरिंग बेसिक्स';

  @override
  String get helpTipsCard10Subtitle => 'Rash prevention.';

  @override
  String get helpTipsCard10Point1 => '6–10 changes.';

  @override
  String get helpTipsCard10Point2 => 'Change after poo.';

  @override
  String get helpTipsCard10Point3 => 'Prevent rash.';

  @override
  String get helpTipsCard10Point4 => 'Barrier cream.';

  @override
  String get helpTipsCard10Point5 => 'Doctorak polleat.';

  @override
  String get helpTipsCard10Point6 => 'Front-to-back.';

  @override
  String get helpTipsCard11Title => 'टमी टायम आनी खेळ (Tummy Time & Play)';

  @override
  String get helpTipsCard11Subtitle => 'Play.';

  @override
  String get helpTipsCard11Point1 => 'Start tummy time.';

  @override
  String get helpTipsCard11Point2 => '15–30 minutes.';

  @override
  String get helpTipsCard11Point3 => 'Hates it?';

  @override
  String get helpTipsCard11Point4 => 'Talking.';

  @override
  String get helpTipsCard11Point5 => 'Patterns.';

  @override
  String get helpTipsCard11Point6 => 'No screen time.';

  @override
  String get helpTipsCard12Title => 'दोतोराक केन्ना फोन करचो';

  @override
  String get helpTipsCard12Subtitle => 'Red flags.';

  @override
  String get helpTipsCard12Point1 => 'Fever.';

  @override
  String get helpTipsCard12Point2 => 'Breathing.';

  @override
  String get helpTipsCard12Point3 => 'Dehydration.';

  @override
  String get helpTipsCard12Point4 => 'Won\'t feed.';

  @override
  String get helpTipsCard12Point5 => 'Floppy.';

  @override
  String get helpTipsCard12Point6 => 'Rash.';

  @override
  String get helpTipsCard12Point7 => 'Trust instinct.';

  @override
  String get helpfulVideosScreenTitle => 'उपयुक्त व्हिडिओ';

  @override
  String get helpfulVideosSubtitle => 'YouTube topics.';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTube-nt polleat';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'YouTube na?';

  @override
  String get helpfulVideosUnableToConnect => 'Unable to connect.';

  @override
  String get helpfulVideosCategoryBreastfeeding =>
      'अंगावेलें दूध (Breastfeeding)';

  @override
  String get helpfulVideosGoodLatchTitle => 'Good Latch';

  @override
  String get helpfulVideosGoodLatchDescription => 'Guide.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Increase Supply';

  @override
  String get helpfulVideosIncreaseSupplyDescription => 'Tips.';

  @override
  String get helpfulVideosPositionsTitle => 'Positions';

  @override
  String get helpfulVideosPositionsDescription => 'Cradle hold.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Pumping';

  @override
  String get helpfulVideosPumpingStoringDescription => 'Guidelines.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'भुरग्याची मालिश';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indian Massage';

  @override
  String get helpfulVideosIndianMassageDescription => 'Traditional technique.';

  @override
  String get helpfulVideosColicMassageTitle => 'Colic Relief';

  @override
  String get helpfulVideosColicMassageDescription => 'Massage strokes.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'Full Body Routine';

  @override
  String get helpfulVideosFullBodyMassageDescription => 'Routine.';

  @override
  String get helpfulVideosCategorySleepTraining => 'स्लीप ट्रेनिंग';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Bedtime Routine';

  @override
  String get helpfulVideosBedtimeRoutineDescription => 'Routine.';

  @override
  String get helpfulVideosSafeSleepTitle => 'Safe Sleep';

  @override
  String get helpfulVideosSafeSleepDescription => 'Guidelines.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Wake Windows';

  @override
  String get helpfulVideosWakeWindowsDescription => 'Understanding.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle => 'Sleep Training Methods';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription => 'Overview.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'रडप शांत करप';

  @override
  String get helpfulVideosFiveSTitle => '5 S\'s';

  @override
  String get helpfulVideosFiveSDescription => 'Method.';

  @override
  String get helpfulVideosSwaddleTitle => 'Swaddle';

  @override
  String get helpfulVideosSwaddleDescription => 'Technique.';

  @override
  String get helpfulVideosColicTitle => 'Colic';

  @override
  String get helpfulVideosColicDescription => 'Understanding.';

  @override
  String get helpfulVideosBabywearingTitle => 'Babywearing';

  @override
  String get helpfulVideosBabywearingDescription => 'How to.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'पयलें अन्न (First Foods)';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Starting Solids';

  @override
  String get helpfulVideosStartingSolidsDescription => 'Signs.';

  @override
  String get helpfulVideosBlwTitle => 'BLW';

  @override
  String get helpfulVideosBlwDescription => 'Guide.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Indian First Foods';

  @override
  String get helpfulVideosIndianFirstFoodsDescription => 'Khichdi.';

  @override
  String get helpfulVideosAllergensTitle => 'Allergens';

  @override
  String get helpfulVideosAllergensDescription => 'Introducing.';

  @override
  String get reassuranceMsgOverwhelmed => 'Overwhelmed?';

  @override
  String get reassuranceMsgNotPerfect => 'Not perfect.';

  @override
  String get reassuranceMsgAskForHelp => 'Ask for help.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Baby knows love.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Phase will pass.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Rest.';

  @override
  String get reassuranceMsgYouAreEnough =>
      'तुमी फावो तितले आसात (You are enough).';

  @override
  String get reassuranceMsgTrustInstincts => 'Trust instincts.';

  @override
  String get reassuranceMsgOkayToCry => 'Okay to cry.';

  @override
  String get reassuranceMsgNotAlone => 'Not alone.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent => 'Good parent.';

  @override
  String get reassuranceMsgProgressOverPerfection => 'Progress.';

  @override
  String get reassuranceHelplineVandrevalaName => 'वांद्रेवाला फाउंडेशन';

  @override
  String get reassuranceHelplineVandrevalaDescription => '24/7 helpline.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription => 'Counselling.';

  @override
  String get reassuranceHelplineSnehiName => 'स्नेही हेल्पलाईन';

  @override
  String get reassuranceHelplineSnehiDescription => 'Support.';

  @override
  String get reassuranceAppBarTitle => 'तुमी बरें काम करतात';

  @override
  String get reassuranceSupportHelplinesTitle => 'सपोर्ट हेल्पलाईन्स';

  @override
  String get reassuranceMoreRemindersTitle => 'आनीक यादी (Reminders)';

  @override
  String get reassuranceReminderForYouLabel => 'REMINDER';

  @override
  String get reassuranceTapForNextLabel => 'Tap for next';

  @override
  String get reassuranceBreathingExerciseTitle => 'श्वास घेवपाचो व्यायाम';

  @override
  String get reassuranceBoxBreathingSubtitle => '4-4-4 breathing.';

  @override
  String get reassuranceReadyLabel => 'तयार';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'श्वास भितर घेयात';

  @override
  String get reassuranceBreathPhaseHold => 'धरून दवरात';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'श्वास भायर सोडात';

  @override
  String get reassuranceBreathPhaseRest => 'सुशेग';

  @override
  String get reassuranceBreathChipIn => 'भितर';

  @override
  String get reassuranceBreathChipHold => 'धरून दवरात';

  @override
  String get reassuranceBreathChipOut => 'भायर';

  @override
  String get reassuranceStopExerciseButton => 'Stop';

  @override
  String get reassuranceStartBreathingButton => 'Start';

  @override
  String get reassuranceCallButton => 'फोन करात (Call)';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cycles: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number खातीर डायलर उघडूंक शकलो ना';
  }

  @override
  String get waterTrackerAppBarTitle => 'वॉटर ट्रॅकर';

  @override
  String get waterTrackerAppBarSubtitle => 'Hydrated.';

  @override
  String get waterTrackerTodaysLogTitle => 'आयची नोंद';

  @override
  String get waterTrackerErrorLoadingData => 'Error.';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'of ${goal}ml';
  }

  @override
  String get waterTrackerQuickAddTitle => 'वेगीन अ‍ॅड करात';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError => 'Error.';

  @override
  String get vaccinationAgeBirth => 'जल्म';

  @override
  String get vaccinationAge6Weeks => '6 सप्तकां';

  @override
  String get vaccinationAge10Weeks => '10 सप्तकां';

  @override
  String get vaccinationAge14Weeks => '14 सप्तकां';

  @override
  String get vaccinationAge6Months => '6 म्हयने';

  @override
  String get vaccinationAge9Months => '9 म्हयने';

  @override
  String get vaccinationAge12Months => '12 म्हयने';

  @override
  String get vaccinationAge15Months => '15 म्हयने';

  @override
  String get vaccinationAge18Months => '18 म्हयने';

  @override
  String get vaccinationAge2Years => '2 वर्सां';

  @override
  String get vaccinationAge4To6Years => '4–6 वर्सां';

  @override
  String get vaccinationScheduleTitle => 'लसीकरणाचें वेळापत्रक';

  @override
  String get vaccinationTrackImmunizationSubtitle => 'Track.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Setup baby details.';

  @override
  String get vaccinationSetupBabyFirstBody => 'Add DOB.';

  @override
  String get vaccinationAppBarTitle => 'लसीकरण';

  @override
  String get vaccinationAppBarSubtitle => 'Track.';

  @override
  String get vaccinationOnTrackTitle => 'On track';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overdue',
      one: '1 overdue',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'None.';

  @override
  String get vaccinationConsultPediatricianBody => 'Consult pediatrician.';

  @override
  String get vaccinationGivenLabel => 'given';

  @override
  String get vaccinationCompletedLabel => 'पूर्ण जालें';

  @override
  String get vaccinationAgeGroupsTitle => 'पिरायेचे गट';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Track by age';

  @override
  String get vaccinationSearchHint => 'Search...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'None.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'None for \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'ड्यू (Due) आसा';

  @override
  String get vaccinationStatusLabel => 'स्थिती';

  @override
  String get vaccinationStatusDone => 'जालें';

  @override
  String get vaccinationStatusOverdue => 'उशीर जाला (OVERDUE)';

  @override
  String get vaccinationStatusUpcoming => 'मुखावयलें';

  @override
  String get vaccinationNotesLabel => 'नोंदी (Notes)';

  @override
  String get vaccinationAddNoteLabel => 'नोंद अ‍ॅड करात';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title अनमार्क (unmarked) केलें';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title जालें म्हणून मार्क केलें';
  }

  @override
  String get vaccinationUndoButton => 'रद्द करात (Undo)';

  @override
  String get vaccinationMarkDoneButton => 'जालें म्हणून मार्क करात';

  @override
  String get vaccinationStatusCompleted => 'पूर्ण जालें';

  @override
  String get vaccinationStatusDueNow => 'आतां ड्यू आसा';
}
