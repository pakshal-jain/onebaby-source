// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Avslutte appen?';

  @override
  String get shellExitAppBody => 'Er du sikker på at du vil avslutte OneBaby?';

  @override
  String get shellCancelButton => 'Avbryt';

  @override
  String get shellExitButton => 'Avslutt';

  @override
  String get shellNavHome => 'Hjem';

  @override
  String get shellNavCry => 'Gråt';

  @override
  String get shellNavSleep => 'Søvn';

  @override
  String get shellNavRemind => 'Påminnelse';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI-BABYPLEIE FOR SMARTERE FORELDRESKAP';

  @override
  String get splashLoading => 'LASTER...';

  @override
  String get toolCryAnalyzerTitle => 'Gråtanalyse';

  @override
  String get toolCryAnalyzerDescription =>
      'Finn ut hva babyens gråt betyr ved hjelp av AI.';

  @override
  String get toolSleepPredictionTitle => 'Søvnprediksjon';

  @override
  String get toolSleepPredictionDescription =>
      'AI-drevet forutsigelse av neste sovevindu.';

  @override
  String get toolTrackerTitle => 'Logg';

  @override
  String get toolTrackerDescription =>
      'Mating, søvn, bleieskift, vekstkurver og oppsummering.';

  @override
  String get toolVaccinationTitle => 'Vaksinasjonslogg';

  @override
  String get toolVaccinationDescription => 'Vaksinasjonsprogram og oppfølging.';

  @override
  String get toolDietChartTitle => 'Kostholdsplan';

  @override
  String get toolDietChartDescription =>
      'Alderspassende matintroduksjon og kostholdsplaner.';

  @override
  String get toolUsefulTipsTitle => 'Nyttige tips';

  @override
  String get toolUsefulTipsDescription =>
      'Evidensbaserte foreldretips organisert etter alder.';

  @override
  String get toolMythbustersTitle => 'Myteknuser';

  @override
  String get toolMythbustersDescription =>
      'Avkreft vanlige myter om babypleie.';

  @override
  String get toolHealthRecordsTitle => 'Helsejournal';

  @override
  String get toolHealthRecordsDescription =>
      'Elektronisk helsejournal for babyen din.';

  @override
  String get toolRemindersTitle => 'Påminnelser';

  @override
  String get toolRemindersDescription =>
      'Planlegg og administrer påminnelser for babyen.';

  @override
  String get toolSoundsTitle => 'Lyder';

  @override
  String get toolSoundsDescription =>
      'Beroligende hvit støy og vuggeviser for babyen.';

  @override
  String get toolCommunityChatTitle => 'Fellesskapschat';

  @override
  String get toolCommunityChatDescription =>
      'Kontakt og del erfaringer med andre foreldre.';

  @override
  String get toolMemoriesTitle => 'Minner';

  @override
  String get toolMemoriesDescription => 'Fang milepæler og dyrebare øyeblikk.';

  @override
  String get toolMilestonesTitle => 'Milepæler';

  @override
  String get toolMilestonesDescription =>
      'Feir hvert lille skritt (første smil, sitte, krabbe...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Tilgjengelige funksjoner';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count tilpassede moduler';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Ingen moduler samsvarte med \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Alle verktøy';

  @override
  String get allToolsScreenSubtitle =>
      'Utforsk snarveier og tilpassede\nforeldrefunksjoner.';

  @override
  String get allToolsSearchHint => 'Søk etter snarveier...';

  @override
  String get allToolsUtilityTag => 'VERKTØY';

  @override
  String get milestonesScreenTitle => 'Milepæler';

  @override
  String get milestonesScreenSubtitle => 'Feir hvert lille skritt ❤';

  @override
  String get milestoneProgressHeading => 'Milepælsfremgang';

  @override
  String get milestonesHeroTitle => 'Spor babyens spesielle øyeblikk';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Milepæler oppnådd';

  @override
  String get milestonesNoNeedToTypeTitle => 'Du trenger ikke skrive!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Bare trykk når det skjer. Vi lagrer datoen for deg.';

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
      other: '$days dager gammel',
      one: '1 dag gammel',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks uker gammel',
      one: '1 uke gammel',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months måneder gammel',
      one: '1 måned gammel',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years år gammel',
      one: '1 år gammel',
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
      other: '$months måneder',
      one: '1 måned',
    );
    return '$_temp0 $_temp1 gammel';
  }

  @override
  String get milestoneNotYetLabel => 'Ikke ennå';

  @override
  String get milestoneMarkAsDoneButton => 'Marker som fullført';

  @override
  String get milestoneFirstSmileTitle => 'Første smil';

  @override
  String get milestoneFirstSmileSubtitle => 'Smiler for første gang';

  @override
  String get milestoneFirstLaughTitle => 'Første latter';

  @override
  String get milestoneFirstLaughSubtitle => 'Ler høyt';

  @override
  String get milestoneRollsOverTitle => 'Ruller rundt';

  @override
  String get milestoneRollsOverSubtitle => 'Ruller fra mage til rygg';

  @override
  String get milestoneFirstSitTitle => 'Sitter selv';

  @override
  String get milestoneFirstSitSubtitle => 'Sitter uten støtte';

  @override
  String get milestoneFirstCrawlTitle => 'Første krabbing';

  @override
  String get milestoneFirstCrawlSubtitle => 'Krabbing på hender og knær';

  @override
  String get milestoneFirstStandTitle => 'Står selv';

  @override
  String get milestoneFirstStandSubtitle => 'Står med støtte';

  @override
  String get milestoneWaveByeTitle => 'Vinker hade';

  @override
  String get milestoneWaveByeSubtitle => 'Vinker hade';

  @override
  String get milestoneFirstClapTitle => 'Første klapp';

  @override
  String get milestoneFirstClapSubtitle => 'Klapper med hendene';

  @override
  String get milestoneFirstWordTitle => 'Første ord';

  @override
  String get milestoneFirstWordSubtitle => 'Sier sitt første ord';

  @override
  String get milestoneFirstStepsTitle => 'Første skritt';

  @override
  String get milestoneFirstStepsSubtitle => 'Går uten støtte';

  @override
  String get trackerAppBarTitle => 'Baby-tracker';

  @override
  String get trackerAppBarSubtitle => 'Spor  ·  Pleie  ·  Vekst';

  @override
  String get trackerLogsButton => 'Logger';

  @override
  String get trackerUndoButton => 'ANGRE';

  @override
  String get trackerSectionFeed => 'MATING';

  @override
  String trackerCountToday(int count) {
    return '$count i dag';
  }

  @override
  String get trackerBreastfeedingHeading => 'Amming';

  @override
  String get trackerBottleSolidHeading => 'Flaske og fast føde';

  @override
  String get updateRequiredTitle => 'Oppdater One Baby';

  @override
  String get updateRequiredBody =>
      'Denne versjonen er utdatert. Oppdater for å fortsette å bruke One Baby — det tar bare et øyeblikk.';

  @override
  String get updateRequiredButton => 'Oppdater nå';

  @override
  String get updateRequiredStoreError =>
      'Butikken kunne ikke åpnes. Søk etter One Baby i Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Amming\nVenstre';

  @override
  String get trackerBreastfeedingRight => 'Amming\nHøyre';

  @override
  String get trackerTapToStop => 'Trykk for å stoppe';

  @override
  String get trackerTapToStart => 'Trykk for å starte';

  @override
  String get trackerTapToLog => 'Trykk for å logge';

  @override
  String get trackerLabelBottle => 'Flaske';

  @override
  String get trackerLabelSolidFood => 'Fast føde';

  @override
  String get trackerLabelSolid => 'Fast føde';

  @override
  String get trackerLabelDiaper => 'Bleie';

  @override
  String get trackerLabelSleep => 'Søvn';

  @override
  String get trackerLabelPump => 'Pumping';

  @override
  String get trackerLabelTemperature => 'Temperatur';

  @override
  String get trackerPumpUppercase => 'PUMPING';

  @override
  String get trackerPumpingInProgress => 'PUMPER...';

  @override
  String get trackerDiaperUppercase => 'BLEIE';

  @override
  String get trackerSleepUppercase => 'SØVN';

  @override
  String get trackerAwake => 'Våken';

  @override
  String get trackerSleepingEllipsis => 'Sover...';

  @override
  String get trackerBabyIsSleepingNow => 'Babyen sover nå';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Babyen er våken nå';

  @override
  String get trackerStartSleepButton => 'Start søvn';

  @override
  String get trackerStopSleepButton => 'Stopp søvn';

  @override
  String get trackerGrowthUppercase => 'VEKST';

  @override
  String get trackerGrowthMetricWeight => 'Vekt';

  @override
  String get trackerGrowthMetricHeight => 'Høyde';

  @override
  String get trackerGrowthMetricHead => 'Hode';

  @override
  String get trackerHeadCircumference => 'Hodeomkrets';

  @override
  String get trackerLatestEntry => 'Siste oppføring';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATUR';

  @override
  String get trackerTempStatusLow => 'Lav';

  @override
  String get trackerTempStatusHigh => 'Høy';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Våt';

  @override
  String get trackerDiaperDirty => 'Skitten';

  @override
  String get trackerDiaperMixed => 'Begge deler';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label logget';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'For kort til å logge — søvn forkastet';

  @override
  String get trackerLogSyncFailedError =>
      'Bare lagret på denne enheten — sjekk tilkoblingen din og prøv å synkronisere igjen.';

  @override
  String get trackerSleepStarted => 'Søvn startet';

  @override
  String get trackerPumpStarted => 'Pumping startet';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Bryst $side startet';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Bryst $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Pumpingsøkt';

  @override
  String get trackerSleepStreamLabel => 'Søvnøkt';

  @override
  String get trackerStopButton => 'STOPP';

  @override
  String get trackerLogAFeedTitle => 'Logg mating';

  @override
  String get trackerPickLoggingCategory => 'Velg en loggkategori';

  @override
  String get trackerStartLeft => 'Start venstre';

  @override
  String get trackerStartRight => 'Start høyre';

  @override
  String get trackerEnterVolume => 'Angi volum';

  @override
  String get trackerFoodName => 'Matnavn';

  @override
  String get trackerBottleFeedTitle => 'Flaskemating';

  @override
  String get trackerHowMuchDidBabyDrink => 'Hvor mye drakk babyen?';

  @override
  String get trackerCancelButton => 'Avbryt';

  @override
  String get trackerManualFeedTitle => 'Legg til måltid';

  @override
  String get trackerManualFeedSubtitle =>
      'Registrer et måltid som allerede skjedde';

  @override
  String get trackerStartOrManualSubtitle => 'Hvordan vil du registrere dette?';

  @override
  String get trackerStartTimerLabel => 'Start tidtaker';

  @override
  String get trackerStartTimerHint => 'Følg live fra nå';

  @override
  String get trackerEnterManuallyLabel => 'Skriv inn manuelt';

  @override
  String get trackerEnterManuallyHint => 'Allerede skjedd – velg tidspunkt';

  @override
  String get trackerManualPumpTitle => 'Legg til pumping';

  @override
  String get trackerManualPumpSubtitle =>
      'Registrer en pumpeøkt som allerede skjedde';

  @override
  String get trackerManualSleepTitle => 'Legg til søvn';

  @override
  String get trackerManualSleepSubtitle =>
      'Registrer en lur som allerede skjedde';

  @override
  String trackerManualStartedAt(String time) {
    return 'Startet $time';
  }

  @override
  String get trackerManualToday => 'I dag';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registrer';

  @override
  String get trackerManualDurationError =>
      'Angi en varighet mellom 1 og 1440 minutter';

  @override
  String get trackerSaveDataButton => 'Lagre data';

  @override
  String get trackerEnterVolumeRangeError => 'Angi et volum mellom 1 og 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Fast føde';

  @override
  String get trackerWhatDidBabyEat => 'Hva spiste babyen?';

  @override
  String get trackerSolidFoodHint => 'f.eks. Most banan, grøt';

  @override
  String get trackerSaveLogButton => 'Lagre logg';

  @override
  String get trackerDiaperChangeTitle => 'Bleieskift';

  @override
  String get trackerWhatKindWasIt => 'Hvilken type var det?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Pumpingsøkt fullført';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Hvor mye pumpet du? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Hopp over volum';

  @override
  String get trackerConfirmSaveButton => 'Bekreft lagring';

  @override
  String get trackerLogGrowthTitle => 'Logg vekst';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Hvilket mål legger du til?';

  @override
  String get trackerSaveButton => 'Lagre';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Angi $metric mellom $lo og $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Logg temperatur';

  @override
  String get trackerWhatsBabysTemperature => 'Hva er babyens temperatur?';

  @override
  String get trackerLogTemperatureButton => 'Logg temperatur';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Angi en temperatur mellom $lo og $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Gråtanalyse';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Forstå babyens gråt med AI-innsikt';

  @override
  String get homeSlideCryAnalyzerButton => 'Analyser nå';

  @override
  String get homeSlideHealthRecordTitle => 'Babyens helsejournal';

  @override
  String get homeSlideTrackerTitle => 'Baby-tracker';

  @override
  String get homeQuickToolDietChart => 'Kostholdsplan';

  @override
  String get homeQuickToolSounds => 'Lyder';

  @override
  String get homeQuickToolVaccination => 'Vaksinasjon';

  @override
  String get homeQuickToolCommunity => 'Fellesskap';

  @override
  String get homeQuickToolMilestones => 'Milepæler';

  @override
  String get homeQuickToolMemories => 'Minner';

  @override
  String get homeGreetingHello => 'Hei,';

  @override
  String get homeDefaultBabyName => 'Babyen din';

  @override
  String get homeWelcomeGreeting => 'Velkommen 👋';

  @override
  String get homeSleepPredictionTitle => 'Søvnprediksjon';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Forutsi babyens neste sovevindu med nøyaktighet.';

  @override
  String get homeViewSleepPredictionButton => 'Se søvnprediksjon';

  @override
  String get homeSmartToolsSectionTitle => 'SMARTE VERKTØY';

  @override
  String get homeSectionViewAll => 'Se alle';

  @override
  String get homeTodaysRhythmTitle => 'Dagens rytme';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'HURTIGLOGG';

  @override
  String get homeQuickLogFeedTitle => 'Mating';

  @override
  String get homeQuickLogSleepTitle => 'Søvn';

  @override
  String get homeQuickLogPumpTitle => 'Pumping';

  @override
  String get homeQuickLogDiaperTitle => 'Bleie';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ganger',
      one: '1 gang',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lurer',
      one: '1 lur',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Dagens tips';

  @override
  String get homeOpenFullTrackerButton => 'Åpne full tracker →';

  @override
  String get homeLogAFeedSheetTitle => 'Logg mating';

  @override
  String get homeFeedOptionBreastLeft => 'Amming — Venstre';

  @override
  String get homeFeedLabelBreastLeft => 'Bryst Venstre';

  @override
  String get homeFeedOptionBreastRight => 'Amming — Høyre';

  @override
  String get homeFeedLabelBreastRight => 'Bryst Høyre';

  @override
  String get homeFeedOptionBottle => 'Flaske — angi ml';

  @override
  String get homeBottleFeedSheetTitle => 'Flaskemating';

  @override
  String get homeFeedLabelBottle => 'Flaske';

  @override
  String get homeFeedOptionSolid => 'Fast føde — angi navn';

  @override
  String get homeSolidFoodSheetTitle => 'Fast føde';

  @override
  String get homeSolidFoodHint => 'f.eks. Most banan';

  @override
  String get homeFeedLabelSolid => 'Fast føde';

  @override
  String get homeLogPumpingSheetTitle => 'Logg pumping';

  @override
  String get homePumpLabel => 'Pumping';

  @override
  String get homeLogDiaperSheetTitle => 'Logg bleieskift';

  @override
  String get homeDiaperKindWet => 'Våt';

  @override
  String get homeDiaperKindDirty => 'Skitten';

  @override
  String get homeDiaperKindMixed => 'Begge deler';

  @override
  String get homeDiaperLabel => 'Bleie';

  @override
  String get homeAmountVolumeError => 'Angi et volum mellom 1 og 500 ml';

  @override
  String get homeGenericSaveButton => 'Lagre';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note logget';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label logget';
  }

  @override
  String get homeTipDailyRoutine =>
      'Følg en kveldsrutine for å hjelpe babyen med å sovne raskere.';

  @override
  String get homeTipTummyTime =>
      'Magetid mens babyen er våken bygger sterke nakke- og skuldermuskler.';

  @override
  String get homeTipHungerCues =>
      'Svar på tidlige sultsignaler — søking og suging på hender kommer før gråt.';

  @override
  String get homeTipDimRoom =>
      'Et rolig, dempet rom om natten hjelper babyen å lære forskjell på dag og natt.';

  @override
  String get homeTipTalkSing =>
      'Snakk og syng til babyen ofte — det bygger språkkunnskaper fra dag én.';

  @override
  String get homeTipBurping =>
      'Rap babyen halvveis gjennom og etter hver mating for å redusere luft i magen.';

  @override
  String get homeTipWakeWindows =>
      'Følg med på våkentid: en overtrøtt baby har vanskeligere for å sovne.';

  @override
  String get homeTipSkinToSkin =>
      'Hud-mot-hud-kontakt beroliger babyen og hjelper med å regulere temperaturen.';

  @override
  String get homeTipSterilise =>
      'Steriliser flasker og vask hendene før hver mating.';

  @override
  String get homeTipWetDiapers =>
      'Spor våte bleier — 6 eller flere om dagen betyr vanligvis at babyen får nok mat.';

  @override
  String get homeTipCereal =>
      'Tilsett aldri korn i flasken med mindre barnelegen anbefaler det.';

  @override
  String get homeTipReadDaily =>
      'Les for babyen daglig — selv nyfødte elsker rytmen i stemmen din.';

  @override
  String get homeTipOneFoodAtATime =>
      'Introduser én ny matvare om gangen og vent 3 dager før neste.';

  @override
  String get homeTipBareCrib =>
      'Hold sengen ryddig: ingen puter, tepper eller leker for trygg søvn.';

  @override
  String get bottomNavHome => 'Hjem';

  @override
  String get bottomNavCry => 'Gråt';

  @override
  String get bottomNavQuickLog => 'Hurtiglogg';

  @override
  String get bottomNavReminders => 'Påminnelser';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber => 'Angi et gyldig 10-sifret mobilnummer';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Kode sendt til +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Angi koden';

  @override
  String get phoneOtpLoginTitle => 'Logg inn med telefon';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Vi sendte en 6-sifret kode til +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Vi sender deg en 6-sifret kode for å verifisere nummeret ditt.';

  @override
  String get phoneOtpMobileNumberHint => 'Mobilnummer';

  @override
  String get phoneOtpSendCodeButton => 'Send kode';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifiser og fortsett';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Send koden på nytt om ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Send koden på nytt';

  @override
  String get phoneOtpChangeNumberButton => 'Endre nummer';

  @override
  String get authEnterEmailFirst =>
      'Skriv inn e-postadressen din ovenfor, og trykk deretter på Glemt passord.';

  @override
  String get authResetLinkSentIfExists =>
      'Hvis en konto finnes for denne e-posten, er en tilbakestillingslenke sendt.';

  @override
  String get authResetEmailFailed =>
      'Kunne ikke sende e-post for tilbakestilling. Prøv igjen.';

  @override
  String get authYourNameLabel => 'Navnet ditt';

  @override
  String get authYourNameHint => 'f.eks. Ola Nordmann';

  @override
  String get authNameRequiredError => 'Navn er påkrevd';

  @override
  String get authEmailAddressLabel => 'E-postadresse';

  @override
  String get authEmailAddressHint => 'deg@eksempel.no';

  @override
  String get authEmailRequiredError => 'E-post er påkrevd';

  @override
  String get authEmailInvalidError => 'Angi en gyldig e-post';

  @override
  String get authPasswordLabel => 'Passord';

  @override
  String get authPasswordHint => 'Min. 6 tegn';

  @override
  String get authPasswordRequiredError => 'Passord er påkrevd';

  @override
  String get authPasswordTooShortError => 'Passordet må være minst 8 tegn';

  @override
  String get authPasswordComplexityError =>
      'Passordet må inneholde en bokstav og et tall';

  @override
  String get authForgotPasswordLink => 'Glemt passord?';

  @override
  String get authSignInButton => 'Logg inn';

  @override
  String get authSignUpButton => 'Registrer deg';

  @override
  String get authOrContinueWith => 'eller fortsett med';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Har du ikke en konto? ';

  @override
  String get authHaveAccountPrompt => 'Har du allerede en konto? ';

  @override
  String get authContinueAsDemo => 'Fortsett som demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Google-innlogging utilgjengelig — mangler konfigurasjon.';

  @override
  String get authGoogleSignInFailed =>
      'Google-innlogging mislyktes. Prøv igjen.';

  @override
  String get authAppleSignInFailed => 'Apple-innlogging mislyktes. Prøv igjen.';

  @override
  String get babyDetailsPhotoPickerError => 'Kunne ikke åpne bildevelger';

  @override
  String get babyDetailsSelectDobError => 'Vennligst velg babyens fødselsdato';

  @override
  String get babyDetailsSelectGenderError => 'Vennligst velg babyens kjønn';

  @override
  String get babyDetailsDefaultBabyName => 'Babyen din';

  @override
  String get babyDetailsSaveError => 'Kunne ikke lagre. Prøv igjen.';

  @override
  String get babyDetailsAppBarTitle => 'Fortell oss om babyen din';

  @override
  String get babyDetailsAppBarSubtitle =>
      'La oss tilpasse reisen for den lille';

  @override
  String get babyDetailsNameLabel => 'Babynavn (valgfritt)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Fødselsdato';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Velg dato';

  @override
  String get babyDetailsGenderLabel => 'Kjønn';

  @override
  String get babyDetailsGenderBoy => 'Gutt';

  @override
  String get babyDetailsGenderGirl => 'Jente';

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
  String get babyDetailsDimensionsLabel => 'Mål';

  @override
  String get babyDetailsOptionalTag => '(valgfritt)';

  @override
  String get babyDetailsHeightLabel => 'Høyde';

  @override
  String get babyDetailsWeightLabel => 'Vekt';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Hodeomkrets';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Lagre alle detaljer';

  @override
  String get babyDetailsSkipButton => 'Hopp over foreløpig';

  @override
  String get languageChooseYourLanguageTitle => 'Velg språk';

  @override
  String get languageChangeAnytimeInSettings =>
      'Du kan endre dette når som helst i Innstillinger.';

  @override
  String get languageSearchHint => 'Søk etter språk';

  @override
  String get languageNoLanguagesFound => 'Ingen språk funnet';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Prøv å søke med andre nøkkelord';

  @override
  String get languageRecommendedSectionTitle => 'ANBEFALT';

  @override
  String get languageIndianLanguagesSectionTitle => 'INDISKE SPRÅK';

  @override
  String languageCountLanguages(int count) {
    return '$count språk';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LANDSSPRÅK';

  @override
  String languageCountCountries(int count) {
    return '$count land';
  }

  @override
  String get languageShowLess => 'Vis mindre';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count flere språk';
  }

  @override
  String get languageIndianLanguagesLabel => 'Indiske språk';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count flere land';
  }

  @override
  String get languageCountryLanguagesLabel => 'Landsspråk';

  @override
  String get languageContinueButton => 'Fortsett';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Flere indiske språk';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Flere indiske språk vil bli tilgjengelige snart!';

  @override
  String get languageMoreCountriesDialogTitle => 'Flere land';

  @override
  String get languageMoreCountriesDialogBody =>
      'Flere land vil bli tilgjengelige snart!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dashbord';

  @override
  String get adminTabUsers => 'Brukere';

  @override
  String get adminTabMessages => 'Meldinger';

  @override
  String get adminTabPrompts => 'Prompter';

  @override
  String get adminTabSamples => 'Eksempler';

  @override
  String get adminTabTools => 'Verktøy';

  @override
  String get adminPanelTitle => 'Admin-panel';

  @override
  String get adminNoAccessTitle => 'Ingen tilgang';

  @override
  String get adminAccessRequiredBody => 'Admin-tilgang kreves';

  @override
  String get adminStatTotalUsers => 'Totalt antall brukere';

  @override
  String get adminStatActiveUsers => 'Aktive brukere';

  @override
  String get adminStatMessages => 'Meldinger';

  @override
  String get adminStatCryAnalyses => 'Gråtanalyse';

  @override
  String get adminStatPrompts => 'Prompter';

  @override
  String get adminStatCrySamples => 'Gråteksempler';

  @override
  String get adminDashboardHeading => 'Admin-dashbord';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Oversikt over One Baby-plattformen';

  @override
  String get adminPlatformStatsHeading => 'Plattformstatistikk';

  @override
  String get adminSearchUsersHint => 'Søk etter brukere...';

  @override
  String get adminFilterAll => 'Alle';

  @override
  String get adminFilterAdmins => 'Administratorer';

  @override
  String get adminFilterUsers => 'Brukere';

  @override
  String get adminFilterBanned => 'Utestengte';

  @override
  String get adminNoUsersFound => 'Ingen brukere funnet';

  @override
  String adminErrorWithMessage(String message) {
    return 'Feil: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Slett bruker';

  @override
  String adminDeleteUserBody(String name) {
    return 'Slette $name? Dette kan ikke angres.';
  }

  @override
  String get adminCancelButton => 'Avbryt';

  @override
  String get adminDeleteButton => 'Slett';

  @override
  String get adminUnknownLabel => 'Ukjent';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Utestengt';

  @override
  String get adminMakeAdminAction => 'Gjør til admin';

  @override
  String get adminRemoveAdminAction => 'Fjern admin';

  @override
  String get adminUnbanUserAction => 'Opphev utestengelse';

  @override
  String get adminBanUserAction => 'Utesteng bruker';

  @override
  String adminSelectedCount(int count) {
    return '$count valgt';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count meldinger';
  }

  @override
  String get adminSelectAction => 'Velg';

  @override
  String get adminNoMessages => 'Ingen meldinger';

  @override
  String get adminDeleteMessageTitle => 'Slett melding';

  @override
  String get adminDeleteMessageBody =>
      'Slette denne meldingen? Dette kan ikke angres.';

  @override
  String get adminDeleteMessagesTitle => 'Slett meldinger';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Slette $count meldinger?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Bruker';

  @override
  String adminPromptsCount(int count) {
    return '$count prompter';
  }

  @override
  String get adminNewButton => 'Ny';

  @override
  String get adminNoPrompts => 'Ingen prompter';

  @override
  String get adminEditPromptTitle => 'Rediger prompt';

  @override
  String get adminNewPromptTitle => 'Ny prompt';

  @override
  String get adminNameFieldLabel => 'Navn';

  @override
  String get adminContentFieldLabel => 'Innhold';

  @override
  String get adminSaveButton => 'Lagre';

  @override
  String get adminDeletePromptTitle => 'Slett prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Slette \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'denne prompten';

  @override
  String get adminUntitledLabel => 'Uten tittel';

  @override
  String get adminBadgeActive => 'Aktiv';

  @override
  String adminSamplesCount(int count) {
    return '$count eksempler';
  }

  @override
  String get adminNoCrySamples => 'Ingen gråteksempler';

  @override
  String get adminEditSampleTitle => 'Rediger eksempel';

  @override
  String get adminNewCrySampleTitle => 'Nytt gråteksempel';

  @override
  String get adminLabelFieldHint => 'Etikett (f.eks. Sult)';

  @override
  String get adminAudioUrlFieldLabel => 'Lyd-URL';

  @override
  String get adminNotesFieldLabel => 'Notater';

  @override
  String get adminDeleteSampleTitle => 'Slett eksempel';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Slette \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'dette eksempelet';

  @override
  String get adminToggleToolVisibilityBody =>
      'Endre synlighet for verktøy for alle brukere';

  @override
  String get adminHiddenToolsSaved => 'Skjulte verktøy lagret';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Kunne ikke lagre skjulte verktøy: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Gråtanalyse';

  @override
  String get adminDefaultToolSleepTracker => 'Søvn-tracker';

  @override
  String get adminDefaultToolDailyTracker => 'Daglig tracker';

  @override
  String get adminDefaultToolVaccination => 'Vaksinasjon';

  @override
  String get adminDefaultToolReminders => 'Påminnelser';

  @override
  String get adminDefaultToolMemories => 'Minner';

  @override
  String get adminDefaultToolCommunity => 'Fellesskap';

  @override
  String get adminDefaultToolSoothingSounds => 'Beroligende lyder';

  @override
  String get adminDefaultToolTipsAdvice => 'Tips og råd';

  @override
  String get adminDefaultToolWaterTracker => 'Vanntracker';

  @override
  String get notificationsScreenTitle => 'Varsler';

  @override
  String get notificationsTimeJustNow => 'Akkurat nå';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}t siden';
  }

  @override
  String get notificationsTimeYesterday => 'I går';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}u siden';
  }

  @override
  String get notificationsEmptyTitle => 'Ingen varsler ennå';

  @override
  String get notificationsEmptyBody =>
      'Du er oppdatert! Vi gir deg beskjed om påminnelser, milepæler og nyttige tips.';

  @override
  String get notificationsSetReminderButton => 'Sett en påminnelse';

  @override
  String get notificationsErrorTitle => 'Kunne ikke laste inn varsler';

  @override
  String get notificationsErrorBody => 'Sjekk tilkoblingen og prøv igjen.';

  @override
  String get notificationsTryAgainButton => 'Prøv igjen';

  @override
  String get communityScreenTitle => 'Fellesskap';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 måneder';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 måneder';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 måneder';

  @override
  String get communityCategorySleep => 'Søvn';

  @override
  String get communityLoadError => 'Kunne ikke laste inn fellesskap';

  @override
  String get communityComposerHint => 'Skriv noe...';

  @override
  String get communityPostFailed => 'Kunne ikke poste — prøv igjen';

  @override
  String get communityHideReplies => 'Skjul svar';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se $count svar til',
      one: 'Se 1 svar til',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Forelder';

  @override
  String get communityMenuDelete => 'Slett innlegg';

  @override
  String get communityMenuReport => 'Rapporter innlegg';

  @override
  String get communityMenuBlock => 'Blokker denne brukeren';

  @override
  String get communityDeleteConfirmTitle => 'Slette dette innlegget?';

  @override
  String get communityReportedToast =>
      'Takk for rapporten. Vi går gjennom innlegget.';

  @override
  String get communityBlockedToast =>
      'Du vil ikke lenger se innlegg fra denne brukeren.';

  @override
  String get communityRulesTitle => 'Fellesskapsregler';

  @override
  String get communityRulesBody =>
      'Dette er et vennlig og støttende sted for foreldre. Ved å publisere godtar du å ikke dele krenkende, hatefullt, seksuelt eller trakasserende innhold, eller spam. Innlegg som bryter disse reglene fjernes, og du kan rapportere eller blokkere alle som bryter dem.';

  @override
  String get communityRulesAgree => 'Jeg godtar';

  @override
  String get communityPostRejected =>
      'Innlegget ditt inneholder språk som ikke er tillatt her. Rediger det og prøv igjen.';

  @override
  String get communityRetryButton => 'Prøv igjen';

  @override
  String get communityEmptyState =>
      'Ingen innlegg ennå. Vær den første til å si hei!';

  @override
  String get searchScreenHint => 'Søk etter verktøy, tips, skjermer...';

  @override
  String get searchEmptyStateTitle => 'Hva leter du etter?';

  @override
  String get searchEmptyStateSubtitle =>
      'Søk etter verktøy, skjermer og nyttige tips på ett sted.';

  @override
  String get searchSuggestionSleep => 'Søvn';

  @override
  String get searchSuggestionFeed => 'Mating';

  @override
  String get searchSuggestionCry => 'Gråt';

  @override
  String get searchSuggestionVaccine => 'Vaksine';

  @override
  String get searchSuggestionSounds => 'Lyder';

  @override
  String get searchSuggestionTips => 'Tips';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Ingen resultater for \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Prøv andre nøkkelord eller bla gjennom alle verktøy.';

  @override
  String get searchBrowseAllToolsButton => 'Bla gjennom alle verktøy';

  @override
  String get searchItemCryAnalyzerTitle => 'Gråtanalyse';

  @override
  String get searchItemCryAnalyzerSubtitle => 'Finn ut hva babyens gråt betyr';

  @override
  String get searchItemSleepTrackerTitle => 'Søvn-tracker';

  @override
  String get searchItemSleepTrackerSubtitle => 'Logg og overvåk hver søvnøkt';

  @override
  String get searchItemSleepAnalysisTitle => 'Søvnanalyse';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Diagrammer og innsikt fra søvndataene dine';

  @override
  String get searchItemSleepPredictionTitle => 'Søvnprediksjon';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI-drevet forutsigelse av neste sovevindu';

  @override
  String get searchItemFeedTrackerTitle => 'Mat-tracker';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Spor flaskemating, fast føde og vann';

  @override
  String get searchItemBreastfeedingTitle => 'Amming';

  @override
  String get searchItemBreastfeedingSubtitle => 'Tid og logg ammeøkter';

  @override
  String get searchItemWaterTrackerTitle => 'Vanntracker';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Overvåk daglig vanninntak og hydrering';

  @override
  String get searchItemVaccinationTitle => 'Vaksinasjon';

  @override
  String get searchItemVaccinationSubtitle =>
      'Vaksinasjonsprogram og oppfølging';

  @override
  String get searchItemDietChartTitle => 'Kostholdsplan';

  @override
  String get searchItemDietChartSubtitle => 'Alderspassende matintroduksjon';

  @override
  String get searchItemMemoriesTitle => 'Minner';

  @override
  String get searchItemMemoriesSubtitle =>
      'Fang milepæler og dyrebare øyeblikk';

  @override
  String get searchItemSoundsTitle => 'Lyder';

  @override
  String get searchItemSoundsSubtitle => 'Hvit støy og vuggeviser for babyen';

  @override
  String get searchItemTipsHelpTitle => 'Tips og hjelp';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Evidensbaserte foreldretips etter alder';

  @override
  String get searchItemMythBustersTitle => 'Myteknuser';

  @override
  String get searchItemMythBustersSubtitle =>
      'Avkreft vanlige myter om babypleie';

  @override
  String get searchItemHelpfulVideosTitle => 'Nyttige videoer';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Kuraterte videoer om mating, søvn og mer';

  @override
  String get searchItemReassuranceTitle => 'Beroligelse';

  @override
  String get searchItemReassuranceSubtitle =>
      'Gode påminnelser for førstegangsforeldre';

  @override
  String get searchItemCommunityTitle => 'Fellesskap';

  @override
  String get searchItemCommunitySubtitle =>
      'Kontakt og del erfaringer med andre foreldre';

  @override
  String get searchItemRemindersTitle => 'Påminnelser';

  @override
  String get searchItemRemindersSubtitle =>
      'Sett egne varsler for mating og medisiner';

  @override
  String get searchItemHealthRecordsTitle => 'Helsejournal';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Kryptert elektronisk helsejournal for babyen';

  @override
  String get searchItemMilestonesTitle => 'Milepæler';

  @override
  String get searchItemMilestonesSubtitle =>
      'Feir hvert lille skritt (første smil, sitte, krabbe...)';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Se og oppdater kontoinnstillingene dine';

  @override
  String get searchItemNotificationsTitle => 'Varsler';

  @override
  String get searchItemNotificationsSubtitle => 'Se alle nylige app-varsler';

  @override
  String get ehrCategoryAll => 'Alle';

  @override
  String get ehrCategoryDoctorVisit => 'Legebesøk';

  @override
  String get ehrCategoryPrescription => 'Resept';

  @override
  String get ehrCategoryAllergy => 'Allergi';

  @override
  String get ehrCategoryLabResults => 'Lab-resultater';

  @override
  String get ehrScreenTitle => 'Helsejournal';

  @override
  String get ehrScreenSubtitle =>
      'Administrer og få sikker tilgang til helseinformasjon';

  @override
  String get ehrAddButton => 'Legg til';

  @override
  String get ehrDataProtectedBanner => 'Dataene dine er beskyttet og kryptert';

  @override
  String get ehrPrivacyFooterTitle => 'Ditt personvern, vår prioritet';

  @override
  String get ehrPrivacyFooterBody =>
      'Vi bruker industristandard kryptering for å holde helseinformasjonen din privat og sikker.';

  @override
  String get ehrDeleteRecordTitle => 'Slette journal?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Fjerne \"$title\"? Dette kan ikke angres.';
  }

  @override
  String get ehrDeleteButton => 'Slett';

  @override
  String get ehrAttachmentFallback => 'Vedlegg';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Ingen samsvarende journaler';

  @override
  String get ehrNoRecordsYetTitle => 'Ingen helsejournaler ennå';

  @override
  String get ehrTryDifferentFilterBody =>
      'Prøv å velge et annet kategorifilter.';

  @override
  String get ehrEmptyStateBody =>
      'Legg til legebesøk, resepter, allergier og lab-resultater slik at de er tilgjengelige ved neste avtale.';

  @override
  String get ehrAddFirstRecordButton => 'Legg til din første journal';

  @override
  String get ehrGalleryPermissionError =>
      'Kunne ikke åpne galleri — sjekk bildetilgang';

  @override
  String get ehrFileTooLargeError => 'Filen er for stor — maks 5 MB';

  @override
  String get ehrPickDocumentError => 'Kunne ikke velge dokument';

  @override
  String get ehrTitleRequiredError => 'Vennligst legg til en tittel';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Vennligst legg ved et dokument eller bilde for $category';
  }

  @override
  String get ehrNewRecordTitle => 'Ny helsejournal';

  @override
  String get ehrEditRecordTitle => 'Rediger journal';

  @override
  String get ehrTitleFieldLabel => 'Tittel';

  @override
  String get ehrTitleFieldHint => 'f.eks. Barnelegekontroll';

  @override
  String get ehrCategoryFieldLabel => 'Kategori';

  @override
  String get ehrDateFieldLabel => 'Dato';

  @override
  String get ehrDetailsFieldLabel => 'Detaljer';

  @override
  String get ehrDetailsFieldHint => 'Notater, dosering, legenavn, osv.';

  @override
  String get ehrAttachmentRequiredLabel => 'Vedlegg (påkrevd)';

  @override
  String get ehrAttachmentOptionalLabel => 'Vedlegg (valgfritt)';

  @override
  String get ehrAttachedFileFallback => 'Vedlagt fil';

  @override
  String get ehrPhotoButton => 'Bilde';

  @override
  String get ehrDocumentButton => 'Dokument';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Ta opp gråt og få AI-drevet innsikt på sekunder.';

  @override
  String get cryAnalyzerConsentTitle => 'AI-drevet gråtanalyse';

  @override
  String get cryAnalyzerConsentBody =>
      'Vi tar opp et kort lydklipp og sender det til vår sikre server, som bruker OpenAI til å analysere gråten.\n\n• Lyden behandles i minnet og lagres aldri\n• Bare resultatet (f.eks. \"Sulten\") beholdes i historikken din\n• Du kan slette historikk når som helst';

  @override
  String get cryAnalyzerConsentCancelButton => 'Avbryt';

  @override
  String get cryAnalyzerConsentContinueButton => 'Fortsett';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Mating logget ✓';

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
      'Tilby mat – bryst eller flaske, det babyen din pleier å få.';

  @override
  String get cryStepsHungry2 =>
      'Se etter sultsignaler, som at babyen leter med munnen eller suger på hendene.';

  @override
  String get cryStepsHungry3 => 'La babyen rape underveis og etter måltidet.';

  @override
  String get cryStepsSleepy1 => 'Demp lyset og hold rommet rolig og stille.';

  @override
  String get cryStepsSleepy2 =>
      'Hold babyen tett inntil deg og vugg forsiktig.';

  @override
  String get cryStepsSleepy3 =>
      'Legg babyen på ryggen når den er trøtt, men fortsatt våken.';

  @override
  String get cryStepsPain1 =>
      'Sjekk bleien og bytt den hvis den er våt eller skitten.';

  @override
  String get cryStepsPain2 =>
      'Hold babyen oppreist for å rape, eller gni magen forsiktig.';

  @override
  String get cryStepsPain3 =>
      'Sørg for at babyen ikke er for varm eller kald, og at klærne ikke strammer.';

  @override
  String get cryStepsAttention1 =>
      'Løft opp babyen og hold den tett inntil deg.';

  @override
  String get cryStepsAttention2 =>
      'Snakk eller syng lavt og se babyen kjærlig i øynene.';

  @override
  String get cryStepsAttention3 =>
      'Er det travelt eller mye støy, gå til et roligere rom.';

  @override
  String get cryStepsUncertain1 =>
      'Hold babyen tett inntil deg og trøst forsiktig.';

  @override
  String get cryStepsUncertain2 =>
      'Sjekk det grunnleggende: bleie, siste måltid og temperatur.';

  @override
  String get cryStepsUncertain3 =>
      'Hvis gråten høres uvanlig ut for babyen din, ring legen.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Mikrofontilgang er slått av. Aktiver den i Innstillinger for å ta opp gråt.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Mikrofontilgang er påkrevd.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Kunne ikke starte opptak. Prøv igjen.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Det var for kort. Ta opp minst noen sekunder med gråt.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Jeg kunne ikke høre gråt — flytt nærmere babyen og prøv igjen.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Noe gikk galt under analysen. Prøv igjen.';

  @override
  String get cryAnalyzerGenericError => 'Noe gikk galt. Prøv igjen.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analyserer...';

  @override
  String get cryAnalyzerTapToRecord => 'Trykk for å ta opp';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Vi er her for å hjelpe deg med å forstå babyen din bedre.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privat';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Dataene dine forblir trygge og sikre';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Pålitelig';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Brukes og elskes av foreldre';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analyser igjen i dag';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Nylige analyser';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SIKKER';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'BESTE GJETT $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BABYEN VIRKER $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Gråten var ikke tydelig nok til å være sikker — bruk dette som et utgangspunkt og stol på instinktene dine.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Kan også være: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Hvis denne gråten fortsetter eller føles uvanlig for babyen din, stol på instinktet ditt og kontakt barnelegen.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Hva du bør gjøre nå';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Logg matingen som følger';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Start søvn i tracker';

  @override
  String get cryAnalyzerFeedbackThanks => 'Takk for tilbakemeldingen!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Var dette riktig?';

  @override
  String get cryAnalyzerListenAgainButton => 'Lytt igjen';

  @override
  String get cryAnalyzerDoneButton => 'Ferdig';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Dette er veiledning, ikke en medisinsk diagnose.  ·  $count igjen i dag';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Dette er veiledning, ikke en medisinsk diagnose.';

  @override
  String get cryAnalyzerTryAgainButton => 'Prøv igjen';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Åpne innstillinger';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'akkurat nå';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}t siden';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}d siden';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Sist matet:';

  @override
  String get memoriesScreenTitle => 'Minner';

  @override
  String get memoriesScreenSubtitle => 'Ta vare på hvert lille øyeblikk ⭐';

  @override
  String get memoriesAddMemoryButton => 'Legg til minne';

  @override
  String get memoriesDeleteConfirmTitle => 'Slette minne?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Fjerne \"$title\"? Dette kan ikke angres.';
  }

  @override
  String get memoriesCancelButton => 'Avbryt';

  @override
  String get memoriesDeleteButton => 'Slett';

  @override
  String get memoriesDeletedToast => 'Minne slettet';

  @override
  String get memoriesDeleteFailedToast => 'Kunne ikke slette minne';

  @override
  String get memoriesSavedToast => 'Minne vakkert lagret!';

  @override
  String get memoriesSaveFailedToast =>
      'Kunne ikke lagre — sjekk tilkoblingen og prøv igjen';

  @override
  String get memoriesRetryButton => 'Prøv igjen';

  @override
  String get memoriesNoMemoriesYet =>
      'Ingen minner fanget ennå. Trykk nedenfor for å starte!';

  @override
  String get memoriesGalleryPermissionError =>
      'Kunne ikke åpne galleri — sjekk bildetilgang';

  @override
  String get memoriesTakePhoto => 'Ta bilde';

  @override
  String get memoriesChooseFromGallery => 'Velg fra galleriet';

  @override
  String get memoriesCameraError =>
      'Kunne ikke åpne kameraet. Du kan velge et bilde fra galleriet i stedet.';

  @override
  String get memoriesTitleRequiredError =>
      'Vennligst legg til en tittel for dette minnet';

  @override
  String get memoriesAddNewMemoryTitle => 'Legg til nytt minne';

  @override
  String get memoriesTapToAddPhoto => 'Trykk for å legge til et bilde';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Bilder lagres sikkert med kontoen din og er kun synlige for deg. Unngå bilder med sensitiv informasjon.';

  @override
  String get memoriesTitleFieldLabel => 'Tittel *';

  @override
  String get memoriesTitleFieldHint => 'f.eks. Første smil, første skritt...';

  @override
  String get memoriesNoteFieldLabel => 'Notat (valgfritt)';

  @override
  String get memoriesNoteFieldHint => 'Beskriv dette spesielle øyeblikket...';

  @override
  String get memoriesSaveMemoryButton => 'Lagre minne';

  @override
  String get memoriesEmptyTitle => 'Legg til ditt første minne';

  @override
  String get memoriesEmptyBody =>
      'Trykk på + knappen ovenfor for å legge til\net bilde eller en video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privat og sikkert';

  @override
  String get memoriesFeaturePrivateSubtitle => 'Bare du kan se minnene dine.';

  @override
  String get memoriesFeatureBackupTitle => 'Automatisk sikkerhetskopiering';

  @override
  String get memoriesFeatureBackupSubtitle => 'Minnene dine er trygge hos oss.';

  @override
  String get memoriesFeatureTimelineTitle => 'Tidslinje for øyeblikk';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Se babyen din vokse dag for dag.';

  @override
  String get memoriesSafeFooterTitle => 'Minnene dine er trygge';

  @override
  String get memoriesSafeFooterBody =>
      'Vi holder minnene dine private og sikre.';

  @override
  String get userProfileUpdatedSuccess => 'Profil oppdatert!';

  @override
  String get userProfileEditTitle => 'Rediger profil';

  @override
  String get userProfileTapToChangePhoto => 'Trykk for å endre bilde';

  @override
  String get userProfileDisplayNameLabel => 'Visningsnavn';

  @override
  String get userProfileYourNameHint => 'Navnet ditt';

  @override
  String get userProfileEmailLabel => 'E-post';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Lagre endringer';

  @override
  String get userProfileEmptyNameError => 'Visningsnavn kan ikke være tomt';

  @override
  String get userProfileSaveFailedError =>
      'Kunne ikke lagre profil. Prøv igjen.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Sett opp babydetaljer først';

  @override
  String get profilePhotoUpdated => 'Bilde oppdatert';

  @override
  String get profilePhotoUpdateFailed => 'Kunne ikke oppdatere bilde';

  @override
  String get profileMetricWeight => 'Vekt';

  @override
  String get profileMetricHeight => 'Høyde';

  @override
  String get profileMetricHeadCircumference => 'Hodeomkrets';

  @override
  String get profileWeightHint => 'f.eks. 5.2';

  @override
  String get profileHeightHint => 'f.eks. 62.0';

  @override
  String get profileHeadHint => 'f.eks. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Oppdater $metric';
  }

  @override
  String get profileSignOutTitle => 'Logg ut';

  @override
  String get profileSignOutConfirmBody => 'Er du sikker?';

  @override
  String get profileSignOutButton => 'Logg ut';

  @override
  String get profileWeightLabel => 'VEKT';

  @override
  String get profileHeightLabel => 'HØYDE';

  @override
  String get profileHeadCircLabel => 'HODEOMKR.';

  @override
  String get profileEditBabyDetails => 'Rediger babydetaljer';

  @override
  String get profileEditBabyDetailsSubtitle => 'Navn, bursdag, mål';

  @override
  String get profileNotifications => 'Varsler';

  @override
  String get profileNotificationsSubtitle => 'Varsler og lyder';

  @override
  String get profileLanguage => 'Språk';

  @override
  String get profileLanguageSubtitle => 'Norsk (Bokmål)';

  @override
  String get profileSettings => 'Innstillinger';

  @override
  String get profileSettingsSubtitle => 'Generelle preferanser';

  @override
  String get addReminderScreenTitle => 'Legg til påminnelse';

  @override
  String get addReminderScreenSubtitle => 'Hva vil du legge til?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medisin';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Sett medisinpåminnelser';

  @override
  String get addReminderCategoryFeedTitle => 'Mating';

  @override
  String get addReminderCategoryFeedSubtitle => 'Sett matepåminnelser';

  @override
  String get addReminderCategorySleepTitle => 'Søvn';

  @override
  String get addReminderCategorySleepSubtitle => 'Sett påminnelser for søvntid';

  @override
  String get addReminderCategoryDoctorTitle => 'Legeavtale';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Sett påminnelser for legebesøk';

  @override
  String get addReminderCategoryCustomTitle => 'Egendefinert';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Lag en egendefinert påminnelse';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Egendefinert påminnelse';

  @override
  String get addReminderDialogTitle => 'Legg til påminnelse';

  @override
  String get addReminderScheduleTitleLabel => 'Tittel for påminnelse';

  @override
  String get addReminderTitleRequiredError => 'Tittel er påkrevd';

  @override
  String get addReminderDateLabel => 'Dato';

  @override
  String get addReminderTimeLabel => 'Tid';

  @override
  String get addReminderCustomNoteLabel => 'Egendefinert notat (valgfritt)';

  @override
  String get addReminderCustomNoteHint => 'Gi medisin etter mat';

  @override
  String get addReminderRepeatLabel => 'Gjenta';

  @override
  String get addReminderRepeatScheduleLabel => 'Gjentakelsesplan';

  @override
  String get addReminderRepeatTypeLabel => 'Type gjentakelse';

  @override
  String get addReminderRepeatNever => 'Aldri';

  @override
  String get addReminderRepeatDaily => 'Daglig';

  @override
  String get addReminderRepeatWeekly => 'Ukentlig';

  @override
  String get addReminderRepeatMonthly => 'Månedlig';

  @override
  String get addReminderSaveButton => 'Lagre påminnelse';

  @override
  String get addReminderPastTimeError =>
      'Det tidspunktet har allerede passert — velg et fremtidig tidspunkt';

  @override
  String get addReminderSavedMessage => 'Påminnelse lagret';

  @override
  String get addReminderSaveFailedError =>
      'Kunne ikke lagre påminnelse — sjekk tilkoblingen og prøv igjen.';

  @override
  String get settingsScreenTitle => 'Innstillinger';

  @override
  String get settingsAppBarSubtitle =>
      'Konfigurer oppsett, preferanser og kontoer.';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsDarkModeLabel => 'Mørk modus';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduser belastning på øynene i omgivelser med lite lys.';

  @override
  String get settingsDarkModeOnToast => 'Mørk modus på';

  @override
  String get settingsDarkModeOffToast => 'Mørk modus av';

  @override
  String get settingsSectionLanguageRegion => 'Språk og region';

  @override
  String get settingsAppLanguageLabel => 'App-språk';

  @override
  String get settingsAppLanguageSubtitle =>
      'Endre lokalisering og regionale formater.';

  @override
  String get settingsSectionPreferences => 'Preferanser';

  @override
  String get settingsNotificationsLabel => 'Varsler';

  @override
  String get settingsNotificationsSubtitle =>
      'Få oppdateringer om milepæler og konfigurasjon.';

  @override
  String get settingsMetricUnitsLabel => 'Metriske enheter';

  @override
  String get settingsMetricUnitsSubtitle => 'Vis måledetaljer i (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Om appen';

  @override
  String get settingsAppVersionLabel => 'App-versjon';

  @override
  String get settingsAppVersionSubtitle => 'Gjeldende versjonssporing.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Personvernerklæring';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hvordan vi håndterer babyens data.';

  @override
  String get settingsTermsOfUseLabel => 'Vilkår for bruk';

  @override
  String get settingsTermsOfUseSubtitle => 'Avtale om akseptabel bruk.';

  @override
  String get settingsSectionDangerZone => 'Faresone';

  @override
  String get settingsLogoutLabel => 'Logg ut';

  @override
  String get settingsLogoutSubtitle => 'Logg ut fra denne enheten';

  @override
  String get settingsDeleteAccountLabel => 'Slett konto';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Fjern kontodetaljer og tilhørende logger permanent.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Kunne ikke åpne $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Logg ut';

  @override
  String get settingsLogoutDialogBody => 'Er du sikker på at du vil logge ut?';

  @override
  String get settingsLogoutButton => 'Logg ut';

  @override
  String get settingsCancelButton => 'Avbryt';

  @override
  String get settingsDeleteAccountDialogTitle => 'Slett konto';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Dette vil slette kontoen din og alle dataene dine permanent. Denne handlingen kan ikke angres.';

  @override
  String get settingsDeleteButton => 'Slett';

  @override
  String get settingsDeleteAccountFailedError =>
      'Kunne ikke slette konto. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Bekreft passordet ditt';

  @override
  String get settingsWrongPasswordError => 'Passordet var feil. Prøv igjen.';

  @override
  String get settingsConfirmPasswordBody =>
      'Skriv inn kontopassordet ditt for å slette kontoen permanent.';

  @override
  String get settingsPasswordFieldHint => 'Passord';

  @override
  String get settingsOptionsLabel => 'Alternativer';

  @override
  String get logsScreenTitle => 'Logger';

  @override
  String get logsScreenSubtitle => 'Alle babyens daglige logger';

  @override
  String get logsCalendarTab => 'Kalender';

  @override
  String get logsWeeklyTab => 'Ukentlig';

  @override
  String get logsSummaryFeeding => 'Mating';

  @override
  String get logsSummaryMore => 'Mer';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dag';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}t ${minutes}m/dag';
  }

  @override
  String get logsDailyLogsHeading => 'Daglige logger';

  @override
  String get logsSevenDaysLabel => '7 dager';

  @override
  String get logsTodayBadge => 'I dag';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Bleieskift';

  @override
  String get logsKindFeedingBottle => 'Mating (Flaske)';

  @override
  String get logsKindSolidFood => 'Fast føde';

  @override
  String get logsKindBreastfeedingLeft => 'Amming (V)';

  @override
  String get logsKindBreastfeedingRight => 'Amming (H)';

  @override
  String get logsEditFailedError =>
      'Kunne ikke oppdatere oppføringen. Prøv igjen.';

  @override
  String get logsEditSavedMessage => 'Tidspunkt oppdatert';

  @override
  String get logsDeleteConfirmTitle => 'Slette denne oppføringen?';

  @override
  String get logsDeleteConfirmBody =>
      'Denne loggen fjernes permanent og kan ikke gjenopprettes.';

  @override
  String get logsDeleteConfirmAction => 'Slett';

  @override
  String get logsDeleteFailedError =>
      'Kunne ikke slette oppføringen. Prøv igjen.';

  @override
  String get logsKindGrowth => 'Vekst';

  @override
  String get logsKindGeneric => 'Logg';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}t ${minutes}m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes m';
  }

  @override
  String get logsAddNewLogButton => 'Legg til ny logg';

  @override
  String get logsEmptyStateForDay => 'Ingen logger ennå for denne dagen';

  @override
  String get sleepTrackerTitle => 'Søvn-tracker';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Logg og overvåk hver\nbaby-søvnøkt.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Startet kl. $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Lagrer...';

  @override
  String get sleepTrackerStopTracking => 'Stopp sporing';

  @override
  String get sleepTrackerStartLogging => 'Start søvnlogging';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Søvn logget: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Kunne ikke lagre søvn — sjekk tilkoblingen og prøv igjen.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Totalt sporet søvn i dag';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count logger';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Dagens søvnhistorikk';

  @override
  String get sleepTrackerNoEntriesToday =>
      'Ingen søvnoppføringer registrert i dag';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Feil ved lasting av datasynkronisering';

  @override
  String get sleepAnalysisTitle => 'Søvnanalyse';

  @override
  String get sleepAnalysisSubtitle => 'Spor babyens søvnmønstre';

  @override
  String get sleepAnalysisEmptyTitle => 'Ingen søvndata ennå';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Logg en lur for å se mønstrene dine';

  @override
  String get sleepAnalysisPerDayTitle => 'Søvn per dag';

  @override
  String get sleepAnalysisLast7Days => 'Siste 7 dager';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Daglig oversikt';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Spor søvnmønstrene dine';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Gj.snitt/dag';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Totalt antall lurer';

  @override
  String get sleepAnalysisLongestLabel => 'Lengste';

  @override
  String get sleepAnalysisTodayLabel => 'I dag';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lurer',
      one: '1 lur',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Ingen påminnelser synkronisert';

  @override
  String get remindersSyncErrorBody =>
      'Du kan fortsatt legge til påminnelser — trykk + for å opprette en.';

  @override
  String get remindersRetryButton => 'Prøv igjen';

  @override
  String get remindersAddReminderButton => 'Legg til påminnelse';

  @override
  String get remindersNextReminderLabel => 'Neste påminnelse';

  @override
  String get remindersCouldNotMarkDone => 'Kunne ikke markere som fullført';

  @override
  String get remindersDoneButton => 'Ferdig';

  @override
  String get remindersTodaySectionTitle => 'I dag';

  @override
  String get remindersEmptyStateTitle => 'Ingen påminnelser ennå';

  @override
  String get remindersEmptyStateBody =>
      'Legg til mating, søvn, medisiner og legebesøk';

  @override
  String get remindersAddFirstReminderButton =>
      'Legg til din første påminnelse';

  @override
  String get remindersCouldNotUpdate => 'Kunne ikke oppdatere påminnelse';

  @override
  String get remindersUpcomingScheduleHeading => 'Kommende tidsplan';

  @override
  String get remindersCompletedTasksHeading => 'Fullførte oppgaver';

  @override
  String get remindersDeleteDialogTitle => 'Slette påminnelse?';

  @override
  String get remindersDeleteButton => 'Slett';

  @override
  String reminderTimeTodayAt(String time) {
    return 'I dag • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'I morgen • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Kostholdsplan';

  @override
  String get dietChartAppBarSubtitle => 'Sunne måltider for hvert stadium';

  @override
  String get dietChartStage0To4Label => '0–4 måneder';

  @override
  String get dietChartStage0To4Title => 'Kun melk';

  @override
  String get dietChartStage0To4Feed1 => 'Morsmelk ved behov';

  @override
  String get dietChartStage0To4Feed2 => 'Morsmelkerstatning ved behov';

  @override
  String get dietChartStage0To4Feed3 =>
      'Mat 8 til 12 ganger i løpet av 24 timer';

  @override
  String get dietChartStage0To4Tip =>
      'Nyfødte har små mager. Hyppig mating hjelper dem å vokse og holde seg mette.';

  @override
  String get dietChartStage4To6Label => '4–6 måneder';

  @override
  String get dietChartStage4To6Title =>
      'Se etter tegn på\nklarhet for fast føde';

  @override
  String get dietChartStage4To6Feed1 =>
      'Morsmelk eller erstatning forblir hovedmaten';

  @override
  String get dietChartStage4To6Feed2 =>
      'Du kan begynne å introdusere mat med én ingrediens';

  @override
  String get dietChartStage4To6Feed3 =>
      'Tilby små mengder, 1 til 2 ganger om dagen';

  @override
  String get dietChartStage4To6AvoidCereals => 'Korn før babyen er klar';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Kumelk';

  @override
  String get dietChartStage4To6Tip =>
      'Se etter tegn: god hodekontroll, sitter med støtte, viser interesse for mat.';

  @override
  String get dietChartStage6To8Label => '6–8 måneder';

  @override
  String get dietChartStage6To8Title => 'Start med første mat';

  @override
  String get dietChartStage6To8Feed1 => 'Most frukt og grønnsaker';

  @override
  String get dietChartStage6To8Feed2 => 'Jernrik mat som linser eller korn';

  @override
  String get dietChartStage6To8Feed3 =>
      'Fortsett med morsmelk eller erstatning';

  @override
  String get dietChartStage6To8Tip =>
      'Introduser én matvare om gangen og vent 3 dager før du prøver en annen.';

  @override
  String get dietChartStage8To12Label => '8–12 måneder';

  @override
  String get dietChartStage8To12Title => 'Finger-mat';

  @override
  String get dietChartStage8To12Feed1 => 'Myk fingermat';

  @override
  String get dietChartStage8To12Feed2 => 'Egg, yoghurt, paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Familiemat uten krydder';

  @override
  String get dietChartStage8To12Tip =>
      'Oppfordre til selvstendig spising for å forbedre motorikken.';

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
  String get dietChartAvoidWater => 'Vann';

  @override
  String get dietChartAvoidJuice => 'Juice';

  @override
  String get dietChartAvoidSolids => 'Fast føde';

  @override
  String get dietChartAvoidHoney => 'Honning';

  @override
  String get dietChartAvoidSalt => 'Salt';

  @override
  String get dietChartAvoidSugar => 'Sukker';

  @override
  String get dietChartAvoidWholeNuts => 'Hele nøtter';

  @override
  String get dietChartAvoidPopcorn => 'Popkorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Hele druer';

  @override
  String get dietChartAvoidHardFoods => 'Hard mat';

  @override
  String get dietChartMealPlannerTitle => 'Måltidsplanlegger';

  @override
  String get dietChartMealPlannerSubtitle => 'Planlegg måltider og mating';

  @override
  String get dietChartToggleDaily => 'Daglig';

  @override
  String get dietChartToggleWeekly => 'Ukentlig';

  @override
  String get dietChartColumnTime => 'Tid';

  @override
  String get dietChartColumnMeal => 'Måltid';

  @override
  String get dietChartColumnFood => 'Mat';

  @override
  String get dietChartColumnQuantity => 'Mengde';

  @override
  String get dietChartColumnAction => 'Handling';

  @override
  String get dietChartAddMealButton => 'Legg til måltid';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Frokost';

  @override
  String get dietChartMealSnack => 'Mellommåltid';

  @override
  String get dietChartMealLunch => 'Lunsj';

  @override
  String get dietChartMealDinner => 'Middag';

  @override
  String get dietChartFoodBananaPuree => 'Bananpuré';

  @override
  String get dietChartFoodApplePuree => 'Eplepuré';

  @override
  String get dietChartFoodRiceCereal => 'Risgrøt';

  @override
  String get dietChartFoodPearPuree => 'Pærepuré';

  @override
  String get dietChartFoodMashedVegetables => 'Moste grønnsaker';

  @override
  String get dietChartQty2Tbsp => '2 ss';

  @override
  String get dietChartQty3Tbsp => '3 ss';

  @override
  String get dietChartAddMealTitle => 'Legg til måltid';

  @override
  String get dietChartEditMealTitle => 'Rediger måltid';

  @override
  String get dietChartTimeFieldLabel => 'Tid (f.eks. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Måltid (f.eks. Mellommåltid)';

  @override
  String get dietChartFoodFieldLabel => 'Mat';

  @override
  String get dietChartQuantityFieldLabel => 'Mengde';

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
      'Det fargede båndet viser 15. til 85. persentil fra WHOs vekststandarder for barn (2006) — de fleste babyer havner innenfor det. Dette er et verktøy for oppfølging, ikke en diagnose — barnelegen din er den beste veilederen for babyens vekst.';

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
    return 'Fjernet $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Angre';

  @override
  String get dietChartNowBadge => 'NÅ';

  @override
  String get dietChartWhatToFeedLabel => 'Hva du skal mate';

  @override
  String get dietChartAvoidLabel => 'Unngå';

  @override
  String get dietChartUniqueBabyTitle => 'Hver baby er unik';

  @override
  String get dietChartUniqueBabyBody =>
      'Følg babyens signaler og rådfør deg med barnelegen.';

  @override
  String get soundsAppBarTitle => 'Lyder og vuggeviser';

  @override
  String get soundsAppBarSubtitle => 'Ro ned babyen. Forsiktig.';

  @override
  String get soundsTabAllSounds => 'Alle lyder';

  @override
  String get soundsTabFavorites => 'Favoritter';

  @override
  String get soundsNoFavoritesYet => 'Ingen favoritter lagt til ennå.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Kunne ikke spille av $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Omgivelseslyd';

  @override
  String get soundsSleepTimerLabel => 'Søvntimer';

  @override
  String get soundsSleepChipOff => 'Av';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes m';
  }

  @override
  String get soundsStopButton => 'Stopp';

  @override
  String get soundNameAbcdSong => 'ABC-sangen';

  @override
  String get soundNameBaaBaaBlackSheep => 'Bæ, bæ lille lam';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms vuggevise';

  @override
  String get soundNameCalmingRain => 'Beroligende regn';

  @override
  String get soundNameHeadShoulders => 'Hode, skulder, kne og tå';

  @override
  String get soundNameHeartbeat => 'Hjerteslag';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Nynning';

  @override
  String get soundNameHushLittleBaby => 'Byssan lull';

  @override
  String get soundNameIAmALittleTeapot => 'Jeg er en liten tekanne';

  @override
  String get soundNameIfYoureHappy => 'Hvis du er glad og vet det';

  @override
  String get soundNameIncyWincySpider => 'Lille Petter Edderkopp';

  @override
  String get soundNameLowPinkNoise => 'Lav rosa støy';

  @override
  String get soundNameLullaby => 'Vuggevise';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary hadde et lite lam';

  @override
  String get soundNameOldMacDonald => 'Per Olsson hadde en bondegård';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Bake kake søte';

  @override
  String get soundNamePeaceRelaxRain => 'Fredelig regn';

  @override
  String get soundNameRockABye => 'Trollmors voggesang';

  @override
  String get soundNameRowRowRowYourBoat => 'Ro, ro, ro din båt';

  @override
  String get soundNameSoftBrownNoise => 'Myk brun støy';

  @override
  String get soundNameSoftLullabySpanish => 'Myk vuggevise (spansk)';

  @override
  String get soundNameSoothingOceanWaves => 'Beroligende havbølger';

  @override
  String get soundNameTheForestIsDreaming => 'Skogen drømmer';

  @override
  String get soundNameTwinkleTwinkle => 'Blinke, blinke stjernelill';

  @override
  String get soundNameWheelsOnTheBus => 'Hjulene på bussen';

  @override
  String get soundNameWhiteNoise => 'Hvit støy';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'For kort til å logge — søvn forkastet';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Søvn logget · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'startet kl. $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'vinduet har passert — tilby søvn nå';

  @override
  String get sleepPredictionSleepingNowLabel => 'SOVER NÅ';

  @override
  String get sleepPredictionBedtimeLabel => 'LEGGETID';

  @override
  String get sleepPredictionNextNapLabel => 'NESTE LUR';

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
    return 'Beste vindu: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Søvnplan';

  @override
  String get sleepPredictionLearningEllipsis => 'Lærer...';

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
      'Dette er veiledning, ikke medisinske råd. Hvert barn er forskjellig — følg barnets signaler, og snakk med helsestasjonen eller legen om du er bekymret for søvnen.';

  @override
  String get sleepConfidenceHighBadge => 'Høy sikkerhet';

  @override
  String get sleepConfidenceMediumBadge => 'Middels sikkerhet';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Neste sovestund: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Leggetid: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Snart sovestund 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Snart leggetid 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Barnets søvnvindu åpner rundt $time — begynn å roe ned.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Sover ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min våkentid (personlig)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min våkentid';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Siste våkentid';

  @override
  String get sleepPredictionCompletedLabel => 'Fullført';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Leggetid';

  @override
  String get sleepPredictionNextNapTileTitle => 'Neste lur';

  @override
  String get sleepPredictionNowLabel => 'Nå';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Om $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Etterfølgende lur';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimert';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basert på aldersnormer for nå — logg lurer i 3–5 dager, så vil denne prediksjonen tilpasses babyen din.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Se på dette som en værmelding — følg også med på tretthetstegn: gni seg i øynene, gjesping, fraværende blikk.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Våkentid';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Sover — våkentimer satt på pause';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min av $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Babyen sover — trykk Stopp nedenfor når de våkner';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Logg en søvn for å starte sporing av våkentid';

  @override
  String get sleepPredictionStatusOvertired =>
      'Forbi vinduet — babyen kan være overtrøtt';

  @override
  String get sleepPredictionStatusSleepySoon => 'Babyen kan bli trøtt snart';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Babyen bør være våken og uthvilt';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Dagens tidslinje';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Ingen søvn logget i dag ennå — start en lur for å bygge tidslinjen din.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Lur $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Våken';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'Neste lur (forutsagt)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Se etter gjesping, gni seg i øynene og masete oppførsel — det virkelige signalet er babyen, ikke klokken.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Logg flere lurer for å forbedre nøyaktigheten';

  @override
  String get sleepPredictionLogASleepButton => 'Logg en søvn';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Sover ${minutes}m — trykk for å stoppe og logge';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Start søvn nå';

  @override
  String get sleepPredictionSomethingWentWrong => 'Noe gikk galt';

  @override
  String get bfScreenTitle => 'Amming';

  @override
  String get bfSessionInProgress => 'Økt pågår...';

  @override
  String get bfTrackNursingSessions => 'Spor ammeøkter.';

  @override
  String get bfLogAndStopButton => 'Logg og stopp';

  @override
  String get bfStartSessionButton => 'Start økt';

  @override
  String get bfSelectSideLabel => 'Velg side';

  @override
  String get bfSideLeft => 'Venstre';

  @override
  String get bfSideRight => 'Høyre';

  @override
  String get bfSideBoth => 'Begge';

  @override
  String get bfAddNotesHint => 'Legg til notater...';

  @override
  String get bfTodaysSessionsHeading => 'Dagens økter';

  @override
  String bfSideLabel(String side) {
    return '$side side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Feil ved lasting';

  @override
  String get bfSaveError =>
      'Kunne ikke lagre — sjekk tilkoblingen og prøv igjen.';

  @override
  String get mythBustersTitle => 'Myteknuser';

  @override
  String get mythBustersSubtitle => 'Trykk på en myte for å avsløre sannheten.';

  @override
  String get mythBustersMythBadge => 'MYTE';

  @override
  String get mythBustersFactBadge => 'FAKTA';

  @override
  String get mythCategoryFeeding => 'Mating';

  @override
  String get mythCategoryCrying => 'Gråt';

  @override
  String get mythCategorySleep => 'Søvn';

  @override
  String get mythCategoryHealth => 'Helse';

  @override
  String get mythCategoryDevelopment => 'Utvikling';

  @override
  String get mythBuster1Myth =>
      'Babyer bør få honning for å lindre kolikk eller for smakens skyld.';

  @override
  String get mythBuster1Fact =>
      'Honning må ALDRI gis til babyer under 12 måneder. Den kan inneholde Clostridium botulinum-sporer som forårsaker spedbarnsbotulisme — en livstruende sykdom. En babys tarm kan ikke forhindre spiring av sporer slik en voksens kan.';

  @override
  String get mythBuster2Myth =>
      'Å gi vann hjelper med å holde babyen hydrert, spesielt i varmt vær.';

  @override
  String get mythBuster2Fact =>
      'Babyer under 6 måneder får all hydreringen de trenger fra morsmelk eller erstatning, som består av 87–88 % vann. Å gi ekstra vann tynner ut natrium i blodet (hyponatremi) og kan forårsake anfall. Det reduserer også melkeinntaket.';

  @override
  String get mythBuster3Myth =>
      'Babyer som får erstatning sover lenger og bedre enn ammede babyer.';

  @override
  String get mythBuster3Fact =>
      'Studier viser at babyer som får erstatning kan ha litt lengre søvnstrekk tidlig, men dette betyr ikke bedre søvn totalt sett. Ammede babyer våkner oftere fordi morsmelk fordøyes raskere — dette er biologisk normalt og beskyttende.';

  @override
  String get mythBuster4Myth =>
      'Å la babyen gråte seg i søvn fra fødselen lærer dem selvstendighet.';

  @override
  String get mythBuster4Fact =>
      'Nyfødte er nevrologisk ute av stand til å trøste seg selv før 4–6 måneder. Å svare raskt på spedbarnsgråt bygger trygg tilknytning og emosjonell regulering. Forskning viser at responsiv foreldrestil i spedbarnsalderen IKKE skaper avhengige barn.';

  @override
  String get mythBuster5Myth => 'Hvis babyen gråter, må de være sultne.';

  @override
  String get mythBuster5Fact =>
      'Sult er bare én grunn til at babyer gråter. Andre inkluderer overtrøtthet, overstimulering, luft i magen, temperatur, våt bleie, behov for kontakt eller smerte. Bruk en sjekkliste før du tilbyr mat for å forhindre overmating.';

  @override
  String get mythBuster6Myth =>
      'Babyer bør sove gjennom natten innen 3 måneder.';

  @override
  String get mythBuster6Fact =>
      'Nattoppvåkning er biologisk normalt for spedbarn gjennom det første året og utover. Hyppig oppvåkning støtter amming, lar foreldre sjekke babyen, og kan til og med være beskyttende mot krybbedød. \"Sove gjennom\" er kulturelt definert, ikke en utviklingsmilepæl.';

  @override
  String get mythBuster7Myth =>
      'Et varmt bad før leggetid vil alltid få babyen til å sove.';

  @override
  String get mythBuster7Fact =>
      'Bading utløser en stigning og deretter et raskt fall i kroppstemperatur som fremmer søvn hos noen babyer, men kan stimulere andre. Observer babyen din — hvis bad gjør dem energiske, flytt badetiden til morgenen.';

  @override
  String get mythBuster8Myth => 'Tannfrembrudd forårsaker høy feber og diaré.';

  @override
  String get mythBuster8Fact =>
      'Tannfrembrudd kan forårsake mild sikling, ømme tannkjøtt og en liten temperaturstigning (under 38°C). Feber over 38°C og diaré er ikke forårsaket av tannfrembrudd — de indikerer infeksjon og krever medisinsk vurdering.';

  @override
  String get mythBuster9Myth =>
      'Å putte kajal (kohl) i eller rundt babyens øyne er tradisjonelt og trygt.';

  @override
  String get mythBuster9Fact =>
      'Kommersiell kajal/surma inneholder bly, som absorberes direkte gjennom øyets slimhinner og hud. Blyeksponering forårsaker irreversibel nevrologisk skade og utviklingsforsinkelser. Ingen mengde bly er trygg for et spedbarn.';

  @override
  String get mythBuster10Myth =>
      'Gåstoler hjelper babyer med å lære å gå raskere.';

  @override
  String get mythBuster10Fact =>
      'Flere studier viser at gåstoler faktisk FORSINKER gange med opptil 3–4 uker. De lar babyer bevege seg uten å utvikle kjernemuskulaturen og benstyrken som trengs for selvstendig gange. De er også en ledende årsak til fallulykker i trapper.';

  @override
  String get mythBuster11Myth =>
      'Å eksponere en baby for to språk forvirrer dem og forsinker tale.';

  @override
  String get mythBuster11Fact =>
      'Forskning viser konsekvent at tospråklig eksponering ikke forårsaker språkforsinkelse. Tospråklige babyer kan blande språk kortvarig (kodesvitsjing), noe som er et tegn på kompetanse, ikke forvirring.';

  @override
  String get mythBuster12Myth =>
      'Å massere en baby med olje strekker lemmer og gjør dem sterkere.';

  @override
  String get mythBuster12Fact =>
      'Skånsom babymassasje med kokos- eller sesamolje er gunstig for tilknytning, hudhydrering og vektøkning hos premature spedbarn. Men å tvinge strekking eller bøying av lemmer — en praksis noen ganger kalt malish — kan forårsake brudd, leddskader og smerte.';

  @override
  String get mythBuster13Myth =>
      'Råmelk (den første tykke gule melken) er skitten og bør kastes.';

  @override
  String get mythBuster13Fact =>
      'Råmelk er det mest verdifulle måltidet i en babys liv — ofte kalt \"flytende gull\". Den er fullpakket med antistoffer, proteiner og hvite blodceller som beskytter mot infeksjon. Å kaste den frarøver babyen dens første immunisering.';

  @override
  String get mythBuster14Myth =>
      'Å gi sukker- eller honningvann til en nyfødt er en sunn tradisjon.';

  @override
  String get mythBuster14Fact =>
      'Alt før morsmelk øker infeksjonsrisikoen, forstyrrer ammingen og kan forårsake farlige svingninger i blodsukkeret. WHO og IAP anbefaler absolutt ingenting annet enn morsmelk (eller foreskrevet erstatning) de første 6 månedene.';

  @override
  String get mythBuster15Myth =>
      'Å starte med fast føde tidlig hjelper babyen med å sove gjennom natten.';

  @override
  String get mythBuster15Fact =>
      'Kontrollerte studier viser at det å legge til korn eller fast føde før 6 måneder IKKE forbedrer nattesøvnen — nattoppvåkning drives av utvikling, ikke bare sult. Tidlig fast føde øker risikoen for mageproblemer og allergier.';

  @override
  String get mythBuster16Myth =>
      'Å barbere babyens hode gjør at håret vokser ut tykkere og sterkere.';

  @override
  String get mythBuster16Fact =>
      'Hårtykkelse bestemmes av genetikk og hårsekker under huden — barbering kan ikke endre det. Nyfødt hår faller naturlig av og erstattes i løpet av det første året uansett.';

  @override
  String get mythBuster17Myth =>
      'En baby med feber bør pakkes varmt inn for å \"svette det ut\".';

  @override
  String get mythBuster17Fact =>
      'Å pakke inn en febersyk baby fanger varme og presser temperaturen høyere — farlig for spedbarn. Kle en febersyk baby i lette klær, hold rommet behagelig, tilby ekstra væske og bruk legegodkjent paracetamol-dosering.';

  @override
  String get mythBuster18Myth =>
      'Talkum holder babyen tørr og forhindrer utslett.';

  @override
  String get mythBuster18Fact =>
      'Innåndede talkumpartikler kan alvorlig skade spedbarns lunger, og pudder gjør lite for å forhindre bleieutslett. Barneleger fraråder nå løse pudder helt. For forebygging av utslett, bruk hyppige skift og sinksalve.';

  @override
  String get mythBuster19Myth => 'Å holde babyen for mye vil skjemme dem bort.';

  @override
  String get mythBuster19Fact =>
      'Du kan ikke skjemme bort en baby med kontakt. Responsiv holding de første månedene senker stresshormoner, støtter hjerneutvikling, forbedrer mating og bygger trygg tilknytning.';

  @override
  String get mythBuster20Myth =>
      'Å la en baby stå eller hoppe på fanget ditt forårsaker hjulbenthet.';

  @override
  String get mythBuster20Fact =>
      'Mild bøyning av bena er normalt hos alle babyer og retter seg naturlig innen 2–3 års alder. Støttet ståing og hopping bøyer ikke ben — det styrker benmusklene og er en sunn del av motorisk utvikling.';

  @override
  String get historyScreenTitle => 'Historikk';

  @override
  String get historyScreenSubtitle => 'Alle dine sporede aktiviteter';

  @override
  String get historyDateToday => 'I dag';

  @override
  String get historyDateYesterday => 'I går';

  @override
  String get historyNoEntriesYet => 'Ingen oppføringer ennå';

  @override
  String get historyStartTrackingPrompt =>
      'Start sporing for å se aktivitet her';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Kunne ikke laste inn historikk';

  @override
  String get historyRetryButton => 'Prøv igjen';

  @override
  String get historyTypeFeed => 'Mating';

  @override
  String get historyTypeBreastfeed => 'Amming';

  @override
  String get historyTypeBreastLeft => 'Bryst (V)';

  @override
  String get historyTypeBreastRight => 'Bryst (H)';

  @override
  String get historyTypeBottle => 'Flaske';

  @override
  String get historyTypeSolidFood => 'Fast føde';

  @override
  String get historyTypePump => 'Pumping';

  @override
  String get historyTypeDiaper => 'Bleie';

  @override
  String get historyTypeSleep => 'Søvn';

  @override
  String get historyTypeWater => 'Vann';

  @override
  String get historyTypeTemperature => 'Temperatur';

  @override
  String get historyTypeGrowth => 'Vekst';

  @override
  String get historyTypeActivity => 'Aktivitet';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml flaske';
  }

  @override
  String get historyDefaultSolidFood => 'Fast føde';

  @override
  String get historyLeftSide => 'Venstre side';

  @override
  String get historyRightSide => 'Høyre side';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml pumpet';
  }

  @override
  String get historyPumped => 'Pumpet';

  @override
  String historySideLabel(String side) {
    return 'Side $side';
  }

  @override
  String get historySleepSession => 'Søvnøkt';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}t ${minutes}m';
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
  String get helpTipsAppBarTitle => 'Hjelp og tips';

  @override
  String get helpTipsAppBarSubtitle =>
      'Skånsom veiledning for de\nførste 12 månedene.';

  @override
  String get helpTipsSearchHint => 'Søk etter tips...';

  @override
  String get helpTipsCategoryAll => 'Alle';

  @override
  String get helpTipsCategoryFeeding => 'Mating';

  @override
  String get helpTipsCategorySleep => 'Søvn';

  @override
  String get helpTipsCategoryCrying => 'Gråt';

  @override
  String get helpTipsCategoryGrowth => 'Vekst';

  @override
  String get helpTipsCategoryCare => 'Pleie';

  @override
  String get helpTipsMostPopularSectionTitle => 'Mest populært';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Søvn-essensielt';

  @override
  String get helpTipsViewAllLink => 'Se alle ›';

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
      'Kun generell veiledning — følg alltid barnelegens råd.';

  @override
  String get helpTipsCard1Title => 'Matetid og hva du skal mate';

  @override
  String get helpTipsCard1Subtitle =>
      'Milepælsbasert mating fra 0 til 12 måneder.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 måneder: kun morsmelk eller erstatning — ikke behov for vann, juice eller fast føde.';

  @override
  String get helpTipsCard1Point2 =>
      'Nyfødte spiser 8–12 ganger om dagen; mat ved behov, ikke etter klokken.';

  @override
  String get helpTipsCard1Point3 =>
      'Rundt 6 måneder: start med fast føde når babyen sitter med støtte og viser interesse.';

  @override
  String get helpTipsCard1Point4 =>
      'Første mat: jernrike puréer som beriket grøt, linser, moste grønnsaker.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 måneder: 2–3 små måltider med fast føde om dagen ved siden av melk.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 måneder: myk fingermat; la babyen spise selv for å bygge ferdigheter.';

  @override
  String get helpTipsCard1Point7 =>
      'Unngå honning før 1 år og tilsatt salt eller sukker i babymat.';

  @override
  String get helpTipsCard2Title => 'Allergier og allergifremkallende mat';

  @override
  String get helpTipsCard2Subtitle =>
      'Introduser peanøtter, egg, meieriprodukter trygt.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduser allergener (peanøtter, egg, meieriprodukter, hvete, fisk) én om gangen fra ca. 6 måneder.';

  @override
  String get helpTipsCard2Point2 =>
      'Tidlig introduksjon er beskyttende — å utsette forhindrer IKKE allergi.';

  @override
  String get helpTipsCard2Point3 =>
      'Tilby en liten mengde om morgenen slik at du kan se etter reaksjoner i løpet av dagen.';

  @override
  String get helpTipsCard2Point4 =>
      'Vent 2–3 dager før du legger til et nytt allergen.';

  @override
  String get helpTipsCard2Point5 =>
      'Tegn på mild reaksjon: utslett rundt munnen, elveblest, oppkast — ring legen.';

  @override
  String get helpTipsCard2Point6 =>
      'Pustevansker, hevelse i ansikt/tunge = nødstilfelle, søk hjelp umiddelbart.';

  @override
  String get helpTipsCard2Point7 =>
      'Fortsett å tilby tolererte allergener regelmessig for å opprettholde toleranse.';

  @override
  String get helpTipsCard3Title => 'Ammehjelp';

  @override
  String get helpTipsCard3Subtitle =>
      'Tak, melkeproduksjon, pumping, avvenning.';

  @override
  String get helpTipsCard3Point1 =>
      'Et godt tak: babyens munn vidåpen, haken berører brystet, mer av areola synlig over overleppen.';

  @override
  String get helpTipsCard3Point2 =>
      'Mating skal ikke være smertefullt — vedvarende smerte betyr vanligvis et grunt tak.';

  @override
  String get helpTipsCard3Point3 =>
      'Produksjon fungerer ved behov: jo mer babyen spiser (eller du pumper), jo mer melk lager du.';

  @override
  String get helpTipsCard3Point4 =>
      'Forvent klyngemating på kveldene og under vekstspurter — det er normalt.';

  @override
  String get helpTipsCard3Point5 =>
      'Nok våte bleier (6+ om dagen etter dag 5) er det beste tegnet på at babyen får nok.';

  @override
  String get helpTipsCard3Point6 =>
      'Lagring av pumpet melk: ~4 timer romtemperatur, 4 dager i kjøleskap, 6 måneder i fryser.';

  @override
  String get helpTipsCard3Point7 =>
      'Avvenn gradvis — dropp én mating hver få dag for å unngå brystbetennelse.';

  @override
  String get helpTipsCard4Title => 'Flaskemating';

  @override
  String get helpTipsCard4Subtitle => 'Valg, blanding, lagring, tempo.';

  @override
  String get helpTipsCard4Point1 =>
      'Enhver jernberiket morsmelkerstatning som passer babyen din er fin — dyrere er ikke nødvendigvis bedre.';

  @override
  String get helpTipsCard4Point2 =>
      'Følg alltid boksens nøyaktige forhold mellom vann og pulver; aldri tynn ut eller konsentrer.';

  @override
  String get helpTipsCard4Point3 =>
      'Bruk trygt vann; for spedbarn, kok og avkjøl vann der det anbefales.';

  @override
  String get helpTipsCard4Point4 =>
      'Kast erstatning som har stått i romtemperatur i mer enn 1 time etter at matingen startet.';

  @override
  String get helpTipsCard4Point5 =>
      'Klargjorte flasker holder seg i opptil 24 timer i kjøleskapet — varm aldri opp to ganger.';

  @override
  String get helpTipsCard4Point6 =>
      'Prøv flaskemating i tempo: hold babyen oppreist, flasken horisontal, la babyen ta pauser.';

  @override
  String get helpTipsCard4Point7 =>
      'Å bytte merke løser sjelden masete oppførsel — snakk med legen før du bytter.';

  @override
  String get helpTipsCard5Title => 'Søvn – Planer og trygg søvn';

  @override
  String get helpTipsCard5Subtitle =>
      'Timer etter alder, lurer, nattoppvåkning, trygg søvn ABC.';

  @override
  String get helpTipsCard5Point1 =>
      'Trygg søvn ABC: Alene, på ryggen, i en seng — hver søvn, hver gang.';

  @override
  String get helpTipsCard5Point2 =>
      'Hold sengen ryddig: ingen puter, tepper, sengekanter eller myke leker det første året.';

  @override
  String get helpTipsCard5Point3 =>
      'Nyfødte sover 14–17t i korte strekk; innen 6 måneder sover mange lengre netter.';

  @override
  String get helpTipsCard5Point4 =>
      'Følg med på våkentid, ikke klokken — en overtrøtt baby kjemper hardere mot søvn.';

  @override
  String get helpTipsCard5Point5 =>
      'En kort, konsekvent kveldsrutine (bad, mat, sang) signaliserer at søvn kommer.';

  @override
  String get helpTipsCard5Point6 =>
      'Nattoppvåkning er normalt langt inn i det første året — de reduseres gradvis.';

  @override
  String get helpTipsCard5Point7 =>
      'Samsoving på rommet (ikke i sengen) i minst de første 6 månedene.';

  @override
  String get helpTipsCard6Title => 'Forstå gråt';

  @override
  String get helpTipsCard6Subtitle => 'Typer gråt og hvordan trøste.';

  @override
  String get helpTipsCard6Point1 =>
      'Sultgråt er rytmisk og bygger seg opp; smertegråt er plutselig og høyfrekvent.';

  @override
  String get helpTipsCard6Point2 =>
      'Kjør sjekklisten: sulten → bleie → trøtt → for varm/kald → trenger trøst.';

  @override
  String get helpTipsCard6Point3 =>
      'De 5 S-ene trøster de fleste babyer: svøp, sideleie, shush, sving, suge.';

  @override
  String get helpTipsCard6Point4 =>
      'Kveldsgråt topper seg rundt 6 uker og letter innen 3–4 måneder.';

  @override
  String get helpTipsCard6Point5 =>
      'Kolikk = 3+ timer gråt, 3+ dager i uken hos en sunn baby — det går over, det er ikke din feil.';

  @override
  String get helpTipsCard6Point6 =>
      'Det er greit å legge babyen ned trygt og ta en 5-minutters pause.';

  @override
  String get helpTipsCard6Point7 =>
      'Gråter babyen uvanlig, svakt eller med feber? Kontakt barnelegen.';

  @override
  String get helpTipsCard7Title => 'Vekstmilepæler';

  @override
  String get helpTipsCard7Subtitle => 'Mål for vekt, høyde, hodeomkrets.';

  @override
  String get helpTipsCard7Point1 =>
      'De fleste babyer gjenvinner fødselsvekten innen 2 uker og dobler den innen ~5 måneder.';

  @override
  String get helpTipsCard7Point2 =>
      'Å følge sin EGEN vekstkurve betyr mer enn noe enkelt tall.';

  @override
  String get helpTipsCard7Point3 =>
      'Spor vekt, lengde og hodeomkrets ved hver kontroll.';

  @override
  String get helpTipsCard7Point4 =>
      'Store hopp skjer rundt vekstspurter: ~3 uker, 6 uker, 3 måneder, 6 måneder.';

  @override
  String get helpTipsCard7Point5 =>
      'Milepælsområder er brede — å krabbe når som helst mellom 6–11 måneder er normalt.';

  @override
  String get helpTipsCard7Point6 =>
      'Logg målinger i Trackeren for å se kurven over tid.';

  @override
  String get helpTipsCard7Point7 =>
      'Krysser to persentillinjer opp eller ned? Verdt å diskutere med legen.';

  @override
  String get helpTipsCard8Title => 'Tannfrembrudd';

  @override
  String get helpTipsCard8Subtitle =>
      'Tegn, trøst og hva som IKKE er tannfrembrudd.';

  @override
  String get helpTipsCard8Point1 =>
      'Første tann dukker vanligvis opp mellom 4–10 måneder (stort normalområde).';

  @override
  String get helpTipsCard8Point2 =>
      'Ekte tegn: sikling, tygger på alt, hovent tannkjøtt, mild masete oppførsel.';

  @override
  String get helpTipsCard8Point3 =>
      'IKKE tannfrembrudd: høy feber, diaré, utslett — se lege for det.';

  @override
  String get helpTipsCard8Point4 =>
      'Trøst med en avkjølt (ikke frossen) bitering eller en ren kald klut.';

  @override
  String get helpTipsCard8Point5 =>
      'Unngå tannkjøttgel/halskjeder — de bærer reell risiko og liten nytte.';

  @override
  String get helpTipsCard8Point6 =>
      'Start tannpuss fra den aller første tannen med en liten mengde fluortannkrem.';

  @override
  String get helpTipsCard9Title => 'Bading og hudpleie';

  @override
  String get helpTipsCard9Subtitle => 'Badefrekvens, navlepleie, tørr hud.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 bad i uken er nok for små babyer — daglige bad tørker ut huden.';

  @override
  String get helpTipsCard9Point2 =>
      'Vask med klut til navlestumpen faller av (1–3 uker); hold stumpen tørr.';

  @override
  String get helpTipsCard9Point3 =>
      'Vanntemperatur ~37–38°C — test alltid med håndleddet eller albuen først.';

  @override
  String get helpTipsCard9Point4 =>
      'La aldri babyen være uten tilsyn i vannet, selv ikke et øyeblikk.';

  @override
  String get helpTipsCard9Point5 =>
      'Parfymefri fuktighetskrem etter bad hjelper mot tørr eller flassende hud.';

  @override
  String get helpTipsCard9Point6 =>
      'Babyakne og mildt skurv er normalt og forsvinner av seg selv.';

  @override
  String get helpTipsCard10Title => 'Bleie-essensielt';

  @override
  String get helpTipsCard10Subtitle =>
      'Skiftefrekvens, forebygging av utslett og pleie.';

  @override
  String get helpTipsCard10Point1 =>
      'Forvent 6–10 bleieskift om dagen i nyfødtperioden.';

  @override
  String get helpTipsCard10Point2 =>
      'Skift raskt etter hver avføring; over natten er et skift ved mating nok med mindre bleien er skitten.';

  @override
  String get helpTipsCard10Point3 =>
      'Forebygg utslett: skift raskt, tørk forsiktig og gi litt daglig bleiefri tid.';

  @override
  String get helpTipsCard10Point4 =>
      'En tykk sinksalve ved første tegn på rødhet fungerer best.';

  @override
  String get helpTipsCard10Point5 =>
      'Utslett som er knallrødt, blemmete eller varer 3+ dager trenger legetilsyn.';

  @override
  String get helpTipsCard10Point6 =>
      'Tørk forfra-og-bakover, spesielt for jenter.';

  @override
  String get helpTipsCard11Title => 'Magetid og lek';

  @override
  String get helpTipsCard11Subtitle => 'Bygge sterke nakker og glade hjerner.';

  @override
  String get helpTipsCard11Point1 =>
      'Start magetid fra dag én: 2–3 minutter, noen ganger om dagen, alltid våken og under tilsyn.';

  @override
  String get helpTipsCard11Point2 =>
      'Bygg opp til 15–30 minutter totalt om dagen innen 2–3 måneder.';

  @override
  String get helpTipsCard11Point3 =>
      'Babyen hater det? Prøv magetid bryst-mot-bryst eller et rullet håndkle under armene.';

  @override
  String get helpTipsCard11Point4 =>
      'Å snakke, synge og lese for babyen er den beste hjernebyggende \"leken\".';

  @override
  String get helpTipsCard11Point5 =>
      'Høy-kontrastmønstre fascinerer nyfødte; enkle husholdningsobjekter slår fancy leker.';

  @override
  String get helpTipsCard11Point6 =>
      'Ingen skjermtid før 18 måneder (videosamtaler med familie er greit).';

  @override
  String get helpTipsCard12Title => 'Når du skal ringe legen';

  @override
  String get helpTipsCard12Subtitle =>
      'Røde flagg alle foreldre bør kjenne til.';

  @override
  String get helpTipsCard12Point1 =>
      'Under 3 måneder med feber ≥ 38°C: ring umiddelbart — dag eller natt.';

  @override
  String get helpTipsCard12Point2 =>
      'Pustevansker, blå lepper eller grynting ved hvert pust = nødstilfelle.';

  @override
  String get helpTipsCard12Point3 =>
      'Tegn på dehydrering: færre våte bleier, ingen tårer, nedsunket fontanelle.';

  @override
  String get helpTipsCard12Point4 =>
      'Vil ikke spise flere ganger på rad, eller kaster opp alt (spesielt grønt oppkast).';

  @override
  String get helpTipsCard12Point5 =>
      'Uvanlig slapp, vanskelig å vekke eller en utrøstelig høyfrekvent gråt.';

  @override
  String get helpTipsCard12Point6 =>
      'Et utslett som ikke blekner når du trykker et glass mot det.';

  @override
  String get helpTipsCard12Point7 =>
      'Stol på instinktet ditt — du kjenner babyen din best; det er aldri å \"forstyrre\" legen.';

  @override
  String get helpfulVideosScreenTitle => 'Nyttige videoer';

  @override
  String get helpfulVideosSubtitle =>
      'Kuraterte YouTube-temaer for nye foreldre';

  @override
  String get helpfulVideosWatchOnYoutube => 'Se på YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Kunne ikke åpne YouTube. Er den installert?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Kunne ikke koble til koblingsplattformen.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Amming';

  @override
  String get helpfulVideosGoodLatchTitle => 'Hvordan få et godt tak';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Steg-for-steg guide for å oppnå et dypt tak som forhindrer brystvortesmerter og sikrer effektiv melkeoverføring.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Øke morsmelkproduksjonen';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Evidensbaserte tips for å øke melkeproduksjonen, inkludert ammehyppighet og posisjonering.';

  @override
  String get helpfulVideosPositionsTitle => 'Ammestillinger';

  @override
  String get helpfulVideosPositionsDescription =>
      'Vuggegrep, kryss-vugge, fotballgrep og liggende — finn den mest komfortable stillingen for deg.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Pumping og lagring av morsmelk';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Hvordan bruke en brystpumpe effektivt og retningslinjer for sikker lagring av utpumpet melk.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Babymassasje';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indisk babymassasje med olje';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Tradisjonell maalish-teknikk med kokos- eller sesamolje — fremmer tilknytning, vekst og søvn.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Babymassasje for kolikklindring';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Skånsomme magemassasjestrøk som hjelper til med å lindre luft i magen og kolikksmerter hos spedbarn.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Full kroppsmassasjerutine for baby';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'En komplett massasjerutine fra topp til tå for nyfødte og små babyer — trygg og beroligende.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Søvntrening';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Etablere en kveldsrutine';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Hvordan skape en konsekvent, beroligende kveldsrutine som signaliserer søvntid til babyens hjerne.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Retningslinjer for trygg søvn (forebygging av krybbedød)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP-anbefalinger for trygg søvn — ryggleie, fast underlag, samsoving på rommet og mer.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Forstå våkentid';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Hvordan time lurer etter alderspassende våkentid for å forhindre overtrøtthet og nattoppvåkning.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Skånsomme søvntreningsmetoder';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Oversikt over Ferber-metoden, fading-metoden og metoder uten gråt — fordeler, ulemper og hvordan velge.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Berolige gråt';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karps 5 S-er for beroligelse';

  @override
  String get helpfulVideosFiveSDescription =>
      'Svøp, sideleie, shush, sving, suge — den dokumenterte metoden for å roe en masete nyfødt raskt.';

  @override
  String get helpfulVideosSwaddleTitle => 'Hvordan svøpe en nyfødt';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Riktig svøpeteknikk som holder babyen lun, trygg og sovende lenger uten at den løsner.';

  @override
  String get helpfulVideosColicTitle => 'Forstå kolikk';

  @override
  String get helpfulVideosColicDescription =>
      'Hva kolikk er, hva som forårsaker det, og evidensbaserte strategier som kan bidra til å redusere intens gråt.';

  @override
  String get helpfulVideosBabywearingTitle => 'Bæring for å berolige gråt';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Hvordan bæring reduserer gråt, støtter utvikling og lar deg ha hendene frie.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Første mat';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Starte med fast føde ved 6 måneder';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Tegn på klarhet for fast føde, hva du skal tilby først, og hvordan introdusere nye smaker trygt.';

  @override
  String get helpfulVideosBlwTitle => 'Guide til baby-styrt avvenning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introduksjon til BLW — tilby myk fingermat fra starten i stedet for puréer, og hvordan gjøre det trygt.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Indisk første mat for baby';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, linsevann, ragi-grøt og andre tradisjonelle indiske matvarer perfekt for nybegynnere.';

  @override
  String get helpfulVideosAllergensTitle => 'Introdusere allergener trygt';

  @override
  String get helpfulVideosAllergensDescription =>
      'Hvordan og når du skal introdusere de vanligste allergenene (peanøtter, egg, meieriprodukter, fisk) for å redusere allergirisiko.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Alle foreldre føler seg overveldet noen ganger.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Du trenger ikke å være perfekt — bare til stede.';

  @override
  String get reassuranceMsgAskForHelp => 'Å be om hjelp er et tegn på styrke.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Babyen din vet at du elsker dem.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Denne fasen vil gå over.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Hvil når du kan.';

  @override
  String get reassuranceMsgYouAreEnough => 'Du er nok.';

  @override
  String get reassuranceMsgTrustInstincts => 'Stol på instinktene dine.';

  @override
  String get reassuranceMsgOkayToCry => 'Det er greit å gråte selv også.';

  @override
  String get reassuranceMsgNotAlone => 'Du er ikke alene.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Det faktum at du bekymrer deg betyr at du er en god forelder.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Fremgang fremfor perfeksjon — hver dag.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Foundation';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Gratis mental helsehjelp 24/7 — ring når som helst, dag eller natt.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Gratis psykologisk rådgivning — man–lør, 08:00 til 22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Hjelpetelefon';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Emosjonell støtte og selvmordsforebygging — man–fre, 08:00 til 22:00.';

  @override
  String get reassuranceAppBarTitle => 'Du gjør en god jobb';

  @override
  String get reassuranceSupportHelplinesTitle => 'Støttetelefoner';

  @override
  String get reassuranceMoreRemindersTitle => 'Flere påminnelser';

  @override
  String get reassuranceReminderForYouLabel => 'EN PÅMINNELSE TIL DEG';

  @override
  String get reassuranceTapForNextLabel => 'Trykk for neste mal-kontekst';

  @override
  String get reassuranceBreathingExerciseTitle => 'Pusteøvelse';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      '4-4-4 boks-pusting for å roe ned nervesystemet';

  @override
  String get reassuranceReadyLabel => 'Klar';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Pust inn';

  @override
  String get reassuranceBreathPhaseHold => 'Hold';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Pust ut';

  @override
  String get reassuranceBreathPhaseRest => 'Hvil';

  @override
  String get reassuranceBreathChipIn => 'Inn';

  @override
  String get reassuranceBreathChipHold => 'Hold';

  @override
  String get reassuranceBreathChipOut => 'Ut';

  @override
  String get reassuranceStopExerciseButton => 'Stopp øvelse';

  @override
  String get reassuranceStartBreathingButton => 'Start pusting';

  @override
  String get reassuranceCallButton => 'Ring';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Sykluser fullført: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Kunne ikke åpne oppringeren for $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Vanntracker';

  @override
  String get waterTrackerAppBarSubtitle => 'Hold deg hydrert.';

  @override
  String get waterTrackerTodaysLogTitle => 'Dagens logg';

  @override
  String get waterTrackerErrorLoadingData => 'Feil ved lasting av data';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'av ${goal}ml mål';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Hurtiglegg til';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Kunne ikke lagre — sjekk tilkoblingen og prøv igjen.';

  @override
  String get vaccinationAgeBirth => 'Fødsel';

  @override
  String get vaccinationAge6Weeks => '6 uker';

  @override
  String get vaccinationAge10Weeks => '10 uker';

  @override
  String get vaccinationAge14Weeks => '14 uker';

  @override
  String get vaccinationAge6Months => '6 måneder';

  @override
  String get vaccinationAge9Months => '9 måneder';

  @override
  String get vaccinationAge12Months => '12 måneder';

  @override
  String get vaccinationAge15Months => '15 måneder';

  @override
  String get vaccinationAge18Months => '18 måneder';

  @override
  String get vaccinationAge2Years => '2 år';

  @override
  String get vaccinationAge4To6Years => '4–6 år';

  @override
  String get vaccinationScheduleTitle => 'Vaksinasjonsprogram';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Spor vaksinasjonsmilepæler.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Sett opp babydetaljer først';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Legg til babyens fødselsdato slik at vi kan bygge en personlig vaksinasjonsplan.';

  @override
  String get vaccinationAppBarTitle => 'Vaksinasjon';

  @override
  String get vaccinationAppBarSubtitle =>
      'Spor barnets vaksiner og hold deg beskyttet';

  @override
  String get vaccinationOnTrackTitle => 'Du er i rute';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaksiner er forsinket',
      one: '1 vaksine er forsinket',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Ingen vaksiner er forsinket akkurat nå.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Vennligst rådfør deg med barnelegen.';

  @override
  String get vaccinationGivenLabel => 'vaksiner gitt';

  @override
  String get vaccinationCompletedLabel => 'Fullført';

  @override
  String get vaccinationAgeGroupsTitle => 'Aldersgrupper';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Spor vaksiner etter alder';

  @override
  String get vaccinationSearchHint => 'Søk etter vaksiner eller sykdommer...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Ingen vaksiner i denne aldersgruppen.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Ingen treff for \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Forfaller den';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'FULLFØRT';

  @override
  String get vaccinationStatusOverdue => 'FORSINKET';

  @override
  String get vaccinationStatusUpcoming => 'KOMMENDE';

  @override
  String get vaccinationNotesLabel => 'Notater';

  @override
  String get vaccinationAddNoteLabel => 'Legg til notat';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title umerket';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title markert som fullført';
  }

  @override
  String get vaccinationUndoButton => 'Angre';

  @override
  String get vaccinationMarkDoneButton => 'Marker som fullført';

  @override
  String get vaccinationStatusCompleted => 'Fullført';

  @override
  String get vaccinationStatusDueNow => 'Forfaller nå';
}
