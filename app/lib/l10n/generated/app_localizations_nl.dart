// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'App afsluiten?';

  @override
  String get shellExitAppBody => 'Weet je zeker dat je OneBaby wilt afsluiten?';

  @override
  String get shellCancelButton => 'Annuleren';

  @override
  String get shellExitButton => 'Afsluiten';

  @override
  String get shellNavHome => 'Home';

  @override
  String get shellNavCry => 'Huilen';

  @override
  String get shellNavSleep => 'Slaap';

  @override
  String get shellNavRemind => 'Herinnering';

  @override
  String get shellNavProfile => 'Profiel';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI BABYVERZORGING VOOR SLIMMER OUDERSCHAP';

  @override
  String get splashLoading => 'LADEN...';

  @override
  String get toolCryAnalyzerTitle => 'Huilanalyse';

  @override
  String get toolCryAnalyzerDescription =>
      'Ontdek wat het huilen van je baby betekent met AI.';

  @override
  String get toolSleepPredictionTitle => 'Slaapvoorspelling';

  @override
  String get toolSleepPredictionDescription =>
      'AI-gestuurde voorspelling van het volgende slaapvenster.';

  @override
  String get toolTrackerTitle => 'Tracker';

  @override
  String get toolTrackerDescription =>
      'Voeding, slaap, luiers, groeigrafieken & overzicht.';

  @override
  String get toolVaccinationTitle => 'Vaccinatietracker';

  @override
  String get toolVaccinationDescription =>
      'Vaccinatieschema en voortgang bijhouden.';

  @override
  String get toolDietChartTitle => 'Voedingsschema';

  @override
  String get toolDietChartDescription =>
      'Leeftijdsgebonden introductie van voedsel en dieetplannen.';

  @override
  String get toolUsefulTipsTitle => 'Handige tips';

  @override
  String get toolUsefulTipsDescription =>
      'Wetenschappelijk onderbouwde ouderschapstips per leeftijd.';

  @override
  String get toolMythbustersTitle => 'Fabels ontkracht';

  @override
  String get toolMythbustersDescription =>
      'Ontkracht veelvoorkomende fabels over babyverzorging.';

  @override
  String get toolHealthRecordsTitle => 'Gezondheidsdossier';

  @override
  String get toolHealthRecordsDescription =>
      'Elektronisch gezondheidsdossier voor je baby.';

  @override
  String get toolRemindersTitle => 'Herinneringen';

  @override
  String get toolRemindersDescription =>
      'Plan en beheer herinneringen voor je baby.';

  @override
  String get toolSoundsTitle => 'Geluiden';

  @override
  String get toolSoundsDescription =>
      'Rustgevende witte ruis en slaapliedjes voor je baby.';

  @override
  String get toolCommunityChatTitle => 'Community Chat';

  @override
  String get toolCommunityChatDescription =>
      'Maak contact en deel ervaringen met andere ouders.';

  @override
  String get toolMemoriesTitle => 'Herinneringen';

  @override
  String get toolMemoriesDescription =>
      'Leg mijlpalen en dierbare momenten vast.';

  @override
  String get toolMilestonesTitle => 'Mijlpalen';

  @override
  String get toolMilestonesDescription =>
      'Vier elke kleine stap (eerste glimlach, zitten, kruipen…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Beschikbare functies';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Aangepaste modules';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Geen modules gevonden voor \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Alle tools';

  @override
  String get allToolsScreenSubtitle =>
      'Ontdek snelkoppelingen & aangepaste\nfuncties voor ouders.';

  @override
  String get allToolsSearchHint => 'Zoek snelkoppelingen...';

  @override
  String get allToolsUtilityTag => 'HULPMIDDEL';

  @override
  String get milestonesScreenTitle => 'Mijlpalen';

  @override
  String get milestonesScreenSubtitle => 'Vier elke kleine stap ❤';

  @override
  String get milestoneProgressHeading => 'Voortgang mijlpalen';

  @override
  String get milestonesHeroTitle => 'Volg de speciale momenten van je baby';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Mijlpalen behaald';

  @override
  String get milestonesNoNeedToTypeTitle => 'Niet typen nodig!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Tik gewoon wanneer het gebeurt. Wij onthouden de datum voor je.';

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
      other: '$days dagen oud',
      one: '1 dag oud',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weken oud',
      one: '1 week oud',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months maanden oud',
      one: '1 maand oud',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years jaar oud',
      one: '1 jaar oud',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years jaar',
      one: '1 jaar',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months maanden',
      one: '1 maand',
    );
    return '$_temp0 $_temp1 oud';
  }

  @override
  String get milestoneNotYetLabel => 'Nog niet';

  @override
  String get milestoneMarkAsDoneButton => 'Markeren als voltooid';

  @override
  String get milestoneFirstSmileTitle => 'Eerste glimlach';

  @override
  String get milestoneFirstSmileSubtitle => 'Voor het eerst glimlachen';

  @override
  String get milestoneFirstLaughTitle => 'Eerste lach';

  @override
  String get milestoneFirstLaughSubtitle => 'Hardop lachen';

  @override
  String get milestoneRollsOverTitle => 'Omrollen';

  @override
  String get milestoneRollsOverSubtitle => 'Rollen van buik naar rug';

  @override
  String get milestoneFirstSitTitle => 'Eerste keer zitten';

  @override
  String get milestoneFirstSitSubtitle => 'Zitten zonder steun';

  @override
  String get milestoneFirstCrawlTitle => 'Eerste keer kruipen';

  @override
  String get milestoneFirstCrawlSubtitle => 'Kruipen op handen en knieën';

  @override
  String get milestoneFirstStandTitle => 'Eerste keer staan';

  @override
  String get milestoneFirstStandSubtitle => 'Staan met steun';

  @override
  String get milestoneWaveByeTitle => 'Zwaaien';

  @override
  String get milestoneWaveByeSubtitle => 'Dag zeggen door te zwaaien';

  @override
  String get milestoneFirstClapTitle => 'Eerste keer klappen';

  @override
  String get milestoneFirstClapSubtitle => 'In de handjes klappen';

  @override
  String get milestoneFirstWordTitle => 'Eerste woordje';

  @override
  String get milestoneFirstWordSubtitle => 'Het eerste woordje zeggen';

  @override
  String get milestoneFirstStepsTitle => 'Eerste stapjes';

  @override
  String get milestoneFirstStepsSubtitle => 'Lopen zonder steun';

  @override
  String get trackerAppBarTitle => 'Baby Tracker';

  @override
  String get trackerAppBarSubtitle => 'Volgen · Verzorgen · Groei';

  @override
  String get trackerLogsButton => 'Logboeken';

  @override
  String get trackerUndoButton => 'ONGEDAAN MAKEN';

  @override
  String get trackerSectionFeed => 'VOEDING';

  @override
  String trackerCountToday(int count) {
    return '$count vandaag';
  }

  @override
  String get trackerBreastfeedingHeading => 'Borstvoeding';

  @override
  String get trackerBottleSolidHeading => 'Fles & vaste voeding';

  @override
  String get updateRequiredTitle => 'One Baby bijwerken';

  @override
  String get updateRequiredBody =>
      'Deze versie is verouderd. Werk bij om One Baby te blijven gebruiken — het duurt maar even.';

  @override
  String get updateRequiredButton => 'Nu bijwerken';

  @override
  String get updateRequiredStoreError =>
      'De store kon niet worden geopend. Zoek One Baby in Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Borstvoeding\nLinks';

  @override
  String get trackerBreastfeedingRight => 'Borstvoeding\nRechts';

  @override
  String get trackerTapToStop => 'Tik om te stoppen';

  @override
  String get trackerTapToStart => 'Tik om te starten';

  @override
  String get trackerTapToLog => 'Tik om te loggen';

  @override
  String get trackerLabelBottle => 'Fles';

  @override
  String get trackerLabelSolidFood => 'Vaste voeding';

  @override
  String get trackerLabelSolid => 'Vast';

  @override
  String get trackerLabelDiaper => 'Luier';

  @override
  String get trackerLabelSleep => 'Slaap';

  @override
  String get trackerLabelPump => 'Kolven';

  @override
  String get trackerLabelTemperature => 'Temperatuur';

  @override
  String get trackerPumpUppercase => 'KOLVEN';

  @override
  String get trackerPumpingInProgress => 'BEZIG MET KOLVEN…';

  @override
  String get trackerDiaperUppercase => 'LUIER';

  @override
  String get trackerSleepUppercase => 'SLAAP';

  @override
  String get trackerAwake => 'Wakker';

  @override
  String get trackerSleepingEllipsis => 'Slapen...';

  @override
  String get trackerBabyIsSleepingNow => 'Baby slaapt nu';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Baby is momenteel wakker';

  @override
  String get trackerStartSleepButton => 'Slaap starten';

  @override
  String get trackerStopSleepButton => 'Slaap stoppen';

  @override
  String get trackerGrowthUppercase => 'GROEI';

  @override
  String get trackerGrowthMetricWeight => 'Gewicht';

  @override
  String get trackerGrowthMetricHeight => 'Lengte';

  @override
  String get trackerGrowthMetricHead => 'Hoofd';

  @override
  String get trackerHeadCircumference => 'Hoofdomtrek';

  @override
  String get trackerLatestEntry => 'Laatste invoer';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATUUR';

  @override
  String get trackerTempStatusLow => 'Laag';

  @override
  String get trackerTempStatusHigh => 'Hoog';

  @override
  String get trackerTempStatusNormal => 'Normaal';

  @override
  String get trackerDiaperWet => 'Nat';

  @override
  String get trackerDiaperDirty => 'Vies';

  @override
  String get trackerDiaperMixed => 'Gemengd';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label gelogd';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Te kort om te loggen — slaap verwijderd';

  @override
  String get trackerLogSyncFailedError =>
      'Alleen op dit apparaat opgeslagen — controleer je verbinding en probeer opnieuw te synchroniseren.';

  @override
  String get trackerSleepStarted => 'Slaap gestart';

  @override
  String get trackerPumpStarted => 'Kolven gestart';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Borst $side gestart';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Borst $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Kolfsessie';

  @override
  String get trackerSleepStreamLabel => 'Slaapsessie';

  @override
  String get trackerStopButton => 'STOPPEN';

  @override
  String get trackerLogAFeedTitle => 'Voeding loggen';

  @override
  String get trackerPickLoggingCategory => 'Kies een categorie';

  @override
  String get trackerStartLeft => 'Start links';

  @override
  String get trackerStartRight => 'Start rechts';

  @override
  String get trackerEnterVolume => 'Voer volume in';

  @override
  String get trackerFoodName => 'Naam voeding';

  @override
  String get trackerBottleFeedTitle => 'Flesvoeding';

  @override
  String get trackerHowMuchDidBabyDrink => 'Hoeveel heeft de baby gedronken?';

  @override
  String get trackerCancelButton => 'Annuleren';

  @override
  String get trackerManualFeedTitle => 'Voeding toevoegen';

  @override
  String get trackerManualFeedSubtitle =>
      'Leg een voeding vast die al plaatsvond';

  @override
  String get trackerStartOrManualSubtitle => 'Hoe wil je dit vastleggen?';

  @override
  String get trackerStartTimerLabel => 'Timer starten';

  @override
  String get trackerStartTimerHint => 'Vanaf nu live volgen';

  @override
  String get trackerEnterManuallyLabel => 'Handmatig invoeren';

  @override
  String get trackerEnterManuallyHint => 'Al gebeurd — kies de tijd';

  @override
  String get trackerManualPumpTitle => 'Kolven toevoegen';

  @override
  String get trackerManualPumpSubtitle =>
      'Leg een kolfsessie vast die al plaatsvond';

  @override
  String get trackerManualSleepTitle => 'Slaap toevoegen';

  @override
  String get trackerManualSleepSubtitle =>
      'Leg een dutje vast dat al plaatsvond';

  @override
  String trackerManualStartedAt(String time) {
    return 'Gestart $time';
  }

  @override
  String get trackerManualToday => 'Vandaag';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Vastleggen';

  @override
  String get trackerManualDurationError =>
      'Voer een duur tussen 1 en 1440 minuten in';

  @override
  String get trackerSaveDataButton => 'Gegevens opslaan';

  @override
  String get trackerEnterVolumeRangeError =>
      'Voer een volume in tussen 1 en 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Vaste voeding';

  @override
  String get trackerWhatDidBabyEat => 'Wat heeft de baby gegeten?';

  @override
  String get trackerSolidFoodHint => 'bijv. Geprakte banaan, pap';

  @override
  String get trackerSaveLogButton => 'Log opslaan';

  @override
  String get trackerDiaperChangeTitle => 'Luier verschonen';

  @override
  String get trackerWhatKindWasIt => 'Wat voor soort was het?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Kolfsessie voltooid';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Hoeveel heb je gekolfd? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Volume overslaan';

  @override
  String get trackerConfirmSaveButton => 'Opslaan bevestigen';

  @override
  String get trackerLogGrowthTitle => 'Groei loggen';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'Welke meting voeg je toe?';

  @override
  String get trackerSaveButton => 'Opslaan';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Voer een $metric in tussen $lo en $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Temperatuur loggen';

  @override
  String get trackerWhatsBabysTemperature =>
      'Wat is de temperatuur van de baby?';

  @override
  String get trackerLogTemperatureButton => 'Temperatuur loggen';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Voer een temperatuur in tussen $lo en $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Huilanalyse';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Begrijp het huilen van je baby met AI-inzichten';

  @override
  String get homeSlideCryAnalyzerButton => 'Analyseer nu';

  @override
  String get homeSlideHealthRecordTitle => 'Gezondheidsdossier';

  @override
  String get homeSlideTrackerTitle => 'Baby Tracker';

  @override
  String get homeQuickToolDietChart => 'Voedingsschema';

  @override
  String get homeQuickToolSounds => 'Geluiden';

  @override
  String get homeQuickToolVaccination => 'Vaccinatie';

  @override
  String get homeQuickToolCommunity => 'Community';

  @override
  String get homeQuickToolMilestones => 'Mijlpalen';

  @override
  String get homeQuickToolMemories => 'Herinneringen';

  @override
  String get homeGreetingHello => 'Hallo,';

  @override
  String get homeDefaultBabyName => 'Je baby';

  @override
  String get homeWelcomeGreeting => 'Welkom 👋';

  @override
  String get homeSleepPredictionTitle => 'Slaapvoorspelling';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Voorspel nauwkeurig het volgende slaapvenster van je baby.';

  @override
  String get homeViewSleepPredictionButton => 'Bekijk slaapvoorspelling';

  @override
  String get homeSmartToolsSectionTitle => 'SLIMME TOOLS';

  @override
  String get homeSectionViewAll => 'Bekijk alles';

  @override
  String get homeTodaysRhythmTitle => 'Ritme van vandaag';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'SNEL LOGGEN';

  @override
  String get homeQuickLogFeedTitle => 'Voeding';

  @override
  String get homeQuickLogSleepTitle => 'Slaap';

  @override
  String get homeQuickLogPumpTitle => 'Kolven';

  @override
  String get homeQuickLogDiaperTitle => 'Luier';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer',
      one: '1 keer',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dutjes',
      one: '1 dutje',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Tip van de dag';

  @override
  String get homeOpenFullTrackerButton => 'Open volledige tracker →';

  @override
  String get homeLogAFeedSheetTitle => 'Voeding loggen';

  @override
  String get homeFeedOptionBreastLeft => 'Borstvoeding — Links';

  @override
  String get homeFeedLabelBreastLeft => 'Borst links';

  @override
  String get homeFeedOptionBreastRight => 'Borstvoeding — Rechts';

  @override
  String get homeFeedLabelBreastRight => 'Borst rechts';

  @override
  String get homeFeedOptionBottle => 'Fles — voer ml in';

  @override
  String get homeBottleFeedSheetTitle => 'Flesvoeding';

  @override
  String get homeFeedLabelBottle => 'Fles';

  @override
  String get homeFeedOptionSolid => 'Vaste voeding — voer naam in';

  @override
  String get homeSolidFoodSheetTitle => 'Vaste voeding';

  @override
  String get homeSolidFoodHint => 'bijv. Geprakte banaan';

  @override
  String get homeFeedLabelSolid => 'Vast';

  @override
  String get homeLogPumpingSheetTitle => 'Kolven loggen';

  @override
  String get homePumpLabel => 'Kolven';

  @override
  String get homeLogDiaperSheetTitle => 'Luier verschonen loggen';

  @override
  String get homeDiaperKindWet => 'Nat';

  @override
  String get homeDiaperKindDirty => 'Vies';

  @override
  String get homeDiaperKindMixed => 'Gemengd';

  @override
  String get homeDiaperLabel => 'Luier';

  @override
  String get homeAmountVolumeError => 'Voer een volume in tussen 1 en 500 ml';

  @override
  String get homeGenericSaveButton => 'Opslaan';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note gelogd';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label gelogd';
  }

  @override
  String get homeTipDailyRoutine =>
      'Volg een bedtijdroutine om je baby sneller te laten slapen.';

  @override
  String get homeTipTummyTime =>
      'Buiktijd terwijl de baby wakker is, versterkt nek- en schouderspieren.';

  @override
  String get homeTipHungerCues =>
      'Reageer op vroege hongersignalen — smakken en op handen zuigen komen voor het huilen.';

  @override
  String get homeTipDimRoom =>
      'Een rustige, gedimde kamer \'s nachts helpt je baby dag en nacht te onderscheiden.';

  @override
  String get homeTipTalkSing =>
      'Praat en zing vaak tegen je baby — dit bouwt taalvaardigheid op vanaf dag één.';

  @override
  String get homeTipBurping =>
      'Laat je baby halverwege en na elke voeding boeren om gasvorming te verminderen.';

  @override
  String get homeTipWakeWindows =>
      'Let op wakkertijden: een oververmoeide baby valt moeilijker in slaap.';

  @override
  String get homeTipSkinToSkin =>
      'Huid-op-huidcontact kalmeert je baby en helpt de temperatuur te reguleren.';

  @override
  String get homeTipSterilise =>
      'Steriliseer flessen en was je handen voor elke voeding.';

  @override
  String get homeTipWetDiapers =>
      'Houd natte luiers bij — 6 of meer per dag betekent meestal dat de baby goed drinkt.';

  @override
  String get homeTipCereal =>
      'Voeg nooit granen toe aan een fles, tenzij je kinderarts dit adviseert.';

  @override
  String get homeTipReadDaily =>
      'Lees dagelijks voor aan je baby — zelfs pasgeborenen houden van het ritme van je stem.';

  @override
  String get homeTipOneFoodAtATime =>
      'Introduceer één nieuw voedingsmiddel tegelijk en wacht 3 dagen voor de volgende.';

  @override
  String get homeTipBareCrib =>
      'Houd het bedje leeg: geen kussens, dekens of speelgoed voor veilig slapen.';

  @override
  String get bottomNavHome => 'Home';

  @override
  String get bottomNavCry => 'Huilen';

  @override
  String get bottomNavQuickLog => 'Snel loggen';

  @override
  String get bottomNavReminders => 'Herinneringen';

  @override
  String get bottomNavProfile => 'Profiel';

  @override
  String get phoneOtpInvalidNumber =>
      'Voer een geldig 10-cijferig mobiel nummer in';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Code verzonden naar +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Voer de code in';

  @override
  String get phoneOtpLoginTitle => 'Inloggen met telefoon';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'We hebben een 6-cijferige code gestuurd naar +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'We sturen je een 6-cijferige code om je nummer te verifiëren.';

  @override
  String get phoneOtpMobileNumberHint => 'Mobiel nummer';

  @override
  String get phoneOtpSendCodeButton => 'Code verzenden';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifiëren & doorgaan';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Code opnieuw verzenden over ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Code opnieuw verzenden';

  @override
  String get phoneOtpChangeNumberButton => 'Nummer wijzigen';

  @override
  String get authEnterEmailFirst =>
      'Voer hierboven je e-mailadres in en tik op Wachtwoord vergeten.';

  @override
  String get authResetLinkSentIfExists =>
      'Als er een account bestaat voor dat e-mailadres, is er een herstellink verzonden.';

  @override
  String get authResetEmailFailed =>
      'Kon geen herstel-e-mail verzenden. Probeer het opnieuw.';

  @override
  String get authYourNameLabel => 'Jouw naam';

  @override
  String get authYourNameHint => 'bijv. Priya Sharma';

  @override
  String get authNameRequiredError => 'Naam is verplicht';

  @override
  String get authEmailAddressLabel => 'E-mailadres';

  @override
  String get authEmailAddressHint => 'jij@voorbeeld.com';

  @override
  String get authEmailRequiredError => 'E-mailadres is verplicht';

  @override
  String get authEmailInvalidError => 'Voer een geldig e-mailadres in';

  @override
  String get authPasswordLabel => 'Wachtwoord';

  @override
  String get authPasswordHint => 'Min. 6 tekens';

  @override
  String get authPasswordRequiredError => 'Wachtwoord is verplicht';

  @override
  String get authPasswordTooShortError =>
      'Wachtwoord moet minimaal 8 tekens bevatten';

  @override
  String get authPasswordComplexityError =>
      'Wachtwoord moet een letter en een cijfer bevatten';

  @override
  String get authForgotPasswordLink => 'Wachtwoord vergeten?';

  @override
  String get authSignInButton => 'Inloggen';

  @override
  String get authSignUpButton => 'Registreren';

  @override
  String get authOrContinueWith => 'of ga verder met';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefoon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Nog geen account? ';

  @override
  String get authHaveAccountPrompt => 'Heb je al een account? ';

  @override
  String get authContinueAsDemo => 'Doorgaan als demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Google-inloggen niet beschikbaar — configuratie ontbreekt.';

  @override
  String get authGoogleSignInFailed =>
      'Google-inloggen mislukt. Probeer het opnieuw.';

  @override
  String get authAppleSignInFailed =>
      'Apple-inloggen mislukt. Probeer het opnieuw.';

  @override
  String get babyDetailsPhotoPickerError => 'Kon fotokiezer niet openen';

  @override
  String get babyDetailsSelectDobError =>
      'Selecteer de geboortedatum van je baby';

  @override
  String get babyDetailsSelectGenderError =>
      'Selecteer het geslacht van je baby';

  @override
  String get babyDetailsDefaultBabyName => 'Je baby';

  @override
  String get babyDetailsSaveError => 'Kon niet opslaan. Probeer het opnieuw.';

  @override
  String get babyDetailsAppBarTitle => 'Vertel ons over je baby';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Laten we de reis van je kleintje personaliseren';

  @override
  String get babyDetailsNameLabel => 'Naam baby (optioneel)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Geboortedatum';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Selecteer datum';

  @override
  String get babyDetailsGenderLabel => 'Geslacht';

  @override
  String get babyDetailsGenderBoy => 'Jongen';

  @override
  String get babyDetailsGenderGirl => 'Meisje';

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
  String get babyDetailsDimensionsLabel => 'Afmetingen';

  @override
  String get babyDetailsOptionalTag => '(optioneel)';

  @override
  String get babyDetailsHeightLabel => 'Lengte';

  @override
  String get babyDetailsWeightLabel => 'Gewicht';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Hoofdomtrek';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Alle details opslaan';

  @override
  String get babyDetailsSkipButton => 'Voor nu overslaan';

  @override
  String get languageChooseYourLanguageTitle => 'Kies je taal';

  @override
  String get languageChangeAnytimeInSettings =>
      'Je kunt dit op elk moment wijzigen in de instellingen.';

  @override
  String get languageSearchHint => 'Zoek talen';

  @override
  String get languageNoLanguagesFound => 'Geen talen gevonden';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Probeer te zoeken met andere trefwoorden';

  @override
  String get languageRecommendedSectionTitle => 'AANBEVOLEN';

  @override
  String get languageIndianLanguagesSectionTitle => 'INDIAN TALEN';

  @override
  String languageCountLanguages(int count) {
    return '$count talen';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LANDENTALEN';

  @override
  String languageCountCountries(int count) {
    return '$count landen';
  }

  @override
  String get languageShowLess => 'Minder weergeven';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count meer talen';
  }

  @override
  String get languageIndianLanguagesLabel => 'Indiase talen';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count meer landen';
  }

  @override
  String get languageCountryLanguagesLabel => 'Landentalen';

  @override
  String get languageContinueButton => 'Doorgaan';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Meer Indiase talen';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Binnenkort zijn er meer Indiase talen beschikbaar!';

  @override
  String get languageMoreCountriesDialogTitle => 'Meer landen';

  @override
  String get languageMoreCountriesDialogBody =>
      'Binnenkort zijn er meer landen beschikbaar!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dashboard';

  @override
  String get adminTabUsers => 'Gebruikers';

  @override
  String get adminTabMessages => 'Berichten';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Voorbeelden';

  @override
  String get adminTabTools => 'Tools';

  @override
  String get adminPanelTitle => 'Beheerderspaneel';

  @override
  String get adminNoAccessTitle => 'Geen toegang';

  @override
  String get adminAccessRequiredBody => 'Beheerdersrechten vereist';

  @override
  String get adminStatTotalUsers => 'Totaal gebruikers';

  @override
  String get adminStatActiveUsers => 'Actieve gebruikers';

  @override
  String get adminStatMessages => 'Berichten';

  @override
  String get adminStatCryAnalyses => 'Huilanalyses';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Huilvoorbeelden';

  @override
  String get adminDashboardHeading => 'Beheerdersdashboard';

  @override
  String get adminPlatformOverviewSubtitle => 'Overzicht One Baby-platform';

  @override
  String get adminPlatformStatsHeading => 'Platformstatistieken';

  @override
  String get adminSearchUsersHint => 'Zoek gebruikers…';

  @override
  String get adminFilterAll => 'Alles';

  @override
  String get adminFilterAdmins => 'Beheerders';

  @override
  String get adminFilterUsers => 'Gebruikers';

  @override
  String get adminFilterBanned => 'Verbannen';

  @override
  String get adminNoUsersFound => 'Geen gebruikers gevonden';

  @override
  String adminErrorWithMessage(String message) {
    return 'Fout: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Gebruiker verwijderen';

  @override
  String adminDeleteUserBody(String name) {
    return '$name verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get adminCancelButton => 'Annuleren';

  @override
  String get adminDeleteButton => 'Verwijderen';

  @override
  String get adminUnknownLabel => 'Onbekend';

  @override
  String get adminBadgeAdmin => 'Beheerder';

  @override
  String get adminBadgeBanned => 'Verbannen';

  @override
  String get adminMakeAdminAction => 'Maak beheerder';

  @override
  String get adminRemoveAdminAction => 'Verwijder beheerder';

  @override
  String get adminUnbanUserAction => 'Deblokkeer gebruiker';

  @override
  String get adminBanUserAction => 'Blokkeer gebruiker';

  @override
  String adminSelectedCount(int count) {
    return '$count geselecteerd';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count berichten';
  }

  @override
  String get adminSelectAction => 'Selecteren';

  @override
  String get adminNoMessages => 'Geen berichten';

  @override
  String get adminDeleteMessageTitle => 'Bericht verwijderen';

  @override
  String get adminDeleteMessageBody =>
      'Dit bericht verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get adminDeleteMessagesTitle => 'Berichten verwijderen';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count berichten verwijderen?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Gebruiker';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Nieuw';

  @override
  String get adminNoPrompts => 'Geen prompts';

  @override
  String get adminEditPromptTitle => 'Prompt bewerken';

  @override
  String get adminNewPromptTitle => 'Nieuwe prompt';

  @override
  String get adminNameFieldLabel => 'Naam';

  @override
  String get adminContentFieldLabel => 'Inhoud';

  @override
  String get adminSaveButton => 'Opslaan';

  @override
  String get adminDeletePromptTitle => 'Prompt verwijderen';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" verwijderen?';
  }

  @override
  String get adminThisPromptFallback => 'deze prompt';

  @override
  String get adminUntitledLabel => 'Naamloos';

  @override
  String get adminBadgeActive => 'Actief';

  @override
  String adminSamplesCount(int count) {
    return '$count voorbeelden';
  }

  @override
  String get adminNoCrySamples => 'Geen huilvoorbeelden';

  @override
  String get adminEditSampleTitle => 'Voorbeeld bewerken';

  @override
  String get adminNewCrySampleTitle => 'Nieuw huilvoorbeeld';

  @override
  String get adminLabelFieldHint => 'Label (bijv. Honger)';

  @override
  String get adminAudioUrlFieldLabel => 'Audio-URL';

  @override
  String get adminNotesFieldLabel => 'Opmerkingen';

  @override
  String get adminDeleteSampleTitle => 'Voorbeeld verwijderen';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" verwijderen?';
  }

  @override
  String get adminThisSampleFallback => 'dit voorbeeld';

  @override
  String get adminToggleToolVisibilityBody =>
      'Zichtbaarheid van tools voor alle gebruikers in-/uitschakelen';

  @override
  String get adminHiddenToolsSaved => 'Verborgen tools opgeslagen';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Opslaan van verborgen tools mislukt: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Huilanalyse';

  @override
  String get adminDefaultToolSleepTracker => 'Slaaptracker';

  @override
  String get adminDefaultToolDailyTracker => 'Dagelijkse tracker';

  @override
  String get adminDefaultToolVaccination => 'Vaccinatie';

  @override
  String get adminDefaultToolReminders => 'Herinneringen';

  @override
  String get adminDefaultToolMemories => 'Herinneringen';

  @override
  String get adminDefaultToolCommunity => 'Community';

  @override
  String get adminDefaultToolSoothingSounds => 'Rustgevende geluiden';

  @override
  String get adminDefaultToolTipsAdvice => 'Tips & Advies';

  @override
  String get adminDefaultToolWaterTracker => 'Watertracker';

  @override
  String get notificationsScreenTitle => 'Meldingen';

  @override
  String get notificationsTimeJustNow => 'Zojuist';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m geleden';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}u geleden';
  }

  @override
  String get notificationsTimeYesterday => 'Gisteren';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}d geleden';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}w geleden';
  }

  @override
  String get notificationsEmptyTitle => 'Nog geen meldingen';

  @override
  String get notificationsEmptyBody =>
      'Je bent helemaal bij! We sturen je meldingen over herinneringen, mijlpalen en handige tips.';

  @override
  String get notificationsSetReminderButton => 'Herinnering instellen';

  @override
  String get notificationsErrorTitle => 'Kon meldingen niet laden';

  @override
  String get notificationsErrorBody =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get notificationsTryAgainButton => 'Opnieuw proberen';

  @override
  String get communityScreenTitle => 'Community';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 maanden';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 maanden';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 maanden';

  @override
  String get communityCategorySleep => 'Slaap';

  @override
  String get communityLoadError => 'Kon community niet laden';

  @override
  String get communityComposerHint => 'Typ iets...';

  @override
  String get communityPostFailed => 'Kon niet plaatsen — probeer het opnieuw';

  @override
  String get communityHideReplies => 'Antwoorden verbergen';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bekijk $count antwoorden meer',
      one: 'Bekijk 1 antwoord meer',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Ouder';

  @override
  String get communityMenuDelete => 'Bericht verwijderen';

  @override
  String get communityMenuReport => 'Bericht melden';

  @override
  String get communityMenuBlock => 'Deze gebruiker blokkeren';

  @override
  String get communityDeleteConfirmTitle => 'Dit bericht verwijderen?';

  @override
  String get communityReportedToast =>
      'Bedankt voor je melding. We bekijken dit bericht.';

  @override
  String get communityBlockedToast =>
      'Je ziet geen berichten meer van deze gebruiker.';

  @override
  String get communityRulesTitle => 'Communityregels';

  @override
  String get communityRulesBody =>
      'Dit is een vriendelijke, ondersteunende plek voor ouders. Door te posten ga je ermee akkoord geen beledigende, haatdragende, seksuele of intimiderende inhoud of spam te delen. Berichten die deze regels overtreden worden verwijderd, en je kunt iedereen die ze overtreedt melden of blokkeren.';

  @override
  String get communityRulesAgree => 'Ik ga akkoord';

  @override
  String get communityPostRejected =>
      'Je bericht bevat taal die hier niet is toegestaan. Pas het aan en probeer het opnieuw.';

  @override
  String get communityRetryButton => 'Opnieuw proberen';

  @override
  String get communityEmptyState => 'Nog geen berichten. Zeg als eerste hallo!';

  @override
  String get searchScreenHint => 'Zoek tools, tips, schermen…';

  @override
  String get searchEmptyStateTitle => 'Waar ben je naar op zoek?';

  @override
  String get searchEmptyStateSubtitle =>
      'Zoek tools, schermen en handige tips op één plek.';

  @override
  String get searchSuggestionSleep => 'Slaap';

  @override
  String get searchSuggestionFeed => 'Voeding';

  @override
  String get searchSuggestionCry => 'Huilen';

  @override
  String get searchSuggestionVaccine => 'Vaccin';

  @override
  String get searchSuggestionSounds => 'Geluiden';

  @override
  String get searchSuggestionTips => 'Tips';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Geen resultaten voor \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Probeer andere trefwoorden of blader door alle tools.';

  @override
  String get searchBrowseAllToolsButton => 'Blader door alle tools';

  @override
  String get searchItemCryAnalyzerTitle => 'Huilanalyse';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Ontdek wat het huilen van je baby betekent';

  @override
  String get searchItemSleepTrackerTitle => 'Slaaptracker';

  @override
  String get searchItemSleepTrackerSubtitle => 'Log en bewaak elke slaapsessie';

  @override
  String get searchItemSleepAnalysisTitle => 'Slaapanalyse';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Grafieken en inzichten uit je slaapgegevens';

  @override
  String get searchItemSleepPredictionTitle => 'Slaapvoorspelling';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-gestuurde voorspelling van het volgende slaapvenster';

  @override
  String get searchItemFeedTrackerTitle => 'Voedingstracker';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Volg flesvoeding, vaste voeding en water';

  @override
  String get searchItemBreastfeedingTitle => 'Borstvoeding';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Tijd en log borstvoedingssessies';

  @override
  String get searchItemWaterTrackerTitle => 'Watertracker';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Bewaak je dagelijkse waterinname en hydratatie';

  @override
  String get searchItemVaccinationTitle => 'Vaccinatie';

  @override
  String get searchItemVaccinationSubtitle => 'Vaccinatieschema en tracking';

  @override
  String get searchItemDietChartTitle => 'Voedingsschema';

  @override
  String get searchItemDietChartSubtitle =>
      'Leeftijdsgebonden introductie van voedsel';

  @override
  String get searchItemMemoriesTitle => 'Herinneringen';

  @override
  String get searchItemMemoriesSubtitle =>
      'Leg mijlpalen en dierbare momenten vast';

  @override
  String get searchItemSoundsTitle => 'Geluiden';

  @override
  String get searchItemSoundsSubtitle =>
      'Witte ruis en slaapliedjes voor je baby';

  @override
  String get searchItemTipsHelpTitle => 'Tips & Hulp';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Wetenschappelijk onderbouwde ouderschapstips per leeftijd';

  @override
  String get searchItemMythBustersTitle => 'Fabels ontkracht';

  @override
  String get searchItemMythBustersSubtitle =>
      'Ontkracht veelvoorkomende fabels over babyverzorging';

  @override
  String get searchItemHelpfulVideosTitle => 'Handige video\'s';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Samengestelde video\'s over voeding, slaap en meer';

  @override
  String get searchItemReassuranceTitle => 'Geruststelling';

  @override
  String get searchItemReassuranceSubtitle =>
      'Zachte herinneringen voor kersverse ouders';

  @override
  String get searchItemCommunityTitle => 'Community';

  @override
  String get searchItemCommunitySubtitle =>
      'Maak contact en deel ervaringen met andere ouders';

  @override
  String get searchItemRemindersTitle => 'Herinneringen';

  @override
  String get searchItemRemindersSubtitle =>
      'Stel aangepaste waarschuwingen in voor voeding en medicatie';

  @override
  String get searchItemHealthRecordsTitle => 'Gezondheidsdossier';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Versleuteld elektronisch gezondheidsdossier voor je baby';

  @override
  String get searchItemMilestonesTitle => 'Mijlpalen';

  @override
  String get searchItemMilestonesSubtitle =>
      'Vier elke kleine stap (eerste glimlach, zitten, kruipen…)';

  @override
  String get searchItemProfileTitle => 'Profiel';

  @override
  String get searchItemProfileSubtitle =>
      'Bekijk en update je accountinstellingen';

  @override
  String get searchItemNotificationsTitle => 'Meldingen';

  @override
  String get searchItemNotificationsSubtitle =>
      'Bekijk al je recente app-meldingen';

  @override
  String get ehrCategoryAll => 'Alles';

  @override
  String get ehrCategoryDoctorVisit => 'Doktersbezoek';

  @override
  String get ehrCategoryPrescription => 'Recept';

  @override
  String get ehrCategoryAllergy => 'Allergie';

  @override
  String get ehrCategoryLabResults => 'Labresultaten';

  @override
  String get ehrScreenTitle => 'Gezondheidsdossier';

  @override
  String get ehrScreenSubtitle =>
      'Beheer en krijg veilig toegang tot je gezondheidsinformatie';

  @override
  String get ehrAddButton => 'Toevoegen';

  @override
  String get ehrDataProtectedBanner =>
      'Je gegevens zijn beschermd en versleuteld';

  @override
  String get ehrPrivacyFooterTitle => 'Jouw privacy, onze prioriteit';

  @override
  String get ehrPrivacyFooterBody =>
      'We gebruiken industriestandaard versleuteling om je gezondheidsinformatie privé en veilig te houden.';

  @override
  String get ehrDeleteRecordTitle => 'Record verwijderen?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get ehrDeleteButton => 'Verwijderen';

  @override
  String get ehrAttachmentFallback => 'Bijlage';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Geen overeenkomende records';

  @override
  String get ehrNoRecordsYetTitle => 'Nog geen gezondheidsdossiers';

  @override
  String get ehrTryDifferentFilterBody =>
      'Probeer een ander categorie-filter te selecteren.';

  @override
  String get ehrEmptyStateBody =>
      'Voeg doktersbezoeken, recepten, allergieën en labresultaten toe zodat ze bij de hand zijn bij de volgende afspraak.';

  @override
  String get ehrAddFirstRecordButton => 'Voeg je eerste record toe';

  @override
  String get ehrGalleryPermissionError =>
      'Kon galerij niet openen — controleer fototoestemming';

  @override
  String get ehrFileTooLargeError => 'Bestand te groot — max 5 MB';

  @override
  String get ehrPickDocumentError => 'Kon document niet kiezen';

  @override
  String get ehrTitleRequiredError => 'Voeg een titel toe';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Voeg een document of foto toe voor $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nieuw gezondheidsrecord';

  @override
  String get ehrEditRecordTitle => 'Record bewerken';

  @override
  String get ehrTitleFieldLabel => 'Titel';

  @override
  String get ehrTitleFieldHint => 'bijv. Kinderartscontrole';

  @override
  String get ehrCategoryFieldLabel => 'Categorie';

  @override
  String get ehrDateFieldLabel => 'Datum';

  @override
  String get ehrDetailsFieldLabel => 'Details';

  @override
  String get ehrDetailsFieldHint => 'Opmerkingen, dosering, naam arts, enz.';

  @override
  String get ehrAttachmentRequiredLabel => 'Bijlage (verplicht)';

  @override
  String get ehrAttachmentOptionalLabel => 'Bijlage (optioneel)';

  @override
  String get ehrAttachedFileFallback => 'Bijgevoegd bestand';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Document';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Neem een huiltje op en krijg binnen enkele seconden AI-inzichten.';

  @override
  String get cryAnalyzerConsentTitle => 'AI-gestuurde huilanalyse';

  @override
  String get cryAnalyzerConsentBody =>
      'We nemen een kort audiofragment op en sturen dit naar onze beveiligde server, die OpenAI gebruikt om het huilen te analyseren.\n\n• Audio wordt in het geheugen verwerkt en nooit opgeslagen\n• Alleen het resultaat (bijv. \"Hongerig\") wordt bewaard in je geschiedenis\n• Je kunt geschiedenisitems op elk moment verwijderen';

  @override
  String get cryAnalyzerConsentCancelButton => 'Annuleren';

  @override
  String get cryAnalyzerConsentContinueButton => 'Doorgaan';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Voeding gelogd ✓';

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
      'Geef een voeding, borst of fles, zoals je baby gewend is.';

  @override
  String get cryStepsHungry2 =>
      'Let op hongersignalen, zoals zoeken met het mondje of op de handjes zuigen.';

  @override
  String get cryStepsHungry3 =>
      'Laat je baby halverwege en na de voeding een boertje doen.';

  @override
  String get cryStepsSleepy1 =>
      'Dim het licht en houd de kamer rustig en stil.';

  @override
  String get cryStepsSleepy2 =>
      'Houd je baby dicht tegen je aan en wieg zachtjes.';

  @override
  String get cryStepsSleepy3 =>
      'Leg je baby op de rug als die slaperig maar nog wakker is.';

  @override
  String get cryStepsPain1 =>
      'Controleer de luier en verschoon als die nat of vies is.';

  @override
  String get cryStepsPain2 =>
      'Houd je baby rechtop voor een boertje, of wrijf zachtjes over het buikje.';

  @override
  String get cryStepsPain3 =>
      'Zorg dat je baby het niet te warm of te koud heeft en de kleding niet knelt.';

  @override
  String get cryStepsAttention1 => 'Pak je baby op en houd die dicht bij je.';

  @override
  String get cryStepsAttention2 =>
      'Praat of zing zachtjes en kijk je baby liefdevol aan.';

  @override
  String get cryStepsAttention3 =>
      'Is het druk of lawaaiig, ga dan naar een rustigere kamer.';

  @override
  String get cryStepsUncertain1 =>
      'Houd je baby dicht bij je en troost zachtjes.';

  @override
  String get cryStepsUncertain2 =>
      'Controleer de basis: luier, laatste voeding en temperatuur.';

  @override
  String get cryStepsUncertain3 =>
      'Klinkt het huilen ongewoon voor je baby, bel dan je kinderarts.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Microfoontoegang is uitgeschakeld. Schakel deze in de instellingen in om een huiltje op te nemen.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Microfoontoestemming is vereist.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Kon opname niet starten. Probeer het opnieuw.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Dat was te kort. Neem ten minste een paar seconden huilen op.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Ik kon geen huiltje horen — ga dichter bij je baby staan en probeer het opnieuw.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Er ging iets mis bij het analyseren van het huilen. Probeer het opnieuw.';

  @override
  String get cryAnalyzerGenericError =>
      'Er ging iets mis. Probeer het opnieuw.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analyseren…';

  @override
  String get cryAnalyzerTapToRecord => 'Tik om op te nemen';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'We zijn hier om je te helpen je baby beter te begrijpen.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privé';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Je gegevens blijven veilig en beveiligd';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Vertrouwd';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Gebruikt en geliefd door ouders';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analyses over vandaag';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Recente analyses';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% ZEKER';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'BESTE GOK $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BABY LIJKT $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Het huilen was niet duidelijk genoeg om zeker te zijn — beschouw dit als een startpunt en vertrouw op je instinct.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Kan ook zijn: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Als dit huilen aanhoudt of ongebruikelijk aanvoelt voor je baby, vertrouw dan op je instinct en neem contact op met je kinderarts.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Wat nu te doen';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Log de voeding die volgt';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Start slaap in tracker';

  @override
  String get cryAnalyzerFeedbackThanks => 'Bedankt voor de feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Was dit juist?';

  @override
  String get cryAnalyzerListenAgainButton => 'Opnieuw luisteren';

  @override
  String get cryAnalyzerDoneButton => 'Klaar';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Dit is begeleiding, geen medische diagnose. · $count over vandaag';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Dit is begeleiding, geen medische diagnose.';

  @override
  String get cryAnalyzerTryAgainButton => 'Opnieuw proberen';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Instellingen openen';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'zojuist';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m geleden';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}u geleden';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}d geleden';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Laatst gevoed:';

  @override
  String get memoriesScreenTitle => 'Herinneringen';

  @override
  String get memoriesScreenSubtitle => 'Koester elk klein moment ⭐';

  @override
  String get memoriesAddMemoryButton => 'Herinnering toevoegen';

  @override
  String get memoriesDeleteConfirmTitle => 'Herinnering verwijderen?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Verwijder \"$title\"? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get memoriesCancelButton => 'Annuleren';

  @override
  String get memoriesDeleteButton => 'Verwijderen';

  @override
  String get memoriesDeletedToast => 'Herinnering verwijderd';

  @override
  String get memoriesDeleteFailedToast => 'Kon herinnering niet verwijderen';

  @override
  String get memoriesSavedToast => 'Herinnering prachtig opgeslagen!';

  @override
  String get memoriesSaveFailedToast =>
      'Kon niet opslaan — controleer je verbinding en probeer het opnieuw';

  @override
  String get memoriesRetryButton => 'Opnieuw proberen';

  @override
  String get memoriesNoMemoriesYet =>
      'Nog geen herinneringen vastgelegd. Tik hieronder om te beginnen!';

  @override
  String get memoriesGalleryPermissionError =>
      'Kon galerij niet openen — controleer fototoestemming';

  @override
  String get memoriesTakePhoto => 'Foto maken';

  @override
  String get memoriesChooseFromGallery => 'Kiezen uit galerij';

  @override
  String get memoriesCameraError =>
      'De camera kon niet worden geopend. Je kunt een foto uit je galerij kiezen.';

  @override
  String get memoriesTitleRequiredError =>
      'Voeg een titel toe voor deze herinnering';

  @override
  String get memoriesAddNewMemoryTitle => 'Nieuwe herinnering toevoegen';

  @override
  String get memoriesTapToAddPhoto => 'Tik om een foto toe te voegen';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Foto\'s worden veilig opgeslagen bij je account en zijn alleen voor jou zichtbaar. Vermijd foto\'s met gevoelige informatie.';

  @override
  String get memoriesTitleFieldLabel => 'Titel *';

  @override
  String get memoriesTitleFieldHint => 'bijv. Eerste glimlach, eerste stapjes…';

  @override
  String get memoriesNoteFieldLabel => 'Opmerking (optioneel)';

  @override
  String get memoriesNoteFieldHint => 'Beschrijf dit speciale moment…';

  @override
  String get memoriesSaveMemoryButton => 'Herinnering opslaan';

  @override
  String get memoriesEmptyTitle => 'Voeg je eerste herinnering toe';

  @override
  String get memoriesEmptyBody =>
      'Tik op de + knop hierboven om een\nfoto of video toe te voegen.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privé & Veilig';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Alleen jij kunt je herinneringen zien.';

  @override
  String get memoriesFeatureBackupTitle => 'Automatische back-up';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Je herinneringen zijn veilig bij ons.';

  @override
  String get memoriesFeatureTimelineTitle => 'Tijdlijn van momenten';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Zie je baby dag na dag groeien.';

  @override
  String get memoriesSafeFooterTitle => 'Je herinneringen zijn veilig';

  @override
  String get memoriesSafeFooterBody =>
      'We houden je herinneringen privé en veilig.';

  @override
  String get userProfileUpdatedSuccess => 'Profiel succesvol bijgewerkt!';

  @override
  String get userProfileEditTitle => 'Profiel bewerken';

  @override
  String get userProfileTapToChangePhoto => 'Tik om foto te wijzigen';

  @override
  String get userProfileDisplayNameLabel => 'Weergavenaam';

  @override
  String get userProfileYourNameHint => 'Jouw naam';

  @override
  String get userProfileEmailLabel => 'E-mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Wijzigingen opslaan';

  @override
  String get userProfileEmptyNameError => 'Weergavenaam mag niet leeg zijn';

  @override
  String get userProfileSaveFailedError =>
      'Kon profiel niet opslaan. Probeer het opnieuw.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Stel eerst de babygegevens in';

  @override
  String get profilePhotoUpdated => 'Foto bijgewerkt';

  @override
  String get profilePhotoUpdateFailed => 'Kon foto niet bijwerken';

  @override
  String get profileMetricWeight => 'Gewicht';

  @override
  String get profileMetricHeight => 'Lengte';

  @override
  String get profileMetricHeadCircumference => 'Hoofdomtrek';

  @override
  String get profileWeightHint => 'bijv. 5.2';

  @override
  String get profileHeightHint => 'bijv. 62.0';

  @override
  String get profileHeadHint => 'bijv. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Update $metric';
  }

  @override
  String get profileSignOutTitle => 'Uitloggen';

  @override
  String get profileSignOutConfirmBody => 'Weet je het zeker?';

  @override
  String get profileSignOutButton => 'Uitloggen';

  @override
  String get profileWeightLabel => 'GEWICHT';

  @override
  String get profileHeightLabel => 'LENGTE';

  @override
  String get profileHeadCircLabel => 'HOOFDOMTR.';

  @override
  String get profileEditBabyDetails => 'Babygegevens bewerken';

  @override
  String get profileEditBabyDetailsSubtitle => 'Naam, verjaardag, afmetingen';

  @override
  String get profileNotifications => 'Meldingen';

  @override
  String get profileNotificationsSubtitle => 'Waarschuwingen & geluiden';

  @override
  String get profileLanguage => 'Taal';

  @override
  String get profileLanguageSubtitle => 'Nederlands (NL)';

  @override
  String get profileSettings => 'Instellingen';

  @override
  String get profileSettingsSubtitle => 'Algemene voorkeuren';

  @override
  String get addReminderScreenTitle => 'Herinnering toevoegen';

  @override
  String get addReminderScreenSubtitle => 'Wat wil je toevoegen?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicatie';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Stel medicatieherinneringen in';

  @override
  String get addReminderCategoryFeedTitle => 'Voeding';

  @override
  String get addReminderCategoryFeedSubtitle => 'Stel voedingsherinneringen in';

  @override
  String get addReminderCategorySleepTitle => 'Slaap';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Stel slaaptijdherinneringen in';

  @override
  String get addReminderCategoryDoctorTitle => 'Doktersafspraak';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Stel herinneringen voor doktersbezoeken in';

  @override
  String get addReminderCategoryCustomTitle => 'Aangepast';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Maak een aangepaste herinnering';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Aangepaste herinnering';

  @override
  String get addReminderDialogTitle => 'Herinnering toevoegen';

  @override
  String get addReminderScheduleTitleLabel => 'Titel van schema';

  @override
  String get addReminderTitleRequiredError => 'Titel is verplicht';

  @override
  String get addReminderDateLabel => 'Datum';

  @override
  String get addReminderTimeLabel => 'Tijd';

  @override
  String get addReminderCustomNoteLabel => 'Aangepaste opmerking (optioneel)';

  @override
  String get addReminderCustomNoteHint => 'Geef medicatie na het eten';

  @override
  String get addReminderRepeatLabel => 'Herhalen';

  @override
  String get addReminderRepeatScheduleLabel => 'Herhaalschema';

  @override
  String get addReminderRepeatTypeLabel => 'Type herhaling';

  @override
  String get addReminderRepeatNever => 'Nooit';

  @override
  String get addReminderRepeatDaily => 'Dagelijks';

  @override
  String get addReminderRepeatWeekly => 'Wekelijks';

  @override
  String get addReminderRepeatMonthly => 'Maandelijks';

  @override
  String get addReminderSaveButton => 'Herinnering opslaan';

  @override
  String get addReminderPastTimeError =>
      'Die tijd is al voorbij — kies een toekomstige tijd';

  @override
  String get addReminderSavedMessage => 'Herinnering opgeslagen';

  @override
  String get addReminderSaveFailedError =>
      'Kon herinnering niet opslaan — controleer je verbinding en probeer het opnieuw.';

  @override
  String get settingsScreenTitle => 'Instellingen';

  @override
  String get settingsAppBarSubtitle =>
      'Configureer lay-outs, voorkeuren & accounts.';

  @override
  String get settingsSectionAppearance => 'Uiterlijk';

  @override
  String get settingsDarkModeLabel => 'Donkere modus';

  @override
  String get settingsDarkModeSubtitle =>
      'Verminder oogvermoeidheid in omgevingen met weinig licht.';

  @override
  String get settingsDarkModeOnToast => 'Donkere modus aan';

  @override
  String get settingsDarkModeOffToast => 'Donkere modus uit';

  @override
  String get settingsSectionLanguageRegion => 'Taal & Regio';

  @override
  String get settingsAppLanguageLabel => 'App-taal';

  @override
  String get settingsAppLanguageSubtitle =>
      'Wijzig lokalisatie en regionale formaten.';

  @override
  String get settingsSectionPreferences => 'Voorkeuren';

  @override
  String get settingsNotificationsLabel => 'Meldingen';

  @override
  String get settingsNotificationsSubtitle =>
      'Ontvang updates over mijlpalen en configuratie.';

  @override
  String get settingsMetricUnitsLabel => 'Metrische eenheden';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Geef trackingdetails weer in (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Over de app';

  @override
  String get settingsAppVersionLabel => 'App-versie';

  @override
  String get settingsAppVersionSubtitle => 'Huidige build-versie.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Privacybeleid';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hoe we omgaan met de gegevens van je baby.';

  @override
  String get settingsTermsOfUseLabel => 'Gebruiksvoorwaarden';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Overeenkomst voor acceptabel gebruik.';

  @override
  String get settingsSectionDangerZone => 'Gevarenzone';

  @override
  String get settingsLogoutLabel => 'Uitloggen';

  @override
  String get settingsLogoutSubtitle => 'Uitloggen van dit apparaat';

  @override
  String get settingsDeleteAccountLabel => 'Account verwijderen';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Verwijder permanent accountgegevens en bijbehorende logs.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Kon $url niet openen';
  }

  @override
  String get settingsLogoutDialogTitle => 'Uitloggen';

  @override
  String get settingsLogoutDialogBody => 'Weet je zeker dat je wilt uitloggen?';

  @override
  String get settingsLogoutButton => 'Uitloggen';

  @override
  String get settingsCancelButton => 'Annuleren';

  @override
  String get settingsDeleteAccountDialogTitle => 'Account verwijderen';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Dit verwijdert permanent je account en al je gegevens. Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get settingsDeleteButton => 'Verwijderen';

  @override
  String get settingsDeleteAccountFailedError =>
      'Kon account niet verwijderen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Bevestig je wachtwoord';

  @override
  String get settingsWrongPasswordError =>
      'Dat wachtwoord was onjuist. Probeer het opnieuw.';

  @override
  String get settingsConfirmPasswordBody =>
      'Voer je accountwachtwoord in om je account permanent te verwijderen.';

  @override
  String get settingsPasswordFieldHint => 'Wachtwoord';

  @override
  String get settingsOptionsLabel => 'Opties';

  @override
  String get logsScreenTitle => 'Logboeken';

  @override
  String get logsScreenSubtitle => 'Alle dagelijkse logs van je baby';

  @override
  String get logsCalendarTab => 'Kalender';

  @override
  String get logsWeeklyTab => 'Wekelijks';

  @override
  String get logsSummaryFeeding => 'Voeding';

  @override
  String get logsSummaryMore => 'Meer';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dag';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}u ${minutes}m/dag';
  }

  @override
  String get logsDailyLogsHeading => 'Dagelijkse logs';

  @override
  String get logsSevenDaysLabel => '7 dagen';

  @override
  String get logsTodayBadge => 'Vandaag';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Luier verschonen';

  @override
  String get logsKindFeedingBottle => 'Voeding (Fles)';

  @override
  String get logsKindSolidFood => 'Vaste voeding';

  @override
  String get logsKindBreastfeedingLeft => 'Borstvoeding (L)';

  @override
  String get logsKindBreastfeedingRight => 'Borstvoeding (R)';

  @override
  String get logsEditFailedError =>
      'Kon de invoer niet bijwerken. Probeer het opnieuw.';

  @override
  String get logsEditSavedMessage => 'Tijd bijgewerkt';

  @override
  String get logsDeleteConfirmTitle => 'Deze invoer verwijderen?';

  @override
  String get logsDeleteConfirmBody =>
      'Dit logboek wordt permanent verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get logsDeleteConfirmAction => 'Verwijderen';

  @override
  String get logsDeleteFailedError =>
      'Kon de invoer niet verwijderen. Probeer het opnieuw.';

  @override
  String get logsKindGrowth => 'Groei';

  @override
  String get logsKindGeneric => 'Log';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}u ${minutes}m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get logsAddNewLogButton => 'Nieuwe log toevoegen';

  @override
  String get logsEmptyStateForDay => 'Nog geen logs voor deze dag';

  @override
  String get sleepTrackerTitle => 'Slaaptracker';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Log en bewaak elk\nslaapvenster van de baby.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Gestart om $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Opslaan...';

  @override
  String get sleepTrackerStopTracking => 'Tracking stoppen';

  @override
  String get sleepTrackerStartLogging => 'Slaaplogboek starten';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Slaap gelogd: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Kon slaap niet opslaan — controleer je verbinding en probeer het opnieuw.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Totaal gevolgde slaap vandaag';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Logs';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Slaapgeschiedenis van vandaag';

  @override
  String get sleepTrackerNoEntriesToday =>
      'Geen slaapgegevens opgenomen vandaag';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Fout bij laden gegevenssynchronisatie';

  @override
  String get sleepAnalysisTitle => 'Slaapanalyse';

  @override
  String get sleepAnalysisSubtitle => 'Volg de slaappatronen van je baby';

  @override
  String get sleepAnalysisEmptyTitle => 'Nog geen slaapgegevens';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Log een dutje om je patronen te zien';

  @override
  String get sleepAnalysisPerDayTitle => 'Slaap per dag';

  @override
  String get sleepAnalysisLast7Days => 'Laatste 7 dagen';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Dagelijkse uitsplitsing';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Volg je slaappatronen';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Gem/Dag';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Totaal dutjes';

  @override
  String get sleepAnalysisLongestLabel => 'Langste';

  @override
  String get sleepAnalysisTodayLabel => 'Vandaag';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dutjes',
      one: '1 dutje',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Geen herinneringen gesynchroniseerd';

  @override
  String get remindersSyncErrorBody =>
      'Je kunt nog steeds herinneringen toevoegen — tik op + om er een te maken.';

  @override
  String get remindersRetryButton => 'Opnieuw proberen';

  @override
  String get remindersAddReminderButton => 'Herinnering toevoegen';

  @override
  String get remindersNextReminderLabel => 'Volgende herinnering';

  @override
  String get remindersCouldNotMarkDone => 'Kon niet als voltooid markeren';

  @override
  String get remindersDoneButton => 'Klaar';

  @override
  String get remindersTodaySectionTitle => 'Vandaag';

  @override
  String get remindersEmptyStateTitle => 'Nog geen herinneringen';

  @override
  String get remindersEmptyStateBody =>
      'Voeg voeding, slaap, medicatie & doktersbezoeken toe';

  @override
  String get remindersAddFirstReminderButton =>
      'Voeg je eerste herinnering toe';

  @override
  String get remindersCouldNotUpdate => 'Kon herinnering niet bijwerken';

  @override
  String get remindersUpcomingScheduleHeading => 'Aankomend schema';

  @override
  String get remindersCompletedTasksHeading => 'Voltooide taken';

  @override
  String get remindersDeleteDialogTitle => 'Herinnering verwijderen?';

  @override
  String get remindersDeleteButton => 'Verwijderen';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Vandaag • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Morgen • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Voedingsschema';

  @override
  String get dietChartAppBarSubtitle => 'Gezonde maaltijden voor elke fase';

  @override
  String get dietChartStage0To4Label => '0–4 maanden';

  @override
  String get dietChartStage0To4Title => 'Alleen melk';

  @override
  String get dietChartStage0To4Feed1 => 'Borstvoeding op verzoek';

  @override
  String get dietChartStage0To4Feed2 => 'Flesvoeding op verzoek';

  @override
  String get dietChartStage0To4Feed3 => 'Voed 8 tot 12 keer per 24 uur';

  @override
  String get dietChartStage0To4Tip =>
      'Pasgeborenen hebben kleine maagjes. Frequente voedingen helpen hen groeien en tevreden te blijven.';

  @override
  String get dietChartStage4To6Label => '4–6 maanden';

  @override
  String get dietChartStage4To6Title =>
      'Let op tekenen van\nrijpheid voor vaste voeding';

  @override
  String get dietChartStage4To6Feed1 =>
      'Borstvoeding of flesvoeding blijft de hoofdvoeding';

  @override
  String get dietChartStage4To6Feed2 =>
      'Je kunt beginnen met het introduceren van enkelvoudige voedingsmiddelen';

  @override
  String get dietChartStage4To6Feed3 =>
      'Bied kleine hoeveelheden aan, 1 tot 2 keer per dag';

  @override
  String get dietChartStage4To6AvoidCereals => 'Granen voor rijpheid';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Koemelk';

  @override
  String get dietChartStage4To6Tip =>
      'Let op tekenen: goede hoofdcontrole, zit met steun, toont interesse in eten.';

  @override
  String get dietChartStage6To8Label => '6–8 maanden';

  @override
  String get dietChartStage6To8Title => 'Start eerste hapjes';

  @override
  String get dietChartStage6To8Feed1 => 'Geprakte groenten en fruit';

  @override
  String get dietChartStage6To8Feed2 =>
      'IJzerrijke voeding zoals linzen of granen';

  @override
  String get dietChartStage6To8Feed3 =>
      'Ga door met borstvoeding of flesvoeding';

  @override
  String get dietChartStage6To8Tip =>
      'Introduceer één voedingsmiddel tegelijk en wacht 3 dagen voordat je iets anders probeert.';

  @override
  String get dietChartStage8To12Label => '8–12 maanden';

  @override
  String get dietChartStage8To12Title => 'Vingerfood';

  @override
  String get dietChartStage8To12Feed1 => 'Zacht vingerfood';

  @override
  String get dietChartStage8To12Feed2 => 'Eieren, yoghurt, paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Gezinsmaaltijden zonder kruiden';

  @override
  String get dietChartStage8To12Tip =>
      'Moedig zelf eten aan om motorische vaardigheden te verbeteren.';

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
  String get dietChartAvoidJuice => 'Sap';

  @override
  String get dietChartAvoidSolids => 'Vaste voeding';

  @override
  String get dietChartAvoidHoney => 'Honing';

  @override
  String get dietChartAvoidSalt => 'Zout';

  @override
  String get dietChartAvoidSugar => 'Suiker';

  @override
  String get dietChartAvoidWholeNuts => 'Hele noten';

  @override
  String get dietChartAvoidPopcorn => 'Popcorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Hele druiven';

  @override
  String get dietChartAvoidHardFoods => 'Harde voeding';

  @override
  String get dietChartMealPlannerTitle => 'Maaltijdplanner';

  @override
  String get dietChartMealPlannerSubtitle => 'Plan maaltijden & voeding';

  @override
  String get dietChartToggleDaily => 'Dagelijks';

  @override
  String get dietChartToggleWeekly => 'Wekelijks';

  @override
  String get dietChartColumnTime => 'Tijd';

  @override
  String get dietChartColumnMeal => 'Maaltijd';

  @override
  String get dietChartColumnFood => 'Voeding';

  @override
  String get dietChartColumnQuantity => 'Hoeveelheid';

  @override
  String get dietChartColumnAction => 'Actie';

  @override
  String get dietChartAddMealButton => 'Maaltijd toevoegen';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Ontbijt';

  @override
  String get dietChartMealSnack => 'Tussendoortje';

  @override
  String get dietChartMealLunch => 'Lunch';

  @override
  String get dietChartMealDinner => 'Diner';

  @override
  String get dietChartFoodBananaPuree => 'Banaanpuree';

  @override
  String get dietChartFoodApplePuree => 'Appelpuree';

  @override
  String get dietChartFoodRiceCereal => 'Rijstebloem';

  @override
  String get dietChartFoodPearPuree => 'Peerpuree';

  @override
  String get dietChartFoodMashedVegetables => 'Geprakte groenten';

  @override
  String get dietChartQty2Tbsp => '2 el';

  @override
  String get dietChartQty3Tbsp => '3 el';

  @override
  String get dietChartAddMealTitle => 'Maaltijd toevoegen';

  @override
  String get dietChartEditMealTitle => 'Maaltijd bewerken';

  @override
  String get dietChartTimeFieldLabel => 'Tijd (bijv. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Maaltijd (bijv. Tussendoortje)';

  @override
  String get dietChartFoodFieldLabel => 'Voeding';

  @override
  String get dietChartQuantityFieldLabel => 'Hoeveelheid';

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
      'De gekleurde band toont het 15e tot 85e percentiel van de WHO-groeistandaarden voor kinderen (2006) — de meeste baby’s vallen daarbinnen. Dit is een hulpmiddel om bij te houden, geen diagnose — je kinderarts is de beste gids voor de groei van je baby.';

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
  String get dietChartDefaultMealName => 'Maaltijd';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Verwijderd $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Ongedaan maken';

  @override
  String get dietChartNowBadge => 'NU';

  @override
  String get dietChartWhatToFeedLabel => 'Wat te voeden';

  @override
  String get dietChartAvoidLabel => 'Vermijden';

  @override
  String get dietChartUniqueBabyTitle => 'Elke baby is uniek';

  @override
  String get dietChartUniqueBabyBody =>
      'Volg de signalen van je baby en raadpleeg je kinderarts.';

  @override
  String get soundsAppBarTitle => 'Geluiden & Slaapliedjes';

  @override
  String get soundsAppBarSubtitle => 'Kalmeer je baby. Zachtjes.';

  @override
  String get soundsTabAllSounds => 'Alle geluiden';

  @override
  String get soundsTabFavorites => 'Favorieten';

  @override
  String get soundsNoFavoritesYet => 'Nog geen favorieten toegevoegd.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Kon $name niet afspelen';
  }

  @override
  String get soundsAmbientAudioLabel => 'Omgevingsgeluid';

  @override
  String get soundsSleepTimerLabel => 'Slaaptimer';

  @override
  String get soundsSleepChipOff => 'Uit';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Stoppen';

  @override
  String get soundNameAbcdSong => 'ABC-liedje';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms Slaapliedje';

  @override
  String get soundNameCalmingRain => 'Rustgevende regen';

  @override
  String get soundNameHeadShoulders => 'Hoofd, schouders, knie en teen';

  @override
  String get soundNameHeartbeat => 'Hartslag';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Neuriën';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I\'m a Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy and You Know It';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'Lage roze ruis';

  @override
  String get soundNameLullaby => 'Slaapliedje';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had a Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald Had a Farm';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One, Two, Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Vredige ontspannende regen';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row, Row, Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Zachte bruine ruis';

  @override
  String get soundNameSoftLullabySpanish => 'Zacht slaapliedje (Spaans)';

  @override
  String get soundNameSoothingOceanWaves => 'Rustgevende oceaangolven';

  @override
  String get soundNameTheForestIsDreaming => 'Het bos droomt';

  @override
  String get soundNameTwinkleTwinkle => 'Twinkle Twinkle Little Star';

  @override
  String get soundNameWheelsOnTheBus => 'The Wheels on the Bus';

  @override
  String get soundNameWhiteNoise => 'Witte ruis';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Te kort om te loggen — slaap verwijderd';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Slaap gelogd · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'gestart om $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'venster voorbij — bied nu slaap aan';

  @override
  String get sleepPredictionSleepingNowLabel => 'SLAAPT NU';

  @override
  String get sleepPredictionBedtimeLabel => 'BEDTIJD';

  @override
  String get sleepPredictionNextNapLabel => 'VOLGENDE DUTJE';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'over $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Beste venster: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Slaapschema';

  @override
  String get sleepPredictionLearningEllipsis => 'Leren…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence betrouwbaarheid';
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
      'Dit is een richtlijn, geen medisch advies. Elke baby is anders — volg de signalen van je baby en bespreek zorgen over slaap met je kinderarts.';

  @override
  String get sleepConfidenceHighBadge => 'Hoge betrouwbaarheid';

  @override
  String get sleepConfidenceMediumBadge => 'Gemiddelde betrouwbaarheid';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Volgend slaapmoment: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Bedtijd: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Slaapje komt eraan 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Bedtijd komt eraan 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Het slaapmoment van je baby begint rond $time — begin met tot rust komen.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Slaapt ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min wakkertijd (gepersonaliseerd)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min wakkertijd';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Laatste keer wakker';

  @override
  String get sleepPredictionCompletedLabel => 'Voltooid';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Bedtijd';

  @override
  String get sleepPredictionNextNapTileTitle => 'Volgende dutje';

  @override
  String get sleepPredictionNowLabel => 'Nu';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Over $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Volgend dutje';

  @override
  String get sleepPredictionEstimatedLabel => 'Geschat';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Gebaseerd op leeftijdsnormen — log dutjes voor 3–5 dagen en deze voorspelling wordt gepersonaliseerd voor je baby.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Beschouw dit als een weersverwachting — let ook op slaapsignalen: in de ogen wrijven, gapen, afwezig staren.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Wakkertijd';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Slaapt — wakkertimer gepauzeerd';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min van $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Baby slaapt — tik op Stop hieronder wanneer ze wakker worden';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Log een slaap om wakkertijd te gaan volgen';

  @override
  String get sleepPredictionStatusOvertired =>
      'Voorbij het venster — baby kan oververmoeid zijn';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Baby kan binnenkort slaperig worden';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Baby zou comfortabel wakker moeten zijn';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Tijdlijn van vandaag';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Nog geen slaap gelogd vandaag — start een dutje om je tijdlijn op te bouwen.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Dutje $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Wakker';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Volgende dutje (voorspeld)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Let op gapen, in de ogen wrijven en onrust — het echte signaal is de baby, niet de klok.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Log meer dutjes om de nauwkeurigheid te verbeteren';

  @override
  String get sleepPredictionLogASleepButton => 'Slaap loggen';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Slaapt ${minutes}m — tik om te stoppen & loggen';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Start slaap nu';

  @override
  String get sleepPredictionSomethingWentWrong => 'Er ging iets mis';

  @override
  String get bfScreenTitle => 'Borstvoeding';

  @override
  String get bfSessionInProgress => 'Sessie bezig...';

  @override
  String get bfTrackNursingSessions => 'Volg borstvoedingssessies.';

  @override
  String get bfLogAndStopButton => 'Loggen & Stoppen';

  @override
  String get bfStartSessionButton => 'Sessie starten';

  @override
  String get bfSelectSideLabel => 'Selecteer kant';

  @override
  String get bfSideLeft => 'Links';

  @override
  String get bfSideRight => 'Rechts';

  @override
  String get bfSideBoth => 'Beide';

  @override
  String get bfAddNotesHint => 'Opmerkingen toevoegen...';

  @override
  String get bfTodaysSessionsHeading => 'Sessies van vandaag';

  @override
  String bfSideLabel(String side) {
    return '$side kant';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Fout bij laden';

  @override
  String get bfSaveError =>
      'Kon niet opslaan — controleer je verbinding en probeer het opnieuw.';

  @override
  String get mythBustersTitle => 'Fabels ontkracht';

  @override
  String get mythBustersSubtitle =>
      'Tik op een fabel om de waarheid te onthullen.';

  @override
  String get mythBustersMythBadge => 'FABEL';

  @override
  String get mythBustersFactBadge => 'FEIT';

  @override
  String get mythCategoryFeeding => 'Voeding';

  @override
  String get mythCategoryCrying => 'Huilen';

  @override
  String get mythCategorySleep => 'Slaap';

  @override
  String get mythCategoryHealth => 'Gezondheid';

  @override
  String get mythCategoryDevelopment => 'Ontwikkeling';

  @override
  String get mythBuster1Myth =>
      'Baby\'s moeten honing krijgen om koliek te verzachten of voor de smaak.';

  @override
  String get mythBuster1Fact =>
      'Honing mag NOOIT worden gegeven aan baby\'s jonger dan 12 maanden. Het kan Clostridium botulinum-sporen bevatten die infantiel botulisme veroorzaken — een levensbedreigende verlammende ziekte. De darmen van een baby kunnen sporenkieming niet voorkomen zoals die van een volwassene.';

  @override
  String get mythBuster2Myth =>
      'Water geven helpt de baby gehydrateerd te houden, vooral bij warm weer.';

  @override
  String get mythBuster2Fact =>
      'Baby\'s onder de 6 maanden halen alle benodigde vocht uit borst- of flesvoeding, wat voor 87–88% uit water bestaat. Extra water verdunt natrium in het bloed (hyponatriëmie) en kan toevallen veroorzaken. Het vermindert ook de melkinname en melkproductie.';

  @override
  String get mythBuster3Myth =>
      'Flesgevoede baby\'s slapen langer en beter dan baby\'s die borstvoeding krijgen.';

  @override
  String get mythBuster3Fact =>
      'Onderzoeken tonen aan dat flesgevoede baby\'s in het begin misschien iets langer doorslapen, maar dit leidt niet tot over het algemeen betere slaap. Borstgevoede baby\'s worden vaker wakker omdat moedermelk sneller verteert — dit is biologisch normaal en beschermend.';

  @override
  String get mythBuster4Myth =>
      'Je baby vanaf de geboorte laten huilen leert onafhankelijkheid.';

  @override
  String get mythBuster4Fact =>
      'Pasgeborenen zijn neurologisch niet in staat om zichzelf te kalmeren voor 4–6 maanden. Direct reageren op het huilen van een baby bouwt veilige hechting en emotieregulatie op. Onderzoek toont aan dat responsief ouderschap in de babytijd NIET leidt tot afhankelijke kinderen.';

  @override
  String get mythBuster5Myth =>
      'Als je baby huilt, moet hij wel honger hebben.';

  @override
  String get mythBuster5Fact =>
      'Honger is slechts één reden waarom baby\'s huilen. Andere redenen zijn oververmoeidheid, overstimulatie, vastzittende luchtjes, te warm of koud, een natte luier, behoefte aan contact of pijn. Het gebruik van een checklist voordat je elke keer voeding aanbiedt, voorkomt overvoeding.';

  @override
  String get mythBuster6Myth =>
      'Baby\'s moeten met 3 maanden de hele nacht doorslapen.';

  @override
  String get mythBuster6Fact =>
      'Nachtelijk wakker worden is biologisch normaal voor zuigelingen gedurende het hele eerste levensjaar en daarna. Vaak wakker worden ondersteunt borstvoeding, stelt ouders in staat om bij de baby te kijken, en kan zelfs beschermend werken tegen wiegendood. \"Doorslapen\" is cultureel bepaald, geen ontwikkelingsmijlpaal.';

  @override
  String get mythBuster7Myth =>
      'Een warm bad voor het slapengaan zorgt er altijd voor dat je baby slaapt.';

  @override
  String get mythBuster7Fact =>
      'Een bad triggert een stijging en vervolgens een snelle daling van de lichaamstemperatuur. Dit bevordert slaap bij sommige baby\'s, maar kan anderen juist stimuleren. Observeer je baby — als badderen hem energie geeft, verplaats de badtijd dan naar de ochtend.';

  @override
  String get mythBuster8Myth =>
      'Doorkomende tandjes veroorzaken hoge koorts en diarree.';

  @override
  String get mythBuster8Fact =>
      'Tandjes krijgen kan milde kwijlvloed, pijnlijk tandvlees en een lichte temperatuurstijging (onder 38°C) veroorzaken. Een koorts boven 38°C en diarree worden niet veroorzaakt door tandjes krijgen — deze duiden op een infectie en vereisen een medische beoordeling. Alles aan \"doorkomende tandjes\" toeschrijven kan diagnoses vertragen.';

  @override
  String get mythBuster9Myth =>
      'Kajal (kohl) in of rond de ogen van een baby doen is traditioneel en veilig.';

  @override
  String get mythBuster9Fact =>
      'Commerciële kajal/surma bevat lood, wat direct wordt opgenomen via het oogslijmvlies en de huid. Loodblootstelling veroorzaakt onomkeerbare neurologische schade en ontwikkelingsachterstand. Geen enkele hoeveelheid lood is veilig voor een zuigeling. Deze praktijk brengt ernstige gezondheidsrisico\'s met zich mee.';

  @override
  String get mythBuster10Myth =>
      'Babywalkers helpen baby\'s sneller leren lopen.';

  @override
  String get mythBuster10Fact =>
      'Meerdere studies tonen aan dat loopstoeltjes het lopen juist met 3–4 weken VERTRAGEN. Ze laten baby\'s bewegen zonder de rompen- en beenspieren te ontwikkelen die nodig zijn voor zelfstandig lopen. Ook zijn ze de grootste oorzaak van verwondingen door trappen en zijn ze in Canada verboden. Kies liever voor een stilstaande activiteitentafel.';

  @override
  String get mythBuster11Myth =>
      'Een baby blootstellen aan twee talen verwart hen en vertraagt de spraak.';

  @override
  String get mythBuster11Fact =>
      'Onderzoek toont consistent aan dat tweetaligheid geen taalachterstand veroorzaakt. Tweetalige baby\'s kunnen talen kort mengen (code-switching), wat een teken is van competentie, niet verwarring. Ze ontwikkelen dezelfde totale woordenschat over beide talen als eentalige leeftijdsgenoten.';

  @override
  String get mythBuster12Myth =>
      'Een baby masseren met olie rekt de ledematen en maakt ze sterker.';

  @override
  String get mythBuster12Fact =>
      'Zachte babymassage met kokos- of sesamolie is bevorderlijk voor de hechting, huidhydratatie en gewichtstoename bij prematuren. Het krachtig strekken of buigen van ledematen — soms malish genoemd — kan echter botbreuken, gewrichtsletsel en pijn veroorzaken. Een massage moet altijd zacht zijn en de signalen van de baby volgen.';

  @override
  String get mythBuster13Myth =>
      'Colostrum (de eerste dikke gele melk) is vies en moet worden weggegooid.';

  @override
  String get mythBuster13Fact =>
      'Colostrum is de meest waardevolle voeding in het leven van een baby — vaak \"vloeibaar goud\" genoemd. Het zit vol antilichamen, proteïne en witte bloedcellen die de darmen van de pasgeborene bekleden en beschermen tegen infecties. Het weggooien ontneemt de baby zijn eerste immunisatie. Geef indien mogelijk colostrum binnen het eerste uur na de geboorte.';

  @override
  String get mythBuster14Myth =>
      'Suikerwater, honingwater of janam ghutti geven aan een pasgeborene is een gezonde traditie.';

  @override
  String get mythBuster14Fact =>
      'Pre-lacteale voeding (alles voor moedermelk) verhoogt het risico op infecties, verstoort de borstvoeding en kan gevaarlijke bloedsuikerschommelingen veroorzaken. De WHO raadt absoluut niets anders dan moedermelk (of voorgeschreven kunstvoeding) aan voor de eerste 6 maanden. Honing brengt bovendien een risico op botulisme met zich mee onder de 12 maanden.';

  @override
  String get mythBuster15Myth =>
      'Vroeg beginnen met vaste voeding helpt de baby de nacht door te slapen.';

  @override
  String get mythBuster15Fact =>
      'Gecontroleerde studies tonen aan dat het toevoegen van granen of vast voedsel vóór de 6 maanden de nachtrust NIET verbetert — \'s nachts wakker worden wordt gedreven door ontwikkeling, niet door honger alleen. Vroeg vast voedsel verhoogt wel het risico op buikklachten, allergieën en een verminderde melkinname. Begin met vast voedsel rond de 6 maanden wanneer de baby er klaar voor is.';

  @override
  String get mythBuster16Myth =>
      'Het hoofd van een baby scheren zorgt ervoor dat het haar dikker en sterker teruggroeit.';

  @override
  String get mythBuster16Fact =>
      'De haardikte wordt bepaald door genetica en haarzakjes onder de huid — scheren kan dit niet veranderen. Babyhaar valt van nature uit en wordt in het eerste jaar sowieso vervangen. De mundan-ceremonie is een betekenisvolle culturele traditie, maar heeft geen invloed op de toekomstige haarkwaliteit, dus er is geen medische reden om dit te doen.';

  @override
  String get mythBuster17Myth =>
      'Een baby met koorts moet warm worden ingepakt om het \"eruit te zweten\".';

  @override
  String get mythBuster17Fact =>
      'Het inpakken van een baby met koorts houdt warmte vast en stuwt de temperatuur verder omhoog — gevaarlijk bij zuigelingen. Kleed een baby met koorts in lichte kleding, houd de kamer comfortabel, bied extra voeding aan en gebruik door een arts goedgekeurde paracetamol. Elke koorts ≥38°C bij baby\'s jonger dan 3 maanden vereist onmiddellijk medisch advies.';

  @override
  String get mythBuster18Myth =>
      'Talkpoeder houdt de baby droog en voorkomt uitslag.';

  @override
  String get mythBuster18Fact =>
      'Ingeademde talkdeeltjes kunnen de longen van baby\'s ernstig beschadigen, en poeder doet weinig om luieruitslag te voorkomen. Kinderartsen adviseren het gebruik van losse poeders nu volledig af. Voor het voorkomen van uitslag gebruik je snelle verschoningen, zacht droogdeppen, en een zinkoxide-barrièrecrème.';

  @override
  String get mythBuster19Myth =>
      'Je baby te veel vasthouden zal hem verwennen.';

  @override
  String get mythBuster19Fact =>
      'Je kunt een baby niet verwennen met contact. Responsief vasthouden in de eerste maanden verlaagt stresshormonen, ondersteunt hersenontwikkeling, verbetert voeding en bouwt een veilige hechting op. Baby\'s die betrouwbaar worden vastgehouden en getroost, worden uiteindelijk juist MEER onafhankelijke peuters, niet minder.';

  @override
  String get mythBuster20Myth =>
      'Je baby laten staan of laten springen op schoot veroorzaakt kromme benen.';

  @override
  String get mythBuster20Fact =>
      'Een lichte buiging van de benen is normaal bij alle baby\'s en trekt op natuurlijke wijze recht rond het 2e tot 3e jaar. Ondersteund staan en veren buigt geen botten — het versterkt de beenspieren en is een gezond onderdeel van de motorische ontwikkeling. Aanhoudende of erger wordende O-benen na het 2e jaar, verdienen wel een controle door de arts.';

  @override
  String get historyScreenTitle => 'Geschiedenis';

  @override
  String get historyScreenSubtitle => 'Al je gevolgde activiteiten';

  @override
  String get historyDateToday => 'Vandaag';

  @override
  String get historyDateYesterday => 'Gisteren';

  @override
  String get historyNoEntriesYet => 'Nog geen invoer';

  @override
  String get historyStartTrackingPrompt =>
      'Begin met volgen om hier activiteit te zien';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Kon geschiedenis niet laden';

  @override
  String get historyRetryButton => 'Opnieuw proberen';

  @override
  String get historyTypeFeed => 'Voeding';

  @override
  String get historyTypeBreastfeed => 'Borstvoeding';

  @override
  String get historyTypeBreastLeft => 'Borst (L)';

  @override
  String get historyTypeBreastRight => 'Borst (R)';

  @override
  String get historyTypeBottle => 'Fles';

  @override
  String get historyTypeSolidFood => 'Vaste voeding';

  @override
  String get historyTypePump => 'Kolven';

  @override
  String get historyTypeDiaper => 'Luier';

  @override
  String get historyTypeSleep => 'Slaap';

  @override
  String get historyTypeWater => 'Water';

  @override
  String get historyTypeTemperature => 'Temperatuur';

  @override
  String get historyTypeGrowth => 'Groei';

  @override
  String get historyTypeActivity => 'Activiteit';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml fles';
  }

  @override
  String get historyDefaultSolidFood => 'Vaste voeding';

  @override
  String get historyLeftSide => 'Linkerkant';

  @override
  String get historyRightSide => 'Rechterkant';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml gekolfd';
  }

  @override
  String get historyPumped => 'Gekolfd';

  @override
  String historySideLabel(String side) {
    return 'Kant $side';
  }

  @override
  String get historySleepSession => 'Slaapsessie';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}u ${minutes}m';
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
    return '$celsius°C — Koorts';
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
  String get helpTipsAppBarTitle => 'Hulp & Tips';

  @override
  String get helpTipsAppBarSubtitle =>
      'Zachte begeleiding voor de\neerste 12 maanden.';

  @override
  String get helpTipsSearchHint => 'Zoek tips...';

  @override
  String get helpTipsCategoryAll => 'Alles';

  @override
  String get helpTipsCategoryFeeding => 'Voeding';

  @override
  String get helpTipsCategorySleep => 'Slaap';

  @override
  String get helpTipsCategoryCrying => 'Huilen';

  @override
  String get helpTipsCategoryGrowth => 'Groei';

  @override
  String get helpTipsCategoryCare => 'Verzorging';

  @override
  String get helpTipsMostPopularSectionTitle => 'Meest populair';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Slaapbenodigdheden';

  @override
  String get helpTipsViewAllLink => 'Bekijk alles ›';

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
      'Alleen algemene begeleiding — volg altijd het advies van je kinderarts.';

  @override
  String get helpTipsCard1Title => 'Voedingstijd & Wat te voeden';

  @override
  String get helpTipsCard1Subtitle =>
      'Mijlpaal-gebaseerde voeding van 0 tot 12 maanden.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 maanden: alleen borstvoeding of flesvoeding — geen water, sap of vaste voeding nodig.';

  @override
  String get helpTipsCard1Point2 =>
      'Pasgeborenen voeden 8–12 keer per dag; voed op verzoek, niet volgens de klok.';

  @override
  String get helpTipsCard1Point3 =>
      'Rond 6 maanden: start met vaste voeding wanneer de baby met steun zit en interesse toont in eten.';

  @override
  String get helpTipsCard1Point4 =>
      'Eerste hapjes: ijzerrijke puree zoals verrijkte granen, linzen, geprakte groenten.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 maanden: 2–3 kleine vaste maaltijden per dag naast melkvoedingen.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 maanden: zacht vingerfood; laat de baby zelf eten om vaardigheden op te bouwen.';

  @override
  String get helpTipsCard1Point7 =>
      'Vermijd honing voor de leeftijd van 1 jaar en toegevoegd zout of suiker in babyvoeding.';

  @override
  String get helpTipsCard2Title => 'Allergieën & Allergeen voedsel';

  @override
  String get helpTipsCard2Subtitle =>
      'Veilig introduceren van pinda, ei, zuivel.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduceer allergenen (pinda, ei, zuivel, tarwe, vis) één voor één vanaf ~6 maanden.';

  @override
  String get helpTipsCard2Point2 =>
      'Vroege introductie is beschermend — uitstellen voorkomt GEEN allergie.';

  @override
  String get helpTipsCard2Point3 =>
      'Bied \'s ochtends een kleine hoeveelheid aan zodat je overdag op reacties kunt letten.';

  @override
  String get helpTipsCard2Point4 =>
      'Wacht 2–3 dagen voordat je een ander nieuw allergeen toevoegt.';

  @override
  String get helpTipsCard2Point5 =>
      'Milde reactietekenen: uitslag rond de mond, netelroos, braken — bel je arts.';

  @override
  String get helpTipsCard2Point6 =>
      'Ademhalingsmoeilijkheden, zwelling van gezicht/tong of slapheid = noodgeval, zoek onmiddellijk hulp.';

  @override
  String get helpTipsCard2Point7 =>
      'Blijf getolereerde allergenen regelmatig aanbieden om tolerantie te behouden.';

  @override
  String get helpTipsCard3Title => 'Hulp bij borstvoeding';

  @override
  String get helpTipsCard3Subtitle => 'Aanhappen, aanbod, kolven, spenen.';

  @override
  String get helpTipsCard3Point1 =>
      'Een goed aanhappen: mond van de baby wijd open, kin raakt de borst, meer tepelhof zichtbaar boven de bovenlip.';

  @override
  String get helpTipsCard3Point2 =>
      'Voeden mag niet pijnlijk zijn — aanhoudende pijn betekent meestal een ondiepe aanhap.';

  @override
  String get helpTipsCard3Point3 =>
      'Aanbod werkt op verzoek: hoe meer de baby drinkt (of jij kolft), hoe meer melk je maakt.';

  @override
  String get helpTipsCard3Point4 =>
      'Verwacht cluster-voeden in de avonden en tijdens groeispurtjes — het is normaal, geen laag aanbod.';

  @override
  String get helpTipsCard3Point5 =>
      'Voldoende natte luiers (6+ per dag na dag 5) is het beste teken dat de baby genoeg krijgt.';

  @override
  String get helpTipsCard3Point6 =>
      'Bewaar gekolfde melk: ~4 uur kamertemperatuur, 4 dagen koelkast, 6 maanden vriezer.';

  @override
  String get helpTipsCard3Point7 =>
      'Speen geleidelijk — laat elke paar dagen één voeding vallen om stuwing te voorkomen.';

  @override
  String get helpTipsCard4Title => 'Flesvoeding';

  @override
  String get helpTipsCard4Subtitle =>
      'Kiezen, mengen, bewaren, rustig flesvoeden.';

  @override
  String get helpTipsCard4Point1 =>
      'Elke ijzerverrijkte flesvoeding die bij je baby past is prima — duur ≠ beter.';

  @override
  String get helpTipsCard4Point2 =>
      'Volg altijd de exacte water-poederverhouding op het blik; nooit verdunnen of concentreren.';

  @override
  String get helpTipsCard4Point3 =>
      'Gebruik veilig water; kook voor jonge baby\'s water en laat afkoelen waar aanbevolen.';

  @override
  String get helpTipsCard4Point4 =>
      'Gooi flesvoeding weg die langer dan 1 uur op kamertemperatuur heeft gestaan na aanvang van de voeding.';

  @override
  String get helpTipsCard4Point5 =>
      'Bereide flessen blijven tot 24 uur goed in de koelkast — nooit twee keer opwarmen.';

  @override
  String get helpTipsCard4Point6 =>
      'Probeer rustig flesvoeden: houd de baby rechtop, fles horizontaal, laat de baby pauzeren.';

  @override
  String get helpTipsCard4Point7 =>
      'Van merk wisselen lost onrust zelden op — praat met je arts voordat je verandert.';

  @override
  String get helpTipsCard5Title => 'Slaap – Schema\'s & Veilig slapen';

  @override
  String get helpTipsCard5Subtitle =>
      'Uren per leeftijd, dutjes, nachtelijk ontwaken, ABC\'s van veilig slapen.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC van veilig slapen: Alleen, op de Rug, in een wiegje — elke slaap, elke keer.';

  @override
  String get helpTipsCard5Point2 =>
      'Houd het bedje leeg: geen kussens, dekens, stootkussens of zacht speelgoed in het eerste jaar.';

  @override
  String get helpTipsCard5Point3 =>
      'Pasgeborenen slapen 14–17u in korte stukjes; met 6 maanden slapen velen langere nachten.';

  @override
  String get helpTipsCard5Point4 =>
      'Let op wakkertijden, niet de klok — een oververmoeide baby vecht harder tegen de slaap.';

  @override
  String get helpTipsCard5Point5 =>
      'Een korte, consistente bedtijdroutine (bad, voeding, liedje) signaleert dat de slaap komt.';

  @override
  String get helpTipsCard5Point6 =>
      'Nachtelijk ontwaken is normaal tot ver in het eerste jaar — ze verminderen geleidelijk.';

  @override
  String get helpTipsCard5Point7 =>
      'Slaap op dezelfde kamer (niet in hetzelfde bed) gedurende ten minste de eerste 6 maanden.';

  @override
  String get helpTipsCard6Title => 'Huilen begrijpen';

  @override
  String get helpTipsCard6Subtitle => 'Soorten huilen en hoe te kalmeren.';

  @override
  String get helpTipsCard6Point1 =>
      'Hongerhuilen is ritmisch en bouwt op; pijnhuilen is plotseling en hoog.';

  @override
  String get helpTipsCard6Point2 =>
      'Loop de checklist na: hongerig → luier → moe → te warm/koud → heeft troost nodig.';

  @override
  String get helpTipsCard6Point3 =>
      'De 5 S\'en kalmeren de meeste baby\'s: inbakeren, zijligging, sussen, wiegen, zuigen.';

  @override
  String get helpTipsCard6Point4 =>
      'Het \"heksenuur\" in de avond piekt rond 6 weken en neemt af rond 3–4 maanden.';

  @override
  String get helpTipsCard6Point5 =>
      'Koliek = 3+ uur huilen, 3+ dagen per week bij een gezonde baby — het gaat voorbij, het is niet jouw schuld.';

  @override
  String get helpTipsCard6Point6 =>
      'Het is oké om de baby veilig neer te leggen en even 5 minuten adem te halen.';

  @override
  String get helpTipsCard6Point7 =>
      'Huilen klinkt ongebruikelijk, zwak of met koorts? Neem contact op met je kinderarts.';

  @override
  String get helpTipsCard7Title => 'Groeimijlpalen';

  @override
  String get helpTipsCard7Subtitle =>
      'Doelen voor gewicht, lengte, hoofdomtrek.';

  @override
  String get helpTipsCard7Point1 =>
      'De meeste baby\'s bereiken hun geboortegewicht weer na 2 weken en verdubbelen het na ~5 maanden.';

  @override
  String get helpTipsCard7Point2 =>
      'Het volgen van hun EIGEN groeicurve is belangrijker dan elk enkel getal.';

  @override
  String get helpTipsCard7Point3 =>
      'Houd gewicht, lengte en hoofdomtrek bij elke controle bij.';

  @override
  String get helpTipsCard7Point4 =>
      'Grote sprongen gebeuren rond groeispurtjes: ~3 weken, 6 weken, 3 maanden, 6 maanden.';

  @override
  String get helpTipsCard7Point5 =>
      'Mijlpaalbereiken zijn breed — kruipen tussen 6–11 maanden is normaal.';

  @override
  String get helpTipsCard7Point6 =>
      'Log metingen in de Tracker om de curve in de loop van de tijd te zien.';

  @override
  String get helpTipsCard7Point7 =>
      'Twee percentiellijnen omhoog of omlaag kruisen? De moeite waard om met je arts te bespreken.';

  @override
  String get helpTipsCard8Title => 'Doorkomende tandjes';

  @override
  String get helpTipsCard8Subtitle =>
      'Tekenen, kalmeren en wat GEEN tandjes zijn.';

  @override
  String get helpTipsCard8Point1 =>
      'De eerste tand verschijnt meestal tussen 4–10 maanden (enorm normaal bereik).';

  @override
  String get helpTipsCard8Point2 =>
      'Echte tekenen: kwijlen, op alles kauwen, gezwollen tandvlees, lichte onrust.';

  @override
  String get helpTipsCard8Point3 =>
      'GEEN tandjes: hoge koorts, diarree, uitslag — raadpleeg een arts daarvoor.';

  @override
  String get helpTipsCard8Point4 =>
      'Kalmeer met een gekoelde (niet bevroren) bijtring of een schoon koud washandje om op te kauwen.';

  @override
  String get helpTipsCard8Point5 =>
      'Vermijd bijt-gels/kettingen — ze dragen echte risico\'s en bieden weinig voordeel.';

  @override
  String get helpTipsCard8Point6 =>
      'Begin met poetsen vanaf de allereerste tand met een rijstkorrel-hoeveelheid fluoride-tandpasta.';

  @override
  String get helpTipsCard9Title => 'Baden & Huidverzorging';

  @override
  String get helpTipsCard9Subtitle =>
      'Badfrequentie, navelverzorging, droge huid.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 baden per week is voldoende voor jonge baby\'s — dagelijkse baden drogen de huid uit.';

  @override
  String get helpTipsCard9Point2 =>
      'Sponsbad totdat de navelstomp eraf valt (1–3 weken); houd de stomp droog.';

  @override
  String get helpTipsCard9Point3 =>
      'Watertemperatuur ~37–38°C — test altijd eerst met je pols of elleboog.';

  @override
  String get helpTipsCard9Point4 =>
      'Laat de baby nooit onbeheerd achter in water, zelfs niet voor een moment.';

  @override
  String get helpTipsCard9Point5 =>
      'Geurvrije vochtinbrengende crème na het baden helpt bij een droge of schilferige huid.';

  @override
  String get helpTipsCard9Point6 =>
      'Baby-acne en milde berg zijn normaal en verdwijnen vanzelf.';

  @override
  String get helpTipsCard10Title => 'Basisprincipes luiers';

  @override
  String get helpTipsCard10Subtitle =>
      'Verschoningsfrequentie, uitslagpreventie en verzorging.';

  @override
  String get helpTipsCard10Point1 =>
      'Verwacht 6–10 luierwissels per dag in de pasgeboren weken.';

  @override
  String get helpTipsCard10Point2 =>
      'Verschoon snel na elke poepluier; \'s nachts is een verschoning tijdens de voeding voldoende, tenzij bevuild.';

  @override
  String get helpTipsCard10Point3 =>
      'Voorkom uitslag: verschoon snel, dep droog en geef dagelijks wat luier-vrije tijd.';

  @override
  String get helpTipsCard10Point4 =>
      'Een dikke zinkoxide-barrièrecrème bij het eerste teken van roodheid werkt het beste.';

  @override
  String get helpTipsCard10Point5 =>
      'Uitslag die felrood is, blaren vertoont of 3+ dagen aanhoudt, moet door een arts worden bekeken.';

  @override
  String get helpTipsCard10Point6 =>
      'Veeg van voor naar achter, vooral bij meisjes.';

  @override
  String get helpTipsCard11Title => 'Buiktijd & Spelen';

  @override
  String get helpTipsCard11Subtitle =>
      'Sterke nekken en gelukkige hersenen bouwen.';

  @override
  String get helpTipsCard11Point1 =>
      'Start buiktijd vanaf dag één: 2–3 minuten, een paar keer per dag, altijd wakker en onder toezicht.';

  @override
  String get helpTipsCard11Point2 =>
      'Bouw op naar 15–30 minuten totaal per dag tegen 2–3 maanden.';

  @override
  String get helpTipsCard11Point3 =>
      'Baby haat het? Probeer buiktijd borst-op-borst of een opgerolde handdoek onder de armen.';

  @override
  String get helpTipsCard11Point4 =>
      'Praten, zingen en voorlezen aan je baby is het beste hersen-opbouwende \"speelgoed\".';

  @override
  String get helpTipsCard11Point5 =>
      'Hoog-contrast patronen fascineren pasgeborenen; eenvoudige huishoudelijke voorwerpen verslaan chique speelgoed.';

  @override
  String get helpTipsCard11Point6 =>
      'Geen schermtijd voor 18 maanden (videogesprekken met familie zijn prima).';

  @override
  String get helpTipsCard12Title => 'Wanneer de dokter bellen';

  @override
  String get helpTipsCard12Subtitle =>
      'Rode vlaggen die elke ouder moet kennen.';

  @override
  String get helpTipsCard12Point1 =>
      'Jonger dan 3 maanden met koorts ≥ 38°C: bel onmiddellijk — dag of nacht.';

  @override
  String get helpTipsCard12Point2 =>
      'Ademhalingsmoeilijkheden, blauwe lippen of kreunen bij elke ademhaling = noodgeval.';

  @override
  String get helpTipsCard12Point3 =>
      'Tekenen van uitdroging: minder natte luiers, geen tranen, ingevallen fontanel.';

  @override
  String get helpTipsCard12Point4 =>
      'Wil meerdere voedingen achter elkaar niet eten, of braakt alles uit (vooral groen braaksel).';

  @override
  String get helpTipsCard12Point5 =>
      'Ongebruikelijk slap, moeilijk wakker te krijgen of een ontroostbaar hoog huiltje.';

  @override
  String get helpTipsCard12Point6 =>
      'Uitslag die niet vervaagt wanneer je er met een glas op drukt.';

  @override
  String get helpTipsCard12Point7 =>
      'Vertrouw op je instinct — jij kent je baby het beste; het is nooit \"lastigvallen\" van de dokter.';

  @override
  String get helpfulVideosScreenTitle => 'Handige video\'s';

  @override
  String get helpfulVideosSubtitle =>
      'Samengestelde YouTube-onderwerpen voor nieuwe ouders';

  @override
  String get helpfulVideosWatchOnYoutube => 'Bekijk op YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Kon YouTube niet openen. Is het geïnstalleerd?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Kan geen verbinding maken met het linkplatform.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Borstvoeding';

  @override
  String get helpfulVideosGoodLatchTitle => 'Hoe krijg je een goede aanhap';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Stapsgewijze handleiding voor het bereiken van een diepe aanhap die tepelpijn voorkomt en zorgt voor efficiënte melkoverdracht.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Borstvoeding verhogen';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Wetenschappelijk onderbouwde tips voor het stimuleren van melkproductie, inclusief voedingsfrequentie en positionering.';

  @override
  String get helpfulVideosPositionsTitle => 'Borstvoedingshoudingen';

  @override
  String get helpfulVideosPositionsDescription =>
      'Wieg-houding, cross-cradle, rugby-houding en zijligging — vind de meest comfortabele houding voor jou.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Borstvoeding kolven en bewaren';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Hoe je een borstkolf effectief gebruikt en veilige bewaarrichtlijnen voor afgekolfde melk.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Babymassage';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indiase babymassage met olie';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Traditionele maalish-techniek met kokos- of sesamolie — bevordert hechting, groei en slaap.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Babymassage voor verlichting bij koliek';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Zachte buikmassage-streken die helpen bij het verlichten van vastzittende gassen en koliekpijn bij baby\'s.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Volledige babymassageroutine';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Een complete massage-routine van top tot teen voor pasgeborenen en jonge baby\'s — veilig en rustgevend.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Slaaptraining';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Een bedtijdroutine opzetten';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Hoe je een consistente, rustgevende bedtijdroutine creëert die slaaptijd signaleert aan de hersenen van je baby.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Richtlijnen voor veilig slapen (SIDS-preventie)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP-aanbevelingen voor veilig slapen — rugligging, stevig oppervlak, kamer delen en meer.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Wakkertijden begrijpen';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Hoe je dutjes timt op basis van leeftijdsgebonden wakkertijden om oververmoeidheid en nachtelijk ontwaken te voorkomen.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Zachte slaaptrainingsmethoden';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Overzicht van de Ferber-methode, fading-methode en huilvrije benaderingen — voor- en nadelen en hoe te kiezen.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Huilen sussen';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karp\'s 5 S\'en voor sussen';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle (inbakeren), Side/Stomach (zij/buikligging), Shush (sussen), Swing (wiegen), Suck (zuigen) — de bewezen methode om een onrustige pasgeborene snel te kalmeren.';

  @override
  String get helpfulVideosSwaddleTitle => 'Hoe een pasgeborene inbakeren';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Correcte inbakertechniek die de baby knus, veilig en langer slapend houdt zonder los te raken.';

  @override
  String get helpfulVideosColicTitle => 'Koliek begrijpen';

  @override
  String get helpfulVideosColicDescription =>
      'Wat koliek is, wat het veroorzaakt en wetenschappelijk onderbouwde strategieën die kunnen helpen intens huilen te verminderen.';

  @override
  String get helpfulVideosBabywearingTitle => 'Dragen om huilen te sussen';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Hoe dragen huilen vermindert, ontwikkeling ondersteunt en je handen vrijhoudt.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Eerste hapjes';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Starten met vaste voeding met 6 maanden';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Tekenen van rijpheid voor vaste voeding, wat als eerste aan te bieden en hoe nieuwe smaken veilig te introduceren.';

  @override
  String get helpfulVideosBlwTitle => 'Gids voor Baby-Led Weaning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introductie tot BLW — vanaf het begin zacht vingerfood aanbieden in plaats van puree, en hoe je dit veilig doet.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Indiase eerste hapjes voor baby';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, linzenwater, ragi-pap en andere traditionele Indiase voeding perfect voor baby\'s die voor het eerst eten.';

  @override
  String get helpfulVideosAllergensTitle => 'Allergenen veilig introduceren';

  @override
  String get helpfulVideosAllergensDescription =>
      'Hoe en wanneer de top-allergenen (pinda\'s, eieren, zuivel, vis) te introduceren om het allergierisico te verminderen.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Elke ouder voelt zich soms overweldigd.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Je hoeft niet perfect te zijn — alleen aanwezig.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Om hulp vragen is een teken van kracht.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'Je baby weet dat je van hem houdt.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Deze fase gaat voorbij.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Rust wanneer je kunt.';

  @override
  String get reassuranceMsgYouAreEnough => 'Je bent genoeg.';

  @override
  String get reassuranceMsgTrustInstincts => 'Vertrouw op je instinct.';

  @override
  String get reassuranceMsgOkayToCry => 'Het is ook oké om te huilen.';

  @override
  String get reassuranceMsgNotAlone => 'Je bent niet alleen.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Het feit dat je je zorgen maakt, betekent dat je een goede ouder bent.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Vooruitgang boven perfectie — elke dag.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 gratis hulplijn voor geestelijke gezondheid — bel op elk moment, dag of nacht.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Gratis psychologische begeleiding — ma–za, 08:00 tot 22:00 uur.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Hulplijn';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Emotionele steun en zelfmoordpreventie — ma–vr, 08:00 tot 22:00 uur.';

  @override
  String get reassuranceAppBarTitle => 'Je doet het geweldig';

  @override
  String get reassuranceSupportHelplinesTitle => 'Hulplijnen';

  @override
  String get reassuranceMoreRemindersTitle => 'Meer herinneringen';

  @override
  String get reassuranceReminderForYouLabel => 'EEN HERINNERING VOOR JOU';

  @override
  String get reassuranceTapForNextLabel =>
      'Tik voor de volgende sjablooncontext';

  @override
  String get reassuranceBreathingExerciseTitle => 'Ademhalingsoefening';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      '4-4-4 box-ademhaling om je zenuwstelsel te kalmeren';

  @override
  String get reassuranceReadyLabel => 'Klaar';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Adem in';

  @override
  String get reassuranceBreathPhaseHold => 'Vasthouden';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Adem uit';

  @override
  String get reassuranceBreathPhaseRest => 'Rust';

  @override
  String get reassuranceBreathChipIn => 'In';

  @override
  String get reassuranceBreathChipHold => 'Vast';

  @override
  String get reassuranceBreathChipOut => 'Uit';

  @override
  String get reassuranceStopExerciseButton => 'Oefening stoppen';

  @override
  String get reassuranceStartBreathingButton => 'Ademhaling starten';

  @override
  String get reassuranceCallButton => 'Bellen';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cycli voltooid: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Kon dialer niet openen voor $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Watertracker';

  @override
  String get waterTrackerAppBarSubtitle => 'Houd jezelf gehydrateerd.';

  @override
  String get waterTrackerTodaysLogTitle => 'Log van vandaag';

  @override
  String get waterTrackerErrorLoadingData => 'Fout bij laden gegevens';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'van ${goal}ml doel';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Snel toevoegen';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Kon niet opslaan — controleer je verbinding en probeer het opnieuw.';

  @override
  String get vaccinationAgeBirth => 'Geboorte';

  @override
  String get vaccinationAge6Weeks => '6 weken';

  @override
  String get vaccinationAge10Weeks => '10 weken';

  @override
  String get vaccinationAge14Weeks => '14 weken';

  @override
  String get vaccinationAge6Months => '6 maanden';

  @override
  String get vaccinationAge9Months => '9 maanden';

  @override
  String get vaccinationAge12Months => '12 maanden';

  @override
  String get vaccinationAge15Months => '15 maanden';

  @override
  String get vaccinationAge18Months => '18 maanden';

  @override
  String get vaccinationAge2Years => '2 jaar';

  @override
  String get vaccinationAge4To6Years => '4–6 jaar';

  @override
  String get vaccinationScheduleTitle => 'Vaccinatieschema';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Volg vaccinatiemijlpalen.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Stel eerst de babygegevens in';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Voeg de geboortedatum van je baby toe zodat we een gepersonaliseerd vaccinatieschema kunnen opstellen.';

  @override
  String get vaccinationAppBarTitle => 'Vaccinatie';

  @override
  String get vaccinationAppBarSubtitle =>
      'Volg de vaccins van je kind en blijf beschermd';

  @override
  String get vaccinationOnTrackTitle => 'Je ligt op schema';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaccins zijn achterstallig',
      one: '1 vaccin is achterstallig',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Geen vaccins achterstallig op dit moment.';

  @override
  String get vaccinationConsultPediatricianBody => 'Raadpleeg je kinderarts.';

  @override
  String get vaccinationGivenLabel => 'vaccins gegeven';

  @override
  String get vaccinationCompletedLabel => 'Voltooid';

  @override
  String get vaccinationAgeGroupsTitle => 'Leeftijdsgroepen';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Volg vaccins per leeftijd';

  @override
  String get vaccinationSearchHint => 'Zoek vaccins of ziekten...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Geen vaccins in deze leeftijdsgroep.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Geen overeenkomsten voor \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Vervaldatum';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'KLAAR';

  @override
  String get vaccinationStatusOverdue => 'ACHTERSTALLIG';

  @override
  String get vaccinationStatusUpcoming => 'Aankomend';

  @override
  String get vaccinationNotesLabel => 'Opmerkingen';

  @override
  String get vaccinationAddNoteLabel => 'Opmerking toevoegen';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title niet gemarkeerd';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title gemarkeerd als klaar';
  }

  @override
  String get vaccinationUndoButton => 'Ongedaan maken';

  @override
  String get vaccinationMarkDoneButton => 'Markeren als klaar';

  @override
  String get vaccinationStatusCompleted => 'Voltooid';

  @override
  String get vaccinationStatusDueNow => 'Nu vervallen';
}
