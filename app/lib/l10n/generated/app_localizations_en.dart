// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Exit App?';

  @override
  String get shellExitAppBody => 'Are you sure you want to exit OneBaby?';

  @override
  String get shellCancelButton => 'Cancel';

  @override
  String get shellExitButton => 'Exit';

  @override
  String get shellNavHome => 'Home';

  @override
  String get shellNavCry => 'Cry';

  @override
  String get shellNavSleep => 'Sleep';

  @override
  String get shellNavRemind => 'Remind';

  @override
  String get shellNavProfile => 'Profile';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI BABY CARE FOR SMARTER PARENTING';

  @override
  String get splashLoading => 'LOADING...';

  @override
  String get toolCryAnalyzerTitle => 'Cry Analyzer';

  @override
  String get toolCryAnalyzerDescription =>
      'Identify what your baby\'s cry means using AI.';

  @override
  String get toolSleepPredictionTitle => 'Sleep Prediction';

  @override
  String get toolSleepPredictionDescription =>
      'AI-powered next sleep window prediction.';

  @override
  String get toolTrackerTitle => 'Tracker';

  @override
  String get toolTrackerDescription =>
      'Feed, sleep, diaper, growth charts & summary.';

  @override
  String get toolVaccinationTitle => 'Vaccination Tracker';

  @override
  String get toolVaccinationDescription =>
      'Immunization schedule and completion tracking.';

  @override
  String get toolDietChartTitle => 'Baby Diet Chart';

  @override
  String get toolDietChartDescription =>
      'Age-appropriate food introductions and diet plans.';

  @override
  String get toolUsefulTipsTitle => 'Useful Tips';

  @override
  String get toolUsefulTipsDescription =>
      'Evidence-based parenting tips organised by age.';

  @override
  String get toolMythbustersTitle => 'Mythbusters';

  @override
  String get toolMythbustersDescription =>
      'Debunk common myths about baby care.';

  @override
  String get toolHealthRecordsTitle => 'Health Records';

  @override
  String get toolHealthRecordsDescription =>
      'Electronic health records for your baby.';

  @override
  String get toolRemindersTitle => 'Reminders';

  @override
  String get toolRemindersDescription => 'Schedule and manage baby reminders.';

  @override
  String get toolSoundsTitle => 'Sounds';

  @override
  String get toolSoundsDescription =>
      'Soothing white noise and lullabies for your baby.';

  @override
  String get toolCommunityChatTitle => 'Community Chat';

  @override
  String get toolCommunityChatDescription =>
      'Connect and share with other parents.';

  @override
  String get toolMemoriesTitle => 'Memories';

  @override
  String get toolMemoriesDescription =>
      'Capture milestones and cherished moments.';

  @override
  String get toolMilestonesTitle => 'Milestones';

  @override
  String get toolMilestonesDescription =>
      'Celebrate every little step (first smile, sit, crawl…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Available Features';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Custom Modules';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'No modules matched \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'All Tools';

  @override
  String get allToolsScreenSubtitle =>
      'Explore shortcuts & custom\nparenting features.';

  @override
  String get allToolsSearchHint => 'Search shortcuts...';

  @override
  String get allToolsUtilityTag => 'UTILITY';

  @override
  String get milestonesScreenTitle => 'Milestones';

  @override
  String get milestonesScreenSubtitle => 'Celebrate every little step ❤';

  @override
  String get milestoneProgressHeading => 'Milestone Progress';

  @override
  String get milestonesHeroTitle => 'Track your baby\'s special moments';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Milestones achieved';

  @override
  String get milestonesNoNeedToTypeTitle => 'No need to type!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Just tap when it happens. We\'ll have the date for you';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '${days}d';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '${months}m ${days}d';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days old',
      one: '1 day old',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks old',
      one: '1 week old',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months old',
      one: '1 month old',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years old',
      one: '1 year old',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years yr',
      one: '1 yr',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mo',
      one: '1 mo',
    );
    return '$_temp0 $_temp1 old';
  }

  @override
  String get milestoneNotYetLabel => 'Not yet';

  @override
  String get milestoneMarkAsDoneButton => 'Mark as done';

  @override
  String get milestoneFirstSmileTitle => 'First Smile';

  @override
  String get milestoneFirstSmileSubtitle => 'Smiling for the first time';

  @override
  String get milestoneFirstLaughTitle => 'First Laugh';

  @override
  String get milestoneFirstLaughSubtitle => 'Laughing out loud';

  @override
  String get milestoneRollsOverTitle => 'Rolling Over';

  @override
  String get milestoneRollsOverSubtitle => 'Rolling from tummy to back';

  @override
  String get milestoneFirstSitTitle => 'First Sit';

  @override
  String get milestoneFirstSitSubtitle => 'Sitting without support';

  @override
  String get milestoneFirstCrawlTitle => 'First Crawl';

  @override
  String get milestoneFirstCrawlSubtitle => 'Crawling on hands and knees';

  @override
  String get milestoneFirstStandTitle => 'First Stand';

  @override
  String get milestoneFirstStandSubtitle => 'Standing with support';

  @override
  String get milestoneWaveByeTitle => 'Wave Bye Bye';

  @override
  String get milestoneWaveByeSubtitle => 'Waving bye bye';

  @override
  String get milestoneFirstClapTitle => 'First Clap';

  @override
  String get milestoneFirstClapSubtitle => 'Clapping hands';

  @override
  String get milestoneFirstWordTitle => 'First Word';

  @override
  String get milestoneFirstWordSubtitle => 'Saying your first word';

  @override
  String get milestoneFirstStepsTitle => 'First Steps';

  @override
  String get milestoneFirstStepsSubtitle => 'Walking without support';

  @override
  String get trackerAppBarTitle => 'Baby Tracker';

  @override
  String get trackerAppBarSubtitle => 'Track  ·  Care  ·  Growth';

  @override
  String get trackerLogsButton => 'Logs';

  @override
  String get trackerUndoButton => 'UNDO';

  @override
  String get trackerSectionFeed => 'FEED';

  @override
  String trackerCountToday(int count) {
    return '$count today';
  }

  @override
  String get trackerBreastfeedingHeading => 'Breastfeeding';

  @override
  String get trackerBottleSolidHeading => 'Bottle & Solid';

  @override
  String get updateRequiredTitle => 'Update One Baby';

  @override
  String get updateRequiredBody =>
      'This version is out of date. Please update to keep using One Baby — it only takes a moment.';

  @override
  String get updateRequiredButton => 'Update now';

  @override
  String get updateRequiredStoreError =>
      'Couldn\'t open the store. Please search for One Baby in Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Breastfeeding\nLeft';

  @override
  String get trackerBreastfeedingRight => 'Breastfeeding\nRight';

  @override
  String get trackerTapToStop => 'Tap to stop';

  @override
  String get trackerTapToStart => 'Tap to start';

  @override
  String get trackerTapToLog => 'Tap to log';

  @override
  String get trackerLabelBottle => 'Bottle';

  @override
  String get trackerLabelSolidFood => 'Solid Food';

  @override
  String get trackerLabelSolid => 'Solid';

  @override
  String get trackerLabelDiaper => 'Diaper';

  @override
  String get trackerLabelSleep => 'Sleep';

  @override
  String get trackerLabelPump => 'Pump';

  @override
  String get trackerLabelTemperature => 'Temperature';

  @override
  String get trackerPumpUppercase => 'PUMP';

  @override
  String get trackerPumpingInProgress => 'PUMPING…';

  @override
  String get trackerDiaperUppercase => 'DIAPER';

  @override
  String get trackerSleepUppercase => 'SLEEP';

  @override
  String get trackerAwake => 'Awake';

  @override
  String get trackerSleepingEllipsis => 'Sleeping...';

  @override
  String get trackerBabyIsSleepingNow => 'Baby is sleeping now';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Baby is currently awake';

  @override
  String get trackerStartSleepButton => 'Start Sleep';

  @override
  String get trackerStopSleepButton => 'Stop Sleep';

  @override
  String get trackerGrowthUppercase => 'GROWTH';

  @override
  String get trackerGrowthMetricWeight => 'Weight';

  @override
  String get trackerGrowthMetricHeight => 'Height';

  @override
  String get trackerGrowthMetricHead => 'Head';

  @override
  String get trackerHeadCircumference => 'Head Circumference';

  @override
  String get trackerLatestEntry => 'Latest entry';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURE';

  @override
  String get trackerTempStatusLow => 'Low';

  @override
  String get trackerTempStatusHigh => 'High';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Wet';

  @override
  String get trackerDiaperDirty => 'Dirty';

  @override
  String get trackerDiaperMixed => 'Mixed';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label logged';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Too short to log — sleep discarded';

  @override
  String get trackerLogSyncFailedError =>
      'Saved on this device only — check your connection and try again to sync it.';

  @override
  String get trackerSleepStarted => 'Sleep started';

  @override
  String get trackerPumpStarted => 'Pump started';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Breast $side started';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Breast $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Pump Session';

  @override
  String get trackerSleepStreamLabel => 'Sleep Stream';

  @override
  String get trackerStopButton => 'STOP';

  @override
  String get trackerLogAFeedTitle => 'Log a Feed';

  @override
  String get trackerPickLoggingCategory => 'Pick a logging category';

  @override
  String get trackerStartLeft => 'Start Left';

  @override
  String get trackerStartRight => 'Start Right';

  @override
  String get trackerEnterVolume => 'Enter volume';

  @override
  String get trackerFoodName => 'Food name';

  @override
  String get trackerBottleFeedTitle => 'Bottle Feed';

  @override
  String get trackerHowMuchDidBabyDrink => 'How much did baby drink?';

  @override
  String get trackerCancelButton => 'Cancel';

  @override
  String get trackerManualFeedTitle => 'Add a feed';

  @override
  String get trackerManualFeedSubtitle => 'Log a feed that already happened';

  @override
  String get trackerStartOrManualSubtitle => 'How do you want to record this?';

  @override
  String get trackerStartTimerLabel => 'Start timer';

  @override
  String get trackerStartTimerHint => 'Track it live from now';

  @override
  String get trackerEnterManuallyLabel => 'Enter manually';

  @override
  String get trackerEnterManuallyHint => 'Already happened — set the time';

  @override
  String get trackerManualPumpTitle => 'Add a pump';

  @override
  String get trackerManualPumpSubtitle =>
      'Log a pumping session that already happened';

  @override
  String get trackerManualSleepTitle => 'Add a sleep';

  @override
  String get trackerManualSleepSubtitle => 'Log a nap that already happened';

  @override
  String trackerManualStartedAt(String time) {
    return 'Started $time';
  }

  @override
  String get trackerManualToday => 'Today';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Log';

  @override
  String get trackerManualDurationError =>
      'Enter a duration between 1 and 1440 minutes';

  @override
  String get trackerSaveDataButton => 'Save Data';

  @override
  String get trackerEnterVolumeRangeError =>
      'Enter a volume between 1 and 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Solid Food';

  @override
  String get trackerWhatDidBabyEat => 'What did baby eat?';

  @override
  String get trackerSolidFoodHint => 'e.g. Mashed banana, porridge';

  @override
  String get trackerSaveLogButton => 'Save Log';

  @override
  String get trackerDiaperChangeTitle => 'Diaper Change';

  @override
  String get trackerWhatKindWasIt => 'What kind was it?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Pumping Session Complete';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'How much did you pump? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Skip Volume';

  @override
  String get trackerConfirmSaveButton => 'Confirm Save';

  @override
  String get trackerLogGrowthTitle => 'Log Growth';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Which measurement are you adding?';

  @override
  String get trackerSaveButton => 'Save';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Enter a $metric between $lo and $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Log Temperature';

  @override
  String get trackerWhatsBabysTemperature => 'What\'s baby\'s temperature?';

  @override
  String get trackerLogTemperatureButton => 'Log Temperature';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Enter a temperature between $lo and $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Cry Analyzer';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Understand your baby\'s cries with AI insights';

  @override
  String get homeSlideCryAnalyzerButton => 'Analyze Now';

  @override
  String get homeSlideHealthRecordTitle => 'Baby Health Record';

  @override
  String get homeSlideTrackerTitle => 'Baby Tracker';

  @override
  String get homeQuickToolDietChart => 'Diet Chart';

  @override
  String get homeQuickToolSounds => 'Sounds';

  @override
  String get homeQuickToolVaccination => 'Vaccination';

  @override
  String get homeQuickToolCommunity => 'Community';

  @override
  String get homeQuickToolMilestones => 'Milestones';

  @override
  String get homeQuickToolMemories => 'Memories';

  @override
  String get homeGreetingHello => 'Hello,';

  @override
  String get homeDefaultBabyName => 'Your Baby';

  @override
  String get homeWelcomeGreeting => 'Welcome 👋';

  @override
  String get homeSleepPredictionTitle => 'Sleep Prediction';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Predict your baby\'s next sleep window with accuracy.';

  @override
  String get homeViewSleepPredictionButton => 'View Sleep Prediction';

  @override
  String get homeSmartToolsSectionTitle => 'SMART TOOLS';

  @override
  String get homeSectionViewAll => 'View All';

  @override
  String get homeTodaysRhythmTitle => 'Today\'s Rhythm';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'QUICK LOG';

  @override
  String get homeQuickLogFeedTitle => 'Feed';

  @override
  String get homeQuickLogSleepTitle => 'Sleep';

  @override
  String get homeQuickLogPumpTitle => 'Pump';

  @override
  String get homeQuickLogDiaperTitle => 'Diaper';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naps',
      one: '1 nap',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Tip of the Day';

  @override
  String get homeOpenFullTrackerButton => 'Open full tracker →';

  @override
  String get homeLogAFeedSheetTitle => 'Log a feed';

  @override
  String get homeFeedOptionBreastLeft => 'Breastfeed — Left';

  @override
  String get homeFeedLabelBreastLeft => 'Breast Left';

  @override
  String get homeFeedOptionBreastRight => 'Breastfeed — Right';

  @override
  String get homeFeedLabelBreastRight => 'Breast Right';

  @override
  String get homeFeedOptionBottle => 'Bottle — enter ml';

  @override
  String get homeBottleFeedSheetTitle => 'Bottle feed';

  @override
  String get homeFeedLabelBottle => 'Bottle';

  @override
  String get homeFeedOptionSolid => 'Solid food — enter name';

  @override
  String get homeSolidFoodSheetTitle => 'Solid food';

  @override
  String get homeSolidFoodHint => 'e.g. Mashed banana';

  @override
  String get homeFeedLabelSolid => 'Solid';

  @override
  String get homeLogPumpingSheetTitle => 'Log pumping';

  @override
  String get homePumpLabel => 'Pump';

  @override
  String get homeLogDiaperSheetTitle => 'Log a diaper change';

  @override
  String get homeDiaperKindWet => 'Wet';

  @override
  String get homeDiaperKindDirty => 'Dirty';

  @override
  String get homeDiaperKindMixed => 'Mixed';

  @override
  String get homeDiaperLabel => 'Diaper';

  @override
  String get homeAmountVolumeError => 'Enter a volume between 1 and 500 ml';

  @override
  String get homeGenericSaveButton => 'Save';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note logged';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label logged';
  }

  @override
  String get homeTipDailyRoutine =>
      'Follow a bedtime routine to help your baby sleep faster.';

  @override
  String get homeTipTummyTime =>
      'Tummy time while awake builds strong neck and shoulder muscles.';

  @override
  String get homeTipHungerCues =>
      'Respond to early hunger cues — rooting and hand-sucking come before crying.';

  @override
  String get homeTipDimRoom =>
      'A calm, dim room at night helps your baby learn day from night.';

  @override
  String get homeTipTalkSing =>
      'Talk and sing to your baby often — it builds language from day one.';

  @override
  String get homeTipBurping =>
      'Burp your baby halfway through and after every feed to reduce gas.';

  @override
  String get homeTipWakeWindows =>
      'Watch wake windows: an overtired baby finds it harder to fall asleep.';

  @override
  String get homeTipSkinToSkin =>
      'Skin-to-skin contact soothes your baby and helps regulate temperature.';

  @override
  String get homeTipSterilise =>
      'Sterilise bottles and wash hands before preparing every feed.';

  @override
  String get homeTipWetDiapers =>
      'Track wet diapers — 6 or more a day usually means baby is feeding well.';

  @override
  String get homeTipCereal =>
      'Never add cereal to a bottle unless your paediatrician advises it.';

  @override
  String get homeTipReadDaily =>
      'Read to your baby daily — even newborns love the rhythm of your voice.';

  @override
  String get homeTipOneFoodAtATime =>
      'Offer one new food at a time and wait 3 days before the next.';

  @override
  String get homeTipBareCrib =>
      'Keep the crib bare: no pillows, blankets or toys for safe sleep.';

  @override
  String get bottomNavHome => 'Home';

  @override
  String get bottomNavCry => 'Cry';

  @override
  String get bottomNavQuickLog => 'Quick Log';

  @override
  String get bottomNavReminders => 'Reminders';

  @override
  String get bottomNavProfile => 'Profile';

  @override
  String get phoneOtpInvalidNumber => 'Enter a valid 10-digit mobile number';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Code sent to +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Enter the code';

  @override
  String get phoneOtpLoginTitle => 'Login with phone';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'We sent a 6-digit code to +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'We\'ll text you a 6-digit code to verify your number.';

  @override
  String get phoneOtpMobileNumberHint => 'Mobile number';

  @override
  String get phoneOtpSendCodeButton => 'Send Code';

  @override
  String get phoneOtpVerifyContinueButton => 'Verify & Continue';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Resend code';

  @override
  String get phoneOtpChangeNumberButton => 'Change number';

  @override
  String get authEnterEmailFirst =>
      'Enter your email above, then tap Forgot password.';

  @override
  String get authResetLinkSentIfExists =>
      'If an account exists for that email, a reset link has been sent.';

  @override
  String get authResetEmailFailed =>
      'Could not send reset email. Please try again.';

  @override
  String get authYourNameLabel => 'Your Name';

  @override
  String get authYourNameHint => 'e.g. Priya Sharma';

  @override
  String get authNameRequiredError => 'Name is required';

  @override
  String get authEmailAddressLabel => 'Email address';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'Email is required';

  @override
  String get authEmailInvalidError => 'Enter a valid email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordHint => 'Min. 6 characters';

  @override
  String get authPasswordRequiredError => 'Password is required';

  @override
  String get authPasswordTooShortError =>
      'Password must be at least 8 characters';

  @override
  String get authPasswordComplexityError =>
      'Password must contain a letter and a number';

  @override
  String get authForgotPasswordLink => 'Forgot password?';

  @override
  String get authSignInButton => 'Sign In';

  @override
  String get authSignUpButton => 'Sign Up';

  @override
  String get authOrContinueWith => 'or continue with';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Phone';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Don\'t have an account? ';

  @override
  String get authHaveAccountPrompt => 'Already have an account? ';

  @override
  String get authContinueAsDemo => 'Continue as Demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Google sign-in unavailable — missing configuration.';

  @override
  String get authGoogleSignInFailed =>
      'Google sign-in failed. Please try again.';

  @override
  String get authAppleSignInFailed => 'Apple sign-in failed. Please try again.';

  @override
  String get babyDetailsPhotoPickerError => 'Could not open photo picker';

  @override
  String get babyDetailsSelectDobError =>
      'Please select your baby date of birth';

  @override
  String get babyDetailsSelectGenderError => 'Please select your baby gender';

  @override
  String get babyDetailsDefaultBabyName => 'Your Baby';

  @override
  String get babyDetailsSaveError => 'Could not save. Please try again.';

  @override
  String get babyDetailsAppBarTitle => 'Tell us about your baby';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Let\'s personalize your little one\'s journey';

  @override
  String get babyDetailsNameLabel => 'Baby name (optional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Birth date';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Select date';

  @override
  String get babyDetailsGenderLabel => 'Gender';

  @override
  String get babyDetailsGenderBoy => 'Boy';

  @override
  String get babyDetailsGenderGirl => 'Girl';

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
  String get babyDetailsDimensionsLabel => 'Dimensions';

  @override
  String get babyDetailsOptionalTag => '(optional)';

  @override
  String get babyDetailsHeightLabel => 'Height';

  @override
  String get babyDetailsWeightLabel => 'Weight';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Head circumference';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Save all details';

  @override
  String get babyDetailsSkipButton => 'Skip for now';

  @override
  String get languageChooseYourLanguageTitle => 'Choose Your Language';

  @override
  String get languageChangeAnytimeInSettings =>
      'You can change this any time in Settings.';

  @override
  String get languageSearchHint => 'Search languages';

  @override
  String get languageNoLanguagesFound => 'No languages found';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Try searching with different keywords';

  @override
  String get languageRecommendedSectionTitle => 'RECOMMENDED';

  @override
  String get languageIndianLanguagesSectionTitle => 'INDIAN LANGUAGES';

  @override
  String languageCountLanguages(int count) {
    return '$count languages';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'COUNTRY LANGUAGES';

  @override
  String languageCountCountries(int count) {
    return '$count countries';
  }

  @override
  String get languageShowLess => 'Show less';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count more languages';
  }

  @override
  String get languageIndianLanguagesLabel => 'Indian Languages';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count more countries';
  }

  @override
  String get languageCountryLanguagesLabel => 'Country Languages';

  @override
  String get languageContinueButton => 'Continue';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'More Indian Languages';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Additional Indian languages will be available soon!';

  @override
  String get languageMoreCountriesDialogTitle => 'More Countries';

  @override
  String get languageMoreCountriesDialogBody =>
      'Additional countries will be available soon!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dashboard';

  @override
  String get adminTabUsers => 'Users';

  @override
  String get adminTabMessages => 'Messages';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Samples';

  @override
  String get adminTabTools => 'Tools';

  @override
  String get adminPanelTitle => 'Admin Panel';

  @override
  String get adminNoAccessTitle => 'No Access';

  @override
  String get adminAccessRequiredBody => 'Admin access required';

  @override
  String get adminStatTotalUsers => 'Total Users';

  @override
  String get adminStatActiveUsers => 'Active Users';

  @override
  String get adminStatMessages => 'Messages';

  @override
  String get adminStatCryAnalyses => 'Cry Analyses';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Cry Samples';

  @override
  String get adminDashboardHeading => 'Admin Dashboard';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby Platform Overview';

  @override
  String get adminPlatformStatsHeading => 'Platform Stats';

  @override
  String get adminSearchUsersHint => 'Search users…';

  @override
  String get adminFilterAll => 'All';

  @override
  String get adminFilterAdmins => 'Admins';

  @override
  String get adminFilterUsers => 'Users';

  @override
  String get adminFilterBanned => 'Banned';

  @override
  String get adminNoUsersFound => 'No users found';

  @override
  String adminErrorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Delete User';

  @override
  String adminDeleteUserBody(String name) {
    return 'Delete $name? This cannot be undone.';
  }

  @override
  String get adminCancelButton => 'Cancel';

  @override
  String get adminDeleteButton => 'Delete';

  @override
  String get adminUnknownLabel => 'Unknown';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Banned';

  @override
  String get adminMakeAdminAction => 'Make Admin';

  @override
  String get adminRemoveAdminAction => 'Remove Admin';

  @override
  String get adminUnbanUserAction => 'Unban User';

  @override
  String get adminBanUserAction => 'Ban User';

  @override
  String adminSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count messages';
  }

  @override
  String get adminSelectAction => 'Select';

  @override
  String get adminNoMessages => 'No messages';

  @override
  String get adminDeleteMessageTitle => 'Delete Message';

  @override
  String get adminDeleteMessageBody =>
      'Delete this message? This cannot be undone.';

  @override
  String get adminDeleteMessagesTitle => 'Delete Messages';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Delete $count messages?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'User';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'New';

  @override
  String get adminNoPrompts => 'No prompts';

  @override
  String get adminEditPromptTitle => 'Edit Prompt';

  @override
  String get adminNewPromptTitle => 'New Prompt';

  @override
  String get adminNameFieldLabel => 'Name';

  @override
  String get adminContentFieldLabel => 'Content';

  @override
  String get adminSaveButton => 'Save';

  @override
  String get adminDeletePromptTitle => 'Delete Prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'this prompt';

  @override
  String get adminUntitledLabel => 'Untitled';

  @override
  String get adminBadgeActive => 'Active';

  @override
  String adminSamplesCount(int count) {
    return '$count samples';
  }

  @override
  String get adminNoCrySamples => 'No cry samples';

  @override
  String get adminEditSampleTitle => 'Edit Sample';

  @override
  String get adminNewCrySampleTitle => 'New Cry Sample';

  @override
  String get adminLabelFieldHint => 'Label (e.g. Hunger)';

  @override
  String get adminAudioUrlFieldLabel => 'Audio URL';

  @override
  String get adminNotesFieldLabel => 'Notes';

  @override
  String get adminDeleteSampleTitle => 'Delete Sample';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Delete \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'this sample';

  @override
  String get adminToggleToolVisibilityBody =>
      'Toggle tool visibility for all users';

  @override
  String get adminHiddenToolsSaved => 'Hidden tools saved';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Failed to save hidden tools: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Cry Analyzer';

  @override
  String get adminDefaultToolSleepTracker => 'Sleep Tracker';

  @override
  String get adminDefaultToolDailyTracker => 'Daily Tracker';

  @override
  String get adminDefaultToolVaccination => 'Vaccination';

  @override
  String get adminDefaultToolReminders => 'Reminders';

  @override
  String get adminDefaultToolMemories => 'Memories';

  @override
  String get adminDefaultToolCommunity => 'Community';

  @override
  String get adminDefaultToolSoothingSounds => 'Soothing Sounds';

  @override
  String get adminDefaultToolTipsAdvice => 'Tips & Advice';

  @override
  String get adminDefaultToolWaterTracker => 'Water Tracker';

  @override
  String get notificationsScreenTitle => 'Notifications';

  @override
  String get notificationsTimeJustNow => 'Just now';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String get notificationsTimeYesterday => 'Yesterday';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}w ago';
  }

  @override
  String get notificationsEmptyTitle => 'No notifications yet';

  @override
  String get notificationsEmptyBody =>
      'You\'re all caught up! We\'ll notify you about reminders, milestones, and helpful tips.';

  @override
  String get notificationsSetReminderButton => 'Set a Reminder';

  @override
  String get notificationsErrorTitle => 'Couldn\'t load notifications';

  @override
  String get notificationsErrorBody => 'Check your connection and try again.';

  @override
  String get notificationsTryAgainButton => 'Try Again';

  @override
  String get communityScreenTitle => 'Community';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 months';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 months';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 months';

  @override
  String get communityCategorySleep => 'Sleep';

  @override
  String get communityLoadError => 'Could not load community';

  @override
  String get communityComposerHint => 'Type something...';

  @override
  String get communityPostFailed => 'Could not post — try again';

  @override
  String get communityHideReplies => 'Hide replies';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'View $count more replies',
      one: 'View 1 more reply',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Parent';

  @override
  String get communityMenuDelete => 'Delete post';

  @override
  String get communityMenuReport => 'Report post';

  @override
  String get communityMenuBlock => 'Block this user';

  @override
  String get communityDeleteConfirmTitle => 'Delete this post?';

  @override
  String get communityReportedToast =>
      'Thanks for reporting. We\'ll review this post.';

  @override
  String get communityBlockedToast =>
      'You won\'t see posts from this user anymore.';

  @override
  String get communityRulesTitle => 'Community rules';

  @override
  String get communityRulesBody =>
      'This is a kind, supportive space for parents. By posting, you agree not to share abusive, hateful, sexual or harassing content, or spam. Posts that break these rules are removed, and you can report or block anyone who breaks them.';

  @override
  String get communityRulesAgree => 'I agree';

  @override
  String get communityPostRejected =>
      'Your post contains language that isn\'t allowed here. Please edit it and try again.';

  @override
  String get communityRetryButton => 'Retry';

  @override
  String get communityEmptyState =>
      'No posts here yet. Be the first to say hello!';

  @override
  String get searchScreenHint => 'Search tools, tips, screens…';

  @override
  String get searchEmptyStateTitle => 'What are you looking for?';

  @override
  String get searchEmptyStateSubtitle =>
      'Search tools, screens, and helpful tips all in one place.';

  @override
  String get searchSuggestionSleep => 'Sleep';

  @override
  String get searchSuggestionFeed => 'Feed';

  @override
  String get searchSuggestionCry => 'Cry';

  @override
  String get searchSuggestionVaccine => 'Vaccine';

  @override
  String get searchSuggestionSounds => 'Sounds';

  @override
  String get searchSuggestionTips => 'Tips';

  @override
  String searchNoResultsForQuery(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Try different keywords or browse All Tools.';

  @override
  String get searchBrowseAllToolsButton => 'Browse All Tools';

  @override
  String get searchItemCryAnalyzerTitle => 'Cry Analyzer';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identify what your baby\'s cry means';

  @override
  String get searchItemSleepTrackerTitle => 'Sleep Tracker';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Log and monitor every sleep session';

  @override
  String get searchItemSleepAnalysisTitle => 'Sleep Analysis';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Charts and insights from your sleep data';

  @override
  String get searchItemSleepPredictionTitle => 'Sleep Prediction';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-powered next sleep window prediction';

  @override
  String get searchItemFeedTrackerTitle => 'Feed Tracker';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Track bottle feeds, solids and water';

  @override
  String get searchItemBreastfeedingTitle => 'Breastfeeding';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Time and log breastfeeding sessions';

  @override
  String get searchItemWaterTrackerTitle => 'Water Tracker';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitor your daily water and hydration';

  @override
  String get searchItemVaccinationTitle => 'Vaccination';

  @override
  String get searchItemVaccinationSubtitle =>
      'Immunization schedule and tracking';

  @override
  String get searchItemDietChartTitle => 'Diet Chart';

  @override
  String get searchItemDietChartSubtitle =>
      'Age-appropriate food introductions';

  @override
  String get searchItemMemoriesTitle => 'Memories';

  @override
  String get searchItemMemoriesSubtitle =>
      'Capture milestones and cherished moments';

  @override
  String get searchItemSoundsTitle => 'Sounds';

  @override
  String get searchItemSoundsSubtitle =>
      'White noise and lullabies for your baby';

  @override
  String get searchItemTipsHelpTitle => 'Tips & Help';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Evidence-based parenting tips by age';

  @override
  String get searchItemMythBustersTitle => 'Myth Busters';

  @override
  String get searchItemMythBustersSubtitle =>
      'Debunk common myths about baby care';

  @override
  String get searchItemHelpfulVideosTitle => 'Helpful Videos';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Curated videos on feeding, sleep and more';

  @override
  String get searchItemReassuranceTitle => 'Reassurance';

  @override
  String get searchItemReassuranceSubtitle =>
      'Gentle reminders for first-time parents';

  @override
  String get searchItemCommunityTitle => 'Community';

  @override
  String get searchItemCommunitySubtitle =>
      'Connect and share with other parents';

  @override
  String get searchItemRemindersTitle => 'Reminders';

  @override
  String get searchItemRemindersSubtitle =>
      'Set custom alerts for feeding and meds';

  @override
  String get searchItemHealthRecordsTitle => 'Health Records';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Encrypted electronic health records for your baby';

  @override
  String get searchItemMilestonesTitle => 'Milestones';

  @override
  String get searchItemMilestonesSubtitle =>
      'Celebrate every little step (first smile, sit, crawl…)';

  @override
  String get searchItemProfileTitle => 'Profile';

  @override
  String get searchItemProfileSubtitle =>
      'View and update your account settings';

  @override
  String get searchItemNotificationsTitle => 'Notifications';

  @override
  String get searchItemNotificationsSubtitle =>
      'See all your recent app notifications';

  @override
  String get ehrCategoryAll => 'All';

  @override
  String get ehrCategoryDoctorVisit => 'Doctor visit';

  @override
  String get ehrCategoryPrescription => 'Prescription';

  @override
  String get ehrCategoryAllergy => 'Allergy';

  @override
  String get ehrCategoryLabResults => 'Lab results';

  @override
  String get ehrScreenTitle => 'Health Records';

  @override
  String get ehrScreenSubtitle =>
      'Manage and securely access your health information';

  @override
  String get ehrAddButton => 'Add';

  @override
  String get ehrDataProtectedBanner => 'Your data is protected and encrypted';

  @override
  String get ehrPrivacyFooterTitle => 'Your privacy, our priority';

  @override
  String get ehrPrivacyFooterBody =>
      'We use industry-standard encryption to keep your health information private and secure.';

  @override
  String get ehrDeleteRecordTitle => 'Delete record?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Remove \"$title\"? This cannot be undone.';
  }

  @override
  String get ehrDeleteButton => 'Delete';

  @override
  String get ehrAttachmentFallback => 'Attachment';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'No matching records';

  @override
  String get ehrNoRecordsYetTitle => 'No health records yet';

  @override
  String get ehrTryDifferentFilterBody =>
      'Try selecting a different category filter.';

  @override
  String get ehrEmptyStateBody =>
      'Add doctor visits, prescriptions, allergies, and lab results so they\'re handy at the next appointment.';

  @override
  String get ehrAddFirstRecordButton => 'Add your first record';

  @override
  String get ehrGalleryPermissionError =>
      'Could not open gallery — check photo permission';

  @override
  String get ehrFileTooLargeError => 'File too large — max 5 MB';

  @override
  String get ehrPickDocumentError => 'Could not pick a document';

  @override
  String get ehrTitleRequiredError => 'Please add a title';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Please attach a document or photo for $category';
  }

  @override
  String get ehrNewRecordTitle => 'New health record';

  @override
  String get ehrEditRecordTitle => 'Edit record';

  @override
  String get ehrTitleFieldLabel => 'Title';

  @override
  String get ehrTitleFieldHint => 'e.g. Pediatric checkup';

  @override
  String get ehrCategoryFieldLabel => 'Category';

  @override
  String get ehrDateFieldLabel => 'Date';

  @override
  String get ehrDetailsFieldLabel => 'Details';

  @override
  String get ehrDetailsFieldHint => 'Notes, dosage, doctor name, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Attachment (required)';

  @override
  String get ehrAttachmentOptionalLabel => 'Attachment (optional)';

  @override
  String get ehrAttachedFileFallback => 'Attached file';

  @override
  String get ehrPhotoButton => 'Photo';

  @override
  String get ehrDocumentButton => 'Document';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Record a cry and understand what your baby needs.';

  @override
  String get cryAnalyzerConsentTitle => 'AI-Powered Cry Analysis';

  @override
  String get cryAnalyzerConsentBody =>
      'We record a short audio clip and send it to our secure server, which uses OpenAI to analyze the cry.\n\n• Audio is processed in memory and never saved\n• Only the result (e.g. \"Hungry\") is kept in your history\n• You can delete history entries anytime';

  @override
  String get cryAnalyzerConsentCancelButton => 'Cancel';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continue';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Feed logged ✓';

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
  String get cryLabelAttention => 'Seeking attention';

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
      'Offer a feed — breast or bottle, whatever your baby usually has.';

  @override
  String get cryStepsHungry2 =>
      'Watch for hunger cues like rooting or sucking on hands.';

  @override
  String get cryStepsHungry3 =>
      'Burp your baby partway through and after the feed.';

  @override
  String get cryStepsSleepy1 =>
      'Dim the lights and keep the room calm and quiet.';

  @override
  String get cryStepsSleepy2 => 'Hold your baby close and rock or sway gently.';

  @override
  String get cryStepsSleepy3 =>
      'Lay your baby down on their back while drowsy but still awake.';

  @override
  String get cryStepsPain1 =>
      'Check the diaper and change it if it\'s wet or dirty.';

  @override
  String get cryStepsPain2 =>
      'Hold your baby upright to burp, or gently rub their tummy.';

  @override
  String get cryStepsPain3 =>
      'Make sure they\'re not too hot or cold and clothes aren\'t tight.';

  @override
  String get cryStepsAttention1 => 'Pick your baby up and hold them close.';

  @override
  String get cryStepsAttention2 =>
      'Talk or sing softly and make gentle eye contact.';

  @override
  String get cryStepsAttention3 =>
      'If it\'s busy or loud, move to a calmer, quieter room.';

  @override
  String get cryStepsUncertain1 =>
      'Hold your baby close and try gentle soothing.';

  @override
  String get cryStepsUncertain2 =>
      'Check the basics: diaper, last feed and temperature.';

  @override
  String get cryStepsUncertain3 =>
      'If the cry sounds unusual for your baby, call your pediatrician.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Microphone access is turned off. Enable it in Settings to record a cry.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Microphone permission is required.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Could not start recording. Please try again.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'That was too short. Record at least a few seconds of crying.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'I couldn\'t hear a cry — move closer to your baby and try again.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Something went wrong analyzing the cry. Please try again.';

  @override
  String get cryAnalyzerGenericError =>
      'Something went wrong. Please try again.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analyzing…';

  @override
  String get cryAnalyzerTapToRecord => 'Tap to Record';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'We\'re here to help you understand your baby better.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Private';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Your data stays safe and secure';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Trusted';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Used and loved by parents';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analyses left today';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Recent analyses';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SURE';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'BEST GUESS $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BABY SEEMS $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'The cry wasn\'t clear enough to be sure — treat this as a starting point and trust your instincts.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Could also be: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'If this cry continues or feels unusual for your baby, trust your instinct and contact your pediatrician.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'What to do now';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Log the feed that follows';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Start sleep in tracker';

  @override
  String get cryAnalyzerFeedbackThanks => 'Thanks for the feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Was this right?';

  @override
  String get cryAnalyzerListenAgainButton => 'Listen again';

  @override
  String get cryAnalyzerDoneButton => 'Done';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'This is guidance, not a medical diagnosis.  ·  $count left today';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'This is guidance, not a medical diagnosis.';

  @override
  String get cryAnalyzerTryAgainButton => 'Try Again';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Open Settings';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'just now';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}h ago';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}d ago';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Last fed:';

  @override
  String get memoriesScreenTitle => 'Memories';

  @override
  String get memoriesScreenSubtitle => 'Cherish every little moment ⭐';

  @override
  String get memoriesAddMemoryButton => 'Add Memory';

  @override
  String get memoriesDeleteConfirmTitle => 'Delete memory?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Remove \"$title\"? This cannot be undone.';
  }

  @override
  String get memoriesCancelButton => 'Cancel';

  @override
  String get memoriesDeleteButton => 'Delete';

  @override
  String get memoriesDeletedToast => 'Memory deleted';

  @override
  String get memoriesDeleteFailedToast => 'Failed to delete memory';

  @override
  String get memoriesSavedToast => 'Memory beautifully saved!';

  @override
  String get memoriesSaveFailedToast =>
      'Could not save — check your connection and try again';

  @override
  String get memoriesRetryButton => 'Retry';

  @override
  String get memoriesNoMemoriesYet =>
      'No memories captured yet. Tap below to start!';

  @override
  String get memoriesGalleryPermissionError =>
      'Could not open gallery — check photo permission';

  @override
  String get memoriesTakePhoto => 'Take photo';

  @override
  String get memoriesChooseFromGallery => 'Choose from gallery';

  @override
  String get memoriesCameraError =>
      'Couldn\'t open the camera. You can choose a photo from your gallery instead.';

  @override
  String get memoriesTitleRequiredError => 'Please add a title for this memory';

  @override
  String get memoriesAddNewMemoryTitle => 'Add New Memory';

  @override
  String get memoriesTapToAddPhoto => 'Tap to add a photo';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Photos are stored securely with your account and visible only to you. Avoid photos with sensitive information.';

  @override
  String get memoriesTitleFieldLabel => 'Title *';

  @override
  String get memoriesTitleFieldHint => 'e.g., First smile, First steps…';

  @override
  String get memoriesNoteFieldLabel => 'Note (optional)';

  @override
  String get memoriesNoteFieldHint => 'Describe this special moment…';

  @override
  String get memoriesSaveMemoryButton => 'Save Memory';

  @override
  String get memoriesEmptyTitle => 'Add your first memory';

  @override
  String get memoriesEmptyBody => 'Tap the + button above to add\na photo.';

  @override
  String get memoriesFeaturePrivateTitle => 'Private & Secure';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Only you can see your memories.';

  @override
  String get memoriesFeatureBackupTitle => 'Auto Backup';

  @override
  String get memoriesFeatureBackupSubtitle => 'Your memories are safe with us.';

  @override
  String get memoriesFeatureTimelineTitle => 'Moments Timeline';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'See your baby grow day by day.';

  @override
  String get memoriesSafeFooterTitle => 'Your memories are safe';

  @override
  String get memoriesSafeFooterBody =>
      'We keep your memories private and secure.';

  @override
  String get userProfileUpdatedSuccess => 'Profile updated successfully!';

  @override
  String get userProfileEditTitle => 'Edit Profile';

  @override
  String get userProfileTapToChangePhoto => 'Tap to change photo';

  @override
  String get userProfileDisplayNameLabel => 'Display Name';

  @override
  String get userProfileYourNameHint => 'Your name';

  @override
  String get userProfileEmailLabel => 'Email';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Save Changes';

  @override
  String get userProfileEmptyNameError => 'Display name cannot be empty';

  @override
  String get userProfileSaveFailedError =>
      'Failed to save profile. Please try again.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Set up baby details first';

  @override
  String get profilePhotoUpdated => 'Photo updated';

  @override
  String get profilePhotoUpdateFailed => 'Could not update photo';

  @override
  String get profileMetricWeight => 'Weight';

  @override
  String get profileMetricHeight => 'Height';

  @override
  String get profileMetricHeadCircumference => 'Head Circumference';

  @override
  String get profileWeightHint => 'e.g. 5.2';

  @override
  String get profileHeightHint => 'e.g. 62.0';

  @override
  String get profileHeadHint => 'e.g. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Update $metric';
  }

  @override
  String get profileSignOutTitle => 'Sign out';

  @override
  String get profileSignOutConfirmBody => 'Are you sure?';

  @override
  String get profileSignOutButton => 'Sign out';

  @override
  String get profileWeightLabel => 'WEIGHT';

  @override
  String get profileHeightLabel => 'HEIGHT';

  @override
  String get profileHeadCircLabel => 'HEAD CIRC.';

  @override
  String get profileEditBabyDetails => 'Edit baby details';

  @override
  String get profileEditBabyDetailsSubtitle => 'Name, birthday, measurements';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileNotificationsSubtitle => 'Alerts & sounds';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageSubtitle => 'English (US)';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileSettingsSubtitle => 'General preferences';

  @override
  String get addReminderScreenTitle => 'Add Reminder';

  @override
  String get addReminderScreenSubtitle => 'What would you like to add?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicine';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Set medicine reminders';

  @override
  String get addReminderCategoryFeedTitle => 'Feed';

  @override
  String get addReminderCategoryFeedSubtitle => 'Set feeding reminders';

  @override
  String get addReminderCategorySleepTitle => 'Sleep';

  @override
  String get addReminderCategorySleepSubtitle => 'Set sleep time reminders';

  @override
  String get addReminderCategoryDoctorTitle => 'Doctor Appointment';

  @override
  String get addReminderCategoryDoctorSubtitle => 'Set doctor visit reminders';

  @override
  String get addReminderCategoryCustomTitle => 'Custom';

  @override
  String get addReminderCategoryCustomSubtitle => 'Create a custom reminder';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Custom Reminder';

  @override
  String get addReminderDialogTitle => 'Add Reminder';

  @override
  String get addReminderScheduleTitleLabel => 'Schedule Title';

  @override
  String get addReminderTitleRequiredError => 'Title is required';

  @override
  String get addReminderDateLabel => 'Date';

  @override
  String get addReminderTimeLabel => 'Time';

  @override
  String get addReminderCustomNoteLabel => 'Custom Note (Optional)';

  @override
  String get addReminderCustomNoteHint => 'Give medicine after food';

  @override
  String get addReminderRepeatLabel => 'Repeat';

  @override
  String get addReminderRepeatScheduleLabel => 'Repeat Schedule';

  @override
  String get addReminderRepeatTypeLabel => 'Repeat Type';

  @override
  String get addReminderRepeatNever => 'Never';

  @override
  String get addReminderRepeatDaily => 'Daily';

  @override
  String get addReminderRepeatWeekly => 'Weekly';

  @override
  String get addReminderRepeatMonthly => 'Monthly';

  @override
  String get addReminderSaveButton => 'Save Reminder';

  @override
  String get addReminderPastTimeError =>
      'That time has already passed — pick a future time';

  @override
  String get addReminderSavedMessage => 'Reminder saved';

  @override
  String get addReminderSaveFailedError =>
      'Could not save reminder — check your connection and try again.';

  @override
  String get settingsScreenTitle => 'Settings';

  @override
  String get settingsAppBarSubtitle =>
      'Configure layouts, preferences & accounts.';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsDarkModeLabel => 'Dark Mode';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduce eye strain in low-light environments.';

  @override
  String get settingsDarkModeOnToast => 'Dark mode on';

  @override
  String get settingsDarkModeOffToast => 'Dark mode off';

  @override
  String get settingsSectionLanguageRegion => 'Language & Region';

  @override
  String get settingsAppLanguageLabel => 'App Language';

  @override
  String get settingsAppLanguageSubtitle =>
      'Change localization and regional formats.';

  @override
  String get settingsSectionPreferences => 'Preferences';

  @override
  String get settingsNotificationsLabel => 'Notifications';

  @override
  String get settingsNotificationsSubtitle =>
      'Get milestones and configuration updates.';

  @override
  String get settingsMetricUnitsLabel => 'Metric Units';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Display structural tracking details in (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'About App';

  @override
  String get settingsAppVersionLabel => 'App Version';

  @override
  String get settingsAppVersionSubtitle =>
      'Current build metadata version tracking.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'How we handle your baby\'s data.';

  @override
  String get settingsTermsOfUseLabel => 'Terms of Use';

  @override
  String get settingsTermsOfUseSubtitle => 'Acceptable usage agreement.';

  @override
  String get settingsSectionDangerZone => 'Danger Zone';

  @override
  String get settingsLogoutLabel => 'Logout';

  @override
  String get settingsLogoutSubtitle => 'Logout form this device';

  @override
  String get settingsDeleteAccountLabel => 'Delete Account';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Permanently remove account details and matching logs.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Could not open $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Logout';

  @override
  String get settingsLogoutDialogBody => 'Are you sure, you want to logout.';

  @override
  String get settingsLogoutButton => 'Logout';

  @override
  String get settingsCancelButton => 'Cancel';

  @override
  String get settingsDeleteAccountDialogTitle => 'Delete Account';

  @override
  String get settingsDeleteAccountDialogBody =>
      'This will permanently delete your account and all your data. This action cannot be undone.';

  @override
  String get settingsDeleteButton => 'Delete';

  @override
  String get settingsDeleteAccountFailedError =>
      'Could not delete account. Check your connection and try again.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Confirm your password';

  @override
  String get settingsWrongPasswordError =>
      'That password was incorrect. Please try again.';

  @override
  String get settingsConfirmPasswordBody =>
      'Enter your account password to permanently delete your account.';

  @override
  String get settingsPasswordFieldHint => 'Password';

  @override
  String get settingsOptionsLabel => 'Options';

  @override
  String get logsScreenTitle => 'Logs';

  @override
  String get logsScreenSubtitle => 'All your baby\'s daily logs';

  @override
  String get logsCalendarTab => 'Calendar';

  @override
  String get logsWeeklyTab => 'Weekly';

  @override
  String get logsSummaryFeeding => 'Feeding';

  @override
  String get logsSummaryMore => 'More';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/day';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/day';
  }

  @override
  String get logsDailyLogsHeading => 'Daily Logs';

  @override
  String get logsSevenDaysLabel => '7 days';

  @override
  String get logsTodayBadge => 'Today';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Diaper Change';

  @override
  String get logsKindFeedingBottle => 'Feeding (Bottle)';

  @override
  String get logsKindSolidFood => 'Solid Food';

  @override
  String get logsKindBreastfeedingLeft => 'Breastfeeding (L)';

  @override
  String get logsKindBreastfeedingRight => 'Breastfeeding (R)';

  @override
  String get logsEditFailedError =>
      'Could not update that entry. Please try again.';

  @override
  String get logsEditSavedMessage => 'Time updated';

  @override
  String get logsDeleteConfirmTitle => 'Delete this entry?';

  @override
  String get logsDeleteConfirmBody =>
      'This log will be removed permanently. This can\'t be undone.';

  @override
  String get logsDeleteConfirmAction => 'Delete';

  @override
  String get logsDeleteFailedError =>
      'Could not delete that entry. Please try again.';

  @override
  String get logsKindGrowth => 'Growth';

  @override
  String get logsKindGeneric => 'Log';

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
  String get logsAddNewLogButton => 'Add New Log';

  @override
  String get logsEmptyStateForDay => 'No logs yet for this day';

  @override
  String get sleepTrackerTitle => 'Sleep Tracker';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Log and monitor every\nbaby sleep window.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Started at $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Saving...';

  @override
  String get sleepTrackerStopTracking => 'Stop Tracking';

  @override
  String get sleepTrackerStartLogging => 'Start Sleep Logging';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sleep logged: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Could not save sleep — check your connection and try again.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Total tracked sleep today';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Logs';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Today\'s Sleep History';

  @override
  String get sleepTrackerNoEntriesToday => 'No sleep entries recorded today';

  @override
  String get sleepTrackerErrorLoadingData => 'Error loading data sync pipeline';

  @override
  String get sleepAnalysisTitle => 'Sleep Analysis';

  @override
  String get sleepAnalysisSubtitle => 'Track your baby\'s sleep patterns';

  @override
  String get sleepAnalysisEmptyTitle => 'No sleep data yet';

  @override
  String get sleepAnalysisEmptySubtitle => 'Log a nap to see your patterns';

  @override
  String get sleepAnalysisPerDayTitle => 'Sleep per Day';

  @override
  String get sleepAnalysisLast7Days => 'Last 7 days';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Daily Breakdown';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Track your sleep patterns';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Avg/Day';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total Naps';

  @override
  String get sleepAnalysisLongestLabel => 'Longest';

  @override
  String get sleepAnalysisTodayLabel => 'Today';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naps',
      one: '1 nap',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'No reminders synced';

  @override
  String get remindersSyncErrorBody =>
      'You can still add reminders — tap + to create one.';

  @override
  String get remindersRetryButton => 'Retry';

  @override
  String get remindersAddReminderButton => 'Add reminder';

  @override
  String get remindersNextReminderLabel => 'Next Reminder';

  @override
  String get remindersCouldNotMarkDone => 'Could not mark done';

  @override
  String get remindersDoneButton => 'Done';

  @override
  String get remindersTodaySectionTitle => 'Today';

  @override
  String get remindersEmptyStateTitle => 'No reminders yet';

  @override
  String get remindersEmptyStateBody =>
      'Add feeds, sleep, meds & doctor visits';

  @override
  String get remindersAddFirstReminderButton => 'Add your first reminder';

  @override
  String get remindersCouldNotUpdate => 'Could not update reminder';

  @override
  String get remindersUpcomingScheduleHeading => 'Upcoming Schedule';

  @override
  String get remindersCompletedTasksHeading => 'Completed tasks';

  @override
  String get remindersDeleteDialogTitle => 'Delete reminder?';

  @override
  String get remindersDeleteButton => 'Delete';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Today • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Tomorrow • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Baby Diet Chart';

  @override
  String get dietChartAppBarSubtitle => 'Healthy meals for every stage';

  @override
  String get dietChartStage0To4Label => '0–4 months';

  @override
  String get dietChartStage0To4Title => 'Milk only';

  @override
  String get dietChartStage0To4Feed1 => 'Breast milk on demand';

  @override
  String get dietChartStage0To4Feed2 => 'Formula on demand';

  @override
  String get dietChartStage0To4Feed3 => 'Feed 8 to 12 times in 24 hours';

  @override
  String get dietChartStage0To4Tip =>
      'Newborns have tiny tummies. Frequent feeds help them grow and stay satisfied.';

  @override
  String get dietChartStage4To6Label => '4–6 months';

  @override
  String get dietChartStage4To6Title => 'Watch for solid\nreadiness';

  @override
  String get dietChartStage4To6Feed1 =>
      'Breast milk or formula remains the main food';

  @override
  String get dietChartStage4To6Feed2 =>
      'You may start introducing single-ingredient foods';

  @override
  String get dietChartStage4To6Feed3 =>
      'Offer small amounts, 1 to 2 times a day';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereals before readiness';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Cow milk';

  @override
  String get dietChartStage4To6Tip =>
      'Look for signs: good head control, sits with support, shows interest in food.';

  @override
  String get dietChartStage6To8Label => '6–8 months';

  @override
  String get dietChartStage6To8Title => 'Start first foods';

  @override
  String get dietChartStage6To8Feed1 => 'Mashed fruits and vegetables';

  @override
  String get dietChartStage6To8Feed2 => 'Iron-rich foods like dal or cereals';

  @override
  String get dietChartStage6To8Feed3 => 'Continue breast milk or formula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduce one food at a time and wait 3 days before trying another.';

  @override
  String get dietChartStage8To12Label => '8–12 months';

  @override
  String get dietChartStage8To12Title => 'Finger foods';

  @override
  String get dietChartStage8To12Feed1 => 'Soft finger foods';

  @override
  String get dietChartStage8To12Feed2 => 'Eggs, yogurt, paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Family foods without spice';

  @override
  String get dietChartStage8To12Tip =>
      'Encourage self-feeding to improve motor skills.';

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
  String get dietChartAvoidWater => 'Water';

  @override
  String get dietChartAvoidJuice => 'Juice';

  @override
  String get dietChartAvoidSolids => 'Solids';

  @override
  String get dietChartAvoidHoney => 'Honey';

  @override
  String get dietChartAvoidSalt => 'Salt';

  @override
  String get dietChartAvoidSugar => 'Sugar';

  @override
  String get dietChartAvoidWholeNuts => 'Whole nuts';

  @override
  String get dietChartAvoidPopcorn => 'Popcorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Whole grapes';

  @override
  String get dietChartAvoidHardFoods => 'Hard foods';

  @override
  String get dietChartMealPlannerTitle => 'Meal Planner';

  @override
  String get dietChartMealPlannerSubtitle => 'Plan meals & feeding';

  @override
  String get dietChartToggleDaily => 'Daily';

  @override
  String get dietChartToggleWeekly => 'Weekly';

  @override
  String get dietChartColumnTime => 'Time';

  @override
  String get dietChartColumnMeal => 'Meal';

  @override
  String get dietChartColumnFood => 'Food';

  @override
  String get dietChartColumnQuantity => 'Quantity';

  @override
  String get dietChartColumnAction => 'Action';

  @override
  String get dietChartAddMealButton => 'Add Meal';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Breakfast';

  @override
  String get dietChartMealSnack => 'Snack';

  @override
  String get dietChartMealLunch => 'Lunch';

  @override
  String get dietChartMealDinner => 'Dinner';

  @override
  String get dietChartFoodBananaPuree => 'Banana Puree';

  @override
  String get dietChartFoodApplePuree => 'Apple Puree';

  @override
  String get dietChartFoodRiceCereal => 'Rice Cereal';

  @override
  String get dietChartFoodPearPuree => 'Pear Puree';

  @override
  String get dietChartFoodMashedVegetables => 'Mashed Vegetables';

  @override
  String get dietChartQty2Tbsp => '2 tbsp';

  @override
  String get dietChartQty3Tbsp => '3 tbsp';

  @override
  String get dietChartAddMealTitle => 'Add meal';

  @override
  String get dietChartEditMealTitle => 'Edit meal';

  @override
  String get dietChartTimeFieldLabel => 'Time (e.g. 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Meal (e.g. Snack)';

  @override
  String get dietChartFoodFieldLabel => 'Food';

  @override
  String get dietChartQuantityFieldLabel => 'Quantity';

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
      'The shaded band shows the 15th to 85th percentiles from the WHO Child Growth Standards (2006) — most babies fall within it. This is a tracking tool, not a diagnosis — your pediatrician is the best guide to your baby\'s growth.';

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
  String get dietChartDefaultMealName => 'Meal';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Removed $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Undo';

  @override
  String get dietChartNowBadge => 'NOW';

  @override
  String get dietChartWhatToFeedLabel => 'What to feed';

  @override
  String get dietChartAvoidLabel => 'Avoid';

  @override
  String get dietChartUniqueBabyTitle => 'Every baby is unique';

  @override
  String get dietChartUniqueBabyBody =>
      'Follow your baby\'s cues and consult your pediatrician.';

  @override
  String get soundsAppBarTitle => 'Sounds & Lullabies';

  @override
  String get soundsAppBarSubtitle => 'Calm your baby. Gently.';

  @override
  String get soundsTabAllSounds => 'All Sounds';

  @override
  String get soundsTabFavorites => 'Favorites';

  @override
  String get soundsNoFavoritesYet => 'No favorites added yet.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Could not play $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Ambient Audio';

  @override
  String get soundsSleepTimerLabel => 'Sleep Timer';

  @override
  String get soundsSleepChipOff => 'Off';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Stop';

  @override
  String get soundNameAbcdSong => 'ABCD Song';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms Lullaby';

  @override
  String get soundNameCalmingRain => 'Calming Rain';

  @override
  String get soundNameHeadShoulders => 'Head Shoulders';

  @override
  String get soundNameHeartbeat => 'Heartbeat';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Humming';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'Low Pink Noise';

  @override
  String get soundNameLullaby => 'Lullaby';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Peace Relax Rain';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Soft Brown Noise';

  @override
  String get soundNameSoftLullabySpanish => 'Soft Lullaby (Spanish)';

  @override
  String get soundNameSoothingOceanWaves => 'Soothing Ocean Waves';

  @override
  String get soundNameTheForestIsDreaming => 'The Forest Is Dreaming';

  @override
  String get soundNameTwinkleTwinkle => 'Twinkle Twinkle';

  @override
  String get soundNameWheelsOnTheBus => 'Wheels On The Bus';

  @override
  String get soundNameWhiteNoise => 'White Noise';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Too short to log — sleep discarded';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sleep logged · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'started at $time';
  }

  @override
  String get sleepPredictionWindowPassed => 'window passed — offer sleep now';

  @override
  String get sleepPredictionSleepingNowLabel => 'SLEEPING NOW';

  @override
  String get sleepPredictionBedtimeLabel => 'BEDTIME';

  @override
  String get sleepPredictionNextNapLabel => 'NEXT NAP';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'in $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Best window: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Sleep Schedule';

  @override
  String get sleepPredictionLearningEllipsis => 'Learning…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence confidence';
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
    return 'Sleeping ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min wake window (personalized)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min wake window';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Last wake';

  @override
  String get sleepPredictionCompletedLabel => 'Completed';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Bedtime';

  @override
  String get sleepPredictionNextNapTileTitle => 'Next nap';

  @override
  String get sleepPredictionNowLabel => 'Now';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'In $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Following nap';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimated';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Based on age norms for now — log naps for 3–5 days and this prediction personalizes to your baby.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Treat this like a weather forecast — also watch for sleepy cues: eye rubbing, yawning, zoning out.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Awake Time';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Sleeping — awake timer paused';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min of $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Baby is sleeping — tap Stop below when they wake';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Log a sleep to start tracking awake time';

  @override
  String get sleepPredictionStatusOvertired =>
      'Past the window — baby may be overtired';

  @override
  String get sleepPredictionStatusSleepySoon => 'Baby may become sleepy soon';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Baby should be comfortably awake';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Today\'s Timeline';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'No sleep logged today yet — start a nap to build your timeline.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Nap $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Awake';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'Next Nap (Predicted)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Watch for yawning, eye rubbing and fussiness — the real signal is the baby, not the clock.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Log more naps to improve accuracy';

  @override
  String get sleepPredictionLogASleepButton => 'Log a Sleep';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Sleeping ${minutes}m — tap to stop & log';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Start sleep now';

  @override
  String get sleepPredictionSomethingWentWrong => 'Something went wrong';

  @override
  String get bfScreenTitle => 'Breastfeeding';

  @override
  String get bfSessionInProgress => 'Session in progress...';

  @override
  String get bfTrackNursingSessions => 'Track nursing sessions.';

  @override
  String get bfLogAndStopButton => 'Log & Stop';

  @override
  String get bfStartSessionButton => 'Start Session';

  @override
  String get bfSelectSideLabel => 'Select Side';

  @override
  String get bfSideLeft => 'Left';

  @override
  String get bfSideRight => 'Right';

  @override
  String get bfSideBoth => 'Both';

  @override
  String get bfAddNotesHint => 'Add notes...';

  @override
  String get bfTodaysSessionsHeading => 'Today\'s Sessions';

  @override
  String bfSideLabel(String side) {
    return '$side Side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Error loading';

  @override
  String get bfSaveError =>
      'Could not save — check your connection and try again.';

  @override
  String get mythBustersTitle => 'Myth Busters';

  @override
  String get mythBustersSubtitle => 'Tap a myth to reveal the truth.';

  @override
  String get mythBustersMythBadge => 'MYTH';

  @override
  String get mythBustersFactBadge => 'FACT';

  @override
  String get mythCategoryFeeding => 'Feeding';

  @override
  String get mythCategoryCrying => 'Crying';

  @override
  String get mythCategorySleep => 'Sleep';

  @override
  String get mythCategoryHealth => 'Health';

  @override
  String get mythCategoryDevelopment => 'Development';

  @override
  String get mythBuster1Myth =>
      'Babies should be given honey to soothe colic or for taste.';

  @override
  String get mythBuster1Fact =>
      'Honey must NEVER be given to babies under 12 months. It can contain Clostridium botulinum spores that cause infant botulism — a life-threatening paralytic illness. A baby\'s gut cannot prevent spore germination the way an adult\'s can.';

  @override
  String get mythBuster2Myth =>
      'Giving water helps keep the baby hydrated, especially in hot weather.';

  @override
  String get mythBuster2Fact =>
      'Babies under 6 months get all the hydration they need from breast milk or formula, which is 87–88% water. Giving extra water dilutes sodium in the blood (hyponatremia) and can cause seizures. It also reduces milk intake and supply.';

  @override
  String get mythBuster3Myth =>
      'Formula-fed babies sleep longer and better than breastfed babies.';

  @override
  String get mythBuster3Fact =>
      'Studies show formula-fed babies may have slightly longer sleep stretches early on, but this does not translate to better overall sleep outcomes. Breastfed babies wake more frequently because breast milk digests faster — this is biologically normal and protective.';

  @override
  String get mythBuster4Myth =>
      'Letting your baby cry it out from birth teaches independence.';

  @override
  String get mythBuster4Fact =>
      'Newborns are neurologically incapable of self-soothing before 4–6 months. Promptly responding to infant cries builds secure attachment and emotional regulation. Research shows responsive parenting in infancy does NOT produce dependent children.';

  @override
  String get mythBuster5Myth => 'If your baby is crying, they must be hungry.';

  @override
  String get mythBuster5Fact =>
      'Hunger is just one reason babies cry. Others include overtiredness, overstimulation, trapped wind, temperature discomfort, a wet nappy, needing contact, or pain. Using a feeding checklist before offering every feed prevents overfeeding.';

  @override
  String get mythBuster6Myth =>
      'Babies should sleep through the night by 3 months.';

  @override
  String get mythBuster6Fact =>
      'Night-waking is biologically normal for infants throughout the first year and beyond. Frequent waking supports breastfeeding, allows parents to check on the baby, and may even be protective against SIDS. \"Sleeping through\" is culturally defined, not a developmental milestone.';

  @override
  String get mythBuster7Myth =>
      'A warm bath before bed will always make your baby sleep.';

  @override
  String get mythBuster7Fact =>
      'Bathing triggers a rise then rapid drop in body temperature that promotes sleep in some babies but can stimulate others. Observe your baby — if baths energise them, move bath time to the morning.';

  @override
  String get mythBuster8Myth => 'Teething causes high fever and diarrhoea.';

  @override
  String get mythBuster8Fact =>
      'Teething may cause mild drooling, gum soreness, and slight temperature rise (below 38°C). A fever above 38°C and diarrhoea are not caused by teething — they indicate infection and require medical assessment. Using teething as a catch-all explanation can delay diagnosis.';

  @override
  String get mythBuster9Myth =>
      'Putting kajal (kohl) in or around a baby\'s eyes is traditional and safe.';

  @override
  String get mythBuster9Fact =>
      'Commercial kajal/surma contains lead, which is directly absorbed through eye mucosa and skin. Lead exposure causes irreversible neurological damage and developmental delays. No amount of lead is safe for an infant. This practice, however well-intentioned, poses serious health risks.';

  @override
  String get mythBuster10Myth =>
      'Baby walkers help babies learn to walk faster.';

  @override
  String get mythBuster10Fact =>
      'Multiple studies show walkers actually DELAY walking by up to 3–4 weeks. They allow babies to move without developing the core and leg strength needed for independent walking. They are also the leading cause of stair-fall injuries and are banned in Canada. Choose a stationary activity centre instead.';

  @override
  String get mythBuster11Myth =>
      'Exposing a baby to two languages confuses them and delays speech.';

  @override
  String get mythBuster11Fact =>
      'Research consistently shows that bilingual exposure does not cause language delay. Bilingual babies may mix languages briefly (code-switching), which is a sign of competence, not confusion. They develop the same total vocabulary across both languages as monolingual peers.';

  @override
  String get mythBuster12Myth =>
      'Massaging a baby with oil stretches limbs and makes them stronger.';

  @override
  String get mythBuster12Fact =>
      'Gentle baby massage with coconut or sesame oil is beneficial for bonding, skin hydration, and weight gain in premature infants. However, forcibly stretching or bending limbs — a practice sometimes called malish — can cause fractures, joint injury, and pain. Massage should always be gentle and follow the baby\'s cues.';

  @override
  String get mythBuster13Myth =>
      'Colostrum (the first thick yellow milk) is dirty and should be discarded.';

  @override
  String get mythBuster13Fact =>
      'Colostrum is the single most valuable feed of a baby\'s life — often called \"liquid gold\". It is packed with antibodies, protein, and white blood cells that coat the newborn gut and protect against infection. Discarding it deprives the baby of its first immunisation. Feed colostrum within the first hour of birth whenever possible.';

  @override
  String get mythBuster14Myth =>
      'Giving sugar water, honey water, or janam ghutti to a newborn is a healthy tradition.';

  @override
  String get mythBuster14Fact =>
      'Pre-lacteal feeds (anything before breast milk) increase infection risk, interfere with breastfeeding, and can cause dangerous blood-sugar swings. WHO and IAP recommend absolutely nothing but breast milk (or prescribed formula) for the first 6 months. Honey additionally carries botulism risk under 12 months.';

  @override
  String get mythBuster15Myth =>
      'Starting solids early helps the baby sleep through the night.';

  @override
  String get mythBuster15Fact =>
      'Controlled studies show adding cereal or solids before 6 months does NOT improve night sleep — night-waking is driven by development, not hunger alone. Early solids do increase the risk of tummy upsets, allergies, and reduced milk intake. Start solids around 6 months when baby shows readiness signs.';

  @override
  String get mythBuster16Myth =>
      'Shaving a baby\'s head makes the hair grow back thicker and stronger.';

  @override
  String get mythBuster16Fact =>
      'Hair thickness is determined by genetics and follicles under the skin — shaving cannot change it. Newborn hair naturally sheds and is replaced in the first year regardless. The mundan ceremony is a meaningful cultural tradition, but it has no effect on future hair quality, so there is no medical reason to do it.';

  @override
  String get mythBuster17Myth =>
      'A baby with fever should be wrapped up warmly to \"sweat it out\".';

  @override
  String get mythBuster17Fact =>
      'Bundling a feverish baby traps heat and pushes the temperature higher — dangerous in infants. Dress a feverish baby in light clothing, keep the room comfortable, offer extra feeds, and use doctor-approved paracetamol dosing. Any fever ≥38°C under 3 months needs a doctor immediately.';

  @override
  String get mythBuster18Myth =>
      'Talcum powder keeps baby dry and prevents rashes.';

  @override
  String get mythBuster18Fact =>
      'Inhaled talc particles can seriously damage infant lungs, and powder does little to prevent diaper rash. Paediatric guidance now advises against loose powders entirely. For rash prevention use prompt changes, gentle drying, and a zinc-oxide barrier cream instead.';

  @override
  String get mythBuster19Myth => 'Holding your baby too much will spoil them.';

  @override
  String get mythBuster19Fact =>
      'You cannot spoil a baby with contact. Responsive holding in the first months lowers stress hormones, supports brain development, improves feeding, and builds secure attachment. Babies who are held and responded to reliably actually become MORE independent toddlers, not less.';

  @override
  String get mythBuster20Myth =>
      'Letting a baby stand or bounce on your lap causes bow legs.';

  @override
  String get mythBuster20Fact =>
      'Mild bowing of the legs is normal in all babies and straightens naturally by age 2–3. Supported standing and bouncing does not bend bones — it strengthens leg muscles and is a healthy part of motor development. Persistent or worsening bowing after age 2 is what deserves a doctor\'s review.';

  @override
  String get historyScreenTitle => 'History';

  @override
  String get historyScreenSubtitle => 'All your tracked activities';

  @override
  String get historyDateToday => 'Today';

  @override
  String get historyDateYesterday => 'Yesterday';

  @override
  String get historyNoEntriesYet => 'No entries yet';

  @override
  String get historyStartTrackingPrompt =>
      'Start tracking to see activity here';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Failed to load history';

  @override
  String get historyRetryButton => 'Retry';

  @override
  String get historyTypeFeed => 'Feed';

  @override
  String get historyTypeBreastfeed => 'Breastfeed';

  @override
  String get historyTypeBreastLeft => 'Breast (L)';

  @override
  String get historyTypeBreastRight => 'Breast (R)';

  @override
  String get historyTypeBottle => 'Bottle';

  @override
  String get historyTypeSolidFood => 'Solid Food';

  @override
  String get historyTypePump => 'Pump';

  @override
  String get historyTypeDiaper => 'Diaper';

  @override
  String get historyTypeSleep => 'Sleep';

  @override
  String get historyTypeWater => 'Water';

  @override
  String get historyTypeTemperature => 'Temperature';

  @override
  String get historyTypeGrowth => 'Growth';

  @override
  String get historyTypeActivity => 'Activity';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml bottle';
  }

  @override
  String get historyDefaultSolidFood => 'Solid food';

  @override
  String get historyLeftSide => 'Left side';

  @override
  String get historyRightSide => 'Right side';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml pumped';
  }

  @override
  String get historyPumped => 'Pumped';

  @override
  String historySideLabel(String side) {
    return 'Side $side';
  }

  @override
  String get historySleepSession => 'Sleep session';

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
    return '$celsius°C — Fever';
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
  String get helpTipsAppBarTitle => 'Help & Tips';

  @override
  String get helpTipsAppBarSubtitle =>
      'Gentle guidance for the\nfirst 12 months.';

  @override
  String get helpTipsSearchHint => 'Search tips...';

  @override
  String get helpTipsCategoryAll => 'All';

  @override
  String get helpTipsCategoryFeeding => 'Feeding';

  @override
  String get helpTipsCategorySleep => 'Sleep';

  @override
  String get helpTipsCategoryCrying => 'Crying';

  @override
  String get helpTipsCategoryGrowth => 'Growth';

  @override
  String get helpTipsCategoryCare => 'Care';

  @override
  String get helpTipsMostPopularSectionTitle => 'Most Popular';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Sleep Essentials';

  @override
  String get helpTipsViewAllLink => 'View All ›';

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
      'General guidance only — always follow your pediatrician\'s advice.';

  @override
  String get helpTipsCard1Title => 'Feeding Time & What to Feed';

  @override
  String get helpTipsCard1Subtitle =>
      'Milestone-based feeding from 0 to 12 months.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 months: breast milk or formula only — no water, juice or solids needed.';

  @override
  String get helpTipsCard1Point2 =>
      'Newborns feed 8–12 times a day; feed on demand, not by the clock.';

  @override
  String get helpTipsCard1Point3 =>
      'Around 6 months: start solids when baby sits with support and shows interest in food.';

  @override
  String get helpTipsCard1Point4 =>
      'First foods: iron-rich purees like fortified cereal, lentils, mashed vegetables.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 months: 2–3 small solid meals a day alongside milk feeds.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 months: soft finger foods; let baby self-feed to build skills.';

  @override
  String get helpTipsCard1Point7 =>
      'Avoid honey before age 1 and added salt or sugar in baby food.';

  @override
  String get helpTipsCard2Title => 'Allergies & Allergenic Foods';

  @override
  String get helpTipsCard2Subtitle => 'Introducing peanut, egg, dairy safely.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduce allergens (peanut, egg, dairy, wheat, fish) one at a time from ~6 months.';

  @override
  String get helpTipsCard2Point2 =>
      'Early introduction is protective — delaying does NOT prevent allergy.';

  @override
  String get helpTipsCard2Point3 =>
      'Offer a small amount in the morning so you can watch for reactions during the day.';

  @override
  String get helpTipsCard2Point4 =>
      'Wait 2–3 days before adding another new allergen.';

  @override
  String get helpTipsCard2Point5 =>
      'Mild reaction signs: rash around mouth, hives, vomiting — call your doctor.';

  @override
  String get helpTipsCard2Point6 =>
      'Trouble breathing, face/tongue swelling or floppiness = emergency, seek help immediately.';

  @override
  String get helpTipsCard2Point7 =>
      'Keep offering tolerated allergens regularly to maintain tolerance.';

  @override
  String get helpTipsCard3Title => 'Breastfeeding Help';

  @override
  String get helpTipsCard3Subtitle => 'Latch, supply, pumping, weaning.';

  @override
  String get helpTipsCard3Point1 =>
      'A good latch: baby\'s mouth wide open, chin touching breast, more areola visible above the top lip.';

  @override
  String get helpTipsCard3Point2 =>
      'Feeding should not be painful — persistent pain usually means a shallow latch.';

  @override
  String get helpTipsCard3Point3 =>
      'Supply works on demand: the more baby feeds (or you pump), the more milk you make.';

  @override
  String get helpTipsCard3Point4 =>
      'Expect cluster feeding in the evenings and during growth spurts — it\'s normal, not low supply.';

  @override
  String get helpTipsCard3Point5 =>
      'Enough wet diapers (6+ a day after day 5) is the best sign baby is getting enough.';

  @override
  String get helpTipsCard3Point6 =>
      'Store pumped milk: ~4 hours room temp, 4 days fridge, 6 months freezer.';

  @override
  String get helpTipsCard3Point7 =>
      'Wean gradually — drop one feed every few days to avoid engorgement.';

  @override
  String get helpTipsCard4Title => 'Formula Feeding';

  @override
  String get helpTipsCard4Subtitle =>
      'Choosing, mixing, storing, paced bottle.';

  @override
  String get helpTipsCard4Point1 =>
      'Any iron-fortified infant formula that suits your baby is fine — expensive ≠ better.';

  @override
  String get helpTipsCard4Point2 =>
      'Always follow the tin\'s exact water-to-powder ratio; never dilute or concentrate.';

  @override
  String get helpTipsCard4Point3 =>
      'Use safe water; for young infants boil and cool water where recommended.';

  @override
  String get helpTipsCard4Point4 =>
      'Discard formula left at room temperature for more than 1 hour after a feed starts.';

  @override
  String get helpTipsCard4Point5 =>
      'Prepared bottles keep up to 24 hours in the fridge — never reheat twice.';

  @override
  String get helpTipsCard4Point6 =>
      'Try paced bottle feeding: hold baby upright, bottle horizontal, let baby pause.';

  @override
  String get helpTipsCard4Point7 =>
      'Switching brands rarely fixes fussiness — talk to your doctor before changing.';

  @override
  String get helpTipsCard5Title => 'Sleep – Schedules & Safe Sleep';

  @override
  String get helpTipsCard5Subtitle =>
      'Hours by age, naps, night waking, safe sleep ABCs.';

  @override
  String get helpTipsCard5Point1 =>
      'Safe sleep ABC: Alone, on the Back, in a Crib — every sleep, every time.';

  @override
  String get helpTipsCard5Point2 =>
      'Keep the cot bare: no pillows, blankets, bumpers or soft toys in the first year.';

  @override
  String get helpTipsCard5Point3 =>
      'Newborns sleep 14–17h in short stretches; by 6 months many do longer nights.';

  @override
  String get helpTipsCard5Point4 =>
      'Watch wake windows, not the clock — an overtired baby fights sleep harder.';

  @override
  String get helpTipsCard5Point5 =>
      'A short, consistent bedtime routine (bath, feed, song) signals sleep is coming.';

  @override
  String get helpTipsCard5Point6 =>
      'Night wakings are normal well into the first year — they reduce gradually.';

  @override
  String get helpTipsCard5Point7 =>
      'Room-share (not bed-share) for at least the first 6 months.';

  @override
  String get helpTipsCard6Title => 'Understanding Cries';

  @override
  String get helpTipsCard6Subtitle => 'Types of cries and how to soothe.';

  @override
  String get helpTipsCard6Point1 =>
      'Hunger cries are rhythmic and build up; pain cries are sudden and high-pitched.';

  @override
  String get helpTipsCard6Point2 =>
      'Run the checklist: hungry → diaper → tired → too hot/cold → needs comfort.';

  @override
  String get helpTipsCard6Point3 =>
      'The 5 S\'s soothe most babies: swaddle, side-hold, shush, swing, suck.';

  @override
  String get helpTipsCard6Point4 =>
      'Evening \"witching hour\" crying peaks around 6 weeks and eases by 3–4 months.';

  @override
  String get helpTipsCard6Point5 =>
      'Colic = 3+ hours crying, 3+ days a week in a healthy baby — it passes, it\'s not your fault.';

  @override
  String get helpTipsCard6Point6 =>
      'It\'s okay to put baby down safely and take a 5-minute breather.';

  @override
  String get helpTipsCard6Point7 =>
      'Cry sounds unusual, weak, or with fever? Contact your pediatrician.';

  @override
  String get helpTipsCard7Title => 'Growth Milestones';

  @override
  String get helpTipsCard7Subtitle =>
      'Weight, height, head circumference targets.';

  @override
  String get helpTipsCard7Point1 =>
      'Most babies regain their birth weight by 2 weeks and double it by ~5 months.';

  @override
  String get helpTipsCard7Point2 =>
      'Following their OWN growth curve matters more than any single number.';

  @override
  String get helpTipsCard7Point3 =>
      'Track weight, length and head circumference at every checkup.';

  @override
  String get helpTipsCard7Point4 =>
      'Big jumps happen around growth spurts: ~3 weeks, 6 weeks, 3 months, 6 months.';

  @override
  String get helpTipsCard7Point5 =>
      'Milestone ranges are wide — crawling anywhere 6–11 months is normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Log measurements in the Tracker to see the curve over time.';

  @override
  String get helpTipsCard7Point7 =>
      'Crossing two percentile lines up or down? Worth discussing with your doctor.';

  @override
  String get helpTipsCard8Title => 'Teething';

  @override
  String get helpTipsCard8Subtitle =>
      'Signs, soothing, and what\'s NOT teething.';

  @override
  String get helpTipsCard8Point1 =>
      'First tooth usually appears between 4–10 months (huge normal range).';

  @override
  String get helpTipsCard8Point2 =>
      'Real signs: drooling, chewing everything, swollen gums, mild fussiness.';

  @override
  String get helpTipsCard8Point3 =>
      'NOT teething: high fever, diarrhea, rash — see a doctor for those.';

  @override
  String get helpTipsCard8Point4 =>
      'Soothe with a chilled (not frozen) teether or a clean cold washcloth to chew.';

  @override
  String get helpTipsCard8Point5 =>
      'Avoid teething gels/necklaces — they carry real risks and little benefit.';

  @override
  String get helpTipsCard8Point6 =>
      'Start brushing from the very first tooth with a rice-grain smear of fluoride toothpaste.';

  @override
  String get helpTipsCard9Title => 'Bathing & Skin Care';

  @override
  String get helpTipsCard9Subtitle => 'Bath frequency, cord care, dry skin.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 baths a week is plenty for young babies — daily baths dry the skin.';

  @override
  String get helpTipsCard9Point2 =>
      'Sponge-bathe until the cord stump falls off (1–3 weeks); keep the stump dry.';

  @override
  String get helpTipsCard9Point3 =>
      'Water temperature ~37–38°C — always test with your wrist or elbow first.';

  @override
  String get helpTipsCard9Point4 =>
      'Never leave baby unattended in water, even for a moment.';

  @override
  String get helpTipsCard9Point5 =>
      'Fragrance-free moisturizer after baths helps dry or flaky skin.';

  @override
  String get helpTipsCard9Point6 =>
      'Baby acne and mild cradle cap are normal and clear on their own.';

  @override
  String get helpTipsCard10Title => 'Diapering Basics';

  @override
  String get helpTipsCard10Subtitle =>
      'Change frequency, rash prevention and care.';

  @override
  String get helpTipsCard10Point1 =>
      'Expect 6–10 diaper changes a day in the newborn weeks.';

  @override
  String get helpTipsCard10Point2 =>
      'Change soon after every poo; overnight, a feed-time change is enough unless soiled.';

  @override
  String get helpTipsCard10Point3 =>
      'Prevent rash: change promptly, pat dry, and give some daily diaper-free time.';

  @override
  String get helpTipsCard10Point4 =>
      'A thick zinc-oxide barrier cream at the first sign of redness works best.';

  @override
  String get helpTipsCard10Point5 =>
      'Rash that\'s bright red, blistered, or lasts 3+ days needs a doctor\'s look.';

  @override
  String get helpTipsCard10Point6 =>
      'Wipe front-to-back, especially for girls.';

  @override
  String get helpTipsCard11Title => 'Tummy Time & Play';

  @override
  String get helpTipsCard11Subtitle =>
      'Building strong necks and happy brains.';

  @override
  String get helpTipsCard11Point1 =>
      'Start tummy time from day one: 2–3 minutes, a few times a day, always awake and watched.';

  @override
  String get helpTipsCard11Point2 =>
      'Build up to 15–30 total minutes a day by 2–3 months.';

  @override
  String get helpTipsCard11Point3 =>
      'Baby hates it? Try chest-to-chest tummy time or a rolled towel under the arms.';

  @override
  String get helpTipsCard11Point4 =>
      'Talking, singing and reading to your baby is the best brain-building \"toy\".';

  @override
  String get helpTipsCard11Point5 =>
      'High-contrast patterns fascinate newborns; simple household objects beat fancy toys.';

  @override
  String get helpTipsCard11Point6 =>
      'No screen time before 18 months (video calls with family are fine).';

  @override
  String get helpTipsCard12Title => 'When to Call the Doctor';

  @override
  String get helpTipsCard12Subtitle => 'Red flags every parent should know.';

  @override
  String get helpTipsCard12Point1 =>
      'Under 3 months with fever ≥ 38°C (100.4°F): call immediately — day or night.';

  @override
  String get helpTipsCard12Point2 =>
      'Trouble breathing, blue lips, or grunting with every breath = emergency.';

  @override
  String get helpTipsCard12Point3 =>
      'Signs of dehydration: fewer wet diapers, no tears, sunken soft spot.';

  @override
  String get helpTipsCard12Point4 =>
      'Won\'t feed for several feeds in a row, or vomits everything (especially green vomit).';

  @override
  String get helpTipsCard12Point5 =>
      'Unusually floppy, hard to wake, or an inconsolable high-pitched cry.';

  @override
  String get helpTipsCard12Point6 =>
      'A rash that doesn\'t fade when pressed with a glass.';

  @override
  String get helpTipsCard12Point7 =>
      'Trust your instinct — you know your baby best; it\'s never \"bothering\" the doctor.';

  @override
  String get helpfulVideosScreenTitle => 'Helpful Videos';

  @override
  String get helpfulVideosSubtitle => 'Curated YouTube topics for new parents';

  @override
  String get helpfulVideosWatchOnYoutube => 'Watch on YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Could not open YouTube. Is it installed?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Unable to connect to link platform routers.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Breastfeeding';

  @override
  String get helpfulVideosGoodLatchTitle => 'How to Get a Good Latch';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Step-by-step guide to achieving a deep latch that prevents nipple pain and ensures efficient milk transfer.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Increasing Breast Milk Supply';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Evidence-based tips for boosting milk production including nursing frequency and positioning.';

  @override
  String get helpfulVideosPositionsTitle => 'Breastfeeding Positions';

  @override
  String get helpfulVideosPositionsDescription =>
      'Cradle hold, cross-cradle, football hold and side-lying — find the most comfortable position for you.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Pumping and Storing Breast Milk';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'How to use a breast pump effectively and safe storage guidelines for expressed milk.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Baby Massage';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indian Baby Massage with Oil';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Traditional maalish technique using coconut or sesame oil — promotes bonding, growth and sleep.';

  @override
  String get helpfulVideosColicMassageTitle => 'Baby Massage for Colic Relief';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Gentle tummy massage strokes that help relieve trapped gas and colic pain in infants.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Full Body Baby Massage Routine';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'A complete head-to-toe massage routine for newborns and young babies — safe and soothing.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Sleep Training';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Setting Up a Bedtime Routine';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'How to create a consistent, calming bedtime routine that signals sleep time to your baby\'s brain.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Safe Sleep Guidelines (SIDS Prevention)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP safe sleep recommendations — back to sleep, firm surface, room-sharing and more.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Understanding Wake Windows';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'How to time naps by age-appropriate wake windows to prevent overtiredness and night-waking.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Gentle Sleep Training Methods';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Overview of the Ferber method, fading method, and no-cry approaches — pros, cons and how to choose.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Soothing Crying';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karp\'s 5 S\'s for Soothing';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — the proven method for calming a fussy newborn quickly.';

  @override
  String get helpfulVideosSwaddleTitle => 'How to Swaddle a Newborn';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Correct swaddling technique that keeps baby snug, safe and sleeping longer without loosening.';

  @override
  String get helpfulVideosColicTitle => 'Understanding Colic';

  @override
  String get helpfulVideosColicDescription =>
      'What colic is, what causes it, and evidence-based strategies that can help reduce intense crying.';

  @override
  String get helpfulVideosBabywearingTitle => 'Babywearing to Soothe Crying';

  @override
  String get helpfulVideosBabywearingDescription =>
      'How babywearing reduces crying, supports development, and lets you stay hands-free.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'First Foods';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Starting Solids at 6 Months';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Signs of readiness for solid foods, what to offer first, and how to introduce new flavours safely.';

  @override
  String get helpfulVideosBlwTitle => 'Baby-Led Weaning Guide';

  @override
  String get helpfulVideosBlwDescription =>
      'Introduction to BLW — offering soft finger foods from the start instead of purees, and how to do it safely.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Indian First Foods for Baby';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, dal water, ragi porridge, and other traditional Indian foods perfect for first-time eaters.';

  @override
  String get helpfulVideosAllergensTitle => 'Introducing Allergens Safely';

  @override
  String get helpfulVideosAllergensDescription =>
      'How and when to introduce the top allergens (peanuts, eggs, dairy, fish) to reduce allergy risk.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Every parent feels overwhelmed sometimes.';

  @override
  String get reassuranceMsgNotPerfect =>
      'You don\'t have to be perfect — just present.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Asking for help is a sign of strength.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Your baby knows you love them.';

  @override
  String get reassuranceMsgPhaseWillPass => 'This phase will pass.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Rest when you can.';

  @override
  String get reassuranceMsgYouAreEnough => 'You are enough.';

  @override
  String get reassuranceMsgTrustInstincts => 'Trust your instincts.';

  @override
  String get reassuranceMsgOkayToCry => 'It\'s okay to cry too.';

  @override
  String get reassuranceMsgNotAlone => 'You are not alone.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'The fact that you\'re worried means you\'re a good parent.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progress over perfection — every day.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 free mental health helpline — call anytime, day or night.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Free psychological counselling — Mon–Sat, 8 AM to 10 PM.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Helpline';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Emotional support and suicide prevention — Mon–Fri, 8 AM to 10 PM.';

  @override
  String get reassuranceAppBarTitle => 'You\'re Doing Great';

  @override
  String get reassuranceSupportHelplinesTitle => 'Support Helplines';

  @override
  String get reassuranceMoreRemindersTitle => 'More Reminders';

  @override
  String get reassuranceReminderForYouLabel => 'A REMINDER FOR YOU';

  @override
  String get reassuranceTapForNextLabel => 'Tap for next template context';

  @override
  String get reassuranceBreathingExerciseTitle => 'Breathing Exercise';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      '4-4-4 box breathing to calm your nervous system';

  @override
  String get reassuranceReadyLabel => 'Ready';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Breathe In';

  @override
  String get reassuranceBreathPhaseHold => 'Hold';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Breathe Out';

  @override
  String get reassuranceBreathPhaseRest => 'Rest';

  @override
  String get reassuranceBreathChipIn => 'In';

  @override
  String get reassuranceBreathChipHold => 'Hold';

  @override
  String get reassuranceBreathChipOut => 'Out';

  @override
  String get reassuranceStopExerciseButton => 'Stop Exercise';

  @override
  String get reassuranceStartBreathingButton => 'Start Breathing';

  @override
  String get reassuranceCallButton => 'Call';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cycles completed: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Could not open dialer for $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Water Tracker';

  @override
  String get waterTrackerAppBarSubtitle => 'Keep yourself hydrated.';

  @override
  String get waterTrackerTodaysLogTitle => 'Today\'s Log';

  @override
  String get waterTrackerErrorLoadingData => 'Error loading data';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'of ${goal}ml goal';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Quick Add';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Could not save — check your connection and try again.';

  @override
  String get vaccinationAgeBirth => 'Birth';

  @override
  String get vaccinationAge6Weeks => '6 Weeks';

  @override
  String get vaccinationAge10Weeks => '10 Weeks';

  @override
  String get vaccinationAge14Weeks => '14 Weeks';

  @override
  String get vaccinationAge6Months => '6 Months';

  @override
  String get vaccinationAge9Months => '9 Months';

  @override
  String get vaccinationAge12Months => '12 Months';

  @override
  String get vaccinationAge15Months => '15 Months';

  @override
  String get vaccinationAge18Months => '18 Months';

  @override
  String get vaccinationAge2Years => '2 Years';

  @override
  String get vaccinationAge4To6Years => '4–6 Years';

  @override
  String get vaccinationScheduleTitle => 'Vaccination Schedule';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Track immunization milestones.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Set up baby details first';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Add your baby\'s date of birth so we can build a personalised vaccination schedule.';

  @override
  String get vaccinationAppBarTitle => 'Vaccination';

  @override
  String get vaccinationAppBarSubtitle =>
      'Track your child\'s vaccines and stay protected';

  @override
  String get vaccinationOnTrackTitle => 'You\'re on track';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaccines are overdue',
      one: '1 vaccine is overdue',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'No vaccines overdue right now.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Please consult your pediatrician.';

  @override
  String get vaccinationGivenLabel => 'vaccines given';

  @override
  String get vaccinationCompletedLabel => 'Completed';

  @override
  String get vaccinationAgeGroupsTitle => 'Age Groups';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Track vaccines by age';

  @override
  String get vaccinationSearchHint => 'Search vaccines or diseases...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'No vaccines in this age group.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'No matches for \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Due on';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'DONE';

  @override
  String get vaccinationStatusOverdue => 'OVERDUE';

  @override
  String get vaccinationStatusUpcoming => 'Upcoming';

  @override
  String get vaccinationNotesLabel => 'Notes';

  @override
  String get vaccinationAddNoteLabel => 'Add Note';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title unmarked';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marked done';
  }

  @override
  String get vaccinationUndoButton => 'Undo';

  @override
  String get vaccinationMarkDoneButton => 'Mark Done';

  @override
  String get vaccinationStatusCompleted => 'Completed';

  @override
  String get vaccinationStatusDueNow => 'Due Now';
}
