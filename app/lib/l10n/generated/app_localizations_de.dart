// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'App beenden?';

  @override
  String get shellExitAppBody => 'Möchten Sie OneBaby wirklich beenden?';

  @override
  String get shellCancelButton => 'Abbrechen';

  @override
  String get shellExitButton => 'Beenden';

  @override
  String get shellNavHome => 'Startseite';

  @override
  String get shellNavCry => 'Weinen';

  @override
  String get shellNavSleep => 'Schlaf';

  @override
  String get shellNavRemind => 'Erinnerung';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'KI-BABYPFLEGE FÜR INTELLIGENTERE ELTERN';

  @override
  String get splashLoading => 'WIRD GELADEN...';

  @override
  String get toolCryAnalyzerTitle => 'Weinanalyse';

  @override
  String get toolCryAnalyzerDescription =>
      'Erkennen Sie mit KI, was das Weinen Ihres Babys bedeutet.';

  @override
  String get toolSleepPredictionTitle => 'Schlafvorhersage';

  @override
  String get toolSleepPredictionDescription =>
      'KI-gestützte Vorhersage des nächsten Schlaffensters.';

  @override
  String get toolTrackerTitle => 'Tracker';

  @override
  String get toolTrackerDescription =>
      'Fütterung, Schlaf, Windeln, Wachstumskurven & Zusammenfassung.';

  @override
  String get toolVaccinationTitle => 'Impf-Tracker';

  @override
  String get toolVaccinationDescription =>
      'Impfplan und Nachverfolgung der Impfungen.';

  @override
  String get toolDietChartTitle => 'Ernährungsplan';

  @override
  String get toolDietChartDescription =>
      'Altersgerechte Einführung von Lebensmitteln und Ernährungspläne.';

  @override
  String get toolUsefulTipsTitle => 'Nützliche Tipps';

  @override
  String get toolUsefulTipsDescription =>
      'Evidenzbasierte Erziehungstipps, sortiert nach Alter.';

  @override
  String get toolMythbustersTitle => 'Mythen-Check';

  @override
  String get toolMythbustersDescription =>
      'Entlarven Sie gängige Mythen über die Babypflege.';

  @override
  String get toolHealthRecordsTitle => 'Gesundheitsakten';

  @override
  String get toolHealthRecordsDescription =>
      'Elektronische Gesundheitsakten für Ihr Baby.';

  @override
  String get toolRemindersTitle => 'Erinnerungen';

  @override
  String get toolRemindersDescription =>
      'Erinnerungen für das Baby planen und verwalten.';

  @override
  String get toolSoundsTitle => 'Geräusche';

  @override
  String get toolSoundsDescription =>
      'Beruhigendes weißes Rauschen und Schlaflieder für Ihr Baby.';

  @override
  String get toolCommunityChatTitle => 'Community-Chat';

  @override
  String get toolCommunityChatDescription =>
      'Vernetzen Sie sich mit anderen Eltern und tauschen Sie sich aus.';

  @override
  String get toolMemoriesTitle => 'Erinnerungen';

  @override
  String get toolMemoriesDescription =>
      'Halten Sie Meilensteine und kostbare Momente fest.';

  @override
  String get toolMilestonesTitle => 'Meilensteine';

  @override
  String get toolMilestonesDescription =>
      'Feiern Sie jeden kleinen Schritt (erstes Lächeln, Sitzen, Krabbeln…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Verfügbare Funktionen';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count benutzerdefinierte Module';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Keine Module gefunden für \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Alle Tools';

  @override
  String get allToolsScreenSubtitle =>
      'Entdecken Sie Verknüpfungen & benutzerdefinierte\nElternschafts-Funktionen.';

  @override
  String get allToolsSearchHint => 'Verknüpfungen suchen...';

  @override
  String get allToolsUtilityTag => 'DIENSTPROGRAMM';

  @override
  String get milestonesScreenTitle => 'Meilensteine';

  @override
  String get milestonesScreenSubtitle => 'Feiern Sie jeden kleinen Schritt ❤';

  @override
  String get milestoneProgressHeading => 'Meilenstein-Fortschritt';

  @override
  String get milestonesHeroTitle =>
      'Verfolgen Sie die besonderen Momente Ihres Babys';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Meilensteine erreicht';

  @override
  String get milestonesNoNeedToTypeTitle => 'Kein Tippen erforderlich!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Tippen Sie einfach, wenn es passiert. Wir speichern das Datum für Sie.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days T.';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months M. $days T.';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage alt',
      one: '1 Tag alt',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks Wochen alt',
      one: '1 Woche alt',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months Monate alt',
      one: '1 Monat alt',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years Jahre alt',
      one: '1 Jahr alt',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years Jahre',
      one: '1 Jahr',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months Monate',
      one: '1 Monat',
    );
    return '$_temp0 $_temp1 alt';
  }

  @override
  String get milestoneNotYetLabel => 'Noch nicht';

  @override
  String get milestoneMarkAsDoneButton => 'Als erledigt markieren';

  @override
  String get milestoneFirstSmileTitle => 'Erstes Lächeln';

  @override
  String get milestoneFirstSmileSubtitle => 'Zum ersten Mal lächeln';

  @override
  String get milestoneFirstLaughTitle => 'Erstes Lachen';

  @override
  String get milestoneFirstLaughSubtitle => 'Laut lachen';

  @override
  String get milestoneRollsOverTitle => 'Drehen';

  @override
  String get milestoneRollsOverSubtitle => 'Vom Bauch auf den Rücken drehen';

  @override
  String get milestoneFirstSitTitle => 'Erstes Sitzen';

  @override
  String get milestoneFirstSitSubtitle => 'Ohne Unterstützung sitzen';

  @override
  String get milestoneFirstCrawlTitle => 'Erstes Krabbeln';

  @override
  String get milestoneFirstCrawlSubtitle => 'Auf Händen und Knien krabbeln';

  @override
  String get milestoneFirstStandTitle => 'Erstes Stehen';

  @override
  String get milestoneFirstStandSubtitle => 'Mit Unterstützung stehen';

  @override
  String get milestoneWaveByeTitle => 'Winken';

  @override
  String get milestoneWaveByeSubtitle => 'Winken zum Abschied';

  @override
  String get milestoneFirstClapTitle => 'Erstes Klatschen';

  @override
  String get milestoneFirstClapSubtitle => 'In die Hände klatschen';

  @override
  String get milestoneFirstWordTitle => 'Erstes Wort';

  @override
  String get milestoneFirstWordSubtitle => 'Das erste Wort sagen';

  @override
  String get milestoneFirstStepsTitle => 'Erste Schritte';

  @override
  String get milestoneFirstStepsSubtitle => 'Ohne Unterstützung laufen';

  @override
  String get trackerAppBarTitle => 'Baby-Tracker';

  @override
  String get trackerAppBarSubtitle => 'Verfolgen · Pflegen · Wachsen';

  @override
  String get trackerLogsButton => 'Protokolle';

  @override
  String get trackerUndoButton => 'RÜCKGÄNGIG';

  @override
  String get trackerSectionFeed => 'FÜTTERN';

  @override
  String trackerCountToday(int count) {
    return '$count heute';
  }

  @override
  String get trackerBreastfeedingHeading => 'Stillen';

  @override
  String get trackerBottleSolidHeading => 'Fläschchen & Beikost';

  @override
  String get updateRequiredTitle => 'One Baby aktualisieren';

  @override
  String get updateRequiredBody =>
      'Diese Version ist veraltet. Bitte aktualisieren Sie, um One Baby weiter zu nutzen — es dauert nur einen Moment.';

  @override
  String get updateRequiredButton => 'Jetzt aktualisieren';

  @override
  String get updateRequiredStoreError =>
      'Der Store konnte nicht geöffnet werden. Bitte suchen Sie One Baby in Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Stillen\nLinks';

  @override
  String get trackerBreastfeedingRight => 'Stillen\nRechts';

  @override
  String get trackerTapToStop => 'Zum Stoppen tippen';

  @override
  String get trackerTapToStart => 'Zum Starten tippen';

  @override
  String get trackerTapToLog => 'Zum Protokollieren tippen';

  @override
  String get trackerLabelBottle => 'Flasche';

  @override
  String get trackerLabelSolidFood => 'Beikost';

  @override
  String get trackerLabelSolid => 'Fest';

  @override
  String get trackerLabelDiaper => 'Windel';

  @override
  String get trackerLabelSleep => 'Schlaf';

  @override
  String get trackerLabelPump => 'Abpumpen';

  @override
  String get trackerLabelTemperature => 'Temperatur';

  @override
  String get trackerPumpUppercase => 'ABPUMPEN';

  @override
  String get trackerPumpingInProgress => 'PUMPT…';

  @override
  String get trackerDiaperUppercase => 'WINDEL';

  @override
  String get trackerSleepUppercase => 'SCHLAF';

  @override
  String get trackerAwake => 'Wach';

  @override
  String get trackerSleepingEllipsis => 'Schläft...';

  @override
  String get trackerBabyIsSleepingNow => 'Baby schläft jetzt';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Baby ist gerade wach';

  @override
  String get trackerStartSleepButton => 'Schlaf starten';

  @override
  String get trackerStopSleepButton => 'Schlaf beenden';

  @override
  String get trackerGrowthUppercase => 'WACHSTUM';

  @override
  String get trackerGrowthMetricWeight => 'Gewicht';

  @override
  String get trackerGrowthMetricHeight => 'Größe';

  @override
  String get trackerGrowthMetricHead => 'Kopf';

  @override
  String get trackerHeadCircumference => 'Kopfumfang';

  @override
  String get trackerLatestEntry => 'Letzter Eintrag';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATUR';

  @override
  String get trackerTempStatusLow => 'Niedrig';

  @override
  String get trackerTempStatusHigh => 'Hoch';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Nass';

  @override
  String get trackerDiaperDirty => 'Verschmutzt';

  @override
  String get trackerDiaperMixed => 'Gemischt';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label protokolliert';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Zu kurz zum Protokollieren — Schlaf verworfen';

  @override
  String get trackerLogSyncFailedError =>
      'Nur auf diesem Gerät gespeichert — Verbindung prüfen und erneut synchronisieren.';

  @override
  String get trackerSleepStarted => 'Schlaf gestartet';

  @override
  String get trackerPumpStarted => 'Abpumpen gestartet';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Brust $side gestartet';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Brust $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Abpumpsitzung';

  @override
  String get trackerSleepStreamLabel => 'Schlafverlauf';

  @override
  String get trackerStopButton => 'STOPP';

  @override
  String get trackerLogAFeedTitle => 'Fütterung protokollieren';

  @override
  String get trackerPickLoggingCategory => 'Wählen Sie eine Kategorie';

  @override
  String get trackerStartLeft => 'Links starten';

  @override
  String get trackerStartRight => 'Rechts starten';

  @override
  String get trackerEnterVolume => 'Menge eingeben';

  @override
  String get trackerFoodName => 'Lebensmittelname';

  @override
  String get trackerBottleFeedTitle => 'Flaschenfütterung';

  @override
  String get trackerHowMuchDidBabyDrink => 'Wie viel hat das Baby getrunken?';

  @override
  String get trackerCancelButton => 'Abbrechen';

  @override
  String get trackerManualFeedTitle => 'Mahlzeit hinzufügen';

  @override
  String get trackerManualFeedSubtitle =>
      'Eine bereits erfolgte Mahlzeit erfassen';

  @override
  String get trackerStartOrManualSubtitle => 'Wie möchtest du das erfassen?';

  @override
  String get trackerStartTimerLabel => 'Timer starten';

  @override
  String get trackerStartTimerHint => 'Ab jetzt live mitverfolgen';

  @override
  String get trackerEnterManuallyLabel => 'Manuell eingeben';

  @override
  String get trackerEnterManuallyHint => 'Schon passiert – Zeit wählen';

  @override
  String get trackerManualPumpTitle => 'Abpumpen hinzufügen';

  @override
  String get trackerManualPumpSubtitle =>
      'Eine bereits erfolgte Pumpsitzung erfassen';

  @override
  String get trackerManualSleepTitle => 'Schlaf hinzufügen';

  @override
  String get trackerManualSleepSubtitle =>
      'Ein bereits erfolgtes Nickerchen erfassen';

  @override
  String trackerManualStartedAt(String time) {
    return 'Begonnen $time';
  }

  @override
  String get trackerManualToday => 'Heute';

  @override
  String get trackerManualMinutesSuffix => 'Min.';

  @override
  String get trackerManualLogButton => 'Erfassen';

  @override
  String get trackerManualDurationError =>
      'Gib eine Dauer zwischen 1 und 1440 Minuten ein';

  @override
  String get trackerSaveDataButton => 'Daten speichern';

  @override
  String get trackerEnterVolumeRangeError =>
      'Geben Sie eine Menge zwischen 1 und 500 ml ein';

  @override
  String get trackerSolidFoodTitle => 'Beikost';

  @override
  String get trackerWhatDidBabyEat => 'Was hat das Baby gegessen?';

  @override
  String get trackerSolidFoodHint => 'z. B. Bananenbrei, Haferbrei';

  @override
  String get trackerSaveLogButton => 'Protokoll speichern';

  @override
  String get trackerDiaperChangeTitle => 'Windelwechsel';

  @override
  String get trackerWhatKindWasIt => 'Welche Art war es?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Abpumpsitzung abgeschlossen';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Wie viel haben Sie abgepumpt? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Menge überspringen';

  @override
  String get trackerConfirmSaveButton => 'Speichern bestätigen';

  @override
  String get trackerLogGrowthTitle => 'Wachstum protokollieren';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Welchen Messwert fügen Sie hinzu?';

  @override
  String get trackerSaveButton => 'Speichern';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Geben Sie einen $metric zwischen $lo und $hi $unit ein';
  }

  @override
  String get trackerLogTemperatureTitle => 'Temperatur protokollieren';

  @override
  String get trackerWhatsBabysTemperature =>
      'Wie hoch ist die Temperatur des Babys?';

  @override
  String get trackerLogTemperatureButton => 'Temperatur protokollieren';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Geben Sie eine Temperatur zwischen $lo und $hi °$unit ein';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Weinanalyse';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Verstehen Sie das Weinen Ihres Babys mit KI-Erkenntnissen';

  @override
  String get homeSlideCryAnalyzerButton => 'Jetzt analysieren';

  @override
  String get homeSlideHealthRecordTitle => 'Baby-Gesundheitsakte';

  @override
  String get homeSlideTrackerTitle => 'Baby-Tracker';

  @override
  String get homeQuickToolDietChart => 'Ernährungsplan';

  @override
  String get homeQuickToolSounds => 'Geräusche';

  @override
  String get homeQuickToolVaccination => 'Impfungen';

  @override
  String get homeQuickToolCommunity => 'Community';

  @override
  String get homeQuickToolMilestones => 'Meilensteine';

  @override
  String get homeQuickToolMemories => 'Erinnerungen';

  @override
  String get homeGreetingHello => 'Hallo,';

  @override
  String get homeDefaultBabyName => 'Ihr Baby';

  @override
  String get homeWelcomeGreeting => 'Willkommen 👋';

  @override
  String get homeSleepPredictionTitle => 'Schlafvorhersage';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Sagen Sie das nächste Schlaffenster Ihres Babys präzise voraus.';

  @override
  String get homeViewSleepPredictionButton => 'Schlafvorhersage ansehen';

  @override
  String get homeSmartToolsSectionTitle => 'SMARTE TOOLS';

  @override
  String get homeSectionViewAll => 'Alle anzeigen';

  @override
  String get homeTodaysRhythmTitle => 'Der heutige Rhythmus';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'SCHNELL-PROTOKOLL';

  @override
  String get homeQuickLogFeedTitle => 'Füttern';

  @override
  String get homeQuickLogSleepTitle => 'Schlaf';

  @override
  String get homeQuickLogPumpTitle => 'Abpumpen';

  @override
  String get homeQuickLogDiaperTitle => 'Windel';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mal',
      one: '1 Mal',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nickerchen',
      one: '1 Nickerchen',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Tipp des Tages';

  @override
  String get homeOpenFullTrackerButton => 'Vollständigen Tracker öffnen →';

  @override
  String get homeLogAFeedSheetTitle => 'Fütterung protokollieren';

  @override
  String get homeFeedOptionBreastLeft => 'Stillen — Links';

  @override
  String get homeFeedLabelBreastLeft => 'Brust Links';

  @override
  String get homeFeedOptionBreastRight => 'Stillen — Rechts';

  @override
  String get homeFeedLabelBreastRight => 'Brust Rechts';

  @override
  String get homeFeedOptionBottle => 'Flasche — ml eingeben';

  @override
  String get homeBottleFeedSheetTitle => 'Flaschenfütterung';

  @override
  String get homeFeedLabelBottle => 'Flasche';

  @override
  String get homeFeedOptionSolid => 'Beikost — Name eingeben';

  @override
  String get homeSolidFoodSheetTitle => 'Beikost';

  @override
  String get homeSolidFoodHint => 'z. B. Bananenbrei';

  @override
  String get homeFeedLabelSolid => 'Fest';

  @override
  String get homeLogPumpingSheetTitle => 'Abpumpen protokollieren';

  @override
  String get homePumpLabel => 'Abpumpen';

  @override
  String get homeLogDiaperSheetTitle => 'Windelwechsel protokollieren';

  @override
  String get homeDiaperKindWet => 'Nass';

  @override
  String get homeDiaperKindDirty => 'Verschmutzt';

  @override
  String get homeDiaperKindMixed => 'Gemischt';

  @override
  String get homeDiaperLabel => 'Windel';

  @override
  String get homeAmountVolumeError =>
      'Geben Sie eine Menge zwischen 1 und 500 ml ein';

  @override
  String get homeGenericSaveButton => 'Speichern';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note protokolliert';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label protokolliert';
  }

  @override
  String get homeTipDailyRoutine =>
      'Befolgen Sie eine Schlafenszeit-Routine, damit Ihr Baby schneller einschläft.';

  @override
  String get homeTipTummyTime =>
      'Bauchzeit im wachen Zustand stärkt die Nacken- und Schultermuskulatur.';

  @override
  String get homeTipHungerCues =>
      'Reagieren Sie auf frühe Hungerzeichen – Suchen und Hand-Lutschen kommen vor dem Weinen.';

  @override
  String get homeTipDimRoom =>
      'Ein ruhiger, abgedunkelter Raum hilft dem Baby, Tag und Nacht zu unterscheiden.';

  @override
  String get homeTipTalkSing =>
      'Sprechen und singen Sie oft mit Ihrem Baby – das fördert die Sprachentwicklung.';

  @override
  String get homeTipBurping =>
      'Lassen Sie Ihr Baby während und nach jeder Fütterung aufstoßen, um Blähungen zu reduzieren.';

  @override
  String get homeTipWakeWindows =>
      'Achten Sie auf Wachphasen: Ein übermüdetes Baby schläft schwerer ein.';

  @override
  String get homeTipSkinToSkin =>
      'Haut-zu-Haut-Kontakt beruhigt Ihr Baby und hilft bei der Temperaturregulierung.';

  @override
  String get homeTipSterilise =>
      'Sterilisieren Sie Flaschen und waschen Sie Ihre Hände vor jeder Fütterung.';

  @override
  String get homeTipWetDiapers =>
      'Zählen Sie nasse Windeln – 6 oder mehr am Tag bedeuten meist, dass das Baby gut trinkt.';

  @override
  String get homeTipCereal =>
      'Geben Sie niemals Getreide in die Flasche, es sei denn, Ihr Kinderarzt rät dazu.';

  @override
  String get homeTipReadDaily =>
      'Lesen Sie Ihrem Baby täglich vor – selbst Neugeborene lieben den Rhythmus Ihrer Stimme.';

  @override
  String get homeTipOneFoodAtATime =>
      'Führen Sie nur ein neues Lebensmittel auf einmal ein und warten Sie 3 Tage bis zum nächsten.';

  @override
  String get homeTipBareCrib =>
      'Halten Sie das Kinderbett leer: keine Kissen, Decken oder Spielzeuge für einen sicheren Schlaf.';

  @override
  String get bottomNavHome => 'Startseite';

  @override
  String get bottomNavCry => 'Weinen';

  @override
  String get bottomNavQuickLog => 'Schnell-Protokoll';

  @override
  String get bottomNavReminders => 'Erinnerungen';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber =>
      'Geben Sie eine gültige 10-stellige Mobilnummer ein';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Code gesendet an +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Code eingeben';

  @override
  String get phoneOtpLoginTitle => 'Mit Telefonnummer anmelden';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Wir haben einen 6-stelligen Code an +91 $phone gesendet';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Wir senden Ihnen einen 6-stelligen Code zur Verifizierung Ihrer Nummer.';

  @override
  String get phoneOtpMobileNumberHint => 'Mobilnummer';

  @override
  String get phoneOtpSendCodeButton => 'Code senden';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifizieren & Weiter';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Code erneut senden in ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Code erneut senden';

  @override
  String get phoneOtpChangeNumberButton => 'Nummer ändern';

  @override
  String get authEnterEmailFirst =>
      'Geben Sie oben Ihre E-Mail-Adresse ein und tippen Sie dann auf Passwort vergessen.';

  @override
  String get authResetLinkSentIfExists =>
      'Falls ein Konto mit dieser E-Mail existiert, wurde ein Link zum Zurücksetzen gesendet.';

  @override
  String get authResetEmailFailed =>
      'E-Mail zum Zurücksetzen konnte nicht gesendet werden. Bitte versuchen Sie es erneut.';

  @override
  String get authYourNameLabel => 'Ihr Name';

  @override
  String get authYourNameHint => 'z. B. Priya Sharma';

  @override
  String get authNameRequiredError => 'Name ist erforderlich';

  @override
  String get authEmailAddressLabel => 'E-Mail-Adresse';

  @override
  String get authEmailAddressHint => 'du@beispiel.de';

  @override
  String get authEmailRequiredError => 'E-Mail ist erforderlich';

  @override
  String get authEmailInvalidError => 'Geben Sie eine gültige E-Mail ein';

  @override
  String get authPasswordLabel => 'Passwort';

  @override
  String get authPasswordHint => 'Mind. 6 Zeichen';

  @override
  String get authPasswordRequiredError => 'Passwort ist erforderlich';

  @override
  String get authPasswordTooShortError =>
      'Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get authPasswordComplexityError =>
      'Passwort muss einen Buchstaben und eine Zahl enthalten';

  @override
  String get authForgotPasswordLink => 'Passwort vergessen?';

  @override
  String get authSignInButton => 'Anmelden';

  @override
  String get authSignUpButton => 'Registrieren';

  @override
  String get authOrContinueWith => 'oder weiter mit';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Noch kein Konto? ';

  @override
  String get authHaveAccountPrompt => 'Bereits ein Konto? ';

  @override
  String get authContinueAsDemo => 'Als Demo fortfahren';

  @override
  String get authGoogleSignInUnavailable =>
      'Google-Anmeldung nicht verfügbar — Konfiguration fehlt.';

  @override
  String get authGoogleSignInFailed =>
      'Google-Anmeldung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get authAppleSignInFailed =>
      'Apple-Anmeldung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get babyDetailsPhotoPickerError =>
      'Fotoauswahl konnte nicht geöffnet werden';

  @override
  String get babyDetailsSelectDobError =>
      'Bitte wählen Sie das Geburtsdatum Ihres Babys';

  @override
  String get babyDetailsSelectGenderError =>
      'Bitte wählen Sie das Geschlecht Ihres Babys';

  @override
  String get babyDetailsDefaultBabyName => 'Ihr Baby';

  @override
  String get babyDetailsSaveError =>
      'Speichern fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get babyDetailsAppBarTitle => 'Erzählen Sie uns von Ihrem Baby';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Lassen Sie uns die Reise Ihres Kleinen personalisieren';

  @override
  String get babyDetailsNameLabel => 'Name des Babys (optional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Geburtsdatum';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Datum auswählen';

  @override
  String get babyDetailsGenderLabel => 'Geschlecht';

  @override
  String get babyDetailsGenderBoy => 'Junge';

  @override
  String get babyDetailsGenderGirl => 'Mädchen';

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
  String get babyDetailsDimensionsLabel => 'Maße';

  @override
  String get babyDetailsOptionalTag => '(optional)';

  @override
  String get babyDetailsHeightLabel => 'Größe';

  @override
  String get babyDetailsWeightLabel => 'Gewicht';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Kopfumfang';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Alle Details speichern';

  @override
  String get babyDetailsSkipButton => 'Vorerst überspringen';

  @override
  String get languageChooseYourLanguageTitle => 'Wählen Sie Ihre Sprache';

  @override
  String get languageChangeAnytimeInSettings =>
      'Sie können dies jederzeit in den Einstellungen ändern.';

  @override
  String get languageSearchHint => 'Sprachen suchen';

  @override
  String get languageNoLanguagesFound => 'Keine Sprachen gefunden';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Versuchen Sie es mit anderen Suchbegriffen';

  @override
  String get languageRecommendedSectionTitle => 'EMPFOHLEN';

  @override
  String get languageIndianLanguagesSectionTitle => 'INDISCHE SPRACHEN';

  @override
  String languageCountLanguages(int count) {
    return '$count Sprachen';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LÄNDERSPRACHEN';

  @override
  String languageCountCountries(int count) {
    return '$count Länder';
  }

  @override
  String get languageShowLess => 'Weniger anzeigen';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count weitere Sprachen';
  }

  @override
  String get languageIndianLanguagesLabel => 'Indische Sprachen';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count weitere Länder';
  }

  @override
  String get languageCountryLanguagesLabel => 'Ländersprachen';

  @override
  String get languageContinueButton => 'Weiter';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'Weitere indische Sprachen';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Weitere indische Sprachen werden bald verfügbar sein!';

  @override
  String get languageMoreCountriesDialogTitle => 'Weitere Länder';

  @override
  String get languageMoreCountriesDialogBody =>
      'Weitere Länder werden bald verfügbar sein!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dashboard';

  @override
  String get adminTabUsers => 'Benutzer';

  @override
  String get adminTabMessages => 'Nachrichten';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Beispiele';

  @override
  String get adminTabTools => 'Tools';

  @override
  String get adminPanelTitle => 'Admin-Panel';

  @override
  String get adminNoAccessTitle => 'Kein Zugriff';

  @override
  String get adminAccessRequiredBody => 'Admin-Zugriff erforderlich';

  @override
  String get adminStatTotalUsers => 'Gesamtbenutzer';

  @override
  String get adminStatActiveUsers => 'Aktive Benutzer';

  @override
  String get adminStatMessages => 'Nachrichten';

  @override
  String get adminStatCryAnalyses => 'Weinanalysen';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Weinbeispiele';

  @override
  String get adminDashboardHeading => 'Admin-Dashboard';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby Plattform-Übersicht';

  @override
  String get adminPlatformStatsHeading => 'Plattform-Statistiken';

  @override
  String get adminSearchUsersHint => 'Benutzer suchen…';

  @override
  String get adminFilterAll => 'Alle';

  @override
  String get adminFilterAdmins => 'Admins';

  @override
  String get adminFilterUsers => 'Benutzer';

  @override
  String get adminFilterBanned => 'Gesperrt';

  @override
  String get adminNoUsersFound => 'Keine Benutzer gefunden';

  @override
  String adminErrorWithMessage(String message) {
    return 'Fehler: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Benutzer löschen';

  @override
  String adminDeleteUserBody(String name) {
    return '$name löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get adminCancelButton => 'Abbrechen';

  @override
  String get adminDeleteButton => 'Löschen';

  @override
  String get adminUnknownLabel => 'Unbekannt';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Gesperrt';

  @override
  String get adminMakeAdminAction => 'Zum Admin machen';

  @override
  String get adminRemoveAdminAction => 'Admin-Rechte entziehen';

  @override
  String get adminUnbanUserAction => 'Benutzer entsperren';

  @override
  String get adminBanUserAction => 'Benutzer sperren';

  @override
  String adminSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count Nachrichten';
  }

  @override
  String get adminSelectAction => 'Auswählen';

  @override
  String get adminNoMessages => 'Keine Nachrichten';

  @override
  String get adminDeleteMessageTitle => 'Nachricht löschen';

  @override
  String get adminDeleteMessageBody =>
      'Diese Nachricht löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get adminDeleteMessagesTitle => 'Nachrichten löschen';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count Nachrichten löschen?';
  }

  @override
  String get adminBadgeAi => 'KI';

  @override
  String get adminBadgeUser => 'Benutzer';

  @override
  String adminPromptsCount(int count) {
    return '$count Prompts';
  }

  @override
  String get adminNewButton => 'Neu';

  @override
  String get adminNoPrompts => 'Keine Prompts';

  @override
  String get adminEditPromptTitle => 'Prompt bearbeiten';

  @override
  String get adminNewPromptTitle => 'Neuer Prompt';

  @override
  String get adminNameFieldLabel => 'Name';

  @override
  String get adminContentFieldLabel => 'Inhalt';

  @override
  String get adminSaveButton => 'Speichern';

  @override
  String get adminDeletePromptTitle => 'Prompt löschen';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String get adminThisPromptFallback => 'diesen Prompt';

  @override
  String get adminUntitledLabel => 'Ohne Titel';

  @override
  String get adminBadgeActive => 'Aktiv';

  @override
  String adminSamplesCount(int count) {
    return '$count Beispiele';
  }

  @override
  String get adminNoCrySamples => 'Keine Weinbeispiele';

  @override
  String get adminEditSampleTitle => 'Beispiel bearbeiten';

  @override
  String get adminNewCrySampleTitle => 'Neues Weinbeispiel';

  @override
  String get adminLabelFieldHint => 'Label (z. B. Hunger)';

  @override
  String get adminAudioUrlFieldLabel => 'Audio-URL';

  @override
  String get adminNotesFieldLabel => 'Notizen';

  @override
  String get adminDeleteSampleTitle => 'Beispiel löschen';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" löschen?';
  }

  @override
  String get adminThisSampleFallback => 'dieses Beispiel';

  @override
  String get adminToggleToolVisibilityBody =>
      'Tool-Sichtbarkeit für alle Benutzer umschalten';

  @override
  String get adminHiddenToolsSaved => 'Versteckte Tools gespeichert';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Speichern der versteckten Tools fehlgeschlagen: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Weinanalyse';

  @override
  String get adminDefaultToolSleepTracker => 'Schlaf-Tracker';

  @override
  String get adminDefaultToolDailyTracker => 'Tages-Tracker';

  @override
  String get adminDefaultToolVaccination => 'Impfungen';

  @override
  String get adminDefaultToolReminders => 'Erinnerungen';

  @override
  String get adminDefaultToolMemories => 'Erinnerungen';

  @override
  String get adminDefaultToolCommunity => 'Community';

  @override
  String get adminDefaultToolSoothingSounds => 'Beruhigende Geräusche';

  @override
  String get adminDefaultToolTipsAdvice => 'Tipps & Ratschläge';

  @override
  String get adminDefaultToolWaterTracker => 'Wasser-Tracker';

  @override
  String get notificationsScreenTitle => 'Benachrichtigungen';

  @override
  String get notificationsTimeJustNow => 'Gerade eben';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String get notificationsTimeYesterday => 'Gestern';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'vor $days T.';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'vor $weeks Wo.';
  }

  @override
  String get notificationsEmptyTitle => 'Noch keine Benachrichtigungen';

  @override
  String get notificationsEmptyBody =>
      'Sie sind auf dem neuesten Stand! Wir benachrichtigen Sie bei Erinnerungen, Meilensteinen und hilfreichen Tipps.';

  @override
  String get notificationsSetReminderButton => 'Erinnerung einstellen';

  @override
  String get notificationsErrorTitle =>
      'Benachrichtigungen konnten nicht geladen werden';

  @override
  String get notificationsErrorBody =>
      'Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get notificationsTryAgainButton => 'Erneut versuchen';

  @override
  String get communityScreenTitle => 'Community';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 Monate';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 Monate';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 Monate';

  @override
  String get communityCategorySleep => 'Schlaf';

  @override
  String get communityLoadError => 'Community konnte nicht geladen werden';

  @override
  String get communityComposerHint => 'Schreiben Sie etwas...';

  @override
  String get communityPostFailed =>
      'Posten fehlgeschlagen — versuchen Sie es erneut';

  @override
  String get communityHideReplies => 'Antworten ausblenden';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Antworten anzeigen',
      one: '1 weitere Antwort anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Elternteil';

  @override
  String get communityMenuDelete => 'Beitrag löschen';

  @override
  String get communityMenuReport => 'Beitrag melden';

  @override
  String get communityMenuBlock => 'Diesen Nutzer blockieren';

  @override
  String get communityDeleteConfirmTitle => 'Diesen Beitrag löschen?';

  @override
  String get communityReportedToast =>
      'Danke für deine Meldung. Wir prüfen diesen Beitrag.';

  @override
  String get communityBlockedToast =>
      'Du siehst keine Beiträge mehr von diesem Nutzer.';

  @override
  String get communityRulesTitle => 'Community-Regeln';

  @override
  String get communityRulesBody =>
      'Dies ist ein freundlicher, unterstützender Ort für Eltern. Mit dem Posten stimmst du zu, keine beleidigenden, hasserfüllten, sexuellen oder belästigenden Inhalte und keinen Spam zu teilen. Beiträge, die gegen diese Regeln verstoßen, werden entfernt, und du kannst jeden melden oder blockieren, der dagegen verstößt.';

  @override
  String get communityRulesAgree => 'Ich stimme zu';

  @override
  String get communityPostRejected =>
      'Dein Beitrag enthält Formulierungen, die hier nicht erlaubt sind. Bitte bearbeite ihn und versuche es erneut.';

  @override
  String get communityRetryButton => 'Erneut versuchen';

  @override
  String get communityEmptyState =>
      'Noch keine Beiträge. Sag als Erste(r) Hallo!';

  @override
  String get searchScreenHint => 'Tools, Tipps, Bildschirme suchen…';

  @override
  String get searchEmptyStateTitle => 'Wonach suchen Sie?';

  @override
  String get searchEmptyStateSubtitle =>
      'Suchen Sie Tools, Bildschirme und hilfreiche Tipps an einem Ort.';

  @override
  String get searchSuggestionSleep => 'Schlaf';

  @override
  String get searchSuggestionFeed => 'Füttern';

  @override
  String get searchSuggestionCry => 'Weinen';

  @override
  String get searchSuggestionVaccine => 'Impfung';

  @override
  String get searchSuggestionSounds => 'Geräusche';

  @override
  String get searchSuggestionTips => 'Tipps';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Keine Ergebnisse für \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Versuchen Sie andere Suchbegriffe oder durchsuchen Sie alle Tools.';

  @override
  String get searchBrowseAllToolsButton => 'Alle Tools durchsuchen';

  @override
  String get searchItemCryAnalyzerTitle => 'Weinanalyse';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Erkennen Sie, was das Weinen Ihres Babys bedeutet';

  @override
  String get searchItemSleepTrackerTitle => 'Schlaf-Tracker';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Jede Schlafsitzung protokollieren und überwachen';

  @override
  String get searchItemSleepAnalysisTitle => 'Schlafanalyse';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Diagramme und Erkenntnisse aus Ihren Schlafdaten';

  @override
  String get searchItemSleepPredictionTitle => 'Schlafvorhersage';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'KI-gestützte Vorhersage des nächsten Schlaffensters';

  @override
  String get searchItemFeedTrackerTitle => 'Fütterungs-Tracker';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Flaschen, Beikost und Wasser verfolgen';

  @override
  String get searchItemBreastfeedingTitle => 'Stillen';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Stillzeiten erfassen und protokollieren';

  @override
  String get searchItemWaterTrackerTitle => 'Wasser-Tracker';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Tägliche Wasseraufnahme und Hydratation überwachen';

  @override
  String get searchItemVaccinationTitle => 'Impfungen';

  @override
  String get searchItemVaccinationSubtitle => 'Impfplan und Nachverfolgung';

  @override
  String get searchItemDietChartTitle => 'Ernährungsplan';

  @override
  String get searchItemDietChartSubtitle =>
      'Altersgerechte Einführung von Lebensmitteln';

  @override
  String get searchItemMemoriesTitle => 'Erinnerungen';

  @override
  String get searchItemMemoriesSubtitle =>
      'Meilensteine und kostbare Momente festhalten';

  @override
  String get searchItemSoundsTitle => 'Geräusche';

  @override
  String get searchItemSoundsSubtitle =>
      'Weißes Rauschen und Schlaflieder für Ihr Baby';

  @override
  String get searchItemTipsHelpTitle => 'Tipps & Hilfe';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Evidenzbasierte Erziehungstipps nach Alter';

  @override
  String get searchItemMythBustersTitle => 'Mythen-Check';

  @override
  String get searchItemMythBustersSubtitle =>
      'Gängige Mythen über Babypflege entlarven';

  @override
  String get searchItemHelpfulVideosTitle => 'Hilfreiche Videos';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Kuratierte Videos zu Fütterung, Schlaf und mehr';

  @override
  String get searchItemReassuranceTitle => 'Beruhigung';

  @override
  String get searchItemReassuranceSubtitle =>
      'Sanfte Erinnerungen für frischgebackene Eltern';

  @override
  String get searchItemCommunityTitle => 'Community';

  @override
  String get searchItemCommunitySubtitle =>
      'Vernetzen Sie sich mit anderen Eltern';

  @override
  String get searchItemRemindersTitle => 'Erinnerungen';

  @override
  String get searchItemRemindersSubtitle =>
      'Benutzerdefinierte Alarme für Fütterung und Medikamente';

  @override
  String get searchItemHealthRecordsTitle => 'Gesundheitsakten';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Verschlüsselte elektronische Gesundheitsakten für Ihr Baby';

  @override
  String get searchItemMilestonesTitle => 'Meilensteine';

  @override
  String get searchItemMilestonesSubtitle =>
      'Jeden kleinen Schritt feiern (erstes Lächeln, Sitzen, Krabbeln…)';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Kontoeinstellungen anzeigen und aktualisieren';

  @override
  String get searchItemNotificationsTitle => 'Benachrichtigungen';

  @override
  String get searchItemNotificationsSubtitle =>
      'Alle aktuellen App-Benachrichtigungen ansehen';

  @override
  String get ehrCategoryAll => 'Alle';

  @override
  String get ehrCategoryDoctorVisit => 'Arztbesuch';

  @override
  String get ehrCategoryPrescription => 'Rezept';

  @override
  String get ehrCategoryAllergy => 'Allergie';

  @override
  String get ehrCategoryLabResults => 'Laborergebnisse';

  @override
  String get ehrScreenTitle => 'Gesundheitsakten';

  @override
  String get ehrScreenSubtitle =>
      'Gesundheitsinformationen verwalten und sicher zugreifen';

  @override
  String get ehrAddButton => 'Hinzufügen';

  @override
  String get ehrDataProtectedBanner =>
      'Ihre Daten sind geschützt und verschlüsselt';

  @override
  String get ehrPrivacyFooterTitle => 'Ihre Privatsphäre, unsere Priorität';

  @override
  String get ehrPrivacyFooterBody =>
      'Wir verwenden branchenübliche Verschlüsselung, um Ihre Gesundheitsinformationen privat und sicher zu halten.';

  @override
  String get ehrDeleteRecordTitle => 'Eintrag löschen?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" entfernen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get ehrDeleteButton => 'Löschen';

  @override
  String get ehrAttachmentFallback => 'Anhang';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Keine passenden Einträge';

  @override
  String get ehrNoRecordsYetTitle => 'Noch keine Gesundheitsakten';

  @override
  String get ehrTryDifferentFilterBody =>
      'Versuchen Sie es mit einem anderen Kategoriefilter.';

  @override
  String get ehrEmptyStateBody =>
      'Fügen Sie Arztbesuche, Rezepte, Allergien und Laborergebnisse hinzu, damit sie beim nächsten Termin griffbereit sind.';

  @override
  String get ehrAddFirstRecordButton => 'Ersten Eintrag hinzufügen';

  @override
  String get ehrGalleryPermissionError =>
      'Galerie konnte nicht geöffnet werden — prüfen Sie die Fotoberechtigung';

  @override
  String get ehrFileTooLargeError => 'Datei zu groß — max. 5 MB';

  @override
  String get ehrPickDocumentError => 'Dokument konnte nicht ausgewählt werden';

  @override
  String get ehrTitleRequiredError => 'Bitte fügen Sie einen Titel hinzu';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Bitte fügen Sie ein Dokument oder Foto für $category an';
  }

  @override
  String get ehrNewRecordTitle => 'Neue Gesundheitsakte';

  @override
  String get ehrEditRecordTitle => 'Eintrag bearbeiten';

  @override
  String get ehrTitleFieldLabel => 'Titel';

  @override
  String get ehrTitleFieldHint => 'z. B. Kinderärztliche Untersuchung';

  @override
  String get ehrCategoryFieldLabel => 'Kategorie';

  @override
  String get ehrDateFieldLabel => 'Datum';

  @override
  String get ehrDetailsFieldLabel => 'Details';

  @override
  String get ehrDetailsFieldHint => 'Notizen, Dosierung, Arztname usw.';

  @override
  String get ehrAttachmentRequiredLabel => 'Anhang (erforderlich)';

  @override
  String get ehrAttachmentOptionalLabel => 'Anhang (optional)';

  @override
  String get ehrAttachedFileFallback => 'Angehängte Datei';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Dokument';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Nehmen Sie das Weinen auf und erhalten Sie in Sekunden KI-gestützte Erkenntnisse.';

  @override
  String get cryAnalyzerConsentTitle => 'KI-gestützte Weinanalyse';

  @override
  String get cryAnalyzerConsentBody =>
      'Wir nehmen einen kurzen Audioclip auf und senden ihn an unseren sicheren Server, der OpenAI zur Analyse des Weinens verwendet.\n\n• Audio wird im Arbeitsspeicher verarbeitet und niemals gespeichert\n• Nur das Ergebnis (z. B. \"Hungrig\") wird in Ihrem Verlauf gespeichert\n• Sie können Verlaufseinträge jederzeit löschen';

  @override
  String get cryAnalyzerConsentCancelButton => 'Abbrechen';

  @override
  String get cryAnalyzerConsentContinueButton => 'Weiter';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Fütterung protokolliert ✓';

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
      'Bieten Sie eine Mahlzeit an – Brust oder Fläschchen, wie Ihr Baby es gewohnt ist.';

  @override
  String get cryStepsHungry2 =>
      'Achten Sie auf Hungerzeichen wie Suchen mit dem Mund oder Saugen an den Händen.';

  @override
  String get cryStepsHungry3 =>
      'Lassen Sie Ihr Baby während und nach der Mahlzeit aufstoßen.';

  @override
  String get cryStepsSleepy1 =>
      'Dimmen Sie das Licht und halten Sie den Raum ruhig.';

  @override
  String get cryStepsSleepy2 =>
      'Halten Sie Ihr Baby nah bei sich und wiegen Sie es sanft.';

  @override
  String get cryStepsSleepy3 =>
      'Legen Sie Ihr Baby schläfrig, aber noch wach, auf den Rücken.';

  @override
  String get cryStepsPain1 =>
      'Prüfen Sie die Windel und wechseln Sie sie, wenn sie nass oder voll ist.';

  @override
  String get cryStepsPain2 =>
      'Halten Sie Ihr Baby zum Aufstoßen aufrecht oder massieren Sie sanft den Bauch.';

  @override
  String get cryStepsPain3 =>
      'Achten Sie darauf, dass ihm nicht zu warm oder zu kalt ist und die Kleidung nicht eng sitzt.';

  @override
  String get cryStepsAttention1 =>
      'Nehmen Sie Ihr Baby hoch und halten Sie es nah bei sich.';

  @override
  String get cryStepsAttention2 =>
      'Sprechen oder singen Sie leise und schauen Sie ihm liebevoll in die Augen.';

  @override
  String get cryStepsAttention3 =>
      'Ist es trubelig oder laut, gehen Sie in einen ruhigeren Raum.';

  @override
  String get cryStepsUncertain1 =>
      'Halten Sie Ihr Baby nah bei sich und beruhigen Sie es sanft.';

  @override
  String get cryStepsUncertain2 =>
      'Prüfen Sie das Wichtigste: Windel, letzte Mahlzeit und Temperatur.';

  @override
  String get cryStepsUncertain3 =>
      'Klingt das Weinen für Ihr Baby ungewöhnlich, rufen Sie Ihre Kinderärztin oder Ihren Kinderarzt an.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Mikrofonzugriff ist deaktiviert. Aktivieren Sie ihn in den Einstellungen, um das Weinen aufzunehmen.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Mikrofonberechtigung ist erforderlich.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Aufnahme konnte nicht gestartet werden. Bitte versuchen Sie es erneut.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Das war zu kurz. Nehmen Sie mindestens ein paar Sekunden Weinen auf.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Ich konnte kein Weinen hören — gehen Sie näher an Ihr Baby heran und versuchen Sie es erneut.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Bei der Analyse des Weinens ist ein Fehler aufgetreten. Bitte versuchen Sie es erneut.';

  @override
  String get cryAnalyzerGenericError =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analysiere…';

  @override
  String get cryAnalyzerTapToRecord => 'Zum Aufnehmen tippen';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Wir sind hier, um Ihnen zu helfen, Ihr Baby besser zu verstehen.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privat';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Ihre Daten bleiben sicher und geschützt';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Vertrauenswürdig';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Wird von Eltern genutzt und geliebt';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count Analysen heute übrig';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Letzte Analysen';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SICHER';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'BESTE VERMUTUNG $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BABY SCHEINT $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Das Weinen war nicht klar genug für eine sichere Aussage — betrachten Sie dies als Ausgangspunkt und vertrauen Sie Ihrem Instinkt.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Könnte auch sein: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Wenn dieses Weinen anhält oder für Ihr Baby ungewöhnlich wirkt, vertrauen Sie Ihrem Instinkt und kontaktieren Sie Ihren Kinderarzt.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Was ist jetzt zu tun';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Fütterung protokollieren';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Schlaf im Tracker starten';

  @override
  String get cryAnalyzerFeedbackThanks => 'Danke für das Feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'War das richtig?';

  @override
  String get cryAnalyzerListenAgainButton => 'Noch einmal anhören';

  @override
  String get cryAnalyzerDoneButton => 'Fertig';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Dies ist eine Orientierungshilfe, keine medizinische Diagnose. · $count heute übrig';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Dies ist eine Orientierungshilfe, keine medizinische Diagnose.';

  @override
  String get cryAnalyzerTryAgainButton => 'Erneut versuchen';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Einstellungen öffnen';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'gerade eben';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'vor $days T.';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Zuletzt gefüttert:';

  @override
  String get memoriesScreenTitle => 'Erinnerungen';

  @override
  String get memoriesScreenSubtitle => 'Jeden kleinen Moment schätzen ⭐';

  @override
  String get memoriesAddMemoryButton => 'Erinnerung hinzufügen';

  @override
  String get memoriesDeleteConfirmTitle => 'Erinnerung löschen?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" entfernen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get memoriesCancelButton => 'Abbrechen';

  @override
  String get memoriesDeleteButton => 'Löschen';

  @override
  String get memoriesDeletedToast => 'Erinnerung gelöscht';

  @override
  String get memoriesDeleteFailedToast =>
      'Löschen der Erinnerung fehlgeschlagen';

  @override
  String get memoriesSavedToast => 'Erinnerung wunderbar gespeichert!';

  @override
  String get memoriesSaveFailedToast =>
      'Speichern fehlgeschlagen — prüfen Sie Ihre Verbindung und versuchen Sie es erneut';

  @override
  String get memoriesRetryButton => 'Erneut versuchen';

  @override
  String get memoriesNoMemoriesYet =>
      'Noch keine Erinnerungen festgehalten. Tippen Sie unten, um zu beginnen!';

  @override
  String get memoriesGalleryPermissionError =>
      'Galerie konnte nicht geöffnet werden — prüfen Sie die Fotoberechtigung';

  @override
  String get memoriesTakePhoto => 'Foto aufnehmen';

  @override
  String get memoriesChooseFromGallery => 'Aus Galerie auswählen';

  @override
  String get memoriesCameraError =>
      'Die Kamera konnte nicht geöffnet werden. Sie können stattdessen ein Foto aus der Galerie wählen.';

  @override
  String get memoriesTitleRequiredError =>
      'Bitte fügen Sie einen Titel für diese Erinnerung hinzu';

  @override
  String get memoriesAddNewMemoryTitle => 'Neue Erinnerung hinzufügen';

  @override
  String get memoriesTapToAddPhoto => 'Tippen, um ein Foto hinzuzufügen';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Fotos werden sicher mit Ihrem Konto gespeichert und sind nur für Sie sichtbar. Vermeiden Sie Fotos mit sensiblen Informationen.';

  @override
  String get memoriesTitleFieldLabel => 'Titel *';

  @override
  String get memoriesTitleFieldHint => 'z. B. Erstes Lächeln, Erste Schritte…';

  @override
  String get memoriesNoteFieldLabel => 'Notiz (optional)';

  @override
  String get memoriesNoteFieldHint =>
      'Beschreiben Sie diesen besonderen Moment…';

  @override
  String get memoriesSaveMemoryButton => 'Erinnerung speichern';

  @override
  String get memoriesEmptyTitle => 'Fügen Sie Ihre erste Erinnerung hinzu';

  @override
  String get memoriesEmptyBody =>
      'Tippen Sie oben auf die + Taste, um ein\nFoto oder Video hinzuzufügen.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privat & Sicher';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Nur Sie können Ihre Erinnerungen sehen.';

  @override
  String get memoriesFeatureBackupTitle => 'Automatisches Backup';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Ihre Erinnerungen sind bei uns sicher.';

  @override
  String get memoriesFeatureTimelineTitle => 'Momente-Zeitstrahl';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Sehen Sie Ihr Baby Tag für Tag wachsen.';

  @override
  String get memoriesSafeFooterTitle => 'Ihre Erinnerungen sind sicher';

  @override
  String get memoriesSafeFooterBody =>
      'Wir halten Ihre Erinnerungen privat und sicher.';

  @override
  String get userProfileUpdatedSuccess => 'Profil erfolgreich aktualisiert!';

  @override
  String get userProfileEditTitle => 'Profil bearbeiten';

  @override
  String get userProfileTapToChangePhoto => 'Tippen, um das Foto zu ändern';

  @override
  String get userProfileDisplayNameLabel => 'Anzeigename';

  @override
  String get userProfileYourNameHint => 'Ihr Name';

  @override
  String get userProfileEmailLabel => 'E-Mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Änderungen speichern';

  @override
  String get userProfileEmptyNameError => 'Anzeigename darf nicht leer sein';

  @override
  String get userProfileSaveFailedError =>
      'Speichern des Profils fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Richten Sie zuerst die Baby-Details ein';

  @override
  String get profilePhotoUpdated => 'Foto aktualisiert';

  @override
  String get profilePhotoUpdateFailed =>
      'Foto konnte nicht aktualisiert werden';

  @override
  String get profileMetricWeight => 'Gewicht';

  @override
  String get profileMetricHeight => 'Größe';

  @override
  String get profileMetricHeadCircumference => 'Kopfumfang';

  @override
  String get profileWeightHint => 'z. B. 5.2';

  @override
  String get profileHeightHint => 'z. B. 62.0';

  @override
  String get profileHeadHint => 'z. B. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric aktualisieren';
  }

  @override
  String get profileSignOutTitle => 'Abmelden';

  @override
  String get profileSignOutConfirmBody => 'Sind Sie sicher?';

  @override
  String get profileSignOutButton => 'Abmelden';

  @override
  String get profileWeightLabel => 'GEWICHT';

  @override
  String get profileHeightLabel => 'GRÖSSE';

  @override
  String get profileHeadCircLabel => 'KOPFUMFANG';

  @override
  String get profileEditBabyDetails => 'Baby-Details bearbeiten';

  @override
  String get profileEditBabyDetailsSubtitle => 'Name, Geburtstag, Maße';

  @override
  String get profileNotifications => 'Benachrichtigungen';

  @override
  String get profileNotificationsSubtitle => 'Alarme & Töne';

  @override
  String get profileLanguage => 'Sprache';

  @override
  String get profileLanguageSubtitle => 'Deutsch (DE)';

  @override
  String get profileSettings => 'Einstellungen';

  @override
  String get profileSettingsSubtitle => 'Allgemeine Einstellungen';

  @override
  String get addReminderScreenTitle => 'Erinnerung hinzufügen';

  @override
  String get addReminderScreenSubtitle => 'Was möchten Sie hinzufügen?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medikamente';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Medikamenten-Erinnerungen einstellen';

  @override
  String get addReminderCategoryFeedTitle => 'Füttern';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Fütterungs-Erinnerungen einstellen';

  @override
  String get addReminderCategorySleepTitle => 'Schlaf';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Schlafenszeit-Erinnerungen einstellen';

  @override
  String get addReminderCategoryDoctorTitle => 'Arzttermin';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Erinnerungen für Arztbesuche einstellen';

  @override
  String get addReminderCategoryCustomTitle => 'Benutzerdefiniert';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Eine eigene Erinnerung erstellen';

  @override
  String get addReminderCategoryCustomDialogTitle =>
      'Benutzerdefinierte Erinnerung';

  @override
  String get addReminderDialogTitle => 'Erinnerung hinzufügen';

  @override
  String get addReminderScheduleTitleLabel => 'Titel der Erinnerung';

  @override
  String get addReminderTitleRequiredError => 'Titel ist erforderlich';

  @override
  String get addReminderDateLabel => 'Datum';

  @override
  String get addReminderTimeLabel => 'Uhrzeit';

  @override
  String get addReminderCustomNoteLabel => 'Eigene Notiz (Optional)';

  @override
  String get addReminderCustomNoteHint => 'Medikament nach dem Essen geben';

  @override
  String get addReminderRepeatLabel => 'Wiederholen';

  @override
  String get addReminderRepeatScheduleLabel => 'Wiederholungsplan';

  @override
  String get addReminderRepeatTypeLabel => 'Wiederholungsart';

  @override
  String get addReminderRepeatNever => 'Nie';

  @override
  String get addReminderRepeatDaily => 'Täglich';

  @override
  String get addReminderRepeatWeekly => 'Wöchentlich';

  @override
  String get addReminderRepeatMonthly => 'Monatlich';

  @override
  String get addReminderSaveButton => 'Erinnerung speichern';

  @override
  String get addReminderPastTimeError =>
      'Diese Zeit ist bereits vergangen — wählen Sie eine zukünftige Zeit';

  @override
  String get addReminderSavedMessage => 'Erinnerung gespeichert';

  @override
  String get addReminderSaveFailedError =>
      'Erinnerung konnte nicht gespeichert werden — prüfen Sie Ihre Verbindung.';

  @override
  String get settingsScreenTitle => 'Einstellungen';

  @override
  String get settingsAppBarSubtitle =>
      'Layouts, Einstellungen & Konten konfigurieren.';

  @override
  String get settingsSectionAppearance => 'Erscheinungsbild';

  @override
  String get settingsDarkModeLabel => 'Dunkelmodus';

  @override
  String get settingsDarkModeSubtitle =>
      'Augenschonung bei schlechten Lichtverhältnissen.';

  @override
  String get settingsDarkModeOnToast => 'Dunkelmodus an';

  @override
  String get settingsDarkModeOffToast => 'Dunkelmodus aus';

  @override
  String get settingsSectionLanguageRegion => 'Sprache & Region';

  @override
  String get settingsAppLanguageLabel => 'App-Sprache';

  @override
  String get settingsAppLanguageSubtitle =>
      'Lokalisierung und regionale Formate ändern.';

  @override
  String get settingsSectionPreferences => 'Einstellungen';

  @override
  String get settingsNotificationsLabel => 'Benachrichtigungen';

  @override
  String get settingsNotificationsSubtitle =>
      'Meilensteine und Konfigurations-Updates erhalten.';

  @override
  String get settingsMetricUnitsLabel => 'Metrische Einheiten';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Tracking-Details in (kg / cm) anzeigen.';

  @override
  String get settingsSectionAboutApp => 'Über die App';

  @override
  String get settingsAppVersionLabel => 'App-Version';

  @override
  String get settingsAppVersionSubtitle => 'Aktuelle Build-Metadaten-Version.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Datenschutzrichtlinie';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Wie wir mit den Daten Ihres Babys umgehen.';

  @override
  String get settingsTermsOfUseLabel => 'Nutzungsbedingungen';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Vereinbarung zur akzeptablen Nutzung.';

  @override
  String get settingsSectionDangerZone => 'Gefahrenzone';

  @override
  String get settingsLogoutLabel => 'Abmelden';

  @override
  String get settingsLogoutSubtitle => 'Von diesem Gerät abmelden';

  @override
  String get settingsDeleteAccountLabel => 'Konto löschen';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Kontodetails und zugehörige Protokolle dauerhaft entfernen.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url konnte nicht geöffnet werden';
  }

  @override
  String get settingsLogoutDialogTitle => 'Abmelden';

  @override
  String get settingsLogoutDialogBody =>
      'Sind Sie sicher, dass Sie sich abmelden möchten?';

  @override
  String get settingsLogoutButton => 'Abmelden';

  @override
  String get settingsCancelButton => 'Abbrechen';

  @override
  String get settingsDeleteAccountDialogTitle => 'Konto löschen';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Dies löscht dauerhaft Ihr Konto und alle Ihre Daten. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get settingsDeleteButton => 'Löschen';

  @override
  String get settingsDeleteAccountFailedError =>
      'Konto konnte nicht gelöscht werden. Prüfen Sie Ihre Verbindung.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Passwort bestätigen';

  @override
  String get settingsWrongPasswordError =>
      'Das Passwort war falsch. Bitte versuchen Sie es erneut.';

  @override
  String get settingsConfirmPasswordBody =>
      'Geben Sie Ihr Kontopasswort ein, um Ihr Konto dauerhaft zu löschen.';

  @override
  String get settingsPasswordFieldHint => 'Passwort';

  @override
  String get settingsOptionsLabel => 'Optionen';

  @override
  String get logsScreenTitle => 'Protokolle';

  @override
  String get logsScreenSubtitle => 'Alle täglichen Protokolle Ihres Babys';

  @override
  String get logsCalendarTab => 'Kalender';

  @override
  String get logsWeeklyTab => 'Wöchentlich';

  @override
  String get logsSummaryFeeding => 'Fütterung';

  @override
  String get logsSummaryMore => 'Mehr';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/Tag';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hours Std. $minutes Min./Tag';
  }

  @override
  String get logsDailyLogsHeading => 'Tägliche Protokolle';

  @override
  String get logsSevenDaysLabel => '7 Tage';

  @override
  String get logsTodayBadge => 'Heute';

  @override
  String get logsAmLabel => 'Vorm.';

  @override
  String get logsPmLabel => 'Nachm.';

  @override
  String get logsKindDiaperChange => 'Windelwechsel';

  @override
  String get logsKindFeedingBottle => 'Fütterung (Flasche)';

  @override
  String get logsKindSolidFood => 'Beikost';

  @override
  String get logsKindBreastfeedingLeft => 'Stillen (L)';

  @override
  String get logsKindBreastfeedingRight => 'Stillen (R)';

  @override
  String get logsEditFailedError =>
      'Eintrag konnte nicht aktualisiert werden. Bitte erneut versuchen.';

  @override
  String get logsEditSavedMessage => 'Zeit aktualisiert';

  @override
  String get logsDeleteConfirmTitle => 'Diesen Eintrag löschen?';

  @override
  String get logsDeleteConfirmBody =>
      'Dieser Eintrag wird dauerhaft entfernt und kann nicht wiederhergestellt werden.';

  @override
  String get logsDeleteConfirmAction => 'Löschen';

  @override
  String get logsDeleteFailedError =>
      'Eintrag konnte nicht gelöscht werden. Bitte erneut versuchen.';

  @override
  String get logsKindGrowth => 'Wachstum';

  @override
  String get logsKindGeneric => 'Protokoll';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get logsAddNewLogButton => 'Neues Protokoll hinzufügen';

  @override
  String get logsEmptyStateForDay => 'Noch keine Protokolle für diesen Tag';

  @override
  String get sleepTrackerTitle => 'Schlaf-Tracker';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Jedes Schlaffenster\ndes Babys protokollieren.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Gestartet um $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Speichere...';

  @override
  String get sleepTrackerStopTracking => 'Tracking stoppen';

  @override
  String get sleepTrackerStartLogging => 'Schlaf-Tracking starten';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Schlaf protokolliert: $minutes Min.';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Schlaf konnte nicht gespeichert werden — prüfen Sie Ihre Verbindung.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Gesamter Schlaf heute';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Protokolle';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Heutiger Schlafverlauf';

  @override
  String get sleepTrackerNoEntriesToday => 'Heute keine Schlafeinträge';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Fehler beim Laden der Daten-Pipeline';

  @override
  String get sleepAnalysisTitle => 'Schlafanalyse';

  @override
  String get sleepAnalysisSubtitle =>
      'Verfolgen Sie die Schlafmuster Ihres Babys';

  @override
  String get sleepAnalysisEmptyTitle => 'Noch keine Schlafdaten';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Protokollieren Sie ein Nickerchen, um Muster zu sehen';

  @override
  String get sleepAnalysisPerDayTitle => 'Schlaf pro Tag';

  @override
  String get sleepAnalysisLast7Days => 'Letzte 7 Tage';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Tägliche Aufschlüsselung';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Verfolgen Sie Ihre Schlafmuster';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Durchs./Tag';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Gesamt Nickerchen';

  @override
  String get sleepAnalysisLongestLabel => 'Längster';

  @override
  String get sleepAnalysisTodayLabel => 'Heute';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nickerchen',
      one: '1 Nickerchen',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Keine Erinnerungen synchronisiert';

  @override
  String get remindersSyncErrorBody =>
      'Sie können trotzdem Erinnerungen hinzufügen — tippen Sie auf +, um eine zu erstellen.';

  @override
  String get remindersRetryButton => 'Erneut versuchen';

  @override
  String get remindersAddReminderButton => 'Erinnerung hinzufügen';

  @override
  String get remindersNextReminderLabel => 'Nächste Erinnerung';

  @override
  String get remindersCouldNotMarkDone =>
      'Konnte nicht als erledigt markiert werden';

  @override
  String get remindersDoneButton => 'Fertig';

  @override
  String get remindersTodaySectionTitle => 'Heute';

  @override
  String get remindersEmptyStateTitle => 'Noch keine Erinnerungen';

  @override
  String get remindersEmptyStateBody =>
      'Fügen Sie Fütterungen, Schlaf, Medikamente & Arztbesuche hinzu';

  @override
  String get remindersAddFirstReminderButton => 'Erste Erinnerung hinzufügen';

  @override
  String get remindersCouldNotUpdate =>
      'Erinnerung konnte nicht aktualisiert werden';

  @override
  String get remindersUpcomingScheduleHeading => 'Bevorstehender Zeitplan';

  @override
  String get remindersCompletedTasksHeading => 'Erledigte Aufgaben';

  @override
  String get remindersDeleteDialogTitle => 'Erinnerung löschen?';

  @override
  String get remindersDeleteButton => 'Löschen';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Heute • $time';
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
  String get dietChartAppBarTitle => 'Ernährungsplan';

  @override
  String get dietChartAppBarSubtitle => 'Gesunde Mahlzeiten für jede Phase';

  @override
  String get dietChartStage0To4Label => '0–4 Monate';

  @override
  String get dietChartStage0To4Title => 'Nur Milch';

  @override
  String get dietChartStage0To4Feed1 => 'Muttermilch nach Bedarf';

  @override
  String get dietChartStage0To4Feed2 => 'Pre-Nahrung nach Bedarf';

  @override
  String get dietChartStage0To4Feed3 => '8 bis 12 Fütterungen in 24 Stunden';

  @override
  String get dietChartStage0To4Tip =>
      'Neugeborene haben winzige Mägen. Häufiges Füttern hilft ihnen beim Wachsen.';

  @override
  String get dietChartStage4To6Label => '4–6 Monate';

  @override
  String get dietChartStage4To6Title => 'Auf Beikostreife achten';

  @override
  String get dietChartStage4To6Feed1 =>
      'Muttermilch oder Pre-Nahrung bleibt Hauptnahrung';

  @override
  String get dietChartStage4To6Feed2 =>
      'Sie können mit der Einführung von Einzelzutaten beginnen';

  @override
  String get dietChartStage4To6Feed3 =>
      'Kleine Mengen, 1 bis 2 Mal täglich anbieten';

  @override
  String get dietChartStage4To6AvoidCereals => 'Getreide vor der Beikostreife';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Kuhmilch';

  @override
  String get dietChartStage4To6Tip =>
      'Achten Sie auf Anzeichen: gute Kopfkontrolle, Sitzen mit Unterstützung, Interesse am Essen.';

  @override
  String get dietChartStage6To8Label => '6–8 Monate';

  @override
  String get dietChartStage6To8Title => 'Erste feste Nahrung';

  @override
  String get dietChartStage6To8Feed1 => 'Zerdrücktes Obst und Gemüse';

  @override
  String get dietChartStage6To8Feed2 =>
      'Eisenreiche Lebensmittel wie Linsen oder Getreide';

  @override
  String get dietChartStage6To8Feed3 =>
      'Weiterhin Muttermilch oder Pre-Nahrung';

  @override
  String get dietChartStage6To8Tip =>
      'Führen Sie ein Lebensmittel nach dem anderen ein und warten Sie 3 Tage.';

  @override
  String get dietChartStage8To12Label => '8–12 Monate';

  @override
  String get dietChartStage8To12Title => 'Fingerfood';

  @override
  String get dietChartStage8To12Feed1 => 'Weiches Fingerfood';

  @override
  String get dietChartStage8To12Feed2 => 'Eier, Joghurt, Paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Familienkost ohne Gewürze';

  @override
  String get dietChartStage8To12Tip =>
      'Fördern Sie das selbstständige Essen zur Verbesserung der motorischen Fähigkeiten.';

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
  String get dietChartAvoidWater => 'Wasser';

  @override
  String get dietChartAvoidJuice => 'Saft';

  @override
  String get dietChartAvoidSolids => 'Feste Nahrung';

  @override
  String get dietChartAvoidHoney => 'Honig';

  @override
  String get dietChartAvoidSalt => 'Salz';

  @override
  String get dietChartAvoidSugar => 'Zucker';

  @override
  String get dietChartAvoidWholeNuts => 'Ganze Nüsse';

  @override
  String get dietChartAvoidPopcorn => 'Popcorn';

  @override
  String get dietChartAvoidWholeGrapes => 'Ganze Trauben';

  @override
  String get dietChartAvoidHardFoods => 'Harte Lebensmittel';

  @override
  String get dietChartMealPlannerTitle => 'Mahlzeitenplaner';

  @override
  String get dietChartMealPlannerSubtitle => 'Mahlzeiten & Fütterung planen';

  @override
  String get dietChartToggleDaily => 'Täglich';

  @override
  String get dietChartToggleWeekly => 'Wöchentlich';

  @override
  String get dietChartColumnTime => 'Zeit';

  @override
  String get dietChartColumnMeal => 'Mahlzeit';

  @override
  String get dietChartColumnFood => 'Essen';

  @override
  String get dietChartColumnQuantity => 'Menge';

  @override
  String get dietChartColumnAction => 'Aktion';

  @override
  String get dietChartAddMealButton => 'Mahlzeit hinzufügen';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Frühstück';

  @override
  String get dietChartMealSnack => 'Snack';

  @override
  String get dietChartMealLunch => 'Mittagessen';

  @override
  String get dietChartMealDinner => 'Abendessen';

  @override
  String get dietChartFoodBananaPuree => 'Bananenbrei';

  @override
  String get dietChartFoodApplePuree => 'Apfelbrei';

  @override
  String get dietChartFoodRiceCereal => 'Reisbrei';

  @override
  String get dietChartFoodPearPuree => 'Birnenbrei';

  @override
  String get dietChartFoodMashedVegetables => 'Gemüsebrei';

  @override
  String get dietChartQty2Tbsp => '2 EL';

  @override
  String get dietChartQty3Tbsp => '3 EL';

  @override
  String get dietChartAddMealTitle => 'Mahlzeit hinzufügen';

  @override
  String get dietChartEditMealTitle => 'Mahlzeit bearbeiten';

  @override
  String get dietChartTimeFieldLabel => 'Zeit (z. B. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Mahlzeit (z. B. Snack)';

  @override
  String get dietChartFoodFieldLabel => 'Essen';

  @override
  String get dietChartQuantityFieldLabel => 'Menge';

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
      'Das farbige Band zeigt die 15. bis 85. Perzentile der WHO-Wachstumsstandards für Kinder (2006) — die meisten Babys liegen darin. Dies ist ein Hilfsmittel zur Beobachtung, keine Diagnose — Ihre Kinderärztin oder Ihr Kinderarzt ist die beste Anlaufstelle für das Wachstum Ihres Babys.';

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
  String get dietChartDefaultMealName => 'Mahlzeit';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal entfernt — $food';
  }

  @override
  String get dietChartUndoButton => 'Rückgängig';

  @override
  String get dietChartNowBadge => 'JETZT';

  @override
  String get dietChartWhatToFeedLabel => 'Was füttern';

  @override
  String get dietChartAvoidLabel => 'Vermeiden';

  @override
  String get dietChartUniqueBabyTitle => 'Jedes Baby ist einzigartig';

  @override
  String get dietChartUniqueBabyBody =>
      'Folgen Sie den Signalen Ihres Babys und konsultieren Sie Ihren Kinderarzt.';

  @override
  String get soundsAppBarTitle => 'Geräusche & Schlaflieder';

  @override
  String get soundsAppBarSubtitle => 'Beruhigen Sie Ihr Baby. Sanft.';

  @override
  String get soundsTabAllSounds => 'Alle Geräusche';

  @override
  String get soundsTabFavorites => 'Favoriten';

  @override
  String get soundsNoFavoritesYet => 'Noch keine Favoriten hinzugefügt.';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name konnte nicht abgespielt werden';
  }

  @override
  String get soundsAmbientAudioLabel => 'Umgebungsgeräusche';

  @override
  String get soundsSleepTimerLabel => 'Schlaf-Timer';

  @override
  String get soundsSleepChipOff => 'Aus';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get soundsStopButton => 'Stopp';

  @override
  String get soundNameAbcdSong => 'ABC-Lied';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms Wiegenlied';

  @override
  String get soundNameCalmingRain => 'Beruhigender Regen';

  @override
  String get soundNameHeadShoulders => 'Kopf, Schulter, Knie und Fuß';

  @override
  String get soundNameHeartbeat => 'Herzschlag';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Summen';

  @override
  String get soundNameHushLittleBaby => 'Schlaf, Kindlein, schlaf';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy and You Know It';

  @override
  String get soundNameIncyWincySpider => 'Die kleine Spinne';

  @override
  String get soundNameLowPinkNoise => 'Tiefes rosa Rauschen';

  @override
  String get soundNameLullaby => 'Wiegenlied';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Backe, backe Kuchen';

  @override
  String get soundNamePeaceRelaxRain => 'Friedlicher Regen';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Sanftes braunes Rauschen';

  @override
  String get soundNameSoftLullabySpanish => 'Sanftes Wiegenlied (Spanisch)';

  @override
  String get soundNameSoothingOceanWaves => 'Beruhigende Meereswellen';

  @override
  String get soundNameTheForestIsDreaming => 'Der Wald träumt';

  @override
  String get soundNameTwinkleTwinkle => 'Twinkle Twinkle Little Star';

  @override
  String get soundNameWheelsOnTheBus => 'Die Räder vom Bus';

  @override
  String get soundNameWhiteNoise => 'Weißes Rauschen';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Zu kurz zum Protokollieren — Schlaf verworfen';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Schlaf protokolliert · $minutes Min.';
  }

  @override
  String get sleepPredictionPm => 'Nachm.';

  @override
  String get sleepPredictionAm => 'Vorm.';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'gestartet um $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'Fenster vorbei — jetzt Schlaf anbieten';

  @override
  String get sleepPredictionSleepingNowLabel => 'SCHLÄFT JETZT';

  @override
  String get sleepPredictionBedtimeLabel => 'SCHLAFEN';

  @override
  String get sleepPredictionNextNapLabel => 'NÄCHSTES NICKERCHEN';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'in $minutes Min.';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Bestes Fenster: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Schlafplan';

  @override
  String get sleepPredictionLearningEllipsis => 'Lerne…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence Sicherheit';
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
      'Orientierungshilfe, keine medizinische Beratung. Jedes Baby ist anders — achten Sie auf die Signale Ihres Babys und sprechen Sie bei Schlafproblemen mit Ihrer Kinderärztin oder Ihrem Kinderarzt.';

  @override
  String get sleepConfidenceHighBadge => 'Hohe Sicherheit';

  @override
  String get sleepConfidenceMediumBadge => 'Mittlere Sicherheit';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Nächstes Schlaffenster: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Zeit fürs Bett: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Schlaffenster bald 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Zeit fürs Bett bald 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Das Schlaffenster Ihres Babys beginnt gegen $time — langsam zur Ruhe kommen.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Schläft $minutes Min. 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window Min. Wachphase (personalisiert)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window Min. Wachphase';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Letztes Aufwachen';

  @override
  String get sleepPredictionCompletedLabel => 'Abgeschlossen';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Schlafenszeit';

  @override
  String get sleepPredictionNextNapTileTitle => 'Nächstes Nickerchen';

  @override
  String get sleepPredictionNowLabel => 'Jetzt';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'In $minutes Min.';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Folgendes Nickerchen';

  @override
  String get sleepPredictionEstimatedLabel => 'Geschätzt';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basiert auf Altersnormen — protokollieren Sie Nickerchen für 3–5 Tage, damit sich die Vorhersage personalisiert.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Betrachten Sie dies wie eine Wettervorhersage — achten Sie auch auf Müdigkeitsanzeichen: Augenreiben, Gähnen, Wegdriften.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Wachzeit';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Schläft — Wach-Timer pausiert';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed Min. von $window Min.';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Baby schläft — tippen Sie unten auf Stopp, wenn es aufwacht';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Protokollieren Sie einen Schlaf, um die Wachzeit zu verfolgen';

  @override
  String get sleepPredictionStatusOvertired =>
      'Fenster vorbei — Baby könnte übermüdet sein';

  @override
  String get sleepPredictionStatusSleepySoon => 'Baby könnte bald müde werden';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Baby sollte angenehm wach sein';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Heutiger Zeitstrahl';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Heute noch kein Schlaf protokolliert — starten Sie ein Nickerchen, um Ihren Zeitstrahl aufzubauen.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Nickerchen $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Wach';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Nächstes Nickerchen (vorhergesagt)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Achten Sie auf Gähnen, Augenreiben und Quengeln — das wahre Signal ist das Baby, nicht die Uhr.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Protokollieren Sie mehr Nickerchen, um die Genauigkeit zu verbessern';

  @override
  String get sleepPredictionLogASleepButton => 'Schlaf protokollieren';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Schläft $minutes Min. — zum Stoppen & Protokollieren tippen';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Schlaf jetzt starten';

  @override
  String get sleepPredictionSomethingWentWrong => 'Etwas ist schiefgelaufen';

  @override
  String get bfScreenTitle => 'Stillen';

  @override
  String get bfSessionInProgress => 'Sitzung läuft...';

  @override
  String get bfTrackNursingSessions => 'Stillzeiten verfolgen.';

  @override
  String get bfLogAndStopButton => 'Protokollieren & Stoppen';

  @override
  String get bfStartSessionButton => 'Sitzung starten';

  @override
  String get bfSelectSideLabel => 'Seite auswählen';

  @override
  String get bfSideLeft => 'Links';

  @override
  String get bfSideRight => 'Rechts';

  @override
  String get bfSideBoth => 'Beide';

  @override
  String get bfAddNotesHint => 'Notizen hinzufügen...';

  @override
  String get bfTodaysSessionsHeading => 'Heutige Sitzungen';

  @override
  String bfSideLabel(String side) {
    return '$side Seite';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get bfErrorLoading => 'Fehler beim Laden';

  @override
  String get bfSaveError =>
      'Speichern fehlgeschlagen — prüfen Sie Ihre Verbindung.';

  @override
  String get mythBustersTitle => 'Mythen-Check';

  @override
  String get mythBustersSubtitle =>
      'Tippen Sie auf einen Mythos, um die Wahrheit zu erfahren.';

  @override
  String get mythBustersMythBadge => 'MYTHOS';

  @override
  String get mythBustersFactBadge => 'FAKT';

  @override
  String get mythCategoryFeeding => 'Füttern';

  @override
  String get mythCategoryCrying => 'Weinen';

  @override
  String get mythCategorySleep => 'Schlaf';

  @override
  String get mythCategoryHealth => 'Gesundheit';

  @override
  String get mythCategoryDevelopment => 'Entwicklung';

  @override
  String get mythBuster1Myth =>
      'Babys sollten Honig bekommen, um Koliken zu lindern oder für den Geschmack.';

  @override
  String get mythBuster1Fact =>
      'Honig darf NIEMALS Babys unter 12 Monaten gegeben werden. Er kann Clostridium botulinum-Sporen enthalten, die Säuglingsbotulismus verursachen — eine lebensbedrohliche Krankheit. Der Darm eines Babys kann Sporen nicht wie der eines Erwachsenen abwehren.';

  @override
  String get mythBuster2Myth =>
      'Wasser hilft, das Baby hydriert zu halten, besonders bei heißem Wetter.';

  @override
  String get mythBuster2Fact =>
      'Babys unter 6 Monaten erhalten alle benötigte Flüssigkeit durch Muttermilch oder Pre-Nahrung, die zu 87–88% aus Wasser besteht. Zusätzliches Wasser verdünnt das Natrium im Blut (Hyponatriämie) und kann Krampfanfälle verursachen. Es reduziert zudem die Milchaufnahme.';

  @override
  String get mythBuster3Myth =>
      'Flaschenkinder schlafen länger und besser als gestillte Babys.';

  @override
  String get mythBuster3Fact =>
      'Studien zeigen, dass Flaschenkinder anfangs etwas längere Schlafphasen haben können, dies führt jedoch nicht zu besseren Schlafergebnissen. Gestillte Babys wachen häufiger auf, da Muttermilch schneller verdaut wird — das ist biologisch normal und schützend.';

  @override
  String get mythBuster4Myth =>
      'Das Baby schreien lassen lehrt Unabhängigkeit.';

  @override
  String get mythBuster4Fact =>
      'Neugeborene sind neurologisch unfähig, sich vor 4–6 Monaten selbst zu beruhigen. Schnelles Reagieren auf Weinen baut eine sichere Bindung auf. Forschung zeigt, dass reaktionsschnelle Erziehung KEINE abhängigen Kinder produziert.';

  @override
  String get mythBuster5Myth => 'Wenn das Baby weint, muss es hungrig sein.';

  @override
  String get mythBuster5Fact =>
      'Hunger ist nur ein Grund für Weinen. Andere sind Übermüdung, Überreizung, Blähungen, Temperaturunbehagen, eine nasse Windel, Kontaktbedürfnis oder Schmerzen. Nutzen Sie eine Checkliste, bevor Sie jedes Mal füttern.';

  @override
  String get mythBuster6Myth => 'Babys sollten mit 3 Monaten durchschlafen.';

  @override
  String get mythBuster6Fact =>
      'Nächtliches Aufwachen ist im ersten Jahr und darüber hinaus biologisch normal. Häufiges Aufwachen unterstützt das Stillen, ermöglicht Eltern, nach dem Baby zu sehen, und kann sogar vor SIDS schützen. \"Durchschlafen\" ist kulturell definiert, kein Meilenstein.';

  @override
  String get mythBuster7Myth =>
      'Ein warmes Bad vor dem Schlafengehen macht das Baby immer schläfrig.';

  @override
  String get mythBuster7Fact =>
      'Baden löst einen Anstieg und dann einen schnellen Abfall der Körpertemperatur aus, was bei manchen Babys den Schlaf fördert, andere aber stimulieren kann. Beobachten Sie Ihr Baby — wenn Bäder es energetisieren, verlegen Sie das Baden auf den Morgen.';

  @override
  String get mythBuster8Myth => 'Zahnen verursacht hohes Fieber und Durchfall.';

  @override
  String get mythBuster8Fact =>
      'Zahnen kann leichtes Sabbern, Zahnfleischschmerzen und einen leichten Temperaturanstieg (unter 38°C) verursachen. Fieber über 38°C und Durchfall werden nicht durch Zahnen verursacht — sie deuten auf Infektionen hin und erfordern eine medizinische Abklärung.';

  @override
  String get mythBuster9Myth =>
      'Kajal in oder um die Augen eines Babys ist traditionell und sicher.';

  @override
  String get mythBuster9Fact =>
      'Kommerzieller Kajal enthält Blei, das direkt durch die Augenschleimhaut und Haut aufgenommen wird. Bleiexposition verursacht irreversible neurologische Schäden und Entwicklungsverzögerungen. Keine Bleimenge ist sicher für ein Kind.';

  @override
  String get mythBuster10Myth =>
      'Lauflernhilfen helfen Babys, schneller laufen zu lernen.';

  @override
  String get mythBuster10Fact =>
      'Mehrere Studien zeigen, dass Lauflernhilfen das Laufen um bis zu 3–4 Wochen VERZÖGERN. Sie erlauben Babys, sich zu bewegen, ohne die Rumpf- und Beinmuskulatur zu entwickeln. Sie sind zudem die Hauptursache für Treppenstürze.';

  @override
  String get mythBuster11Myth =>
      'Zweisprachigkeit verwirrt Babys und verzögert das Sprechen.';

  @override
  String get mythBuster11Fact =>
      'Forschung zeigt konsistent, dass zweisprachige Erziehung keine Sprachverzögerung verursacht. Zweisprachige Babys mischen Sprachen kurzzeitig (Code-Switching), was ein Zeichen von Kompetenz ist, nicht von Verwirrung.';

  @override
  String get mythBuster12Myth =>
      'Massieren mit Öl streckt die Gliedmaßen und macht sie stärker.';

  @override
  String get mythBuster12Fact =>
      'Sanfte Babymassage mit Kokos- oder Sesamöl ist vorteilhaft für die Bindung und Hautfeuchtigkeit. Jedoch kann gewaltsames Strecken oder Biegen der Gliedmaßen Frakturen, Gelenkverletzungen und Schmerzen verursachen. Massage sollte immer sanft sein.';

  @override
  String get mythBuster13Myth =>
      'Kolostrum (die erste dicke gelbe Milch) ist schmutzig und sollte verworfen werden.';

  @override
  String get mythBuster13Fact =>
      'Kolostrum ist die wertvollste Nahrung im Leben eines Babys — oft \"flüssiges Gold\" genannt. Es ist vollgepackt mit Antikörpern, Proteinen und weißen Blutkörperchen, die den Darm des Neugeborenen schützen. Verwerfen beraubt das Baby seiner ersten Impfung.';

  @override
  String get mythBuster14Myth =>
      'Zuckerwasser, Honigwasser oder Janam Ghutti für Neugeborene ist eine gesunde Tradition.';

  @override
  String get mythBuster14Fact =>
      'Pre-Laktal-Fütterungen (alles vor der Muttermilch) erhöhen das Infektionsrisiko und stören das Stillen. WHO und IAP empfehlen in den ersten 6 Monaten ausschließlich Muttermilch (oder Pre-Nahrung). Honig birgt zudem ein Botulismusrisiko unter 12 Monaten.';

  @override
  String get mythBuster15Myth =>
      'Frühe Beikost hilft dem Baby, durchzuschlafen.';

  @override
  String get mythBuster15Fact =>
      'Kontrollierte Studien zeigen, dass Getreide oder Beikost vor 6 Monaten den Nachtschlaf NICHT verbessert — nächtliches Aufwachen wird durch Entwicklung gesteuert, nicht nur durch Hunger. Frühe Beikost erhöht das Risiko für Bauchschmerzen und Allergien.';

  @override
  String get mythBuster16Myth =>
      'Kopf rasieren lässt Haare dicker und stärker wachsen.';

  @override
  String get mythBuster16Fact =>
      'Haardicke wird durch Genetik und Follikel unter der Haut bestimmt — Rasieren kann das nicht ändern. Neugeborenenhaar fällt natürlich aus und wird im ersten Jahr ersetzt. Es gibt keinen medizinischen Grund für das Rasieren.';

  @override
  String get mythBuster17Myth =>
      'Ein Baby mit Fieber sollte warm eingepackt werden, um es \"auszuschwitzen\".';

  @override
  String get mythBuster17Fact =>
      'Ein fieberndes Baby einzupacken staut Hitze und treibt die Temperatur höher — gefährlich bei Säuglingen. Kleiden Sie ein fieberndes Baby leicht, halten Sie den Raum angenehm und bieten Sie zusätzliche Flüssigkeit an. Fieber ≥38°C unter 3 Monaten erfordert sofort einen Arzt.';

  @override
  String get mythBuster18Myth =>
      'Babypuder hält das Baby trocken und verhindert Ausschlag.';

  @override
  String get mythBuster18Fact =>
      'Eingeatmete Puderpartikel können die Lungen von Säuglingen ernsthaft schädigen, und Puder verhindert Windelausschlag kaum. Pädiatrische Leitlinien raten von losem Puder ab. Nutzen Sie stattdessen häufiges Wechseln und Zinkoxid-Barrierecreme.';

  @override
  String get mythBuster19Myth => 'Das Baby zu viel zu halten, verwöhnt es.';

  @override
  String get mythBuster19Fact =>
      'Sie können ein Baby nicht mit Kontakt verwöhnen. Reaktionsschnelles Halten in den ersten Monaten senkt Stresshormone, unterstützt die Gehirnentwicklung und baut eine sichere Bindung auf. Babys, die gehalten werden, werden tatsächlich UNABHÄNGIGERE Kleinkinder.';

  @override
  String get mythBuster20Myth =>
      'Stehen oder Wippen auf dem Schoß verursacht O-Beine.';

  @override
  String get mythBuster20Fact =>
      'Leichte O-Beine sind bei allen Babys normal und begradigen sich bis zum Alter von 2–3 Jahren natürlich. Unterstütztes Stehen und Wippen verbiegt keine Knochen — es stärkt die Beinmuskulatur und ist ein gesunder Teil der motorischen Entwicklung.';

  @override
  String get historyScreenTitle => 'Verlauf';

  @override
  String get historyScreenSubtitle => 'Alle Ihre protokollierten Aktivitäten';

  @override
  String get historyDateToday => 'Heute';

  @override
  String get historyDateYesterday => 'Gestern';

  @override
  String get historyNoEntriesYet => 'Noch keine Einträge';

  @override
  String get historyStartTrackingPrompt =>
      'Starten Sie das Tracking, um hier Aktivitäten zu sehen';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Verlauf konnte nicht geladen werden';

  @override
  String get historyRetryButton => 'Erneut versuchen';

  @override
  String get historyTypeFeed => 'Füttern';

  @override
  String get historyTypeBreastfeed => 'Stillen';

  @override
  String get historyTypeBreastLeft => 'Brust (L)';

  @override
  String get historyTypeBreastRight => 'Brust (R)';

  @override
  String get historyTypeBottle => 'Flasche';

  @override
  String get historyTypeSolidFood => 'Beikost';

  @override
  String get historyTypePump => 'Abpumpen';

  @override
  String get historyTypeDiaper => 'Windel';

  @override
  String get historyTypeSleep => 'Schlaf';

  @override
  String get historyTypeWater => 'Wasser';

  @override
  String get historyTypeTemperature => 'Temperatur';

  @override
  String get historyTypeGrowth => 'Wachstum';

  @override
  String get historyTypeActivity => 'Aktivität';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml Flasche';
  }

  @override
  String get historyDefaultSolidFood => 'Beikost';

  @override
  String get historyLeftSide => 'Linke Seite';

  @override
  String get historyRightSide => 'Rechte Seite';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml abgepumpt';
  }

  @override
  String get historyPumped => 'Abgepumpt';

  @override
  String historySideLabel(String side) {
    return 'Seite $side';
  }

  @override
  String get historySleepSession => 'Schlafsitzung';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutes Min.';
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
    return '$celsius°C — Fieber';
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
  String get helpTipsAppBarTitle => 'Hilfe & Tipps';

  @override
  String get helpTipsAppBarSubtitle =>
      'Sanfte Orientierung für die\nersten 12 Monate.';

  @override
  String get helpTipsSearchHint => 'Tipps suchen...';

  @override
  String get helpTipsCategoryAll => 'Alle';

  @override
  String get helpTipsCategoryFeeding => 'Füttern';

  @override
  String get helpTipsCategorySleep => 'Schlaf';

  @override
  String get helpTipsCategoryCrying => 'Weinen';

  @override
  String get helpTipsCategoryGrowth => 'Wachstum';

  @override
  String get helpTipsCategoryCare => 'Pflege';

  @override
  String get helpTipsMostPopularSectionTitle => 'Am beliebtesten';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Schlaf-Grundlagen';

  @override
  String get helpTipsViewAllLink => 'Alle anzeigen ›';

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
      'Nur allgemeine Orientierung — folgen Sie immer dem Rat Ihres Kinderarztes.';

  @override
  String get helpTipsCard1Title => 'Fütterungszeit & Was füttern';

  @override
  String get helpTipsCard1Subtitle =>
      'Meilenstein-basierte Fütterung von 0 bis 12 Monaten.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 Monate: nur Muttermilch oder Pre-Nahrung — kein Wasser, Saft oder Beikost nötig.';

  @override
  String get helpTipsCard1Point2 =>
      'Neugeborene füttern 8–12 Mal am Tag; nach Bedarf füttern, nicht nach der Uhr.';

  @override
  String get helpTipsCard1Point3 =>
      'Um 6 Monate: Beikost starten, wenn das Baby mit Unterstützung sitzt und Interesse zeigt.';

  @override
  String get helpTipsCard1Point4 =>
      'Erste Nahrung: eisenreiche Breie wie angereicherte Getreide, Linsen, zerdrücktes Gemüse.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 Monate: 2–3 kleine feste Mahlzeiten am Tag neben Milchfütterungen.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 Monate: weiches Fingerfood; lassen Sie das Baby selbst essen.';

  @override
  String get helpTipsCard1Point7 =>
      'Vermeiden Sie Honig vor dem 1. Jahr sowie zugesetztes Salz oder Zucker.';

  @override
  String get helpTipsCard2Title => 'Allergien & Allergene Lebensmittel';

  @override
  String get helpTipsCard2Subtitle =>
      'Erdnuss, Ei, Milchprodukte sicher einführen.';

  @override
  String get helpTipsCard2Point1 =>
      'Führen Sie Allergene (Erdnuss, Ei, Milch, Weizen, Fisch) ab ca. 6 Monaten einzeln ein.';

  @override
  String get helpTipsCard2Point2 =>
      'Frühe Einführung schützt — Verzögerung verhindert KEINE Allergie.';

  @override
  String get helpTipsCard2Point3 =>
      'Bieten Sie morgens eine kleine Menge an, um Reaktionen tagsüber zu beobachten.';

  @override
  String get helpTipsCard2Point4 =>
      'Warten Sie 2–3 Tage vor dem nächsten neuen Allergen.';

  @override
  String get helpTipsCard2Point5 =>
      'Leichte Anzeichen: Ausschlag um den Mund, Nesselsucht, Erbrechen — rufen Sie Ihren Arzt.';

  @override
  String get helpTipsCard2Point6 =>
      'Atemnot, Schwellungen im Gesicht/Zunge = Notfall, sofort Hilfe suchen.';

  @override
  String get helpTipsCard2Point7 =>
      'Bieten Sie tolerierte Allergene regelmäßig an, um die Toleranz zu erhalten.';

  @override
  String get helpTipsCard3Title => 'Stillhilfe';

  @override
  String get helpTipsCard3Subtitle =>
      'Anlegen, Milchmenge, Abpumpen, Abstillen.';

  @override
  String get helpTipsCard3Point1 =>
      'Gutes Anlegen: Mund weit offen, Kinn berührt Brust, mehr Warzenhof oben sichtbar.';

  @override
  String get helpTipsCard3Point2 =>
      'Stillen sollte nicht schmerzhaft sein — anhaltender Schmerz bedeutet meist flaches Anlegen.';

  @override
  String get helpTipsCard3Point3 =>
      'Milchmenge nach Bedarf: Je mehr das Baby trinkt (oder Sie pumpen), desto mehr Milch bilden Sie.';

  @override
  String get helpTipsCard3Point4 =>
      'Cluster-Feeding abends und bei Wachstumsschüben ist normal, kein Milchmangel.';

  @override
  String get helpTipsCard3Point5 =>
      'Genug nasse Windeln (6+ am Tag ab Tag 5) sind das beste Zeichen für ausreichende Milch.';

  @override
  String get helpTipsCard3Point6 =>
      'Abgepumpte Milch lagern: ~4 Std. Raumtemp., 4 Tage Kühlschrank, 6 Monate Gefrierfach.';

  @override
  String get helpTipsCard3Point7 =>
      'Allmählich abstillen — alle paar Tage eine Fütterung weglassen, um Milchstau zu vermeiden.';

  @override
  String get helpTipsCard4Title => 'Flaschenfütterung';

  @override
  String get helpTipsCard4Subtitle =>
      'Auswahl, Mischen, Lagern, Paced Bottle Feeding.';

  @override
  String get helpTipsCard4Point1 =>
      'Jede eisenangereicherte Pre-Nahrung, die Ihrem Baby passt, ist gut — teuer ≠ besser.';

  @override
  String get helpTipsCard4Point2 =>
      'Folgen Sie immer dem genauen Wasser-Pulver-Verhältnis; niemals verdünnen oder konzentrieren.';

  @override
  String get helpTipsCard4Point3 =>
      'Sicheres Wasser verwenden; bei jungen Säuglingen Wasser abkochen, wo empfohlen.';

  @override
  String get helpTipsCard4Point4 =>
      'Entsorgen Sie Pre-Nahrung, die länger als 1 Stunde bei Raumtemperatur stand.';

  @override
  String get helpTipsCard4Point5 =>
      'Zubereitete Flaschen halten bis zu 24 Std. im Kühlschrank — niemals zweimal aufwärmen.';

  @override
  String get helpTipsCard4Point6 =>
      'Paced Bottle Feeding: Baby aufrecht halten, Flasche horizontal, Baby Pausen lassen.';

  @override
  String get helpTipsCard4Point7 =>
      'Markenwechsel behebt selten Unruhe — sprechen Sie vor dem Wechsel mit Ihrem Arzt.';

  @override
  String get helpTipsCard5Title => 'Schlaf – Pläne & Sicherer Schlaf';

  @override
  String get helpTipsCard5Subtitle =>
      'Stunden nach Alter, Nickerchen, nächtliches Aufwachen, ABCs.';

  @override
  String get helpTipsCard5Point1 =>
      'Sicherer Schlaf ABC: Allein, auf dem Rücken, im Kinderbett — jedes Mal.';

  @override
  String get helpTipsCard5Point2 =>
      'Halten Sie das Bett leer: keine Kissen, Decken, Nestchen oder Kuscheltiere im ersten Jahr.';

  @override
  String get helpTipsCard5Point3 =>
      'Neugeborene schlafen 14–17 Std. in kurzen Phasen; mit 6 Monaten schlafen viele länger.';

  @override
  String get helpTipsCard5Point4 =>
      'Achten Sie auf Wachphasen, nicht die Uhr — ein übermüdetes Baby kämpft härter gegen den Schlaf.';

  @override
  String get helpTipsCard5Point5 =>
      'Eine kurze, konsistente Routine (Bad, Füttern, Lied) signalisiert Schlafenszeit.';

  @override
  String get helpTipsCard5Point6 =>
      'Nächtliches Aufwachen ist im ersten Jahr normal — es reduziert sich allmählich.';

  @override
  String get helpTipsCard5Point7 =>
      'Zimmer-Sharing (nicht Bett-Sharing) für mindestens die ersten 6 Monate.';

  @override
  String get helpTipsCard6Title => 'Weinen verstehen';

  @override
  String get helpTipsCard6Subtitle => 'Arten des Weinens und wie man beruhigt.';

  @override
  String get helpTipsCard6Point1 =>
      'Hungerweinen ist rhythmisch und baut sich auf; Schmerzweinen ist plötzlich und schrill.';

  @override
  String get helpTipsCard6Point2 =>
      'Checkliste: Hunger → Windel → Müde → zu heiß/kalt → braucht Trost.';

  @override
  String get helpTipsCard6Point3 =>
      'Die 5 S\'s beruhigen die meisten Babys: Swaddle (Pucken), Side-hold (Seitenlage), Shush (Schsch), Swing (Schaukeln), Suck (Saugen).';

  @override
  String get helpTipsCard6Point4 =>
      'Abendliches \"Witching Hour\"-Weinen erreicht den Höhepunkt um 6 Wochen und lässt mit 3–4 Monaten nach.';

  @override
  String get helpTipsCard6Point5 =>
      'Koliken = 3+ Std. Weinen, 3+ Tage/Woche bei gesundem Baby — es geht vorbei, es ist nicht Ihre Schuld.';

  @override
  String get helpTipsCard6Point6 =>
      'Es ist okay, das Baby sicher abzulegen und 5 Minuten durchzuatmen.';

  @override
  String get helpTipsCard6Point7 =>
      'Weinen klingt ungewöhnlich, schwach oder mit Fieber? Kontaktieren Sie Ihren Kinderarzt.';

  @override
  String get helpTipsCard7Title => 'Wachstumsmeilensteine';

  @override
  String get helpTipsCard7Subtitle => 'Gewicht, Größe, Kopfumfang-Ziele.';

  @override
  String get helpTipsCard7Point1 =>
      'Die meisten Babys erreichen ihr Geburtsgewicht mit 2 Wochen und verdoppeln es mit ~5 Monaten.';

  @override
  String get helpTipsCard7Point2 =>
      'Der EIGENE Wachstumskurve zu folgen ist wichtiger als jede einzelne Zahl.';

  @override
  String get helpTipsCard7Point3 =>
      'Verfolgen Sie Gewicht, Länge und Kopfumfang bei jeder Untersuchung.';

  @override
  String get helpTipsCard7Point4 =>
      'Große Sprünge passieren bei Wachstumsschüben: ~3 Wochen, 6 Wochen, 3 Monate, 6 Monate.';

  @override
  String get helpTipsCard7Point5 =>
      'Meilenstein-Bereiche sind breit — Krabbeln zwischen 6–11 Monaten ist normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Protokollieren Sie Maße im Tracker, um die Kurve zu sehen.';

  @override
  String get helpTipsCard7Point7 =>
      'Zwei Perzentil-Linien nach oben oder unten gekreuzt? Besprechen Sie dies mit Ihrem Arzt.';

  @override
  String get helpTipsCard8Title => 'Zahnen';

  @override
  String get helpTipsCard8Subtitle =>
      'Anzeichen, Beruhigung und was NICHT Zahnen ist.';

  @override
  String get helpTipsCard8Point1 =>
      'Der erste Zahn erscheint meist zwischen 4–10 Monaten (großer Normalbereich).';

  @override
  String get helpTipsCard8Point2 =>
      'Echte Anzeichen: Sabbern, Kauen auf allem, geschwollenes Zahnfleisch, leichte Quengeligkeit.';

  @override
  String get helpTipsCard8Point3 =>
      'NICHT Zahnen: hohes Fieber, Durchfall, Ausschlag — sehen Sie dafür einen Arzt.';

  @override
  String get helpTipsCard8Point4 =>
      'Beruhigen Sie mit einem gekühlten (nicht gefrorenen) Beißring oder einem sauberen, kalten Waschlappen.';

  @override
  String get helpTipsCard8Point5 =>
      'Vermeiden Sie Zahnungsgels/Ketten — sie bergen echte Risiken und wenig Nutzen.';

  @override
  String get helpTipsCard8Point6 =>
      'Beginnen Sie ab dem ersten Zahn mit dem Putzen mit einem reiskorngroßen Klecks Fluorid-Zahnpasta.';

  @override
  String get helpTipsCard9Title => 'Baden & Hautpflege';

  @override
  String get helpTipsCard9Subtitle =>
      'Badehäufigkeit, Nabelpflege, trockene Haut.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 Bäder pro Woche reichen für junge Babys — tägliches Baden trocknet die Haut aus.';

  @override
  String get helpTipsCard9Point2 =>
      'Schwammbad bis der Nabelstumpf abfällt (1–3 Wochen); halten Sie den Stumpf trocken.';

  @override
  String get helpTipsCard9Point3 =>
      'Wassertemperatur ~37–38°C — testen Sie immer zuerst mit Handgelenk oder Ellbogen.';

  @override
  String get helpTipsCard9Point4 =>
      'Lassen Sie das Baby niemals unbeaufsichtigt im Wasser, auch nicht für einen Moment.';

  @override
  String get helpTipsCard9Point5 =>
      'Duftfreie Feuchtigkeitscreme nach dem Baden hilft bei trockener oder schuppiger Haut.';

  @override
  String get helpTipsCard9Point6 =>
      'Babyakne und leichter Milchschorf sind normal und verschwinden von selbst.';

  @override
  String get helpTipsCard10Title => 'Windel-Grundlagen';

  @override
  String get helpTipsCard10Subtitle =>
      'Wechselfrequenz, Ausschlag-Prävention und Pflege.';

  @override
  String get helpTipsCard10Point1 =>
      'Erwarten Sie 6–10 Windelwechsel pro Tag in den ersten Wochen.';

  @override
  String get helpTipsCard10Point2 =>
      'Wechseln Sie bald nach jedem Stuhlgang; nachts reicht ein Wechsel beim Füttern, sofern nicht verschmutzt.';

  @override
  String get helpTipsCard10Point3 =>
      'Ausschlag verhindern: schnell wechseln, trocken tupfen und täglich windelfreie Zeit geben.';

  @override
  String get helpTipsCard10Point4 =>
      'Eine dicke Zinkoxid-Barrierecreme bei ersten Anzeichen von Rötung wirkt am besten.';

  @override
  String get helpTipsCard10Point5 =>
      'Ausschlag, der hellrot, blasenbildend ist oder 3+ Tage anhält, erfordert einen Arztbesuch.';

  @override
  String get helpTipsCard10Point6 =>
      'Wischen Sie von vorne nach hinten, besonders bei Mädchen.';

  @override
  String get helpTipsCard11Title => 'Bauchzeit & Spielen';

  @override
  String get helpTipsCard11Subtitle =>
      'Starke Nacken und glückliche Gehirne aufbauen.';

  @override
  String get helpTipsCard11Point1 =>
      'Starten Sie Bauchzeit ab dem ersten Tag: 2–3 Minuten, mehrmals täglich, immer wach und beobachtet.';

  @override
  String get helpTipsCard11Point2 =>
      'Steigern Sie auf insgesamt 15–30 Minuten pro Tag mit 2–3 Monaten.';

  @override
  String get helpTipsCard11Point3 =>
      'Baby hasst es? Versuchen Sie Bauchzeit auf Ihrer Brust oder ein gerolltes Handtuch unter den Armen.';

  @override
  String get helpTipsCard11Point4 =>
      'Sprechen, Singen und Vorlesen ist das beste gehirnfördernde \"Spielzeug\".';

  @override
  String get helpTipsCard11Point5 =>
      'Kontrastreiche Muster faszinieren Neugeborene; einfache Haushaltsgegenstände schlagen teure Spielzeuge.';

  @override
  String get helpTipsCard11Point6 =>
      'Keine Bildschirmzeit vor 18 Monaten (Videoanrufe mit Familie sind okay).';

  @override
  String get helpTipsCard12Title => 'Wann den Arzt rufen';

  @override
  String get helpTipsCard12Subtitle =>
      'Warnsignale, die jeder Elternteil kennen sollte.';

  @override
  String get helpTipsCard12Point1 =>
      'Unter 3 Monaten mit Fieber ≥ 38°C: sofort anrufen — Tag oder Nacht.';

  @override
  String get helpTipsCard12Point2 =>
      'Atemnot, blaue Lippen oder Grunzen bei jedem Atemzug = Notfall.';

  @override
  String get helpTipsCard12Point3 =>
      'Anzeichen von Dehydrierung: weniger nasse Windeln, keine Tränen, eingefallene Fontanelle.';

  @override
  String get helpTipsCard12Point4 =>
      'Trinkt mehrere Fütterungen hintereinander nicht oder erbricht alles (besonders grünes Erbrochenes).';

  @override
  String get helpTipsCard12Point5 =>
      'Ungewöhnlich schlaff, schwer zu wecken oder untröstliches, schrilles Weinen.';

  @override
  String get helpTipsCard12Point6 =>
      'Ein Ausschlag, der beim Drücken mit einem Glas nicht verblasst.';

  @override
  String get helpTipsCard12Point7 =>
      'Vertrauen Sie Ihrem Instinkt — Sie kennen Ihr Baby am besten; es ist nie ein \"Stören\" des Arztes.';

  @override
  String get helpfulVideosScreenTitle => 'Hilfreiche Videos';

  @override
  String get helpfulVideosSubtitle =>
      'Kuratierte YouTube-Themen für neue Eltern';

  @override
  String get helpfulVideosWatchOnYoutube => 'Auf YouTube ansehen';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'YouTube konnte nicht geöffnet werden. Ist es installiert?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Verbindung zur Plattform-Router-Verknüpfung nicht möglich.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Stillen';

  @override
  String get helpfulVideosGoodLatchTitle => 'Wie man richtig anlegt';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Schritt-für-Schritt-Anleitung für ein tiefes Anlegen, das Brustwarzenschmerzen verhindert und effizienten Milchtransfer sichert.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Muttermilchmenge steigern';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Evidenzbasierte Tipps zur Steigerung der Milchproduktion, einschließlich Stillhäufigkeit und Positionierung.';

  @override
  String get helpfulVideosPositionsTitle => 'Stillpositionen';

  @override
  String get helpfulVideosPositionsDescription =>
      'Wiegenhaltung, Kreuzwiege, Football-Haltung und Seitenlage — finden Sie die bequemste Position für sich.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Muttermilch abpumpen und lagern';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Wie man eine Milchpumpe effektiv nutzt und sichere Lagerungsrichtlinien für abgepumpte Milch.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Babymassage';

  @override
  String get helpfulVideosIndianMassageTitle => 'Indische Babymassage mit Öl';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Traditionelle Maalish-Technik mit Kokos- oder Sesamöl — fördert Bindung, Wachstum und Schlaf.';

  @override
  String get helpfulVideosColicMassageTitle => 'Babymassage bei Koliken';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Sanfte Bauchmassage-Striche, die helfen, Blähungen und Kolikschmerzen bei Säuglingen zu lindern.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Ganzkörper-Babymassage-Routine';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Eine komplette Massage-Routine von Kopf bis Fuß für Neugeborene und junge Babys — sicher und beruhigend.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Schlaftraining';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Eine Schlafenszeit-Routine einrichten';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Wie man eine konsistente, beruhigende Routine schafft, die dem Gehirn des Babys Schlafenszeit signalisiert.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Sichere Schlafrichtlinien (SIDS-Prävention)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP-Empfehlungen für sicheren Schlaf — Rückenlage, feste Unterlage, Zimmer-Sharing und mehr.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Wachphasen verstehen';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Wie man Nickerchen nach altersgerechten Wachphasen plant, um Übermüdung und nächtliches Aufwachen zu verhindern.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Sanfte Schlaftrainingsmethoden';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Überblick über Ferber-Methode, Fading-Methode und No-Cry-Ansätze — Vor- und Nachteile und wie man wählt.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Weinen beruhigen';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karps 5 S\'s zum Beruhigen';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — die bewährte Methode, um ein unruhiges Neugeborenes schnell zu beruhigen.';

  @override
  String get helpfulVideosSwaddleTitle => 'Wie man ein Neugeborenes puckt';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Korrekte Puck-Technik, die das Baby sicher und fest hält, ohne dass es sich löst.';

  @override
  String get helpfulVideosColicTitle => 'Koliken verstehen';

  @override
  String get helpfulVideosColicDescription =>
      'Was Koliken sind, was sie verursacht und evidenzbasierte Strategien, die helfen können, intensives Weinen zu reduzieren.';

  @override
  String get helpfulVideosBabywearingTitle => 'Tragen zum Beruhigen';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Wie Tragen das Weinen reduziert, die Entwicklung unterstützt und Ihnen die Hände frei lässt.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Erste Nahrung';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Beikoststart mit 6 Monaten';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Anzeichen für Beikostreife, was man zuerst anbietet und wie man neue Geschmacksrichtungen sicher einführt.';

  @override
  String get helpfulVideosBlwTitle => 'Baby-Led Weaning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Einführung in BLW — weiches Fingerfood von Anfang an statt Brei, und wie man es sicher macht.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Indische erste Nahrung für Babys';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, Linsenwasser, Ragi-Brei und andere traditionelle indische Lebensmittel, perfekt für Essanfänger.';

  @override
  String get helpfulVideosAllergensTitle => 'Allergene sicher einführen';

  @override
  String get helpfulVideosAllergensDescription =>
      'Wie und wann man die häufigsten Allergene (Erdnüsse, Eier, Milch, Fisch) einführt, um das Allergierisiko zu senken.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Jeder Elternteil fühlt sich manchmal überfordert.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Sie müssen nicht perfekt sein — nur präsent.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Um Hilfe zu bitten ist ein Zeichen von Stärke.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'Ihr Baby weiß, dass Sie es lieben.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Diese Phase geht vorbei.';

  @override
  String get reassuranceMsgRestWhenYouCan =>
      'Ruhen Sie sich aus, wenn Sie können.';

  @override
  String get reassuranceMsgYouAreEnough => 'Sie sind genug.';

  @override
  String get reassuranceMsgTrustInstincts => 'Vertrauen Sie Ihrem Instinkt.';

  @override
  String get reassuranceMsgOkayToCry => 'Es ist auch okay, selbst zu weinen.';

  @override
  String get reassuranceMsgNotAlone => 'Sie sind nicht allein.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Die Tatsache, dass Sie sich Sorgen machen, bedeutet, dass Sie ein guter Elternteil sind.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Fortschritt vor Perfektion — jeden Tag.';

  @override
  String get reassuranceHelplineVandrevalaName => 'TelefonSeelsorge';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Kostenlose 24/7-Hotline für psychische Gesundheit — rufen Sie jederzeit an.';

  @override
  String get reassuranceHelplineICallName => 'Nummer gegen Kummer';

  @override
  String get reassuranceHelplineICallDescription =>
      'Kostenlose psychologische Beratung — Mo–Sa, 8 bis 22 Uhr.';

  @override
  String get reassuranceHelplineSnehiName => 'Elterntelefon';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Emotionale Unterstützung und Suizidprävention — Mo–Fr, 8 bis 22 Uhr.';

  @override
  String get reassuranceAppBarTitle => 'Sie machen das großartig';

  @override
  String get reassuranceSupportHelplinesTitle => 'Support-Hotlines';

  @override
  String get reassuranceMoreRemindersTitle => 'Weitere Erinnerungen';

  @override
  String get reassuranceReminderForYouLabel => 'EINE ERINNERUNG FÜR SIE';

  @override
  String get reassuranceTapForNextLabel =>
      'Tippen für nächsten Vorlagenkontext';

  @override
  String get reassuranceBreathingExerciseTitle => 'Atemübung';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      '4-4-4 Box-Atmung zur Beruhigung Ihres Nervensystems';

  @override
  String get reassuranceReadyLabel => 'Bereit';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Einatmen';

  @override
  String get reassuranceBreathPhaseHold => 'Halten';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Ausatmen';

  @override
  String get reassuranceBreathPhaseRest => 'Ruhen';

  @override
  String get reassuranceBreathChipIn => 'Ein';

  @override
  String get reassuranceBreathChipHold => 'Halten';

  @override
  String get reassuranceBreathChipOut => 'Aus';

  @override
  String get reassuranceStopExerciseButton => 'Übung stoppen';

  @override
  String get reassuranceStartBreathingButton => 'Atmung starten';

  @override
  String get reassuranceCallButton => 'Anrufen';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Zyklen abgeschlossen: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Dialer konnte nicht für $number geöffnet werden';
  }

  @override
  String get waterTrackerAppBarTitle => 'Wasser-Tracker';

  @override
  String get waterTrackerAppBarSubtitle => 'Bleiben Sie hydriert.';

  @override
  String get waterTrackerTodaysLogTitle => 'Heutiges Protokoll';

  @override
  String get waterTrackerErrorLoadingData => 'Fehler beim Laden der Daten';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'von ${goal}ml Ziel';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Schnell hinzufügen';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Speichern fehlgeschlagen — prüfen Sie Ihre Verbindung.';

  @override
  String get vaccinationAgeBirth => 'Geburt';

  @override
  String get vaccinationAge6Weeks => '6 Wochen';

  @override
  String get vaccinationAge10Weeks => '10 Wochen';

  @override
  String get vaccinationAge14Weeks => '14 Wochen';

  @override
  String get vaccinationAge6Months => '6 Monate';

  @override
  String get vaccinationAge9Months => '9 Monate';

  @override
  String get vaccinationAge12Months => '12 Monate';

  @override
  String get vaccinationAge15Months => '15 Monate';

  @override
  String get vaccinationAge18Months => '18 Monate';

  @override
  String get vaccinationAge2Years => '2 Jahre';

  @override
  String get vaccinationAge4To6Years => '4–6 Jahre';

  @override
  String get vaccinationScheduleTitle => 'Impfplan';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Impfmeilensteine verfolgen.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Richten Sie zuerst die Baby-Details ein';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Fügen Sie das Geburtsdatum Ihres Babys hinzu, damit wir einen personalisierten Impfplan erstellen können.';

  @override
  String get vaccinationAppBarTitle => 'Impfungen';

  @override
  String get vaccinationAppBarSubtitle =>
      'Verfolgen Sie die Impfungen Ihres Kindes und bleiben Sie geschützt';

  @override
  String get vaccinationOnTrackTitle => 'Sie sind auf dem richtigen Weg';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Impfungen sind überfällig',
      one: '1 Impfung ist überfällig',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Keine Impfungen derzeit überfällig.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Bitte konsultieren Sie Ihren Kinderarzt.';

  @override
  String get vaccinationGivenLabel => 'Impfungen gegeben';

  @override
  String get vaccinationCompletedLabel => 'Abgeschlossen';

  @override
  String get vaccinationAgeGroupsTitle => 'Altersgruppen';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Impfungen nach Alter verfolgen';

  @override
  String get vaccinationSearchHint => 'Impfungen oder Krankheiten suchen...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Keine Impfungen in dieser Altersgruppe.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Keine Übereinstimmungen für \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Fällig am';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'ERLEDIGT';

  @override
  String get vaccinationStatusOverdue => 'ÜBERFÄLLIG';

  @override
  String get vaccinationStatusUpcoming => 'Bevorstehend';

  @override
  String get vaccinationNotesLabel => 'Notizen';

  @override
  String get vaccinationAddNoteLabel => 'Notiz hinzufügen';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title nicht markiert';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title als erledigt markiert';
  }

  @override
  String get vaccinationUndoButton => 'Rückgängig';

  @override
  String get vaccinationMarkDoneButton => 'Als erledigt markieren';

  @override
  String get vaccinationStatusCompleted => 'Abgeschlossen';

  @override
  String get vaccinationStatusDueNow => 'Jetzt fällig';
}
