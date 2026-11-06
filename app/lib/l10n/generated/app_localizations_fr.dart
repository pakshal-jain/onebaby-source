// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Quitter l\'application ?';

  @override
  String get shellExitAppBody => 'Êtes-vous sûr de vouloir quitter OneBaby ?';

  @override
  String get shellCancelButton => 'Annuler';

  @override
  String get shellExitButton => 'Quitter';

  @override
  String get shellNavHome => 'Accueil';

  @override
  String get shellNavCry => 'Pleurs';

  @override
  String get shellNavSleep => 'Sommeil';

  @override
  String get shellNavRemind => 'Rappels';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'SOINS BÉBÉ PAR IA POUR UNE PARENTALITÉ PLUS INTELLIGENTE';

  @override
  String get splashLoading => 'CHARGEMENT...';

  @override
  String get toolCryAnalyzerTitle => 'Analyseur de pleurs';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifiez la signification des pleurs de votre bébé grâce à l\'IA.';

  @override
  String get toolSleepPredictionTitle => 'Prédiction du sommeil';

  @override
  String get toolSleepPredictionDescription =>
      'Prédiction de la prochaine fenêtre de sommeil assistée par IA.';

  @override
  String get toolTrackerTitle => 'Suivi';

  @override
  String get toolTrackerDescription =>
      'Alimentation, sommeil, couches, courbes de croissance et résumé.';

  @override
  String get toolVaccinationTitle => 'Suivi de vaccination';

  @override
  String get toolVaccinationDescription =>
      'Calendrier de vaccination et suivi des rappels.';

  @override
  String get toolDietChartTitle => 'Tableau alimentaire';

  @override
  String get toolDietChartDescription =>
      'Introduction d\'aliments adaptés à l\'âge et plans nutritionnels.';

  @override
  String get toolUsefulTipsTitle => 'Conseils utiles';

  @override
  String get toolUsefulTipsDescription =>
      'Conseils parentaux basés sur des preuves, organisés par âge.';

  @override
  String get toolMythbustersTitle => 'Démystification';

  @override
  String get toolMythbustersDescription =>
      'Débusquez les mythes courants sur les soins aux bébés.';

  @override
  String get toolHealthRecordsTitle => 'Dossiers de santé';

  @override
  String get toolHealthRecordsDescription =>
      'Dossiers de santé électroniques pour votre bébé.';

  @override
  String get toolRemindersTitle => 'Rappels';

  @override
  String get toolRemindersDescription =>
      'Planifiez et gérez les rappels pour bébé.';

  @override
  String get toolSoundsTitle => 'Sons';

  @override
  String get toolSoundsDescription =>
      'Bruit blanc apaisant et berceuses pour votre bébé.';

  @override
  String get toolCommunityChatTitle => 'Chat communautaire';

  @override
  String get toolCommunityChatDescription =>
      'Connectez-vous et partagez avec d\'autres parents.';

  @override
  String get toolMemoriesTitle => 'Souvenirs';

  @override
  String get toolMemoriesDescription =>
      'Capturez les étapes importantes et les moments précieux.';

  @override
  String get toolMilestonesTitle => 'Étapes clés';

  @override
  String get toolMilestonesDescription =>
      'Célébrez chaque petit progrès (premier sourire, s\'asseoir, ramper…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Fonctionnalités disponibles';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count modules personnalisés';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Aucun module ne correspond à \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Tous les outils';

  @override
  String get allToolsScreenSubtitle =>
      'Explorez les raccourcis et les fonctionnalités parentales personnalisées.';

  @override
  String get allToolsSearchHint => 'Rechercher des raccourcis...';

  @override
  String get allToolsUtilityTag => 'UTILITAIRE';

  @override
  String get milestonesScreenTitle => 'Étapes clés';

  @override
  String get milestonesScreenSubtitle => 'Célébrez chaque petit progrès ❤';

  @override
  String get milestoneProgressHeading => 'Progression des étapes';

  @override
  String get milestonesHeroTitle => 'Suivez les moments spéciaux de votre bébé';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Étapes franchies';

  @override
  String get milestonesNoNeedToTypeTitle => 'Pas besoin de taper !';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Appuyez simplement quand cela arrive. Nous noterons la date pour vous.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '${days}j';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '${months}m ${days}j';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans',
      one: '1 an',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans',
      one: '1 an',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois',
      one: '1 mois',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Pas encore';

  @override
  String get milestoneMarkAsDoneButton => 'Marquer comme fait';

  @override
  String get milestoneFirstSmileTitle => 'Premier sourire';

  @override
  String get milestoneFirstSmileSubtitle => 'Sourire pour la première fois';

  @override
  String get milestoneFirstLaughTitle => 'Premier rire';

  @override
  String get milestoneFirstLaughSubtitle => 'Rire aux éclats';

  @override
  String get milestoneRollsOverTitle => 'Se retourner';

  @override
  String get milestoneRollsOverSubtitle => 'Se retourner du ventre sur le dos';

  @override
  String get milestoneFirstSitTitle => 'S\'asseoir';

  @override
  String get milestoneFirstSitSubtitle => 'S\'asseoir sans soutien';

  @override
  String get milestoneFirstCrawlTitle => 'Premier quatre pattes';

  @override
  String get milestoneFirstCrawlSubtitle =>
      'Ramper sur les mains et les genoux';

  @override
  String get milestoneFirstStandTitle => 'Se mettre debout';

  @override
  String get milestoneFirstStandSubtitle => 'Se tenir debout avec soutien';

  @override
  String get milestoneWaveByeTitle => 'Faire coucou';

  @override
  String get milestoneWaveByeSubtitle =>
      'Faire signe de la main pour dire au revoir';

  @override
  String get milestoneFirstClapTitle => 'Premiers applaudissements';

  @override
  String get milestoneFirstClapSubtitle => 'Taper dans ses mains';

  @override
  String get milestoneFirstWordTitle => 'Premier mot';

  @override
  String get milestoneFirstWordSubtitle => 'Dire son premier mot';

  @override
  String get milestoneFirstStepsTitle => 'Premiers pas';

  @override
  String get milestoneFirstStepsSubtitle => 'Marcher sans soutien';

  @override
  String get trackerAppBarTitle => 'Suivi bébé';

  @override
  String get trackerAppBarSubtitle => 'Suivi · Soins · Croissance';

  @override
  String get trackerLogsButton => 'Journaux';

  @override
  String get trackerUndoButton => 'ANNULER';

  @override
  String get trackerSectionFeed => 'ALIMENTATION';

  @override
  String trackerCountToday(int count) {
    return '$count aujourd\'hui';
  }

  @override
  String get trackerBreastfeedingHeading => 'Allaitement';

  @override
  String get trackerBottleSolidHeading => 'Biberon et solides';

  @override
  String get updateRequiredTitle => 'Mettre à jour One Baby';

  @override
  String get updateRequiredBody =>
      'Cette version n\'est plus à jour. Veuillez la mettre à jour pour continuer à utiliser One Baby — cela ne prend qu\'un instant.';

  @override
  String get updateRequiredButton => 'Mettre à jour';

  @override
  String get updateRequiredStoreError =>
      'Impossible d\'ouvrir la boutique. Recherchez One Baby dans Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Allaitement\nGauche';

  @override
  String get trackerBreastfeedingRight => 'Allaitement\nDroite';

  @override
  String get trackerTapToStop => 'Appuyez pour arrêter';

  @override
  String get trackerTapToStart => 'Appuyez pour démarrer';

  @override
  String get trackerTapToLog => 'Appuyez pour enregistrer';

  @override
  String get trackerLabelBottle => 'Biberon';

  @override
  String get trackerLabelSolidFood => 'Aliments solides';

  @override
  String get trackerLabelSolid => 'Solide';

  @override
  String get trackerLabelDiaper => 'Couche';

  @override
  String get trackerLabelSleep => 'Sommeil';

  @override
  String get trackerLabelPump => 'Tire-lait';

  @override
  String get trackerLabelTemperature => 'Température';

  @override
  String get trackerPumpUppercase => 'TIRE-LAIT';

  @override
  String get trackerPumpingInProgress => 'EXPRESSION EN COURS…';

  @override
  String get trackerDiaperUppercase => 'COUCHE';

  @override
  String get trackerSleepUppercase => 'SOMMEIL';

  @override
  String get trackerAwake => 'Éveillé';

  @override
  String get trackerSleepingEllipsis => 'Dort...';

  @override
  String get trackerBabyIsSleepingNow => 'Bébé dort actuellement';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Bébé est actuellement éveillé';

  @override
  String get trackerStartSleepButton => 'Démarrer le sommeil';

  @override
  String get trackerStopSleepButton => 'Arrêter le sommeil';

  @override
  String get trackerGrowthUppercase => 'CROISSANCE';

  @override
  String get trackerGrowthMetricWeight => 'Poids';

  @override
  String get trackerGrowthMetricHeight => 'Taille';

  @override
  String get trackerGrowthMetricHead => 'Tête';

  @override
  String get trackerHeadCircumference => 'Périmètre crânien';

  @override
  String get trackerLatestEntry => 'Dernière entrée';

  @override
  String get trackerTemperatureUppercase => 'TEMPÉRATURE';

  @override
  String get trackerTempStatusLow => 'Bas';

  @override
  String get trackerTempStatusHigh => 'Haut';

  @override
  String get trackerTempStatusNormal => 'Normale';

  @override
  String get trackerDiaperWet => 'Mouillée';

  @override
  String get trackerDiaperDirty => 'Sale';

  @override
  String get trackerDiaperMixed => 'Mixte';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label enregistré';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Trop court pour être enregistré — sommeil ignoré';

  @override
  String get trackerLogSyncFailedError =>
      'Enregistré uniquement sur cet appareil — vérifiez votre connexion et réessayez.';

  @override
  String get trackerSleepStarted => 'Sommeil démarré';

  @override
  String get trackerPumpStarted => 'Tire-lait démarré';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Sein $side démarré';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Sein $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Session tire-lait';

  @override
  String get trackerSleepStreamLabel => 'Session de sommeil';

  @override
  String get trackerStopButton => 'ARRÊTER';

  @override
  String get trackerLogAFeedTitle => 'Enregistrer un repas';

  @override
  String get trackerPickLoggingCategory => 'Choisissez une catégorie';

  @override
  String get trackerStartLeft => 'Démarrer à gauche';

  @override
  String get trackerStartRight => 'Démarrer à droite';

  @override
  String get trackerEnterVolume => 'Entrez le volume';

  @override
  String get trackerFoodName => 'Nom de l\'aliment';

  @override
  String get trackerBottleFeedTitle => 'Biberon';

  @override
  String get trackerHowMuchDidBabyDrink => 'Quelle quantité bébé a-t-il bu ?';

  @override
  String get trackerCancelButton => 'Annuler';

  @override
  String get trackerManualFeedTitle => 'Ajouter une tétée';

  @override
  String get trackerManualFeedSubtitle => 'Enregistrer une tétée déjà passée';

  @override
  String get trackerStartOrManualSubtitle =>
      'Comment voulez-vous l’enregistrer ?';

  @override
  String get trackerStartTimerLabel => 'Démarrer le minuteur';

  @override
  String get trackerStartTimerHint => 'Suivre en direct dès maintenant';

  @override
  String get trackerEnterManuallyLabel => 'Saisir manuellement';

  @override
  String get trackerEnterManuallyHint => 'Déjà passé — choisissez l’heure';

  @override
  String get trackerManualPumpTitle => 'Ajouter un tirage';

  @override
  String get trackerManualPumpSubtitle => 'Enregistrer un tirage déjà passé';

  @override
  String get trackerManualSleepTitle => 'Ajouter un sommeil';

  @override
  String get trackerManualSleepSubtitle => 'Enregistrer une sieste déjà passée';

  @override
  String trackerManualStartedAt(String time) {
    return 'Commencé $time';
  }

  @override
  String get trackerManualToday => 'Aujourd’hui';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Enregistrer';

  @override
  String get trackerManualDurationError =>
      'Saisissez une durée entre 1 et 1440 minutes';

  @override
  String get trackerSaveDataButton => 'Enregistrer';

  @override
  String get trackerEnterVolumeRangeError =>
      'Entrez un volume entre 1 et 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Aliments solides';

  @override
  String get trackerWhatDidBabyEat => 'Qu\'a mangé bébé ?';

  @override
  String get trackerSolidFoodHint => 'ex: Purée de banane, bouillie';

  @override
  String get trackerSaveLogButton => 'Enregistrer';

  @override
  String get trackerDiaperChangeTitle => 'Changement de couche';

  @override
  String get trackerWhatKindWasIt => 'Quel type était-ce ?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Session tire-lait terminée';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Quelle quantité avez-vous tiré ? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Ignorer le volume';

  @override
  String get trackerConfirmSaveButton => 'Confirmer l\'enregistrement';

  @override
  String get trackerLogGrowthTitle => 'Enregistrer la croissance';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Quelle mesure ajoutez-vous ?';

  @override
  String get trackerSaveButton => 'Enregistrer';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Entrez une valeur $metric entre $lo et $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Enregistrer la température';

  @override
  String get trackerWhatsBabysTemperature =>
      'Quelle est la température de bébé ?';

  @override
  String get trackerLogTemperatureButton => 'Enregistrer la température';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Entrez une température entre $lo et $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analyseur de pleurs';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Comprenez les pleurs de votre bébé grâce à l\'IA';

  @override
  String get homeSlideCryAnalyzerButton => 'Analyser maintenant';

  @override
  String get homeSlideHealthRecordTitle => 'Dossier de santé';

  @override
  String get homeSlideTrackerTitle => 'Suivi bébé';

  @override
  String get homeQuickToolDietChart => 'Tableau alimentaire';

  @override
  String get homeQuickToolSounds => 'Sons';

  @override
  String get homeQuickToolVaccination => 'Vaccins';

  @override
  String get homeQuickToolCommunity => 'Communauté';

  @override
  String get homeQuickToolMilestones => 'Étapes clés';

  @override
  String get homeQuickToolMemories => 'Souvenirs';

  @override
  String get homeGreetingHello => 'Bonjour,';

  @override
  String get homeDefaultBabyName => 'Votre bébé';

  @override
  String get homeWelcomeGreeting => 'Bienvenue 👋';

  @override
  String get homeSleepPredictionTitle => 'Prédiction du sommeil';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Prédisez avec précision la prochaine fenêtre de sommeil de votre bébé.';

  @override
  String get homeViewSleepPredictionButton => 'Voir la prédiction';

  @override
  String get homeSmartToolsSectionTitle => 'OUTILS INTELLIGENTS';

  @override
  String get homeSectionViewAll => 'Voir tout';

  @override
  String get homeTodaysRhythmTitle => 'Rythme d\'aujourd\'hui';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'ENREGISTREMENT RAPIDE';

  @override
  String get homeQuickLogFeedTitle => 'Repas';

  @override
  String get homeQuickLogSleepTitle => 'Sommeil';

  @override
  String get homeQuickLogPumpTitle => 'Tire-lait';

  @override
  String get homeQuickLogDiaperTitle => 'Couche';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestes',
      one: '1 sieste',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Conseil du jour';

  @override
  String get homeOpenFullTrackerButton => 'Ouvrir le suivi complet →';

  @override
  String get homeLogAFeedSheetTitle => 'Enregistrer un repas';

  @override
  String get homeFeedOptionBreastLeft => 'Allaitement — Gauche';

  @override
  String get homeFeedLabelBreastLeft => 'Sein gauche';

  @override
  String get homeFeedOptionBreastRight => 'Allaitement — Droite';

  @override
  String get homeFeedLabelBreastRight => 'Sein droit';

  @override
  String get homeFeedOptionBottle => 'Biberon — entrer ml';

  @override
  String get homeBottleFeedSheetTitle => 'Biberon';

  @override
  String get homeFeedLabelBottle => 'Biberon';

  @override
  String get homeFeedOptionSolid => 'Solide — entrer nom';

  @override
  String get homeSolidFoodSheetTitle => 'Aliments solides';

  @override
  String get homeSolidFoodHint => 'ex: Purée de banane';

  @override
  String get homeFeedLabelSolid => 'Solide';

  @override
  String get homeLogPumpingSheetTitle => 'Enregistrer tire-lait';

  @override
  String get homePumpLabel => 'Tire-lait';

  @override
  String get homeLogDiaperSheetTitle => 'Enregistrer une couche';

  @override
  String get homeDiaperKindWet => 'Mouillée';

  @override
  String get homeDiaperKindDirty => 'Sale';

  @override
  String get homeDiaperKindMixed => 'Mixte';

  @override
  String get homeDiaperLabel => 'Couche';

  @override
  String get homeAmountVolumeError => 'Entrez un volume entre 1 et 500 ml';

  @override
  String get homeGenericSaveButton => 'Enregistrer';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note enregistré';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label enregistré';
  }

  @override
  String get homeTipDailyRoutine =>
      'Suivez une routine de coucher pour aider votre bébé à s\'endormir plus vite.';

  @override
  String get homeTipTummyTime =>
      'Le temps sur le ventre pendant l\'éveil renforce les muscles du cou et des épaules.';

  @override
  String get homeTipHungerCues =>
      'Répondez aux signes précoces de faim — chercher le sein et sucer ses mains précèdent les pleurs.';

  @override
  String get homeTipDimRoom =>
      'Une chambre calme et sombre la nuit aide votre bébé à distinguer le jour de la nuit.';

  @override
  String get homeTipTalkSing =>
      'Parlez et chantez souvent à votre bébé — cela développe le langage dès le premier jour.';

  @override
  String get homeTipBurping =>
      'Faites faire le rot à votre bébé à mi-repas et après chaque tétée pour réduire les gaz.';

  @override
  String get homeTipWakeWindows =>
      'Surveillez les fenêtres d\'éveil : un bébé trop fatigué a plus de mal à s\'endormir.';

  @override
  String get homeTipSkinToSkin =>
      'Le contact peau à peau apaise votre bébé et aide à réguler sa température.';

  @override
  String get homeTipSterilise =>
      'Stérilisez les biberons et lavez-vous les mains avant chaque préparation.';

  @override
  String get homeTipWetDiapers =>
      'Suivez les couches mouillées — 6 ou plus par jour indiquent généralement que bébé mange bien.';

  @override
  String get homeTipCereal =>
      'N\'ajoutez jamais de céréales dans un biberon sans l\'avis de votre pédiatre.';

  @override
  String get homeTipReadDaily =>
      'Lisez quotidiennement à votre bébé — même les nouveau-nés aiment le rythme de votre voix.';

  @override
  String get homeTipOneFoodAtATime =>
      'Proposez un seul nouvel aliment à la fois et attendez 3 jours avant le suivant.';

  @override
  String get homeTipBareCrib =>
      'Gardez le berceau vide : pas d\'oreillers, de couvertures ou de jouets pour un sommeil sûr.';

  @override
  String get bottomNavHome => 'Accueil';

  @override
  String get bottomNavCry => 'Pleurs';

  @override
  String get bottomNavQuickLog => 'Enregistrement';

  @override
  String get bottomNavReminders => 'Rappels';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber =>
      'Entrez un numéro de mobile valide à 10 chiffres';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Code envoyé au +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Entrez le code';

  @override
  String get phoneOtpLoginTitle => 'Connexion par téléphone';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Nous avons envoyé un code à 6 chiffres au +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Nous vous enverrons un code par SMS pour vérifier votre numéro.';

  @override
  String get phoneOtpMobileNumberHint => 'Numéro de mobile';

  @override
  String get phoneOtpSendCodeButton => 'Envoyer le code';

  @override
  String get phoneOtpVerifyContinueButton => 'Vérifier et continuer';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Renvoyer le code dans ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Renvoyer le code';

  @override
  String get phoneOtpChangeNumberButton => 'Changer de numéro';

  @override
  String get authEnterEmailFirst =>
      'Entrez votre email ci-dessus, puis appuyez sur Mot de passe oublié.';

  @override
  String get authResetLinkSentIfExists =>
      'Si un compte existe pour cet email, un lien de réinitialisation a été envoyé.';

  @override
  String get authResetEmailFailed =>
      'Impossible d\'envoyer l\'email de réinitialisation. Veuillez réessayer.';

  @override
  String get authYourNameLabel => 'Votre nom';

  @override
  String get authYourNameHint => 'ex: Priya Sharma';

  @override
  String get authNameRequiredError => 'Le nom est requis';

  @override
  String get authEmailAddressLabel => 'Adresse email';

  @override
  String get authEmailAddressHint => 'vous@exemple.com';

  @override
  String get authEmailRequiredError => 'L\'email est requis';

  @override
  String get authEmailInvalidError => 'Entrez un email valide';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String get authPasswordHint => 'Min. 6 caractères';

  @override
  String get authPasswordRequiredError => 'Le mot de passe est requis';

  @override
  String get authPasswordTooShortError =>
      'Le mot de passe doit contenir au moins 8 caractères';

  @override
  String get authPasswordComplexityError =>
      'Le mot de passe doit contenir une lettre et un chiffre';

  @override
  String get authForgotPasswordLink => 'Mot de passe oublié ?';

  @override
  String get authSignInButton => 'Se connecter';

  @override
  String get authSignUpButton => 'S\'inscrire';

  @override
  String get authOrContinueWith => 'ou continuer avec';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Téléphone';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Pas encore de compte ? ';

  @override
  String get authHaveAccountPrompt => 'Déjà un compte ? ';

  @override
  String get authContinueAsDemo => 'Continuer en mode démo';

  @override
  String get authGoogleSignInUnavailable =>
      'Connexion Google indisponible — configuration manquante.';

  @override
  String get authGoogleSignInFailed =>
      'Connexion Google échouée. Veuillez réessayer.';

  @override
  String get authAppleSignInFailed =>
      'Connexion Apple échouée. Veuillez réessayer.';

  @override
  String get babyDetailsPhotoPickerError =>
      'Impossible d\'ouvrir le sélecteur de photos';

  @override
  String get babyDetailsSelectDobError =>
      'Veuillez sélectionner la date de naissance de votre bébé';

  @override
  String get babyDetailsSelectGenderError =>
      'Veuillez sélectionner le sexe de votre bébé';

  @override
  String get babyDetailsDefaultBabyName => 'Votre bébé';

  @override
  String get babyDetailsSaveError =>
      'Impossible d\'enregistrer. Veuillez réessayer.';

  @override
  String get babyDetailsAppBarTitle => 'Parlez-nous de votre bébé';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Personnalisons le parcours de votre petit';

  @override
  String get babyDetailsNameLabel => 'Nom du bébé (optionnel)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Date de naissance';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Sélectionner une date';

  @override
  String get babyDetailsGenderLabel => 'Sexe';

  @override
  String get babyDetailsGenderBoy => 'Garçon';

  @override
  String get babyDetailsGenderGirl => 'Fille';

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
  String get babyDetailsDimensionsLabel => 'Mensurations';

  @override
  String get babyDetailsOptionalTag => '(optionnel)';

  @override
  String get babyDetailsHeightLabel => 'Taille';

  @override
  String get babyDetailsWeightLabel => 'Poids';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Périmètre crânien';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Enregistrer tous les détails';

  @override
  String get babyDetailsSkipButton => 'Passer pour le moment';

  @override
  String get languageChooseYourLanguageTitle => 'Choisissez votre langue';

  @override
  String get languageChangeAnytimeInSettings =>
      'Vous pouvez changer cela à tout moment dans les paramètres.';

  @override
  String get languageSearchHint => 'Rechercher des langues';

  @override
  String get languageNoLanguagesFound => 'Aucune langue trouvée';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Essayez de rechercher avec d\'autres mots-clés';

  @override
  String get languageRecommendedSectionTitle => 'RECOMMANDÉ';

  @override
  String get languageIndianLanguagesSectionTitle => 'LANGUES INDIENNES';

  @override
  String languageCountLanguages(int count) {
    return '$count langues';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'LANGUES PAR PAYS';

  @override
  String languageCountCountries(int count) {
    return '$count pays';
  }

  @override
  String get languageShowLess => 'Afficher moins';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count autres langues';
  }

  @override
  String get languageIndianLanguagesLabel => 'Langues indiennes';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count autres pays';
  }

  @override
  String get languageCountryLanguagesLabel => 'Langues par pays';

  @override
  String get languageContinueButton => 'Continuer';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'Plus de langues indiennes';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'D\'autres langues indiennes seront bientôt disponibles !';

  @override
  String get languageMoreCountriesDialogTitle => 'Plus de pays';

  @override
  String get languageMoreCountriesDialogBody =>
      'D\'autres pays seront bientôt disponibles !';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Tableau de bord';

  @override
  String get adminTabUsers => 'Utilisateurs';

  @override
  String get adminTabMessages => 'Messages';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Échantillons';

  @override
  String get adminTabTools => 'Outils';

  @override
  String get adminPanelTitle => 'Panneau d\'administration';

  @override
  String get adminNoAccessTitle => 'Pas d\'accès';

  @override
  String get adminAccessRequiredBody => 'Accès administrateur requis';

  @override
  String get adminStatTotalUsers => 'Total utilisateurs';

  @override
  String get adminStatActiveUsers => 'Utilisateurs actifs';

  @override
  String get adminStatMessages => 'Messages';

  @override
  String get adminStatCryAnalyses => 'Analyses de pleurs';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Échantillons de pleurs';

  @override
  String get adminDashboardHeading => 'Tableau de bord admin';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Vue d\'ensemble de la plateforme One Baby';

  @override
  String get adminPlatformStatsHeading => 'Statistiques de la plateforme';

  @override
  String get adminSearchUsersHint => 'Rechercher des utilisateurs…';

  @override
  String get adminFilterAll => 'Tous';

  @override
  String get adminFilterAdmins => 'Administrateurs';

  @override
  String get adminFilterUsers => 'Utilisateurs';

  @override
  String get adminFilterBanned => 'Bannis';

  @override
  String get adminNoUsersFound => 'Aucun utilisateur trouvé';

  @override
  String adminErrorWithMessage(String message) {
    return 'Erreur : $message';
  }

  @override
  String get adminDeleteUserTitle => 'Supprimer l\'utilisateur';

  @override
  String adminDeleteUserBody(String name) {
    return 'Supprimer $name ? Cette action est irréversible.';
  }

  @override
  String get adminCancelButton => 'Annuler';

  @override
  String get adminDeleteButton => 'Supprimer';

  @override
  String get adminUnknownLabel => 'Inconnu';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Banni';

  @override
  String get adminMakeAdminAction => 'Nommer admin';

  @override
  String get adminRemoveAdminAction => 'Retirer admin';

  @override
  String get adminUnbanUserAction => 'Débannir';

  @override
  String get adminBanUserAction => 'Bannir';

  @override
  String adminSelectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count messages';
  }

  @override
  String get adminSelectAction => 'Sélectionner';

  @override
  String get adminNoMessages => 'Aucun message';

  @override
  String get adminDeleteMessageTitle => 'Supprimer le message';

  @override
  String get adminDeleteMessageBody =>
      'Supprimer ce message ? Cette action est irréversible.';

  @override
  String get adminDeleteMessagesTitle => 'Supprimer les messages';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Supprimer $count messages ?';
  }

  @override
  String get adminBadgeAi => 'IA';

  @override
  String get adminBadgeUser => 'Utilisateur';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Nouveau';

  @override
  String get adminNoPrompts => 'Aucun prompt';

  @override
  String get adminEditPromptTitle => 'Modifier le prompt';

  @override
  String get adminNewPromptTitle => 'Nouveau prompt';

  @override
  String get adminNameFieldLabel => 'Nom';

  @override
  String get adminContentFieldLabel => 'Contenu';

  @override
  String get adminSaveButton => 'Enregistrer';

  @override
  String get adminDeletePromptTitle => 'Supprimer le prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Supprimer \"$name\" ?';
  }

  @override
  String get adminThisPromptFallback => 'ce prompt';

  @override
  String get adminUntitledLabel => 'Sans titre';

  @override
  String get adminBadgeActive => 'Actif';

  @override
  String adminSamplesCount(int count) {
    return '$count échantillons';
  }

  @override
  String get adminNoCrySamples => 'Aucun échantillon';

  @override
  String get adminEditSampleTitle => 'Modifier l\'échantillon';

  @override
  String get adminNewCrySampleTitle => 'Nouvel échantillon de pleurs';

  @override
  String get adminLabelFieldHint => 'Étiquette (ex: Faim)';

  @override
  String get adminAudioUrlFieldLabel => 'URL audio';

  @override
  String get adminNotesFieldLabel => 'Notes';

  @override
  String get adminDeleteSampleTitle => 'Supprimer l\'échantillon';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Supprimer \"$label\" ?';
  }

  @override
  String get adminThisSampleFallback => 'cet échantillon';

  @override
  String get adminToggleToolVisibilityBody =>
      'Basculer la visibilité des outils pour tous les utilisateurs';

  @override
  String get adminHiddenToolsSaved => 'Outils masqués enregistrés';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Échec de l\'enregistrement des outils masqués : $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analyseur de pleurs';

  @override
  String get adminDefaultToolSleepTracker => 'Suivi du sommeil';

  @override
  String get adminDefaultToolDailyTracker => 'Suivi quotidien';

  @override
  String get adminDefaultToolVaccination => 'Vaccination';

  @override
  String get adminDefaultToolReminders => 'Rappels';

  @override
  String get adminDefaultToolMemories => 'Souvenirs';

  @override
  String get adminDefaultToolCommunity => 'Communauté';

  @override
  String get adminDefaultToolSoothingSounds => 'Sons apaisants';

  @override
  String get adminDefaultToolTipsAdvice => 'Conseils et astuces';

  @override
  String get adminDefaultToolWaterTracker => 'Suivi d\'hydratation';

  @override
  String get notificationsScreenTitle => 'Notifications';

  @override
  String get notificationsTimeJustNow => 'À l\'instant';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'Il y a ${minutes}m';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'Il y a ${hours}h';
  }

  @override
  String get notificationsTimeYesterday => 'Hier';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'Il y a ${days}j';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'Il y a ${weeks}s';
  }

  @override
  String get notificationsEmptyTitle => 'Aucune notification pour l\'instant';

  @override
  String get notificationsEmptyBody =>
      'Vous êtes à jour ! Nous vous informerons des rappels, étapes clés et conseils utiles.';

  @override
  String get notificationsSetReminderButton => 'Définir un rappel';

  @override
  String get notificationsErrorTitle =>
      'Impossible de charger les notifications';

  @override
  String get notificationsErrorBody => 'Vérifiez votre connexion et réessayez.';

  @override
  String get notificationsTryAgainButton => 'Réessayer';

  @override
  String get communityScreenTitle => 'Communauté';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 mois';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 mois';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 mois';

  @override
  String get communityCategorySleep => 'Sommeil';

  @override
  String get communityLoadError => 'Impossible de charger la communauté';

  @override
  String get communityComposerHint => 'Écrivez quelque chose...';

  @override
  String get communityPostFailed => 'Publication échouée — réessayez';

  @override
  String get communityHideReplies => 'Masquer les réponses';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $count réponses de plus',
      one: 'Voir 1 réponse de plus',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Parent';

  @override
  String get communityMenuDelete => 'Supprimer la publication';

  @override
  String get communityMenuReport => 'Signaler la publication';

  @override
  String get communityMenuBlock => 'Bloquer cet utilisateur';

  @override
  String get communityDeleteConfirmTitle => 'Supprimer cette publication ?';

  @override
  String get communityReportedToast =>
      'Merci pour votre signalement. Nous allons examiner cette publication.';

  @override
  String get communityBlockedToast =>
      'Vous ne verrez plus les publications de cet utilisateur.';

  @override
  String get communityRulesTitle => 'Règles de la communauté';

  @override
  String get communityRulesBody =>
      'Cet espace est bienveillant et solidaire, pensé pour les parents. En publiant, vous acceptez de ne partager aucun contenu injurieux, haineux, sexuel ou harcelant, ni de spam. Les publications qui enfreignent ces règles sont supprimées, et vous pouvez signaler ou bloquer toute personne qui les enfreint.';

  @override
  String get communityRulesAgree => 'J\'accepte';

  @override
  String get communityPostRejected =>
      'Votre publication contient des termes qui ne sont pas autorisés ici. Modifiez-la et réessayez.';

  @override
  String get communityRetryButton => 'Réessayer';

  @override
  String get communityEmptyState =>
      'Aucune publication pour le moment. Soyez le premier à dire bonjour !';

  @override
  String get searchScreenHint => 'Rechercher outils, conseils, écrans…';

  @override
  String get searchEmptyStateTitle => 'Que recherchez-vous ?';

  @override
  String get searchEmptyStateSubtitle =>
      'Recherchez des outils, des écrans et des conseils utiles au même endroit.';

  @override
  String get searchSuggestionSleep => 'Sommeil';

  @override
  String get searchSuggestionFeed => 'Repas';

  @override
  String get searchSuggestionCry => 'Pleurs';

  @override
  String get searchSuggestionVaccine => 'Vaccin';

  @override
  String get searchSuggestionSounds => 'Sons';

  @override
  String get searchSuggestionTips => 'Conseils';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Essayez d\'autres mots-clés ou parcourez tous les outils.';

  @override
  String get searchBrowseAllToolsButton => 'Parcourir tous les outils';

  @override
  String get searchItemCryAnalyzerTitle => 'Analyseur de pleurs';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifiez la signification des pleurs';

  @override
  String get searchItemSleepTrackerTitle => 'Suivi du sommeil';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Enregistrez et surveillez chaque session de sommeil';

  @override
  String get searchItemSleepAnalysisTitle => 'Analyse du sommeil';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Graphiques et insights de vos données de sommeil';

  @override
  String get searchItemSleepPredictionTitle => 'Prédiction du sommeil';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Prédiction de la prochaine fenêtre de sommeil par IA';

  @override
  String get searchItemFeedTrackerTitle => 'Suivi des repas';

  @override
  String get searchItemFeedTrackerSubtitle => 'Suivez biberons, solides et eau';

  @override
  String get searchItemBreastfeedingTitle => 'Allaitement';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Minutez et enregistrez les sessions d\'allaitement';

  @override
  String get searchItemWaterTrackerTitle => 'Suivi d\'hydratation';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Surveillez votre hydratation quotidienne';

  @override
  String get searchItemVaccinationTitle => 'Vaccins';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendrier et suivi de vaccination';

  @override
  String get searchItemDietChartTitle => 'Tableau alimentaire';

  @override
  String get searchItemDietChartSubtitle => 'Introduction d\'aliments adaptés';

  @override
  String get searchItemMemoriesTitle => 'Souvenirs';

  @override
  String get searchItemMemoriesSubtitle => 'Capturez les moments précieux';

  @override
  String get searchItemSoundsTitle => 'Sons';

  @override
  String get searchItemSoundsSubtitle => 'Bruit blanc et berceuses';

  @override
  String get searchItemTipsHelpTitle => 'Conseils et aide';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Conseils parentaux basés sur des preuves';

  @override
  String get searchItemMythBustersTitle => 'Démystification';

  @override
  String get searchItemMythBustersSubtitle =>
      'Débusquez les mythes sur les soins bébé';

  @override
  String get searchItemHelpfulVideosTitle => 'Vidéos utiles';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Vidéos sur l\'alimentation, le sommeil et plus';

  @override
  String get searchItemReassuranceTitle => 'Réconfort';

  @override
  String get searchItemReassuranceSubtitle =>
      'Rappels doux pour les nouveaux parents';

  @override
  String get searchItemCommunityTitle => 'Communauté';

  @override
  String get searchItemCommunitySubtitle =>
      'Connectez-vous avec d\'autres parents';

  @override
  String get searchItemRemindersTitle => 'Rappels';

  @override
  String get searchItemRemindersSubtitle =>
      'Alertes personnalisées pour repas et médicaments';

  @override
  String get searchItemHealthRecordsTitle => 'Dossiers de santé';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Dossiers de santé électroniques sécurisés';

  @override
  String get searchItemMilestonesTitle => 'Étapes clés';

  @override
  String get searchItemMilestonesSubtitle => 'Célébrez chaque petit progrès';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Voir et mettre à jour vos paramètres';

  @override
  String get searchItemNotificationsTitle => 'Notifications';

  @override
  String get searchItemNotificationsSubtitle =>
      'Voir vos notifications récentes';

  @override
  String get ehrCategoryAll => 'Tous';

  @override
  String get ehrCategoryDoctorVisit => 'Visite médicale';

  @override
  String get ehrCategoryPrescription => 'Ordonnance';

  @override
  String get ehrCategoryAllergy => 'Allergie';

  @override
  String get ehrCategoryLabResults => 'Résultats de labo';

  @override
  String get ehrScreenTitle => 'Dossiers de santé';

  @override
  String get ehrScreenSubtitle =>
      'Gérez et accédez en toute sécurité à vos informations de santé';

  @override
  String get ehrAddButton => 'Ajouter';

  @override
  String get ehrDataProtectedBanner => 'Vos données sont protégées et cryptées';

  @override
  String get ehrPrivacyFooterTitle => 'Votre vie privée, notre priorité';

  @override
  String get ehrPrivacyFooterBody =>
      'Nous utilisons un cryptage standard pour garder vos informations privées et sécurisées.';

  @override
  String get ehrDeleteRecordTitle => 'Supprimer le dossier ?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Supprimer \"$title\" ? Cette action est irréversible.';
  }

  @override
  String get ehrDeleteButton => 'Supprimer';

  @override
  String get ehrAttachmentFallback => 'Pièce jointe';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Aucun dossier correspondant';

  @override
  String get ehrNoRecordsYetTitle => 'Aucun dossier de santé pour l\'instant';

  @override
  String get ehrTryDifferentFilterBody =>
      'Essayez de sélectionner un autre filtre de catégorie.';

  @override
  String get ehrEmptyStateBody =>
      'Ajoutez visites médicales, ordonnances, allergies et résultats de labo pour les avoir sous la main.';

  @override
  String get ehrAddFirstRecordButton => 'Ajouter votre premier dossier';

  @override
  String get ehrGalleryPermissionError =>
      'Impossible d\'ouvrir la galerie — vérifiez les permissions';

  @override
  String get ehrFileTooLargeError => 'Fichier trop volumineux — max 5 Mo';

  @override
  String get ehrPickDocumentError => 'Impossible de sélectionner un document';

  @override
  String get ehrTitleRequiredError => 'Veuillez ajouter un titre';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Veuillez joindre un document ou une photo pour $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nouveau dossier de santé';

  @override
  String get ehrEditRecordTitle => 'Modifier le dossier';

  @override
  String get ehrTitleFieldLabel => 'Titre';

  @override
  String get ehrTitleFieldHint => 'ex: Bilan pédiatrique';

  @override
  String get ehrCategoryFieldLabel => 'Catégorie';

  @override
  String get ehrDateFieldLabel => 'Date';

  @override
  String get ehrDetailsFieldLabel => 'Détails';

  @override
  String get ehrDetailsFieldHint => 'Notes, dosage, nom du médecin, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Pièce jointe (requise)';

  @override
  String get ehrAttachmentOptionalLabel => 'Pièce jointe (optionnelle)';

  @override
  String get ehrAttachedFileFallback => 'Fichier joint';

  @override
  String get ehrPhotoButton => 'Photo';

  @override
  String get ehrDocumentButton => 'Document';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Enregistrez un pleur et obtenez des insights IA en quelques secondes.';

  @override
  String get cryAnalyzerConsentTitle => 'Analyse de pleurs par IA';

  @override
  String get cryAnalyzerConsentBody =>
      'Nous enregistrons un court clip audio et l\'envoyons à notre serveur sécurisé, qui utilise OpenAI pour analyser le pleur.\n\n• L\'audio est traité en mémoire et jamais sauvegardé\n• Seul le résultat (ex: \"Faim\") est conservé dans votre historique\n• Vous pouvez supprimer les entrées d\'historique à tout moment';

  @override
  String get cryAnalyzerConsentCancelButton => 'Annuler';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continuer';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Repas enregistré ✓';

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
      'Proposez une tétée ou un biberon, selon les habitudes de votre bébé.';

  @override
  String get cryStepsHungry2 =>
      'Guettez les signes de faim, comme chercher le sein ou sucer ses mains.';

  @override
  String get cryStepsHungry3 =>
      'Faites faire son rot à votre bébé pendant et après le repas.';

  @override
  String get cryStepsSleepy1 =>
      'Baissez la lumière et gardez la pièce calme et silencieuse.';

  @override
  String get cryStepsSleepy2 =>
      'Tenez votre bébé contre vous et bercez-le doucement.';

  @override
  String get cryStepsSleepy3 =>
      'Couchez votre bébé sur le dos quand il somnole mais est encore éveillé.';

  @override
  String get cryStepsPain1 =>
      'Vérifiez la couche et changez-la si elle est mouillée ou sale.';

  @override
  String get cryStepsPain2 =>
      'Tenez votre bébé droit pour le rot, ou massez doucement son ventre.';

  @override
  String get cryStepsPain3 =>
      'Vérifiez qu\'il n\'a ni trop chaud ni trop froid et que ses vêtements ne serrent pas.';

  @override
  String get cryStepsAttention1 =>
      'Prenez votre bébé dans vos bras, tout contre vous.';

  @override
  String get cryStepsAttention2 =>
      'Parlez ou chantez doucement en le regardant tendrement.';

  @override
  String get cryStepsAttention3 =>
      'S\'il y a du monde ou du bruit, allez dans une pièce plus calme.';

  @override
  String get cryStepsUncertain1 =>
      'Tenez votre bébé contre vous et apaisez-le doucement.';

  @override
  String get cryStepsUncertain2 =>
      'Vérifiez l\'essentiel : couche, dernier repas et température.';

  @override
  String get cryStepsUncertain3 =>
      'Si ces pleurs vous semblent inhabituels pour votre bébé, appelez votre pédiatre.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Accès micro désactivé. Activez-le dans les paramètres pour enregistrer.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Permission micro requise.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Impossible de démarrer l\'enregistrement. Réessayez.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Trop court. Enregistrez au moins quelques secondes de pleurs.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Je n\'ai pas entendu de pleurs — rapprochez-vous de bébé et réessayez.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Erreur lors de l\'analyse. Veuillez réessayer.';

  @override
  String get cryAnalyzerGenericError =>
      'Une erreur est survenue. Veuillez réessayer.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analyse en cours…';

  @override
  String get cryAnalyzerTapToRecord => 'Appuyez pour enregistrer';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Nous sommes là pour vous aider à mieux comprendre votre bébé.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privé';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Vos données restent sûres et sécurisées';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Approuvé';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Utilisé et aimé par les parents';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analyses restantes aujourd\'hui';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Analyses récentes';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SÛR';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'MEILLEURE ESTIMATION $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BÉBÉ SEMBLE $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Le pleur n\'était pas assez clair — utilisez ceci comme point de départ et faites confiance à votre instinct.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Pourrait aussi être : $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Si ces pleurs persistent ou semblent inhabituels, faites confiance à votre instinct et contactez votre pédiatre.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Que faire maintenant';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Enregistrer le repas qui suit';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Démarrer le sommeil dans le suivi';

  @override
  String get cryAnalyzerFeedbackThanks => 'Merci pour votre retour !';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Était-ce correct ?';

  @override
  String get cryAnalyzerListenAgainButton => 'Réécouter';

  @override
  String get cryAnalyzerDoneButton => 'Terminé';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Ceci est un guide, pas un diagnostic médical. · $count restantes';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Ceci est un guide, pas un diagnostic médical.';

  @override
  String get cryAnalyzerTryAgainButton => 'Réessayer';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Ouvrir les paramètres';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'à l\'instant';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'il y a ${minutes}m';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'il y a ${hours}h';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'il y a ${days}j';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Dernier repas :';

  @override
  String get memoriesScreenTitle => 'Souvenirs';

  @override
  String get memoriesScreenSubtitle => 'Chérissez chaque petit moment ⭐';

  @override
  String get memoriesAddMemoryButton => 'Ajouter un souvenir';

  @override
  String get memoriesDeleteConfirmTitle => 'Supprimer le souvenir ?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Supprimer \"$title\" ? Cette action est irréversible.';
  }

  @override
  String get memoriesCancelButton => 'Annuler';

  @override
  String get memoriesDeleteButton => 'Supprimer';

  @override
  String get memoriesDeletedToast => 'Souvenir supprimé';

  @override
  String get memoriesDeleteFailedToast => 'Échec de la suppression';

  @override
  String get memoriesSavedToast => 'Souvenir magnifiquement enregistré !';

  @override
  String get memoriesSaveFailedToast =>
      'Impossible d\'enregistrer — vérifiez votre connexion';

  @override
  String get memoriesRetryButton => 'Réessayer';

  @override
  String get memoriesNoMemoriesYet =>
      'Aucun souvenir capturé. Appuyez ci-dessous pour commencer !';

  @override
  String get memoriesGalleryPermissionError =>
      'Impossible d\'ouvrir la galerie — vérifiez les permissions';

  @override
  String get memoriesTakePhoto => 'Prendre une photo';

  @override
  String get memoriesChooseFromGallery => 'Choisir dans la galerie';

  @override
  String get memoriesCameraError =>
      'Impossible d\'ouvrir l\'appareil photo. Vous pouvez choisir une photo dans votre galerie.';

  @override
  String get memoriesTitleRequiredError => 'Veuillez ajouter un titre';

  @override
  String get memoriesAddNewMemoryTitle => 'Ajouter un nouveau souvenir';

  @override
  String get memoriesTapToAddPhoto => 'Appuyez pour ajouter une photo';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Les photos sont stockées en toute sécurité et visibles uniquement par vous.';

  @override
  String get memoriesTitleFieldLabel => 'Titre *';

  @override
  String get memoriesTitleFieldHint => 'ex: Premier sourire, premiers pas…';

  @override
  String get memoriesNoteFieldLabel => 'Note (optionnelle)';

  @override
  String get memoriesNoteFieldHint => 'Décrivez ce moment spécial…';

  @override
  String get memoriesSaveMemoryButton => 'Enregistrer le souvenir';

  @override
  String get memoriesEmptyTitle => 'Ajoutez votre premier souvenir';

  @override
  String get memoriesEmptyBody =>
      'Appuyez sur le bouton + ci-dessus pour ajouter une photo ou vidéo.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privé et sécurisé';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Vous seul pouvez voir vos souvenirs.';

  @override
  String get memoriesFeatureBackupTitle => 'Sauvegarde auto';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Vos souvenirs sont en sécurité avec nous.';

  @override
  String get memoriesFeatureTimelineTitle => 'Chronologie des moments';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Voyez votre bébé grandir jour après jour.';

  @override
  String get memoriesSafeFooterTitle => 'Vos souvenirs sont en sécurité';

  @override
  String get memoriesSafeFooterBody =>
      'Nous gardons vos souvenirs privés et sécurisés.';

  @override
  String get userProfileUpdatedSuccess => 'Profil mis à jour avec succès !';

  @override
  String get userProfileEditTitle => 'Modifier le profil';

  @override
  String get userProfileTapToChangePhoto => 'Appuyez pour changer la photo';

  @override
  String get userProfileDisplayNameLabel => 'Nom d\'affichage';

  @override
  String get userProfileYourNameHint => 'Votre nom';

  @override
  String get userProfileEmailLabel => 'E-mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Enregistrer les modifications';

  @override
  String get userProfileEmptyNameError => 'Le nom ne peut pas être vide';

  @override
  String get userProfileSaveFailedError => 'Échec de la sauvegarde. Réessayez.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Configurez d\'abord les détails du bébé';

  @override
  String get profilePhotoUpdated => 'Photo mise à jour';

  @override
  String get profilePhotoUpdateFailed => 'Impossible de mettre à jour la photo';

  @override
  String get profileMetricWeight => 'Poids';

  @override
  String get profileMetricHeight => 'Taille';

  @override
  String get profileMetricHeadCircumference => 'Périmètre crânien';

  @override
  String get profileWeightHint => 'ex: 5.2';

  @override
  String get profileHeightHint => 'ex: 62.0';

  @override
  String get profileHeadHint => 'ex: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Mettre à jour $metric';
  }

  @override
  String get profileSignOutTitle => 'Déconnexion';

  @override
  String get profileSignOutConfirmBody => 'Êtes-vous sûr ?';

  @override
  String get profileSignOutButton => 'Se déconnecter';

  @override
  String get profileWeightLabel => 'POIDS';

  @override
  String get profileHeightLabel => 'TAILLE';

  @override
  String get profileHeadCircLabel => 'PÉRIMÈTRE CRÂNIEN';

  @override
  String get profileEditBabyDetails => 'Modifier les détails du bébé';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nom, anniversaire, mesures';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileNotificationsSubtitle => 'Alertes et sons';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileLanguageSubtitle => 'Français';

  @override
  String get profileSettings => 'Paramètres';

  @override
  String get profileSettingsSubtitle => 'Préférences générales';

  @override
  String get addReminderScreenTitle => 'Ajouter un rappel';

  @override
  String get addReminderScreenSubtitle => 'Que souhaitez-vous ajouter ?';

  @override
  String get addReminderCategoryMedicineTitle => 'Médicament';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Définir des rappels de médicaments';

  @override
  String get addReminderCategoryFeedTitle => 'Repas';

  @override
  String get addReminderCategoryFeedSubtitle => 'Définir des rappels de repas';

  @override
  String get addReminderCategorySleepTitle => 'Sommeil';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Définir des rappels de sommeil';

  @override
  String get addReminderCategoryDoctorTitle => 'Rendez-vous médical';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Définir des rappels de visite médicale';

  @override
  String get addReminderCategoryCustomTitle => 'Personnalisé';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Créer un rappel personnalisé';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Rappel personnalisé';

  @override
  String get addReminderDialogTitle => 'Ajouter un rappel';

  @override
  String get addReminderScheduleTitleLabel => 'Titre du rappel';

  @override
  String get addReminderTitleRequiredError => 'Le titre est requis';

  @override
  String get addReminderDateLabel => 'Date';

  @override
  String get addReminderTimeLabel => 'Heure';

  @override
  String get addReminderCustomNoteLabel => 'Note personnalisée (optionnelle)';

  @override
  String get addReminderCustomNoteHint => 'Donner le médicament après le repas';

  @override
  String get addReminderRepeatLabel => 'Répéter';

  @override
  String get addReminderRepeatScheduleLabel => 'Planification de répétition';

  @override
  String get addReminderRepeatTypeLabel => 'Type de répétition';

  @override
  String get addReminderRepeatNever => 'Jamais';

  @override
  String get addReminderRepeatDaily => 'Quotidien';

  @override
  String get addReminderRepeatWeekly => 'Hebdomadaire';

  @override
  String get addReminderRepeatMonthly => 'Mensuel';

  @override
  String get addReminderSaveButton => 'Enregistrer le rappel';

  @override
  String get addReminderPastTimeError =>
      'Cette heure est déjà passée — choisissez une heure future';

  @override
  String get addReminderSavedMessage => 'Rappel enregistré';

  @override
  String get addReminderSaveFailedError =>
      'Impossible d\'enregistrer le rappel — vérifiez votre connexion.';

  @override
  String get settingsScreenTitle => 'Paramètres';

  @override
  String get settingsAppBarSubtitle =>
      'Configurez les mises en page, préférences et comptes.';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsDarkModeLabel => 'Mode sombre';

  @override
  String get settingsDarkModeSubtitle =>
      'Réduisez la fatigue oculaire dans les environnements sombres.';

  @override
  String get settingsDarkModeOnToast => 'Mode sombre activé';

  @override
  String get settingsDarkModeOffToast => 'Mode sombre désactivé';

  @override
  String get settingsSectionLanguageRegion => 'Langue et région';

  @override
  String get settingsAppLanguageLabel => 'Langue de l\'application';

  @override
  String get settingsAppLanguageSubtitle =>
      'Changez la localisation et les formats régionaux.';

  @override
  String get settingsSectionPreferences => 'Préférences';

  @override
  String get settingsNotificationsLabel => 'Notifications';

  @override
  String get settingsNotificationsSubtitle =>
      'Recevez des mises à jour sur les étapes clés.';

  @override
  String get settingsMetricUnitsLabel => 'Unités métriques';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Afficher les détails de suivi en (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'À propos de l\'application';

  @override
  String get settingsAppVersionLabel => 'Version de l\'application';

  @override
  String get settingsAppVersionSubtitle => 'Version actuelle du build.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Comment nous traitons les données de votre bébé.';

  @override
  String get settingsTermsOfUseLabel => 'Conditions d\'utilisation';

  @override
  String get settingsTermsOfUseSubtitle => 'Accord d\'utilisation acceptable.';

  @override
  String get settingsSectionDangerZone => 'Zone dangereuse';

  @override
  String get settingsLogoutLabel => 'Déconnexion';

  @override
  String get settingsLogoutSubtitle => 'Déconnexion de cet appareil';

  @override
  String get settingsDeleteAccountLabel => 'Supprimer le compte';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Supprimer définitivement les détails du compte et les journaux associés.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Déconnexion';

  @override
  String get settingsLogoutDialogBody =>
      'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get settingsLogoutButton => 'Déconnexion';

  @override
  String get settingsCancelButton => 'Annuler';

  @override
  String get settingsDeleteAccountDialogTitle => 'Supprimer le compte';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Ceci supprimera définitivement votre compte et toutes vos données. Cette action est irréversible.';

  @override
  String get settingsDeleteButton => 'Supprimer';

  @override
  String get settingsDeleteAccountFailedError =>
      'Impossible de supprimer le compte. Réessayez.';

  @override
  String get settingsConfirmPasswordDialogTitle =>
      'Confirmez votre mot de passe';

  @override
  String get settingsWrongPasswordError => 'Mot de passe incorrect. Réessayez.';

  @override
  String get settingsConfirmPasswordBody =>
      'Entrez votre mot de passe pour supprimer définitivement votre compte.';

  @override
  String get settingsPasswordFieldHint => 'Mot de passe';

  @override
  String get settingsOptionsLabel => 'Options';

  @override
  String get logsScreenTitle => 'Journaux';

  @override
  String get logsScreenSubtitle => 'Tous les journaux quotidiens de votre bébé';

  @override
  String get logsCalendarTab => 'Calendrier';

  @override
  String get logsWeeklyTab => 'Hebdomadaire';

  @override
  String get logsSummaryFeeding => 'Alimentation';

  @override
  String get logsSummaryMore => 'Plus';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/jour';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/jour';
  }

  @override
  String get logsDailyLogsHeading => 'Journaux quotidiens';

  @override
  String get logsSevenDaysLabel => '7 jours';

  @override
  String get logsTodayBadge => 'Aujourd\'hui';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Changement de couche';

  @override
  String get logsKindFeedingBottle => 'Repas (Biberon)';

  @override
  String get logsKindSolidFood => 'Aliments solides';

  @override
  String get logsKindBreastfeedingLeft => 'Allaitement (G)';

  @override
  String get logsKindBreastfeedingRight => 'Allaitement (D)';

  @override
  String get logsEditFailedError =>
      'Impossible de mettre à jour l’entrée. Réessayez.';

  @override
  String get logsEditSavedMessage => 'Heure mise à jour';

  @override
  String get logsDeleteConfirmTitle => 'Supprimer cette entrée ?';

  @override
  String get logsDeleteConfirmBody =>
      'Cet enregistrement sera supprimé définitivement. Action irréversible.';

  @override
  String get logsDeleteConfirmAction => 'Supprimer';

  @override
  String get logsDeleteFailedError =>
      'Impossible de supprimer l’entrée. Réessayez.';

  @override
  String get logsKindGrowth => 'Croissance';

  @override
  String get logsKindGeneric => 'Journal';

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
  String get logsAddNewLogButton => 'Ajouter un journal';

  @override
  String get logsEmptyStateForDay => 'Aucun journal pour ce jour';

  @override
  String get sleepTrackerTitle => 'Suivi du sommeil';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Enregistrez et surveillez chaque\nfenêtre de sommeil de bébé.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Démarré à $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Enregistrement...';

  @override
  String get sleepTrackerStopTracking => 'Arrêter le suivi';

  @override
  String get sleepTrackerStartLogging => 'Démarrer le suivi du sommeil';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sommeil enregistré : ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Impossible d\'enregistrer — vérifiez votre connexion.';

  @override
  String get sleepTrackerTotalTrackedToday =>
      'Sommeil total suivi aujourd\'hui';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count journaux';
  }

  @override
  String get sleepTrackerTodaysHistory =>
      'Historique du sommeil d\'aujourd\'hui';

  @override
  String get sleepTrackerNoEntriesToday =>
      'Aucune entrée de sommeil aujourd\'hui';

  @override
  String get sleepTrackerErrorLoadingData => 'Erreur de chargement des données';

  @override
  String get sleepAnalysisTitle => 'Analyse du sommeil';

  @override
  String get sleepAnalysisSubtitle =>
      'Suivez les habitudes de sommeil de votre bébé';

  @override
  String get sleepAnalysisEmptyTitle => 'Aucune donnée de sommeil';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Enregistrez une sieste pour voir vos habitudes';

  @override
  String get sleepAnalysisPerDayTitle => 'Sommeil par jour';

  @override
  String get sleepAnalysisLast7Days => '7 derniers jours';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Répartition quotidienne';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Suivez vos habitudes de sommeil';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Moy/Jour';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total siestes';

  @override
  String get sleepAnalysisLongestLabel => 'Plus longue';

  @override
  String get sleepAnalysisTodayLabel => 'Aujourd\'hui';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestes',
      one: '1 sieste',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Aucun rappel synchronisé';

  @override
  String get remindersSyncErrorBody =>
      'Vous pouvez toujours ajouter des rappels — appuyez sur + pour en créer un.';

  @override
  String get remindersRetryButton => 'Réessayer';

  @override
  String get remindersAddReminderButton => 'Ajouter un rappel';

  @override
  String get remindersNextReminderLabel => 'Rappel suivant';

  @override
  String get remindersCouldNotMarkDone => 'Impossible de marquer comme fait';

  @override
  String get remindersDoneButton => 'Fait';

  @override
  String get remindersTodaySectionTitle => 'Aujourd\'hui';

  @override
  String get remindersEmptyStateTitle => 'Aucun rappel pour l\'instant';

  @override
  String get remindersEmptyStateBody =>
      'Ajoutez repas, sommeil, médicaments et visites médicales';

  @override
  String get remindersAddFirstReminderButton => 'Ajouter votre premier rappel';

  @override
  String get remindersCouldNotUpdate => 'Impossible de mettre à jour le rappel';

  @override
  String get remindersUpcomingScheduleHeading => 'Programme à venir';

  @override
  String get remindersCompletedTasksHeading => 'Tâches terminées';

  @override
  String get remindersDeleteDialogTitle => 'Supprimer le rappel ?';

  @override
  String get remindersDeleteButton => 'Supprimer';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Aujourd\'hui • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Demain • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Tableau alimentaire';

  @override
  String get dietChartAppBarSubtitle => 'Repas sains pour chaque étape';

  @override
  String get dietChartStage0To4Label => '0–4 mois';

  @override
  String get dietChartStage0To4Title => 'Lait uniquement';

  @override
  String get dietChartStage0To4Feed1 => 'Allaitement à la demande';

  @override
  String get dietChartStage0To4Feed2 => 'Lait infantile à la demande';

  @override
  String get dietChartStage0To4Feed3 => '8 à 12 repas par 24h';

  @override
  String get dietChartStage0To4Tip =>
      'Les nouveau-nés ont de petits estomacs. Des repas fréquents les aident à grandir.';

  @override
  String get dietChartStage4To6Label => '4–6 mois';

  @override
  String get dietChartStage4To6Title =>
      'Surveillez la préparation\naux solides';

  @override
  String get dietChartStage4To6Feed1 => 'Le lait reste l\'aliment principal';

  @override
  String get dietChartStage4To6Feed2 =>
      'Vous pouvez introduire des aliments à ingrédient unique';

  @override
  String get dietChartStage4To6Feed3 =>
      'Proposez de petites quantités, 1 à 2 fois par jour';

  @override
  String get dietChartStage4To6AvoidCereals => 'Céréales avant la préparation';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Lait de vache';

  @override
  String get dietChartStage4To6Tip =>
      'Signes : bon contrôle de la tête, s\'assoit avec soutien, intérêt pour la nourriture.';

  @override
  String get dietChartStage6To8Label => '6–8 mois';

  @override
  String get dietChartStage6To8Title => 'Premiers aliments';

  @override
  String get dietChartStage6To8Feed1 => 'Purées de fruits et légumes';

  @override
  String get dietChartStage6To8Feed2 =>
      'Aliments riches en fer comme lentilles ou céréales';

  @override
  String get dietChartStage6To8Feed3 =>
      'Continuez l\'allaitement ou le lait infantile';

  @override
  String get dietChartStage6To8Tip =>
      'Introduisez un aliment à la fois et attendez 3 jours avant le suivant.';

  @override
  String get dietChartStage8To12Label => '8–12 mois';

  @override
  String get dietChartStage8To12Title => 'Aliments à manger avec les doigts';

  @override
  String get dietChartStage8To12Feed1 =>
      'Aliments mous à manger avec les doigts';

  @override
  String get dietChartStage8To12Feed2 => 'Œufs, yaourt, fromage frais';

  @override
  String get dietChartStage8To12Feed3 => 'Aliments familiaux sans épices';

  @override
  String get dietChartStage8To12Tip =>
      'Encouragez l\'auto-alimentation pour améliorer la motricité.';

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
  String get dietChartAvoidWater => 'Eau';

  @override
  String get dietChartAvoidJuice => 'Jus';

  @override
  String get dietChartAvoidSolids => 'Solides';

  @override
  String get dietChartAvoidHoney => 'Miel';

  @override
  String get dietChartAvoidSalt => 'Sel';

  @override
  String get dietChartAvoidSugar => 'Sucre';

  @override
  String get dietChartAvoidWholeNuts => 'Noix entières';

  @override
  String get dietChartAvoidPopcorn => 'Pop-corn';

  @override
  String get dietChartAvoidWholeGrapes => 'Raisins entiers';

  @override
  String get dietChartAvoidHardFoods => 'Aliments durs';

  @override
  String get dietChartMealPlannerTitle => 'Planificateur de repas';

  @override
  String get dietChartMealPlannerSubtitle => 'Planifiez les repas';

  @override
  String get dietChartToggleDaily => 'Quotidien';

  @override
  String get dietChartToggleWeekly => 'Hebdomadaire';

  @override
  String get dietChartColumnTime => 'Heure';

  @override
  String get dietChartColumnMeal => 'Repas';

  @override
  String get dietChartColumnFood => 'Aliment';

  @override
  String get dietChartColumnQuantity => 'Quantité';

  @override
  String get dietChartColumnAction => 'Action';

  @override
  String get dietChartAddMealButton => 'Ajouter un repas';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Petit-déjeuner';

  @override
  String get dietChartMealSnack => 'Collation';

  @override
  String get dietChartMealLunch => 'Déjeuner';

  @override
  String get dietChartMealDinner => 'Dîner';

  @override
  String get dietChartFoodBananaPuree => 'Purée de banane';

  @override
  String get dietChartFoodApplePuree => 'Purée de pomme';

  @override
  String get dietChartFoodRiceCereal => 'Céréales de riz';

  @override
  String get dietChartFoodPearPuree => 'Purée de poire';

  @override
  String get dietChartFoodMashedVegetables => 'Purée de légumes';

  @override
  String get dietChartQty2Tbsp => '2 c. à soupe';

  @override
  String get dietChartQty3Tbsp => '3 c. à soupe';

  @override
  String get dietChartAddMealTitle => 'Ajouter un repas';

  @override
  String get dietChartEditMealTitle => 'Modifier le repas';

  @override
  String get dietChartTimeFieldLabel => 'Heure (ex: 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Repas (ex: Collation)';

  @override
  String get dietChartFoodFieldLabel => 'Aliment';

  @override
  String get dietChartQuantityFieldLabel => 'Quantité';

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
      'La bande colorée montre les 15e à 85e percentiles des normes de croissance de l\'enfant de l\'OMS (2006) — la plupart des bébés se situent à l\'intérieur. C\'est un outil de suivi, pas un diagnostic — votre pédiatre reste le meilleur guide pour la croissance de votre bébé.';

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
  String get dietChartDefaultMealName => 'Repas';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Supprimé $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Annuler';

  @override
  String get dietChartNowBadge => 'MAINTENANT';

  @override
  String get dietChartWhatToFeedLabel => 'Quoi donner';

  @override
  String get dietChartAvoidLabel => 'À éviter';

  @override
  String get dietChartUniqueBabyTitle => 'Chaque bébé est unique';

  @override
  String get dietChartUniqueBabyBody =>
      'Suivez les signes de votre bébé et consultez votre pédiatre.';

  @override
  String get soundsAppBarTitle => 'Sons et berceuses';

  @override
  String get soundsAppBarSubtitle => 'Calmez votre bébé. Doucement.';

  @override
  String get soundsTabAllSounds => 'Tous les sons';

  @override
  String get soundsTabFavorites => 'Favoris';

  @override
  String get soundsNoFavoritesYet => 'Aucun favori ajouté.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Impossible de lire $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Audio ambiant';

  @override
  String get soundsSleepTimerLabel => 'Minuteur de sommeil';

  @override
  String get soundsSleepChipOff => 'Désactivé';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Arrêter';

  @override
  String get soundNameAbcdSong => 'Chanson ABC';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Berceuse de Brahms';

  @override
  String get soundNameCalmingRain => 'Pluie apaisante';

  @override
  String get soundNameHeadShoulders => 'Tête, épaules, genoux et pieds';

  @override
  String get soundNameHeartbeat => 'Battements de cœur';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Bourdonnement';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'Si tu as de la joie';

  @override
  String get soundNameIncyWincySpider => 'L\'araignée Gipsy';

  @override
  String get soundNameLowPinkNoise => 'Bruit rose grave';

  @override
  String get soundNameLullaby => 'Berceuse';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Dans la ferme de Mathurin';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Un, deux, mets tes chaussures';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Pluie relaxante';

  @override
  String get soundNameRockABye => 'Fais dodo Colas';

  @override
  String get soundNameRowRowRowYourBoat => 'Rame, rame sur ton bateau';

  @override
  String get soundNameSoftBrownNoise => 'Bruit brun doux';

  @override
  String get soundNameSoftLullabySpanish => 'Berceuse douce (Espagnol)';

  @override
  String get soundNameSoothingOceanWaves => 'Vagues apaisantes';

  @override
  String get soundNameTheForestIsDreaming => 'La forêt rêve';

  @override
  String get soundNameTwinkleTwinkle => 'Twinkle Twinkle Little Star';

  @override
  String get soundNameWheelsOnTheBus => 'Les roues de l\'autobus';

  @override
  String get soundNameWhiteNoise => 'Bruit blanc';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Trop court pour être enregistré — sommeil ignoré';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sommeil enregistré · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'démarré à $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'fenêtre passée — proposez le sommeil maintenant';

  @override
  String get sleepPredictionSleepingNowLabel => 'DORT MAINTENANT';

  @override
  String get sleepPredictionBedtimeLabel => 'HEURE DU COUCHER';

  @override
  String get sleepPredictionNextNapLabel => 'PROCHAINE SIESTE';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'dans $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Meilleure fenêtre : $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Programme de sommeil';

  @override
  String get sleepPredictionLearningEllipsis => 'Apprentissage…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence confiance';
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
      'Il s\'agit d\'une orientation, pas d\'un avis médical. Chaque bébé est différent — suivez les signaux de votre bébé et parlez-en à votre pédiatre en cas d\'inquiétude sur le sommeil.';

  @override
  String get sleepConfidenceHighBadge => 'Confiance élevée';

  @override
  String get sleepConfidenceMediumBadge => 'Confiance moyenne';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Prochaine sieste : $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Heure du coucher : $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Sieste bientôt 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Coucher bientôt 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'La fenêtre de sommeil de bébé s\'ouvre vers $time — commencez à calmer l\'ambiance.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Dort ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min fenêtre d\'éveil (personnalisée)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min fenêtre d\'éveil';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Dernier éveil';

  @override
  String get sleepPredictionCompletedLabel => 'Terminé';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Heure du coucher';

  @override
  String get sleepPredictionNextNapTileTitle => 'Prochaine sieste';

  @override
  String get sleepPredictionNowLabel => 'Maintenant';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Dans $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Sieste suivante';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimé';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basé sur les normes d\'âge — enregistrez les siestes pendant 3-5 jours pour personnaliser.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Considérez ceci comme une météo — surveillez les signes de fatigue : frottement des yeux, bâillements.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Temps d\'éveil';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Dort — minuteur d\'éveil en pause';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min sur $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bébé dort — appuyez sur Arrêter au réveil';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Enregistrez un sommeil pour commencer le suivi';

  @override
  String get sleepPredictionStatusOvertired =>
      'Fenêtre passée — bébé peut être trop fatigué';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Bébé pourrait être fatigué bientôt';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Bébé devrait être confortablement éveillé';

  @override
  String get sleepPredictionTodaysTimelineTitle =>
      'Chronologie d\'aujourd\'hui';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Aucun sommeil enregistré aujourd\'hui — démarrez une sieste.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Sieste $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Éveillé';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Prochaine sieste (prédite)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Surveillez les bâillements et frottements d\'yeux — le vrai signal est le bébé, pas l\'horloge.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Enregistrez plus de siestes pour améliorer la précision';

  @override
  String get sleepPredictionLogASleepButton => 'Enregistrer un sommeil';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Dort ${minutes}m — appuyez pour arrêter & enregistrer';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Démarrer le sommeil maintenant';

  @override
  String get sleepPredictionSomethingWentWrong => 'Une erreur est survenue';

  @override
  String get bfScreenTitle => 'Allaitement';

  @override
  String get bfSessionInProgress => 'Session en cours...';

  @override
  String get bfTrackNursingSessions => 'Suivez les sessions d\'allaitement.';

  @override
  String get bfLogAndStopButton => 'Enregistrer & Arrêter';

  @override
  String get bfStartSessionButton => 'Démarrer la session';

  @override
  String get bfSelectSideLabel => 'Sélectionner le côté';

  @override
  String get bfSideLeft => 'Gauche';

  @override
  String get bfSideRight => 'Droite';

  @override
  String get bfSideBoth => 'Les deux';

  @override
  String get bfAddNotesHint => 'Ajouter des notes...';

  @override
  String get bfTodaysSessionsHeading => 'Sessions d\'aujourd\'hui';

  @override
  String bfSideLabel(String side) {
    return 'Côté $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Erreur de chargement';

  @override
  String get bfSaveError =>
      'Impossible d\'enregistrer — vérifiez votre connexion.';

  @override
  String get mythBustersTitle => 'Démystification';

  @override
  String get mythBustersSubtitle =>
      'Appuyez sur un mythe pour révéler la vérité.';

  @override
  String get mythBustersMythBadge => 'MYTHE';

  @override
  String get mythBustersFactBadge => 'RÉALITÉ';

  @override
  String get mythCategoryFeeding => 'Alimentation';

  @override
  String get mythCategoryCrying => 'Pleurs';

  @override
  String get mythCategorySleep => 'Sommeil';

  @override
  String get mythCategoryHealth => 'Santé';

  @override
  String get mythCategoryDevelopment => 'Développement';

  @override
  String get mythBuster1Myth =>
      'On devrait donner du miel aux bébés pour les coliques ou le goût.';

  @override
  String get mythBuster1Fact =>
      'Le miel ne doit JAMAIS être donné aux bébés de moins de 12 mois. Il peut contenir des spores de botulisme, une maladie mortelle.';

  @override
  String get mythBuster2Myth =>
      'Donner de l\'eau aide à hydrater le bébé, surtout par temps chaud.';

  @override
  String get mythBuster2Fact =>
      'Les bébés de moins de 6 mois obtiennent toute l\'hydratation nécessaire du lait maternel ou infantile.';

  @override
  String get mythBuster3Myth =>
      'Les bébés nourris au lait infantile dorment mieux que les bébés allaités.';

  @override
  String get mythBuster3Fact =>
      'Les bébés allaités se réveillent plus souvent car le lait maternel se digère plus vite — c\'est biologiquement normal.';

  @override
  String get mythBuster4Myth =>
      'Laisser pleurer son bébé dès la naissance enseigne l\'indépendance.';

  @override
  String get mythBuster4Fact =>
      'Les nouveau-nés sont neurologiquement incapables de s\'auto-apaiser avant 4-6 mois.';

  @override
  String get mythBuster5Myth => 'Si votre bébé pleure, il doit avoir faim.';

  @override
  String get mythBuster5Fact =>
      'La faim n\'est qu\'une raison parmi d\'autres : fatigue, besoin de contact, couche sale, etc.';

  @override
  String get mythBuster6Myth =>
      'Les bébés devraient faire leurs nuits à 3 mois.';

  @override
  String get mythBuster6Fact =>
      'Les réveils nocturnes sont biologiquement normaux durant la première année.';

  @override
  String get mythBuster7Myth =>
      'Un bain chaud avant le coucher fera toujours dormir votre bébé.';

  @override
  String get mythBuster7Fact =>
      'Le bain peut stimuler certains bébés au lieu de les apaiser. Observez votre bébé.';

  @override
  String get mythBuster8Myth =>
      'La poussée dentaire cause une forte fièvre et de la diarrhée.';

  @override
  String get mythBuster8Fact =>
      'La poussée dentaire peut causer une légère hausse de température, mais pas de fièvre élevée ni de diarrhée.';

  @override
  String get mythBuster9Myth =>
      'Mettre du kajal (kohl) dans les yeux du bébé est traditionnel et sûr.';

  @override
  String get mythBuster9Fact =>
      'Le kajal contient du plomb, qui cause des dommages neurologiques irréversibles.';

  @override
  String get mythBuster10Myth =>
      'Les trotteurs aident les bébés à apprendre à marcher plus vite.';

  @override
  String get mythBuster10Fact =>
      'Les trotteurs retardent en fait la marche et sont dangereux.';

  @override
  String get mythBuster11Myth =>
      'Exposer un bébé à deux langues le perturbe et retarde la parole.';

  @override
  String get mythBuster11Fact =>
      'La recherche montre que l\'exposition bilingue ne cause pas de retard de langage.';

  @override
  String get mythBuster12Myth =>
      'Masser un bébé avec de l\'huile étire les membres et les rend plus forts.';

  @override
  String get mythBuster12Fact =>
      'Le massage doux est bénéfique, mais forcer l\'étirement des membres peut causer des fractures.';

  @override
  String get mythBuster13Myth =>
      'Le colostrum (premier lait) est sale et doit être jeté.';

  @override
  String get mythBuster13Fact =>
      'Le colostrum est le lait le plus précieux, riche en anticorps. Ne le jetez jamais.';

  @override
  String get mythBuster14Myth =>
      'Donner de l\'eau sucrée ou du janam ghutti à un nouveau-né est une tradition saine.';

  @override
  String get mythBuster14Fact =>
      'Rien ne doit être donné avant le lait maternel ou infantile durant les 6 premiers mois.';

  @override
  String get mythBuster15Myth =>
      'Commencer les solides tôt aide le bébé à faire ses nuits.';

  @override
  String get mythBuster15Fact =>
      'Les solides avant 6 mois n\'améliorent pas le sommeil et augmentent les risques d\'allergies.';

  @override
  String get mythBuster16Myth =>
      'Raser la tête du bébé fait pousser les cheveux plus épais.';

  @override
  String get mythBuster16Fact =>
      'L\'épaisseur des cheveux est génétique. Le rasage n\'a aucun effet sur la qualité future.';

  @override
  String get mythBuster17Myth =>
      'Un bébé avec de la fièvre doit être bien couvert pour \"transpirer\".';

  @override
  String get mythBuster17Fact =>
      'Couvrir un bébé fiévreux est dangereux car cela augmente la température corporelle.';

  @override
  String get mythBuster18Myth =>
      'Le talc garde le bébé au sec et prévient les éruptions.';

  @override
  String get mythBuster18Fact =>
      'Le talc peut endommager les poumons du bébé. Utilisez plutôt une crème barrière.';

  @override
  String get mythBuster19Myth => 'Tenir votre bébé trop souvent va le gâter.';

  @override
  String get mythBuster19Fact =>
      'On ne peut pas gâter un bébé avec de l\'affection. Le contact sécurise le bébé.';

  @override
  String get mythBuster20Myth =>
      'Laisser un bébé se tenir debout sur vos genoux cause des jambes arquées.';

  @override
  String get mythBuster20Fact =>
      'Les jambes arquées sont normales chez les bébés et se redressent naturellement.';

  @override
  String get historyScreenTitle => 'Historique';

  @override
  String get historyScreenSubtitle => 'Toutes vos activités suivies';

  @override
  String get historyDateToday => 'Aujourd\'hui';

  @override
  String get historyDateYesterday => 'Hier';

  @override
  String get historyNoEntriesYet => 'Aucune entrée pour l\'instant';

  @override
  String get historyStartTrackingPrompt =>
      'Commencez le suivi pour voir l\'activité ici';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Échec du chargement';

  @override
  String get historyRetryButton => 'Réessayer';

  @override
  String get historyTypeFeed => 'Repas';

  @override
  String get historyTypeBreastfeed => 'Allaitement';

  @override
  String get historyTypeBreastLeft => 'Sein (G)';

  @override
  String get historyTypeBreastRight => 'Sein (D)';

  @override
  String get historyTypeBottle => 'Biberon';

  @override
  String get historyTypeSolidFood => 'Solides';

  @override
  String get historyTypePump => 'Tire-lait';

  @override
  String get historyTypeDiaper => 'Couche';

  @override
  String get historyTypeSleep => 'Sommeil';

  @override
  String get historyTypeWater => 'Eau';

  @override
  String get historyTypeTemperature => 'Température';

  @override
  String get historyTypeGrowth => 'Croissance';

  @override
  String get historyTypeActivity => 'Activité';

  @override
  String historyMlBottle(String ml) {
    return 'Biberon ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Aliments solides';

  @override
  String get historyLeftSide => 'Côté gauche';

  @override
  String get historyRightSide => 'Côté droit';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml tiré';
  }

  @override
  String get historyPumped => 'Tiré';

  @override
  String historySideLabel(String side) {
    return 'Côté $side';
  }

  @override
  String get historySleepSession => 'Session de sommeil';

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
    return '$celsius°C — Fièvre';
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
  String get helpTipsAppBarTitle => 'Aide et conseils';

  @override
  String get helpTipsAppBarSubtitle => 'Guide doux pour les\n12 premiers mois.';

  @override
  String get helpTipsSearchHint => 'Rechercher des conseils...';

  @override
  String get helpTipsCategoryAll => 'Tous';

  @override
  String get helpTipsCategoryFeeding => 'Alimentation';

  @override
  String get helpTipsCategorySleep => 'Sommeil';

  @override
  String get helpTipsCategoryCrying => 'Pleurs';

  @override
  String get helpTipsCategoryGrowth => 'Croissance';

  @override
  String get helpTipsCategoryCare => 'Soins';

  @override
  String get helpTipsMostPopularSectionTitle => 'Les plus populaires';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Essentiels du sommeil';

  @override
  String get helpTipsViewAllLink => 'Voir tout ›';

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
      'Conseils généraux uniquement — suivez toujours l\'avis de votre pédiatre.';

  @override
  String get helpTipsCard1Title => 'Alimentation';

  @override
  String get helpTipsCard1Subtitle => 'Alimentation de 0 à 12 mois.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 mois : lait maternel ou infantile uniquement.';

  @override
  String get helpTipsCard1Point2 =>
      'Nouveau-nés : 8–12 repas par jour à la demande.';

  @override
  String get helpTipsCard1Point3 => 'Vers 6 mois : début des solides.';

  @override
  String get helpTipsCard1Point4 => 'Premiers aliments : purées riches en fer.';

  @override
  String get helpTipsCard1Point5 => '6–9 mois : 2–3 repas solides par jour.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 mois : aliments à manger avec les doigts.';

  @override
  String get helpTipsCard1Point7 => 'Évitez le miel avant 1 an.';

  @override
  String get helpTipsCard2Title => 'Allergies';

  @override
  String get helpTipsCard2Subtitle => 'Introduction des allergènes.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduisez les allergènes un par un dès 6 mois.';

  @override
  String get helpTipsCard2Point2 => 'L\'introduction précoce est protectrice.';

  @override
  String get helpTipsCard2Point3 =>
      'Proposez le matin pour surveiller les réactions.';

  @override
  String get helpTipsCard2Point4 =>
      'Attendez 2–3 jours entre chaque nouvel allergène.';

  @override
  String get helpTipsCard2Point5 =>
      'Signes de réaction : éruption, vomissements — appelez le médecin.';

  @override
  String get helpTipsCard2Point6 => 'Difficulté à respirer = urgence.';

  @override
  String get helpTipsCard2Point7 =>
      'Continuez à proposer les allergènes régulièrement.';

  @override
  String get helpTipsCard3Title => 'Allaitement';

  @override
  String get helpTipsCard3Subtitle => 'Prise du sein, production, sevrage.';

  @override
  String get helpTipsCard3Point1 => 'Bonne prise : bouche grande ouverte.';

  @override
  String get helpTipsCard3Point2 =>
      'L\'allaitement ne doit pas être douloureux.';

  @override
  String get helpTipsCard3Point3 => 'Production à la demande.';

  @override
  String get helpTipsCard3Point4 => 'Pics de croissance : normal.';

  @override
  String get helpTipsCard3Point5 =>
      'Couches mouillées = signe de bonne hydratation.';

  @override
  String get helpTipsCard3Point6 =>
      'Stockage lait : 4h ambiant, 4j frigo, 6m congélateur.';

  @override
  String get helpTipsCard3Point7 => 'Sevrage graduel.';

  @override
  String get helpTipsCard4Title => 'Lait infantile';

  @override
  String get helpTipsCard4Subtitle => 'Choix, mélange, stockage.';

  @override
  String get helpTipsCard4Point1 =>
      'Tout lait infantile enrichi en fer convient.';

  @override
  String get helpTipsCard4Point2 => 'Suivez le ratio eau/poudre exact.';

  @override
  String get helpTipsCard4Point3 => 'Utilisez de l\'eau sûre.';

  @override
  String get helpTipsCard4Point4 =>
      'Jetez le lait après 1h à température ambiante.';

  @override
  String get helpTipsCard4Point5 => 'Biberons préparés : 24h au frigo.';

  @override
  String get helpTipsCard4Point6 => 'Biberon à rythme régulé.';

  @override
  String get helpTipsCard4Point7 =>
      'Consultez le médecin avant de changer de marque.';

  @override
  String get helpTipsCard5Title => 'Sommeil';

  @override
  String get helpTipsCard5Subtitle => 'Horaires et sécurité.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC du sommeil : Seul, sur le Dos, dans un berceau.';

  @override
  String get helpTipsCard5Point2 => 'Berceau vide.';

  @override
  String get helpTipsCard5Point3 => 'Nouveau-nés : 14–17h de sommeil.';

  @override
  String get helpTipsCard5Point4 => 'Surveillez les fenêtres d\'éveil.';

  @override
  String get helpTipsCard5Point5 => 'Routine de coucher constante.';

  @override
  String get helpTipsCard5Point6 => 'Réveils nocturnes normaux.';

  @override
  String get helpTipsCard5Point7 => 'Partage de chambre (pas de lit).';

  @override
  String get helpTipsCard6Title => 'Comprendre les pleurs';

  @override
  String get helpTipsCard6Subtitle => 'Types de pleurs et apaisement.';

  @override
  String get helpTipsCard6Point1 => 'Pleurs de faim : rythmiques.';

  @override
  String get helpTipsCard6Point2 =>
      'Checklist : faim, couche, fatigue, température, confort.';

  @override
  String get helpTipsCard6Point3 =>
      '5 S : emmailloter, position latérale, chuchoter, bercer, succion.';

  @override
  String get helpTipsCard6Point4 => 'Pleurs du soir : normaux.';

  @override
  String get helpTipsCard6Point5 => 'Coliques : passent avec le temps.';

  @override
  String get helpTipsCard6Point6 => 'Prenez une pause si besoin.';

  @override
  String get helpTipsCard6Point7 =>
      'Pleurs inhabituels ? Contactez le pédiatre.';

  @override
  String get helpTipsCard7Title => 'Croissance';

  @override
  String get helpTipsCard7Subtitle => 'Poids, taille, périmètre crânien.';

  @override
  String get helpTipsCard7Point1 =>
      'Reprise du poids de naissance en 2 semaines.';

  @override
  String get helpTipsCard7Point2 => 'Courbe de croissance personnelle.';

  @override
  String get helpTipsCard7Point3 => 'Suivi à chaque visite.';

  @override
  String get helpTipsCard7Point4 =>
      'Pics de croissance : 3 sem, 6 sem, 3 mois, 6 mois.';

  @override
  String get helpTipsCard7Point5 => 'Étapes clés : larges plages normales.';

  @override
  String get helpTipsCard7Point6 => 'Enregistrez les mesures.';

  @override
  String get helpTipsCard7Point7 =>
      'Discutez des changements de percentile avec le médecin.';

  @override
  String get helpTipsCard8Title => 'Poussée dentaire';

  @override
  String get helpTipsCard8Subtitle => 'Signes et apaisement.';

  @override
  String get helpTipsCard8Point1 => 'Première dent : 4–10 mois.';

  @override
  String get helpTipsCard8Point2 =>
      'Signes : bave, mastication, gencives gonflées.';

  @override
  String get helpTipsCard8Point3 => 'Fièvre/diarrhée = pas la dentition.';

  @override
  String get helpTipsCard8Point4 => 'Anneau de dentition froid.';

  @override
  String get helpTipsCard8Point5 => 'Évitez les gels de dentition.';

  @override
  String get helpTipsCard8Point6 => 'Brossage dès la première dent.';

  @override
  String get helpTipsCard9Title => 'Bain et peau';

  @override
  String get helpTipsCard9Subtitle => 'Fréquence et soins.';

  @override
  String get helpTipsCard9Point1 => '2–3 bains par semaine suffisent.';

  @override
  String get helpTipsCard9Point2 =>
      'Bain à l\'éponge jusqu\'à la chute du cordon.';

  @override
  String get helpTipsCard9Point3 => 'Température : 37–38°C.';

  @override
  String get helpTipsCard9Point4 => 'Ne jamais laisser seul.';

  @override
  String get helpTipsCard9Point5 => 'Hydratant sans parfum.';

  @override
  String get helpTipsCard9Point6 => 'Acné du nourrisson : normal.';

  @override
  String get helpTipsCard10Title => 'Couches';

  @override
  String get helpTipsCard10Subtitle => 'Fréquence et éruptions.';

  @override
  String get helpTipsCard10Point1 => '6–10 changements par jour.';

  @override
  String get helpTipsCard10Point2 => 'Changez après chaque selle.';

  @override
  String get helpTipsCard10Point3 => 'Temps sans couche quotidien.';

  @override
  String get helpTipsCard10Point4 => 'Crème à l\'oxyde de zinc.';

  @override
  String get helpTipsCard10Point5 => 'Éruption persistante = médecin.';

  @override
  String get helpTipsCard10Point6 => 'Essuyez de l\'avant vers l\'arrière.';

  @override
  String get helpTipsCard11Title => 'Temps sur le ventre';

  @override
  String get helpTipsCard11Subtitle => 'Développement moteur.';

  @override
  String get helpTipsCard11Point1 => 'Dès le premier jour : 2–3 min.';

  @override
  String get helpTipsCard11Point2 => '15–30 min au total par jour à 2–3 mois.';

  @override
  String get helpTipsCard11Point3 =>
      'Si bébé n\'aime pas : essayez sur votre poitrine.';

  @override
  String get helpTipsCard11Point4 => 'Parler et chanter = meilleur jouet.';

  @override
  String get helpTipsCard11Point5 => 'Motifs contrastés.';

  @override
  String get helpTipsCard11Point6 => 'Pas d\'écran avant 18 mois.';

  @override
  String get helpTipsCard12Title => 'Quand appeler le médecin';

  @override
  String get helpTipsCard12Subtitle => 'Signaux d\'alerte.';

  @override
  String get helpTipsCard12Point1 => 'Fièvre ≥ 38°C avant 3 mois : immédiat.';

  @override
  String get helpTipsCard12Point2 => 'Difficulté à respirer = urgence.';

  @override
  String get helpTipsCard12Point3 => 'Signes de déshydratation.';

  @override
  String get helpTipsCard12Point4 => 'Refus de manger ou vomissements.';

  @override
  String get helpTipsCard12Point5 => 'Bébé mou ou pleurs inconsolables.';

  @override
  String get helpTipsCard12Point6 => 'Éruption qui ne blanchit pas.';

  @override
  String get helpTipsCard12Point7 => 'Faites confiance à votre instinct.';

  @override
  String get helpfulVideosScreenTitle => 'Vidéos utiles';

  @override
  String get helpfulVideosSubtitle => 'Sujets YouTube pour nouveaux parents';

  @override
  String get helpfulVideosWatchOnYoutube => 'Regarder sur YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Impossible d\'ouvrir YouTube.';

  @override
  String get helpfulVideosUnableToConnect => 'Impossible de se connecter.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Allaitement';

  @override
  String get helpfulVideosGoodLatchTitle => 'Comment bien prendre le sein';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guide étape par étape pour une bonne prise du sein.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Augmenter la production de lait';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Conseils pour booster la production.';

  @override
  String get helpfulVideosPositionsTitle => 'Positions d\'allaitement';

  @override
  String get helpfulVideosPositionsDescription =>
      'Trouvez la position la plus confortable.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Tirer et stocker le lait';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Guide d\'utilisation du tire-lait et stockage.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Massage bébé';

  @override
  String get helpfulVideosIndianMassageTitle => 'Massage traditionnel indien';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Technique traditionnelle pour le lien et la croissance.';

  @override
  String get helpfulVideosColicMassageTitle => 'Massage pour les coliques';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Mouvements doux pour soulager les gaz.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'Massage complet du corps';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Routine de la tête aux pieds.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Sommeil';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Routine de coucher';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Créer une routine apaisante.';

  @override
  String get helpfulVideosSafeSleepTitle => 'Sommeil sûr';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Recommandations pour prévenir la MSN.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'Comprendre les fenêtres d\'éveil';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Prévenir la fatigue excessive.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Méthodes d\'apprentissage du sommeil';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Aperçu des différentes approches.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Apaiser les pleurs';

  @override
  String get helpfulVideosFiveSTitle => 'Les 5 S de Harvey Karp';

  @override
  String get helpfulVideosFiveSDescription =>
      'Méthode prouvée pour calmer un nouveau-né.';

  @override
  String get helpfulVideosSwaddleTitle => 'Comment emmailloter';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Technique correcte pour un bébé en sécurité.';

  @override
  String get helpfulVideosColicTitle => 'Comprendre les coliques';

  @override
  String get helpfulVideosColicDescription =>
      'Stratégies pour réduire les pleurs intenses.';

  @override
  String get helpfulVideosBabywearingTitle => 'Portage pour apaiser';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Le portage réduit les pleurs.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Premiers aliments';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Commencer les solides à 6 mois';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Signes de préparation et premiers aliments.';

  @override
  String get helpfulVideosBlwTitle =>
      'Guide de la diversification menée par l\'enfant';

  @override
  String get helpfulVideosBlwDescription =>
      'Introduction aux aliments solides en morceaux.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Premiers aliments indiens';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, dal, bouillies traditionnelles.';

  @override
  String get helpfulVideosAllergensTitle => 'Introduire les allergènes';

  @override
  String get helpfulVideosAllergensDescription =>
      'Comment introduire les allergènes en sécurité.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Chaque parent se sent dépassé parfois.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Vous n\'avez pas besoin d\'être parfait — juste présent.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Demander de l\'aide est un signe de force.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'Votre bébé sait que vous l\'aimez.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Cette phase passera.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Reposez-vous quand vous pouvez.';

  @override
  String get reassuranceMsgYouAreEnough => 'Vous êtes suffisant.';

  @override
  String get reassuranceMsgTrustInstincts =>
      'Faites confiance à vos instincts.';

  @override
  String get reassuranceMsgOkayToCry => 'C\'est normal de pleurer aussi.';

  @override
  String get reassuranceMsgNotAlone => 'Vous n\'êtes pas seul.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Le fait que vous vous inquiétiez signifie que vous êtes un bon parent.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Le progrès avant la perfection.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fondation Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Ligne d\'aide santé mentale 24/7.';

  @override
  String get reassuranceHelplineICallName => 'Assistance Psycho';

  @override
  String get reassuranceHelplineICallDescription =>
      'Conseils psychologiques gratuits.';

  @override
  String get reassuranceHelplineSnehiName => 'Ligne d\'aide Snehi';

  @override
  String get reassuranceHelplineSnehiDescription => 'Soutien émotionnel.';

  @override
  String get reassuranceAppBarTitle => 'Vous faites du bon travail';

  @override
  String get reassuranceSupportHelplinesTitle => 'Lignes d\'aide';

  @override
  String get reassuranceMoreRemindersTitle => 'Plus de rappels';

  @override
  String get reassuranceReminderForYouLabel => 'UN RAPPEL POUR VOUS';

  @override
  String get reassuranceTapForNextLabel => 'Appuyez pour le prochain contexte';

  @override
  String get reassuranceBreathingExerciseTitle => 'Exercice de respiration';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respiration carrée 4-4-4 pour calmer le système nerveux';

  @override
  String get reassuranceReadyLabel => 'Prêt';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inspirez';

  @override
  String get reassuranceBreathPhaseHold => 'Bloquez';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Expirez';

  @override
  String get reassuranceBreathPhaseRest => 'Reposez';

  @override
  String get reassuranceBreathChipIn => 'Insp';

  @override
  String get reassuranceBreathChipHold => 'Bloq';

  @override
  String get reassuranceBreathChipOut => 'Exp';

  @override
  String get reassuranceStopExerciseButton => 'Arrêter l\'exercice';

  @override
  String get reassuranceStartBreathingButton => 'Démarrer la respiration';

  @override
  String get reassuranceCallButton => 'Appeler';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Cycles terminés : $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Impossible d\'ouvrir le composeur pour $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Suivi d\'hydratation';

  @override
  String get waterTrackerAppBarSubtitle => 'Restez hydraté.';

  @override
  String get waterTrackerTodaysLogTitle => 'Journal d\'aujourd\'hui';

  @override
  String get waterTrackerErrorLoadingData => 'Erreur de chargement';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'sur ${goal}ml objectif';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Ajout rapide';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Impossible d\'enregistrer — vérifiez votre connexion.';

  @override
  String get vaccinationAgeBirth => 'Naissance';

  @override
  String get vaccinationAge6Weeks => '6 semaines';

  @override
  String get vaccinationAge10Weeks => '10 semaines';

  @override
  String get vaccinationAge14Weeks => '14 semaines';

  @override
  String get vaccinationAge6Months => '6 mois';

  @override
  String get vaccinationAge9Months => '9 mois';

  @override
  String get vaccinationAge12Months => '12 mois';

  @override
  String get vaccinationAge15Months => '15 mois';

  @override
  String get vaccinationAge18Months => '18 mois';

  @override
  String get vaccinationAge2Years => '2 ans';

  @override
  String get vaccinationAge4To6Years => '4–6 ans';

  @override
  String get vaccinationScheduleTitle => 'Calendrier de vaccination';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Suivez les étapes de vaccination.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Configurez d\'abord les détails du bébé';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Ajoutez la date de naissance pour un calendrier personnalisé.';

  @override
  String get vaccinationAppBarTitle => 'Vaccination';

  @override
  String get vaccinationAppBarSubtitle => 'Suivez les vaccins de votre enfant';

  @override
  String get vaccinationOnTrackTitle => 'Vous êtes à jour';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaccins sont en retard',
      one: '1 vaccin est en retard',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Aucun vaccin en retard.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Veuillez consulter votre pédiatre.';

  @override
  String get vaccinationGivenLabel => 'vaccins administrés';

  @override
  String get vaccinationCompletedLabel => 'Terminé';

  @override
  String get vaccinationAgeGroupsTitle => 'Groupes d\'âge';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Suivre par âge';

  @override
  String get vaccinationSearchHint => 'Rechercher vaccins ou maladies...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'Aucun vaccin dans ce groupe.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Aucun résultat pour \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Prévu le';

  @override
  String get vaccinationStatusLabel => 'Statut';

  @override
  String get vaccinationStatusDone => 'FAIT';

  @override
  String get vaccinationStatusOverdue => 'EN RETARD';

  @override
  String get vaccinationStatusUpcoming => 'À VENIR';

  @override
  String get vaccinationNotesLabel => 'Notes';

  @override
  String get vaccinationAddNoteLabel => 'Ajouter une note';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title non marqué';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marqué comme fait';
  }

  @override
  String get vaccinationUndoButton => 'Annuler';

  @override
  String get vaccinationMarkDoneButton => 'Marquer comme fait';

  @override
  String get vaccinationStatusCompleted => 'Terminé';

  @override
  String get vaccinationStatusDueNow => 'À faire maintenant';
}
