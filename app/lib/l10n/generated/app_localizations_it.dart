// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Uscire dall\'app?';

  @override
  String get shellExitAppBody => 'Sei sicuro di voler uscire da OneBaby?';

  @override
  String get shellCancelButton => 'Annulla';

  @override
  String get shellExitButton => 'Esci';

  @override
  String get shellNavHome => 'Home';

  @override
  String get shellNavCry => 'Pianto';

  @override
  String get shellNavSleep => 'Sonno';

  @override
  String get shellNavRemind => 'Promemoria';

  @override
  String get shellNavProfile => 'Profilo';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'CURA DEL BAMBINO CON AI PER GENITORI PIÙ SMART';

  @override
  String get splashLoading => 'CARICAMENTO...';

  @override
  String get toolCryAnalyzerTitle => 'Analizzatore di Pianto';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifica il significato del pianto del tuo bambino usando l\'AI.';

  @override
  String get toolSleepPredictionTitle => 'Previsione del Sonno';

  @override
  String get toolSleepPredictionDescription =>
      'Previsione della prossima finestra di sonno basata sull\'AI.';

  @override
  String get toolTrackerTitle => 'Diario';

  @override
  String get toolTrackerDescription =>
      'Pappe, sonno, pannolini, grafici di crescita e riepilogo.';

  @override
  String get toolVaccinationTitle => 'Tracker Vaccinazioni';

  @override
  String get toolVaccinationDescription =>
      'Calendario delle vaccinazioni e monitoraggio del completamento.';

  @override
  String get toolDietChartTitle => 'Tabella Alimentare';

  @override
  String get toolDietChartDescription =>
      'Introduzione di cibi adatti all\'età e piani alimentari.';

  @override
  String get toolUsefulTipsTitle => 'Consigli Utili';

  @override
  String get toolUsefulTipsDescription =>
      'Consigli genitoriali basati su evidenze scientifiche, organizzati per età.';

  @override
  String get toolMythbustersTitle => 'Sfata i Miti';

  @override
  String get toolMythbustersDescription =>
      'Sfata i miti comuni sulla cura del bambino.';

  @override
  String get toolHealthRecordsTitle => 'Cartelle Cliniche';

  @override
  String get toolHealthRecordsDescription =>
      'Cartelle cliniche elettroniche per il tuo bambino.';

  @override
  String get toolRemindersTitle => 'Promemoria';

  @override
  String get toolRemindersDescription =>
      'Pianifica e gestisci i promemoria per il bambino.';

  @override
  String get toolSoundsTitle => 'Suoni';

  @override
  String get toolSoundsDescription =>
      'Rumore bianco e ninne nanne rilassanti per il tuo bambino.';

  @override
  String get toolCommunityChatTitle => 'Chat della Community';

  @override
  String get toolCommunityChatDescription =>
      'Connettiti e condividi con altri genitori.';

  @override
  String get toolMemoriesTitle => 'Ricordi';

  @override
  String get toolMemoriesDescription =>
      'Cattura le tappe fondamentali e i momenti preziosi.';

  @override
  String get toolMilestonesTitle => 'Tappe Fondamentali';

  @override
  String get toolMilestonesDescription =>
      'Celebra ogni piccolo passo (primo sorriso, stare seduto, gattonare…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Funzionalità Disponibili';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Moduli Personalizzati';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Nessun modulo corrisponde a \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Tutti gli Strumenti';

  @override
  String get allToolsScreenSubtitle =>
      'Esplora scorciatoie e funzionalità\ngenitoriali personalizzate.';

  @override
  String get allToolsSearchHint => 'Cerca scorciatoie...';

  @override
  String get allToolsUtilityTag => 'UTILITY';

  @override
  String get milestonesScreenTitle => 'Tappe Fondamentali';

  @override
  String get milestonesScreenSubtitle => 'Celebra ogni piccolo passo ❤';

  @override
  String get milestoneProgressHeading => 'Progresso delle Tappe';

  @override
  String get milestonesHeroTitle =>
      'Traccia i momenti speciali del tuo bambino';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Tappe raggiunte';

  @override
  String get milestonesNoNeedToTypeTitle => 'Non serve scrivere!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Tocca semplicemente quando succede. Noi registreremo la data per te';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '${days}g';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '${months}m ${days}g';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anni',
      one: '1 anno',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anni',
      one: '1 anno',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mesi',
      one: '1 mese',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Non ancora';

  @override
  String get milestoneMarkAsDoneButton => 'Segna come completato';

  @override
  String get milestoneFirstSmileTitle => 'Primo Sorriso';

  @override
  String get milestoneFirstSmileSubtitle => 'Sorridere per la prima volta';

  @override
  String get milestoneFirstLaughTitle => 'Prima Risata';

  @override
  String get milestoneFirstLaughSubtitle => 'Ridere a crepapelle';

  @override
  String get milestoneRollsOverTitle => 'Si gira';

  @override
  String get milestoneRollsOverSubtitle => 'Girarsi dalla pancia alla schiena';

  @override
  String get milestoneFirstSitTitle => 'Sta Seduto';

  @override
  String get milestoneFirstSitSubtitle => 'Stare seduto senza supporto';

  @override
  String get milestoneFirstCrawlTitle => 'Primo Gattonamento';

  @override
  String get milestoneFirstCrawlSubtitle => 'Gattonare su mani e ginocchia';

  @override
  String get milestoneFirstStandTitle => 'Prima volta in piedi';

  @override
  String get milestoneFirstStandSubtitle => 'Stare in piedi con supporto';

  @override
  String get milestoneWaveByeTitle => 'Fare Ciao Ciao';

  @override
  String get milestoneWaveByeSubtitle => 'Salutare con la mano';

  @override
  String get milestoneFirstClapTitle => 'Primo Applauso';

  @override
  String get milestoneFirstClapSubtitle => 'Battere le mani';

  @override
  String get milestoneFirstWordTitle => 'Prima Parola';

  @override
  String get milestoneFirstWordSubtitle => 'Dire la prima parola';

  @override
  String get milestoneFirstStepsTitle => 'Primi Passi';

  @override
  String get milestoneFirstStepsSubtitle => 'Camminare senza supporto';

  @override
  String get trackerAppBarTitle => 'Tracker del Bambino';

  @override
  String get trackerAppBarSubtitle => 'Traccia · Cura · Crescita';

  @override
  String get trackerLogsButton => 'Registri';

  @override
  String get trackerUndoButton => 'ANNULLA';

  @override
  String get trackerSectionFeed => 'PAPPA';

  @override
  String trackerCountToday(int count) {
    return '$count oggi';
  }

  @override
  String get trackerBreastfeedingHeading => 'Allattamento al seno';

  @override
  String get trackerBottleSolidHeading => 'Biberon e solidi';

  @override
  String get updateRequiredTitle => 'Aggiorna One Baby';

  @override
  String get updateRequiredBody =>
      'Questa versione non è aggiornata. Aggiorna per continuare a usare One Baby — ci vuole solo un attimo.';

  @override
  String get updateRequiredButton => 'Aggiorna ora';

  @override
  String get updateRequiredStoreError =>
      'Impossibile aprire lo store. Cerca One Baby su Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Allattamento\nSinistra';

  @override
  String get trackerBreastfeedingRight => 'Allattamento\nDestra';

  @override
  String get trackerTapToStop => 'Tocca per fermare';

  @override
  String get trackerTapToStart => 'Tocca per iniziare';

  @override
  String get trackerTapToLog => 'Tocca per registrare';

  @override
  String get trackerLabelBottle => 'Biberon';

  @override
  String get trackerLabelSolidFood => 'Cibo Solido';

  @override
  String get trackerLabelSolid => 'Solido';

  @override
  String get trackerLabelDiaper => 'Pannolino';

  @override
  String get trackerLabelSleep => 'Sonno';

  @override
  String get trackerLabelPump => 'Tiralatte';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'TIRALATTE';

  @override
  String get trackerPumpingInProgress => 'ESTRAZIONE…';

  @override
  String get trackerDiaperUppercase => 'PANNOLINO';

  @override
  String get trackerSleepUppercase => 'SONNO';

  @override
  String get trackerAwake => 'Sveglio';

  @override
  String get trackerSleepingEllipsis => 'Dorme...';

  @override
  String get trackerBabyIsSleepingNow => 'Il bambino sta dormendo ora';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Il bambino è attualmente sveglio';

  @override
  String get trackerStartSleepButton => 'Inizia Sonno';

  @override
  String get trackerStopSleepButton => 'Ferma Sonno';

  @override
  String get trackerGrowthUppercase => 'CRESCITA';

  @override
  String get trackerGrowthMetricWeight => 'Peso';

  @override
  String get trackerGrowthMetricHeight => 'Altezza';

  @override
  String get trackerGrowthMetricHead => 'Testa';

  @override
  String get trackerHeadCircumference => 'Circonferenza Cranica';

  @override
  String get trackerLatestEntry => 'Ultima voce';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Bassa';

  @override
  String get trackerTempStatusHigh => 'Alta';

  @override
  String get trackerTempStatusNormal => 'Normale';

  @override
  String get trackerDiaperWet => 'Bagnato';

  @override
  String get trackerDiaperDirty => 'Sporco';

  @override
  String get trackerDiaperMixed => 'Misto';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label registrato';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Troppo breve per essere registrato — sonno scartato';

  @override
  String get trackerLogSyncFailedError =>
      'Salvato solo su questo dispositivo — controlla la connessione e riprova.';

  @override
  String get trackerSleepStarted => 'Sonno iniziato';

  @override
  String get trackerPumpStarted => 'Estrazione iniziata';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Seno $side iniziato';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Seno $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sessione Tiralatte';

  @override
  String get trackerSleepStreamLabel => 'Sessione di Sonno';

  @override
  String get trackerStopButton => 'FERMA';

  @override
  String get trackerLogAFeedTitle => 'Registra una Pappa';

  @override
  String get trackerPickLoggingCategory =>
      'Scegli una categoria di registrazione';

  @override
  String get trackerStartLeft => 'Inizia Sinistra';

  @override
  String get trackerStartRight => 'Inizia Destra';

  @override
  String get trackerEnterVolume => 'Inserisci volume';

  @override
  String get trackerFoodName => 'Nome cibo';

  @override
  String get trackerBottleFeedTitle => 'Pappa Biberon';

  @override
  String get trackerHowMuchDidBabyDrink => 'Quanto ha bevuto il bambino?';

  @override
  String get trackerCancelButton => 'Annulla';

  @override
  String get trackerManualFeedTitle => 'Aggiungi poppata';

  @override
  String get trackerManualFeedSubtitle => 'Registra una poppata già avvenuta';

  @override
  String get trackerStartOrManualSubtitle => 'Come vuoi registrarlo?';

  @override
  String get trackerStartTimerLabel => 'Avvia timer';

  @override
  String get trackerStartTimerHint => 'Segui in diretta da ora';

  @override
  String get trackerEnterManuallyLabel => 'Inserisci manualmente';

  @override
  String get trackerEnterManuallyHint => 'Già avvenuto: scegli l’ora';

  @override
  String get trackerManualPumpTitle => 'Aggiungi tiralatte';

  @override
  String get trackerManualPumpSubtitle =>
      'Registra una sessione di tiralatte già avvenuta';

  @override
  String get trackerManualSleepTitle => 'Aggiungi sonno';

  @override
  String get trackerManualSleepSubtitle => 'Registra un pisolino già avvenuto';

  @override
  String trackerManualStartedAt(String time) {
    return 'Iniziato $time';
  }

  @override
  String get trackerManualToday => 'Oggi';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registra';

  @override
  String get trackerManualDurationError =>
      'Inserisci una durata tra 1 e 1440 minuti';

  @override
  String get trackerSaveDataButton => 'Salva Dati';

  @override
  String get trackerEnterVolumeRangeError =>
      'Inserisci un volume tra 1 e 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Cibo Solido';

  @override
  String get trackerWhatDidBabyEat => 'Cosa ha mangiato il bambino?';

  @override
  String get trackerSolidFoodHint => 'es. Banana schiacciata, porridge';

  @override
  String get trackerSaveLogButton => 'Salva Registro';

  @override
  String get trackerDiaperChangeTitle => 'Cambio Pannolino';

  @override
  String get trackerWhatKindWasIt => 'Com\'era?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sessione di Estrazione Completata';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Quanto hai estratto? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Salta Volume';

  @override
  String get trackerConfirmSaveButton => 'Conferma Salvataggio';

  @override
  String get trackerLogGrowthTitle => 'Registra Crescita';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Quale misurazione stai aggiungendo?';

  @override
  String get trackerSaveButton => 'Salva';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Inserisci un $metric tra $lo e $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Registra Temperatura';

  @override
  String get trackerWhatsBabysTemperature =>
      'Qual è la temperatura del bambino?';

  @override
  String get trackerLogTemperatureButton => 'Registra Temperatura';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Inserisci una temperatura tra $lo e $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analizzatore di Pianto';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Comprendi il pianto del tuo bambino con l\'AI';

  @override
  String get homeSlideCryAnalyzerButton => 'Analizza Ora';

  @override
  String get homeSlideHealthRecordTitle => 'Cartella Clinica';

  @override
  String get homeSlideTrackerTitle => 'Tracker del Bambino';

  @override
  String get homeQuickToolDietChart => 'Tabella Alimentare';

  @override
  String get homeQuickToolSounds => 'Suoni';

  @override
  String get homeQuickToolVaccination => 'Vaccinazione';

  @override
  String get homeQuickToolCommunity => 'Community';

  @override
  String get homeQuickToolMilestones => 'Tappe Fondamentali';

  @override
  String get homeQuickToolMemories => 'Ricordi';

  @override
  String get homeGreetingHello => 'Ciao,';

  @override
  String get homeDefaultBabyName => 'Il tuo Bambino';

  @override
  String get homeWelcomeGreeting => 'Benvenuto 👋';

  @override
  String get homeSleepPredictionTitle => 'Previsione del Sonno';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Prevedi con precisione la prossima finestra di sonno del tuo bambino.';

  @override
  String get homeViewSleepPredictionButton => 'Vedi Previsione Sonno';

  @override
  String get homeSmartToolsSectionTitle => 'STRUMENTI SMART';

  @override
  String get homeSectionViewAll => 'Vedi Tutto';

  @override
  String get homeTodaysRhythmTitle => 'Ritmo di Oggi';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'REGISTRAZIONE RAPIDA';

  @override
  String get homeQuickLogFeedTitle => 'Pappa';

  @override
  String get homeQuickLogSleepTitle => 'Sonno';

  @override
  String get homeQuickLogPumpTitle => 'Tiralatte';

  @override
  String get homeQuickLogDiaperTitle => 'Pannolino';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volte',
      one: '1 volta',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pisolini',
      one: '1 pisolino',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Consiglio del Giorno';

  @override
  String get homeOpenFullTrackerButton => 'Apri tracker completo →';

  @override
  String get homeLogAFeedSheetTitle => 'Registra una pappa';

  @override
  String get homeFeedOptionBreastLeft => 'Allattamento — Sinistra';

  @override
  String get homeFeedLabelBreastLeft => 'Seno Sinistro';

  @override
  String get homeFeedOptionBreastRight => 'Allattamento — Destra';

  @override
  String get homeFeedLabelBreastRight => 'Seno Destro';

  @override
  String get homeFeedOptionBottle => 'Biberon — inserisci ml';

  @override
  String get homeBottleFeedSheetTitle => 'Pappa biberon';

  @override
  String get homeFeedLabelBottle => 'Biberon';

  @override
  String get homeFeedOptionSolid => 'Solidi — inserisci nome';

  @override
  String get homeSolidFoodSheetTitle => 'Cibo solido';

  @override
  String get homeSolidFoodHint => 'es. Banana schiacciata';

  @override
  String get homeFeedLabelSolid => 'Solido';

  @override
  String get homeLogPumpingSheetTitle => 'Registra estrazione';

  @override
  String get homePumpLabel => 'Tiralatte';

  @override
  String get homeLogDiaperSheetTitle => 'Registra cambio pannolino';

  @override
  String get homeDiaperKindWet => 'Bagnato';

  @override
  String get homeDiaperKindDirty => 'Sporco';

  @override
  String get homeDiaperKindMixed => 'Misto';

  @override
  String get homeDiaperLabel => 'Pannolino';

  @override
  String get homeAmountVolumeError => 'Inserisci un volume tra 1 e 500 ml';

  @override
  String get homeGenericSaveButton => 'Salva';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note registrato';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label registrato';
  }

  @override
  String get homeTipDailyRoutine =>
      'Segui una routine della nanna per aiutare il tuo bambino ad addormentarsi più velocemente.';

  @override
  String get homeTipTummyTime =>
      'Il tempo sulla pancia da sveglio rafforza i muscoli del collo e delle spalle.';

  @override
  String get homeTipHungerCues =>
      'Rispondi ai primi segnali di fame: cercare il seno e succhiarsi le mani precedono il pianto.';

  @override
  String get homeTipDimRoom =>
      'Una stanza calma e poco illuminata di notte aiuta il bambino a distinguere il giorno dalla notte.';

  @override
  String get homeTipTalkSing =>
      'Parla e canta spesso al tuo bambino: stimola il linguaggio fin dal primo giorno.';

  @override
  String get homeTipBurping =>
      'Fai fare il ruttino a metà e dopo ogni poppata per ridurre l\'aria.';

  @override
  String get homeTipWakeWindows =>
      'Osserva le finestre di veglia: un bambino troppo stanco fa più fatica ad addormentarsi.';

  @override
  String get homeTipSkinToSkin =>
      'Il contatto pelle a pelle calma il bambino e aiuta a regolare la temperatura.';

  @override
  String get homeTipSterilise =>
      'Sterilizza i biberon e lavati le mani prima di preparare ogni poppata.';

  @override
  String get homeTipWetDiapers =>
      'Controlla i pannolini bagnati: 6 o più al giorno indicano solitamente che il bambino mangia bene.';

  @override
  String get homeTipCereal =>
      'Non aggiungere mai cereali al biberon a meno che non sia consigliato dal pediatra.';

  @override
  String get homeTipReadDaily =>
      'Leggi al tuo bambino ogni giorno: anche i neonati amano il ritmo della tua voce.';

  @override
  String get homeTipOneFoodAtATime =>
      'Offri un nuovo alimento alla volta e attendi 3 giorni prima del successivo.';

  @override
  String get homeTipBareCrib =>
      'Mantieni la culla libera: niente cuscini, coperte o giocattoli per un sonno sicuro.';

  @override
  String get bottomNavHome => 'Home';

  @override
  String get bottomNavCry => 'Pianto';

  @override
  String get bottomNavQuickLog => 'Registra';

  @override
  String get bottomNavReminders => 'Promemoria';

  @override
  String get bottomNavProfile => 'Profilo';

  @override
  String get phoneOtpInvalidNumber =>
      'Inserisci un numero di cellulare valido di 10 cifre';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Codice inviato a +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Inserisci il codice';

  @override
  String get phoneOtpLoginTitle => 'Accedi con telefono';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Abbiamo inviato un codice a 6 cifre a +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Ti invieremo un codice a 6 cifre per verificare il tuo numero.';

  @override
  String get phoneOtpMobileNumberHint => 'Numero di cellulare';

  @override
  String get phoneOtpSendCodeButton => 'Invia Codice';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifica & Continua';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Rinvia codice tra ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Rinvia codice';

  @override
  String get phoneOtpChangeNumberButton => 'Cambia numero';

  @override
  String get authEnterEmailFirst =>
      'Inserisci la tua email sopra, poi tocca Password dimenticata.';

  @override
  String get authResetLinkSentIfExists =>
      'Se esiste un account per quell\'email, è stato inviato un link di ripristino.';

  @override
  String get authResetEmailFailed =>
      'Impossibile inviare l\'email di ripristino. Riprova.';

  @override
  String get authYourNameLabel => 'Il tuo Nome';

  @override
  String get authYourNameHint => 'es. Mario Rossi';

  @override
  String get authNameRequiredError => 'Il nome è richiesto';

  @override
  String get authEmailAddressLabel => 'Indirizzo email';

  @override
  String get authEmailAddressHint => 'tuo@esempio.com';

  @override
  String get authEmailRequiredError => 'L\'email è richiesta';

  @override
  String get authEmailInvalidError => 'Inserisci un\'email valida';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordHint => 'Min. 6 caratteri';

  @override
  String get authPasswordRequiredError => 'La password è richiesta';

  @override
  String get authPasswordTooShortError =>
      'La password deve avere almeno 8 caratteri';

  @override
  String get authPasswordComplexityError =>
      'La password deve contenere una lettera e un numero';

  @override
  String get authForgotPasswordLink => 'Password dimenticata?';

  @override
  String get authSignInButton => 'Accedi';

  @override
  String get authSignUpButton => 'Registrati';

  @override
  String get authOrContinueWith => 'o continua con';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefono';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Non hai un account? ';

  @override
  String get authHaveAccountPrompt => 'Hai già un account? ';

  @override
  String get authContinueAsDemo => 'Continua come Demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Accesso Google non disponibile — configurazione mancante.';

  @override
  String get authGoogleSignInFailed => 'Accesso Google fallito. Riprova.';

  @override
  String get authAppleSignInFailed => 'Accesso Apple fallito. Riprova.';

  @override
  String get babyDetailsPhotoPickerError =>
      'Impossibile aprire la selezione foto';

  @override
  String get babyDetailsSelectDobError =>
      'Seleziona la data di nascita del tuo bambino';

  @override
  String get babyDetailsSelectGenderError =>
      'Seleziona il sesso del tuo bambino';

  @override
  String get babyDetailsDefaultBabyName => 'Il tuo Bambino';

  @override
  String get babyDetailsSaveError => 'Impossibile salvare. Riprova.';

  @override
  String get babyDetailsAppBarTitle => 'Parlaci del tuo bambino';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Personalizziamo il viaggio del tuo piccolo';

  @override
  String get babyDetailsNameLabel => 'Nome del bambino (opzionale)';

  @override
  String get babyDetailsNameHint => 'Leo';

  @override
  String get babyDetailsBirthDateLabel => 'Data di nascita';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Seleziona data';

  @override
  String get babyDetailsGenderLabel => 'Sesso';

  @override
  String get babyDetailsGenderBoy => 'Maschio';

  @override
  String get babyDetailsGenderGirl => 'Femmina';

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
  String get babyDetailsDimensionsLabel => 'Dimensioni';

  @override
  String get babyDetailsOptionalTag => '(opzionale)';

  @override
  String get babyDetailsHeightLabel => 'Altezza';

  @override
  String get babyDetailsWeightLabel => 'Peso';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Circonferenza cranica';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Salva tutti i dettagli';

  @override
  String get babyDetailsSkipButton => 'Salta per ora';

  @override
  String get languageChooseYourLanguageTitle => 'Scegli la tua Lingua';

  @override
  String get languageChangeAnytimeInSettings =>
      'Puoi cambiarla in qualsiasi momento nelle Impostazioni.';

  @override
  String get languageSearchHint => 'Cerca lingue';

  @override
  String get languageNoLanguagesFound => 'Nessuna lingua trovata';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Prova a cercare con parole chiave diverse';

  @override
  String get languageRecommendedSectionTitle => 'CONSIGLIATO';

  @override
  String get languageIndianLanguagesSectionTitle => 'LINGUE INDIANE';

  @override
  String languageCountLanguages(int count) {
    return '$count lingue';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LINGUE NAZIONALI';

  @override
  String languageCountCountries(int count) {
    return '$count paesi';
  }

  @override
  String get languageShowLess => 'Mostra meno';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count altre lingue';
  }

  @override
  String get languageIndianLanguagesLabel => 'Lingue Indiane';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count altri paesi';
  }

  @override
  String get languageCountryLanguagesLabel => 'Lingue Nazionali';

  @override
  String get languageContinueButton => 'Continua';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Altre Lingue Indiane';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Altre lingue indiane saranno disponibili presto!';

  @override
  String get languageMoreCountriesDialogTitle => 'Altri Paesi';

  @override
  String get languageMoreCountriesDialogBody =>
      'Altri paesi saranno disponibili presto!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dashboard';

  @override
  String get adminTabUsers => 'Utenti';

  @override
  String get adminTabMessages => 'Messaggi';

  @override
  String get adminTabPrompts => 'Prompt';

  @override
  String get adminTabSamples => 'Campioni';

  @override
  String get adminTabTools => 'Strumenti';

  @override
  String get adminPanelTitle => 'Pannello Admin';

  @override
  String get adminNoAccessTitle => 'Nessun Accesso';

  @override
  String get adminAccessRequiredBody => 'Accesso admin richiesto';

  @override
  String get adminStatTotalUsers => 'Utenti Totali';

  @override
  String get adminStatActiveUsers => 'Utenti Attivi';

  @override
  String get adminStatMessages => 'Messaggi';

  @override
  String get adminStatCryAnalyses => 'Analisi Pianto';

  @override
  String get adminStatPrompts => 'Prompt';

  @override
  String get adminStatCrySamples => 'Campioni Pianto';

  @override
  String get adminDashboardHeading => 'Dashboard Admin';

  @override
  String get adminPlatformOverviewSubtitle => 'Panoramica Piattaforma One Baby';

  @override
  String get adminPlatformStatsHeading => 'Statistiche Piattaforma';

  @override
  String get adminSearchUsersHint => 'Cerca utenti…';

  @override
  String get adminFilterAll => 'Tutti';

  @override
  String get adminFilterAdmins => 'Admin';

  @override
  String get adminFilterUsers => 'Utenti';

  @override
  String get adminFilterBanned => 'Bannati';

  @override
  String get adminNoUsersFound => 'Nessun utente trovato';

  @override
  String adminErrorWithMessage(String message) {
    return 'Errore: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Elimina Utente';

  @override
  String adminDeleteUserBody(String name) {
    return 'Eliminare $name? Questa azione non può essere annullata.';
  }

  @override
  String get adminCancelButton => 'Annulla';

  @override
  String get adminDeleteButton => 'Elimina';

  @override
  String get adminUnknownLabel => 'Sconosciuto';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Bannato';

  @override
  String get adminMakeAdminAction => 'Rendi Admin';

  @override
  String get adminRemoveAdminAction => 'Rimuovi Admin';

  @override
  String get adminUnbanUserAction => 'Sbanna Utente';

  @override
  String get adminBanUserAction => 'Banna Utente';

  @override
  String adminSelectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count messaggi';
  }

  @override
  String get adminSelectAction => 'Seleziona';

  @override
  String get adminNoMessages => 'Nessun messaggio';

  @override
  String get adminDeleteMessageTitle => 'Elimina Messaggio';

  @override
  String get adminDeleteMessageBody =>
      'Eliminare questo messaggio? Questa azione non può essere annullata.';

  @override
  String get adminDeleteMessagesTitle => 'Elimina Messaggi';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Eliminare $count messaggi?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Utente';

  @override
  String adminPromptsCount(int count) {
    return '$count prompt';
  }

  @override
  String get adminNewButton => 'Nuovo';

  @override
  String get adminNoPrompts => 'Nessun prompt';

  @override
  String get adminEditPromptTitle => 'Modifica Prompt';

  @override
  String get adminNewPromptTitle => 'Nuovo Prompt';

  @override
  String get adminNameFieldLabel => 'Nome';

  @override
  String get adminContentFieldLabel => 'Contenuto';

  @override
  String get adminSaveButton => 'Salva';

  @override
  String get adminDeletePromptTitle => 'Elimina Prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'questo prompt';

  @override
  String get adminUntitledLabel => 'Senza titolo';

  @override
  String get adminBadgeActive => 'Attivo';

  @override
  String adminSamplesCount(int count) {
    return '$count campioni';
  }

  @override
  String get adminNoCrySamples => 'Nessun campione di pianto';

  @override
  String get adminEditSampleTitle => 'Modifica Campione';

  @override
  String get adminNewCrySampleTitle => 'Nuovo Campione di Pianto';

  @override
  String get adminLabelFieldHint => 'Etichetta (es. Fame)';

  @override
  String get adminAudioUrlFieldLabel => 'URL Audio';

  @override
  String get adminNotesFieldLabel => 'Note';

  @override
  String get adminDeleteSampleTitle => 'Elimina Campione';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Eliminare \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'questo campione';

  @override
  String get adminToggleToolVisibilityBody =>
      'Attiva/disattiva visibilità strumento per tutti gli utenti';

  @override
  String get adminHiddenToolsSaved => 'Strumenti nascosti salvati';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Salvataggio strumenti nascosti fallito: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analizzatore di Pianto';

  @override
  String get adminDefaultToolSleepTracker => 'Tracker Sonno';

  @override
  String get adminDefaultToolDailyTracker => 'Tracker Giornaliero';

  @override
  String get adminDefaultToolVaccination => 'Vaccinazione';

  @override
  String get adminDefaultToolReminders => 'Promemoria';

  @override
  String get adminDefaultToolMemories => 'Ricordi';

  @override
  String get adminDefaultToolCommunity => 'Community';

  @override
  String get adminDefaultToolSoothingSounds => 'Suoni Rilassanti';

  @override
  String get adminDefaultToolTipsAdvice => 'Consigli & Suggerimenti';

  @override
  String get adminDefaultToolWaterTracker => 'Tracker Acqua';

  @override
  String get notificationsScreenTitle => 'Notifiche';

  @override
  String get notificationsTimeJustNow => 'Proprio ora';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m fa';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}h fa';
  }

  @override
  String get notificationsTimeYesterday => 'Ieri';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}g fa';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}s fa';
  }

  @override
  String get notificationsEmptyTitle => 'Nessuna notifica ancora';

  @override
  String get notificationsEmptyBody =>
      'Sei aggiornato! Ti avviseremo di promemoria, tappe fondamentali e consigli utili.';

  @override
  String get notificationsSetReminderButton => 'Imposta un Promemoria';

  @override
  String get notificationsErrorTitle => 'Impossibile caricare le notifiche';

  @override
  String get notificationsErrorBody => 'Controlla la connessione e riprova.';

  @override
  String get notificationsTryAgainButton => 'Riprova';

  @override
  String get communityScreenTitle => 'Community';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 mesi';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 mesi';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 mesi';

  @override
  String get communityCategorySleep => 'Sonno';

  @override
  String get communityLoadError => 'Impossibile caricare la community';

  @override
  String get communityComposerHint => 'Scrivi qualcosa...';

  @override
  String get communityPostFailed => 'Impossibile pubblicare — riprova';

  @override
  String get communityHideReplies => 'Nascondi risposte';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vedi $count altre risposte',
      one: 'Vedi 1 altra risposta',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Genitore';

  @override
  String get communityMenuDelete => 'Elimina post';

  @override
  String get communityMenuReport => 'Segnala post';

  @override
  String get communityMenuBlock => 'Blocca questo utente';

  @override
  String get communityDeleteConfirmTitle => 'Eliminare questo post?';

  @override
  String get communityReportedToast =>
      'Grazie per la segnalazione. Esamineremo questo post.';

  @override
  String get communityBlockedToast => 'Non vedrai più i post di questo utente.';

  @override
  String get communityRulesTitle => 'Regole della community';

  @override
  String get communityRulesBody =>
      'Questo è uno spazio gentile e di supporto per i genitori. Pubblicando, accetti di non condividere contenuti offensivi, d\'odio, sessuali o molesti, né spam. I post che violano queste regole vengono rimossi e puoi segnalare o bloccare chiunque le violi.';

  @override
  String get communityRulesAgree => 'Accetto';

  @override
  String get communityPostRejected =>
      'Il tuo post contiene un linguaggio non consentito qui. Modificalo e riprova.';

  @override
  String get communityRetryButton => 'Riprova';

  @override
  String get communityEmptyState =>
      'Nessun post ancora. Sii il primo a salutare!';

  @override
  String get searchScreenHint => 'Cerca strumenti, consigli, schermate…';

  @override
  String get searchEmptyStateTitle => 'Cosa stai cercando?';

  @override
  String get searchEmptyStateSubtitle =>
      'Cerca strumenti, schermate e consigli utili in un unico posto.';

  @override
  String get searchSuggestionSleep => 'Sonno';

  @override
  String get searchSuggestionFeed => 'Pappa';

  @override
  String get searchSuggestionCry => 'Pianto';

  @override
  String get searchSuggestionVaccine => 'Vaccino';

  @override
  String get searchSuggestionSounds => 'Suoni';

  @override
  String get searchSuggestionTips => 'Consigli';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Nessun risultato per \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Prova parole chiave diverse o sfoglia Tutti gli Strumenti.';

  @override
  String get searchBrowseAllToolsButton => 'Sfoglia Tutti gli Strumenti';

  @override
  String get searchItemCryAnalyzerTitle => 'Analizzatore di Pianto';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifica il significato del pianto del tuo bambino';

  @override
  String get searchItemSleepTrackerTitle => 'Tracker Sonno';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Registra e monitora ogni sessione di sonno';

  @override
  String get searchItemSleepAnalysisTitle => 'Analisi del Sonno';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Grafici e approfondimenti dai tuoi dati di sonno';

  @override
  String get searchItemSleepPredictionTitle => 'Previsione del Sonno';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Previsione della prossima finestra di sonno basata sull\'AI';

  @override
  String get searchItemFeedTrackerTitle => 'Tracker Pappe';

  @override
  String get searchItemFeedTrackerSubtitle => 'Traccia biberon, solidi e acqua';

  @override
  String get searchItemBreastfeedingTitle => 'Allattamento al seno';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Cronometra e registra le sessioni di allattamento';

  @override
  String get searchItemWaterTrackerTitle => 'Tracker Acqua';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitora la tua acqua giornaliera e l\'idratazione';

  @override
  String get searchItemVaccinationTitle => 'Vaccinazione';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendario delle vaccinazioni e monitoraggio';

  @override
  String get searchItemDietChartTitle => 'Tabella Alimentare';

  @override
  String get searchItemDietChartSubtitle =>
      'Introduzione di cibi adatti all\'età';

  @override
  String get searchItemMemoriesTitle => 'Ricordi';

  @override
  String get searchItemMemoriesSubtitle =>
      'Cattura tappe fondamentali e momenti preziosi';

  @override
  String get searchItemSoundsTitle => 'Suoni';

  @override
  String get searchItemSoundsSubtitle =>
      'Rumore bianco e ninne nanne per il tuo bambino';

  @override
  String get searchItemTipsHelpTitle => 'Consigli & Aiuto';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Consigli genitoriali basati su evidenze per età';

  @override
  String get searchItemMythBustersTitle => 'Sfata i Miti';

  @override
  String get searchItemMythBustersSubtitle =>
      'Sfata i miti comuni sulla cura del bambino';

  @override
  String get searchItemHelpfulVideosTitle => 'Video Utili';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Video curati su pappe, sonno e altro';

  @override
  String get searchItemReassuranceTitle => 'Rassicurazione';

  @override
  String get searchItemReassuranceSubtitle =>
      'Promemoria gentili per genitori alla prima esperienza';

  @override
  String get searchItemCommunityTitle => 'Community';

  @override
  String get searchItemCommunitySubtitle =>
      'Connettiti e condividi con altri genitori';

  @override
  String get searchItemRemindersTitle => 'Promemoria';

  @override
  String get searchItemRemindersSubtitle =>
      'Imposta avvisi personalizzati per pappe e medicine';

  @override
  String get searchItemHealthRecordsTitle => 'Cartelle Cliniche';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Cartelle cliniche elettroniche criptate per il tuo bambino';

  @override
  String get searchItemMilestonesTitle => 'Tappe Fondamentali';

  @override
  String get searchItemMilestonesSubtitle =>
      'Celebra ogni piccolo passo (primo sorriso, stare seduto, gattonare…)';

  @override
  String get searchItemProfileTitle => 'Profilo';

  @override
  String get searchItemProfileSubtitle =>
      'Visualizza e aggiorna le impostazioni del tuo account';

  @override
  String get searchItemNotificationsTitle => 'Notifiche';

  @override
  String get searchItemNotificationsSubtitle =>
      'Vedi tutte le tue notifiche recenti';

  @override
  String get ehrCategoryAll => 'Tutti';

  @override
  String get ehrCategoryDoctorVisit => 'Visita medica';

  @override
  String get ehrCategoryPrescription => 'Prescrizione';

  @override
  String get ehrCategoryAllergy => 'Allergia';

  @override
  String get ehrCategoryLabResults => 'Risultati di laboratorio';

  @override
  String get ehrScreenTitle => 'Cartelle Cliniche';

  @override
  String get ehrScreenSubtitle =>
      'Gestisci e accedi in modo sicuro alle tue informazioni sanitarie';

  @override
  String get ehrAddButton => 'Aggiungi';

  @override
  String get ehrDataProtectedBanner => 'I tuoi dati sono protetti e criptati';

  @override
  String get ehrPrivacyFooterTitle => 'La tua privacy, la nostra priorità';

  @override
  String get ehrPrivacyFooterBody =>
      'Utilizziamo la crittografia standard del settore per mantenere le tue informazioni sanitarie private e sicure.';

  @override
  String get ehrDeleteRecordTitle => 'Eliminare record?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Rimuovere \"$title\"? Questa azione non può essere annullata.';
  }

  @override
  String get ehrDeleteButton => 'Elimina';

  @override
  String get ehrAttachmentFallback => 'Allegato';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Nessun record corrispondente';

  @override
  String get ehrNoRecordsYetTitle => 'Nessuna cartella clinica ancora';

  @override
  String get ehrTryDifferentFilterBody =>
      'Prova a selezionare un filtro di categoria diverso.';

  @override
  String get ehrEmptyStateBody =>
      'Aggiungi visite mediche, prescrizioni, allergie e risultati di laboratorio in modo che siano a portata di mano al prossimo appuntamento.';

  @override
  String get ehrAddFirstRecordButton => 'Aggiungi il tuo primo record';

  @override
  String get ehrGalleryPermissionError =>
      'Impossibile aprire la galleria — controlla i permessi foto';

  @override
  String get ehrFileTooLargeError => 'File troppo grande — max 5 MB';

  @override
  String get ehrPickDocumentError => 'Impossibile selezionare un documento';

  @override
  String get ehrTitleRequiredError => 'Aggiungi un titolo';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Allega un documento o una foto per $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nuova cartella clinica';

  @override
  String get ehrEditRecordTitle => 'Modifica record';

  @override
  String get ehrTitleFieldLabel => 'Titolo';

  @override
  String get ehrTitleFieldHint => 'es. Controllo pediatrico';

  @override
  String get ehrCategoryFieldLabel => 'Categoria';

  @override
  String get ehrDateFieldLabel => 'Data';

  @override
  String get ehrDetailsFieldLabel => 'Dettagli';

  @override
  String get ehrDetailsFieldHint => 'Note, dosaggio, nome del medico, ecc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Allegato (richiesto)';

  @override
  String get ehrAttachmentOptionalLabel => 'Allegato (opzionale)';

  @override
  String get ehrAttachedFileFallback => 'File allegato';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Documento';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Registra un pianto e ottieni approfondimenti AI in pochi secondi.';

  @override
  String get cryAnalyzerConsentTitle => 'Analisi del Pianto tramite AI';

  @override
  String get cryAnalyzerConsentBody =>
      'Registriamo una breve clip audio e la inviamo al nostro server sicuro, che utilizza OpenAI per analizzare il pianto.\n\n• L\'audio viene elaborato in memoria e mai salvato\n• Solo il risultato (es. \"Affamato\") viene conservato nella tua cronologia\n• Puoi eliminare le voci della cronologia in qualsiasi momento';

  @override
  String get cryAnalyzerConsentCancelButton => 'Annulla';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continua';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Pappa registrata ✓';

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
      'Offri una poppata, al seno o con il biberon, come fa di solito il tuo bambino.';

  @override
  String get cryStepsHungry2 =>
      'Fai attenzione ai segnali di fame, come cercare il seno o succhiarsi le mani.';

  @override
  String get cryStepsHungry3 =>
      'Fai fare il ruttino a metà e alla fine della poppata.';

  @override
  String get cryStepsSleepy1 =>
      'Abbassa le luci e mantieni la stanza calma e silenziosa.';

  @override
  String get cryStepsSleepy2 =>
      'Tieni il bambino vicino a te e cullalo dolcemente.';

  @override
  String get cryStepsSleepy3 =>
      'Metti il bambino a pancia in su quando è assonnato ma ancora sveglio.';

  @override
  String get cryStepsPain1 =>
      'Controlla il pannolino e cambialo se è bagnato o sporco.';

  @override
  String get cryStepsPain2 =>
      'Tieni il bambino in verticale per il ruttino, o massaggiagli dolcemente la pancia.';

  @override
  String get cryStepsPain3 =>
      'Assicurati che non abbia troppo caldo o freddo e che i vestiti non stringano.';

  @override
  String get cryStepsAttention1 =>
      'Prendi in braccio il bambino e tienilo vicino a te.';

  @override
  String get cryStepsAttention2 =>
      'Parla o canta a bassa voce e guardalo dolcemente negli occhi.';

  @override
  String get cryStepsAttention3 =>
      'Se c\'è confusione o rumore, spostati in una stanza più tranquilla.';

  @override
  String get cryStepsUncertain1 =>
      'Tieni il bambino vicino a te e calmalo con dolcezza.';

  @override
  String get cryStepsUncertain2 =>
      'Controlla le basi: pannolino, ultima poppata e temperatura.';

  @override
  String get cryStepsUncertain3 =>
      'Se il pianto ti sembra insolito per il tuo bambino, chiama il pediatra.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'L\'accesso al microfono è disattivato. Abilitalo nelle Impostazioni per registrare un pianto.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Il permesso per il microfono è richiesto.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Impossibile avviare la registrazione. Riprova.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Troppo breve. Registra almeno qualche secondo di pianto.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Non ho sentito un pianto — avvicinati al tuo bambino e riprova.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Qualcosa è andato storto durante l\'analisi del pianto. Riprova.';

  @override
  String get cryAnalyzerGenericError => 'Qualcosa è andato storto. Riprova.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analisi in corso…';

  @override
  String get cryAnalyzerTapToRecord => 'Tocca per Registrare';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Siamo qui per aiutarti a capire meglio il tuo bambino.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privato';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'I tuoi dati rimangono sicuri e protetti';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Affidabile';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Usato e amato dai genitori';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analisi rimaste oggi';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Analisi recenti';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SICURO';
  }

  @override
  String get cryAnalyzerResultHmm => 'MHM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'IPOTESI MIGLIORE $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'IL BAMBINO SEMBRA $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Il pianto non era abbastanza chiaro per essere sicuri — trattalo come un punto di partenza e segui il tuo istinto.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Potrebbe anche essere: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Se questo pianto continua o sembra insolito per il tuo bambino, segui il tuo istinto e contatta il pediatra.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Cosa fare ora';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Registra la pappa successiva';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Inizia sonno nel tracker';

  @override
  String get cryAnalyzerFeedbackThanks => 'Grazie per il feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Era corretto?';

  @override
  String get cryAnalyzerListenAgainButton => 'Ascolta di nuovo';

  @override
  String get cryAnalyzerDoneButton => 'Fatto';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Questa è una guida, non una diagnosi medica.  ·  $count rimaste oggi';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Questa è una guida, non una diagnosi medica.';

  @override
  String get cryAnalyzerTryAgainButton => 'Riprova';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Apri Impostazioni';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'proprio ora';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m fa';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}h fa';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}g fa';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Ultima pappa:';

  @override
  String get memoriesScreenTitle => 'Ricordi';

  @override
  String get memoriesScreenSubtitle => 'Custodisci ogni piccolo momento ⭐';

  @override
  String get memoriesAddMemoryButton => 'Aggiungi Ricordo';

  @override
  String get memoriesDeleteConfirmTitle => 'Eliminare ricordo?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Rimuovere \"$title\"? Questa azione non può essere annullata.';
  }

  @override
  String get memoriesCancelButton => 'Annulla';

  @override
  String get memoriesDeleteButton => 'Elimina';

  @override
  String get memoriesDeletedToast => 'Ricordo eliminato';

  @override
  String get memoriesDeleteFailedToast => 'Impossibile eliminare il ricordo';

  @override
  String get memoriesSavedToast => 'Ricordo salvato magnificamente!';

  @override
  String get memoriesSaveFailedToast =>
      'Impossibile salvare — controlla la connessione e riprova';

  @override
  String get memoriesRetryButton => 'Riprova';

  @override
  String get memoriesNoMemoriesYet =>
      'Nessun ricordo catturato ancora. Tocca sotto per iniziare!';

  @override
  String get memoriesGalleryPermissionError =>
      'Impossibile aprire la galleria — controlla i permessi foto';

  @override
  String get memoriesTakePhoto => 'Scatta foto';

  @override
  String get memoriesChooseFromGallery => 'Scegli dalla galleria';

  @override
  String get memoriesCameraError =>
      'Impossibile aprire la fotocamera. Puoi scegliere una foto dalla galleria.';

  @override
  String get memoriesTitleRequiredError =>
      'Aggiungi un titolo per questo ricordo';

  @override
  String get memoriesAddNewMemoryTitle => 'Aggiungi Nuovo Ricordo';

  @override
  String get memoriesTapToAddPhoto => 'Tocca per aggiungere una foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Le foto sono archiviate in modo sicuro con il tuo account e visibili solo a te. Evita foto con informazioni sensibili.';

  @override
  String get memoriesTitleFieldLabel => 'Titolo *';

  @override
  String get memoriesTitleFieldHint => 'es., Primo sorriso, Primi passi…';

  @override
  String get memoriesNoteFieldLabel => 'Nota (opzionale)';

  @override
  String get memoriesNoteFieldHint => 'Descrivi questo momento speciale…';

  @override
  String get memoriesSaveMemoryButton => 'Salva Ricordo';

  @override
  String get memoriesEmptyTitle => 'Aggiungi il tuo primo ricordo';

  @override
  String get memoriesEmptyBody =>
      'Tocca il pulsante + sopra per aggiungere\nuna foto o un video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privato & Sicuro';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Solo tu puoi vedere i tuoi ricordi.';

  @override
  String get memoriesFeatureBackupTitle => 'Backup Automatico';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'I tuoi ricordi sono al sicuro con noi.';

  @override
  String get memoriesFeatureTimelineTitle => 'Cronologia Momenti';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Guarda il tuo bambino crescere giorno dopo giorno.';

  @override
  String get memoriesSafeFooterTitle => 'I tuoi ricordi sono al sicuro';

  @override
  String get memoriesSafeFooterBody =>
      'Manteniamo i tuoi ricordi privati e sicuri.';

  @override
  String get userProfileUpdatedSuccess => 'Profilo aggiornato con successo!';

  @override
  String get userProfileEditTitle => 'Modifica Profilo';

  @override
  String get userProfileTapToChangePhoto => 'Tocca per cambiare foto';

  @override
  String get userProfileDisplayNameLabel => 'Nome Visualizzato';

  @override
  String get userProfileYourNameHint => 'Il tuo nome';

  @override
  String get userProfileEmailLabel => 'Email';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Salva Modifiche';

  @override
  String get userProfileEmptyNameError =>
      'Il nome visualizzato non può essere vuoto';

  @override
  String get userProfileSaveFailedError =>
      'Impossibile salvare il profilo. Riprova.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Imposta prima i dettagli del bambino';

  @override
  String get profilePhotoUpdated => 'Foto aggiornata';

  @override
  String get profilePhotoUpdateFailed => 'Impossibile aggiornare la foto';

  @override
  String get profileMetricWeight => 'Peso';

  @override
  String get profileMetricHeight => 'Altezza';

  @override
  String get profileMetricHeadCircumference => 'Circonferenza Cranica';

  @override
  String get profileWeightHint => 'es. 5.2';

  @override
  String get profileHeightHint => 'es. 62.0';

  @override
  String get profileHeadHint => 'es. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Aggiorna $metric';
  }

  @override
  String get profileSignOutTitle => 'Esci';

  @override
  String get profileSignOutConfirmBody => 'Sei sicuro?';

  @override
  String get profileSignOutButton => 'Esci';

  @override
  String get profileWeightLabel => 'PESO';

  @override
  String get profileHeightLabel => 'ALTEZZA';

  @override
  String get profileHeadCircLabel => 'CIRCONF. CRANICA';

  @override
  String get profileEditBabyDetails => 'Modifica dettagli bambino';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nome, compleanno, misurazioni';

  @override
  String get profileNotifications => 'Notifiche';

  @override
  String get profileNotificationsSubtitle => 'Avvisi & suoni';

  @override
  String get profileLanguage => 'Lingua';

  @override
  String get profileLanguageSubtitle => 'Italiano';

  @override
  String get profileSettings => 'Impostazioni';

  @override
  String get profileSettingsSubtitle => 'Preferenze generali';

  @override
  String get addReminderScreenTitle => 'Aggiungi Promemoria';

  @override
  String get addReminderScreenSubtitle => 'Cosa vorresti aggiungere?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicina';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Imposta promemoria medicine';

  @override
  String get addReminderCategoryFeedTitle => 'Pappa';

  @override
  String get addReminderCategoryFeedSubtitle => 'Imposta promemoria pappe';

  @override
  String get addReminderCategorySleepTitle => 'Sonno';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Imposta promemoria orari sonno';

  @override
  String get addReminderCategoryDoctorTitle => 'Visita Medica';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Imposta promemoria visite mediche';

  @override
  String get addReminderCategoryCustomTitle => 'Personalizzato';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Crea un promemoria personalizzato';

  @override
  String get addReminderCategoryCustomDialogTitle =>
      'Promemoria Personalizzato';

  @override
  String get addReminderDialogTitle => 'Aggiungi Promemoria';

  @override
  String get addReminderScheduleTitleLabel => 'Titolo Programma';

  @override
  String get addReminderTitleRequiredError => 'Il titolo è richiesto';

  @override
  String get addReminderDateLabel => 'Data';

  @override
  String get addReminderTimeLabel => 'Ora';

  @override
  String get addReminderCustomNoteLabel => 'Nota Personalizzata (Opzionale)';

  @override
  String get addReminderCustomNoteHint => 'Dai la medicina dopo la pappa';

  @override
  String get addReminderRepeatLabel => 'Ripeti';

  @override
  String get addReminderRepeatScheduleLabel => 'Programma di ripetizione';

  @override
  String get addReminderRepeatTypeLabel => 'Tipo di ripetizione';

  @override
  String get addReminderRepeatNever => 'Mai';

  @override
  String get addReminderRepeatDaily => 'Giornaliero';

  @override
  String get addReminderRepeatWeekly => 'Settimanale';

  @override
  String get addReminderRepeatMonthly => 'Mensile';

  @override
  String get addReminderSaveButton => 'Salva Promemoria';

  @override
  String get addReminderPastTimeError =>
      'Quell\'orario è già passato — scegli un orario futuro';

  @override
  String get addReminderSavedMessage => 'Promemoria salvato';

  @override
  String get addReminderSaveFailedError =>
      'Impossibile salvare il promemoria — controlla la connessione e riprova.';

  @override
  String get settingsScreenTitle => 'Impostazioni';

  @override
  String get settingsAppBarSubtitle =>
      'Configura layout, preferenze & account.';

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get settingsDarkModeLabel => 'Modalità Scura';

  @override
  String get settingsDarkModeSubtitle =>
      'Riduci l\'affaticamento visivo in ambienti poco illuminati.';

  @override
  String get settingsDarkModeOnToast => 'Modalità scura attiva';

  @override
  String get settingsDarkModeOffToast => 'Modalità scura disattivata';

  @override
  String get settingsSectionLanguageRegion => 'Lingua & Regione';

  @override
  String get settingsAppLanguageLabel => 'Lingua App';

  @override
  String get settingsAppLanguageSubtitle =>
      'Cambia localizzazione e formati regionali.';

  @override
  String get settingsSectionPreferences => 'Preferenze';

  @override
  String get settingsNotificationsLabel => 'Notifiche';

  @override
  String get settingsNotificationsSubtitle =>
      'Ricevi aggiornamenti su tappe e configurazioni.';

  @override
  String get settingsMetricUnitsLabel => 'Unità Metriche';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Visualizza i dettagli di tracciamento in (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Informazioni App';

  @override
  String get settingsAppVersionLabel => 'Versione App';

  @override
  String get settingsAppVersionSubtitle =>
      'Tracciamento versione build corrente.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Informativa sulla Privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Come gestiamo i dati del tuo bambino.';

  @override
  String get settingsTermsOfUseLabel => 'Termini di Utilizzo';

  @override
  String get settingsTermsOfUseSubtitle => 'Accordo di utilizzo accettabile.';

  @override
  String get settingsSectionDangerZone => 'Zona Pericolo';

  @override
  String get settingsLogoutLabel => 'Esci';

  @override
  String get settingsLogoutSubtitle => 'Logout da questo dispositivo';

  @override
  String get settingsDeleteAccountLabel => 'Elimina Account';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Rimuovi permanentemente i dettagli dell\'account e i log corrispondenti.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Impossibile aprire $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Esci';

  @override
  String get settingsLogoutDialogBody => 'Sei sicuro di voler uscire?';

  @override
  String get settingsLogoutButton => 'Esci';

  @override
  String get settingsCancelButton => 'Annulla';

  @override
  String get settingsDeleteAccountDialogTitle => 'Elimina Account';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Questo eliminerà permanentemente il tuo account e tutti i tuoi dati. Questa azione non può essere annullata.';

  @override
  String get settingsDeleteButton => 'Elimina';

  @override
  String get settingsDeleteAccountFailedError =>
      'Impossibile eliminare l\'account. Controlla la connessione e riprova.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Conferma la tua password';

  @override
  String get settingsWrongPasswordError =>
      'La password non è corretta. Riprova.';

  @override
  String get settingsConfirmPasswordBody =>
      'Inserisci la password del tuo account per eliminare permanentemente il tuo account.';

  @override
  String get settingsPasswordFieldHint => 'Password';

  @override
  String get settingsOptionsLabel => 'Opzioni';

  @override
  String get logsScreenTitle => 'Registri';

  @override
  String get logsScreenSubtitle =>
      'Tutti i registri giornalieri del tuo bambino';

  @override
  String get logsCalendarTab => 'Calendario';

  @override
  String get logsWeeklyTab => 'Settimanale';

  @override
  String get logsSummaryFeeding => 'Pappe';

  @override
  String get logsSummaryMore => 'Altro';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/giorno';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/giorno';
  }

  @override
  String get logsDailyLogsHeading => 'Registri Giornalieri';

  @override
  String get logsSevenDaysLabel => '7 giorni';

  @override
  String get logsTodayBadge => 'Oggi';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Cambio Pannolino';

  @override
  String get logsKindFeedingBottle => 'Pappa (Biberon)';

  @override
  String get logsKindSolidFood => 'Cibo Solido';

  @override
  String get logsKindBreastfeedingLeft => 'Allattamento (S)';

  @override
  String get logsKindBreastfeedingRight => 'Allattamento (D)';

  @override
  String get logsEditFailedError => 'Impossibile aggiornare la voce. Riprova.';

  @override
  String get logsEditSavedMessage => 'Ora aggiornata';

  @override
  String get logsDeleteConfirmTitle => 'Eliminare questa voce?';

  @override
  String get logsDeleteConfirmBody =>
      'Questo registro sarà rimosso definitivamente. Non è reversibile.';

  @override
  String get logsDeleteConfirmAction => 'Elimina';

  @override
  String get logsDeleteFailedError => 'Impossibile eliminare la voce. Riprova.';

  @override
  String get logsKindGrowth => 'Crescita';

  @override
  String get logsKindGeneric => 'Registro';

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
  String get logsAddNewLogButton => 'Aggiungi Nuovo Registro';

  @override
  String get logsEmptyStateForDay => 'Nessun registro per questo giorno';

  @override
  String get sleepTrackerTitle => 'Tracker Sonno';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Registra e monitora ogni\nfinestra di sonno del bambino.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Iniziato alle $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Salvataggio...';

  @override
  String get sleepTrackerStopTracking => 'Ferma Tracciamento';

  @override
  String get sleepTrackerStartLogging => 'Inizia Registrazione Sonno';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sonno registrato: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Impossibile salvare il sonno — controlla la connessione e riprova.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Totale sonno tracciato oggi';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Registri';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Cronologia Sonno di Oggi';

  @override
  String get sleepTrackerNoEntriesToday =>
      'Nessuna voce di sonno registrata oggi';

  @override
  String get sleepTrackerErrorLoadingData => 'Errore nel caricamento dei dati';

  @override
  String get sleepAnalysisTitle => 'Analisi del Sonno';

  @override
  String get sleepAnalysisSubtitle =>
      'Traccia i modelli di sonno del tuo bambino';

  @override
  String get sleepAnalysisEmptyTitle => 'Nessun dato di sonno ancora';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Registra un pisolino per vedere i tuoi modelli';

  @override
  String get sleepAnalysisPerDayTitle => 'Sonno per Giorno';

  @override
  String get sleepAnalysisLast7Days => 'Ultimi 7 giorni';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Ripartizione Giornaliera';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Traccia i tuoi modelli di sonno';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Media/Giorno';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Totale Pisolini';

  @override
  String get sleepAnalysisLongestLabel => 'Più lungo';

  @override
  String get sleepAnalysisTodayLabel => 'Oggi';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pisolini',
      one: '1 pisolino',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Nessun promemoria sincronizzato';

  @override
  String get remindersSyncErrorBody =>
      'Puoi ancora aggiungere promemoria — tocca + per crearne uno.';

  @override
  String get remindersRetryButton => 'Riprova';

  @override
  String get remindersAddReminderButton => 'Aggiungi promemoria';

  @override
  String get remindersNextReminderLabel => 'Prossimo Promemoria';

  @override
  String get remindersCouldNotMarkDone => 'Impossibile segnare come completato';

  @override
  String get remindersDoneButton => 'Fatto';

  @override
  String get remindersTodaySectionTitle => 'Oggi';

  @override
  String get remindersEmptyStateTitle => 'Nessun promemoria ancora';

  @override
  String get remindersEmptyStateBody =>
      'Aggiungi pappe, sonno, medicine & visite mediche';

  @override
  String get remindersAddFirstReminderButton =>
      'Aggiungi il tuo primo promemoria';

  @override
  String get remindersCouldNotUpdate => 'Impossibile aggiornare il promemoria';

  @override
  String get remindersUpcomingScheduleHeading => 'Programma in Arrivo';

  @override
  String get remindersCompletedTasksHeading => 'Attività completate';

  @override
  String get remindersDeleteDialogTitle => 'Eliminare promemoria?';

  @override
  String get remindersDeleteButton => 'Elimina';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Oggi • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Domani • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Tabella Alimentare';

  @override
  String get dietChartAppBarSubtitle => 'Pasti sani per ogni fase';

  @override
  String get dietChartStage0To4Label => '0–4 mesi';

  @override
  String get dietChartStage0To4Title => 'Solo latte';

  @override
  String get dietChartStage0To4Feed1 => 'Latte materno a richiesta';

  @override
  String get dietChartStage0To4Feed2 => 'Formula a richiesta';

  @override
  String get dietChartStage0To4Feed3 => '8-12 poppate in 24 ore';

  @override
  String get dietChartStage0To4Tip =>
      'I neonati hanno stomaci minuscoli. Poppate frequenti li aiutano a crescere.';

  @override
  String get dietChartStage4To6Label => '4–6 mesi';

  @override
  String get dietChartStage4To6Title => 'Pronti per i solidi';

  @override
  String get dietChartStage4To6Feed1 =>
      'Latte materno o formula restano l\'alimento principale';

  @override
  String get dietChartStage4To6Feed2 =>
      'Puoi iniziare a introdurre cibi a singolo ingrediente';

  @override
  String get dietChartStage4To6Feed3 =>
      'Offri piccole quantità, 1-2 volte al giorno';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereali prima della prontezza';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Latte vaccino';

  @override
  String get dietChartStage4To6Tip =>
      'Cerca segnali: buon controllo del capo, sta seduto con supporto, mostra interesse per il cibo.';

  @override
  String get dietChartStage6To8Label => '6–8 mesi';

  @override
  String get dietChartStage6To8Title => 'Primi cibi solidi';

  @override
  String get dietChartStage6To8Feed1 => 'Frutta e verdura schiacciate';

  @override
  String get dietChartStage6To8Feed2 =>
      'Cibi ricchi di ferro come lenticchie o cereali';

  @override
  String get dietChartStage6To8Feed3 => 'Continua con latte materno o formula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduci un alimento alla volta e attendi 3 giorni prima di provarne un altro.';

  @override
  String get dietChartStage8To12Label => '8–12 mesi';

  @override
  String get dietChartStage8To12Title => 'Finger food';

  @override
  String get dietChartStage8To12Feed1 => 'Finger food morbidi';

  @override
  String get dietChartStage8To12Feed2 => 'Uova, yogurt, formaggio fresco';

  @override
  String get dietChartStage8To12Feed3 => 'Cibi di famiglia senza spezie';

  @override
  String get dietChartStage8To12Tip =>
      'Incoraggia l\'auto-alimentazione per migliorare le abilità motorie.';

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
  String get dietChartAvoidWater => 'Acqua';

  @override
  String get dietChartAvoidJuice => 'Succhi';

  @override
  String get dietChartAvoidSolids => 'Solidi';

  @override
  String get dietChartAvoidHoney => 'Miele';

  @override
  String get dietChartAvoidSalt => 'Sale';

  @override
  String get dietChartAvoidSugar => 'Zucchero';

  @override
  String get dietChartAvoidWholeNuts => 'Frutta a guscio intera';

  @override
  String get dietChartAvoidPopcorn => 'Popcorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Uva intera';

  @override
  String get dietChartAvoidHardFoods => 'Cibi duri';

  @override
  String get dietChartMealPlannerTitle => 'Pianificatore Pasti';

  @override
  String get dietChartMealPlannerSubtitle => 'Pianifica pasti & pappe';

  @override
  String get dietChartToggleDaily => 'Giornaliero';

  @override
  String get dietChartToggleWeekly => 'Settimanale';

  @override
  String get dietChartColumnTime => 'Ora';

  @override
  String get dietChartColumnMeal => 'Pasto';

  @override
  String get dietChartColumnFood => 'Cibo';

  @override
  String get dietChartColumnQuantity => 'Quantità';

  @override
  String get dietChartColumnAction => 'Azione';

  @override
  String get dietChartAddMealButton => 'Aggiungi Pasto';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Colazione';

  @override
  String get dietChartMealSnack => 'Spuntino';

  @override
  String get dietChartMealLunch => 'Pranzo';

  @override
  String get dietChartMealDinner => 'Cena';

  @override
  String get dietChartFoodBananaPuree => 'Purea di banana';

  @override
  String get dietChartFoodApplePuree => 'Purea di mela';

  @override
  String get dietChartFoodRiceCereal => 'Cereali di riso';

  @override
  String get dietChartFoodPearPuree => 'Purea di pera';

  @override
  String get dietChartFoodMashedVegetables => 'Verdure schiacciate';

  @override
  String get dietChartQty2Tbsp => '2 cucchiai';

  @override
  String get dietChartQty3Tbsp => '3 cucchiai';

  @override
  String get dietChartAddMealTitle => 'Aggiungi pasto';

  @override
  String get dietChartEditMealTitle => 'Modifica pasto';

  @override
  String get dietChartTimeFieldLabel => 'Ora (es. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Pasto (es. Spuntino)';

  @override
  String get dietChartFoodFieldLabel => 'Cibo';

  @override
  String get dietChartQuantityFieldLabel => 'Quantità';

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
      'La fascia colorata mostra dal 15° all\'85° percentile degli Standard di crescita infantile dell\'OMS (2006): la maggior parte dei bambini rientra in questo intervallo. È uno strumento di monitoraggio, non una diagnosi: il pediatra resta la guida migliore per la crescita del tuo bambino.';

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
  String get dietChartDefaultMealName => 'Pasto';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Rimosso $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Annulla';

  @override
  String get dietChartNowBadge => 'ORA';

  @override
  String get dietChartWhatToFeedLabel => 'Cosa dare da mangiare';

  @override
  String get dietChartAvoidLabel => 'Evitare';

  @override
  String get dietChartUniqueBabyTitle => 'Ogni bambino è unico';

  @override
  String get dietChartUniqueBabyBody =>
      'Segui i segnali del tuo bambino e consulta il pediatra.';

  @override
  String get soundsAppBarTitle => 'Suoni & Ninne Nanne';

  @override
  String get soundsAppBarSubtitle => 'Calma il tuo bambino. Delicatamente.';

  @override
  String get soundsTabAllSounds => 'Tutti i Suoni';

  @override
  String get soundsTabFavorites => 'Preferiti';

  @override
  String get soundsNoFavoritesYet => 'Nessun preferito aggiunto ancora.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Impossibile riprodurre $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Audio Ambientale';

  @override
  String get soundsSleepTimerLabel => 'Timer Sonno';

  @override
  String get soundsSleepChipOff => 'Spento';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Ferma';

  @override
  String get soundNameAbcdSong => 'Canzone ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Pecora Nera';

  @override
  String get soundNameBingo => 'Il Cane Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Ninna Nanna di Brahms';

  @override
  String get soundNameCalmingRain => 'Pioggia Rilassante';

  @override
  String get soundNameHeadShoulders => 'Testa, Spalle, Ginocchia e Piedi';

  @override
  String get soundNameHeartbeat => 'Battito Cardiaco';

  @override
  String get soundNameHeyDiddle => 'Ehi Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Mormorio';

  @override
  String get soundNameHushLittleBaby => 'Fai la Nanna Piccolino';

  @override
  String get soundNameIAmALittleTeapot => 'Sono una Piccola Teiera';

  @override
  String get soundNameIfYoureHappy => 'Se sei felice';

  @override
  String get soundNameIncyWincySpider => 'Il Ragnetto';

  @override
  String get soundNameLowPinkNoise => 'Rumore Rosa Basso';

  @override
  String get soundNameLullaby => 'Ninna Nanna';

  @override
  String get soundNameMaryHadALittleLamb => 'Maria Aveva un Agnellino';

  @override
  String get soundNameOldMacDonald => 'Nella Vecchia Fattoria';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Uno Due, Allaccia le Scarpe';

  @override
  String get soundNamePatACake => 'Batti le Manine';

  @override
  String get soundNamePeaceRelaxRain => 'Pioggia Rilassante';

  @override
  String get soundNameRockABye => 'Ninna Nanna Ninna Oh';

  @override
  String get soundNameRowRowRowYourBoat => 'Rema Rema la Barca';

  @override
  String get soundNameSoftBrownNoise => 'Rumore Marrone Dolce';

  @override
  String get soundNameSoftLullabySpanish => 'Ninna Nanna Dolce (Spagnolo)';

  @override
  String get soundNameSoothingOceanWaves => 'Onde dell\'Oceano Rilassanti';

  @override
  String get soundNameTheForestIsDreaming => 'La Foresta sta Sognando';

  @override
  String get soundNameTwinkleTwinkle => 'Stella Stellina';

  @override
  String get soundNameWheelsOnTheBus => 'Le Ruote del Bus';

  @override
  String get soundNameWhiteNoise => 'Rumore Bianco';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Troppo breve per essere registrato — sonno scartato';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sonno registrato · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'iniziato alle $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'finestra passata — offri il sonno ora';

  @override
  String get sleepPredictionSleepingNowLabel => 'DORME ORA';

  @override
  String get sleepPredictionBedtimeLabel => 'ORA DI ANDARE A LETTO';

  @override
  String get sleepPredictionNextNapLabel => 'PROSSIMO PISOLINO';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'tra $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Finestra migliore: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Programma del Sonno';

  @override
  String get sleepPredictionLearningEllipsis => 'Apprendimento…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence confidenza';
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
      'È una guida, non un consiglio medico. Ogni bambino è diverso — segui i segnali del tuo bambino e parla con il pediatra in caso di dubbi sul sonno.';

  @override
  String get sleepConfidenceHighBadge => 'Affidabilità alta';

  @override
  String get sleepConfidenceMediumBadge => 'Affidabilità media';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Prossimo pisolino: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Ora della nanna: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Pisolino a breve 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Nanna a breve 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'La finestra del sonno del bambino si apre verso le $time — inizia a rilassare l\'ambiente.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Dorme ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min finestra di veglia (personalizzata)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min finestra di veglia';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Ultima veglia';

  @override
  String get sleepPredictionCompletedLabel => 'Completato';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Ora di andare a letto';

  @override
  String get sleepPredictionNextNapTileTitle => 'Prossimo pisolino';

  @override
  String get sleepPredictionNowLabel => 'Ora';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Tra $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Pisolino successivo';

  @override
  String get sleepPredictionEstimatedLabel => 'Stimato';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basato sulle norme di età — registra i pisolini per 3-5 giorni e questa previsione si personalizzerà per il tuo bambino.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Trattalo come una previsione meteo — osserva anche i segnali di sonno: sfregamento degli occhi, sbadigli, distrazione.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Tempo di Veglia';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Dorme — timer veglia in pausa';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min di $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Il bambino sta dormendo — tocca Ferma sotto quando si sveglia';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Registra un sonno per iniziare a tracciare il tempo di veglia';

  @override
  String get sleepPredictionStatusOvertired =>
      'Oltre la finestra — il bambino potrebbe essere troppo stanco';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Il bambino potrebbe avere sonno presto';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Il bambino dovrebbe essere comodamente sveglio';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Cronologia di Oggi';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Nessun sonno registrato oggi — inizia un pisolino per costruire la tua cronologia.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Pisolino $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Sveglio';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Prossimo Pisolino (Previsto)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Osserva sbadigli, sfregamento degli occhi e irrequietezza — il vero segnale è il bambino, non l\'orologio.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Registra più pisolini per migliorare la precisione';

  @override
  String get sleepPredictionLogASleepButton => 'Registra un Sonno';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Dorme ${minutes}m — tocca per fermare & registrare';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Inizia sonno ora';

  @override
  String get sleepPredictionSomethingWentWrong => 'Qualcosa è andato storto';

  @override
  String get bfScreenTitle => 'Allattamento al seno';

  @override
  String get bfSessionInProgress => 'Sessione in corso...';

  @override
  String get bfTrackNursingSessions => 'Traccia le sessioni di allattamento.';

  @override
  String get bfLogAndStopButton => 'Registra & Ferma';

  @override
  String get bfStartSessionButton => 'Inizia Sessione';

  @override
  String get bfSelectSideLabel => 'Seleziona Lato';

  @override
  String get bfSideLeft => 'Sinistra';

  @override
  String get bfSideRight => 'Destra';

  @override
  String get bfSideBoth => 'Entrambi';

  @override
  String get bfAddNotesHint => 'Aggiungi note...';

  @override
  String get bfTodaysSessionsHeading => 'Sessioni di Oggi';

  @override
  String bfSideLabel(String side) {
    return 'Lato $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Errore nel caricamento';

  @override
  String get bfSaveError =>
      'Impossibile salvare — controlla la connessione e riprova.';

  @override
  String get mythBustersTitle => 'Sfata i Miti';

  @override
  String get mythBustersSubtitle => 'Tocca un mito per rivelare la verità.';

  @override
  String get mythBustersMythBadge => 'MITO';

  @override
  String get mythBustersFactBadge => 'FATTO';

  @override
  String get mythCategoryFeeding => 'Pappe';

  @override
  String get mythCategoryCrying => 'Pianto';

  @override
  String get mythCategorySleep => 'Sonno';

  @override
  String get mythCategoryHealth => 'Salute';

  @override
  String get mythCategoryDevelopment => 'Sviluppo';

  @override
  String get mythBuster1Myth =>
      'Ai bambini dovrebbe essere dato il miele per calmare le coliche o per il gusto.';

  @override
  String get mythBuster1Fact =>
      'Il miele NON deve MAI essere dato ai bambini sotto i 12 mesi. Può contenere spore di Clostridium botulinum che causano il botulismo infantile — una malattia paralitica pericolosa per la vita. L\'intestino di un bambino non può prevenire la germinazione delle spore come quello di un adulto.';

  @override
  String get mythBuster2Myth =>
      'Dare acqua aiuta a mantenere il bambino idratato, specialmente con il caldo.';

  @override
  String get mythBuster2Fact =>
      'I bambini sotto i 6 mesi ottengono tutta l\'idratazione di cui hanno bisogno dal latte materno o dalla formula, che è composta per l\'87-88% da acqua. Dare acqua extra diluisce il sodio nel sangue (iponatriemia) e può causare convulsioni. Riduce anche l\'assunzione di latte.';

  @override
  String get mythBuster3Myth =>
      'I bambini nutriti con formula dormono più a lungo e meglio di quelli allattati al seno.';

  @override
  String get mythBuster3Fact =>
      'Gli studi mostrano che i bambini nutriti con formula possono avere tratti di sonno leggermente più lunghi all\'inizio, ma questo non si traduce in migliori risultati di sonno complessivi. I bambini allattati al seno si svegliano più frequentemente perché il latte materno si digerisce più velocemente — questo è biologicamente normale e protettivo.';

  @override
  String get mythBuster4Myth =>
      'Lasciar piangere il bambino fin dalla nascita insegna l\'indipendenza.';

  @override
  String get mythBuster4Fact =>
      'I neonati sono neurologicamente incapaci di auto-calmarsi prima dei 4-6 mesi. Rispondere prontamente ai pianti infantili costruisce un attaccamento sicuro e la regolazione emotiva. La ricerca mostra che la genitorialità responsiva nell\'infanzia NON produce bambini dipendenti.';

  @override
  String get mythBuster5Myth => 'Se il tuo bambino piange, deve avere fame.';

  @override
  String get mythBuster5Fact =>
      'La fame è solo una delle ragioni per cui i bambini piangono. Altre includono stanchezza eccessiva, sovrastimolazione, aria intrappolata, disagio termico, pannolino bagnato, bisogno di contatto o dolore. Usare una lista di controllo prima di offrire ogni poppata previene l\'eccesso di cibo.';

  @override
  String get mythBuster6Myth =>
      'I bambini dovrebbero dormire tutta la notte entro i 3 mesi.';

  @override
  String get mythBuster6Fact =>
      'Il risveglio notturno è biologicamente normale per i neonati durante il primo anno e oltre. Il risveglio frequente supporta l\'allattamento, permette ai genitori di controllare il bambino e può persino essere protettivo contro la SIDS. \"Dormire tutta la notte\" è definito culturalmente, non è una tappa dello sviluppo.';

  @override
  String get mythBuster7Myth =>
      'Un bagno caldo prima di andare a letto farà sempre dormire il tuo bambino.';

  @override
  String get mythBuster7Fact =>
      'Il bagno innesca un aumento e poi un rapido calo della temperatura corporea che favorisce il sonno in alcuni bambini ma può stimolarne altri. Osserva il tuo bambino — se i bagni li energizzano, sposta l\'ora del bagno al mattino.';

  @override
  String get mythBuster8Myth => 'La dentizione causa febbre alta e diarrea.';

  @override
  String get mythBuster8Fact =>
      'La dentizione può causare lieve salivazione, dolore alle gengive e un leggero aumento della temperatura (sotto i 38°C). Una febbre sopra i 38°C e la diarrea non sono causate dalla dentizione — indicano un\'infezione e richiedono una valutazione medica. Usare la dentizione come spiegazione universale può ritardare la diagnosi.';

  @override
  String get mythBuster9Myth =>
      'Mettere il kajal (kohl) negli occhi o intorno agli occhi di un bambino è tradizionale e sicuro.';

  @override
  String get mythBuster9Fact =>
      'Il kajal/surma commerciale contiene piombo, che viene assorbito direttamente attraverso la mucosa oculare e la pelle. L\'esposizione al piombo causa danni neurologici irreversibili e ritardi nello sviluppo. Nessuna quantità di piombo è sicura per un neonato. Questa pratica, per quanto ben intenzionata, pone seri rischi per la salute.';

  @override
  String get mythBuster10Myth =>
      'I girelli aiutano i bambini a imparare a camminare più velocemente.';

  @override
  String get mythBuster10Fact =>
      'Molteplici studi mostrano che i girelli in realtà RITARDANO la camminata fino a 3-4 settimane. Permettono ai bambini di muoversi senza sviluppare la forza del core e delle gambe necessaria per camminare in modo indipendente. Sono anche la causa principale di lesioni da caduta dalle scale e sono vietati in Canada. Scegli invece un centro attività stazionario.';

  @override
  String get mythBuster11Myth =>
      'Esporre un bambino a due lingue li confonde e ritarda il linguaggio.';

  @override
  String get mythBuster11Fact =>
      'La ricerca mostra costantemente che l\'esposizione bilingue non causa ritardi nel linguaggio. I bambini bilingui possono mescolare le lingue brevemente (code-switching), il che è un segno di competenza, non di confusione. Sviluppano lo stesso vocabolario totale in entrambe le lingue dei coetanei monolingui.';

  @override
  String get mythBuster12Myth =>
      'Massaggiare un bambino con olio allunga gli arti e li rende più forti.';

  @override
  String get mythBuster12Fact =>
      'Il massaggio delicato del bambino con olio di cocco o sesamo è benefico per il legame, l\'idratazione della pelle e l\'aumento di peso nei neonati prematuri. Tuttavia, allungare o piegare forzatamente gli arti — una pratica a volte chiamata malish — può causare fratture, lesioni articolari e dolore. Il massaggio dovrebbe sempre essere delicato e seguire i segnali del bambino.';

  @override
  String get mythBuster13Myth =>
      'Il colostro (il primo latte denso e giallo) è sporco e dovrebbe essere scartato.';

  @override
  String get mythBuster13Fact =>
      'Il colostro è la poppata più preziosa della vita di un bambino — spesso chiamato \"oro liquido\". È ricco di anticorpi, proteine e globuli bianchi che rivestono l\'intestino del neonato e proteggono dalle infezioni. Scartarlo priva il bambino della sua prima immunizzazione. Dai il colostro entro la prima ora di nascita quando possibile.';

  @override
  String get mythBuster14Myth =>
      'Dare acqua zuccherata, acqua e miele o janam ghutti a un neonato è una sana tradizione.';

  @override
  String get mythBuster14Fact =>
      'Le poppate pre-lattali (qualsiasi cosa prima del latte materno) aumentano il rischio di infezione, interferiscono con l\'allattamento e possono causare pericolosi sbalzi di zucchero nel sangue. L\'OMS e l\'IAP raccomandano assolutamente nient\'altro che il latte materno (o formula prescritta) per i primi 6 mesi. Il miele comporta inoltre un rischio di botulismo sotto i 12 mesi.';

  @override
  String get mythBuster15Myth =>
      'Iniziare i solidi presto aiuta il bambino a dormire tutta la notte.';

  @override
  String get mythBuster15Fact =>
      'Studi controllati mostrano che aggiungere cereali o solidi prima dei 6 mesi NON migliora il sonno notturno — il risveglio notturno è guidato dallo sviluppo, non solo dalla fame. I solidi precoci aumentano il rischio di disturbi allo stomaco, allergie e ridotta assunzione di latte. Inizia i solidi intorno ai 6 mesi quando il bambino mostra segnali di prontezza.';

  @override
  String get mythBuster16Myth =>
      'Radere la testa di un bambino fa ricrescere i capelli più spessi e forti.';

  @override
  String get mythBuster16Fact =>
      'Lo spessore dei capelli è determinato dalla genetica e dai follicoli sotto la pelle — la rasatura non può cambiarlo. I capelli del neonato cadono naturalmente e vengono sostituiti nel primo anno indipendentemente. La cerimonia mundan è una tradizione culturale significativa, ma non ha alcun effetto sulla futura qualità dei capelli, quindi non c\'è motivo medico per farlo.';

  @override
  String get mythBuster17Myth =>
      'Un bambino con la febbre dovrebbe essere avvolto calorosamente per \"farla sudare via\".';

  @override
  String get mythBuster17Fact =>
      'Avvolgere un bambino febbricitante intrappola il calore e spinge la temperatura più in alto — pericoloso nei neonati. Vesti un bambino febbricitante con abiti leggeri, mantieni la stanza confortevole, offri poppate extra e usa il dosaggio di paracetamolo approvato dal medico. Qualsiasi febbre ≥38°C sotto i 3 mesi richiede un medico immediatamente.';

  @override
  String get mythBuster18Myth =>
      'Il talco mantiene il bambino asciutto e previene le eruzioni cutanee.';

  @override
  String get mythBuster18Fact =>
      'Le particelle di talco inalate possono danneggiare seriamente i polmoni del neonato e la polvere fa poco per prevenire l\'eruzione da pannolino. La guida pediatrica ora sconsiglia interamente le polveri sciolte. Per la prevenzione delle eruzioni usa cambi pronti, asciugatura delicata e una crema barriera all\'ossido di zinco.';

  @override
  String get mythBuster19Myth =>
      'Tenere troppo in braccio il tuo bambino lo vizierà.';

  @override
  String get mythBuster19Fact =>
      'Non puoi viziare un bambino con il contatto. Tenere in braccio in modo responsivo nei primi mesi abbassa gli ormoni dello stress, supporta lo sviluppo cerebrale, migliora l\'allattamento e costruisce un attaccamento sicuro. I bambini che vengono tenuti in braccio e a cui si risponde in modo affidabile diventano in realtà bambini PIÙ indipendenti, non meno.';

  @override
  String get mythBuster20Myth =>
      'Lasciare che un bambino stia in piedi o rimbalzi sulle tue ginocchia causa gambe storte.';

  @override
  String get mythBuster20Fact =>
      'Una leggera curvatura delle gambe è normale in tutti i bambini e si raddrizza naturalmente entro i 2-3 anni. Stare in piedi con supporto e rimbalzare non piega le ossa — rafforza i muscoli delle gambe ed è una parte sana dello sviluppo motorio. Una curvatura persistente o peggiorativa dopo i 2 anni è ciò che merita una revisione medica.';

  @override
  String get historyScreenTitle => 'Cronologia';

  @override
  String get historyScreenSubtitle => 'Tutte le tue attività tracciate';

  @override
  String get historyDateToday => 'Oggi';

  @override
  String get historyDateYesterday => 'Ieri';

  @override
  String get historyNoEntriesYet => 'Nessuna voce ancora';

  @override
  String get historyStartTrackingPrompt =>
      'Inizia a tracciare per vedere l\'attività qui';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Impossibile caricare la cronologia';

  @override
  String get historyRetryButton => 'Riprova';

  @override
  String get historyTypeFeed => 'Pappa';

  @override
  String get historyTypeBreastfeed => 'Allattamento';

  @override
  String get historyTypeBreastLeft => 'Seno (S)';

  @override
  String get historyTypeBreastRight => 'Seno (D)';

  @override
  String get historyTypeBottle => 'Biberon';

  @override
  String get historyTypeSolidFood => 'Cibo Solido';

  @override
  String get historyTypePump => 'Tiralatte';

  @override
  String get historyTypeDiaper => 'Pannolino';

  @override
  String get historyTypeSleep => 'Sonno';

  @override
  String get historyTypeWater => 'Acqua';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Crescita';

  @override
  String get historyTypeActivity => 'Attività';

  @override
  String historyMlBottle(String ml) {
    return 'Biberon ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Cibo solido';

  @override
  String get historyLeftSide => 'Lato sinistro';

  @override
  String get historyRightSide => 'Lato destro';

  @override
  String historyMlPumped(String ml) {
    return 'Estratti ${ml}ml';
  }

  @override
  String get historyPumped => 'Estratto';

  @override
  String historySideLabel(String side) {
    return 'Lato $side';
  }

  @override
  String get historySleepSession => 'Sessione di sonno';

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
    return '$celsius°C — Febbre';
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
  String get helpTipsAppBarTitle => 'Aiuto & Consigli';

  @override
  String get helpTipsAppBarSubtitle => 'Guida gentile per i\nprimi 12 mesi.';

  @override
  String get helpTipsSearchHint => 'Cerca consigli...';

  @override
  String get helpTipsCategoryAll => 'Tutti';

  @override
  String get helpTipsCategoryFeeding => 'Pappe';

  @override
  String get helpTipsCategorySleep => 'Sonno';

  @override
  String get helpTipsCategoryCrying => 'Pianto';

  @override
  String get helpTipsCategoryGrowth => 'Crescita';

  @override
  String get helpTipsCategoryCare => 'Cura';

  @override
  String get helpTipsMostPopularSectionTitle => 'Più Popolari';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Essenziali per il Sonno';

  @override
  String get helpTipsViewAllLink => 'Vedi Tutto ›';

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
      'Solo guida generale — segui sempre il consiglio del tuo pediatra.';

  @override
  String get helpTipsCard1Title => 'Orari delle Pappe & Cosa Dare';

  @override
  String get helpTipsCard1Subtitle =>
      'Alimentazione basata sulle tappe da 0 a 12 mesi.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 mesi: solo latte materno o formula — niente acqua, succhi o solidi necessari.';

  @override
  String get helpTipsCard1Point2 =>
      'I neonati mangiano 8-12 volte al giorno; nutri a richiesta, non secondo l\'orologio.';

  @override
  String get helpTipsCard1Point3 =>
      'Intorno ai 6 mesi: inizia i solidi quando il bambino sta seduto con supporto e mostra interesse per il cibo.';

  @override
  String get helpTipsCard1Point4 =>
      'Primi cibi: puree ricche di ferro come cereali fortificati, lenticchie, verdure schiacciate.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 mesi: 2-3 piccoli pasti solidi al giorno insieme alle poppate di latte.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 mesi: finger food morbidi; lascia che il bambino si auto-alimenti per sviluppare abilità.';

  @override
  String get helpTipsCard1Point7 =>
      'Evita il miele prima di 1 anno e sale o zucchero aggiunti nel cibo del bambino.';

  @override
  String get helpTipsCard2Title => 'Allergie & Cibi Allergenici';

  @override
  String get helpTipsCard2Subtitle =>
      'Introduzione sicura di arachidi, uova, latticini.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduci allergeni (arachidi, uova, latticini, grano, pesce) uno alla volta da ~6 mesi.';

  @override
  String get helpTipsCard2Point2 =>
      'L\'introduzione precoce è protettiva — ritardare NON previene l\'allergia.';

  @override
  String get helpTipsCard2Point3 =>
      'Offri una piccola quantità al mattino in modo da poter osservare le reazioni durante il giorno.';

  @override
  String get helpTipsCard2Point4 =>
      'Attendi 2-3 giorni prima di aggiungere un altro nuovo allergene.';

  @override
  String get helpTipsCard2Point5 =>
      'Segni di reazione lieve: eruzione cutanea intorno alla bocca, orticaria, vomito — chiama il tuo medico.';

  @override
  String get helpTipsCard2Point6 =>
      'Difficoltà a respirare, gonfiore del viso/lingua o flaccidità = emergenza, cerca aiuto immediatamente.';

  @override
  String get helpTipsCard2Point7 =>
      'Continua a offrire regolarmente gli allergeni tollerati per mantenere la tolleranza.';

  @override
  String get helpTipsCard3Title => 'Aiuto per l\'Allattamento';

  @override
  String get helpTipsCard3Subtitle =>
      'Attacco, produzione, estrazione, svezzamento.';

  @override
  String get helpTipsCard3Point1 =>
      'Un buon attacco: bocca del bambino spalancata, mento che tocca il seno, più areola visibile sopra il labbro superiore.';

  @override
  String get helpTipsCard3Point2 =>
      'L\'allattamento non dovrebbe essere doloroso — il dolore persistente solitamente significa un attacco superficiale.';

  @override
  String get helpTipsCard3Point3 =>
      'La produzione funziona a richiesta: più il bambino mangia (o tu estrai), più latte produci.';

  @override
  String get helpTipsCard3Point4 =>
      'Aspettati poppate a grappolo la sera e durante gli scatti di crescita — è normale, non è bassa produzione.';

  @override
  String get helpTipsCard3Point5 =>
      'Pannolini bagnati a sufficienza (6+ al giorno dopo il 5° giorno) è il miglior segno che il bambino sta mangiando abbastanza.';

  @override
  String get helpTipsCard3Point6 =>
      'Conserva il latte estratto: ~4 ore a temperatura ambiente, 4 giorni in frigo, 6 mesi in freezer.';

  @override
  String get helpTipsCard3Point7 =>
      'Svezza gradualmente — elimina una poppata ogni pochi giorni per evitare l\'ingorgo.';

  @override
  String get helpTipsCard4Title => 'Allattamento con Formula';

  @override
  String get helpTipsCard4Subtitle =>
      'Scegliere, miscelare, conservare, biberon a ritmo.';

  @override
  String get helpTipsCard4Point1 =>
      'Qualsiasi formula infantile fortificata con ferro adatta al tuo bambino va bene — costoso ≠ migliore.';

  @override
  String get helpTipsCard4Point2 =>
      'Segui sempre l\'esatto rapporto acqua-polvere della lattina; non diluire o concentrare mai.';

  @override
  String get helpTipsCard4Point3 =>
      'Usa acqua sicura; per i neonati fai bollire e raffredda l\'acqua dove raccomandato.';

  @override
  String get helpTipsCard4Point4 =>
      'Scarta la formula lasciata a temperatura ambiente per più di 1 ora dopo l\'inizio della poppata.';

  @override
  String get helpTipsCard4Point5 =>
      'I biberon preparati durano fino a 24 ore in frigo — non riscaldare mai due volte.';

  @override
  String get helpTipsCard4Point6 =>
      'Prova l\'allattamento al biberon a ritmo: tieni il bambino in posizione verticale, biberon orizzontale, lascia che il bambino faccia pause.';

  @override
  String get helpTipsCard4Point7 =>
      'Cambiare marca raramente risolve l\'irrequietezza — parla con il tuo medico prima di cambiare.';

  @override
  String get helpTipsCard5Title => 'Sonno – Programmi & Sonno Sicuro';

  @override
  String get helpTipsCard5Subtitle =>
      'Ore per età, pisolini, risvegli notturni, ABC del sonno sicuro.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC del sonno sicuro: Solo, sulla Schiena, in una Culla — ogni sonno, ogni volta.';

  @override
  String get helpTipsCard5Point2 =>
      'Mantieni la culla libera: niente cuscini, coperte, paracolpi o giocattoli morbidi nel primo anno.';

  @override
  String get helpTipsCard5Point3 =>
      'I neonati dormono 14-17 ore in brevi tratti; entro i 6 mesi molti fanno notti più lunghe.';

  @override
  String get helpTipsCard5Point4 =>
      'Osserva le finestre di veglia, non l\'orologio — un bambino troppo stanco combatte il sonno più duramente.';

  @override
  String get helpTipsCard5Point5 =>
      'Una routine della nanna breve e coerente (bagno, pappa, canzone) segnala che il sonno sta arrivando.';

  @override
  String get helpTipsCard5Point6 =>
      'I risvegli notturni sono normali ben oltre il primo anno — si riducono gradualmente.';

  @override
  String get helpTipsCard5Point7 =>
      'Condividi la stanza (non il letto) per almeno i primi 6 mesi.';

  @override
  String get helpTipsCard6Title => 'Comprendere i Pianti';

  @override
  String get helpTipsCard6Subtitle => 'Tipi di pianto e come calmare.';

  @override
  String get helpTipsCard6Point1 =>
      'I pianti di fame sono ritmici e aumentano; i pianti di dolore sono improvvisi e acuti.';

  @override
  String get helpTipsCard6Point2 =>
      'Esegui la lista di controllo: fame → pannolino → stanco → troppo caldo/freddo → bisogno di conforto.';

  @override
  String get helpTipsCard6Point3 =>
      'Le 5 S calmano la maggior parte dei bambini: swaddle (fasciare), side-hold (posizione laterale), shush (shh), swing (dondolio), suck (suzione).';

  @override
  String get helpTipsCard6Point4 =>
      'Il pianto dell\'\"ora delle streghe\" serale raggiunge il picco intorno alle 6 settimane e si attenua entro i 3-4 mesi.';

  @override
  String get helpTipsCard6Point5 =>
      'Coliche = 3+ ore di pianto, 3+ giorni a settimana in un bambino sano — passa, non è colpa tua.';

  @override
  String get helpTipsCard6Point6 =>
      'Va bene mettere giù il bambino in sicurezza e prendersi una pausa di 5 minuti.';

  @override
  String get helpTipsCard6Point7 =>
      'Il pianto sembra insolito, debole o con febbre? Contatta il tuo pediatra.';

  @override
  String get helpTipsCard7Title => 'Tappe di Crescita';

  @override
  String get helpTipsCard7Subtitle =>
      'Obiettivi di peso, altezza, circonferenza cranica.';

  @override
  String get helpTipsCard7Point1 =>
      'La maggior parte dei bambini recupera il peso alla nascita entro 2 settimane e lo raddoppia entro ~5 mesi.';

  @override
  String get helpTipsCard7Point2 =>
      'Seguire la PROPRIA curva di crescita conta più di qualsiasi singolo numero.';

  @override
  String get helpTipsCard7Point3 =>
      'Traccia peso, lunghezza e circonferenza cranica a ogni controllo.';

  @override
  String get helpTipsCard7Point4 =>
      'Grandi salti avvengono intorno agli scatti di crescita: ~3 settimane, 6 settimane, 3 mesi, 6 mesi.';

  @override
  String get helpTipsCard7Point5 =>
      'Gli intervalli delle tappe sono ampi — gattonare ovunque tra 6-11 mesi è normale.';

  @override
  String get helpTipsCard7Point6 =>
      'Registra le misurazioni nel Tracker per vedere la curva nel tempo.';

  @override
  String get helpTipsCard7Point7 =>
      'Attraversare due linee di percentile verso l\'alto o verso il basso? Vale la pena discuterne con il tuo medico.';

  @override
  String get helpTipsCard8Title => 'Dentizione';

  @override
  String get helpTipsCard8Subtitle =>
      'Segnali, sollievo e cosa NON è dentizione.';

  @override
  String get helpTipsCard8Point1 =>
      'Il primo dente solitamente appare tra 4-10 mesi (enorme intervallo normale).';

  @override
  String get helpTipsCard8Point2 =>
      'Segnali reali: salivazione, masticare tutto, gengive gonfie, lieve irrequietezza.';

  @override
  String get helpTipsCard8Point3 =>
      'NON dentizione: febbre alta, diarrea, eruzione cutanea — vedi un medico per quelli.';

  @override
  String get helpTipsCard8Point4 =>
      'Calma con un massaggiagengive raffreddato (non congelato) o un panno pulito e freddo da masticare.';

  @override
  String get helpTipsCard8Point5 =>
      'Evita gel/collane per la dentizione — comportano rischi reali e pochi benefici.';

  @override
  String get helpTipsCard8Point6 =>
      'Inizia a spazzolare dal primissimo dente con una striscia di dentifricio al fluoro grande come un chicco di riso.';

  @override
  String get helpTipsCard9Title => 'Bagnetto & Cura della Pelle';

  @override
  String get helpTipsCard9Subtitle =>
      'Frequenza del bagno, cura del cordone, pelle secca.';

  @override
  String get helpTipsCard9Point1 =>
      '2-3 bagni a settimana sono sufficienti per i neonati — i bagni giornalieri seccano la pelle.';

  @override
  String get helpTipsCard9Point2 =>
      'Fai il bagno con la spugna finché il moncone del cordone non cade (1-3 settimane); mantieni il moncone asciutto.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura dell\'acqua ~37-38°C — prova sempre prima con il polso o il gomito.';

  @override
  String get helpTipsCard9Point4 =>
      'Non lasciare mai il bambino incustodito nell\'acqua, nemmeno per un momento.';

  @override
  String get helpTipsCard9Point5 =>
      'Una crema idratante senza profumo dopo il bagno aiuta la pelle secca o squamosa.';

  @override
  String get helpTipsCard9Point6 =>
      'L\'acne neonatale e la crosta lattea lieve sono normali e si risolvono da sole.';

  @override
  String get helpTipsCard10Title => 'Nozioni di base sul Pannolino';

  @override
  String get helpTipsCard10Subtitle =>
      'Frequenza di cambio, prevenzione e cura delle eruzioni.';

  @override
  String get helpTipsCard10Point1 =>
      'Aspettati 6-10 cambi di pannolino al giorno nelle settimane da neonato.';

  @override
  String get helpTipsCard10Point2 =>
      'Cambia presto dopo ogni cacca; durante la notte, un cambio durante la poppata è sufficiente a meno che non sia sporco.';

  @override
  String get helpTipsCard10Point3 =>
      'Prevenire l\'eruzione: cambia prontamente, asciuga tamponando e concedi un po\' di tempo giornaliero senza pannolino.';

  @override
  String get helpTipsCard10Point4 =>
      'Una spessa crema barriera all\'ossido di zinco al primo segno di rossore funziona meglio.';

  @override
  String get helpTipsCard10Point5 =>
      'Un\'eruzione che è rosso vivo, vescicolosa o dura 3+ giorni richiede il parere di un medico.';

  @override
  String get helpTipsCard10Point6 =>
      'Pulisci dalla parte anteriore a quella posteriore, specialmente per le bambine.';

  @override
  String get helpTipsCard11Title => 'Tempo sulla Pancia & Gioco';

  @override
  String get helpTipsCard11Subtitle =>
      'Costruire colli forti e cervelli felici.';

  @override
  String get helpTipsCard11Point1 =>
      'Inizia il tempo sulla pancia dal primo giorno: 2-3 minuti, alcune volte al giorno, sempre sveglio e sorvegliato.';

  @override
  String get helpTipsCard11Point2 =>
      'Arriva a 15-30 minuti totali al giorno entro 2-3 mesi.';

  @override
  String get helpTipsCard11Point3 =>
      'Il bambino lo odia? Prova il tempo sulla pancia petto a petto o un asciugamano arrotolato sotto le braccia.';

  @override
  String get helpTipsCard11Point4 =>
      'Parlare, cantare e leggere al tuo bambino è il miglior \"giocattolo\" per costruire il cervello.';

  @override
  String get helpTipsCard11Point5 =>
      'I modelli ad alto contrasto affascinano i neonati; semplici oggetti domestici battono i giocattoli costosi.';

  @override
  String get helpTipsCard11Point6 =>
      'Niente tempo davanti allo schermo prima dei 18 mesi (le videochiamate con la famiglia vanno bene).';

  @override
  String get helpTipsCard12Title => 'Quando chiamare il medico';

  @override
  String get helpTipsCard12Subtitle =>
      'Segnali di allarme che ogni genitore dovrebbe conoscere.';

  @override
  String get helpTipsCard12Point1 =>
      'Sotto i 3 mesi con febbre ≥ 38°C: chiama immediatamente — giorno o notte.';

  @override
  String get helpTipsCard12Point2 =>
      'Difficoltà a respirare, labbra blu o grugniti a ogni respiro = emergenza.';

  @override
  String get helpTipsCard12Point3 =>
      'Segni di disidratazione: meno pannolini bagnati, niente lacrime, fontanella infossata.';

  @override
  String get helpTipsCard12Point4 =>
      'Non mangia per diverse poppate di fila, o vomita tutto (specialmente vomito verde).';

  @override
  String get helpTipsCard12Point5 =>
      'Insolitamente flaccido, difficile da svegliare o un pianto acuto inconsolabile.';

  @override
  String get helpTipsCard12Point6 =>
      'Un\'eruzione che non sbiadisce quando premuta con un bicchiere.';

  @override
  String get helpTipsCard12Point7 =>
      'Segui il tuo istinto — conosci meglio il tuo bambino; non è mai \"disturbare\" il medico.';

  @override
  String get helpfulVideosScreenTitle => 'Video Utili';

  @override
  String get helpfulVideosSubtitle =>
      'Argomenti YouTube curati per i nuovi genitori';

  @override
  String get helpfulVideosWatchOnYoutube => 'Guarda su YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Impossibile aprire YouTube. È installato?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Impossibile connettersi ai router della piattaforma link.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Allattamento al seno';

  @override
  String get helpfulVideosGoodLatchTitle => 'Come ottenere un buon attacco';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guida passo dopo passo per ottenere un attacco profondo che previene il dolore al capezzolo e garantisce un trasferimento efficiente del latte.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Aumentare la produzione di latte materno';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Consigli basati su evidenze per aumentare la produzione di latte, inclusi frequenza di allattamento e posizionamento.';

  @override
  String get helpfulVideosPositionsTitle => 'Posizioni per l\'allattamento';

  @override
  String get helpfulVideosPositionsDescription =>
      'Presa a culla, presa a culla incrociata, presa a football e posizione sdraiata — trova la posizione più comoda per te.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Estrarre e conservare il latte materno';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Come usare un tiralatte in modo efficace e linee guida per la conservazione sicura del latte estratto.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Massaggio del bambino';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Massaggio indiano del bambino con olio';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Tecnica tradizionale maalish usando olio di cocco o sesamo — promuove legame, crescita e sonno.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Massaggio del bambino per sollievo dalle coliche';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Delicati movimenti di massaggio alla pancia che aiutano ad alleviare l\'aria intrappolata e il dolore da coliche nei neonati.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Routine di massaggio completo del bambino';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Una routine di massaggio completa dalla testa ai piedi per neonati e bambini piccoli — sicura e rilassante.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Addestramento al sonno';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Impostare una routine della nanna';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Come creare una routine della nanna coerente e calmante che segnali l\'ora del sonno al cervello del tuo bambino.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Linee guida per il sonno sicuro (Prevenzione SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Raccomandazioni AAP per il sonno sicuro — schiena per dormire, superficie rigida, condivisione della stanza e altro.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'Comprendere le finestre di veglia';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Come cronometrare i pisolini in base alle finestre di veglia adatte all\'età per prevenire stanchezza eccessiva e risvegli notturni.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Metodi gentili di addestramento al sonno';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Panoramica del metodo Ferber, metodo di dissolvenza e approcci senza pianto — pro, contro e come scegliere.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Calmare il pianto';

  @override
  String get helpfulVideosFiveSTitle => 'Le 5 S di Harvey Karp per calmare';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle (fasciare), Side/Stomach (lato/pancia), Shush (shh), Swing (dondolio), Suck (suzione) — il metodo comprovato per calmare rapidamente un neonato irrequieto.';

  @override
  String get helpfulVideosSwaddleTitle => 'Come fasciare un neonato';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Tecnica di fasciatura corretta che mantiene il bambino avvolto, sicuro e dormiente più a lungo senza allentarsi.';

  @override
  String get helpfulVideosColicTitle => 'Comprendere le coliche';

  @override
  String get helpfulVideosColicDescription =>
      'Cosa sono le coliche, cosa le causa e strategie basate su evidenze che possono aiutare a ridurre il pianto intenso.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'Portare il bambino per calmare il pianto';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Come portare il bambino riduce il pianto, supporta lo sviluppo e ti permette di rimanere a mani libere.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Primi cibi';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Iniziare i solidi a 6 mesi';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Segnali di prontezza per i cibi solidi, cosa offrire per primo e come introdurre nuovi sapori in sicurezza.';

  @override
  String get helpfulVideosBlwTitle =>
      'Guida allo svezzamento guidato dal bambino (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introduzione al BLW — offrire finger food morbidi fin dall\'inizio invece di puree, e come farlo in sicurezza.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Primi cibi indiani per il bambino';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, acqua di lenticchie, porridge di ragi e altri cibi indiani tradizionali perfetti per i primi assaggi.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Introdurre gli allergeni in sicurezza';

  @override
  String get helpfulVideosAllergensDescription =>
      'Come e quando introdurre i principali allergeni (arachidi, uova, latticini, pesce) per ridurre il rischio di allergie.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Ogni genitore si sente sopraffatto a volte.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Non devi essere perfetto — solo presente.';

  @override
  String get reassuranceMsgAskForHelp => 'Chiedere aiuto è un segno di forza.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Il tuo bambino sa che lo ami.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Questa fase passerà.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Riposa quando puoi.';

  @override
  String get reassuranceMsgYouAreEnough => 'Sei abbastanza.';

  @override
  String get reassuranceMsgTrustInstincts => 'Segui il tuo istinto.';

  @override
  String get reassuranceMsgOkayToCry => 'Va bene piangere anche a te.';

  @override
  String get reassuranceMsgNotAlone => 'Non sei solo.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Il fatto che tu sia preoccupato significa che sei un buon genitore.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progresso sopra la perfezione — ogni giorno.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fondazione Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Helpline gratuita per la salute mentale 24/7 — chiama in qualsiasi momento, giorno o notte.';

  @override
  String get reassuranceHelplineICallName => 'Consultori Familiari (ASL)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Consulenza psicologica gratuita — Lun–Sab, 8:00 alle 22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Helpline Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Supporto emotivo e prevenzione del suicidio — Lun–Ven, 8:00 alle 22:00.';

  @override
  String get reassuranceAppBarTitle => 'Stai andando alla grande';

  @override
  String get reassuranceSupportHelplinesTitle => 'Helpline di Supporto';

  @override
  String get reassuranceMoreRemindersTitle => 'Altri Promemoria';

  @override
  String get reassuranceReminderForYouLabel => 'UN PROMEMORIA PER TE';

  @override
  String get reassuranceTapForNextLabel =>
      'Tocca per il prossimo contesto del modello';

  @override
  String get reassuranceBreathingExerciseTitle => 'Esercizio di Respirazione';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respirazione quadrata 4-4-4 per calmare il tuo sistema nervoso';

  @override
  String get reassuranceReadyLabel => 'Pronto';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inspira';

  @override
  String get reassuranceBreathPhaseHold => 'Trattieni';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Espira';

  @override
  String get reassuranceBreathPhaseRest => 'Riposa';

  @override
  String get reassuranceBreathChipIn => 'Dentro';

  @override
  String get reassuranceBreathChipHold => 'Trattieni';

  @override
  String get reassuranceBreathChipOut => 'Fuori';

  @override
  String get reassuranceStopExerciseButton => 'Ferma Esercizio';

  @override
  String get reassuranceStartBreathingButton => 'Inizia Respirazione';

  @override
  String get reassuranceCallButton => 'Chiama';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cicli completati: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Impossibile aprire il dialer per $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Tracker Acqua';

  @override
  String get waterTrackerAppBarSubtitle => 'Mantieniti idratato.';

  @override
  String get waterTrackerTodaysLogTitle => 'Registro di Oggi';

  @override
  String get waterTrackerErrorLoadingData => 'Errore nel caricamento dati';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'di ${goal}ml obiettivo';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Aggiunta Rapida';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Impossibile salvare — controlla la connessione e riprova.';

  @override
  String get vaccinationAgeBirth => 'Nascita';

  @override
  String get vaccinationAge6Weeks => '6 Settimane';

  @override
  String get vaccinationAge10Weeks => '10 Settimane';

  @override
  String get vaccinationAge14Weeks => '14 Settimane';

  @override
  String get vaccinationAge6Months => '6 Mesi';

  @override
  String get vaccinationAge9Months => '9 Mesi';

  @override
  String get vaccinationAge12Months => '12 Mesi';

  @override
  String get vaccinationAge15Months => '15 Mesi';

  @override
  String get vaccinationAge18Months => '18 Mesi';

  @override
  String get vaccinationAge2Years => '2 Anni';

  @override
  String get vaccinationAge4To6Years => '4–6 Anni';

  @override
  String get vaccinationScheduleTitle => 'Programma Vaccinazioni';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Traccia le tappe di immunizzazione.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Imposta prima i dettagli del bambino';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Aggiungi la data di nascita del tuo bambino così possiamo costruire un programma di vaccinazione personalizzato.';

  @override
  String get vaccinationAppBarTitle => 'Vaccinazione';

  @override
  String get vaccinationAppBarSubtitle =>
      'Traccia i vaccini del tuo bambino e rimani protetto';

  @override
  String get vaccinationOnTrackTitle => 'Sei in regola';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaccini sono scaduti',
      one: '1 vaccino è scaduto',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Nessun vaccino scaduto al momento.';

  @override
  String get vaccinationConsultPediatricianBody => 'Consulta il tuo pediatra.';

  @override
  String get vaccinationGivenLabel => 'vaccini somministrati';

  @override
  String get vaccinationCompletedLabel => 'Completato';

  @override
  String get vaccinationAgeGroupsTitle => 'Gruppi di Età';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Traccia i vaccini per età';

  @override
  String get vaccinationSearchHint => 'Cerca vaccini o malattie...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Nessun vaccino in questo gruppo di età.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Nessuna corrispondenza per \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Scadenza il';

  @override
  String get vaccinationStatusLabel => 'Stato';

  @override
  String get vaccinationStatusDone => 'FATTO';

  @override
  String get vaccinationStatusOverdue => 'SCADUTO';

  @override
  String get vaccinationStatusUpcoming => 'In arrivo';

  @override
  String get vaccinationNotesLabel => 'Note';

  @override
  String get vaccinationAddNoteLabel => 'Aggiungi Nota';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title non segnato';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title segnato come fatto';
  }

  @override
  String get vaccinationUndoButton => 'Annulla';

  @override
  String get vaccinationMarkDoneButton => 'Segna come Fatto';

  @override
  String get vaccinationStatusCompleted => 'Completato';

  @override
  String get vaccinationStatusDueNow => 'Scade Ora';
}
