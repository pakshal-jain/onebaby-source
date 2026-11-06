// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Avsluta appen?';

  @override
  String get shellExitAppBody => 'Är du säker på att du vill avsluta OneBaby?';

  @override
  String get shellCancelButton => 'Avbryt';

  @override
  String get shellExitButton => 'Avsluta';

  @override
  String get shellNavHome => 'Hem';

  @override
  String get shellNavCry => 'Gråt';

  @override
  String get shellNavSleep => 'Sömn';

  @override
  String get shellNavRemind => 'Påminnelse';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI-BABYVÅRD FÖR SMARTARE FÖRÄLDRASKAP';

  @override
  String get splashLoading => 'LADDAR...';

  @override
  String get toolCryAnalyzerTitle => 'Gråtanalysator';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifiera vad ditt barns gråt betyder med hjälp av AI.';

  @override
  String get toolSleepPredictionTitle => 'Sömnprognos';

  @override
  String get toolSleepPredictionDescription =>
      'AI-driven förutsägelse av nästa sömnperiod.';

  @override
  String get toolTrackerTitle => 'Loggbok';

  @override
  String get toolTrackerDescription =>
      'Matning, sömn, blöjbyten, tillväxtkurvor och sammanfattning.';

  @override
  String get toolVaccinationTitle => 'Vaccinationslogg';

  @override
  String get toolVaccinationDescription =>
      'Vaccinationsschema och uppföljning.';

  @override
  String get toolDietChartTitle => 'Mat- och kostschema';

  @override
  String get toolDietChartDescription =>
      'Åldersanpassade matintroduktioner och kostplaner.';

  @override
  String get toolUsefulTipsTitle => 'Användbara tips';

  @override
  String get toolUsefulTipsDescription =>
      'Evidensbaserade föräldratips organiserade efter ålder.';

  @override
  String get toolMythbustersTitle => 'Mytjägare';

  @override
  String get toolMythbustersDescription => 'Avliva vanliga myter om babyvård.';

  @override
  String get toolHealthRecordsTitle => 'Hälsojournaler';

  @override
  String get toolHealthRecordsDescription =>
      'Elektroniska hälsojournaler för ditt barn.';

  @override
  String get toolRemindersTitle => 'Påminnelser';

  @override
  String get toolRemindersDescription =>
      'Schemalägg och hantera påminnelser för barnet.';

  @override
  String get toolSoundsTitle => 'Ljud';

  @override
  String get toolSoundsDescription =>
      'Lugnande vitt brus och vaggvisor för ditt barn.';

  @override
  String get toolCommunityChatTitle => 'Community-chatt';

  @override
  String get toolCommunityChatDescription =>
      'Koppla upp dig och dela erfarenheter med andra föräldrar.';

  @override
  String get toolMemoriesTitle => 'Minnen';

  @override
  String get toolMemoriesDescription =>
      'Fånga milstolpar och värdefulla ögonblick.';

  @override
  String get toolMilestonesTitle => 'Milstolpar';

  @override
  String get toolMilestonesDescription =>
      'Fira varje litet steg (första leendet, sitta, krypa…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Tillgängliga funktioner';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count anpassade moduler';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Inga moduler matchade \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Alla verktyg';

  @override
  String get allToolsScreenSubtitle =>
      'Utforska genvägar och anpassade\nföräldrafunktioner.';

  @override
  String get allToolsSearchHint => 'Sök genvägar...';

  @override
  String get allToolsUtilityTag => 'VERKTYG';

  @override
  String get milestonesScreenTitle => 'Milstolpar';

  @override
  String get milestonesScreenSubtitle => 'Fira varje litet steg ❤';

  @override
  String get milestoneProgressHeading => 'Milstolpsframsteg';

  @override
  String get milestonesHeroTitle => 'Följ ditt barns speciella ögonblick';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Milstolpar uppnådda';

  @override
  String get milestonesNoNeedToTypeTitle => 'Du behöver inte skriva!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Tryck bara när det händer. Vi sparar datumet åt dig.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days d';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months m $days d';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar gammal',
      one: '1 dag gammal',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks veckor gammal',
      one: '1 vecka gammal',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months månader gammal',
      one: '1 månad gammal',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år gammal',
      one: '1 år gammal',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år',
      one: '1 år',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months månader',
      one: '1 månad',
    );
    return '$_temp0 $_temp1 gammal';
  }

  @override
  String get milestoneNotYetLabel => 'Inte än';

  @override
  String get milestoneMarkAsDoneButton => 'Markera som klar';

  @override
  String get milestoneFirstSmileTitle => 'Första leendet';

  @override
  String get milestoneFirstSmileSubtitle => 'Ler för första gången';

  @override
  String get milestoneFirstLaughTitle => 'Första skrattet';

  @override
  String get milestoneFirstLaughSubtitle => 'Skrattar högt';

  @override
  String get milestoneRollsOverTitle => 'Rullar runt';

  @override
  String get milestoneRollsOverSubtitle => 'Rullar från mage till rygg';

  @override
  String get milestoneFirstSitTitle => 'Sitter själv';

  @override
  String get milestoneFirstSitSubtitle => 'Sitter utan stöd';

  @override
  String get milestoneFirstCrawlTitle => 'Första krypet';

  @override
  String get milestoneFirstCrawlSubtitle => 'Kryper på händer och knän';

  @override
  String get milestoneFirstStandTitle => 'Står själv';

  @override
  String get milestoneFirstStandSubtitle => 'Står med stöd';

  @override
  String get milestoneWaveByeTitle => 'Vinkar hejdå';

  @override
  String get milestoneWaveByeSubtitle => 'Vinkar hejdå';

  @override
  String get milestoneFirstClapTitle => 'Första klappen';

  @override
  String get milestoneFirstClapSubtitle => 'Klappar händerna';

  @override
  String get milestoneFirstWordTitle => 'Första ordet';

  @override
  String get milestoneFirstWordSubtitle => 'Säger sitt första ord';

  @override
  String get milestoneFirstStepsTitle => 'Första stegen';

  @override
  String get milestoneFirstStepsSubtitle => 'Går utan stöd';

  @override
  String get trackerAppBarTitle => 'Babylogg';

  @override
  String get trackerAppBarSubtitle => 'Logga · Vård · Tillväxt';

  @override
  String get trackerLogsButton => 'Loggar';

  @override
  String get trackerUndoButton => 'ÅNGRA';

  @override
  String get trackerSectionFeed => 'MATNING';

  @override
  String trackerCountToday(int count) {
    return '$count idag';
  }

  @override
  String get trackerBreastfeedingHeading => 'Amning';

  @override
  String get trackerBottleSolidHeading => 'Flaska & fast föda';

  @override
  String get updateRequiredTitle => 'Uppdatera One Baby';

  @override
  String get updateRequiredBody =>
      'Den här versionen är inaktuell. Uppdatera för att fortsätta använda One Baby — det tar bara ett ögonblick.';

  @override
  String get updateRequiredButton => 'Uppdatera nu';

  @override
  String get updateRequiredStoreError =>
      'Butiken kunde inte öppnas. Sök efter One Baby i Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Amning\nVänster';

  @override
  String get trackerBreastfeedingRight => 'Amning\nHöger';

  @override
  String get trackerTapToStop => 'Tryck för att stoppa';

  @override
  String get trackerTapToStart => 'Tryck för att starta';

  @override
  String get trackerTapToLog => 'Tryck för att logga';

  @override
  String get trackerLabelBottle => 'Flaska';

  @override
  String get trackerLabelSolidFood => 'Fast föda';

  @override
  String get trackerLabelSolid => 'Fast föda';

  @override
  String get trackerLabelDiaper => 'Blöja';

  @override
  String get trackerLabelSleep => 'Sömn';

  @override
  String get trackerLabelPump => 'Pumpning';

  @override
  String get trackerLabelTemperature => 'Temperatur';

  @override
  String get trackerPumpUppercase => 'PUMPA';

  @override
  String get trackerPumpingInProgress => 'PUMPAR…';

  @override
  String get trackerDiaperUppercase => 'BLÖJA';

  @override
  String get trackerSleepUppercase => 'SÖMN';

  @override
  String get trackerAwake => 'Vaken';

  @override
  String get trackerSleepingEllipsis => 'Sover...';

  @override
  String get trackerBabyIsSleepingNow => 'Barnet sover nu';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Barnet är vaket just nu';

  @override
  String get trackerStartSleepButton => 'Starta sömn';

  @override
  String get trackerStopSleepButton => 'Stoppa sömn';

  @override
  String get trackerGrowthUppercase => 'TILLVÄXT';

  @override
  String get trackerGrowthMetricWeight => 'Vikt';

  @override
  String get trackerGrowthMetricHeight => 'Längd';

  @override
  String get trackerGrowthMetricHead => 'Huvud';

  @override
  String get trackerHeadCircumference => 'Huvudomfång';

  @override
  String get trackerLatestEntry => 'Senaste logg';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATUR';

  @override
  String get trackerTempStatusLow => 'Låg';

  @override
  String get trackerTempStatusHigh => 'Hög';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Kissig';

  @override
  String get trackerDiaperDirty => 'Bajsig';

  @override
  String get trackerDiaperMixed => 'Både och';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label loggad';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'För kort för att logga — sömn borttagen';

  @override
  String get trackerLogSyncFailedError =>
      'Sparat endast på den här enheten — kontrollera din anslutning och försök synkronisera igen.';

  @override
  String get trackerSleepStarted => 'Sömn startad';

  @override
  String get trackerPumpStarted => 'Pumpning startad';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Bröst $side startat';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Bröst $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Pumpningssession';

  @override
  String get trackerSleepStreamLabel => 'Sömnlogg';

  @override
  String get trackerStopButton => 'STOPP';

  @override
  String get trackerLogAFeedTitle => 'Logga matning';

  @override
  String get trackerPickLoggingCategory => 'Välj kategori';

  @override
  String get trackerStartLeft => 'Starta vänster';

  @override
  String get trackerStartRight => 'Starta höger';

  @override
  String get trackerEnterVolume => 'Ange mängd';

  @override
  String get trackerFoodName => 'Matens namn';

  @override
  String get trackerBottleFeedTitle => 'Flaskmatning';

  @override
  String get trackerHowMuchDidBabyDrink => 'Hur mycket drack barnet?';

  @override
  String get trackerCancelButton => 'Avbryt';

  @override
  String get trackerManualFeedTitle => 'Lägg till matning';

  @override
  String get trackerManualFeedSubtitle =>
      'Registrera en matning som redan skett';

  @override
  String get trackerStartOrManualSubtitle => 'Hur vill du registrera detta?';

  @override
  String get trackerStartTimerLabel => 'Starta timer';

  @override
  String get trackerStartTimerHint => 'Följ live från nu';

  @override
  String get trackerEnterManuallyLabel => 'Ange manuellt';

  @override
  String get trackerEnterManuallyHint => 'Har redan hänt – välj tid';

  @override
  String get trackerManualPumpTitle => 'Lägg till pumpning';

  @override
  String get trackerManualPumpSubtitle =>
      'Registrera en pumpning som redan skett';

  @override
  String get trackerManualSleepTitle => 'Lägg till sömn';

  @override
  String get trackerManualSleepSubtitle =>
      'Registrera en tupplur som redan skett';

  @override
  String trackerManualStartedAt(String time) {
    return 'Startade $time';
  }

  @override
  String get trackerManualToday => 'I dag';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registrera';

  @override
  String get trackerManualDurationError =>
      'Ange en längd mellan 1 och 1440 minuter';

  @override
  String get trackerSaveDataButton => 'Spara data';

  @override
  String get trackerEnterVolumeRangeError =>
      'Ange en mängd mellan 1 och 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Fast föda';

  @override
  String get trackerWhatDidBabyEat => 'Vad åt barnet?';

  @override
  String get trackerSolidFoodHint => 't.ex. Mosad banan, gröt';

  @override
  String get trackerSaveLogButton => 'Spara logg';

  @override
  String get trackerDiaperChangeTitle => 'Blöjbyte';

  @override
  String get trackerWhatKindWasIt => 'Vilken sort var det?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Pumpningssession klar';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Hur mycket pumpade du? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Hoppa över mängd';

  @override
  String get trackerConfirmSaveButton => 'Bekräfta sparande';

  @override
  String get trackerLogGrowthTitle => 'Logga tillväxt';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Vilket mått lägger du till?';

  @override
  String get trackerSaveButton => 'Spara';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Ange $metric mellan $lo och $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Logga temperatur';

  @override
  String get trackerWhatsBabysTemperature => 'Vad är barnets temperatur?';

  @override
  String get trackerLogTemperatureButton => 'Logga temperatur';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Ange en temperatur mellan $lo och $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Gråtanalysator';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Förstå barnets gråt med AI-insikter';

  @override
  String get homeSlideCryAnalyzerButton => 'Analysera nu';

  @override
  String get homeSlideHealthRecordTitle => 'Hälsojournal';

  @override
  String get homeSlideTrackerTitle => 'Babylogg';

  @override
  String get homeQuickToolDietChart => 'Kostschema';

  @override
  String get homeQuickToolSounds => 'Ljud';

  @override
  String get homeQuickToolVaccination => 'Vaccination';

  @override
  String get homeQuickToolCommunity => 'Gemenskap';

  @override
  String get homeQuickToolMilestones => 'Milstolpar';

  @override
  String get homeQuickToolMemories => 'Minnen';

  @override
  String get homeGreetingHello => 'Hej,';

  @override
  String get homeDefaultBabyName => 'Ditt barn';

  @override
  String get homeWelcomeGreeting => 'Välkommen 👋';

  @override
  String get homeSleepPredictionTitle => 'Sömnprognos';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Förutse barnets nästa sömnperiod med precision.';

  @override
  String get homeViewSleepPredictionButton => 'Visa sömnprognos';

  @override
  String get homeSmartToolsSectionTitle => 'SMARTA VERKTYG';

  @override
  String get homeSectionViewAll => 'Visa alla';

  @override
  String get homeTodaysRhythmTitle => 'Dagens rytm';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'SNABBLOGG';

  @override
  String get homeQuickLogFeedTitle => 'Matning';

  @override
  String get homeQuickLogSleepTitle => 'Sömn';

  @override
  String get homeQuickLogPumpTitle => 'Pumpning';

  @override
  String get homeQuickLogDiaperTitle => 'Blöja';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gånger',
      one: '1 gång',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tupplurar',
      one: '1 tupplur',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Dagens tips';

  @override
  String get homeOpenFullTrackerButton => 'Öppna fullständig logg →';

  @override
  String get homeLogAFeedSheetTitle => 'Logga matning';

  @override
  String get homeFeedOptionBreastLeft => 'Amning — Vänster';

  @override
  String get homeFeedLabelBreastLeft => 'Vänster bröst';

  @override
  String get homeFeedOptionBreastRight => 'Amning — Höger';

  @override
  String get homeFeedLabelBreastRight => 'Höger bröst';

  @override
  String get homeFeedOptionBottle => 'Flaska — ange ml';

  @override
  String get homeBottleFeedSheetTitle => 'Flaskmatning';

  @override
  String get homeFeedLabelBottle => 'Flaska';

  @override
  String get homeFeedOptionSolid => 'Fast föda — ange namn';

  @override
  String get homeSolidFoodSheetTitle => 'Fast föda';

  @override
  String get homeSolidFoodHint => 't.ex. Mosad banan';

  @override
  String get homeFeedLabelSolid => 'Fast föda';

  @override
  String get homeLogPumpingSheetTitle => 'Logga pumpning';

  @override
  String get homePumpLabel => 'Pumpning';

  @override
  String get homeLogDiaperSheetTitle => 'Logga blöjbyte';

  @override
  String get homeDiaperKindWet => 'Kissig';

  @override
  String get homeDiaperKindDirty => 'Bajsig';

  @override
  String get homeDiaperKindMixed => 'Både och';

  @override
  String get homeDiaperLabel => 'Blöja';

  @override
  String get homeAmountVolumeError => 'Ange en mängd mellan 1 och 500 ml';

  @override
  String get homeGenericSaveButton => 'Spara';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note loggad';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label loggad';
  }

  @override
  String get homeTipDailyRoutine =>
      'Följ en kvällsrutin för att hjälpa barnet att somna snabbare.';

  @override
  String get homeTipTummyTime =>
      'Magläge när barnet är vaket bygger starka nack- och axelmuskler.';

  @override
  String get homeTipHungerCues =>
      'Svara på tidiga hungersignaler — sugande på händer kommer före gråt.';

  @override
  String get homeTipDimRoom =>
      'Ett lugnt, mörkt rum på natten hjälper barnet att lära sig skillnad på dag och natt.';

  @override
  String get homeTipTalkSing =>
      'Prata och sjung för ditt barn ofta — det bygger språket från dag ett.';

  @override
  String get homeTipBurping =>
      'Rapa barnet halvvägs genom och efter varje matning för att minska gaser.';

  @override
  String get homeTipWakeWindows =>
      'Håll koll på vakenperioder: ett övertrött barn har svårare att somna.';

  @override
  String get homeTipSkinToSkin =>
      'Hud-mot-hud-kontakt lugnar barnet och hjälper till att reglera temperaturen.';

  @override
  String get homeTipSterilise =>
      'Sterilisera flaskor och tvätta händerna innan varje matning.';

  @override
  String get homeTipWetDiapers =>
      'Håll koll på blöta blöjor — 6 eller fler om dagen betyder oftast att barnet äter bra.';

  @override
  String get homeTipCereal =>
      'Tillsätt aldrig flingor i flaskan om inte barnläkaren rekommenderar det.';

  @override
  String get homeTipReadDaily =>
      'Läs för ditt barn dagligen — även nyfödda älskar rytmen i din röst.';

  @override
  String get homeTipOneFoodAtATime =>
      'Erbjud en ny matvara i taget och vänta 3 dagar innan nästa.';

  @override
  String get homeTipBareCrib =>
      'Håll spjälsängen tom: inga kuddar, filtar eller leksaker för säker sömn.';

  @override
  String get bottomNavHome => 'Hem';

  @override
  String get bottomNavCry => 'Gråt';

  @override
  String get bottomNavQuickLog => 'Snabblogg';

  @override
  String get bottomNavReminders => 'Påminnelser';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber =>
      'Ange ett giltigt 10-siffrigt mobilnummer';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Kod skickad till +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Ange koden';

  @override
  String get phoneOtpLoginTitle => 'Logga in med telefon';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Vi skickade en 6-siffrig kod till +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Vi skickar en 6-siffrig kod för att verifiera ditt nummer.';

  @override
  String get phoneOtpMobileNumberHint => 'Mobilnummer';

  @override
  String get phoneOtpSendCodeButton => 'Skicka kod';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifiera & fortsätt';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Skicka om kod om ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Skicka om kod';

  @override
  String get phoneOtpChangeNumberButton => 'Ändra nummer';

  @override
  String get authEnterEmailFirst =>
      'Ange din e-post ovan, tryck sedan på Glömt lösenord.';

  @override
  String get authResetLinkSentIfExists =>
      'Om ett konto finns för den e-posten har en återställningslänk skickats.';

  @override
  String get authResetEmailFailed =>
      'Kunde inte skicka återställnings-e-post. Försök igen.';

  @override
  String get authYourNameLabel => 'Ditt namn';

  @override
  String get authYourNameHint => 't.ex. Anna Andersson';

  @override
  String get authNameRequiredError => 'Namn krävs';

  @override
  String get authEmailAddressLabel => 'E-postadress';

  @override
  String get authEmailAddressHint => 'du@exempel.se';

  @override
  String get authEmailRequiredError => 'E-post krävs';

  @override
  String get authEmailInvalidError => 'Ange en giltig e-post';

  @override
  String get authPasswordLabel => 'Lösenord';

  @override
  String get authPasswordHint => 'Minst 6 tecken';

  @override
  String get authPasswordRequiredError => 'Lösenord krävs';

  @override
  String get authPasswordTooShortError =>
      'Lösenordet måste vara minst 8 tecken';

  @override
  String get authPasswordComplexityError =>
      'Lösenordet måste innehålla en bokstav och en siffra';

  @override
  String get authForgotPasswordLink => 'Glömt lösenord?';

  @override
  String get authSignInButton => 'Logga in';

  @override
  String get authSignUpButton => 'Registrera dig';

  @override
  String get authOrContinueWith => 'eller fortsätt med';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Har du inget konto? ';

  @override
  String get authHaveAccountPrompt => 'Har du redan ett konto? ';

  @override
  String get authContinueAsDemo => 'Fortsätt som demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Google-inloggning ej tillgänglig — saknar konfiguration.';

  @override
  String get authGoogleSignInFailed =>
      'Google-inloggning misslyckades. Försök igen.';

  @override
  String get authAppleSignInFailed =>
      'Apple-inloggning misslyckades. Försök igen.';

  @override
  String get babyDetailsPhotoPickerError => 'Kunde inte öppna bildväljaren';

  @override
  String get babyDetailsSelectDobError => 'Vänligen välj barnets födelsedatum';

  @override
  String get babyDetailsSelectGenderError => 'Vänligen välj barnets kön';

  @override
  String get babyDetailsDefaultBabyName => 'Ditt barn';

  @override
  String get babyDetailsSaveError => 'Kunde inte spara. Försök igen.';

  @override
  String get babyDetailsAppBarTitle => 'Berätta om ditt barn';

  @override
  String get babyDetailsAppBarSubtitle => 'Låt oss anpassa resan för din lilla';

  @override
  String get babyDetailsNameLabel => 'Barnets namn (valfritt)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Födelsedatum';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Välj datum';

  @override
  String get babyDetailsGenderLabel => 'Kön';

  @override
  String get babyDetailsGenderBoy => 'Pojke';

  @override
  String get babyDetailsGenderGirl => 'Flicka';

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
  String get babyDetailsDimensionsLabel => 'Mått';

  @override
  String get babyDetailsOptionalTag => '(valfritt)';

  @override
  String get babyDetailsHeightLabel => 'Längd';

  @override
  String get babyDetailsWeightLabel => 'Vikt';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Huvudomfång';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Spara alla uppgifter';

  @override
  String get babyDetailsSkipButton => 'Hoppa över tills vidare';

  @override
  String get languageChooseYourLanguageTitle => 'Välj språk';

  @override
  String get languageChangeAnytimeInSettings =>
      'Du kan ändra detta när som helst i Inställningar.';

  @override
  String get languageSearchHint => 'Sök språk';

  @override
  String get languageNoLanguagesFound => 'Inga språk hittades';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Prova att söka med andra sökord';

  @override
  String get languageRecommendedSectionTitle => 'REKOMMENDERAT';

  @override
  String get languageIndianLanguagesSectionTitle => 'INDISKA SPRÅK';

  @override
  String languageCountLanguages(int count) {
    return '$count språk';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LANDSSPRÅK';

  @override
  String languageCountCountries(int count) {
    return '$count länder';
  }

  @override
  String get languageShowLess => 'Visa mindre';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count fler språk';
  }

  @override
  String get languageIndianLanguagesLabel => 'Indiska språk';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count fler länder';
  }

  @override
  String get languageCountryLanguagesLabel => 'Landsspråk';

  @override
  String get languageContinueButton => 'Fortsätt';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Fler indiska språk';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Fler indiska språk kommer snart!';

  @override
  String get languageMoreCountriesDialogTitle => 'Fler länder';

  @override
  String get languageMoreCountriesDialogBody => 'Fler länder kommer snart!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Instrumentpanel';

  @override
  String get adminTabUsers => 'Användare';

  @override
  String get adminTabMessages => 'Meddelanden';

  @override
  String get adminTabPrompts => 'Prompter';

  @override
  String get adminTabSamples => 'Exempel';

  @override
  String get adminTabTools => 'Verktyg';

  @override
  String get adminPanelTitle => 'Adminpanel';

  @override
  String get adminNoAccessTitle => 'Ingen åtkomst';

  @override
  String get adminAccessRequiredBody => 'Adminåtkomst krävs';

  @override
  String get adminStatTotalUsers => 'Totalt antal användare';

  @override
  String get adminStatActiveUsers => 'Aktiva användare';

  @override
  String get adminStatMessages => 'Meddelanden';

  @override
  String get adminStatCryAnalyses => 'Gråtanalyser';

  @override
  String get adminStatPrompts => 'Prompter';

  @override
  String get adminStatCrySamples => 'Gråtexempel';

  @override
  String get adminDashboardHeading => 'Admin-instrumentpanel';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby-plattformen översikt';

  @override
  String get adminPlatformStatsHeading => 'Plattformsstatistik';

  @override
  String get adminSearchUsersHint => 'Sök användare…';

  @override
  String get adminFilterAll => 'Alla';

  @override
  String get adminFilterAdmins => 'Administratörer';

  @override
  String get adminFilterUsers => 'Användare';

  @override
  String get adminFilterBanned => 'Avstängda';

  @override
  String get adminNoUsersFound => 'Inga användare hittades';

  @override
  String adminErrorWithMessage(String message) {
    return 'Fel: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Ta bort användare';

  @override
  String adminDeleteUserBody(String name) {
    return 'Ta bort $name? Detta kan inte ångras.';
  }

  @override
  String get adminCancelButton => 'Avbryt';

  @override
  String get adminDeleteButton => 'Ta bort';

  @override
  String get adminUnknownLabel => 'Okänd';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Avstängd';

  @override
  String get adminMakeAdminAction => 'Gör till admin';

  @override
  String get adminRemoveAdminAction => 'Ta bort admin';

  @override
  String get adminUnbanUserAction => 'Häv avstängning';

  @override
  String get adminBanUserAction => 'Stäng av användare';

  @override
  String adminSelectedCount(int count) {
    return '$count valda';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count meddelanden';
  }

  @override
  String get adminSelectAction => 'Välj';

  @override
  String get adminNoMessages => 'Inga meddelanden';

  @override
  String get adminDeleteMessageTitle => 'Ta bort meddelande';

  @override
  String get adminDeleteMessageBody =>
      'Ta bort detta meddelande? Detta kan inte ångras.';

  @override
  String get adminDeleteMessagesTitle => 'Ta bort meddelanden';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Ta bort $count meddelanden?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Användare';

  @override
  String adminPromptsCount(int count) {
    return '$count prompter';
  }

  @override
  String get adminNewButton => 'Ny';

  @override
  String get adminNoPrompts => 'Inga prompter';

  @override
  String get adminEditPromptTitle => 'Redigera prompt';

  @override
  String get adminNewPromptTitle => 'Ny prompt';

  @override
  String get adminNameFieldLabel => 'Namn';

  @override
  String get adminContentFieldLabel => 'Innehåll';

  @override
  String get adminSaveButton => 'Spara';

  @override
  String get adminDeletePromptTitle => 'Ta bort prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Ta bort \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'denna prompt';

  @override
  String get adminUntitledLabel => 'Namnlös';

  @override
  String get adminBadgeActive => 'Aktiv';

  @override
  String adminSamplesCount(int count) {
    return '$count exempel';
  }

  @override
  String get adminNoCrySamples => 'Inga gråtexempel';

  @override
  String get adminEditSampleTitle => 'Redigera exempel';

  @override
  String get adminNewCrySampleTitle => 'Nytt gråtexempel';

  @override
  String get adminLabelFieldHint => 'Etikett (t.ex. Hunger)';

  @override
  String get adminAudioUrlFieldLabel => 'Ljud-URL';

  @override
  String get adminNotesFieldLabel => 'Anteckningar';

  @override
  String get adminDeleteSampleTitle => 'Ta bort exempel';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Ta bort \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'detta exempel';

  @override
  String get adminToggleToolVisibilityBody =>
      'Växla verktygssynlighet för alla användare';

  @override
  String get adminHiddenToolsSaved => 'Dolda verktyg sparade';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Kunde inte spara dolda verktyg: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Gråtanalysator';

  @override
  String get adminDefaultToolSleepTracker => 'Sömnlogg';

  @override
  String get adminDefaultToolDailyTracker => 'Daglig logg';

  @override
  String get adminDefaultToolVaccination => 'Vaccination';

  @override
  String get adminDefaultToolReminders => 'Påminnelser';

  @override
  String get adminDefaultToolMemories => 'Minnen';

  @override
  String get adminDefaultToolCommunity => 'Gemenskap';

  @override
  String get adminDefaultToolSoothingSounds => 'Lugnande ljud';

  @override
  String get adminDefaultToolTipsAdvice => 'Tips & råd';

  @override
  String get adminDefaultToolWaterTracker => 'Vattenlogg';

  @override
  String get notificationsScreenTitle => 'Notiser';

  @override
  String get notificationsTimeJustNow => 'Precis nu';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m sedan';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}h sedan';
  }

  @override
  String get notificationsTimeYesterday => 'Igår';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}d sedan';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}v sedan';
  }

  @override
  String get notificationsEmptyTitle => 'Inga notiser än';

  @override
  String get notificationsEmptyBody =>
      'Du är uppdaterad! Vi meddelar dig om påminnelser, milstolpar och hjälpsamma tips.';

  @override
  String get notificationsSetReminderButton => 'Ställ in en påminnelse';

  @override
  String get notificationsErrorTitle => 'Kunde inte ladda notiser';

  @override
  String get notificationsErrorBody =>
      'Kontrollera din anslutning och försök igen.';

  @override
  String get notificationsTryAgainButton => 'Försök igen';

  @override
  String get communityScreenTitle => 'Gemenskap';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 månader';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 månader';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 månader';

  @override
  String get communityCategorySleep => 'Sömn';

  @override
  String get communityLoadError => 'Kunde inte ladda community';

  @override
  String get communityComposerHint => 'Skriv något...';

  @override
  String get communityPostFailed => 'Kunde inte posta — försök igen';

  @override
  String get communityHideReplies => 'Dölj svar';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visa $count svar till',
      one: 'Visa 1 svar till',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Förälder';

  @override
  String get communityMenuDelete => 'Radera inlägg';

  @override
  String get communityMenuReport => 'Rapportera inlägg';

  @override
  String get communityMenuBlock => 'Blockera den här användaren';

  @override
  String get communityDeleteConfirmTitle => 'Radera det här inlägget?';

  @override
  String get communityReportedToast =>
      'Tack för din rapport. Vi granskar inlägget.';

  @override
  String get communityBlockedToast =>
      'Du kommer inte längre att se inlägg från den här användaren.';

  @override
  String get communityRulesTitle => 'Communityregler';

  @override
  String get communityRulesBody =>
      'Det här är en vänlig och stöttande plats för föräldrar. Genom att publicera godkänner du att inte dela kränkande, hatiskt, sexuellt eller trakasserande innehåll eller spam. Inlägg som bryter mot reglerna tas bort, och du kan anmäla eller blockera alla som bryter mot dem.';

  @override
  String get communityRulesAgree => 'Jag godkänner';

  @override
  String get communityPostRejected =>
      'Ditt inlägg innehåller språk som inte är tillåtet här. Redigera det och försök igen.';

  @override
  String get communityRetryButton => 'Försök igen';

  @override
  String get communityEmptyState =>
      'Inga inlägg än. Var först med att säga hej!';

  @override
  String get searchScreenHint => 'Sök verktyg, tips, skärmar…';

  @override
  String get searchEmptyStateTitle => 'Vad letar du efter?';

  @override
  String get searchEmptyStateSubtitle =>
      'Sök verktyg, skärmar och hjälpsamma tips på ett ställe.';

  @override
  String get searchSuggestionSleep => 'Sömn';

  @override
  String get searchSuggestionFeed => 'Matning';

  @override
  String get searchSuggestionCry => 'Gråt';

  @override
  String get searchSuggestionVaccine => 'Vaccin';

  @override
  String get searchSuggestionSounds => 'Ljud';

  @override
  String get searchSuggestionTips => 'Tips';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Inga resultat för \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Prova andra sökord eller bläddra bland alla verktyg.';

  @override
  String get searchBrowseAllToolsButton => 'Bläddra bland alla verktyg';

  @override
  String get searchItemCryAnalyzerTitle => 'Gråtanalysator';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifiera vad barnets gråt betyder';

  @override
  String get searchItemSleepTrackerTitle => 'Sömnlogg';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Logga och övervaka varje sömnperiod';

  @override
  String get searchItemSleepAnalysisTitle => 'Sömnanalys';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Diagram och insikter från din sömndata';

  @override
  String get searchItemSleepPredictionTitle => 'Sömnprognos';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-driven förutsägelse av nästa sömnperiod';

  @override
  String get searchItemFeedTrackerTitle => 'Matningslogg';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Logga flaskmatning, fast föda och vatten';

  @override
  String get searchItemBreastfeedingTitle => 'Amning';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Tidtagning och loggning av amning';

  @override
  String get searchItemWaterTrackerTitle => 'Vattenlogg';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Övervaka ditt dagliga vattenintag';

  @override
  String get searchItemVaccinationTitle => 'Vaccination';

  @override
  String get searchItemVaccinationSubtitle =>
      'Vaccinationsschema och uppföljning';

  @override
  String get searchItemDietChartTitle => 'Kostschema';

  @override
  String get searchItemDietChartSubtitle => 'Åldersanpassade matintroduktioner';

  @override
  String get searchItemMemoriesTitle => 'Minnen';

  @override
  String get searchItemMemoriesSubtitle =>
      'Fånga milstolpar och värdefulla ögonblick';

  @override
  String get searchItemSoundsTitle => 'Ljud';

  @override
  String get searchItemSoundsSubtitle =>
      'Vitt brus och vaggvisor för ditt barn';

  @override
  String get searchItemTipsHelpTitle => 'Tips & hjälp';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Evidensbaserade föräldratips efter ålder';

  @override
  String get searchItemMythBustersTitle => 'Mytjägare';

  @override
  String get searchItemMythBustersSubtitle =>
      'Avliva vanliga myter om babyvård';

  @override
  String get searchItemHelpfulVideosTitle => 'Hjälpsamma videor';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Utvalda videor om matning, sömn och mer';

  @override
  String get searchItemReassuranceTitle => 'Trygghet';

  @override
  String get searchItemReassuranceSubtitle =>
      'Lugnande påminnelser för nyblivna föräldrar';

  @override
  String get searchItemCommunityTitle => 'Gemenskap';

  @override
  String get searchItemCommunitySubtitle =>
      'Koppla upp dig och dela med andra föräldrar';

  @override
  String get searchItemRemindersTitle => 'Påminnelser';

  @override
  String get searchItemRemindersSubtitle =>
      'Ställ in anpassade varningar för matning och medicin';

  @override
  String get searchItemHealthRecordsTitle => 'Hälsojournaler';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Krypterade elektroniska hälsojournaler för ditt barn';

  @override
  String get searchItemMilestonesTitle => 'Milstolpar';

  @override
  String get searchItemMilestonesSubtitle =>
      'Fira varje litet steg (första leendet, sitta, krypa…)';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Visa och uppdatera dina kontoinställningar';

  @override
  String get searchItemNotificationsTitle => 'Notiser';

  @override
  String get searchItemNotificationsSubtitle =>
      'Se alla dina senaste app-notiser';

  @override
  String get ehrCategoryAll => 'Alla';

  @override
  String get ehrCategoryDoctorVisit => 'Läkarbesök';

  @override
  String get ehrCategoryPrescription => 'Recept';

  @override
  String get ehrCategoryAllergy => 'Allergi';

  @override
  String get ehrCategoryLabResults => 'Lab-resultat';

  @override
  String get ehrScreenTitle => 'Hälsojournaler';

  @override
  String get ehrScreenSubtitle =>
      'Hantera och få säker åtkomst till din hälsoinformation';

  @override
  String get ehrAddButton => 'Lägg till';

  @override
  String get ehrDataProtectedBanner => 'Din data är skyddad och krypterad';

  @override
  String get ehrPrivacyFooterTitle => 'Din integritet, vår prioritet';

  @override
  String get ehrPrivacyFooterBody =>
      'Vi använder branschstandardkryptering för att hålla din hälsoinformation privat och säker.';

  @override
  String get ehrDeleteRecordTitle => 'Ta bort journal?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Ta bort \"$title\"? Detta kan inte ångras.';
  }

  @override
  String get ehrDeleteButton => 'Ta bort';

  @override
  String get ehrAttachmentFallback => 'Bilaga';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Inga matchande journaler';

  @override
  String get ehrNoRecordsYetTitle => 'Inga hälsojournaler än';

  @override
  String get ehrTryDifferentFilterBody =>
      'Prova att välja ett annat kategorifilter.';

  @override
  String get ehrEmptyStateBody =>
      'Lägg till läkarbesök, recept, allergier och lab-resultat så att de finns till hands vid nästa besök.';

  @override
  String get ehrAddFirstRecordButton => 'Lägg till din första journal';

  @override
  String get ehrGalleryPermissionError =>
      'Kunde inte öppna galleriet — kontrollera fotobehörighet';

  @override
  String get ehrFileTooLargeError => 'Filen är för stor — max 5 MB';

  @override
  String get ehrPickDocumentError => 'Kunde inte välja ett dokument';

  @override
  String get ehrTitleRequiredError => 'Vänligen lägg till en titel';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Vänligen bifoga ett dokument eller foto för $category';
  }

  @override
  String get ehrNewRecordTitle => 'Ny hälsojournal';

  @override
  String get ehrEditRecordTitle => 'Redigera journal';

  @override
  String get ehrTitleFieldLabel => 'Titel';

  @override
  String get ehrTitleFieldHint => 't.ex. Barnläkarkontroll';

  @override
  String get ehrCategoryFieldLabel => 'Kategori';

  @override
  String get ehrDateFieldLabel => 'Datum';

  @override
  String get ehrDetailsFieldLabel => 'Detaljer';

  @override
  String get ehrDetailsFieldHint => 'Anteckningar, dosering, läkarnamn, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Bilaga (krävs)';

  @override
  String get ehrAttachmentOptionalLabel => 'Bilaga (valfritt)';

  @override
  String get ehrAttachedFileFallback => 'Bifogad fil';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Dokument';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Spela in gråt och få AI-insikter på några sekunder.';

  @override
  String get cryAnalyzerConsentTitle => 'AI-driven gråtanalys';

  @override
  String get cryAnalyzerConsentBody =>
      'Vi spelar in ett kort ljudklipp och skickar det till vår säkra server, som använder OpenAI för att analysera gråten.\n\n• Ljudet bearbetas i minnet och sparas aldrig\n• Endast resultatet (t.ex. \"Hungrig\") sparas i din historik\n• Du kan radera historikposter när som helst';

  @override
  String get cryAnalyzerConsentCancelButton => 'Avbryt';

  @override
  String get cryAnalyzerConsentContinueButton => 'Fortsätt';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Matning loggad ✓';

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
      'Erbjud mat – bröst eller flaska, det din bebis brukar få.';

  @override
  String get cryStepsHungry2 =>
      'Håll utkik efter hungertecken, som att bebisen söker med munnen eller suger på händerna.';

  @override
  String get cryStepsHungry3 => 'Låt bebisen rapa under och efter måltiden.';

  @override
  String get cryStepsSleepy1 => 'Dämpa ljuset och håll rummet lugnt och tyst.';

  @override
  String get cryStepsSleepy2 => 'Håll bebisen nära och vagga försiktigt.';

  @override
  String get cryStepsSleepy3 =>
      'Lägg bebisen på rygg när den är sömnig men fortfarande vaken.';

  @override
  String get cryStepsPain1 =>
      'Kolla blöjan och byt om den är blöt eller smutsig.';

  @override
  String get cryStepsPain2 =>
      'Håll bebisen upprätt för att rapa, eller gnugga magen försiktigt.';

  @override
  String get cryStepsPain3 =>
      'Se till att bebisen inte är för varm eller kall och att kläderna inte sitter åt.';

  @override
  String get cryStepsAttention1 => 'Lyft upp bebisen och håll den nära.';

  @override
  String get cryStepsAttention2 =>
      'Prata eller sjung lågt och möt bebisens blick varsamt.';

  @override
  String get cryStepsAttention3 =>
      'Om det är stökigt eller högljutt, gå till ett lugnare rum.';

  @override
  String get cryStepsUncertain1 => 'Håll bebisen nära och trösta försiktigt.';

  @override
  String get cryStepsUncertain2 =>
      'Kolla grunderna: blöja, senaste måltid och temperatur.';

  @override
  String get cryStepsUncertain3 =>
      'Om gråten låter ovanlig för din bebis, ring barnläkaren.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Mikrofonåtkomst är avstängd. Aktivera den i Inställningar för att spela in gråt.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Mikrofonbehörighet krävs.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Kunde inte starta inspelning. Försök igen.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Det var för kort. Spela in minst några sekunder av gråt.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Jag kunde inte höra någon gråt — flytta närmare barnet och försök igen.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Något gick fel vid analysen. Försök igen.';

  @override
  String get cryAnalyzerGenericError => 'Något gick fel. Försök igen.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analyserar…';

  @override
  String get cryAnalyzerTapToRecord => 'Tryck för att spela in';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Vi finns här för att hjälpa dig förstå ditt barn bättre.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privat';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Din data förblir säker och skyddad';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Pålitlig';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Använd och älskad av föräldrar';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analyser kvar idag';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Senaste analyser';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SÄKER';
  }

  @override
  String get cryAnalyzerResultHmm => 'NJA…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'BÄSTA GISSNING $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BARNET VERKAR $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Gråten var inte tillräckligt tydlig för att vara säker — se detta som en utgångspunkt och lita på din instinkt.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Kan också vara: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Om gråten fortsätter eller känns ovanlig för ditt barn, lita på din instinkt och kontakta din barnläkare.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Vad du kan göra nu';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Logga matningen som följer';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Starta sömn i loggboken';

  @override
  String get cryAnalyzerFeedbackThanks => 'Tack för din feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Var detta rätt?';

  @override
  String get cryAnalyzerListenAgainButton => 'Lyssna igen';

  @override
  String get cryAnalyzerDoneButton => 'Klar';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Detta är vägledning, inte en medicinsk diagnos. · $count kvar idag';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Detta är vägledning, inte en medicinsk diagnos.';

  @override
  String get cryAnalyzerTryAgainButton => 'Försök igen';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Öppna inställningar';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'precis nu';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m sedan';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}h sedan';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}d sedan';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Senast matad:';

  @override
  String get memoriesScreenTitle => 'Minnen';

  @override
  String get memoriesScreenSubtitle => 'Värna om varje litet ögonblick ⭐';

  @override
  String get memoriesAddMemoryButton => 'Lägg till minne';

  @override
  String get memoriesDeleteConfirmTitle => 'Ta bort minne?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Ta bort \"$title\"? Detta kan inte ångras.';
  }

  @override
  String get memoriesCancelButton => 'Avbryt';

  @override
  String get memoriesDeleteButton => 'Ta bort';

  @override
  String get memoriesDeletedToast => 'Minne borttaget';

  @override
  String get memoriesDeleteFailedToast => 'Kunde inte ta bort minne';

  @override
  String get memoriesSavedToast => 'Minne vackert sparat!';

  @override
  String get memoriesSaveFailedToast =>
      'Kunde inte spara — kontrollera din anslutning och försök igen';

  @override
  String get memoriesRetryButton => 'Försök igen';

  @override
  String get memoriesNoMemoriesYet =>
      'Inga minnen sparade än. Tryck nedan för att börja!';

  @override
  String get memoriesGalleryPermissionError =>
      'Kunde inte öppna galleriet — kontrollera fotobehörighet';

  @override
  String get memoriesTakePhoto => 'Ta foto';

  @override
  String get memoriesChooseFromGallery => 'Välj från galleriet';

  @override
  String get memoriesCameraError =>
      'Kameran kunde inte öppnas. Du kan välja ett foto från galleriet i stället.';

  @override
  String get memoriesTitleRequiredError =>
      'Vänligen lägg till en titel för detta minne';

  @override
  String get memoriesAddNewMemoryTitle => 'Lägg till nytt minne';

  @override
  String get memoriesTapToAddPhoto => 'Tryck för att lägga till ett foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Foton lagras säkert med ditt konto och är endast synliga för dig. Undvik foton med känslig information.';

  @override
  String get memoriesTitleFieldLabel => 'Titel *';

  @override
  String get memoriesTitleFieldHint => 't.ex. Första leendet, första stegen…';

  @override
  String get memoriesNoteFieldLabel => 'Anteckning (valfritt)';

  @override
  String get memoriesNoteFieldHint => 'Beskriv detta speciella ögonblick…';

  @override
  String get memoriesSaveMemoryButton => 'Spara minne';

  @override
  String get memoriesEmptyTitle => 'Lägg till ditt första minne';

  @override
  String get memoriesEmptyBody =>
      'Tryck på +-knappen ovan för att lägga till\nett foto eller en video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privat & säkert';

  @override
  String get memoriesFeaturePrivateSubtitle => 'Bara du kan se dina minnen.';

  @override
  String get memoriesFeatureBackupTitle => 'Automatisk säkerhetskopiering';

  @override
  String get memoriesFeatureBackupSubtitle => 'Dina minnen är säkra hos oss.';

  @override
  String get memoriesFeatureTimelineTitle => 'Tidslinje för ögonblick';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Se ditt barn växa dag för dag.';

  @override
  String get memoriesSafeFooterTitle => 'Dina minnen är säkra';

  @override
  String get memoriesSafeFooterBody =>
      'Vi håller dina minnen privata och säkra.';

  @override
  String get userProfileUpdatedSuccess => 'Profil uppdaterad!';

  @override
  String get userProfileEditTitle => 'Redigera profil';

  @override
  String get userProfileTapToChangePhoto => 'Tryck för att ändra foto';

  @override
  String get userProfileDisplayNameLabel => 'Visningsnamn';

  @override
  String get userProfileYourNameHint => 'Ditt namn';

  @override
  String get userProfileEmailLabel => 'E-post';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Spara ändringar';

  @override
  String get userProfileEmptyNameError => 'Visningsnamn kan inte vara tomt';

  @override
  String get userProfileSaveFailedError =>
      'Kunde inte spara profil. Försök igen.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Ställ in barnuppgifter först';

  @override
  String get profilePhotoUpdated => 'Foto uppdaterat';

  @override
  String get profilePhotoUpdateFailed => 'Kunde inte uppdatera foto';

  @override
  String get profileMetricWeight => 'Vikt';

  @override
  String get profileMetricHeight => 'Längd';

  @override
  String get profileMetricHeadCircumference => 'Huvudomfång';

  @override
  String get profileWeightHint => 't.ex. 5.2';

  @override
  String get profileHeightHint => 't.ex. 62.0';

  @override
  String get profileHeadHint => 't.ex. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Uppdatera $metric';
  }

  @override
  String get profileSignOutTitle => 'Logga ut';

  @override
  String get profileSignOutConfirmBody => 'Är du säker?';

  @override
  String get profileSignOutButton => 'Logga ut';

  @override
  String get profileWeightLabel => 'VIKT';

  @override
  String get profileHeightLabel => 'LÄNGD';

  @override
  String get profileHeadCircLabel => 'HUVUDOMFÅNG';

  @override
  String get profileEditBabyDetails => 'Redigera barnuppgifter';

  @override
  String get profileEditBabyDetailsSubtitle => 'Namn, födelsedag, mått';

  @override
  String get profileNotifications => 'Notiser';

  @override
  String get profileNotificationsSubtitle => 'Varningar & ljud';

  @override
  String get profileLanguage => 'Språk';

  @override
  String get profileLanguageSubtitle => 'Engelska (US)';

  @override
  String get profileSettings => 'Inställningar';

  @override
  String get profileSettingsSubtitle => 'Allmänna inställningar';

  @override
  String get addReminderScreenTitle => 'Lägg till påminnelse';

  @override
  String get addReminderScreenSubtitle => 'Vad vill du lägga till?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicin';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Ställ in medicinpåminnelser';

  @override
  String get addReminderCategoryFeedTitle => 'Matning';

  @override
  String get addReminderCategoryFeedSubtitle => 'Ställ in matningspåminnelser';

  @override
  String get addReminderCategorySleepTitle => 'Sömn';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Ställ in påminnelser för sömn';

  @override
  String get addReminderCategoryDoctorTitle => 'Läkarbesök';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Ställ in påminnelser för läkarbesök';

  @override
  String get addReminderCategoryCustomTitle => 'Anpassad';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Skapa en anpassad påminnelse';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Anpassad påminnelse';

  @override
  String get addReminderDialogTitle => 'Lägg till påminnelse';

  @override
  String get addReminderScheduleTitleLabel => 'Titel';

  @override
  String get addReminderTitleRequiredError => 'Titel krävs';

  @override
  String get addReminderDateLabel => 'Datum';

  @override
  String get addReminderTimeLabel => 'Tid';

  @override
  String get addReminderCustomNoteLabel => 'Anteckning (valfritt)';

  @override
  String get addReminderCustomNoteHint => 'Ge medicin efter mat';

  @override
  String get addReminderRepeatLabel => 'Upprepa';

  @override
  String get addReminderRepeatScheduleLabel => 'Upprepningsschema';

  @override
  String get addReminderRepeatTypeLabel => 'Typ av upprepning';

  @override
  String get addReminderRepeatNever => 'Aldrig';

  @override
  String get addReminderRepeatDaily => 'Dagligen';

  @override
  String get addReminderRepeatWeekly => 'Varje vecka';

  @override
  String get addReminderRepeatMonthly => 'Varje månad';

  @override
  String get addReminderSaveButton => 'Spara påminnelse';

  @override
  String get addReminderPastTimeError =>
      'Den tiden har redan passerat — välj en framtida tid';

  @override
  String get addReminderSavedMessage => 'Påminnelse sparad';

  @override
  String get addReminderSaveFailedError =>
      'Kunde inte spara påminnelse — kontrollera din anslutning och försök igen.';

  @override
  String get settingsScreenTitle => 'Inställningar';

  @override
  String get settingsAppBarSubtitle =>
      'Konfigurera layouter, inställningar & konton.';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsDarkModeLabel => 'Mörkt läge';

  @override
  String get settingsDarkModeSubtitle => 'Minska ögontrötthet i svagt ljus.';

  @override
  String get settingsDarkModeOnToast => 'Mörkt läge på';

  @override
  String get settingsDarkModeOffToast => 'Mörkt läge av';

  @override
  String get settingsSectionLanguageRegion => 'Språk & region';

  @override
  String get settingsAppLanguageLabel => 'App-språk';

  @override
  String get settingsAppLanguageSubtitle =>
      'Ändra lokalisering och regionala format.';

  @override
  String get settingsSectionPreferences => 'Inställningar';

  @override
  String get settingsNotificationsLabel => 'Notiser';

  @override
  String get settingsNotificationsSubtitle =>
      'Få uppdateringar om milstolpar och konfiguration.';

  @override
  String get settingsMetricUnitsLabel => 'Metriska enheter';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Visa spårningsdetaljer i (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Om appen';

  @override
  String get settingsAppVersionLabel => 'App-version';

  @override
  String get settingsAppVersionSubtitle => 'Aktuell byggversion.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Integritetspolicy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hur vi hanterar ditt barns data.';

  @override
  String get settingsTermsOfUseLabel => 'Användarvillkor';

  @override
  String get settingsTermsOfUseSubtitle => 'Avtal om acceptabel användning.';

  @override
  String get settingsSectionDangerZone => 'Riskzon';

  @override
  String get settingsLogoutLabel => 'Logga ut';

  @override
  String get settingsLogoutSubtitle => 'Logga ut från denna enhet';

  @override
  String get settingsDeleteAccountLabel => 'Ta bort konto';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Ta bort kontouppgifter och matchande loggar permanent.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Kunde inte öppna $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Logga ut';

  @override
  String get settingsLogoutDialogBody => 'Är du säker på att du vill logga ut?';

  @override
  String get settingsLogoutButton => 'Logga ut';

  @override
  String get settingsCancelButton => 'Avbryt';

  @override
  String get settingsDeleteAccountDialogTitle => 'Ta bort konto';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Detta kommer permanent att radera ditt konto och all din data. Denna åtgärd kan inte ångras.';

  @override
  String get settingsDeleteButton => 'Ta bort';

  @override
  String get settingsDeleteAccountFailedError =>
      'Kunde inte ta bort konto. Kontrollera din anslutning och försök igen.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Bekräfta ditt lösenord';

  @override
  String get settingsWrongPasswordError => 'Fel lösenord. Försök igen.';

  @override
  String get settingsConfirmPasswordBody =>
      'Ange ditt lösenord för att permanent radera ditt konto.';

  @override
  String get settingsPasswordFieldHint => 'Lösenord';

  @override
  String get settingsOptionsLabel => 'Alternativ';

  @override
  String get logsScreenTitle => 'Loggar';

  @override
  String get logsScreenSubtitle => 'Alla ditt barns dagliga loggar';

  @override
  String get logsCalendarTab => 'Kalender';

  @override
  String get logsWeeklyTab => 'Veckovis';

  @override
  String get logsSummaryFeeding => 'Matning';

  @override
  String get logsSummaryMore => 'Mer';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dag';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/dag';
  }

  @override
  String get logsDailyLogsHeading => 'Dagliga loggar';

  @override
  String get logsSevenDaysLabel => '7 dagar';

  @override
  String get logsTodayBadge => 'Idag';

  @override
  String get logsAmLabel => 'FM';

  @override
  String get logsPmLabel => 'EM';

  @override
  String get logsKindDiaperChange => 'Blöjbyte';

  @override
  String get logsKindFeedingBottle => 'Matning (flaska)';

  @override
  String get logsKindSolidFood => 'Fast föda';

  @override
  String get logsKindBreastfeedingLeft => 'Amning (V)';

  @override
  String get logsKindBreastfeedingRight => 'Amning (H)';

  @override
  String get logsEditFailedError =>
      'Det gick inte att uppdatera posten. Försök igen.';

  @override
  String get logsEditSavedMessage => 'Tiden uppdaterad';

  @override
  String get logsDeleteConfirmTitle => 'Ta bort den här posten?';

  @override
  String get logsDeleteConfirmBody =>
      'Loggen tas bort permanent och kan inte återställas.';

  @override
  String get logsDeleteConfirmAction => 'Ta bort';

  @override
  String get logsDeleteFailedError =>
      'Det gick inte att ta bort posten. Försök igen.';

  @override
  String get logsKindGrowth => 'Tillväxt';

  @override
  String get logsKindGeneric => 'Logg';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hours tim $minutes m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes m';
  }

  @override
  String get logsAddNewLogButton => 'Lägg till ny logg';

  @override
  String get logsEmptyStateForDay => 'Inga loggar för denna dag';

  @override
  String get sleepTrackerTitle => 'Sömnlogg';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Logga och övervaka varje\nbarns sömnperiod.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Startade kl $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Sparar...';

  @override
  String get sleepTrackerStopTracking => 'Stoppa loggning';

  @override
  String get sleepTrackerStartLogging => 'Starta sömnloggning';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sömn loggad: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Kunde inte spara sömn — kontrollera din anslutning och försök igen.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Totalt loggad sömn idag';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count loggar';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Dagens sömnlogg';

  @override
  String get sleepTrackerNoEntriesToday => 'Inga sömnloggar idag';

  @override
  String get sleepTrackerErrorLoadingData => 'Fel vid laddning av data';

  @override
  String get sleepAnalysisTitle => 'Sömnanalys';

  @override
  String get sleepAnalysisSubtitle => 'Följ barnets sömnmönster';

  @override
  String get sleepAnalysisEmptyTitle => 'Ingen sömndata än';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Logga en tupplur för att se mönster';

  @override
  String get sleepAnalysisPerDayTitle => 'Sömn per dag';

  @override
  String get sleepAnalysisLast7Days => 'Senaste 7 dagarna';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Daglig fördelning';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Följ dina sömnmönster';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Snitt/dag';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Totalt antal tupplurar';

  @override
  String get sleepAnalysisLongestLabel => 'Längsta';

  @override
  String get sleepAnalysisTodayLabel => 'Idag';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tupplurar',
      one: '1 tupplur',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Inga påminnelser synkade';

  @override
  String get remindersSyncErrorBody =>
      'Du kan fortfarande lägga till påminnelser — tryck på + för att skapa en.';

  @override
  String get remindersRetryButton => 'Försök igen';

  @override
  String get remindersAddReminderButton => 'Lägg till påminnelse';

  @override
  String get remindersNextReminderLabel => 'Nästa påminnelse';

  @override
  String get remindersCouldNotMarkDone => 'Kunde inte markera som klar';

  @override
  String get remindersDoneButton => 'Klar';

  @override
  String get remindersTodaySectionTitle => 'Idag';

  @override
  String get remindersEmptyStateTitle => 'Inga påminnelser än';

  @override
  String get remindersEmptyStateBody =>
      'Lägg till matning, sömn, medicin & läkarbesök';

  @override
  String get remindersAddFirstReminderButton =>
      'Lägg till din första påminnelse';

  @override
  String get remindersCouldNotUpdate => 'Kunde inte uppdatera påminnelse';

  @override
  String get remindersUpcomingScheduleHeading => 'Kommande schema';

  @override
  String get remindersCompletedTasksHeading => 'Slutförda uppgifter';

  @override
  String get remindersDeleteDialogTitle => 'Ta bort påminnelse?';

  @override
  String get remindersDeleteButton => 'Ta bort';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Idag • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Imorgon • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Kostschema';

  @override
  String get dietChartAppBarSubtitle => 'Hälsosamma måltider för varje stadium';

  @override
  String get dietChartStage0To4Label => '0–4 månader';

  @override
  String get dietChartStage0To4Title => 'Endast mjölk';

  @override
  String get dietChartStage0To4Feed1 => 'Bröstmjölk vid behov';

  @override
  String get dietChartStage0To4Feed2 => 'Ersättning vid behov';

  @override
  String get dietChartStage0To4Feed3 => 'Mata 8 till 12 gånger per dygn';

  @override
  String get dietChartStage0To4Tip =>
      'Nyfödda har små magar. Täta matningar hjälper dem att växa och hålla sig nöjda.';

  @override
  String get dietChartStage4To6Label => '4–6 månader';

  @override
  String get dietChartStage4To6Title =>
      'Håll utkik efter\nredohet för fast föda';

  @override
  String get dietChartStage4To6Feed1 =>
      'Bröstmjölk eller ersättning är fortfarande huvudfödan';

  @override
  String get dietChartStage4To6Feed2 =>
      'Du kan börja introducera enstaka ingredienser';

  @override
  String get dietChartStage4To6Feed3 =>
      'Erbjud små mängder, 1 till 2 gånger om dagen';

  @override
  String get dietChartStage4To6AvoidCereals => 'Flingor innan redohet';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Komjölk';

  @override
  String get dietChartStage4To6Tip =>
      'Leta efter tecken: bra huvudkontroll, sitter med stöd, visar intresse för mat.';

  @override
  String get dietChartStage6To8Label => '6–8 månader';

  @override
  String get dietChartStage6To8Title => 'Börja med första maten';

  @override
  String get dietChartStage6To8Feed1 => 'Mosad frukt och grönsaker';

  @override
  String get dietChartStage6To8Feed2 => 'Järnrik mat som linser eller gröt';

  @override
  String get dietChartStage6To8Feed3 =>
      'Fortsätt med bröstmjölk eller ersättning';

  @override
  String get dietChartStage6To8Tip =>
      'Introducera en matvara i taget och vänta 3 dagar innan du provar en annan.';

  @override
  String get dietChartStage8To12Label => '8–12 månader';

  @override
  String get dietChartStage8To12Title => 'Plockmat';

  @override
  String get dietChartStage8To12Feed1 => 'Mjuk plockmat';

  @override
  String get dietChartStage8To12Feed2 => 'Ägg, yoghurt, paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Familjemat utan kryddor';

  @override
  String get dietChartStage8To12Tip =>
      'Uppmuntra barnet att äta själv för att förbättra motoriken.';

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
  String get dietChartAvoidWater => 'Vatten';

  @override
  String get dietChartAvoidJuice => 'Juice';

  @override
  String get dietChartAvoidSolids => 'Fast föda';

  @override
  String get dietChartAvoidHoney => 'Honung';

  @override
  String get dietChartAvoidSalt => 'Salt';

  @override
  String get dietChartAvoidSugar => 'Socker';

  @override
  String get dietChartAvoidWholeNuts => 'Hela nötter';

  @override
  String get dietChartAvoidPopcorn => 'Popcorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Hela vindruvor';

  @override
  String get dietChartAvoidHardFoods => 'Hård mat';

  @override
  String get dietChartMealPlannerTitle => 'Måltidsplanerare';

  @override
  String get dietChartMealPlannerSubtitle => 'Planera måltider & matning';

  @override
  String get dietChartToggleDaily => 'Dagligen';

  @override
  String get dietChartToggleWeekly => 'Veckovis';

  @override
  String get dietChartColumnTime => 'Tid';

  @override
  String get dietChartColumnMeal => 'Måltid';

  @override
  String get dietChartColumnFood => 'Mat';

  @override
  String get dietChartColumnQuantity => 'Mängd';

  @override
  String get dietChartColumnAction => 'Åtgärd';

  @override
  String get dietChartAddMealButton => 'Lägg till måltid';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Frukost';

  @override
  String get dietChartMealSnack => 'Mellanmål';

  @override
  String get dietChartMealLunch => 'Lunch';

  @override
  String get dietChartMealDinner => 'Middag';

  @override
  String get dietChartFoodBananaPuree => 'Bananpuré';

  @override
  String get dietChartFoodApplePuree => 'Äppelpuré';

  @override
  String get dietChartFoodRiceCereal => 'Risgröt';

  @override
  String get dietChartFoodPearPuree => 'Päronpuré';

  @override
  String get dietChartFoodMashedVegetables => 'Mosade grönsaker';

  @override
  String get dietChartQty2Tbsp => '2 msk';

  @override
  String get dietChartQty3Tbsp => '3 msk';

  @override
  String get dietChartAddMealTitle => 'Lägg till måltid';

  @override
  String get dietChartEditMealTitle => 'Redigera måltid';

  @override
  String get dietChartTimeFieldLabel => 'Tid (t.ex. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Måltid (t.ex. Mellanmål)';

  @override
  String get dietChartFoodFieldLabel => 'Mat';

  @override
  String get dietChartQuantityFieldLabel => 'Mängd';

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
      'Det färgade bandet visar 15:e till 85:e percentilen enligt WHO:s tillväxtstandarder för barn (2006) — de flesta bebisar hamnar inom det. Det här är ett verktyg för uppföljning, inte en diagnos — din barnläkare är den bästa vägledningen för din bebis tillväxt.';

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
  String get dietChartDefaultMealName => 'Måltid';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Tog bort $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Ångra';

  @override
  String get dietChartNowBadge => 'NU';

  @override
  String get dietChartWhatToFeedLabel => 'Vad ska man mata';

  @override
  String get dietChartAvoidLabel => 'Undvik';

  @override
  String get dietChartUniqueBabyTitle => 'Varje barn är unikt';

  @override
  String get dietChartUniqueBabyBody =>
      'Följ barnets signaler och rådfråga din barnläkare.';

  @override
  String get soundsAppBarTitle => 'Ljud & vaggvisor';

  @override
  String get soundsAppBarSubtitle => 'Lugna ditt barn. Varsamt.';

  @override
  String get soundsTabAllSounds => 'Alla ljud';

  @override
  String get soundsTabFavorites => 'Favoriter';

  @override
  String get soundsNoFavoritesYet => 'Inga favoriter tillagda än.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Kunde inte spela $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Omgivningsljud';

  @override
  String get soundsSleepTimerLabel => 'Sömntimer';

  @override
  String get soundsSleepChipOff => 'Av';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes m';
  }

  @override
  String get soundsStopButton => 'Stopp';

  @override
  String get soundNameAbcdSong => 'ABCD-sången';

  @override
  String get soundNameBaaBaaBlackSheep => 'Bä, bä, vita lamm';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms vaggvisa';

  @override
  String get soundNameCalmingRain => 'Lugnande regn';

  @override
  String get soundNameHeadShoulders => 'Huvud, axlar, knä och tå';

  @override
  String get soundNameHeartbeat => 'Hjärtslag';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Nynnande';

  @override
  String get soundNameHushLittleBaby => 'Sch, lilla baby';

  @override
  String get soundNameIAmALittleTeapot => 'Jag är en liten tekanna';

  @override
  String get soundNameIfYoureHappy => 'Om du är glad';

  @override
  String get soundNameIncyWincySpider => 'Imse vimse spindel';

  @override
  String get soundNameLowPinkNoise => 'Lågt rosa brus';

  @override
  String get soundNameLullaby => 'Vaggvisa';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary had a little lamb';

  @override
  String get soundNameOldMacDonald => 'Per Olsson och hans bondegård';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Ett, två, spänn min sko';

  @override
  String get soundNamePatACake => 'Baka baka liten kaka';

  @override
  String get soundNamePeaceRelaxRain => 'Harmoniskt regn';

  @override
  String get soundNameRockABye => 'Vyssa vaggande baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Ro, ro, ro din båt';

  @override
  String get soundNameSoftBrownNoise => 'Mjukt brunt brus';

  @override
  String get soundNameSoftLullabySpanish => 'Mjuk vaggvisa (spansk)';

  @override
  String get soundNameSoothingOceanWaves => 'Lugnande havsvågor';

  @override
  String get soundNameTheForestIsDreaming => 'Skogen drömmer';

  @override
  String get soundNameTwinkleTwinkle => 'Blinka lilla stjärna';

  @override
  String get soundNameWheelsOnTheBus => 'Hjulen på bussen';

  @override
  String get soundNameWhiteNoise => 'Vitt brus';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'För kort för att logga — sömn borttagen';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sömn loggad · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'EM';

  @override
  String get sleepPredictionAm => 'FM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'startade kl $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'fönstret har passerat — erbjud sömn nu';

  @override
  String get sleepPredictionSleepingNowLabel => 'SOVER NU';

  @override
  String get sleepPredictionBedtimeLabel => 'LÄGGDAGS';

  @override
  String get sleepPredictionNextNapLabel => 'NÄSTA TUPPLUR';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'om $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Bästa fönster: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Sömnschema';

  @override
  String get sleepPredictionLearningEllipsis => 'Lär mig…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence konfidens';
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
      'Detta är vägledning, inte medicinsk rådgivning. Varje barn är olika — följ ditt barns signaler och prata med barnläkaren om du är orolig för sömnen.';

  @override
  String get sleepConfidenceHighBadge => 'Hög tillförlitlighet';

  @override
  String get sleepConfidenceMediumBadge => 'Medelhög tillförlitlighet';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Nästa tupplur: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Läggdags: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Snart dags för tupplur 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Snart läggdags 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Barnets sömnfönster öppnas runt $time — börja varva ner.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Sover ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min vakenperiod (anpassad)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min vakenperiod';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Senaste vakenhet';

  @override
  String get sleepPredictionCompletedLabel => 'Slutförd';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Läggdags';

  @override
  String get sleepPredictionNextNapTileTitle => 'Nästa tupplur';

  @override
  String get sleepPredictionNowLabel => 'Nu';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Om $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Följande tupplur';

  @override
  String get sleepPredictionEstimatedLabel => 'Beräknad';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Baserat på åldersnormer — logga tupplurar i 3–5 dagar så anpassas prognosen till ditt barn.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Se detta som en väderprognos — håll även utkik efter trötthetssignaler: gnuggade ögon, gäspningar, frånvaro.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Vaken tid';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Sover — vaken-timer pausad';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min av $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Barnet sover — tryck på Stopp nedan när de vaknar';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Logga en sömn för att börja spåra vaken tid';

  @override
  String get sleepPredictionStatusOvertired =>
      'Förbi fönstret — barnet kan vara övertrött';

  @override
  String get sleepPredictionStatusSleepySoon => 'Barnet kan bli trött snart';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Barnet bör vara bekvämt vaket';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Dagens tidslinje';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Ingen sömn loggad idag än — starta en tupplur för att bygga din tidslinje.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Tupplur $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Vaken';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Nästa tupplur (förutspådd)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Håll utkik efter gäspningar, gnuggade ögon och gnällighet — den verkliga signalen är barnet, inte klockan.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Logga fler tupplurar för att förbättra precisionen';

  @override
  String get sleepPredictionLogASleepButton => 'Logga en sömn';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Sover ${minutes}m — tryck för att stoppa & logga';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Starta sömn nu';

  @override
  String get sleepPredictionSomethingWentWrong => 'Något gick fel';

  @override
  String get bfScreenTitle => 'Amning';

  @override
  String get bfSessionInProgress => 'Session pågår...';

  @override
  String get bfTrackNursingSessions => 'Logga amningssessioner.';

  @override
  String get bfLogAndStopButton => 'Logga & stoppa';

  @override
  String get bfStartSessionButton => 'Starta session';

  @override
  String get bfSelectSideLabel => 'Välj sida';

  @override
  String get bfSideLeft => 'Vänster';

  @override
  String get bfSideRight => 'Höger';

  @override
  String get bfSideBoth => 'Båda';

  @override
  String get bfAddNotesHint => 'Lägg till anteckningar...';

  @override
  String get bfTodaysSessionsHeading => 'Dagens sessioner';

  @override
  String bfSideLabel(String side) {
    return '$side sida';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Fel vid laddning';

  @override
  String get bfSaveError =>
      'Kunde inte spara — kontrollera din anslutning och försök igen.';

  @override
  String get mythBustersTitle => 'Mytjägare';

  @override
  String get mythBustersSubtitle =>
      'Tryck på en myt för att avslöja sanningen.';

  @override
  String get mythBustersMythBadge => 'MYT';

  @override
  String get mythBustersFactBadge => 'FAKTA';

  @override
  String get mythCategoryFeeding => 'Matning';

  @override
  String get mythCategoryCrying => 'Gråt';

  @override
  String get mythCategorySleep => 'Sömn';

  @override
  String get mythCategoryHealth => 'Hälsa';

  @override
  String get mythCategoryDevelopment => 'Utveckling';

  @override
  String get mythBuster1Myth =>
      'Spädbarn bör få honung för att lugna kolik eller för smakens skull.';

  @override
  String get mythBuster1Fact =>
      'Honung får ALDRIG ges till barn under 12 månader. Den kan innehålla Clostridium botulinum-sporer som orsakar spädbarnsbotulism — en livshotande förlamningssjukdom. Ett barns tarm kan inte förhindra sporgroddning som en vuxens kan.';

  @override
  String get mythBuster2Myth =>
      'Att ge vatten hjälper till att hålla barnet hydrerat, särskilt i varmt väder.';

  @override
  String get mythBuster2Fact =>
      'Barn under 6 månader får all vätska de behöver från bröstmjölk eller ersättning, som består av 87–88% vatten. Att ge extra vatten späder ut natrium i blodet (hyponatremi) och kan orsaka kramper. Det minskar också mjölkintaget.';

  @override
  String get mythBuster3Myth =>
      'Barn som får ersättning sover längre och bättre än ammade barn.';

  @override
  String get mythBuster3Fact =>
      'Studier visar att barn som får ersättning kan ha något längre sömnperioder tidigt, men detta översätts inte till bättre sömnresultat totalt sett. Ammade barn vaknar oftare eftersom bröstmjölk smälts snabbare — detta är biologiskt normalt och skyddande.';

  @override
  String get mythBuster4Myth =>
      'Att låta barnet gråta ut från födseln lär dem självständighet.';

  @override
  String get mythBuster4Fact =>
      'Nyfödda är neurologiskt oförmögna att lugna sig själva före 4–6 månader. Att snabbt svara på spädbarns gråt bygger trygg anknytning och känslomässig reglering. Forskning visar att lyhörd föräldraskap i spädbarnsåldern INTE skapar beroende barn.';

  @override
  String get mythBuster5Myth => 'Om barnet gråter måste de vara hungriga.';

  @override
  String get mythBuster5Fact =>
      'Hunger är bara en anledning till att barn gråter. Andra inkluderar övertrötthet, överstimulering, gaser, temperatur, blöt blöja, behov av närhet eller smärta. Att använda en checklista innan varje matning förhindrar övermatning.';

  @override
  String get mythBuster6Myth =>
      'Barn bör sova hela natten vid 3 månaders ålder.';

  @override
  String get mythBuster6Fact =>
      'Nattvak är biologiskt normalt för spädbarn under hela det första året och längre. Frekvent uppvaknande stöder amning, låter föräldrar kontrollera barnet och kan till och med vara skyddande mot SIDS. \"Sova hela natten\" är kulturellt definierat, inte en utvecklingsmilstolpe.';

  @override
  String get mythBuster7Myth =>
      'Ett varmt bad före läggdags gör alltid att barnet sover.';

  @override
  String get mythBuster7Fact =>
      'Bad utlöser en höjning och sedan ett snabbt fall i kroppstemperatur som främjar sömn hos vissa barn men kan stimulera andra. Observera ditt barn — om bad gör dem pigga, flytta badtiden till morgonen.';

  @override
  String get mythBuster8Myth => 'Tandsprickning orsakar hög feber och diarré.';

  @override
  String get mythBuster8Fact =>
      'Tandsprickning kan orsaka lätt dreglande, ömt tandkött och en liten temperaturhöjning (under 38°C). Feber över 38°C och diarré orsakas inte av tandsprickning — de indikerar infektion och kräver medicinsk bedömning. Att använda tandsprickning som en universalförklaring kan fördröja diagnos.';

  @override
  String get mythBuster9Myth =>
      'Att sätta kajal i eller runt barnets ögon är traditionellt och säkert.';

  @override
  String get mythBuster9Fact =>
      'Kommersiell kajal/surma innehåller bly, som absorberas direkt genom ögonslemhinnan och huden. Blyexponering orsakar irreversibla neurologiska skador och utvecklingsförseningar. Ingen mängd bly är säker för ett spädbarn. Denna praxis, hur välmenad den än är, innebär allvarliga hälsorisker.';

  @override
  String get mythBuster10Myth =>
      'Gåstolar hjälper barn att lära sig gå snabbare.';

  @override
  String get mythBuster10Fact =>
      'Flera studier visar att gåstolar faktiskt FÖRSENAR gång med upp till 3–4 veckor. De tillåter barn att röra sig utan att utveckla den kärn- och benstyrka som behövs för självständig gång. De är också den främsta orsaken till fallolyckor i trappor och är förbjudna i Kanada. Välj ett stationärt aktivitetscenter istället.';

  @override
  String get mythBuster11Myth =>
      'Att utsätta ett barn för två språk förvirrar dem och fördröjer talet.';

  @override
  String get mythBuster11Fact =>
      'Forskning visar konsekvent att tvåspråkig exponering inte orsakar språkförsening. Tvåspråkiga barn kan blanda språk kortvarigt (kodväxling), vilket är ett tecken på kompetens, inte förvirring. De utvecklar samma totala ordförråd på båda språken som enspråkiga jämnåriga.';

  @override
  String get mythBuster12Myth =>
      'Att massera ett barn med olja sträcker ut lemmar och gör dem starkare.';

  @override
  String get mythBuster12Fact =>
      'Varsam babymassage med kokos- eller sesamolja är fördelaktigt för anknytning, hudåterfuktning och viktökning hos prematura barn. Att dock med våld sträcka eller böja lemmar — en praxis som ibland kallas malish — kan orsaka frakturer, ledskador och smärta. Massage ska alltid vara varsam och följa barnets signaler.';

  @override
  String get mythBuster13Myth =>
      'Råmjölk (den första tjocka gula mjölken) är smutsig och bör kastas.';

  @override
  String get mythBuster13Fact =>
      'Råmjölk är den enskilt mest värdefulla matningen i ett barns liv — ofta kallad \"flytande guld\". Den är full av antikroppar, protein och vita blodkroppar som täcker nyföddas tarm och skyddar mot infektion. Att kasta den berövar barnet dess första immunisering. Mata med råmjölk inom den första timmen efter födseln när det är möjligt.';

  @override
  String get mythBuster14Myth =>
      'Att ge socker- eller honungsvatten till en nyfödd är en hälsosam tradition.';

  @override
  String get mythBuster14Fact =>
      'Pre-laktala matningar (allt före bröstmjölk) ökar infektionsrisken, stör amningen och kan orsaka farliga blodsockerfall. WHO och IAP rekommenderar absolut ingenting annat än bröstmjölk (eller ordinerad ersättning) under de första 6 månaderna. Honung innebär dessutom botulismrisk under 12 månader.';

  @override
  String get mythBuster15Myth =>
      'Att börja med fast föda tidigt hjälper barnet att sova hela natten.';

  @override
  String get mythBuster15Fact =>
      'Kontrollerade studier visar att tillsats av flingor eller fast föda före 6 månader INTE förbättrar nattsömnen — nattvak drivs av utveckling, inte bara hunger. Tidig fast föda ökar risken för magbesvär, allergier och minskat mjölkintag. Börja med fast föda runt 6 månader när barnet visar tecken på redohet.';

  @override
  String get mythBuster16Myth =>
      'Att raka barnets huvud gör att håret växer ut tjockare och starkare.';

  @override
  String get mythBuster16Fact =>
      'Hårtjocklek bestäms av genetik och hårsäckar under huden — rakning kan inte ändra det. Nyföddas hår faller naturligt av och ersätts under det första året oavsett. Mundan-ceremonin är en meningsfull kulturell tradition, men den har ingen effekt på framtida hårkvalitet, så det finns ingen medicinsk anledning att göra det.';

  @override
  String get mythBuster17Myth =>
      'Ett barn med feber bör lindas in varmt för att \"svettas ut det\".';

  @override
  String get mythBuster17Fact =>
      'Att linda in ett febrigt barn fångar värme och driver upp temperaturen högre — farligt för spädbarn. Klä ett febrigt barn i lätta kläder, håll rummet bekvämt, erbjud extra matning och använd läkarordinerad paracetamoldosering. Varje feber ≥38°C under 3 månader kräver omedelbar läkarvård.';

  @override
  String get mythBuster18Myth =>
      'Talkpuder håller barnet torrt och förhindrar utslag.';

  @override
  String get mythBuster18Fact =>
      'Inandade talkpartiklar kan allvarligt skada spädbarns lungor, och puder gör lite för att förhindra blöjutslag. Barnläkare avråder nu helt från lösa puder. För att förebygga utslag, använd snabba byten, varsam torkning och en zinkoxidbarriärkräm istället.';

  @override
  String get mythBuster19Myth =>
      'Att hålla ditt barn för mycket kommer att skämma bort dem.';

  @override
  String get mythBuster19Fact =>
      'Du kan inte skämma bort ett barn med närhet. Lyhörd hållning under de första månaderna sänker stresshormoner, stöder hjärnans utveckling, förbättrar matning och bygger trygg anknytning. Barn som hålls och får respons blir faktiskt MER självständiga småbarn, inte mindre.';

  @override
  String get mythBuster20Myth =>
      'Att låta ett barn stå eller studsa i ditt knä orsakar hjulbenthet.';

  @override
  String get mythBuster20Fact =>
      'Mild hjulbenthet är normalt hos alla barn och rätas ut naturligt vid 2–3 års ålder. Stödd stående och studsande böjer inte benen — det stärker benmusklerna och är en hälsosam del av motorisk utveckling. Ihållande eller förvärrad hjulbenthet efter 2 års ålder är vad som förtjänar en läkarbedömning.';

  @override
  String get historyScreenTitle => 'Historik';

  @override
  String get historyScreenSubtitle => 'Alla dina loggade aktiviteter';

  @override
  String get historyDateToday => 'Idag';

  @override
  String get historyDateYesterday => 'Igår';

  @override
  String get historyNoEntriesYet => 'Inga loggar än';

  @override
  String get historyStartTrackingPrompt =>
      'Börja logga för att se aktivitet här';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Kunde inte ladda historik';

  @override
  String get historyRetryButton => 'Försök igen';

  @override
  String get historyTypeFeed => 'Matning';

  @override
  String get historyTypeBreastfeed => 'Amning';

  @override
  String get historyTypeBreastLeft => 'Bröst (V)';

  @override
  String get historyTypeBreastRight => 'Bröst (H)';

  @override
  String get historyTypeBottle => 'Flaska';

  @override
  String get historyTypeSolidFood => 'Fast föda';

  @override
  String get historyTypePump => 'Pumpning';

  @override
  String get historyTypeDiaper => 'Blöja';

  @override
  String get historyTypeSleep => 'Sömn';

  @override
  String get historyTypeWater => 'Vatten';

  @override
  String get historyTypeTemperature => 'Temperatur';

  @override
  String get historyTypeGrowth => 'Tillväxt';

  @override
  String get historyTypeActivity => 'Aktivitet';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml flaska';
  }

  @override
  String get historyDefaultSolidFood => 'Fast föda';

  @override
  String get historyLeftSide => 'Vänster sida';

  @override
  String get historyRightSide => 'Höger sida';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml pumpat';
  }

  @override
  String get historyPumped => 'Pumpat';

  @override
  String historySideLabel(String side) {
    return 'Sida $side';
  }

  @override
  String get historySleepSession => 'Sömnsession';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hours tim $minutes m';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutes m';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml ml';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius °C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — Feber';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weight kg · $height cm';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weight kg';
  }

  @override
  String historyHeightCm(String height) {
    return '$height cm';
  }

  @override
  String get helpTipsAppBarTitle => 'Hjälp & tips';

  @override
  String get helpTipsAppBarSubtitle =>
      'Varsam vägledning för de\nförsta 12 månaderna.';

  @override
  String get helpTipsSearchHint => 'Sök tips...';

  @override
  String get helpTipsCategoryAll => 'Alla';

  @override
  String get helpTipsCategoryFeeding => 'Matning';

  @override
  String get helpTipsCategorySleep => 'Sömn';

  @override
  String get helpTipsCategoryCrying => 'Gråt';

  @override
  String get helpTipsCategoryGrowth => 'Tillväxt';

  @override
  String get helpTipsCategoryCare => 'Vård';

  @override
  String get helpTipsMostPopularSectionTitle => 'Mest populära';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Sömnens grunder';

  @override
  String get helpTipsViewAllLink => 'Visa alla ›';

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
      'Endast allmän vägledning — följ alltid din barnläkares råd.';

  @override
  String get helpTipsCard1Title => 'Matningstid & vad man ska mata';

  @override
  String get helpTipsCard1Subtitle =>
      'Milstolpsbaserad matning från 0 till 12 månader.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 månader: endast bröstmjölk eller ersättning — inget vatten, juice eller fast föda behövs.';

  @override
  String get helpTipsCard1Point2 =>
      'Nyfödda äter 8–12 gånger om dagen; mata vid behov, inte efter klockan.';

  @override
  String get helpTipsCard1Point3 =>
      'Runt 6 månader: börja med fast föda när barnet sitter med stöd och visar intresse för mat.';

  @override
  String get helpTipsCard1Point4 =>
      'Första maten: järnrika puréer som berikad gröt, linser, mosade grönsaker.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 månader: 2–3 små måltider fast föda om dagen utöver mjölkmatning.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 månader: mjuk plockmat; låt barnet äta själv för att bygga färdigheter.';

  @override
  String get helpTipsCard1Point7 =>
      'Undvik honung före 1 år och tillsatt salt eller socker i barnmat.';

  @override
  String get helpTipsCard2Title => 'Allergier & allergiframkallande mat';

  @override
  String get helpTipsCard2Subtitle =>
      'Introducera jordnötter, ägg, mejeri på ett säkert sätt.';

  @override
  String get helpTipsCard2Point1 =>
      'Introducera allergener (jordnötter, ägg, mejeri, vete, fisk) en i taget från ca 6 månader.';

  @override
  String get helpTipsCard2Point2 =>
      'Tidig introduktion är skyddande — att vänta förebygger INTE allergi.';

  @override
  String get helpTipsCard2Point3 =>
      'Erbjud en liten mängd på morgonen så att du kan hålla utkik efter reaktioner under dagen.';

  @override
  String get helpTipsCard2Point4 =>
      'Vänta 2–3 dagar innan du lägger till en ny allergen.';

  @override
  String get helpTipsCard2Point5 =>
      'Tecken på mild reaktion: utslag runt munnen, nässelutslag, kräkningar — ring din läkare.';

  @override
  String get helpTipsCard2Point6 =>
      'Andningssvårigheter, svullnad i ansikte/tunga eller slapphet = nödsituation, sök hjälp omedelbart.';

  @override
  String get helpTipsCard2Point7 =>
      'Fortsätt erbjuda tolererade allergener regelbundet för att bibehålla tolerans.';

  @override
  String get helpTipsCard3Title => 'Amningstips';

  @override
  String get helpTipsCard3Subtitle =>
      'Tag, mjölkproduktion, pumpning, avvänjning.';

  @override
  String get helpTipsCard3Point1 =>
      'Ett bra tag: barnets mun vidöppen, hakan rör vid bröstet, mer av vårtgården synlig ovanför överläppen.';

  @override
  String get helpTipsCard3Point2 =>
      'Matning ska inte göra ont — ihållande smärta betyder oftast ett ytligt tag.';

  @override
  String get helpTipsCard3Point3 =>
      'Produktionen fungerar vid behov: ju mer barnet äter (eller du pumpar), desto mer mjölk producerar du.';

  @override
  String get helpTipsCard3Point4 =>
      'Förvänta dig klungmatning på kvällarna och under tillväxtspurter — det är normalt, inte låg produktion.';

  @override
  String get helpTipsCard3Point5 =>
      'Tillräckligt med blöta blöjor (6+ om dagen efter dag 5) är det bästa tecknet på att barnet får i sig tillräckligt.';

  @override
  String get helpTipsCard3Point6 =>
      'Förvara pumpad mjölk: ~4 timmar i rumstemperatur, 4 dagar i kylskåp, 6 månader i frys.';

  @override
  String get helpTipsCard3Point7 =>
      'Avvänj gradvis — ta bort en matning varannan dag för att undvika mjölkstockning.';

  @override
  String get helpTipsCard4Title => 'Flaskmatning';

  @override
  String get helpTipsCard4Subtitle =>
      'Välja, blanda, förvara, flaskmatning i takt.';

  @override
  String get helpTipsCard4Point1 =>
      'All järnberikad modersmjölksersättning som passar ditt barn är bra — dyr ≠ bättre.';

  @override
  String get helpTipsCard4Point2 =>
      'Följ alltid burkens exakta blandningsförhållande; späd aldrig ut eller koncentrera.';

  @override
  String get helpTipsCard4Point3 =>
      'Använd säkert vatten; för spädbarn, koka och kyl vatten där det rekommenderas.';

  @override
  String get helpTipsCard4Point4 =>
      'Kasta ersättning som lämnats i rumstemperatur mer än 1 timme efter att matningen påbörjats.';

  @override
  String get helpTipsCard4Point5 =>
      'Förberedda flaskor håller upp till 24 timmar i kylskåp — värm aldrig upp två gånger.';

  @override
  String get helpTipsCard4Point6 =>
      'Prova flaskmatning i takt: håll barnet upprätt, flaskan horisontell, låt barnet pausa.';

  @override
  String get helpTipsCard4Point7 =>
      'Att byta märke löser sällan gnällighet — prata med din läkare innan du byter.';

  @override
  String get helpTipsCard5Title => 'Sömn – scheman & säker sömn';

  @override
  String get helpTipsCard5Subtitle =>
      'Timmar efter ålder, tupplurar, nattvak, säker sömn ABC.';

  @override
  String get helpTipsCard5Point1 =>
      'Säker sömn ABC: Ensam, på rygg, i spjälsäng — varje sömn, varje gång.';

  @override
  String get helpTipsCard5Point2 =>
      'Håll sängen tom: inga kuddar, filtar, spjälskydd eller mjuka leksaker under det första året.';

  @override
  String get helpTipsCard5Point3 =>
      'Nyfödda sover 14–17h i korta perioder; vid 6 månader sover många längre nätter.';

  @override
  String get helpTipsCard5Point4 =>
      'Håll koll på vakenperioder, inte klockan — ett övertrött barn kämpar hårdare mot sömnen.';

  @override
  String get helpTipsCard5Point5 =>
      'En kort, konsekvent kvällsrutin (bad, matning, sång) signalerar att sömnen kommer.';

  @override
  String get helpTipsCard5Point6 =>
      'Nattvak är normalt långt in på första året — de minskar gradvis.';

  @override
  String get helpTipsCard5Point7 =>
      'Samsov i rummet (inte i sängen) i minst de första 6 månaderna.';

  @override
  String get helpTipsCard6Title => 'Förstå gråt';

  @override
  String get helpTipsCard6Subtitle => 'Typer av gråt och hur man lugnar.';

  @override
  String get helpTipsCard6Point1 =>
      'Hungergråt är rytmisk och byggs upp; smärtgråt är plötslig och högfrekvent.';

  @override
  String get helpTipsCard6Point2 =>
      'Kör checklistan: hungrig → blöja → trött → för varm/kall → behöver tröst.';

  @override
  String get helpTipsCard6Point3 =>
      'De 5 S:en lugnar de flesta barn: swaddle (linda), side-hold (sidoläge), shush (hysch), swing (gunga), suck (suga).';

  @override
  String get helpTipsCard6Point4 =>
      'Kvällens \"häxtimme\"-gråt toppar runt 6 veckor och lättar vid 3–4 månader.';

  @override
  String get helpTipsCard6Point5 =>
      'Kolik = 3+ timmars gråt, 3+ dagar i veckan hos ett friskt barn — det går över, det är inte ditt fel.';

  @override
  String get helpTipsCard6Point6 =>
      'Det är okej att lägga ner barnet säkert och ta en 5-minuters paus.';

  @override
  String get helpTipsCard6Point7 =>
      'Gråter barnet ovanligt, svagt eller med feber? Kontakta din barnläkare.';

  @override
  String get helpTipsCard7Title => 'Tillväxtmilstolpar';

  @override
  String get helpTipsCard7Subtitle => 'Vikt, längd, huvudomfångsmål.';

  @override
  String get helpTipsCard7Point1 =>
      'De flesta barn återfår sin födelsevikt vid 2 veckor och dubblar den vid ~5 månader.';

  @override
  String get helpTipsCard7Point2 =>
      'Att följa sin EGEN tillväxtkurva betyder mer än någon enskild siffra.';

  @override
  String get helpTipsCard7Point3 =>
      'Logga vikt, längd och huvudomfång vid varje kontroll.';

  @override
  String get helpTipsCard7Point4 =>
      'Stora hopp sker vid tillväxtspurter: ~3 veckor, 6 veckor, 3 månader, 6 månader.';

  @override
  String get helpTipsCard7Point5 =>
      'Milstolpsintervall är breda — att krypa när som helst mellan 6–11 månader är normalt.';

  @override
  String get helpTipsCard7Point6 =>
      'Logga mått i loggboken för att se kurvan över tid.';

  @override
  String get helpTipsCard7Point7 =>
      'Korsar barnet två percentillinjer upp eller ner? Värt att diskutera med din läkare.';

  @override
  String get helpTipsCard8Title => 'Tandsprickning';

  @override
  String get helpTipsCard8Subtitle =>
      'Tecken, lugnande, och vad som INTE är tandsprickning.';

  @override
  String get helpTipsCard8Point1 =>
      'Första tanden dyker oftast upp mellan 4–10 månader (stort normalt intervall).';

  @override
  String get helpTipsCard8Point2 =>
      'Verkliga tecken: dreglande, tuggar på allt, svullet tandkött, lätt gnällighet.';

  @override
  String get helpTipsCard8Point3 =>
      'INTE tandsprickning: hög feber, diarré, utslag — se en läkare för dessa.';

  @override
  String get helpTipsCard8Point4 =>
      'Lugna med en kyld (inte fryst) bitleksak eller en ren kall tvättlapp att tugga på.';

  @override
  String get helpTipsCard8Point5 =>
      'Undvik tandningsgeler/halsband — de bär på verkliga risker och liten nytta.';

  @override
  String get helpTipsCard8Point6 =>
      'Börja borsta från första tanden med en riskornsstor klick fluortandkräm.';

  @override
  String get helpTipsCard9Title => 'Bad & hudvård';

  @override
  String get helpTipsCard9Subtitle => 'Badfrekvens, navelvård, torr hud.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 bad i veckan räcker för små barn — dagliga bad torkar ut huden.';

  @override
  String get helpTipsCard9Point2 =>
      'Tvätta med svamp tills navelstumpen faller av (1–3 veckor); håll stumpen torr.';

  @override
  String get helpTipsCard9Point3 =>
      'Vattentemperatur ~37–38°C — testa alltid med handleden eller armbågen först.';

  @override
  String get helpTipsCard9Point4 =>
      'Lämna aldrig barnet utan uppsikt i vatten, inte ens för en sekund.';

  @override
  String get helpTipsCard9Point5 =>
      'Parfymfri fuktighetskräm efter bad hjälper torr eller flagnande hud.';

  @override
  String get helpTipsCard9Point6 =>
      'Barnakne och mild skorv är normalt och försvinner av sig självt.';

  @override
  String get helpTipsCard10Title => 'Blöjbyten';

  @override
  String get helpTipsCard10Subtitle =>
      'Bytesfrekvens, utslagsförebyggande och vård.';

  @override
  String get helpTipsCard10Point1 =>
      'Förvänta dig 6–10 blöjbyten om dagen under de första veckorna.';

  @override
  String get helpTipsCard10Point2 =>
      'Byt snart efter varje bajs; på natten räcker ett byte vid matning om blöjan inte är smutsig.';

  @override
  String get helpTipsCard10Point3 =>
      'Förebygg utslag: byt snabbt, torka torrt och ge lite blöjfri tid varje dag.';

  @override
  String get helpTipsCard10Point4 =>
      'En tjock zinkoxidbarriärkräm vid första tecken på rodnad fungerar bäst.';

  @override
  String get helpTipsCard10Point5 =>
      'Utslag som är knallröda, blåsiga eller varar 3+ dagar behöver en läkares bedömning.';

  @override
  String get helpTipsCard10Point6 =>
      'Torka framifrån-och-bak, särskilt för flickor.';

  @override
  String get helpTipsCard11Title => 'Magläge & lek';

  @override
  String get helpTipsCard11Subtitle => 'Bygga starka nackar och glada hjärnor.';

  @override
  String get helpTipsCard11Point1 =>
      'Börja med magläge från dag ett: 2–3 minuter, några gånger om dagen, alltid vaken och övervakad.';

  @override
  String get helpTipsCard11Point2 =>
      'Bygg upp till 15–30 minuter totalt per dag vid 2–3 månader.';

  @override
  String get helpTipsCard11Point3 =>
      'Barnet hatar det? Prova magläge bröst-mot-bröst eller en rullad handduk under armarna.';

  @override
  String get helpTipsCard11Point4 =>
      'Att prata, sjunga och läsa för ditt barn är den bästa hjärnbyggande \"leksaken\".';

  @override
  String get helpTipsCard11Point5 =>
      'Högkontrastmönster fascinerar nyfödda; enkla hushållsföremål slår dyra leksaker.';

  @override
  String get helpTipsCard11Point6 =>
      'Ingen skärmtid före 18 månader (videosamtal med familjen är okej).';

  @override
  String get helpTipsCard12Title => 'När ska man ringa läkaren';

  @override
  String get helpTipsCard12Subtitle =>
      'Varningssignaler varje förälder bör känna till.';

  @override
  String get helpTipsCard12Point1 =>
      'Under 3 månader med feber ≥ 38°C: ring omedelbart — dag eller natt.';

  @override
  String get helpTipsCard12Point2 =>
      'Andningssvårigheter, blå läppar eller stönande vid varje andetag = nödsituation.';

  @override
  String get helpTipsCard12Point3 =>
      'Tecken på uttorkning: färre blöta blöjor, inga tårar, insjunken fontanell.';

  @override
  String get helpTipsCard12Point4 =>
      'Vill inte äta flera gånger i rad, eller kräks upp allt (särskilt gröna kräkningar).';

  @override
  String get helpTipsCard12Point5 =>
      'Ovanligt slapp, svår att väcka eller en otröstlig högfrekvent gråt.';

  @override
  String get helpTipsCard12Point6 =>
      'Utslag som inte bleknar när man trycker ett glas mot dem.';

  @override
  String get helpTipsCard12Point7 =>
      'Lita på din instinkt — du känner ditt barn bäst; det är aldrig att \"besvära\" läkaren.';

  @override
  String get helpfulVideosScreenTitle => 'Hjälpsamma videor';

  @override
  String get helpfulVideosSubtitle =>
      'Utvalda YouTube-ämnen för nyblivna föräldrar';

  @override
  String get helpfulVideosWatchOnYoutube => 'Titta på YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Kunde inte öppna YouTube. Är den installerad?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Kunde inte ansluta till länkplattformen.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Amning';

  @override
  String get helpfulVideosGoodLatchTitle => 'Hur man får ett bra tag';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Steg-för-steg-guide för att uppnå ett djupt tag som förhindrar bröstvårtssmärta och säkerställer effektiv mjölköverföring.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Öka bröstmjölksproduktionen';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Evidensbaserade tips för att öka mjölkproduktionen inklusive amningsfrekvens och positionering.';

  @override
  String get helpfulVideosPositionsTitle => 'Amningspositioner';

  @override
  String get helpfulVideosPositionsDescription =>
      'Vagga, korsvagga, fotbollshållning och liggande — hitta den mest bekväma positionen för dig.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Pumpa och förvara bröstmjölk';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Hur man använder en bröstpump effektivt och riktlinjer för säker förvaring av utpumpad mjölk.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Babymassage';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indisk babymassage med olja';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Traditionell maalish-teknik med kokos- eller sesamolja — främjar anknytning, tillväxt och sömn.';

  @override
  String get helpfulVideosColicMassageTitle => 'Babymassage för koliklindring';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Varsamma magmassagestrykningar som hjälper till att lindra gaser och koliksmärta hos spädbarn.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Fullständig babymassagerutin';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'En komplett massage från topp till tå för nyfödda och små barn — säker och lugnande.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Sömnträning';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Skapa en kvällsrutin';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Hur man skapar en konsekvent, lugnande kvällsrutin som signalerar sömn till barnets hjärna.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Riktlinjer för säker sömn (SIDS-förebyggande)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP-rekommendationer för säker sömn — ryggläge, fast underlag, samsovning i rummet och mer.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Förstå vakenperioder';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Hur man tajmar tupplurar efter åldersanpassade vakenperioder för att förhindra övertrötthet och nattvak.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Varsamma sömnträningsmetoder';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Översikt av Ferber-metoden, fading-metoden och metoder utan gråt — fördelar, nackdelar och hur man väljer.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Lugna gråt';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karps 5 S för att lugna';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle (linda), Side/Stomach (sida/mage), Shush (hysch), Swing (gunga), Suck (suga) — den beprövade metoden för att snabbt lugna en gnällig nyfödd.';

  @override
  String get helpfulVideosSwaddleTitle => 'Hur man lindar en nyfödd';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Korrekt lindningsteknik som håller barnet ombonat, säkert och sovande längre utan att lossna.';

  @override
  String get helpfulVideosColicTitle => 'Förstå kolik';

  @override
  String get helpfulVideosColicDescription =>
      'Vad kolik är, vad som orsakar det och evidensbaserade strategier som kan hjälpa till att minska intensiv gråt.';

  @override
  String get helpfulVideosBabywearingTitle => 'Bära barnet för att lugna gråt';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Hur bärande minskar gråt, stöder utveckling och låter dig ha händerna fria.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Första maten';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Börja med fast föda vid 6 månader';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Tecken på redohet för fast föda, vad man ska erbjuda först och hur man introducerar nya smaker säkert.';

  @override
  String get helpfulVideosBlwTitle => 'Guide till Baby-Led Weaning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introduktion till BLW — att erbjuda mjuk plockmat från start istället för puréer, och hur man gör det säkert.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Indisk första mat för barn';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, linsvatten, ragi-gröt och andra traditionella indiska maträtter perfekta för nybörjare.';

  @override
  String get helpfulVideosAllergensTitle => 'Introducera allergener säkert';

  @override
  String get helpfulVideosAllergensDescription =>
      'Hur och när man introducerar de vanligaste allergenerna (jordnötter, ägg, mejeri, fisk) för att minska allergirisken.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Varje förälder känner sig överväldigad ibland.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Du behöver inte vara perfekt — bara närvarande.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Att be om hjälp är ett tecken på styrka.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Ditt barn vet att du älskar dem.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Denna fas kommer att gå över.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Vila när du kan.';

  @override
  String get reassuranceMsgYouAreEnough => 'Du räcker till.';

  @override
  String get reassuranceMsgTrustInstincts => 'Lita på din instinkt.';

  @override
  String get reassuranceMsgOkayToCry => 'Det är okej att gråta också.';

  @override
  String get reassuranceMsgNotAlone => 'Du är inte ensam.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Att du är orolig betyder att du är en bra förälder.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Framsteg framför perfektion — varje dag.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Gratis mentalvårdshjälplinje dygnet runt — ring när som helst, dag eller natt.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Gratis psykologisk rådgivning — mån–lör, 08:00 till 22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Stödlinje';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Emotionellt stöd och självmordsprevention — mån–fre, 08:00 till 22:00.';

  @override
  String get reassuranceAppBarTitle => 'Du gör ett fantastiskt jobb';

  @override
  String get reassuranceSupportHelplinesTitle => 'Support-hjälplinjer';

  @override
  String get reassuranceMoreRemindersTitle => 'Fler påminnelser';

  @override
  String get reassuranceReminderForYouLabel => 'EN PÅMINNELSE TILL DIG';

  @override
  String get reassuranceTapForNextLabel => 'Tryck för nästa mallkontext';

  @override
  String get reassuranceBreathingExerciseTitle => 'Andningsövning';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      '4-4-4 box-andning för att lugna nervsystemet';

  @override
  String get reassuranceReadyLabel => 'Redo';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Andas in';

  @override
  String get reassuranceBreathPhaseHold => 'Håll';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Andas ut';

  @override
  String get reassuranceBreathPhaseRest => 'Vila';

  @override
  String get reassuranceBreathChipIn => 'In';

  @override
  String get reassuranceBreathChipHold => 'Håll';

  @override
  String get reassuranceBreathChipOut => 'Ut';

  @override
  String get reassuranceStopExerciseButton => 'Stoppa övning';

  @override
  String get reassuranceStartBreathingButton => 'Starta andning';

  @override
  String get reassuranceCallButton => 'Ring';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cykler slutförda: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Kunde inte öppna uppringaren för $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Vattenlogg';

  @override
  String get waterTrackerAppBarSubtitle => 'Håll dig hydrerad.';

  @override
  String get waterTrackerTodaysLogTitle => 'Dagens logg';

  @override
  String get waterTrackerErrorLoadingData => 'Fel vid laddning av data';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'av ${goal}ml mål';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Snabblägg till';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Kunde inte spara — kontrollera din anslutning och försök igen.';

  @override
  String get vaccinationAgeBirth => 'Födsel';

  @override
  String get vaccinationAge6Weeks => '6 veckor';

  @override
  String get vaccinationAge10Weeks => '10 veckor';

  @override
  String get vaccinationAge14Weeks => '14 veckor';

  @override
  String get vaccinationAge6Months => '6 månader';

  @override
  String get vaccinationAge9Months => '9 månader';

  @override
  String get vaccinationAge12Months => '12 månader';

  @override
  String get vaccinationAge15Months => '15 månader';

  @override
  String get vaccinationAge18Months => '18 månader';

  @override
  String get vaccinationAge2Years => '2 år';

  @override
  String get vaccinationAge4To6Years => '4–6 år';

  @override
  String get vaccinationScheduleTitle => 'Vaccinationsschema';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Följ vaccinationsmilstolpar.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Ställ in barnuppgifter först';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Lägg till barnets födelsedatum så att vi kan skapa ett personligt vaccinationsschema.';

  @override
  String get vaccinationAppBarTitle => 'Vaccination';

  @override
  String get vaccinationAppBarSubtitle =>
      'Logga barnets vacciner och håll dig skyddad';

  @override
  String get vaccinationOnTrackTitle => 'Du är på rätt spår';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vacciner är försenade',
      one: '1 vaccin är försenat',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Inga vacciner försenade just nu.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Vänligen rådfråga din barnläkare.';

  @override
  String get vaccinationGivenLabel => 'vacciner givna';

  @override
  String get vaccinationCompletedLabel => 'Slutförd';

  @override
  String get vaccinationAgeGroupsTitle => 'Åldersgrupper';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Logga vacciner efter ålder';

  @override
  String get vaccinationSearchHint => 'Sök vacciner eller sjukdomar...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Inga vacciner i denna åldersgrupp.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Inga matchningar för \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Förfaller den';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'KLAR';

  @override
  String get vaccinationStatusOverdue => 'FÖRSENAD';

  @override
  String get vaccinationStatusUpcoming => 'Kommande';

  @override
  String get vaccinationNotesLabel => 'Anteckningar';

  @override
  String get vaccinationAddNoteLabel => 'Lägg till anteckning';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title avmarkerad';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title markerad som klar';
  }

  @override
  String get vaccinationUndoButton => 'Ångra';

  @override
  String get vaccinationMarkDoneButton => 'Markera som klar';

  @override
  String get vaccinationStatusCompleted => 'Slutförd';

  @override
  String get vaccinationStatusDueNow => 'Förfaller nu';
}
