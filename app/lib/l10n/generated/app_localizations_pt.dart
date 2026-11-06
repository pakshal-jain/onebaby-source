// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Sair da aplicação?';

  @override
  String get shellExitAppBody =>
      'Tem a certeza de que pretende sair do OneBaby?';

  @override
  String get shellCancelButton => 'Cancelar';

  @override
  String get shellExitButton => 'Sair';

  @override
  String get shellNavHome => 'Início';

  @override
  String get shellNavCry => 'Choro';

  @override
  String get shellNavSleep => 'Sono';

  @override
  String get shellNavRemind => 'Lembretes';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'CUIDADOS DE BEBÉ COM IA PARA PAIS MAIS INTELIGENTES';

  @override
  String get splashLoading => 'A CARREGAR...';

  @override
  String get toolCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifique o que significa o choro do seu bebé usando IA.';

  @override
  String get toolSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get toolSleepPredictionDescription =>
      'Previsão da próxima janela de sono com tecnologia de IA.';

  @override
  String get toolTrackerTitle => 'Monitorizador';

  @override
  String get toolTrackerDescription =>
      'Alimentação, sono, fraldas, gráficos de crescimento e resumo.';

  @override
  String get toolVaccinationTitle => 'Calendário de Vacinação';

  @override
  String get toolVaccinationDescription =>
      'Calendário de vacinação e acompanhamento do cumprimento.';

  @override
  String get toolDietChartTitle => 'Plano Alimentar do Bebé';

  @override
  String get toolDietChartDescription =>
      'Introdução de alimentos e planos alimentares adequados à idade.';

  @override
  String get toolUsefulTipsTitle => 'Dicas Úteis';

  @override
  String get toolUsefulTipsDescription =>
      'Dicas de parentalidade baseadas em evidências, organizadas por idade.';

  @override
  String get toolMythbustersTitle => 'Mitos e Factos';

  @override
  String get toolMythbustersDescription =>
      'Desminta mitos comuns sobre os cuidados com o bebé.';

  @override
  String get toolHealthRecordsTitle => 'Registos de Saúde';

  @override
  String get toolHealthRecordsDescription =>
      'Registos de saúde eletrónicos do seu bebé.';

  @override
  String get toolRemindersTitle => 'Lembretes';

  @override
  String get toolRemindersDescription => 'Agende e gira lembretes para o bebé.';

  @override
  String get toolSoundsTitle => 'Sons';

  @override
  String get toolSoundsDescription =>
      'Ruído branco e canções de embalar relaxantes para o seu bebé.';

  @override
  String get toolCommunityChatTitle => 'Chat da Comunidade';

  @override
  String get toolCommunityChatDescription =>
      'Conecte-se e partilhe experiências com outros pais.';

  @override
  String get toolMemoriesTitle => 'Memórias';

  @override
  String get toolMemoriesDescription => 'Capture marcos e momentos especiais.';

  @override
  String get toolMilestonesTitle => 'Marcos de Desenvolvimento';

  @override
  String get toolMilestonesDescription =>
      'Celebre cada pequeno passo (primeiro sorriso, sentar, gatinhar…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Funcionalidades Disponíveis';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Módulos Personalizados';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Nenhum módulo corresponde a \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Todas as Ferramentas';

  @override
  String get allToolsScreenSubtitle =>
      'Explore atalhos e funcionalidades\npersonalizadas para pais.';

  @override
  String get allToolsSearchHint => 'Pesquisar atalhos...';

  @override
  String get allToolsUtilityTag => 'UTILITÁRIOS';

  @override
  String get milestonesScreenTitle => 'Marcos de Desenvolvimento';

  @override
  String get milestonesScreenSubtitle => 'Celebre cada pequeno passo ❤';

  @override
  String get milestoneProgressHeading => 'Progresso dos Marcos';

  @override
  String get milestonesHeroTitle =>
      'Acompanhe os momentos especiais do seu bebé';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Marcos alcançados';

  @override
  String get milestonesNoNeedToTypeTitle => 'Não precisa de escrever!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Basta tocar quando acontecer. Nós guardamos a data para si.';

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
      other: '$days dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anos',
      one: '1 ano',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Ainda não';

  @override
  String get milestoneMarkAsDoneButton => 'Marcar como concluído';

  @override
  String get milestoneFirstSmileTitle => 'Primeiro Sorriso';

  @override
  String get milestoneFirstSmileSubtitle => 'A sorrir pela primeira vez';

  @override
  String get milestoneFirstLaughTitle => 'Primeira Gargalhada';

  @override
  String get milestoneFirstLaughSubtitle => 'A rir às gargalhadas';

  @override
  String get milestoneRollsOverTitle => 'Virar-se';

  @override
  String get milestoneRollsOverSubtitle =>
      'A virar-se da barriga para as costas';

  @override
  String get milestoneFirstSitTitle => 'Sentar-se';

  @override
  String get milestoneFirstSitSubtitle => 'A sentar-se sem apoio';

  @override
  String get milestoneFirstCrawlTitle => 'Primeiro Gatinhar';

  @override
  String get milestoneFirstCrawlSubtitle => 'A gatinhar com mãos e joelhos';

  @override
  String get milestoneFirstStandTitle => 'Primeiro Ficar de Pé';

  @override
  String get milestoneFirstStandSubtitle => 'A ficar de pé com apoio';

  @override
  String get milestoneWaveByeTitle => 'Dizer Adeus';

  @override
  String get milestoneWaveByeSubtitle => 'A acenar adeus';

  @override
  String get milestoneFirstClapTitle => 'Primeiras Palmas';

  @override
  String get milestoneFirstClapSubtitle => 'A bater palmas';

  @override
  String get milestoneFirstWordTitle => 'Primeira Palavra';

  @override
  String get milestoneFirstWordSubtitle => 'A dizer a primeira palavra';

  @override
  String get milestoneFirstStepsTitle => 'Primeiros Passos';

  @override
  String get milestoneFirstStepsSubtitle => 'A andar sem apoio';

  @override
  String get trackerAppBarTitle => 'Monitorizador do Bebé';

  @override
  String get trackerAppBarSubtitle => 'Monitorizar · Cuidar · Crescer';

  @override
  String get trackerLogsButton => 'Registos';

  @override
  String get trackerUndoButton => 'DESFAZER';

  @override
  String get trackerSectionFeed => 'ALIMENTAÇÃO';

  @override
  String trackerCountToday(int count) {
    return '$count hoje';
  }

  @override
  String get trackerBreastfeedingHeading => 'Amamentação';

  @override
  String get trackerBottleSolidHeading => 'Biberão e sólidos';

  @override
  String get updateRequiredTitle => 'Atualizar o One Baby';

  @override
  String get updateRequiredBody =>
      'Esta versão está desatualizada. Atualize para continuar a usar o One Baby — demora só um instante.';

  @override
  String get updateRequiredButton => 'Atualizar agora';

  @override
  String get updateRequiredStoreError =>
      'Não foi possível abrir a loja. Procure One Baby no Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Amamentação\nEsquerda';

  @override
  String get trackerBreastfeedingRight => 'Amamentação\nDireita';

  @override
  String get trackerTapToStop => 'Toque para parar';

  @override
  String get trackerTapToStart => 'Toque para iniciar';

  @override
  String get trackerTapToLog => 'Toque para registar';

  @override
  String get trackerLabelBottle => 'Biberão';

  @override
  String get trackerLabelSolidFood => 'Alimentos Sólidos';

  @override
  String get trackerLabelSolid => 'Sólido';

  @override
  String get trackerLabelDiaper => 'Fralda';

  @override
  String get trackerLabelSleep => 'Sono';

  @override
  String get trackerLabelPump => 'Extração';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'EXTRAÇÃO';

  @override
  String get trackerPumpingInProgress => 'A EXTRAIR…';

  @override
  String get trackerDiaperUppercase => 'FRALDA';

  @override
  String get trackerSleepUppercase => 'SONO';

  @override
  String get trackerAwake => 'Acordado';

  @override
  String get trackerSleepingEllipsis => 'A dormir...';

  @override
  String get trackerBabyIsSleepingNow => 'O bebé está a dormir agora';

  @override
  String get trackerBabyIsCurrentlyAwake => 'O bebé está acordado';

  @override
  String get trackerStartSleepButton => 'Iniciar Sono';

  @override
  String get trackerStopSleepButton => 'Parar Sono';

  @override
  String get trackerGrowthUppercase => 'CRESCIMENTO';

  @override
  String get trackerGrowthMetricWeight => 'Peso';

  @override
  String get trackerGrowthMetricHeight => 'Altura';

  @override
  String get trackerGrowthMetricHead => 'Cabeça';

  @override
  String get trackerHeadCircumference => 'Perímetro Cefálico';

  @override
  String get trackerLatestEntry => 'Último registo';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Baixa';

  @override
  String get trackerTempStatusHigh => 'Alta';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Molhada';

  @override
  String get trackerDiaperDirty => 'Suja';

  @override
  String get trackerDiaperMixed => 'Mista';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label registado';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Demasiado curto para registar — sono descartado';

  @override
  String get trackerLogSyncFailedError =>
      'Guardado apenas neste dispositivo — verifique a ligação e tente sincronizar novamente.';

  @override
  String get trackerSleepStarted => 'Sono iniciado';

  @override
  String get trackerPumpStarted => 'Extração iniciada';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Mama $side iniciada';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Mama $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sessão de Extração';

  @override
  String get trackerSleepStreamLabel => 'Sessão de Sono';

  @override
  String get trackerStopButton => 'PARAR';

  @override
  String get trackerLogAFeedTitle => 'Registar Alimentação';

  @override
  String get trackerPickLoggingCategory => 'Escolha uma categoria de registo';

  @override
  String get trackerStartLeft => 'Iniciar Esquerda';

  @override
  String get trackerStartRight => 'Iniciar Direita';

  @override
  String get trackerEnterVolume => 'Introduzir volume';

  @override
  String get trackerFoodName => 'Nome do alimento';

  @override
  String get trackerBottleFeedTitle => 'Alimentação com Biberão';

  @override
  String get trackerHowMuchDidBabyDrink => 'Quanto bebeu o bebé?';

  @override
  String get trackerCancelButton => 'Cancelar';

  @override
  String get trackerManualFeedTitle => 'Adicionar mamada';

  @override
  String get trackerManualFeedSubtitle =>
      'Registar uma mamada que já aconteceu';

  @override
  String get trackerStartOrManualSubtitle => 'Como quer registar isto?';

  @override
  String get trackerStartTimerLabel => 'Iniciar cronómetro';

  @override
  String get trackerStartTimerHint => 'Acompanhe ao vivo a partir de agora';

  @override
  String get trackerEnterManuallyLabel => 'Introduzir manualmente';

  @override
  String get trackerEnterManuallyHint => 'Já aconteceu — escolha a hora';

  @override
  String get trackerManualPumpTitle => 'Adicionar extração';

  @override
  String get trackerManualPumpSubtitle =>
      'Registar uma extração que já aconteceu';

  @override
  String get trackerManualSleepTitle => 'Adicionar sono';

  @override
  String get trackerManualSleepSubtitle =>
      'Registar uma sesta que já aconteceu';

  @override
  String trackerManualStartedAt(String time) {
    return 'Começou $time';
  }

  @override
  String get trackerManualToday => 'Hoje';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registar';

  @override
  String get trackerManualDurationError =>
      'Introduza uma duração entre 1 e 1440 minutos';

  @override
  String get trackerSaveDataButton => 'Guardar Dados';

  @override
  String get trackerEnterVolumeRangeError =>
      'Introduza um volume entre 1 e 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Alimentos Sólidos';

  @override
  String get trackerWhatDidBabyEat => 'O que comeu o bebé?';

  @override
  String get trackerSolidFoodHint => 'ex: Banana esmagada, papa';

  @override
  String get trackerSaveLogButton => 'Guardar Registo';

  @override
  String get trackerDiaperChangeTitle => 'Mudança de Fralda';

  @override
  String get trackerWhatKindWasIt => 'Que tipo foi?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sessão de Extração Concluída';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Quanto extraiu? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Ignorar Volume';

  @override
  String get trackerConfirmSaveButton => 'Confirmar Gravação';

  @override
  String get trackerLogGrowthTitle => 'Registar Crescimento';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Que medição está a adicionar?';

  @override
  String get trackerSaveButton => 'Guardar';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Introduza um(a) $metric entre $lo e $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Registar Temperatura';

  @override
  String get trackerWhatsBabysTemperature => 'Qual é a temperatura do bebé?';

  @override
  String get trackerLogTemperatureButton => 'Registar Temperatura';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Introduza uma temperatura entre $lo e $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Compreenda o choro do seu bebé com IA';

  @override
  String get homeSlideCryAnalyzerButton => 'Analisar Agora';

  @override
  String get homeSlideHealthRecordTitle => 'Registo de Saúde do Bebé';

  @override
  String get homeSlideTrackerTitle => 'Monitorizador do Bebé';

  @override
  String get homeQuickToolDietChart => 'Plano Alimentar';

  @override
  String get homeQuickToolSounds => 'Sons';

  @override
  String get homeQuickToolVaccination => 'Vacinação';

  @override
  String get homeQuickToolCommunity => 'Comunidade';

  @override
  String get homeQuickToolMilestones => 'Marcos';

  @override
  String get homeQuickToolMemories => 'Memórias';

  @override
  String get homeGreetingHello => 'Olá,';

  @override
  String get homeDefaultBabyName => 'O seu Bebé';

  @override
  String get homeWelcomeGreeting => 'Bem-vindo 👋';

  @override
  String get homeSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Preveja a próxima janela de sono do seu bebé com precisão.';

  @override
  String get homeViewSleepPredictionButton => 'Ver Previsão de Sono';

  @override
  String get homeSmartToolsSectionTitle => 'FERRAMENTAS INTELIGENTES';

  @override
  String get homeSectionViewAll => 'Ver Tudo';

  @override
  String get homeTodaysRhythmTitle => 'Ritmo de Hoje';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'REGISTO RÁPIDO';

  @override
  String get homeQuickLogFeedTitle => 'Alimentação';

  @override
  String get homeQuickLogSleepTitle => 'Sono';

  @override
  String get homeQuickLogPumpTitle => 'Extração';

  @override
  String get homeQuickLogDiaperTitle => 'Fralda';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sestas',
      one: '1 sesta',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Dica do Dia';

  @override
  String get homeOpenFullTrackerButton => 'Abrir monitorizador completo →';

  @override
  String get homeLogAFeedSheetTitle => 'Registar alimentação';

  @override
  String get homeFeedOptionBreastLeft => 'Amamentação — Esquerda';

  @override
  String get homeFeedLabelBreastLeft => 'Mama Esquerda';

  @override
  String get homeFeedOptionBreastRight => 'Amamentação — Direita';

  @override
  String get homeFeedLabelBreastRight => 'Mama Direita';

  @override
  String get homeFeedOptionBottle => 'Biberão — introduzir ml';

  @override
  String get homeBottleFeedSheetTitle => 'Alimentação com biberão';

  @override
  String get homeFeedLabelBottle => 'Biberão';

  @override
  String get homeFeedOptionSolid => 'Sólidos — introduzir nome';

  @override
  String get homeSolidFoodSheetTitle => 'Alimentos sólidos';

  @override
  String get homeSolidFoodHint => 'ex: Banana esmagada';

  @override
  String get homeFeedLabelSolid => 'Sólido';

  @override
  String get homeLogPumpingSheetTitle => 'Registar extração';

  @override
  String get homePumpLabel => 'Extração';

  @override
  String get homeLogDiaperSheetTitle => 'Registar mudança de fralda';

  @override
  String get homeDiaperKindWet => 'Molhada';

  @override
  String get homeDiaperKindDirty => 'Suja';

  @override
  String get homeDiaperKindMixed => 'Mista';

  @override
  String get homeDiaperLabel => 'Fralda';

  @override
  String get homeAmountVolumeError => 'Introduza um volume entre 1 e 500 ml';

  @override
  String get homeGenericSaveButton => 'Guardar';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note registado';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label registado';
  }

  @override
  String get homeTipDailyRoutine =>
      'Siga uma rotina de sono para ajudar o seu bebé a adormecer mais depressa.';

  @override
  String get homeTipTummyTime =>
      'O tempo de barriga para baixo enquanto acordado fortalece os músculos do pescoço e ombros.';

  @override
  String get homeTipHungerCues =>
      'Responda aos sinais precoces de fome — procurar o peito e chupar os dedos vêm antes do choro.';

  @override
  String get homeTipDimRoom =>
      'Um quarto calmo e com luz ténue à noite ajuda o bebé a distinguir o dia da noite.';

  @override
  String get homeTipTalkSing =>
      'Fale e cante para o seu bebé frequentemente — estimula a linguagem desde o primeiro dia.';

  @override
  String get homeTipBurping =>
      'Arrote o bebé a meio e após cada refeição para reduzir os gases.';

  @override
  String get homeTipWakeWindows =>
      'Observe as janelas de sono: um bebé demasiado cansado tem mais dificuldade em adormecer.';

  @override
  String get homeTipSkinToSkin =>
      'O contacto pele com pele acalma o bebé e ajuda a regular a temperatura.';

  @override
  String get homeTipSterilise =>
      'Esterilize os biberões e lave as mãos antes de preparar cada refeição.';

  @override
  String get homeTipWetDiapers =>
      'Monitore as fraldas molhadas — 6 ou mais por dia geralmente significa que o bebé está a alimentar-se bem.';

  @override
  String get homeTipCereal =>
      'Nunca adicione cereais ao biberão, a menos que o seu pediatra o recomende.';

  @override
  String get homeTipReadDaily =>
      'Leia para o seu bebé diariamente — mesmo os recém-nascidos adoram o ritmo da sua voz.';

  @override
  String get homeTipOneFoodAtATime =>
      'Ofereça um alimento novo de cada vez e espere 3 dias antes do próximo.';

  @override
  String get homeTipBareCrib =>
      'Mantenha o berço vazio: sem almofadas, mantas ou brinquedos para um sono seguro.';

  @override
  String get bottomNavHome => 'Início';

  @override
  String get bottomNavCry => 'Choro';

  @override
  String get bottomNavQuickLog => 'Registo Rápido';

  @override
  String get bottomNavReminders => 'Lembretes';

  @override
  String get bottomNavProfile => 'Perfil';

  @override
  String get phoneOtpInvalidNumber =>
      'Introduza um número de telemóvel válido de 10 dígitos';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Código enviado para +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Introduza o código';

  @override
  String get phoneOtpLoginTitle => 'Iniciar sessão com telemóvel';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Enviámos um código de 6 dígitos para +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Enviaremos um código de 6 dígitos para verificar o seu número.';

  @override
  String get phoneOtpMobileNumberHint => 'Número de telemóvel';

  @override
  String get phoneOtpSendCodeButton => 'Enviar Código';

  @override
  String get phoneOtpVerifyContinueButton => 'Verificar & Continuar';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Reenviar código em ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Reenviar código';

  @override
  String get phoneOtpChangeNumberButton => 'Alterar número';

  @override
  String get authEnterEmailFirst =>
      'Introduza o seu e-mail acima e toque em Esqueci-me da palavra-passe.';

  @override
  String get authResetLinkSentIfExists =>
      'Se existir uma conta associada a esse e-mail, foi enviado um link de redefinição.';

  @override
  String get authResetEmailFailed =>
      'Não foi possível enviar o e-mail de redefinição. Tente novamente.';

  @override
  String get authYourNameLabel => 'O seu Nome';

  @override
  String get authYourNameHint => 'ex: Maria Silva';

  @override
  String get authNameRequiredError => 'O nome é obrigatório';

  @override
  String get authEmailAddressLabel => 'Endereço de e-mail';

  @override
  String get authEmailAddressHint => 'voce@exemplo.com';

  @override
  String get authEmailRequiredError => 'O e-mail é obrigatório';

  @override
  String get authEmailInvalidError => 'Introduza um e-mail válido';

  @override
  String get authPasswordLabel => 'Palavra-passe';

  @override
  String get authPasswordHint => 'Mín. 6 caracteres';

  @override
  String get authPasswordRequiredError => 'A palavra-passe é obrigatória';

  @override
  String get authPasswordTooShortError =>
      'A palavra-passe deve ter pelo menos 8 caracteres';

  @override
  String get authPasswordComplexityError =>
      'A palavra-passe deve conter uma letra e um número';

  @override
  String get authForgotPasswordLink => 'Esqueceu-se da palavra-passe?';

  @override
  String get authSignInButton => 'Iniciar Sessão';

  @override
  String get authSignUpButton => 'Registar';

  @override
  String get authOrContinueWith => 'ou continuar com';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telemóvel';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Não tem uma conta? ';

  @override
  String get authHaveAccountPrompt => 'Já tem uma conta? ';

  @override
  String get authContinueAsDemo => 'Continuar como Demonstração';

  @override
  String get authGoogleSignInUnavailable =>
      'Início de sessão Google indisponível — configuração em falta.';

  @override
  String get authGoogleSignInFailed =>
      'Início de sessão Google falhou. Tente novamente.';

  @override
  String get authAppleSignInFailed =>
      'Início de sessão Apple falhou. Tente novamente.';

  @override
  String get babyDetailsPhotoPickerError =>
      'Não foi possível abrir o seletor de fotos';

  @override
  String get babyDetailsSelectDobError =>
      'Por favor, selecione a data de nascimento do seu bebé';

  @override
  String get babyDetailsSelectGenderError =>
      'Por favor, selecione o género do seu bebé';

  @override
  String get babyDetailsDefaultBabyName => 'O seu Bebé';

  @override
  String get babyDetailsSaveError =>
      'Não foi possível guardar. Tente novamente.';

  @override
  String get babyDetailsAppBarTitle => 'Conte-nos sobre o seu bebé';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Vamos personalizar a jornada do seu pequeno';

  @override
  String get babyDetailsNameLabel => 'Nome do bebé (opcional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Data de nascimento';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Selecionar data';

  @override
  String get babyDetailsGenderLabel => 'Género';

  @override
  String get babyDetailsGenderBoy => 'Menino';

  @override
  String get babyDetailsGenderGirl => 'Menina';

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
  String get babyDetailsDimensionsLabel => 'Dimensões';

  @override
  String get babyDetailsOptionalTag => '(opcional)';

  @override
  String get babyDetailsHeightLabel => 'Altura';

  @override
  String get babyDetailsWeightLabel => 'Peso';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Perímetro cefálico';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Guardar todos os detalhes';

  @override
  String get babyDetailsSkipButton => 'Ignorar por agora';

  @override
  String get languageChooseYourLanguageTitle => 'Escolha o seu Idioma';

  @override
  String get languageChangeAnytimeInSettings =>
      'Pode alterar isto a qualquer momento nas Definições.';

  @override
  String get languageSearchHint => 'Pesquisar idiomas';

  @override
  String get languageNoLanguagesFound => 'Nenhum idioma encontrado';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Tente pesquisar com palavras-chave diferentes';

  @override
  String get languageRecommendedSectionTitle => 'RECOMENDADO';

  @override
  String get languageIndianLanguagesSectionTitle => 'IDIOMAS INDIANOS';

  @override
  String languageCountLanguages(int count) {
    return '$count idiomas';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'IDIOMAS DO PAÍS';

  @override
  String languageCountCountries(int count) {
    return '$count países';
  }

  @override
  String get languageShowLess => 'Mostrar menos';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count mais idiomas';
  }

  @override
  String get languageIndianLanguagesLabel => 'Idiomas Indianos';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count mais países';
  }

  @override
  String get languageCountryLanguagesLabel => 'Idiomas do País';

  @override
  String get languageContinueButton => 'Continuar';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Mais Idiomas Indianos';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Idiomas indianos adicionais estarão disponíveis em breve!';

  @override
  String get languageMoreCountriesDialogTitle => 'Mais Países';

  @override
  String get languageMoreCountriesDialogBody =>
      'Países adicionais estarão disponíveis em breve!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Painel';

  @override
  String get adminTabUsers => 'Utilizadores';

  @override
  String get adminTabMessages => 'Mensagens';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Amostras';

  @override
  String get adminTabTools => 'Ferramentas';

  @override
  String get adminPanelTitle => 'Painel de Administração';

  @override
  String get adminNoAccessTitle => 'Sem Acesso';

  @override
  String get adminAccessRequiredBody => 'Acesso de administrador necessário';

  @override
  String get adminStatTotalUsers => 'Total de Utilizadores';

  @override
  String get adminStatActiveUsers => 'Utilizadores Ativos';

  @override
  String get adminStatMessages => 'Mensagens';

  @override
  String get adminStatCryAnalyses => 'Análises de Choro';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Amostras de Choro';

  @override
  String get adminDashboardHeading => 'Painel de Administração';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Visão Geral da Plataforma One Baby';

  @override
  String get adminPlatformStatsHeading => 'Estatísticas da Plataforma';

  @override
  String get adminSearchUsersHint => 'Pesquisar utilizadores…';

  @override
  String get adminFilterAll => 'Todos';

  @override
  String get adminFilterAdmins => 'Administradores';

  @override
  String get adminFilterUsers => 'Utilizadores';

  @override
  String get adminFilterBanned => 'Banidos';

  @override
  String get adminNoUsersFound => 'Nenhum utilizador encontrado';

  @override
  String adminErrorWithMessage(String message) {
    return 'Erro: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Eliminar Utilizador';

  @override
  String adminDeleteUserBody(String name) {
    return 'Eliminar $name? Esta ação não pode ser desfeita.';
  }

  @override
  String get adminCancelButton => 'Cancelar';

  @override
  String get adminDeleteButton => 'Eliminar';

  @override
  String get adminUnknownLabel => 'Desconhecido';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Banido';

  @override
  String get adminMakeAdminAction => 'Tornar Administrador';

  @override
  String get adminRemoveAdminAction => 'Remover Administrador';

  @override
  String get adminUnbanUserAction => 'Desbanir Utilizador';

  @override
  String get adminBanUserAction => 'Banir Utilizador';

  @override
  String adminSelectedCount(int count) {
    return '$count selecionados';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count mensagens';
  }

  @override
  String get adminSelectAction => 'Selecionar';

  @override
  String get adminNoMessages => 'Sem mensagens';

  @override
  String get adminDeleteMessageTitle => 'Eliminar Mensagem';

  @override
  String get adminDeleteMessageBody =>
      'Eliminar esta mensagem? Esta ação não pode ser desfeita.';

  @override
  String get adminDeleteMessagesTitle => 'Eliminar Mensagens';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Eliminar $count mensagens?';
  }

  @override
  String get adminBadgeAi => 'IA';

  @override
  String get adminBadgeUser => 'Utilizador';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Novo';

  @override
  String get adminNoPrompts => 'Sem prompts';

  @override
  String get adminEditPromptTitle => 'Editar Prompt';

  @override
  String get adminNewPromptTitle => 'Novo Prompt';

  @override
  String get adminNameFieldLabel => 'Nome';

  @override
  String get adminContentFieldLabel => 'Conteúdo';

  @override
  String get adminSaveButton => 'Guardar';

  @override
  String get adminDeletePromptTitle => 'Eliminar Prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Eliminar \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'este prompt';

  @override
  String get adminUntitledLabel => 'Sem título';

  @override
  String get adminBadgeActive => 'Ativo';

  @override
  String adminSamplesCount(int count) {
    return '$count amostras';
  }

  @override
  String get adminNoCrySamples => 'Sem amostras de choro';

  @override
  String get adminEditSampleTitle => 'Editar Amostra';

  @override
  String get adminNewCrySampleTitle => 'Nova Amostra de Choro';

  @override
  String get adminLabelFieldHint => 'Etiqueta (ex: Fome)';

  @override
  String get adminAudioUrlFieldLabel => 'URL de Áudio';

  @override
  String get adminNotesFieldLabel => 'Notas';

  @override
  String get adminDeleteSampleTitle => 'Eliminar Amostra';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Eliminar \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'esta amostra';

  @override
  String get adminToggleToolVisibilityBody =>
      'Alternar visibilidade da ferramenta para todos os utilizadores';

  @override
  String get adminHiddenToolsSaved => 'Ferramentas ocultas guardadas';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Falha ao guardar ferramentas ocultas: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analisador de Choro';

  @override
  String get adminDefaultToolSleepTracker => 'Monitorizador de Sono';

  @override
  String get adminDefaultToolDailyTracker => 'Monitorizador Diário';

  @override
  String get adminDefaultToolVaccination => 'Vacinação';

  @override
  String get adminDefaultToolReminders => 'Lembretes';

  @override
  String get adminDefaultToolMemories => 'Memórias';

  @override
  String get adminDefaultToolCommunity => 'Comunidade';

  @override
  String get adminDefaultToolSoothingSounds => 'Sons Relaxantes';

  @override
  String get adminDefaultToolTipsAdvice => 'Dicas e Conselhos';

  @override
  String get adminDefaultToolWaterTracker => 'Monitorizador de Água';

  @override
  String get notificationsScreenTitle => 'Notificações';

  @override
  String get notificationsTimeJustNow => 'Agora mesmo';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'há ${minutes}m';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'há ${hours}h';
  }

  @override
  String get notificationsTimeYesterday => 'Ontem';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'há ${days}d';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'há ${weeks}s';
  }

  @override
  String get notificationsEmptyTitle => 'Ainda sem notificações';

  @override
  String get notificationsEmptyBody =>
      'Está tudo em dia! Notificar-lhe-emos sobre lembretes, marcos e dicas úteis.';

  @override
  String get notificationsSetReminderButton => 'Definir um Lembrete';

  @override
  String get notificationsErrorTitle =>
      'Não foi possível carregar as notificações';

  @override
  String get notificationsErrorBody =>
      'Verifique a sua ligação e tente novamente.';

  @override
  String get notificationsTryAgainButton => 'Tentar Novamente';

  @override
  String get communityScreenTitle => 'Comunidade';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 meses';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 meses';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 meses';

  @override
  String get communityCategorySleep => 'Sono';

  @override
  String get communityLoadError => 'Não foi possível carregar a comunidade';

  @override
  String get communityComposerHint => 'Escreva algo...';

  @override
  String get communityPostFailed =>
      'Não foi possível publicar — tente novamente';

  @override
  String get communityHideReplies => 'Ocultar respostas';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver mais $count respostas',
      one: 'Ver mais 1 resposta',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Pai/Mãe';

  @override
  String get communityMenuDelete => 'Eliminar publicação';

  @override
  String get communityMenuReport => 'Denunciar publicação';

  @override
  String get communityMenuBlock => 'Bloquear este utilizador';

  @override
  String get communityDeleteConfirmTitle => 'Eliminar esta publicação?';

  @override
  String get communityReportedToast =>
      'Obrigado pela denúncia. Vamos analisar esta publicação.';

  @override
  String get communityBlockedToast =>
      'Deixará de ver as publicações deste utilizador.';

  @override
  String get communityRulesTitle => 'Regras da comunidade';

  @override
  String get communityRulesBody =>
      'Este é um espaço amável e de apoio para pais e mães. Ao publicar, concorda em não partilhar conteúdo ofensivo, de ódio, sexual ou de assédio, nem spam. As publicações que violam estas regras são removidas, e pode denunciar ou bloquear qualquer pessoa que as viole.';

  @override
  String get communityRulesAgree => 'Concordo';

  @override
  String get communityPostRejected =>
      'A sua publicação contém linguagem que não é permitida aqui. Edite-a e tente novamente.';

  @override
  String get communityRetryButton => 'Tentar novamente';

  @override
  String get communityEmptyState =>
      'Ainda não há publicações. Seja o primeiro a dizer olá!';

  @override
  String get searchScreenHint => 'Pesquisar ferramentas, dicas, ecrãs…';

  @override
  String get searchEmptyStateTitle => 'O que procura?';

  @override
  String get searchEmptyStateSubtitle =>
      'Pesquise ferramentas, ecrãs e dicas úteis num só lugar.';

  @override
  String get searchSuggestionSleep => 'Sono';

  @override
  String get searchSuggestionFeed => 'Alimentação';

  @override
  String get searchSuggestionCry => 'Choro';

  @override
  String get searchSuggestionVaccine => 'Vacina';

  @override
  String get searchSuggestionSounds => 'Sons';

  @override
  String get searchSuggestionTips => 'Dicas';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Sem resultados para \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Tente palavras-chave diferentes ou navegue em Todas as Ferramentas.';

  @override
  String get searchBrowseAllToolsButton => 'Navegar em Todas as Ferramentas';

  @override
  String get searchItemCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifique o que significa o choro do seu bebé';

  @override
  String get searchItemSleepTrackerTitle => 'Monitorizador de Sono';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Registe e monitore cada sessão de sono';

  @override
  String get searchItemSleepAnalysisTitle => 'Análise de Sono';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Gráficos e insights dos seus dados de sono';

  @override
  String get searchItemSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Previsão da próxima janela de sono com IA';

  @override
  String get searchItemFeedTrackerTitle => 'Monitorizador de Alimentação';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Registe biberões, sólidos e água';

  @override
  String get searchItemBreastfeedingTitle => 'Amamentação';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Cronometre e registe sessões de amamentação';

  @override
  String get searchItemWaterTrackerTitle => 'Monitorizador de Água';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitore a sua hidratação diária';

  @override
  String get searchItemVaccinationTitle => 'Vacinação';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendário de vacinação e acompanhamento';

  @override
  String get searchItemDietChartTitle => 'Plano Alimentar';

  @override
  String get searchItemDietChartSubtitle =>
      'Introdução de alimentos adequados à idade';

  @override
  String get searchItemMemoriesTitle => 'Memórias';

  @override
  String get searchItemMemoriesSubtitle =>
      'Capture marcos e momentos especiais';

  @override
  String get searchItemSoundsTitle => 'Sons';

  @override
  String get searchItemSoundsSubtitle => 'Ruído branco e canções de embalar';

  @override
  String get searchItemTipsHelpTitle => 'Dicas e Ajuda';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Dicas de parentalidade baseadas em evidências';

  @override
  String get searchItemMythBustersTitle => 'Mitos e Factos';

  @override
  String get searchItemMythBustersSubtitle =>
      'Desminta mitos comuns sobre cuidados com o bebé';

  @override
  String get searchItemHelpfulVideosTitle => 'Vídeos Úteis';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Vídeos selecionados sobre alimentação, sono e mais';

  @override
  String get searchItemReassuranceTitle => 'Apoio';

  @override
  String get searchItemReassuranceSubtitle =>
      'Lembretes gentis para pais de primeira viagem';

  @override
  String get searchItemCommunityTitle => 'Comunidade';

  @override
  String get searchItemCommunitySubtitle => 'Conecte-se com outros pais';

  @override
  String get searchItemRemindersTitle => 'Lembretes';

  @override
  String get searchItemRemindersSubtitle => 'Defina alertas personalizados';

  @override
  String get searchItemHealthRecordsTitle => 'Registos de Saúde';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Registos de saúde eletrónicos encriptados';

  @override
  String get searchItemMilestonesTitle => 'Marcos de Desenvolvimento';

  @override
  String get searchItemMilestonesSubtitle => 'Celebre cada pequeno passo';

  @override
  String get searchItemProfileTitle => 'Perfil';

  @override
  String get searchItemProfileSubtitle =>
      'Ver e atualizar as definições da conta';

  @override
  String get searchItemNotificationsTitle => 'Notificações';

  @override
  String get searchItemNotificationsSubtitle =>
      'Veja as suas notificações recentes';

  @override
  String get ehrCategoryAll => 'Todos';

  @override
  String get ehrCategoryDoctorVisit => 'Consulta médica';

  @override
  String get ehrCategoryPrescription => 'Receita médica';

  @override
  String get ehrCategoryAllergy => 'Alergia';

  @override
  String get ehrCategoryLabResults => 'Resultados de exames';

  @override
  String get ehrScreenTitle => 'Registos de Saúde';

  @override
  String get ehrScreenSubtitle =>
      'Gira e aceda de forma segura às suas informações de saúde';

  @override
  String get ehrAddButton => 'Adicionar';

  @override
  String get ehrDataProtectedBanner =>
      'Os seus dados estão protegidos e encriptados';

  @override
  String get ehrPrivacyFooterTitle => 'A sua privacidade, a nossa prioridade';

  @override
  String get ehrPrivacyFooterBody =>
      'Usamos encriptação padrão da indústria para manter as suas informações de saúde privadas e seguras.';

  @override
  String get ehrDeleteRecordTitle => 'Eliminar registo?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Remover \"$title\"? Esta ação não pode ser desfeita.';
  }

  @override
  String get ehrDeleteButton => 'Eliminar';

  @override
  String get ehrAttachmentFallback => 'Anexo';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Sem registos correspondentes';

  @override
  String get ehrNoRecordsYetTitle => 'Ainda sem registos de saúde';

  @override
  String get ehrTryDifferentFilterBody =>
      'Tente selecionar um filtro de categoria diferente.';

  @override
  String get ehrEmptyStateBody =>
      'Adicione consultas, receitas, alergias e resultados de exames para os ter à mão na próxima consulta.';

  @override
  String get ehrAddFirstRecordButton => 'Adicionar o seu primeiro registo';

  @override
  String get ehrGalleryPermissionError =>
      'Não foi possível abrir a galeria — verifique a permissão de fotos';

  @override
  String get ehrFileTooLargeError => 'Ficheiro demasiado grande — máx. 5 MB';

  @override
  String get ehrPickDocumentError => 'Não foi possível selecionar um documento';

  @override
  String get ehrTitleRequiredError => 'Por favor, adicione um título';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Por favor, anexe um documento ou foto para $category';
  }

  @override
  String get ehrNewRecordTitle => 'Novo registo de saúde';

  @override
  String get ehrEditRecordTitle => 'Editar registo';

  @override
  String get ehrTitleFieldLabel => 'Título';

  @override
  String get ehrTitleFieldHint => 'ex: Consulta de pediatria';

  @override
  String get ehrCategoryFieldLabel => 'Categoria';

  @override
  String get ehrDateFieldLabel => 'Data';

  @override
  String get ehrDetailsFieldLabel => 'Detalhes';

  @override
  String get ehrDetailsFieldHint => 'Notas, dosagem, nome do médico, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Anexo (obrigatório)';

  @override
  String get ehrAttachmentOptionalLabel => 'Anexo (opcional)';

  @override
  String get ehrAttachedFileFallback => 'Ficheiro anexado';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Documento';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Grave um choro e obtenha insights de IA em segundos.';

  @override
  String get cryAnalyzerConsentTitle => 'Análise de Choro por IA';

  @override
  String get cryAnalyzerConsentBody =>
      'Gravamos um pequeno clipe de áudio e enviamos para o nosso servidor seguro, que usa IA para analisar o choro.\n\n• O áudio é processado na memória e nunca é guardado\n• Apenas o resultado (ex: \"Com fome\") é mantido no seu histórico\n• Pode eliminar entradas do histórico a qualquer momento';

  @override
  String get cryAnalyzerConsentCancelButton => 'Cancelar';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continuar';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Alimentação registada ✓';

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
      'Ofereça uma mamada — peito ou biberão, conforme o hábito do seu bebé.';

  @override
  String get cryStepsHungry2 =>
      'Esteja atento aos sinais de fome, como procurar o peito ou chuchar nas mãos.';

  @override
  String get cryStepsHungry3 =>
      'Ponha o bebé a arrotar a meio e no fim da mamada.';

  @override
  String get cryStepsSleepy1 =>
      'Baixe a luz e mantenha o quarto calmo e silencioso.';

  @override
  String get cryStepsSleepy2 =>
      'Segure o bebé junto a si e embale-o suavemente.';

  @override
  String get cryStepsSleepy3 =>
      'Deite o bebé de costas quando estiver sonolento mas ainda acordado.';

  @override
  String get cryStepsPain1 =>
      'Veja a fralda e mude-a se estiver molhada ou suja.';

  @override
  String get cryStepsPain2 =>
      'Segure o bebé na vertical para arrotar, ou massaje-lhe a barriga com suavidade.';

  @override
  String get cryStepsPain3 =>
      'Confirme que não tem calor nem frio e que a roupa não está apertada.';

  @override
  String get cryStepsAttention1 =>
      'Pegue no bebé ao colo e segure-o junto a si.';

  @override
  String get cryStepsAttention2 =>
      'Fale ou cante baixinho e olhe-o com ternura.';

  @override
  String get cryStepsAttention3 =>
      'Se houver confusão ou barulho, vá para um quarto mais calmo.';

  @override
  String get cryStepsUncertain1 =>
      'Segure o bebé junto a si e acalme-o com suavidade.';

  @override
  String get cryStepsUncertain2 =>
      'Verifique o básico: fralda, última mamada e temperatura.';

  @override
  String get cryStepsUncertain3 =>
      'Se o choro lhe parecer invulgar para o seu bebé, ligue ao pediatra.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'O acesso ao microfone está desativado. Ative-o nas Definições para gravar um choro.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'A permissão do microfone é necessária.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Não foi possível iniciar a gravação. Tente novamente.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Foi demasiado curto. Grave pelo menos alguns segundos de choro.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Não consegui ouvir um choro — aproxime-se do seu bebé e tente novamente.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Algo correu mal ao analisar o choro. Tente novamente.';

  @override
  String get cryAnalyzerGenericError => 'Algo correu mal. Tente novamente.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'A analisar…';

  @override
  String get cryAnalyzerTapToRecord => 'Toque para Gravar';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Estamos aqui para o ajudar a compreender melhor o seu bebé.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privado';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Os seus dados permanecem seguros';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'De Confiança';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Usado e adorado por pais';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count análises restantes hoje';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Análises recentes';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% DE CERTEZA';
  }

  @override
  String get cryAnalyzerResultHmm => 'HUM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'MELHOR PALPITE $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'O BEBÉ PARECE $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'O choro não foi suficientemente claro — trate isto como um ponto de partida e confie nos seus instintos.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Poderia também ser: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Se este choro continuar ou parecer invulgar para o seu bebé, confie no seu instinto e contacte o seu pediatra.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'O que fazer agora';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Registar a alimentação que se segue';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Iniciar sono no monitorizador';

  @override
  String get cryAnalyzerFeedbackThanks => 'Obrigado pelo feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Estava correto?';

  @override
  String get cryAnalyzerListenAgainButton => 'Ouvir novamente';

  @override
  String get cryAnalyzerDoneButton => 'Concluído';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Isto é uma orientação, não um diagnóstico médico.  ·  $count restantes hoje';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Isto é uma orientação, não um diagnóstico médico.';

  @override
  String get cryAnalyzerTryAgainButton => 'Tentar Novamente';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Abrir Definições';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'agora mesmo';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'há ${minutes}m';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'há ${hours}h';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'há ${days}d';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Última alimentação:';

  @override
  String get memoriesScreenTitle => 'Memórias';

  @override
  String get memoriesScreenSubtitle => 'Valorize cada pequeno momento ⭐';

  @override
  String get memoriesAddMemoryButton => 'Adicionar Memória';

  @override
  String get memoriesDeleteConfirmTitle => 'Eliminar memória?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Remover \"$title\"? Esta ação não pode ser desfeita.';
  }

  @override
  String get memoriesCancelButton => 'Cancelar';

  @override
  String get memoriesDeleteButton => 'Eliminar';

  @override
  String get memoriesDeletedToast => 'Memória eliminada';

  @override
  String get memoriesDeleteFailedToast => 'Falha ao eliminar memória';

  @override
  String get memoriesSavedToast => 'Memória guardada com sucesso!';

  @override
  String get memoriesSaveFailedToast =>
      'Não foi possível guardar — verifique a sua ligação e tente novamente';

  @override
  String get memoriesRetryButton => 'Tentar novamente';

  @override
  String get memoriesNoMemoriesYet =>
      'Ainda sem memórias capturadas. Toque abaixo para começar!';

  @override
  String get memoriesGalleryPermissionError =>
      'Não foi possível abrir a galeria — verifique a permissão de fotos';

  @override
  String get memoriesTakePhoto => 'Tirar foto';

  @override
  String get memoriesChooseFromGallery => 'Escolher da galeria';

  @override
  String get memoriesCameraError =>
      'Não foi possível abrir a câmara. Pode escolher uma foto da galeria.';

  @override
  String get memoriesTitleRequiredError =>
      'Por favor, adicione um título para esta memória';

  @override
  String get memoriesAddNewMemoryTitle => 'Adicionar Nova Memória';

  @override
  String get memoriesTapToAddPhoto => 'Toque para adicionar uma foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'As fotos são armazenadas de forma segura na sua conta e visíveis apenas para si. Evite fotos com informações sensíveis.';

  @override
  String get memoriesTitleFieldLabel => 'Título *';

  @override
  String get memoriesTitleFieldHint =>
      'ex: Primeiro sorriso, Primeiros passos…';

  @override
  String get memoriesNoteFieldLabel => 'Nota (opcional)';

  @override
  String get memoriesNoteFieldHint => 'Descreva este momento especial…';

  @override
  String get memoriesSaveMemoryButton => 'Guardar Memória';

  @override
  String get memoriesEmptyTitle => 'Adicione a sua primeira memória';

  @override
  String get memoriesEmptyBody =>
      'Toque no botão + acima para adicionar\numa foto ou vídeo.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privado & Seguro';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Apenas você pode ver as suas memórias.';

  @override
  String get memoriesFeatureBackupTitle => 'Cópia de Segurança Automática';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'As suas memórias estão seguras connosco.';

  @override
  String get memoriesFeatureTimelineTitle => 'Linha do Tempo de Momentos';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Veja o seu bebé crescer dia após dia.';

  @override
  String get memoriesSafeFooterTitle => 'As suas memórias estão seguras';

  @override
  String get memoriesSafeFooterBody =>
      'Mantemos as suas memórias privadas e seguras.';

  @override
  String get userProfileUpdatedSuccess => 'Perfil atualizado com sucesso!';

  @override
  String get userProfileEditTitle => 'Editar Perfil';

  @override
  String get userProfileTapToChangePhoto => 'Toque para alterar a foto';

  @override
  String get userProfileDisplayNameLabel => 'Nome de Exibição';

  @override
  String get userProfileYourNameHint => 'O seu nome';

  @override
  String get userProfileEmailLabel => 'E-mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Guardar Alterações';

  @override
  String get userProfileEmptyNameError =>
      'O nome de exibição não pode estar vazio';

  @override
  String get userProfileSaveFailedError =>
      'Falha ao guardar perfil. Tente novamente.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Configure primeiro os detalhes do bebé';

  @override
  String get profilePhotoUpdated => 'Foto atualizada';

  @override
  String get profilePhotoUpdateFailed => 'Não foi possível atualizar a foto';

  @override
  String get profileMetricWeight => 'Peso';

  @override
  String get profileMetricHeight => 'Altura';

  @override
  String get profileMetricHeadCircumference => 'Perímetro Cefálico';

  @override
  String get profileWeightHint => 'ex: 5.2';

  @override
  String get profileHeightHint => 'ex: 62.0';

  @override
  String get profileHeadHint => 'ex: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Atualizar $metric';
  }

  @override
  String get profileSignOutTitle => 'Terminar sessão';

  @override
  String get profileSignOutConfirmBody => 'Tem a certeza?';

  @override
  String get profileSignOutButton => 'Terminar sessão';

  @override
  String get profileWeightLabel => 'PESO';

  @override
  String get profileHeightLabel => 'ALTURA';

  @override
  String get profileHeadCircLabel => 'PERÍMETRO CEFÁLICO';

  @override
  String get profileEditBabyDetails => 'Editar detalhes do bebé';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nome, aniversário, medidas';

  @override
  String get profileNotifications => 'Notificações';

  @override
  String get profileNotificationsSubtitle => 'Alertas e sons';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageSubtitle => 'Português (Portugal)';

  @override
  String get profileSettings => 'Definições';

  @override
  String get profileSettingsSubtitle => 'Preferências gerais';

  @override
  String get addReminderScreenTitle => 'Adicionar Lembrete';

  @override
  String get addReminderScreenSubtitle => 'O que gostaria de adicionar?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicação';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Definir lembretes de medicação';

  @override
  String get addReminderCategoryFeedTitle => 'Alimentação';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Definir lembretes de alimentação';

  @override
  String get addReminderCategorySleepTitle => 'Sono';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Definir lembretes de hora de sono';

  @override
  String get addReminderCategoryDoctorTitle => 'Consulta Médica';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Definir lembretes de consulta';

  @override
  String get addReminderCategoryCustomTitle => 'Personalizado';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Criar um lembrete personalizado';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Lembrete Personalizado';

  @override
  String get addReminderDialogTitle => 'Adicionar Lembrete';

  @override
  String get addReminderScheduleTitleLabel => 'Título do Lembrete';

  @override
  String get addReminderTitleRequiredError => 'O título é obrigatório';

  @override
  String get addReminderDateLabel => 'Data';

  @override
  String get addReminderTimeLabel => 'Hora';

  @override
  String get addReminderCustomNoteLabel => 'Nota Personalizada (Opcional)';

  @override
  String get addReminderCustomNoteHint => 'Dar medicação após a comida';

  @override
  String get addReminderRepeatLabel => 'Repetir';

  @override
  String get addReminderRepeatScheduleLabel => 'Agenda de repetição';

  @override
  String get addReminderRepeatTypeLabel => 'Tipo de repetição';

  @override
  String get addReminderRepeatNever => 'Nunca';

  @override
  String get addReminderRepeatDaily => 'Diariamente';

  @override
  String get addReminderRepeatWeekly => 'Semanalmente';

  @override
  String get addReminderRepeatMonthly => 'Mensalmente';

  @override
  String get addReminderSaveButton => 'Guardar Lembrete';

  @override
  String get addReminderPastTimeError =>
      'Essa hora já passou — escolha uma hora futura';

  @override
  String get addReminderSavedMessage => 'Lembrete guardado';

  @override
  String get addReminderSaveFailedError =>
      'Não foi possível guardar o lembrete — verifique a sua ligação e tente novamente.';

  @override
  String get settingsScreenTitle => 'Definições';

  @override
  String get settingsAppBarSubtitle =>
      'Configure layouts, preferências e contas.';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsDarkModeLabel => 'Modo Escuro';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduza a fadiga ocular em ambientes com pouca luz.';

  @override
  String get settingsDarkModeOnToast => 'Modo escuro ativado';

  @override
  String get settingsDarkModeOffToast => 'Modo escuro desativado';

  @override
  String get settingsSectionLanguageRegion => 'Idioma e Região';

  @override
  String get settingsAppLanguageLabel => 'Idioma da Aplicação';

  @override
  String get settingsAppLanguageSubtitle =>
      'Altere a localização e formatos regionais.';

  @override
  String get settingsSectionPreferences => 'Preferências';

  @override
  String get settingsNotificationsLabel => 'Notificações';

  @override
  String get settingsNotificationsSubtitle =>
      'Receba atualizações de marcos e configurações.';

  @override
  String get settingsMetricUnitsLabel => 'Unidades Métricas';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Exibir detalhes de monitorização em (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Sobre a Aplicação';

  @override
  String get settingsAppVersionLabel => 'Versão da Aplicação';

  @override
  String get settingsAppVersionSubtitle =>
      'Monitorização da versão atual da compilação.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Política de Privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Como tratamos os dados do seu bebé.';

  @override
  String get settingsTermsOfUseLabel => 'Termos de Utilização';

  @override
  String get settingsTermsOfUseSubtitle => 'Acordo de utilização aceitável.';

  @override
  String get settingsSectionDangerZone => 'Zona de Perigo';

  @override
  String get settingsLogoutLabel => 'Terminar Sessão';

  @override
  String get settingsLogoutSubtitle => 'Terminar sessão neste dispositivo';

  @override
  String get settingsDeleteAccountLabel => 'Eliminar Conta';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Remover permanentemente os detalhes da conta e registos correspondentes.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Não foi possível abrir $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Terminar Sessão';

  @override
  String get settingsLogoutDialogBody =>
      'Tem a certeza de que pretende terminar sessão?';

  @override
  String get settingsLogoutButton => 'Terminar Sessão';

  @override
  String get settingsCancelButton => 'Cancelar';

  @override
  String get settingsDeleteAccountDialogTitle => 'Eliminar Conta';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Isto eliminará permanentemente a sua conta e todos os seus dados. Esta ação não pode ser desfeita.';

  @override
  String get settingsDeleteButton => 'Eliminar';

  @override
  String get settingsDeleteAccountFailedError =>
      'Não foi possível eliminar a conta. Verifique a sua ligação e tente novamente.';

  @override
  String get settingsConfirmPasswordDialogTitle =>
      'Confirme a sua palavra-passe';

  @override
  String get settingsWrongPasswordError =>
      'Essa palavra-passe estava incorreta. Tente novamente.';

  @override
  String get settingsConfirmPasswordBody =>
      'Introduza a palavra-passe da sua conta para eliminar permanentemente a sua conta.';

  @override
  String get settingsPasswordFieldHint => 'Palavra-passe';

  @override
  String get settingsOptionsLabel => 'Opções';

  @override
  String get logsScreenTitle => 'Registos';

  @override
  String get logsScreenSubtitle => 'Todos os registos diários do seu bebé';

  @override
  String get logsCalendarTab => 'Calendário';

  @override
  String get logsWeeklyTab => 'Semanal';

  @override
  String get logsSummaryFeeding => 'Alimentação';

  @override
  String get logsSummaryMore => 'Mais';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dia';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/dia';
  }

  @override
  String get logsDailyLogsHeading => 'Registos Diários';

  @override
  String get logsSevenDaysLabel => '7 dias';

  @override
  String get logsTodayBadge => 'Hoje';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Mudança de Fralda';

  @override
  String get logsKindFeedingBottle => 'Alimentação (Biberão)';

  @override
  String get logsKindSolidFood => 'Alimentos Sólidos';

  @override
  String get logsKindBreastfeedingLeft => 'Amamentação (E)';

  @override
  String get logsKindBreastfeedingRight => 'Amamentação (D)';

  @override
  String get logsEditFailedError =>
      'Não foi possível atualizar a entrada. Tente novamente.';

  @override
  String get logsEditSavedMessage => 'Hora atualizada';

  @override
  String get logsDeleteConfirmTitle => 'Eliminar esta entrada?';

  @override
  String get logsDeleteConfirmBody =>
      'Este registo será removido permanentemente. Não pode ser anulado.';

  @override
  String get logsDeleteConfirmAction => 'Eliminar';

  @override
  String get logsDeleteFailedError =>
      'Não foi possível eliminar a entrada. Tente novamente.';

  @override
  String get logsKindGrowth => 'Crescimento';

  @override
  String get logsKindGeneric => 'Registo';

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
  String get logsAddNewLogButton => 'Adicionar Novo Registo';

  @override
  String get logsEmptyStateForDay => 'Ainda sem registos para este dia';

  @override
  String get sleepTrackerTitle => 'Monitorizador de Sono';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Registe e monitore cada\njanela de sono do bebé.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Iniciado às $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'A guardar...';

  @override
  String get sleepTrackerStopTracking => 'Parar Monitorização';

  @override
  String get sleepTrackerStartLogging => 'Iniciar Registo de Sono';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sono registado: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Não foi possível guardar o sono — verifique a sua ligação e tente novamente.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Total de sono monitorizado hoje';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Registos';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Histórico de Sono de Hoje';

  @override
  String get sleepTrackerNoEntriesToday => 'Sem registos de sono hoje';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Erro ao carregar pipeline de sincronização de dados';

  @override
  String get sleepAnalysisTitle => 'Análise de Sono';

  @override
  String get sleepAnalysisSubtitle => 'Monitore os padrões de sono do seu bebé';

  @override
  String get sleepAnalysisEmptyTitle => 'Ainda sem dados de sono';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Registe uma sesta para ver os seus padrões';

  @override
  String get sleepAnalysisPerDayTitle => 'Sono por Dia';

  @override
  String get sleepAnalysisLast7Days => 'Últimos 7 dias';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Resumo Diário';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Monitore os seus padrões de sono';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Média/Dia';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total de Sestas';

  @override
  String get sleepAnalysisLongestLabel => 'Mais longa';

  @override
  String get sleepAnalysisTodayLabel => 'Hoje';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sestas',
      one: '1 sesta',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Sem lembretes sincronizados';

  @override
  String get remindersSyncErrorBody =>
      'Ainda pode adicionar lembretes — toque em + para criar um.';

  @override
  String get remindersRetryButton => 'Tentar novamente';

  @override
  String get remindersAddReminderButton => 'Adicionar lembrete';

  @override
  String get remindersNextReminderLabel => 'Próximo Lembrete';

  @override
  String get remindersCouldNotMarkDone =>
      'Não foi possível marcar como concluído';

  @override
  String get remindersDoneButton => 'Concluído';

  @override
  String get remindersTodaySectionTitle => 'Hoje';

  @override
  String get remindersEmptyStateTitle => 'Ainda sem lembretes';

  @override
  String get remindersEmptyStateBody =>
      'Adicione alimentação, sono, medicação e consultas';

  @override
  String get remindersAddFirstReminderButton =>
      'Adicionar o seu primeiro lembrete';

  @override
  String get remindersCouldNotUpdate => 'Não foi possível atualizar o lembrete';

  @override
  String get remindersUpcomingScheduleHeading => 'Agenda Próxima';

  @override
  String get remindersCompletedTasksHeading => 'Tarefas concluídas';

  @override
  String get remindersDeleteDialogTitle => 'Eliminar lembrete?';

  @override
  String get remindersDeleteButton => 'Eliminar';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hoje • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Amanhã • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Plano Alimentar do Bebé';

  @override
  String get dietChartAppBarSubtitle => 'Refeições saudáveis para cada fase';

  @override
  String get dietChartStage0To4Label => '0–4 meses';

  @override
  String get dietChartStage0To4Title => 'Apenas leite';

  @override
  String get dietChartStage0To4Feed1 => 'Leite materno a pedido';

  @override
  String get dietChartStage0To4Feed2 => 'Fórmula a pedido';

  @override
  String get dietChartStage0To4Feed3 => 'Alimentar 8 a 12 vezes em 24 horas';

  @override
  String get dietChartStage0To4Tip =>
      'Os recém-nascidos têm estômagos pequenos. Alimentações frequentes ajudam-nos a crescer e a ficar satisfeitos.';

  @override
  String get dietChartStage4To6Label => '4–6 meses';

  @override
  String get dietChartStage4To6Title => 'Observe a prontidão\npara sólidos';

  @override
  String get dietChartStage4To6Feed1 =>
      'Leite materno ou fórmula continua a ser o alimento principal';

  @override
  String get dietChartStage4To6Feed2 =>
      'Pode começar a introduzir alimentos de um só ingrediente';

  @override
  String get dietChartStage4To6Feed3 =>
      'Ofereça pequenas quantidades, 1 a 2 vezes por dia';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereais antes da prontidão';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Leite de vaca';

  @override
  String get dietChartStage4To6Tip =>
      'Procure sinais: bom controlo da cabeça, senta-se com apoio, mostra interesse pela comida.';

  @override
  String get dietChartStage6To8Label => '6–8 meses';

  @override
  String get dietChartStage6To8Title => 'Iniciar primeiros alimentos';

  @override
  String get dietChartStage6To8Feed1 => 'Frutas e vegetais esmagados';

  @override
  String get dietChartStage6To8Feed2 =>
      'Alimentos ricos em ferro como lentilhas ou cereais';

  @override
  String get dietChartStage6To8Feed3 => 'Continue com leite materno ou fórmula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduza um alimento de cada vez e espere 3 dias antes de experimentar outro.';

  @override
  String get dietChartStage8To12Label => '8–12 meses';

  @override
  String get dietChartStage8To12Title => 'Alimentos à mão';

  @override
  String get dietChartStage8To12Feed1 =>
      'Alimentos macios para comer com as mãos';

  @override
  String get dietChartStage8To12Feed2 => 'Ovos, iogurte, queijo fresco';

  @override
  String get dietChartStage8To12Feed3 => 'Comida de família sem especiarias';

  @override
  String get dietChartStage8To12Tip =>
      'Incentive o bebé a comer sozinho para melhorar as capacidades motoras.';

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
  String get dietChartAvoidWater => 'Água';

  @override
  String get dietChartAvoidJuice => 'Sumo';

  @override
  String get dietChartAvoidSolids => 'Sólidos';

  @override
  String get dietChartAvoidHoney => 'Mel';

  @override
  String get dietChartAvoidSalt => 'Sal';

  @override
  String get dietChartAvoidSugar => 'Açúcar';

  @override
  String get dietChartAvoidWholeNuts => 'Frutos secos inteiros';

  @override
  String get dietChartAvoidPopcorn => 'Pipocas';

  @override
  String get dietChartAvoidWholeGrapes => 'Uvas inteiras';

  @override
  String get dietChartAvoidHardFoods => 'Alimentos duros';

  @override
  String get dietChartMealPlannerTitle => 'Planeador de Refeições';

  @override
  String get dietChartMealPlannerSubtitle => 'Planear refeições e alimentação';

  @override
  String get dietChartToggleDaily => 'Diário';

  @override
  String get dietChartToggleWeekly => 'Semanal';

  @override
  String get dietChartColumnTime => 'Hora';

  @override
  String get dietChartColumnMeal => 'Refeição';

  @override
  String get dietChartColumnFood => 'Alimento';

  @override
  String get dietChartColumnQuantity => 'Quantidade';

  @override
  String get dietChartColumnAction => 'Ação';

  @override
  String get dietChartAddMealButton => 'Adicionar Refeição';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Pequeno-almoço';

  @override
  String get dietChartMealSnack => 'Lanche';

  @override
  String get dietChartMealLunch => 'Almoço';

  @override
  String get dietChartMealDinner => 'Jantar';

  @override
  String get dietChartFoodBananaPuree => 'Puré de Banana';

  @override
  String get dietChartFoodApplePuree => 'Puré de Maçã';

  @override
  String get dietChartFoodRiceCereal => 'Papa de Arroz';

  @override
  String get dietChartFoodPearPuree => 'Puré de Pera';

  @override
  String get dietChartFoodMashedVegetables => 'Puré de Vegetais';

  @override
  String get dietChartQty2Tbsp => '2 colheres de sopa';

  @override
  String get dietChartQty3Tbsp => '3 colheres de sopa';

  @override
  String get dietChartAddMealTitle => 'Adicionar refeição';

  @override
  String get dietChartEditMealTitle => 'Editar refeição';

  @override
  String get dietChartTimeFieldLabel => 'Hora (ex: 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Refeição (ex: Lanche)';

  @override
  String get dietChartFoodFieldLabel => 'Alimento';

  @override
  String get dietChartQuantityFieldLabel => 'Quantidade';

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
      'A faixa colorida mostra os percentis 15 a 85 dos Padrões de Crescimento Infantil da OMS (2006) — a maioria dos bebés fica dentro dela. É uma ferramenta de acompanhamento, não um diagnóstico — o seu pediatra é o melhor guia para o crescimento do seu bebé.';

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
  String get dietChartDefaultMealName => 'Refeição';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Removido $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Desfazer';

  @override
  String get dietChartNowBadge => 'AGORA';

  @override
  String get dietChartWhatToFeedLabel => 'O que dar';

  @override
  String get dietChartAvoidLabel => 'Evitar';

  @override
  String get dietChartUniqueBabyTitle => 'Cada bebé é único';

  @override
  String get dietChartUniqueBabyBody =>
      'Siga os sinais do seu bebé e consulte o seu pediatra.';

  @override
  String get soundsAppBarTitle => 'Sons & Canções de Embalar';

  @override
  String get soundsAppBarSubtitle => 'Acalme o seu bebé. Gentilmente.';

  @override
  String get soundsTabAllSounds => 'Todos os Sons';

  @override
  String get soundsTabFavorites => 'Favoritos';

  @override
  String get soundsNoFavoritesYet => 'Ainda sem favoritos adicionados.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Não foi possível reproduzir $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Áudio Ambiente';

  @override
  String get soundsSleepTimerLabel => 'Temporizador de Sono';

  @override
  String get soundsSleepChipOff => 'Desligado';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Parar';

  @override
  String get soundNameAbcdSong => 'Canção do ABC';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Ovelha Negra';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Canção de Embalar de Brahms';

  @override
  String get soundNameCalmingRain => 'Chuva Relaxante';

  @override
  String get soundNameHeadShoulders => 'Cabeça, Ombros, Joelhos e Pés';

  @override
  String get soundNameHeartbeat => 'Batimento Cardíaco';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory Dock';

  @override
  String get soundNameHumming => 'Zumbido';

  @override
  String get soundNameHushLittleBaby => 'Durma, Bebê';

  @override
  String get soundNameIAmALittleTeapot => 'Sou um Bulezinho';

  @override
  String get soundNameIfYoureHappy => 'Se Você Está Feliz';

  @override
  String get soundNameIncyWincySpider => 'A Dona Aranha';

  @override
  String get soundNameLowPinkNoise => 'Ruído Rosa Baixo';

  @override
  String get soundNameLullaby => 'Canção de Embalar';

  @override
  String get soundNameMaryHadALittleLamb => 'Maria Tinha um Carneirinho';

  @override
  String get soundNameOldMacDonald => 'Seu Lobato';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Um, Dois, Feijão com Arroz';

  @override
  String get soundNamePatACake => 'Bate o Bolo';

  @override
  String get soundNamePeaceRelaxRain => 'Chuva de Paz e Relaxamento';

  @override
  String get soundNameRockABye => 'Nana Neném';

  @override
  String get soundNameRowRowRowYourBoat => 'Remando o Barco';

  @override
  String get soundNameSoftBrownNoise => 'Ruído Castanho Suave';

  @override
  String get soundNameSoftLullabySpanish =>
      'Canção de Embalar Suave (Espanhol)';

  @override
  String get soundNameSoothingOceanWaves => 'Ondas do Oceano Relaxantes';

  @override
  String get soundNameTheForestIsDreaming => 'A Floresta está a Sonhar';

  @override
  String get soundNameTwinkleTwinkle => 'Brilha Brilha Estrelinha';

  @override
  String get soundNameWheelsOnTheBus => 'A Roda do Ônibus';

  @override
  String get soundNameWhiteNoise => 'Ruído Branco';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Demasiado curto para registar — sono descartado';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sono registado · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'iniciado às $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'janela passou — ofereça sono agora';

  @override
  String get sleepPredictionSleepingNowLabel => 'A DORMIR AGORA';

  @override
  String get sleepPredictionBedtimeLabel => 'HORA DE DORMIR';

  @override
  String get sleepPredictionNextNapLabel => 'PRÓXIMA SESTA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'em $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Melhor janela: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Horário de Sono';

  @override
  String get sleepPredictionLearningEllipsis => 'A aprender…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence de confiança';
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
      'Isto é uma orientação, não um conselho médico. Cada bebé é diferente — siga os sinais do seu bebé e fale com o pediatra sobre preocupações com o sono.';

  @override
  String get sleepConfidenceHighBadge => 'Confiança alta';

  @override
  String get sleepConfidenceMediumBadge => 'Confiança média';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Próxima soneca: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Hora de dormir: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Soneca em breve 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Hora de dormir em breve 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'A janela de sono do bebé abre por volta das $time — comece a acalmar o ambiente.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'A dormir ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min janela de vigília (personalizada)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min janela de vigília';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Última vigília';

  @override
  String get sleepPredictionCompletedLabel => 'Concluído';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Hora de dormir';

  @override
  String get sleepPredictionNextNapTileTitle => 'Próxima sesta';

  @override
  String get sleepPredictionNowLabel => 'Agora';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Em $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Sesta seguinte';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimado';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Baseado em normas de idade — registe sestas durante 3–5 dias e esta previsão personalizar-se-á para o seu bebé.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Trate isto como uma previsão meteorológica — observe também sinais de sono: esfregar os olhos, bocejar, desligar-se.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Tempo de Vigília';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'A dormir — temporizador de vigília pausado';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min de $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'O bebé está a dormir — toque em Parar abaixo quando acordar';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Registe um sono para começar a monitorizar o tempo de vigília';

  @override
  String get sleepPredictionStatusOvertired =>
      'Passou a janela — o bebé pode estar demasiado cansado';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'O bebé pode ficar com sono em breve';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'O bebé deve estar confortavelmente acordado';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Linha do Tempo de Hoje';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Ainda sem sono registado hoje — inicie uma sesta para construir a sua linha do tempo.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Sesta $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Acordado';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'Próxima Sesta (Prevista)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Observe bocejos, esfregar de olhos e irritabilidade — o sinal real é o bebé, não o relógio.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Registe mais sestas para melhorar a precisão';

  @override
  String get sleepPredictionLogASleepButton => 'Registar um Sono';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'A dormir ${minutes}m — toque para parar & registar';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Iniciar sono agora';

  @override
  String get sleepPredictionSomethingWentWrong => 'Algo correu mal';

  @override
  String get bfScreenTitle => 'Amamentação';

  @override
  String get bfSessionInProgress => 'Sessão em curso...';

  @override
  String get bfTrackNursingSessions => 'Monitore sessões de amamentação.';

  @override
  String get bfLogAndStopButton => 'Registar & Parar';

  @override
  String get bfStartSessionButton => 'Iniciar Sessão';

  @override
  String get bfSelectSideLabel => 'Selecionar Lado';

  @override
  String get bfSideLeft => 'Esquerda';

  @override
  String get bfSideRight => 'Direita';

  @override
  String get bfSideBoth => 'Ambos';

  @override
  String get bfAddNotesHint => 'Adicionar notas...';

  @override
  String get bfTodaysSessionsHeading => 'Sessões de Hoje';

  @override
  String bfSideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Erro ao carregar';

  @override
  String get bfSaveError =>
      'Não foi possível guardar — verifique a sua ligação e tente novamente.';

  @override
  String get mythBustersTitle => 'Mitos e Factos';

  @override
  String get mythBustersSubtitle => 'Toque num mito para revelar a verdade.';

  @override
  String get mythBustersMythBadge => 'MITO';

  @override
  String get mythBustersFactBadge => 'FACTO';

  @override
  String get mythCategoryFeeding => 'Alimentação';

  @override
  String get mythCategoryCrying => 'Choro';

  @override
  String get mythCategorySleep => 'Sono';

  @override
  String get mythCategoryHealth => 'Saúde';

  @override
  String get mythCategoryDevelopment => 'Desenvolvimento';

  @override
  String get mythBuster1Myth =>
      'Os bebés devem receber mel para acalmar cólicas ou pelo sabor.';

  @override
  String get mythBuster1Fact =>
      'O mel NUNCA deve ser dado a bebés com menos de 12 meses. Pode conter esporos de Clostridium botulinum que causam botulismo infantil — uma doença paralítica potencialmente fatal. O intestino do bebé não consegue prevenir a germinação dos esporos como o de um adulto.';

  @override
  String get mythBuster2Myth =>
      'Dar água ajuda a manter o bebé hidratado, especialmente em tempo quente.';

  @override
  String get mythBuster2Fact =>
      'Bebés com menos de 6 meses obtêm toda a hidratação de que precisam do leite materno ou fórmula, que é 87–88% água. Dar água extra dilui o sódio no sangue (hiponatremia) e pode causar convulsões. Também reduz a ingestão e a produção de leite.';

  @override
  String get mythBuster3Myth =>
      'Bebés alimentados com fórmula dormem mais tempo e melhor do que bebés amamentados.';

  @override
  String get mythBuster3Fact =>
      'Estudos mostram que bebés alimentados com fórmula podem ter períodos de sono ligeiramente mais longos no início, mas isto não se traduz em melhores resultados de sono a longo prazo. Bebés amamentados acordam mais frequentemente porque o leite materno digere-se mais rapidamente — isto é biologicamente normal e protetor.';

  @override
  String get mythBuster4Myth =>
      'Deixar o bebé chorar desde o nascimento ensina independência.';

  @override
  String get mythBuster4Fact =>
      'Os recém-nascidos são neurologicamente incapazes de se autorregular antes dos 4–6 meses. Responder prontamente ao choro do bebé cria um apego seguro e regulação emocional. A investigação mostra que a parentalidade responsiva na infância NÃO produz crianças dependentes.';

  @override
  String get mythBuster5Myth =>
      'Se o seu bebé está a chorar, deve estar com fome.';

  @override
  String get mythBuster5Fact =>
      'A fome é apenas uma das razões pelas quais os bebés choram. Outras incluem cansaço, sobreestimulação, gases, desconforto térmico, fralda molhada, necessidade de contacto ou dor. Usar uma lista de verificação antes de oferecer cada refeição evita a sobrealimentação.';

  @override
  String get mythBuster6Myth =>
      'Os bebés devem dormir a noite toda aos 3 meses.';

  @override
  String get mythBuster6Fact =>
      'Acordar à noite é biologicamente normal para os bebés durante o primeiro ano e além. Acordar frequentemente apoia a amamentação, permite aos pais verificar o bebé e pode até ser protetor contra a SMSI. \"Dormir a noite toda\" é uma definição cultural, não um marco de desenvolvimento.';

  @override
  String get mythBuster7Myth =>
      'Um banho quente antes de dormir fará sempre o seu bebé dormir.';

  @override
  String get mythBuster7Fact =>
      'O banho desencadeia um aumento e depois uma queda rápida na temperatura corporal que promove o sono em alguns bebés, mas pode estimular outros. Observe o seu bebé — se os banhos os energizam, mude a hora do banho para a manhã.';

  @override
  String get mythBuster8Myth => 'A dentição causa febre alta e diarreia.';

  @override
  String get mythBuster8Fact =>
      'A dentição pode causar baba, dor nas gengivas e um ligeiro aumento da temperatura (abaixo de 38°C). Febre acima de 38°C e diarreia não são causadas pela dentição — indicam infeção e requerem avaliação médica. Usar a dentição como explicação para tudo pode atrasar o diagnóstico.';

  @override
  String get mythBuster9Myth =>
      'Colocar kajal (kohl) nos olhos ou à volta dos olhos do bebé é tradicional e seguro.';

  @override
  String get mythBuster9Fact =>
      'O kajal/surma comercial contém chumbo, que é absorvido diretamente através da mucosa ocular e da pele. A exposição ao chumbo causa danos neurológicos irreversíveis e atrasos no desenvolvimento. Nenhuma quantidade de chumbo é segura para um bebé. Esta prática, embora bem-intencionada, acarreta sérios riscos de saúde.';

  @override
  String get mythBuster10Myth =>
      'Os andarilhos ajudam os bebés a aprender a andar mais depressa.';

  @override
  String get mythBuster10Fact =>
      'Múltiplos estudos mostram que os andarilhos atrasam o andar em até 3–4 semanas. Permitem que os bebés se movam sem desenvolver a força central e das pernas necessária para andar de forma independente. São também a principal causa de quedas em escadas e estão proibidos no Canadá. Escolha um centro de atividades estacionário.';

  @override
  String get mythBuster11Myth =>
      'Expor um bebé a dois idiomas confunde-os e atrasa a fala.';

  @override
  String get mythBuster11Fact =>
      'A investigação mostra consistentemente que a exposição bilingue não causa atraso na linguagem. Os bebés bilingues podem misturar idiomas brevemente (code-switching), o que é um sinal de competência, não de confusão. Desenvolvem o mesmo vocabulário total em ambos os idiomas que os seus pares monolingues.';

  @override
  String get mythBuster12Myth =>
      'Massajar um bebé com óleo estica os membros e torna-os mais fortes.';

  @override
  String get mythBuster12Fact =>
      'A massagem suave com óleo de coco ou sésamo é benéfica para o vínculo, hidratação da pele e ganho de peso em bebés prematuros. No entanto, esticar ou dobrar membros à força — uma prática por vezes chamada malish — pode causar fraturas, lesões articulares e dor. A massagem deve ser sempre suave e seguir os sinais do bebé.';

  @override
  String get mythBuster13Myth =>
      'O colostro (o primeiro leite espesso e amarelo) é sujo e deve ser descartado.';

  @override
  String get mythBuster13Fact =>
      'O colostro é a alimentação mais valiosa da vida de um bebé — muitas vezes chamado de \"ouro líquido\". Está repleto de anticorpos, proteínas e glóbulos brancos que revestem o intestino do recém-nascido e protegem contra infeções. Descartá-lo priva o bebé da sua primeira imunização. Alimente com colostro na primeira hora de vida sempre que possível.';

  @override
  String get mythBuster14Myth =>
      'Dar água com açúcar, água com mel ou janam ghutti a um recém-nascido é uma tradição saudável.';

  @override
  String get mythBuster14Fact =>
      'Alimentações pré-lactais (qualquer coisa antes do leite materno) aumentam o risco de infeção, interferem com a amamentação e podem causar oscilações perigosas no açúcar no sangue. A OMS e a IAP recomendam absolutamente nada além de leite materno (ou fórmula prescrita) nos primeiros 6 meses. O mel acarreta adicionalmente risco de botulismo abaixo dos 12 meses.';

  @override
  String get mythBuster15Myth =>
      'Começar sólidos cedo ajuda o bebé a dormir a noite toda.';

  @override
  String get mythBuster15Fact =>
      'Estudos controlados mostram que adicionar cereais ou sólidos antes dos 6 meses NÃO melhora o sono noturno — acordar à noite é impulsionado pelo desenvolvimento, não apenas pela fome. Os sólidos precoces aumentam o risco de problemas estomacais, alergias e redução da ingestão de leite. Comece os sólidos por volta dos 6 meses quando o bebé mostrar sinais de prontidão.';

  @override
  String get mythBuster16Myth =>
      'Rapar a cabeça do bebé faz o cabelo crescer mais grosso e forte.';

  @override
  String get mythBuster16Fact =>
      'A espessura do cabelo é determinada pela genética e pelos folículos sob a pele — rapar não pode alterá-la. O cabelo do recém-nascido cai naturalmente e é substituído no primeiro ano, independentemente disso. A cerimónia mundan é uma tradição cultural significativa, mas não tem efeito na qualidade futura do cabelo, pelo que não há razão médica para o fazer.';

  @override
  String get mythBuster17Myth =>
      'Um bebé com febre deve ser agasalhado para \"suar a febre\".';

  @override
  String get mythBuster17Fact =>
      'Agasalhar um bebé com febre retém o calor e empurra a temperatura para cima — perigoso em bebés. Vista o bebé com roupas leves, mantenha o quarto confortável, ofereça alimentações extras e use paracetamol na dosagem aprovada pelo médico. Qualquer febre ≥38°C abaixo dos 3 meses precisa de um médico imediatamente.';

  @override
  String get mythBuster18Myth =>
      'O pó de talco mantém o bebé seco e previne assaduras.';

  @override
  String get mythBuster18Fact =>
      'Partículas de talco inaladas podem danificar seriamente os pulmões do bebé, e o pó faz pouco para prevenir assaduras. A orientação pediátrica agora desaconselha totalmente o uso de pós soltos. Para prevenir assaduras, use mudanças rápidas, secagem suave e um creme de barreira com óxido de zinco.';

  @override
  String get mythBuster19Myth => 'Segurar o seu bebé demasiado vai mimá-lo.';

  @override
  String get mythBuster19Fact =>
      'Não pode mimar um bebé com contacto. Segurar responsivamente nos primeiros meses reduz as hormonas do stress, apoia o desenvolvimento cerebral, melhora a alimentação e cria um apego seguro. Os bebés que são segurados e atendidos de forma fiável tornam-se, na verdade, crianças MAIS independentes, não menos.';

  @override
  String get mythBuster20Myth =>
      'Deixar um bebé ficar de pé ou saltar no seu colo causa pernas arqueadas.';

  @override
  String get mythBuster20Fact =>
      'Um ligeiro arqueamento das pernas é normal em todos os bebés e endireita-se naturalmente aos 2–3 anos. Ficar de pé com apoio e saltar não dobra os ossos — fortalece os músculos das pernas e é uma parte saudável do desenvolvimento motor. O arqueamento persistente ou que piora após os 2 anos é que merece uma revisão médica.';

  @override
  String get historyScreenTitle => 'Histórico';

  @override
  String get historyScreenSubtitle => 'Todas as suas atividades monitorizadas';

  @override
  String get historyDateToday => 'Hoje';

  @override
  String get historyDateYesterday => 'Ontem';

  @override
  String get historyNoEntriesYet => 'Ainda sem entradas';

  @override
  String get historyStartTrackingPrompt =>
      'Comece a monitorizar para ver a atividade aqui';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Falha ao carregar histórico';

  @override
  String get historyRetryButton => 'Tentar novamente';

  @override
  String get historyTypeFeed => 'Alimentação';

  @override
  String get historyTypeBreastfeed => 'Amamentação';

  @override
  String get historyTypeBreastLeft => 'Mama (E)';

  @override
  String get historyTypeBreastRight => 'Mama (D)';

  @override
  String get historyTypeBottle => 'Biberão';

  @override
  String get historyTypeSolidFood => 'Alimentos Sólidos';

  @override
  String get historyTypePump => 'Extração';

  @override
  String get historyTypeDiaper => 'Fralda';

  @override
  String get historyTypeSleep => 'Sono';

  @override
  String get historyTypeWater => 'Água';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Crescimento';

  @override
  String get historyTypeActivity => 'Atividade';

  @override
  String historyMlBottle(String ml) {
    return 'Biberão de ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Alimentos sólidos';

  @override
  String get historyLeftSide => 'Lado esquerdo';

  @override
  String get historyRightSide => 'Lado direito';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml extraídos';
  }

  @override
  String get historyPumped => 'Extraído';

  @override
  String historySideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String get historySleepSession => 'Sessão de sono';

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
    return '$celsius°C — Febre';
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
  String get helpTipsAppBarTitle => 'Dicas e Ajuda';

  @override
  String get helpTipsAppBarSubtitle =>
      'Orientação gentil para os\nprimeiros 12 meses.';

  @override
  String get helpTipsSearchHint => 'Pesquisar dicas...';

  @override
  String get helpTipsCategoryAll => 'Todos';

  @override
  String get helpTipsCategoryFeeding => 'Alimentação';

  @override
  String get helpTipsCategorySleep => 'Sono';

  @override
  String get helpTipsCategoryCrying => 'Choro';

  @override
  String get helpTipsCategoryGrowth => 'Crescimento';

  @override
  String get helpTipsCategoryCare => 'Cuidados';

  @override
  String get helpTipsMostPopularSectionTitle => 'Mais Popular';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Essenciais de Sono';

  @override
  String get helpTipsViewAllLink => 'Ver Tudo ›';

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
      'Apenas orientação geral — siga sempre o conselho do seu pediatra.';

  @override
  String get helpTipsCard1Title => 'Hora de Alimentar & O que dar';

  @override
  String get helpTipsCard1Subtitle =>
      'Alimentação baseada em marcos de 0 a 12 meses.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 meses: apenas leite materno ou fórmula — sem necessidade de água, sumos ou sólidos.';

  @override
  String get helpTipsCard1Point2 =>
      'Recém-nascidos alimentam-se 8–12 vezes por dia; alimente a pedido, não pelo relógio.';

  @override
  String get helpTipsCard1Point3 =>
      'Por volta dos 6 meses: comece os sólidos quando o bebé se sentar com apoio e mostrar interesse pela comida.';

  @override
  String get helpTipsCard1Point4 =>
      'Primeiros alimentos: purés ricos em ferro como cereais fortificados, lentilhas, vegetais esmagados.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 meses: 2–3 pequenas refeições sólidas por dia além das alimentações de leite.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 meses: alimentos macios para comer com as mãos; deixe o bebé comer sozinho para desenvolver capacidades.';

  @override
  String get helpTipsCard1Point7 =>
      'Evite mel antes de 1 ano e sal ou açúcar adicionados na comida do bebé.';

  @override
  String get helpTipsCard2Title => 'Alergias & Alimentos Alergénicos';

  @override
  String get helpTipsCard2Subtitle =>
      'Introduzir amendoim, ovo, laticínios com segurança.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduza alergénios (amendoim, ovo, laticínios, trigo, peixe) um de cada vez a partir dos ~6 meses.';

  @override
  String get helpTipsCard2Point2 =>
      'A introdução precoce é protetora — atrasar NÃO previne alergias.';

  @override
  String get helpTipsCard2Point3 =>
      'Ofereça uma pequena quantidade de manhã para poder observar reações durante o dia.';

  @override
  String get helpTipsCard2Point4 =>
      'Espere 2–3 dias antes de adicionar outro novo alergénio.';

  @override
  String get helpTipsCard2Point5 =>
      'Sinais de reação leve: erupção cutânea à volta da boca, urticária, vómitos — ligue para o seu médico.';

  @override
  String get helpTipsCard2Point6 =>
      'Dificuldade em respirar, inchaço do rosto/língua ou moleza = emergência, procure ajuda imediatamente.';

  @override
  String get helpTipsCard2Point7 =>
      'Continue a oferecer alergénios tolerados regularmente para manter a tolerância.';

  @override
  String get helpTipsCard3Title => 'Ajuda na Amamentação';

  @override
  String get helpTipsCard3Subtitle => 'Pega, produção, extração, desmame.';

  @override
  String get helpTipsCard3Point1 =>
      'Uma boa pega: boca do bebé bem aberta, queixo a tocar na mama, mais aréola visível acima do lábio superior.';

  @override
  String get helpTipsCard3Point2 =>
      'A amamentação não deve ser dolorosa — dor persistente geralmente significa uma pega superficial.';

  @override
  String get helpTipsCard3Point3 =>
      'A produção funciona a pedido: quanto mais o bebé mama (ou você extrai), mais leite produz.';

  @override
  String get helpTipsCard3Point4 =>
      'Espere amamentação em grupo à noite e durante surtos de crescimento — é normal, não é baixa produção.';

  @override
  String get helpTipsCard3Point5 =>
      'Fraldas molhadas suficientes (6+ por dia após o 5º dia) é o melhor sinal de que o bebé está a receber o suficiente.';

  @override
  String get helpTipsCard3Point6 =>
      'Armazenar leite extraído: ~4 horas à temperatura ambiente, 4 dias no frigorífico, 6 meses no congelador.';

  @override
  String get helpTipsCard3Point7 =>
      'Desmame gradualmente — elimine uma alimentação a cada poucos dias para evitar ingurgitamento.';

  @override
  String get helpTipsCard4Title => 'Alimentação com Fórmula';

  @override
  String get helpTipsCard4Subtitle =>
      'Escolher, misturar, armazenar, biberão ritmado.';

  @override
  String get helpTipsCard4Point1 =>
      'Qualquer fórmula infantil fortificada com ferro que se adeque ao seu bebé é boa — caro ≠ melhor.';

  @override
  String get helpTipsCard4Point2 =>
      'Siga sempre a proporção exata de água para pó da lata; nunca dilua ou concentre.';

  @override
  String get helpTipsCard4Point3 =>
      'Use água segura; para bebés pequenos, ferva e arrefeça a água onde recomendado.';

  @override
  String get helpTipsCard4Point4 =>
      'Descarte a fórmula deixada à temperatura ambiente por mais de 1 hora após o início da alimentação.';

  @override
  String get helpTipsCard4Point5 =>
      'Biberões preparados duram até 24 horas no frigorífico — nunca reaqueça duas vezes.';

  @override
  String get helpTipsCard4Point6 =>
      'Tente a alimentação com biberão ritmada: segure o bebé na vertical, biberão horizontal, deixe o bebé fazer pausas.';

  @override
  String get helpTipsCard4Point7 =>
      'Mudar de marca raramente resolve a irritabilidade — fale com o seu médico antes de mudar.';

  @override
  String get helpTipsCard5Title => 'Sono – Horários & Sono Seguro';

  @override
  String get helpTipsCard5Subtitle =>
      'Horas por idade, sestas, acordar à noite, ABCs do sono seguro.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC do sono seguro: Sozinho, de Costas, num Berço — cada sono, sempre.';

  @override
  String get helpTipsCard5Point2 =>
      'Mantenha o berço vazio: sem almofadas, mantas, protetores ou brinquedos macios no primeiro ano.';

  @override
  String get helpTipsCard5Point3 =>
      'Recém-nascidos dormem 14–17h em períodos curtos; aos 6 meses muitos fazem noites mais longas.';

  @override
  String get helpTipsCard5Point4 =>
      'Observe as janelas de vigília, não o relógio — um bebé demasiado cansado luta mais contra o sono.';

  @override
  String get helpTipsCard5Point5 =>
      'Uma rotina de sono curta e consistente (banho, alimentação, canção) sinaliza que o sono está a chegar.';

  @override
  String get helpTipsCard5Point6 =>
      'Acordar à noite é normal durante o primeiro ano — reduzem gradualmente.';

  @override
  String get helpTipsCard5Point7 =>
      'Partilhe o quarto (não a cama) pelo menos nos primeiros 6 meses.';

  @override
  String get helpTipsCard6Title => 'Compreender o Choro';

  @override
  String get helpTipsCard6Subtitle => 'Tipos de choro e como acalmar.';

  @override
  String get helpTipsCard6Point1 =>
      'O choro de fome é rítmico e aumenta; o choro de dor é súbito e agudo.';

  @override
  String get helpTipsCard6Point2 =>
      'Siga a lista de verificação: fome → fralda → cansado → demasiado quente/frio → precisa de conforto.';

  @override
  String get helpTipsCard6Point3 =>
      'Os 5 S\'s acalmam a maioria dos bebés: swaddle (envolver), side-hold (segurar de lado), shush (sussurrar), swing (balançar), suck (chupar).';

  @override
  String get helpTipsCard6Point4 =>
      'O choro da \"hora das bruxas\" à noite atinge o pico por volta das 6 semanas e diminui aos 3–4 meses.';

  @override
  String get helpTipsCard6Point5 =>
      'Cólicas = 3+ horas de choro, 3+ dias por semana num bebé saudável — passa, não é culpa sua.';

  @override
  String get helpTipsCard6Point6 =>
      'Não há problema em colocar o bebé num local seguro e fazer uma pausa de 5 minutos.';

  @override
  String get helpTipsCard6Point7 =>
      'O choro parece invulgar, fraco ou com febre? Contacte o seu pediatra.';

  @override
  String get helpTipsCard7Title => 'Marcos de Crescimento';

  @override
  String get helpTipsCard7Subtitle =>
      'Alvos de peso, altura, perímetro cefálico.';

  @override
  String get helpTipsCard7Point1 =>
      'A maioria dos bebés recupera o peso de nascimento em 2 semanas e duplica-o por volta dos 5 meses.';

  @override
  String get helpTipsCard7Point2 =>
      'Seguir a SUA própria curva de crescimento importa mais do que qualquer número isolado.';

  @override
  String get helpTipsCard7Point3 =>
      'Registe peso, comprimento e perímetro cefálico em cada consulta.';

  @override
  String get helpTipsCard7Point4 =>
      'Grandes saltos acontecem durante surtos de crescimento: ~3 semanas, 6 semanas, 3 meses, 6 meses.';

  @override
  String get helpTipsCard7Point5 =>
      'As faixas de marcos são amplas — gatinhar entre os 6–11 meses é normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Registe as medidas no Monitorizador para ver a curva ao longo do tempo.';

  @override
  String get helpTipsCard7Point7 =>
      'Cruzou duas linhas de percentil para cima ou para baixo? Vale a pena discutir com o seu médico.';

  @override
  String get helpTipsCard8Title => 'Dentição';

  @override
  String get helpTipsCard8Subtitle => 'Sinais, alívio e o que NÃO é dentição.';

  @override
  String get helpTipsCard8Point1 =>
      'O primeiro dente aparece geralmente entre os 4–10 meses (enorme faixa normal).';

  @override
  String get helpTipsCard8Point2 =>
      'Sinais reais: baba, mastigar tudo, gengivas inchadas, irritabilidade leve.';

  @override
  String get helpTipsCard8Point3 =>
      'NÃO é dentição: febre alta, diarreia, erupção cutânea — consulte um médico para isso.';

  @override
  String get helpTipsCard8Point4 =>
      'Acalme com um mordedor arrefecido (não congelado) ou um pano frio limpo para mastigar.';

  @override
  String get helpTipsCard8Point5 =>
      'Evite géis/colares de dentição — acarretam riscos reais e pouco benefício.';

  @override
  String get helpTipsCard8Point6 =>
      'Comece a escovar desde o primeiro dente com uma mancha de pasta de dentes com flúor do tamanho de um grão de arroz.';

  @override
  String get helpTipsCard9Title => 'Banho & Cuidados com a Pele';

  @override
  String get helpTipsCard9Subtitle =>
      'Frequência do banho, cuidados com o coto, pele seca.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 banhos por semana são suficientes para bebés pequenos — banhos diários secam a pele.';

  @override
  String get helpTipsCard9Point2 =>
      'Dê banho de esponja até o coto umbilical cair (1–3 semanas); mantenha o coto seco.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura da água ~37–38°C — teste sempre com o pulso ou cotovelo primeiro.';

  @override
  String get helpTipsCard9Point4 =>
      'Nunca deixe o bebé sem vigilância na água, nem por um momento.';

  @override
  String get helpTipsCard9Point5 =>
      'Hidratante sem fragrância após o banho ajuda a pele seca ou descamada.';

  @override
  String get helpTipsCard9Point6 =>
      'A acne do bebé e a crosta láctea leve são normais e desaparecem sozinhas.';

  @override
  String get helpTipsCard10Title => 'Básico de Fraldas';

  @override
  String get helpTipsCard10Subtitle =>
      'Frequência de mudança, prevenção e cuidados com assaduras.';

  @override
  String get helpTipsCard10Point1 =>
      'Espere 6–10 mudanças de fralda por dia nas semanas de recém-nascido.';

  @override
  String get helpTipsCard10Point2 =>
      'Mude logo após cada cocó; durante a noite, uma mudança na hora da alimentação é suficiente, a menos que esteja suja.';

  @override
  String get helpTipsCard10Point3 =>
      'Previna assaduras: mude prontamente, seque suavemente e dê algum tempo diário sem fralda.';

  @override
  String get helpTipsCard10Point4 =>
      'Um creme de barreira espesso com óxido de zinco ao primeiro sinal de vermelhidão funciona melhor.';

  @override
  String get helpTipsCard10Point5 =>
      'Assaduras que são vermelho vivo, com bolhas ou duram 3+ dias precisam de um olhar médico.';

  @override
  String get helpTipsCard10Point6 =>
      'Limpe da frente para trás, especialmente para meninas.';

  @override
  String get helpTipsCard11Title => 'Tempo de Barriga para Baixo & Brincar';

  @override
  String get helpTipsCard11Subtitle =>
      'Construir pescoços fortes e cérebros felizes.';

  @override
  String get helpTipsCard11Point1 =>
      'Comece o tempo de barriga para baixo desde o primeiro dia: 2–3 minutos, algumas vezes por dia, sempre acordado e vigiado.';

  @override
  String get helpTipsCard11Point2 =>
      'Aumente para 15–30 minutos totais por dia aos 2–3 meses.';

  @override
  String get helpTipsCard11Point3 =>
      'O bebé odeia? Tente o tempo de barriga para baixo peito com peito ou uma toalha enrolada sob os braços.';

  @override
  String get helpTipsCard11Point4 =>
      'Falar, cantar e ler para o seu bebé é o melhor \"brinquedo\" de construção cerebral.';

  @override
  String get helpTipsCard11Point5 =>
      'Padrões de alto contraste fascinam recém-nascidos; objetos domésticos simples superam brinquedos sofisticados.';

  @override
  String get helpTipsCard11Point6 =>
      'Sem tempo de ecrã antes dos 18 meses (videochamadas com a família são aceitáveis).';

  @override
  String get helpTipsCard12Title => 'Quando Ligar ao Médico';

  @override
  String get helpTipsCard12Subtitle =>
      'Sinais de alerta que todos os pais devem saber.';

  @override
  String get helpTipsCard12Point1 =>
      'Abaixo dos 3 meses com febre ≥ 38°C: ligue imediatamente — dia ou noite.';

  @override
  String get helpTipsCard12Point2 =>
      'Dificuldade em respirar, lábios azuis ou grunhidos a cada respiração = emergência.';

  @override
  String get helpTipsCard12Point3 =>
      'Sinais de desidratação: menos fraldas molhadas, sem lágrimas, moleira afundada.';

  @override
  String get helpTipsCard12Point4 =>
      'Não se alimenta por várias vezes seguidas, ou vomita tudo (especialmente vómito verde).';

  @override
  String get helpTipsCard12Point5 =>
      'Invulgarmente mole, difícil de acordar ou um choro agudo inconsolável.';

  @override
  String get helpTipsCard12Point6 =>
      'Uma erupção cutânea que não desaparece quando pressionada com um copo.';

  @override
  String get helpTipsCard12Point7 =>
      'Confie no seu instinto — conhece o seu bebé melhor; nunca é \"incomodar\" o médico.';

  @override
  String get helpfulVideosScreenTitle => 'Vídeos Úteis';

  @override
  String get helpfulVideosSubtitle =>
      'Tópicos selecionados do YouTube para novos pais';

  @override
  String get helpfulVideosWatchOnYoutube => 'Ver no YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Não foi possível abrir o YouTube. Está instalado?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Incapaz de ligar aos routers da plataforma de links.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Amamentação';

  @override
  String get helpfulVideosGoodLatchTitle => 'Como Obter uma Boa Pega';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guia passo a passo para alcançar uma pega profunda que previne dor no mamilo e garante uma transferência eficiente de leite.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Aumentar a Produção de Leite Materno';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Dicas baseadas em evidências para aumentar a produção de leite, incluindo frequência de amamentação e posicionamento.';

  @override
  String get helpfulVideosPositionsTitle => 'Posições de Amamentação';

  @override
  String get helpfulVideosPositionsDescription =>
      'Posição de berço, berço cruzado, bola de futebol e deitado — encontre a posição mais confortável para si.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Extrair e Armazenar Leite Materno';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Como usar uma bomba tira-leite eficazmente e diretrizes de armazenamento seguro para leite extraído.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Massagem do Bebé';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Massagem Indiana do Bebé com Óleo';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Técnica tradicional de maalish usando óleo de coco ou sésamo — promove vínculo, crescimento e sono.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Massagem do Bebé para Alívio de Cólicas';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Movimentos suaves de massagem na barriga que ajudam a aliviar gases presos e dor de cólicas em bebés.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Rotina de Massagem de Corpo Inteiro do Bebé';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Uma rotina completa de massagem da cabeça aos pés para recém-nascidos e bebés pequenos — segura e relaxante.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Treino de Sono';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Estabelecer uma Rotina de Sono';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Como criar uma rotina de sono consistente e relaxante que sinaliza a hora de dormir ao cérebro do seu bebé.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Diretrizes de Sono Seguro (Prevenção da SMSI)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Recomendações de sono seguro da AAP — de costas para dormir, superfície firme, partilha de quarto e mais.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'Compreender as Janelas de Vigília';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Como cronometrar sestas por janelas de vigília adequadas à idade para prevenir cansaço excessivo e acordar à noite.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Métodos de Treino de Sono Gentis';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Visão geral do método Ferber, método de desvanecimento e abordagens sem choro — prós, contras e como escolher.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Acalmar o Choro';

  @override
  String get helpfulVideosFiveSTitle => 'Os 5 S\'s de Harvey Karp para Acalmar';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — o método comprovado para acalmar um recém-nascido irritado rapidamente.';

  @override
  String get helpfulVideosSwaddleTitle => 'Como Envolver um Recém-nascido';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Técnica correta de envolvimento que mantém o bebé aconchegado, seguro e a dormir mais tempo sem se soltar.';

  @override
  String get helpfulVideosColicTitle => 'Compreender as Cólicas';

  @override
  String get helpfulVideosColicDescription =>
      'O que são cólicas, o que as causa e estratégias baseadas em evidências que podem ajudar a reduzir o choro intenso.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'Porta-bebés para Acalmar o Choro';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Como o uso de porta-bebés reduz o choro, apoia o desenvolvimento e permite-lhe ficar com as mãos livres.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Primeiros Alimentos';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Começar Sólidos aos 6 Meses';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Sinais de prontidão para alimentos sólidos, o que oferecer primeiro e como introduzir novos sabores com segurança.';

  @override
  String get helpfulVideosBlwTitle => 'Guia de Baby-Led Weaning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introdução ao BLW — oferecer alimentos macios para comer com as mãos desde o início em vez de purés, e como fazê-lo com segurança.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Primeiros Alimentos Indianos para o Bebé';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, água de lentilhas, papa de ragi e outros alimentos tradicionais indianos perfeitos para os primeiros comedores.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Introduzir Alergénios com Segurança';

  @override
  String get helpfulVideosAllergensDescription =>
      'Como e quando introduzir os principais alergénios (amendoins, ovos, laticínios, peixe) para reduzir o risco de alergia.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Todos os pais se sentem sobrecarregados às vezes.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Não precisa de ser perfeito — apenas presente.';

  @override
  String get reassuranceMsgAskForHelp => 'Pedir ajuda é um sinal de força.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'O seu bebé sabe que o ama.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Esta fase vai passar.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Descanse quando puder.';

  @override
  String get reassuranceMsgYouAreEnough => 'Você é suficiente.';

  @override
  String get reassuranceMsgTrustInstincts => 'Confie nos seus instintos.';

  @override
  String get reassuranceMsgOkayToCry => 'Não há problema em chorar também.';

  @override
  String get reassuranceMsgNotAlone => 'Não está sozinho(a).';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'O facto de estar preocupado(a) significa que é um bom pai/mãe.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progresso sobre perfeição — todos os dias.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fundação Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Linha de apoio à saúde mental gratuita 24/7 — ligue a qualquer momento, dia ou noite.';

  @override
  String get reassuranceHelplineICallName => 'Serviços de Saúde Mental';

  @override
  String get reassuranceHelplineICallDescription =>
      'Aconselhamento psicológico gratuito — Seg–Sáb, 08:00 às 22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Linha de Apoio Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Apoio emocional e prevenção do suicídio — Seg–Sex, 08:00 às 22:00.';

  @override
  String get reassuranceAppBarTitle => 'Está a fazer um ótimo trabalho';

  @override
  String get reassuranceSupportHelplinesTitle => 'Linhas de Apoio';

  @override
  String get reassuranceMoreRemindersTitle => 'Mais Lembretes';

  @override
  String get reassuranceReminderForYouLabel => 'UM LEMBRETE PARA SI';

  @override
  String get reassuranceTapForNextLabel =>
      'Toque para o próximo contexto de modelo';

  @override
  String get reassuranceBreathingExerciseTitle => 'Exercício de Respiração';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respiração em caixa 4-4-4 para acalmar o seu sistema nervoso';

  @override
  String get reassuranceReadyLabel => 'Pronto';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inspire';

  @override
  String get reassuranceBreathPhaseHold => 'Retenha';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Expire';

  @override
  String get reassuranceBreathPhaseRest => 'Descanse';

  @override
  String get reassuranceBreathChipIn => 'Inspire';

  @override
  String get reassuranceBreathChipHold => 'Retenha';

  @override
  String get reassuranceBreathChipOut => 'Expire';

  @override
  String get reassuranceStopExerciseButton => 'Parar Exercício';

  @override
  String get reassuranceStartBreathingButton => 'Iniciar Respiração';

  @override
  String get reassuranceCallButton => 'Ligar';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Ciclos concluídos: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Não foi possível abrir o marcador para $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Monitorizador de Água';

  @override
  String get waterTrackerAppBarSubtitle => 'Mantenha-se hidratado(a).';

  @override
  String get waterTrackerTodaysLogTitle => 'Registo de Hoje';

  @override
  String get waterTrackerErrorLoadingData => 'Erro ao carregar dados';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'de ${goal}ml meta';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Adição Rápida';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Não foi possível guardar — verifique a sua ligação e tente novamente.';

  @override
  String get vaccinationAgeBirth => 'Nascimento';

  @override
  String get vaccinationAge6Weeks => '6 Semanas';

  @override
  String get vaccinationAge10Weeks => '10 Semanas';

  @override
  String get vaccinationAge14Weeks => '14 Semanas';

  @override
  String get vaccinationAge6Months => '6 Meses';

  @override
  String get vaccinationAge9Months => '9 Meses';

  @override
  String get vaccinationAge12Months => '12 Meses';

  @override
  String get vaccinationAge15Months => '15 Meses';

  @override
  String get vaccinationAge18Months => '18 Meses';

  @override
  String get vaccinationAge2Years => '2 Anos';

  @override
  String get vaccinationAge4To6Years => '4–6 Anos';

  @override
  String get vaccinationScheduleTitle => 'Calendário de Vacinação';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Monitore marcos de imunização.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Configure primeiro os detalhes do bebé';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Adicione a data de nascimento do seu bebé para podermos criar um calendário de vacinação personalizado.';

  @override
  String get vaccinationAppBarTitle => 'Vacinação';

  @override
  String get vaccinationAppBarSubtitle =>
      'Monitore as vacinas do seu filho e mantenha-o protegido';

  @override
  String get vaccinationOnTrackTitle => 'Está no caminho certo';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vacinas estão em atraso',
      one: '1 vacina está em atraso',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Nenhuma vacina em atraso neste momento.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Por favor, consulte o seu pediatra.';

  @override
  String get vaccinationGivenLabel => 'vacinas dadas';

  @override
  String get vaccinationCompletedLabel => 'Concluído';

  @override
  String get vaccinationAgeGroupsTitle => 'Grupos Etários';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Monitore vacinas por idade';

  @override
  String get vaccinationSearchHint => 'Pesquisar vacinas ou doenças...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'Sem vacinas neste grupo etário.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Sem correspondências para \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Devido em';

  @override
  String get vaccinationStatusLabel => 'Estado';

  @override
  String get vaccinationStatusDone => 'CONCLUÍDO';

  @override
  String get vaccinationStatusOverdue => 'EM ATRASO';

  @override
  String get vaccinationStatusUpcoming => 'Próximo';

  @override
  String get vaccinationNotesLabel => 'Notas';

  @override
  String get vaccinationAddNoteLabel => 'Adicionar Nota';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title desmarcado';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marcado como concluído';
  }

  @override
  String get vaccinationUndoButton => 'Desfazer';

  @override
  String get vaccinationMarkDoneButton => 'Marcar como Concluído';

  @override
  String get vaccinationStatusCompleted => 'Concluído';

  @override
  String get vaccinationStatusDueNow => 'Devido Agora';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Sair do aplicativo?';

  @override
  String get shellExitAppBody => 'Tem certeza de que deseja sair do One Baby?';

  @override
  String get shellCancelButton => 'Cancelar';

  @override
  String get shellExitButton => 'Sair';

  @override
  String get shellNavHome => 'Início';

  @override
  String get shellNavCry => 'Choro';

  @override
  String get shellNavSleep => 'Sono';

  @override
  String get shellNavRemind => 'Lembretes';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'CUIDADO INTELIGENTE COM IA PARA PAIS';

  @override
  String get splashLoading => 'CARREGANDO...';

  @override
  String get toolCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifique o que o choro do seu bebê significa usando IA.';

  @override
  String get toolSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get toolSleepPredictionDescription =>
      'Previsão da próxima janela de sono com tecnologia de IA.';

  @override
  String get toolTrackerTitle => 'Rastreador';

  @override
  String get toolTrackerDescription =>
      'Alimentação, sono, fraldas, gráficos de crescimento e resumo.';

  @override
  String get toolVaccinationTitle => 'Rastreador de Vacinação';

  @override
  String get toolVaccinationDescription =>
      'Calendário de imunização e acompanhamento de doses.';

  @override
  String get toolDietChartTitle => 'Tabela Alimentar';

  @override
  String get toolDietChartDescription =>
      'Introdução alimentar e planos de dieta adequados à idade.';

  @override
  String get toolUsefulTipsTitle => 'Dicas Úteis';

  @override
  String get toolUsefulTipsDescription =>
      'Dicas de parentalidade baseadas em evidências organizadas por idade.';

  @override
  String get toolMythbustersTitle => 'Mitos e Verdades';

  @override
  String get toolMythbustersDescription =>
      'Desmistifique crenças comuns sobre o cuidado com o bebê.';

  @override
  String get toolHealthRecordsTitle => 'Registros de Saúde';

  @override
  String get toolHealthRecordsDescription =>
      'Registros eletrônicos de saúde do seu bebê.';

  @override
  String get toolRemindersTitle => 'Lembretes';

  @override
  String get toolRemindersDescription => 'Agende e gerencie lembretes do bebê.';

  @override
  String get toolSoundsTitle => 'Sons';

  @override
  String get toolSoundsDescription =>
      'Ruído branco e canções de ninar relaxantes para seu bebê.';

  @override
  String get toolCommunityChatTitle => 'Chat da Comunidade';

  @override
  String get toolCommunityChatDescription =>
      'Conecte-se e compartilhe experiências com outros pais.';

  @override
  String get toolMemoriesTitle => 'Memórias';

  @override
  String get toolMemoriesDescription => 'Capture marcos e momentos especiais.';

  @override
  String get toolMilestonesTitle => 'Marcos do Desenvolvimento';

  @override
  String get toolMilestonesDescription =>
      'Celebre cada pequeno passo (primeiro sorriso, sentar, engatinhar…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Recursos Disponíveis';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Módulos Personalizados';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Nenhum módulo correspondeu a \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Todas as Ferramentas';

  @override
  String get allToolsScreenSubtitle =>
      'Explore atalhos e recursos\npersonalizados de parentalidade.';

  @override
  String get allToolsSearchHint => 'Buscar atalhos...';

  @override
  String get allToolsUtilityTag => 'UTILITÁRIO';

  @override
  String get milestonesScreenTitle => 'Marcos do Desenvolvimento';

  @override
  String get milestonesScreenSubtitle => 'Celebre cada pequeno passo ❤';

  @override
  String get milestoneProgressHeading => 'Progresso dos Marcos';

  @override
  String get milestonesHeroTitle =>
      'Acompanhe os momentos especiais do seu bebê';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Marcos alcançados';

  @override
  String get milestonesNoNeedToTypeTitle => 'Não precisa digitar!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Apenas toque quando acontecer. Nós anotaremos a data para você.';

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
      other: '$days dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anos',
      one: '1 ano',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Ainda não';

  @override
  String get milestoneMarkAsDoneButton => 'Marcar como concluído';

  @override
  String get milestoneFirstSmileTitle => 'Primeiro Sorriso';

  @override
  String get milestoneFirstSmileSubtitle => 'Sorrindo pela primeira vez';

  @override
  String get milestoneFirstLaughTitle => 'Primeira Risada';

  @override
  String get milestoneFirstLaughSubtitle => 'Rindo alto';

  @override
  String get milestoneRollsOverTitle => 'Virando-se';

  @override
  String get milestoneRollsOverSubtitle => 'Virando da barriga para as costas';

  @override
  String get milestoneFirstSitTitle => 'Sentando-se';

  @override
  String get milestoneFirstSitSubtitle => 'Sentando sem apoio';

  @override
  String get milestoneFirstCrawlTitle => 'Engatinhando';

  @override
  String get milestoneFirstCrawlSubtitle => 'Engatinhando com mãos e joelhos';

  @override
  String get milestoneFirstStandTitle => 'Ficando de Pé';

  @override
  String get milestoneFirstStandSubtitle => 'Ficando de pé com apoio';

  @override
  String get milestoneWaveByeTitle => 'Dando Tchau';

  @override
  String get milestoneWaveByeSubtitle => 'Acenando tchau';

  @override
  String get milestoneFirstClapTitle => 'Primeira Palma';

  @override
  String get milestoneFirstClapSubtitle => 'Batendo palmas';

  @override
  String get milestoneFirstWordTitle => 'Primeira Palavra';

  @override
  String get milestoneFirstWordSubtitle => 'Dizendo a primeira palavra';

  @override
  String get milestoneFirstStepsTitle => 'Primeiros Passos';

  @override
  String get milestoneFirstStepsSubtitle => 'Andando sem apoio';

  @override
  String get trackerAppBarTitle => 'Rastreador do Bebê';

  @override
  String get trackerAppBarSubtitle => 'Rastrear · Cuidar · Crescer';

  @override
  String get trackerLogsButton => 'Registros';

  @override
  String get trackerUndoButton => 'DESFAZER';

  @override
  String get trackerSectionFeed => 'ALIMENTAÇÃO';

  @override
  String trackerCountToday(int count) {
    return '$count hoje';
  }

  @override
  String get trackerBreastfeedingHeading => 'Amamentação';

  @override
  String get trackerBottleSolidHeading => 'Mamadeira e sólidos';

  @override
  String get updateRequiredTitle => 'Atualizar o One Baby';

  @override
  String get updateRequiredBody =>
      'Esta versão está desatualizada. Atualize para continuar usando o One Baby — leva só um instante.';

  @override
  String get updateRequiredButton => 'Atualizar agora';

  @override
  String get updateRequiredStoreError =>
      'Não foi possível abrir a loja. Procure One Baby no Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Amamentação\nEsquerda';

  @override
  String get trackerBreastfeedingRight => 'Amamentação\nDireita';

  @override
  String get trackerTapToStop => 'Toque para parar';

  @override
  String get trackerTapToStart => 'Toque para iniciar';

  @override
  String get trackerTapToLog => 'Toque para registrar';

  @override
  String get trackerLabelBottle => 'Mamadeira';

  @override
  String get trackerLabelSolidFood => 'Alimento Sólido';

  @override
  String get trackerLabelSolid => 'Sólido';

  @override
  String get trackerLabelDiaper => 'Fralda';

  @override
  String get trackerLabelSleep => 'Sono';

  @override
  String get trackerLabelPump => 'Extração';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'EXTRAÇÃO';

  @override
  String get trackerPumpingInProgress => 'EXTRAINDO…';

  @override
  String get trackerDiaperUppercase => 'FRALDA';

  @override
  String get trackerSleepUppercase => 'SONO';

  @override
  String get trackerAwake => 'Acordado';

  @override
  String get trackerSleepingEllipsis => 'Dormindo...';

  @override
  String get trackerBabyIsSleepingNow => 'O bebê está dormindo agora';

  @override
  String get trackerBabyIsCurrentlyAwake => 'O bebê está acordado agora';

  @override
  String get trackerStartSleepButton => 'Iniciar Sono';

  @override
  String get trackerStopSleepButton => 'Parar Sono';

  @override
  String get trackerGrowthUppercase => 'CRESCIMENTO';

  @override
  String get trackerGrowthMetricWeight => 'Peso';

  @override
  String get trackerGrowthMetricHeight => 'Altura';

  @override
  String get trackerGrowthMetricHead => 'Cabeça';

  @override
  String get trackerHeadCircumference => 'Circunferência da Cabeça';

  @override
  String get trackerLatestEntry => 'Última entrada';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Baixa';

  @override
  String get trackerTempStatusHigh => 'Alta';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Molhada';

  @override
  String get trackerDiaperDirty => 'Suja';

  @override
  String get trackerDiaperMixed => 'Mista';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label registrado';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Muito curto para registrar — sono descartado';

  @override
  String get trackerLogSyncFailedError =>
      'Salvo somente neste dispositivo — verifique sua conexão e tente sincronizar novamente.';

  @override
  String get trackerSleepStarted => 'Sono iniciado';

  @override
  String get trackerPumpStarted => 'Extração iniciada';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Peito $side iniciado';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Peito $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sessão de Extração';

  @override
  String get trackerSleepStreamLabel => 'Fluxo de Sono';

  @override
  String get trackerStopButton => 'PARAR';

  @override
  String get trackerLogAFeedTitle => 'Registrar Alimentação';

  @override
  String get trackerPickLoggingCategory => 'Escolha uma categoria';

  @override
  String get trackerStartLeft => 'Iniciar Esquerda';

  @override
  String get trackerStartRight => 'Iniciar Direita';

  @override
  String get trackerEnterVolume => 'Insira o volume';

  @override
  String get trackerFoodName => 'Nome do alimento';

  @override
  String get trackerBottleFeedTitle => 'Mamadeira';

  @override
  String get trackerHowMuchDidBabyDrink => 'Quanto o bebê bebeu?';

  @override
  String get trackerCancelButton => 'Cancelar';

  @override
  String get trackerManualFeedTitle => 'Adicionar mamada';

  @override
  String get trackerManualFeedSubtitle =>
      'Registrar uma mamada que já aconteceu';

  @override
  String get trackerStartOrManualSubtitle => 'Como quer registrar isto?';

  @override
  String get trackerStartTimerLabel => 'Iniciar cronômetro';

  @override
  String get trackerStartTimerHint => 'Acompanhe ao vivo a partir de agora';

  @override
  String get trackerEnterManuallyLabel => 'Inserir manualmente';

  @override
  String get trackerEnterManuallyHint => 'Já aconteceu — escolha o horário';

  @override
  String get trackerManualPumpTitle => 'Adicionar extração';

  @override
  String get trackerManualPumpSubtitle =>
      'Registrar uma extração que já aconteceu';

  @override
  String get trackerManualSleepTitle => 'Adicionar sono';

  @override
  String get trackerManualSleepSubtitle =>
      'Registrar uma soneca que já aconteceu';

  @override
  String trackerManualStartedAt(String time) {
    return 'Começou $time';
  }

  @override
  String get trackerManualToday => 'Hoje';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registrar';

  @override
  String get trackerManualDurationError =>
      'Digite uma duração entre 1 e 1440 minutos';

  @override
  String get trackerSaveDataButton => 'Salvar Dados';

  @override
  String get trackerEnterVolumeRangeError =>
      'Insira um volume entre 1 e 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Alimento Sólido';

  @override
  String get trackerWhatDidBabyEat => 'O que o bebê comeu?';

  @override
  String get trackerSolidFoodHint => 'ex: Banana amassada, mingau';

  @override
  String get trackerSaveLogButton => 'Salvar Registro';

  @override
  String get trackerDiaperChangeTitle => 'Troca de Fralda';

  @override
  String get trackerWhatKindWasIt => 'Como estava a fralda?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sessão de Extração Concluída';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Quanto você extraiu? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Pular Volume';

  @override
  String get trackerConfirmSaveButton => 'Confirmar Salvamento';

  @override
  String get trackerLogGrowthTitle => 'Registrar Crescimento';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Qual medida você está adicionando?';

  @override
  String get trackerSaveButton => 'Salvar';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Insira um(a) $metric entre $lo e $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Registrar Temperatura';

  @override
  String get trackerWhatsBabysTemperature => 'Qual a temperatura do bebê?';

  @override
  String get trackerLogTemperatureButton => 'Registrar Temperatura';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Insira uma temperatura entre $lo e $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Entenda o choro do seu bebê com insights de IA';

  @override
  String get homeSlideCryAnalyzerButton => 'Analisar Agora';

  @override
  String get homeSlideHealthRecordTitle => 'Registro de Saúde';

  @override
  String get homeSlideTrackerTitle => 'Rastreador do Bebê';

  @override
  String get homeQuickToolDietChart => 'Tabela Alimentar';

  @override
  String get homeQuickToolSounds => 'Sons';

  @override
  String get homeQuickToolVaccination => 'Vacinação';

  @override
  String get homeQuickToolCommunity => 'Comunidade';

  @override
  String get homeQuickToolMilestones => 'Marcos';

  @override
  String get homeQuickToolMemories => 'Memórias';

  @override
  String get homeGreetingHello => 'Olá,';

  @override
  String get homeDefaultBabyName => 'Seu Bebê';

  @override
  String get homeWelcomeGreeting => 'Bem-vindo 👋';

  @override
  String get homeSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Preveja a próxima janela de sono do seu bebê com precisão.';

  @override
  String get homeViewSleepPredictionButton => 'Ver Previsão de Sono';

  @override
  String get homeSmartToolsSectionTitle => 'FERRAMENTAS INTELIGENTES';

  @override
  String get homeSectionViewAll => 'Ver Tudo';

  @override
  String get homeTodaysRhythmTitle => 'Ritmo de Hoje';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'REGISTRO RÁPIDO';

  @override
  String get homeQuickLogFeedTitle => 'Alimentação';

  @override
  String get homeQuickLogSleepTitle => 'Sono';

  @override
  String get homeQuickLogPumpTitle => 'Extração';

  @override
  String get homeQuickLogDiaperTitle => 'Fralda';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonecas',
      one: '1 soneca',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Dica do Dia';

  @override
  String get homeOpenFullTrackerButton => 'Abrir rastreador completo →';

  @override
  String get homeLogAFeedSheetTitle => 'Registrar alimentação';

  @override
  String get homeFeedOptionBreastLeft => 'Amamentar — Esquerda';

  @override
  String get homeFeedLabelBreastLeft => 'Peito Esquerdo';

  @override
  String get homeFeedOptionBreastRight => 'Amamentar — Direita';

  @override
  String get homeFeedLabelBreastRight => 'Peito Direito';

  @override
  String get homeFeedOptionBottle => 'Mamadeira — inserir ml';

  @override
  String get homeBottleFeedSheetTitle => 'Mamadeira';

  @override
  String get homeFeedLabelBottle => 'Mamadeira';

  @override
  String get homeFeedOptionSolid => 'Sólido — inserir nome';

  @override
  String get homeSolidFoodSheetTitle => 'Alimento sólido';

  @override
  String get homeSolidFoodHint => 'ex: Banana amassada';

  @override
  String get homeFeedLabelSolid => 'Sólido';

  @override
  String get homeLogPumpingSheetTitle => 'Registrar extração';

  @override
  String get homePumpLabel => 'Extração';

  @override
  String get homeLogDiaperSheetTitle => 'Registrar troca de fralda';

  @override
  String get homeDiaperKindWet => 'Molhada';

  @override
  String get homeDiaperKindDirty => 'Suja';

  @override
  String get homeDiaperKindMixed => 'Mista';

  @override
  String get homeDiaperLabel => 'Fralda';

  @override
  String get homeAmountVolumeError => 'Insira um volume entre 1 e 500 ml';

  @override
  String get homeGenericSaveButton => 'Salvar';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note registrado';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label registrado';
  }

  @override
  String get homeTipDailyRoutine =>
      'Siga uma rotina antes de dormir para ajudar seu bebê a dormir mais rápido.';

  @override
  String get homeTipTummyTime =>
      'O tempo de barriga para baixo enquanto acordado fortalece os músculos do pescoço e ombros.';

  @override
  String get homeTipHungerCues =>
      'Responda aos sinais precoces de fome — levar as mãos à boca vem antes do choro.';

  @override
  String get homeTipDimRoom =>
      'Um quarto calmo e com luz baixa à noite ajuda o bebê a distinguir o dia da noite.';

  @override
  String get homeTipTalkSing =>
      'Fale e cante para seu bebê com frequência — isso desenvolve a linguagem desde o primeiro dia.';

  @override
  String get homeTipBurping =>
      'Faça o bebê arrotar no meio e após cada mamada para reduzir gases.';

  @override
  String get homeTipWakeWindows =>
      'Observe as janelas de vigília: um bebê exausto tem mais dificuldade para dormir.';

  @override
  String get homeTipSkinToSkin =>
      'O contato pele a pele acalma o bebê e ajuda a regular a temperatura.';

  @override
  String get homeTipSterilise =>
      'Esterilize mamadeiras e lave as mãos antes de preparar cada mamada.';

  @override
  String get homeTipWetDiapers =>
      'Monitore as fraldas molhadas — 6 ou mais por dia geralmente indicam que o bebê está se alimentando bem.';

  @override
  String get homeTipCereal =>
      'Nunca adicione cereal à mamadeira, a menos que seu pediatra recomende.';

  @override
  String get homeTipReadDaily =>
      'Leia para seu bebê diariamente — até recém-nascidos adoram o ritmo da sua voz.';

  @override
  String get homeTipOneFoodAtATime =>
      'Ofereça um alimento novo por vez e espere 3 dias antes do próximo.';

  @override
  String get homeTipBareCrib =>
      'Mantenha o berço vazio: sem travesseiros, cobertores ou brinquedos para um sono seguro.';

  @override
  String get bottomNavHome => 'Início';

  @override
  String get bottomNavCry => 'Choro';

  @override
  String get bottomNavQuickLog => 'Registro Rápido';

  @override
  String get bottomNavReminders => 'Lembretes';

  @override
  String get bottomNavProfile => 'Perfil';

  @override
  String get phoneOtpInvalidNumber =>
      'Insira um número de celular válido de 10 dígitos';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Código enviado para +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Insira o código';

  @override
  String get phoneOtpLoginTitle => 'Login com telefone';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Enviamos um código de 6 dígitos para +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Enviaremos um código de 6 dígitos para verificar seu número.';

  @override
  String get phoneOtpMobileNumberHint => 'Número de celular';

  @override
  String get phoneOtpSendCodeButton => 'Enviar Código';

  @override
  String get phoneOtpVerifyContinueButton => 'Verificar e Continuar';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Reenviar código em ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Reenviar código';

  @override
  String get phoneOtpChangeNumberButton => 'Alterar número';

  @override
  String get authEnterEmailFirst =>
      'Insira seu e-mail acima e toque em Esqueceu a senha.';

  @override
  String get authResetLinkSentIfExists =>
      'Se uma conta existir para esse e-mail, um link de redefinição foi enviado.';

  @override
  String get authResetEmailFailed =>
      'Não foi possível enviar o e-mail de redefinição. Tente novamente.';

  @override
  String get authYourNameLabel => 'Seu Nome';

  @override
  String get authYourNameHint => 'ex: Maria Silva';

  @override
  String get authNameRequiredError => 'O nome é obrigatório';

  @override
  String get authEmailAddressLabel => 'Endereço de e-mail';

  @override
  String get authEmailAddressHint => 'voce@exemplo.com';

  @override
  String get authEmailRequiredError => 'O e-mail é obrigatório';

  @override
  String get authEmailInvalidError => 'Insira um e-mail válido';

  @override
  String get authPasswordLabel => 'Senha';

  @override
  String get authPasswordHint => 'Mín. 6 caracteres';

  @override
  String get authPasswordRequiredError => 'A senha é obrigatória';

  @override
  String get authPasswordTooShortError =>
      'A senha deve ter pelo menos 8 caracteres';

  @override
  String get authPasswordComplexityError =>
      'A senha deve conter uma letra e um número';

  @override
  String get authForgotPasswordLink => 'Esqueceu a senha?';

  @override
  String get authSignInButton => 'Entrar';

  @override
  String get authSignUpButton => 'Cadastrar-se';

  @override
  String get authOrContinueWith => 'ou continue com';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefone';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Não tem uma conta? ';

  @override
  String get authHaveAccountPrompt => 'Já tem uma conta? ';

  @override
  String get authContinueAsDemo => 'Continuar como Demonstração';

  @override
  String get authGoogleSignInUnavailable =>
      'Login com Google indisponível — configuração ausente.';

  @override
  String get authGoogleSignInFailed =>
      'Login com Google falhou. Tente novamente.';

  @override
  String get authAppleSignInFailed =>
      'Login com Apple falhou. Tente novamente.';

  @override
  String get babyDetailsPhotoPickerError =>
      'Não foi possível abrir o seletor de fotos';

  @override
  String get babyDetailsSelectDobError =>
      'Selecione a data de nascimento do seu bebê';

  @override
  String get babyDetailsSelectGenderError => 'Selecione o gênero do seu bebê';

  @override
  String get babyDetailsDefaultBabyName => 'Seu Bebê';

  @override
  String get babyDetailsSaveError =>
      'Não foi possível salvar. Tente novamente.';

  @override
  String get babyDetailsAppBarTitle => 'Conte-nos sobre seu bebê';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Vamos personalizar a jornada do seu pequeno';

  @override
  String get babyDetailsNameLabel => 'Nome do bebê (opcional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Data de nascimento';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Selecione a data';

  @override
  String get babyDetailsGenderLabel => 'Gênero';

  @override
  String get babyDetailsGenderBoy => 'Menino';

  @override
  String get babyDetailsGenderGirl => 'Menina';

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
  String get babyDetailsDimensionsLabel => 'Dimensões';

  @override
  String get babyDetailsOptionalTag => '(opcional)';

  @override
  String get babyDetailsHeightLabel => 'Altura';

  @override
  String get babyDetailsWeightLabel => 'Peso';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Circunferência da cabeça';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Salvar todos os detalhes';

  @override
  String get babyDetailsSkipButton => 'Pular por enquanto';

  @override
  String get languageChooseYourLanguageTitle => 'Escolha seu Idioma';

  @override
  String get languageChangeAnytimeInSettings =>
      'Você pode alterar isso a qualquer momento nas Configurações.';

  @override
  String get languageSearchHint => 'Buscar idiomas';

  @override
  String get languageNoLanguagesFound => 'Nenhum idioma encontrado';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Tente buscar com palavras-chave diferentes';

  @override
  String get languageRecommendedSectionTitle => 'RECOMENDADO';

  @override
  String get languageIndianLanguagesSectionTitle => 'IDIOMAS INDIANOS';

  @override
  String languageCountLanguages(int count) {
    return '$count idiomas';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'IDIOMAS POR PAÍS';

  @override
  String languageCountCountries(int count) {
    return '$count países';
  }

  @override
  String get languageShowLess => 'Mostrar menos';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count mais idiomas';
  }

  @override
  String get languageIndianLanguagesLabel => 'Idiomas Indianos';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count mais países';
  }

  @override
  String get languageCountryLanguagesLabel => 'Idiomas por País';

  @override
  String get languageContinueButton => 'Continuar';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Mais Idiomas Indianos';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Idiomas indianos adicionais estarão disponíveis em breve!';

  @override
  String get languageMoreCountriesDialogTitle => 'Mais Países';

  @override
  String get languageMoreCountriesDialogBody =>
      'Países adicionais estarão disponíveis em breve!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Painel';

  @override
  String get adminTabUsers => 'Usuários';

  @override
  String get adminTabMessages => 'Mensagens';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Amostras';

  @override
  String get adminTabTools => 'Ferramentas';

  @override
  String get adminPanelTitle => 'Painel Administrativo';

  @override
  String get adminNoAccessTitle => 'Sem Acesso';

  @override
  String get adminAccessRequiredBody => 'Acesso administrativo necessário';

  @override
  String get adminStatTotalUsers => 'Total de Usuários';

  @override
  String get adminStatActiveUsers => 'Usuários Ativos';

  @override
  String get adminStatMessages => 'Mensagens';

  @override
  String get adminStatCryAnalyses => 'Análises de Choro';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Amostras de Choro';

  @override
  String get adminDashboardHeading => 'Painel Administrativo';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Visão Geral da Plataforma One Baby';

  @override
  String get adminPlatformStatsHeading => 'Estatísticas da Plataforma';

  @override
  String get adminSearchUsersHint => 'Buscar usuários…';

  @override
  String get adminFilterAll => 'Todos';

  @override
  String get adminFilterAdmins => 'Administradores';

  @override
  String get adminFilterUsers => 'Usuários';

  @override
  String get adminFilterBanned => 'Banidos';

  @override
  String get adminNoUsersFound => 'Nenhum usuário encontrado';

  @override
  String adminErrorWithMessage(String message) {
    return 'Erro: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Excluir Usuário';

  @override
  String adminDeleteUserBody(String name) {
    return 'Excluir $name? Isso não pode ser desfeito.';
  }

  @override
  String get adminCancelButton => 'Cancelar';

  @override
  String get adminDeleteButton => 'Excluir';

  @override
  String get adminUnknownLabel => 'Desconhecido';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Banido';

  @override
  String get adminMakeAdminAction => 'Tornar Admin';

  @override
  String get adminRemoveAdminAction => 'Remover Admin';

  @override
  String get adminUnbanUserAction => 'Desbanir Usuário';

  @override
  String get adminBanUserAction => 'Banir Usuário';

  @override
  String adminSelectedCount(int count) {
    return '$count selecionados';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count mensagens';
  }

  @override
  String get adminSelectAction => 'Selecionar';

  @override
  String get adminNoMessages => 'Nenhuma mensagem';

  @override
  String get adminDeleteMessageTitle => 'Excluir Mensagem';

  @override
  String get adminDeleteMessageBody =>
      'Excluir esta mensagem? Isso não pode ser desfeito.';

  @override
  String get adminDeleteMessagesTitle => 'Excluir Mensagens';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Excluir $count mensagens?';
  }

  @override
  String get adminBadgeAi => 'IA';

  @override
  String get adminBadgeUser => 'Usuário';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Novo';

  @override
  String get adminNoPrompts => 'Nenhum prompt';

  @override
  String get adminEditPromptTitle => 'Editar Prompt';

  @override
  String get adminNewPromptTitle => 'Novo Prompt';

  @override
  String get adminNameFieldLabel => 'Nome';

  @override
  String get adminContentFieldLabel => 'Conteúdo';

  @override
  String get adminSaveButton => 'Salvar';

  @override
  String get adminDeletePromptTitle => 'Excluir Prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'este prompt';

  @override
  String get adminUntitledLabel => 'Sem título';

  @override
  String get adminBadgeActive => 'Ativo';

  @override
  String adminSamplesCount(int count) {
    return '$count amostras';
  }

  @override
  String get adminNoCrySamples => 'Nenhuma amostra de choro';

  @override
  String get adminEditSampleTitle => 'Editar Amostra';

  @override
  String get adminNewCrySampleTitle => 'Nova Amostra de Choro';

  @override
  String get adminLabelFieldHint => 'Rótulo (ex: Fome)';

  @override
  String get adminAudioUrlFieldLabel => 'URL do Áudio';

  @override
  String get adminNotesFieldLabel => 'Notas';

  @override
  String get adminDeleteSampleTitle => 'Excluir Amostra';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Excluir \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'esta amostra';

  @override
  String get adminToggleToolVisibilityBody =>
      'Alternar visibilidade da ferramenta para todos os usuários';

  @override
  String get adminHiddenToolsSaved => 'Ferramentas ocultas salvas';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Falha ao salvar ferramentas ocultas: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analisador de Choro';

  @override
  String get adminDefaultToolSleepTracker => 'Rastreador de Sono';

  @override
  String get adminDefaultToolDailyTracker => 'Rastreador Diário';

  @override
  String get adminDefaultToolVaccination => 'Vacinação';

  @override
  String get adminDefaultToolReminders => 'Lembretes';

  @override
  String get adminDefaultToolMemories => 'Memórias';

  @override
  String get adminDefaultToolCommunity => 'Comunidade';

  @override
  String get adminDefaultToolSoothingSounds => 'Sons Relaxantes';

  @override
  String get adminDefaultToolTipsAdvice => 'Dicas e Conselhos';

  @override
  String get adminDefaultToolWaterTracker => 'Rastreador de Água';

  @override
  String get notificationsScreenTitle => 'Notificações';

  @override
  String get notificationsTimeJustNow => 'Agora mesmo';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m atrás';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}h atrás';
  }

  @override
  String get notificationsTimeYesterday => 'Ontem';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}d atrás';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}s atrás';
  }

  @override
  String get notificationsEmptyTitle => 'Nenhuma notificação ainda';

  @override
  String get notificationsEmptyBody =>
      'Você está em dia! Avisaremos sobre lembretes, marcos e dicas úteis.';

  @override
  String get notificationsSetReminderButton => 'Definir um Lembrete';

  @override
  String get notificationsErrorTitle =>
      'Não foi possível carregar as notificações';

  @override
  String get notificationsErrorBody =>
      'Verifique sua conexão e tente novamente.';

  @override
  String get notificationsTryAgainButton => 'Tentar Novamente';

  @override
  String get communityScreenTitle => 'Comunidade';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 meses';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 meses';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 meses';

  @override
  String get communityCategorySleep => 'Sono';

  @override
  String get communityLoadError => 'Não foi possível carregar a comunidade';

  @override
  String get communityComposerHint => 'Digite algo...';

  @override
  String get communityPostFailed => 'Não foi possível postar — tente novamente';

  @override
  String get communityHideReplies => 'Ocultar respostas';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count respostas a mais',
      one: 'Ver 1 resposta a mais',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Pai/Mãe';

  @override
  String get communityMenuDelete => 'Excluir publicação';

  @override
  String get communityMenuReport => 'Denunciar publicação';

  @override
  String get communityMenuBlock => 'Bloquear este usuário';

  @override
  String get communityDeleteConfirmTitle => 'Excluir esta publicação?';

  @override
  String get communityReportedToast =>
      'Obrigado pela denúncia. Vamos analisar esta publicação.';

  @override
  String get communityBlockedToast =>
      'Você não verá mais as publicações deste usuário.';

  @override
  String get communityRulesTitle => 'Regras da comunidade';

  @override
  String get communityRulesBody =>
      'Este é um espaço gentil e de apoio para mães e pais. Ao publicar, você concorda em não compartilhar conteúdo ofensivo, de ódio, sexual ou de assédio, nem spam. Publicações que violam estas regras são removidas, e você pode denunciar ou bloquear qualquer pessoa que as viole.';

  @override
  String get communityRulesAgree => 'Concordo';

  @override
  String get communityPostRejected =>
      'Sua publicação contém linguagem que não é permitida aqui. Edite-a e tente novamente.';

  @override
  String get communityRetryButton => 'Tentar novamente';

  @override
  String get communityEmptyState =>
      'Ainda não há publicações. Seja o primeiro a dizer olá!';

  @override
  String get searchScreenHint => 'Buscar ferramentas, dicas, telas…';

  @override
  String get searchEmptyStateTitle => 'O que você está procurando?';

  @override
  String get searchEmptyStateSubtitle =>
      'Busque ferramentas, telas e dicas úteis em um só lugar.';

  @override
  String get searchSuggestionSleep => 'Sono';

  @override
  String get searchSuggestionFeed => 'Alimentação';

  @override
  String get searchSuggestionCry => 'Choro';

  @override
  String get searchSuggestionVaccine => 'Vacina';

  @override
  String get searchSuggestionSounds => 'Sons';

  @override
  String get searchSuggestionTips => 'Dicas';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Nenhum resultado para \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Tente palavras-chave diferentes ou navegue em Todas as Ferramentas.';

  @override
  String get searchBrowseAllToolsButton => 'Navegar em Todas as Ferramentas';

  @override
  String get searchItemCryAnalyzerTitle => 'Analisador de Choro';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifique o que o choro do seu bebê significa';

  @override
  String get searchItemSleepTrackerTitle => 'Rastreador de Sono';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Registre e monitore cada sessão de sono';

  @override
  String get searchItemSleepAnalysisTitle => 'Análise de Sono';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Gráficos e insights dos seus dados de sono';

  @override
  String get searchItemSleepPredictionTitle => 'Previsão de Sono';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Previsão da próxima janela de sono com IA';

  @override
  String get searchItemFeedTrackerTitle => 'Rastreador de Alimentação';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Rastreie mamadeiras, sólidos e água';

  @override
  String get searchItemBreastfeedingTitle => 'Amamentação';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Cronometre e registre sessões de amamentação';

  @override
  String get searchItemWaterTrackerTitle => 'Rastreador de Água';

  @override
  String get searchItemWaterTrackerSubtitle => 'Monitore sua hidratação diária';

  @override
  String get searchItemVaccinationTitle => 'Vacinação';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendário de imunização e rastreamento';

  @override
  String get searchItemDietChartTitle => 'Tabela Alimentar';

  @override
  String get searchItemDietChartSubtitle =>
      'Introdução alimentar adequada à idade';

  @override
  String get searchItemMemoriesTitle => 'Memórias';

  @override
  String get searchItemMemoriesSubtitle =>
      'Capture marcos e momentos especiais';

  @override
  String get searchItemSoundsTitle => 'Sons';

  @override
  String get searchItemSoundsSubtitle => 'Ruído branco e canções de ninar';

  @override
  String get searchItemTipsHelpTitle => 'Dicas e Ajuda';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Dicas de parentalidade baseadas em evidências';

  @override
  String get searchItemMythBustersTitle => 'Mitos e Verdades';

  @override
  String get searchItemMythBustersSubtitle => 'Desmistifique crenças comuns';

  @override
  String get searchItemHelpfulVideosTitle => 'Vídeos Úteis';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Vídeos curados sobre alimentação, sono e mais';

  @override
  String get searchItemReassuranceTitle => 'Reconforto';

  @override
  String get searchItemReassuranceSubtitle =>
      'Lembretes gentis para pais de primeira viagem';

  @override
  String get searchItemCommunityTitle => 'Comunidade';

  @override
  String get searchItemCommunitySubtitle => 'Conecte-se com outros pais';

  @override
  String get searchItemRemindersTitle => 'Lembretes';

  @override
  String get searchItemRemindersSubtitle =>
      'Defina alertas para alimentação e remédios';

  @override
  String get searchItemHealthRecordsTitle => 'Registros de Saúde';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Registros eletrônicos criptografados do seu bebê';

  @override
  String get searchItemMilestonesTitle => 'Marcos do Desenvolvimento';

  @override
  String get searchItemMilestonesSubtitle => 'Celebre cada pequeno passo';

  @override
  String get searchItemProfileTitle => 'Perfil';

  @override
  String get searchItemProfileSubtitle =>
      'Visualize e atualize suas configurações';

  @override
  String get searchItemNotificationsTitle => 'Notificações';

  @override
  String get searchItemNotificationsSubtitle =>
      'Veja suas notificações recentes';

  @override
  String get ehrCategoryAll => 'Todos';

  @override
  String get ehrCategoryDoctorVisit => 'Consulta médica';

  @override
  String get ehrCategoryPrescription => 'Prescrição';

  @override
  String get ehrCategoryAllergy => 'Alergia';

  @override
  String get ehrCategoryLabResults => 'Resultados de exames';

  @override
  String get ehrScreenTitle => 'Registros de Saúde';

  @override
  String get ehrScreenSubtitle =>
      'Gerencie e acesse suas informações de saúde com segurança';

  @override
  String get ehrAddButton => 'Adicionar';

  @override
  String get ehrDataProtectedBanner =>
      'Seus dados estão protegidos e criptografados';

  @override
  String get ehrPrivacyFooterTitle => 'Sua privacidade, nossa prioridade';

  @override
  String get ehrPrivacyFooterBody =>
      'Usamos criptografia padrão da indústria para manter suas informações privadas e seguras.';

  @override
  String get ehrDeleteRecordTitle => 'Excluir registro?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Remover \"$title\"? Isso não pode ser desfeito.';
  }

  @override
  String get ehrDeleteButton => 'Excluir';

  @override
  String get ehrAttachmentFallback => 'Anexo';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Nenhum registro correspondente';

  @override
  String get ehrNoRecordsYetTitle => 'Nenhum registro de saúde ainda';

  @override
  String get ehrTryDifferentFilterBody =>
      'Tente selecionar um filtro de categoria diferente.';

  @override
  String get ehrEmptyStateBody =>
      'Adicione consultas, prescrições, alergias e exames para tê-los à mão na próxima consulta.';

  @override
  String get ehrAddFirstRecordButton => 'Adicionar seu primeiro registro';

  @override
  String get ehrGalleryPermissionError =>
      'Não foi possível abrir a galeria — verifique a permissão de fotos';

  @override
  String get ehrFileTooLargeError => 'Arquivo muito grande — máx. 5 MB';

  @override
  String get ehrPickDocumentError => 'Não foi possível selecionar um documento';

  @override
  String get ehrTitleRequiredError => 'Adicione um título';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Anexe um documento ou foto para $category';
  }

  @override
  String get ehrNewRecordTitle => 'Novo registro de saúde';

  @override
  String get ehrEditRecordTitle => 'Editar registro';

  @override
  String get ehrTitleFieldLabel => 'Título';

  @override
  String get ehrTitleFieldHint => 'ex: Consulta pediátrica';

  @override
  String get ehrCategoryFieldLabel => 'Categoria';

  @override
  String get ehrDateFieldLabel => 'Data';

  @override
  String get ehrDetailsFieldLabel => 'Detalhes';

  @override
  String get ehrDetailsFieldHint => 'Notas, dosagem, nome do médico, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Anexo (obrigatório)';

  @override
  String get ehrAttachmentOptionalLabel => 'Anexo (opcional)';

  @override
  String get ehrAttachedFileFallback => 'Arquivo anexado';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Documento';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Grave um choro e obtenha insights de IA em segundos.';

  @override
  String get cryAnalyzerConsentTitle => 'Análise de Choro com IA';

  @override
  String get cryAnalyzerConsentBody =>
      'Gravamos um pequeno clipe de áudio e enviamos ao nosso servidor seguro, que usa IA para analisar o choro.\n\n• O áudio é processado na memória e nunca é salvo\n• Apenas o resultado (ex: \"Com fome\") é mantido no seu histórico\n• Você pode excluir entradas do histórico a qualquer momento';

  @override
  String get cryAnalyzerConsentCancelButton => 'Cancelar';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continuar';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Alimentação registrada ✓';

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
      'Ofereça uma mamada — peito ou mamadeira, do jeito que seu bebê costuma tomar.';

  @override
  String get cryStepsHungry2 =>
      'Observe os sinais de fome, como procurar o peito ou chupar as mãos.';

  @override
  String get cryStepsHungry3 =>
      'Faça o bebê arrotar no meio e no fim da mamada.';

  @override
  String get cryStepsSleepy1 =>
      'Diminua a luz e deixe o quarto calmo e silencioso.';

  @override
  String get cryStepsSleepy2 =>
      'Segure o bebê junto a você e balance-o com suavidade.';

  @override
  String get cryStepsSleepy3 =>
      'Coloque o bebê de barriga para cima quando estiver sonolento, mas ainda acordado.';

  @override
  String get cryStepsPain1 =>
      'Olhe a fralda e troque se estiver molhada ou suja.';

  @override
  String get cryStepsPain2 =>
      'Segure o bebê em pé para arrotar, ou massageie a barriguinha com suavidade.';

  @override
  String get cryStepsPain3 =>
      'Veja se ele não está com calor ou frio e se a roupa não está apertada.';

  @override
  String get cryStepsAttention1 =>
      'Pegue o bebê no colo e segure-o junto a você.';

  @override
  String get cryStepsAttention2 =>
      'Converse ou cante baixinho e olhe para ele com carinho.';

  @override
  String get cryStepsAttention3 =>
      'Se estiver agitado ou barulhento, vá para um cômodo mais tranquilo.';

  @override
  String get cryStepsUncertain1 =>
      'Segure o bebê junto a você e acalme-o com carinho.';

  @override
  String get cryStepsUncertain2 =>
      'Confira o básico: fralda, última mamada e temperatura.';

  @override
  String get cryStepsUncertain3 =>
      'Se o choro parecer diferente do normal para seu bebê, ligue para o pediatra.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Acesso ao microfone desativado. Ative nas Configurações para gravar.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Permissão de microfone necessária.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Não foi possível iniciar a gravação. Tente novamente.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Muito curto. Grave pelo menos alguns segundos de choro.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Não ouvi um choro — aproxime-se do bebê e tente novamente.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Algo deu errado ao analisar o choro. Tente novamente.';

  @override
  String get cryAnalyzerGenericError => 'Algo deu errado. Tente novamente.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analisando…';

  @override
  String get cryAnalyzerTapToRecord => 'Toque para Gravar';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Estamos aqui para ajudar você a entender melhor seu bebê.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privado';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Seus dados permanecem seguros';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Confiável';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Usado e amado por pais';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count análises restantes hoje';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Análises recentes';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% DE CERTEZA';
  }

  @override
  String get cryAnalyzerResultHmm => 'HUM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'MELHOR PALPITE $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BEBÊ PARECE $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'O choro não estava claro o suficiente — use isto como ponto de partida e confie em seus instintos.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Pode ser também: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Se este choro continuar ou parecer incomum, confie no seu instinto e contate seu pediatra.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'O que fazer agora';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Registrar a alimentação seguinte';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Iniciar sono no rastreador';

  @override
  String get cryAnalyzerFeedbackThanks => 'Obrigado pelo feedback!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Estava correto?';

  @override
  String get cryAnalyzerListenAgainButton => 'Ouvir novamente';

  @override
  String get cryAnalyzerDoneButton => 'Concluído';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Isto é uma orientação, não um diagnóstico médico. · $count restantes hoje';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Isto é uma orientação, não um diagnóstico médico.';

  @override
  String get cryAnalyzerTryAgainButton => 'Tentar Novamente';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Abrir Configurações';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'agora mesmo';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m atrás';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}h atrás';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}d atrás';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Última alimentação:';

  @override
  String get memoriesScreenTitle => 'Memórias';

  @override
  String get memoriesScreenSubtitle => 'Valorize cada pequeno momento ⭐';

  @override
  String get memoriesAddMemoryButton => 'Adicionar Memória';

  @override
  String get memoriesDeleteConfirmTitle => 'Excluir memória?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Remover \"$title\"? Isso não pode ser desfeito.';
  }

  @override
  String get memoriesCancelButton => 'Cancelar';

  @override
  String get memoriesDeleteButton => 'Excluir';

  @override
  String get memoriesDeletedToast => 'Memória excluída';

  @override
  String get memoriesDeleteFailedToast => 'Falha ao excluir memória';

  @override
  String get memoriesSavedToast => 'Memória salva com sucesso!';

  @override
  String get memoriesSaveFailedToast =>
      'Não foi possível salvar — verifique sua conexão';

  @override
  String get memoriesRetryButton => 'Tentar novamente';

  @override
  String get memoriesNoMemoriesYet =>
      'Nenhuma memória capturada ainda. Toque abaixo para começar!';

  @override
  String get memoriesGalleryPermissionError =>
      'Não foi possível abrir a galeria';

  @override
  String get memoriesTakePhoto => 'Tirar foto';

  @override
  String get memoriesChooseFromGallery => 'Escolher da galeria';

  @override
  String get memoriesCameraError =>
      'Não foi possível abrir a câmera. Você pode escolher uma foto da galeria.';

  @override
  String get memoriesTitleRequiredError =>
      'Adicione um título para esta memória';

  @override
  String get memoriesAddNewMemoryTitle => 'Adicionar Nova Memória';

  @override
  String get memoriesTapToAddPhoto => 'Toque para adicionar uma foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Fotos são armazenadas com segurança e visíveis apenas para você.';

  @override
  String get memoriesTitleFieldLabel => 'Título *';

  @override
  String get memoriesTitleFieldHint =>
      'ex: Primeiro sorriso, primeiros passos…';

  @override
  String get memoriesNoteFieldLabel => 'Nota (opcional)';

  @override
  String get memoriesNoteFieldHint => 'Descreva este momento especial…';

  @override
  String get memoriesSaveMemoryButton => 'Salvar Memória';

  @override
  String get memoriesEmptyTitle => 'Adicione sua primeira memória';

  @override
  String get memoriesEmptyBody =>
      'Toque no botão + acima para adicionar\numa foto ou vídeo.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privado e Seguro';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Apenas você pode ver suas memórias.';

  @override
  String get memoriesFeatureBackupTitle => 'Backup Automático';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Suas memórias estão seguras conosco.';

  @override
  String get memoriesFeatureTimelineTitle => 'Linha do Tempo';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Veja seu bebê crescer dia a dia.';

  @override
  String get memoriesSafeFooterTitle => 'Suas memórias estão seguras';

  @override
  String get memoriesSafeFooterBody =>
      'Mantemos suas memórias privadas e seguras.';

  @override
  String get userProfileUpdatedSuccess => 'Perfil atualizado com sucesso!';

  @override
  String get userProfileEditTitle => 'Editar Perfil';

  @override
  String get userProfileTapToChangePhoto => 'Toque para alterar foto';

  @override
  String get userProfileDisplayNameLabel => 'Nome de Exibição';

  @override
  String get userProfileYourNameHint => 'Seu nome';

  @override
  String get userProfileEmailLabel => 'E-mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Salvar Alterações';

  @override
  String get userProfileEmptyNameError => 'O nome não pode estar vazio';

  @override
  String get userProfileSaveFailedError =>
      'Falha ao salvar perfil. Tente novamente.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Configure os detalhes do bebê primeiro';

  @override
  String get profilePhotoUpdated => 'Foto atualizada';

  @override
  String get profilePhotoUpdateFailed => 'Não foi possível atualizar a foto';

  @override
  String get profileMetricWeight => 'Peso';

  @override
  String get profileMetricHeight => 'Altura';

  @override
  String get profileMetricHeadCircumference => 'Circunferência da Cabeça';

  @override
  String get profileWeightHint => 'ex: 5.2';

  @override
  String get profileHeightHint => 'ex: 62.0';

  @override
  String get profileHeadHint => 'ex: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Atualizar $metric';
  }

  @override
  String get profileSignOutTitle => 'Sair';

  @override
  String get profileSignOutConfirmBody => 'Tem certeza?';

  @override
  String get profileSignOutButton => 'Sair';

  @override
  String get profileWeightLabel => 'PESO';

  @override
  String get profileHeightLabel => 'ALTURA';

  @override
  String get profileHeadCircLabel => 'CIRC. CABEÇA';

  @override
  String get profileEditBabyDetails => 'Editar detalhes do bebê';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nome, aniversário, medidas';

  @override
  String get profileNotifications => 'Notificações';

  @override
  String get profileNotificationsSubtitle => 'Alertas e sons';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageSubtitle => 'Português (Brasil)';

  @override
  String get profileSettings => 'Configurações';

  @override
  String get profileSettingsSubtitle => 'Preferências gerais';

  @override
  String get addReminderScreenTitle => 'Adicionar Lembrete';

  @override
  String get addReminderScreenSubtitle => 'O que você gostaria de adicionar?';

  @override
  String get addReminderCategoryMedicineTitle => 'Remédio';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Definir lembretes de remédios';

  @override
  String get addReminderCategoryFeedTitle => 'Alimentação';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Definir lembretes de alimentação';

  @override
  String get addReminderCategorySleepTitle => 'Sono';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Definir lembretes de hora de dormir';

  @override
  String get addReminderCategoryDoctorTitle => 'Consulta Médica';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Definir lembretes de consultas';

  @override
  String get addReminderCategoryCustomTitle => 'Personalizado';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Criar um lembrete personalizado';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Lembrete Personalizado';

  @override
  String get addReminderDialogTitle => 'Adicionar Lembrete';

  @override
  String get addReminderScheduleTitleLabel => 'Título do Lembrete';

  @override
  String get addReminderTitleRequiredError => 'O título é obrigatório';

  @override
  String get addReminderDateLabel => 'Data';

  @override
  String get addReminderTimeLabel => 'Hora';

  @override
  String get addReminderCustomNoteLabel => 'Nota Personalizada (Opcional)';

  @override
  String get addReminderCustomNoteHint => 'Dar remédio após a comida';

  @override
  String get addReminderRepeatLabel => 'Repetir';

  @override
  String get addReminderRepeatScheduleLabel => 'Agenda de repetição';

  @override
  String get addReminderRepeatTypeLabel => 'Tipo de repetição';

  @override
  String get addReminderRepeatNever => 'Nunca';

  @override
  String get addReminderRepeatDaily => 'Diariamente';

  @override
  String get addReminderRepeatWeekly => 'Semanalmente';

  @override
  String get addReminderRepeatMonthly => 'Mensalmente';

  @override
  String get addReminderSaveButton => 'Salvar Lembrete';

  @override
  String get addReminderPastTimeError =>
      'Esse horário já passou — escolha um horário futuro';

  @override
  String get addReminderSavedMessage => 'Lembrete salvo';

  @override
  String get addReminderSaveFailedError =>
      'Não foi possível salvar — verifique sua conexão.';

  @override
  String get settingsScreenTitle => 'Configurações';

  @override
  String get settingsAppBarSubtitle =>
      'Configure layouts, preferências e contas.';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsDarkModeLabel => 'Modo Escuro';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduza o cansaço visual em ambientes com pouca luz.';

  @override
  String get settingsDarkModeOnToast => 'Modo escuro ativado';

  @override
  String get settingsDarkModeOffToast => 'Modo escuro desativado';

  @override
  String get settingsSectionLanguageRegion => 'Idioma e Região';

  @override
  String get settingsAppLanguageLabel => 'Idioma do Aplicativo';

  @override
  String get settingsAppLanguageSubtitle =>
      'Altere a localização e formatos regionais.';

  @override
  String get settingsSectionPreferences => 'Preferências';

  @override
  String get settingsNotificationsLabel => 'Notificações';

  @override
  String get settingsNotificationsSubtitle =>
      'Receba atualizações de marcos e configurações.';

  @override
  String get settingsMetricUnitsLabel => 'Unidades Métricas';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Exibir detalhes de rastreamento em (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Sobre o Aplicativo';

  @override
  String get settingsAppVersionLabel => 'Versão do Aplicativo';

  @override
  String get settingsAppVersionSubtitle =>
      'Rastreamento da versão atual do build.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Política de Privacidade';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Como lidamos com os dados do seu bebê.';

  @override
  String get settingsTermsOfUseLabel => 'Termos de Uso';

  @override
  String get settingsTermsOfUseSubtitle => 'Acordo de uso aceitável.';

  @override
  String get settingsSectionDangerZone => 'Zona de Perigo';

  @override
  String get settingsLogoutLabel => 'Sair';

  @override
  String get settingsLogoutSubtitle => 'Sair deste dispositivo';

  @override
  String get settingsDeleteAccountLabel => 'Excluir Conta';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Remover permanentemente detalhes da conta e registros.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Não foi possível abrir $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Sair';

  @override
  String get settingsLogoutDialogBody => 'Tem certeza de que deseja sair?';

  @override
  String get settingsLogoutButton => 'Sair';

  @override
  String get settingsCancelButton => 'Cancelar';

  @override
  String get settingsDeleteAccountDialogTitle => 'Excluir Conta';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Isso excluirá permanentemente sua conta e todos os seus dados. Esta ação não pode ser desfeita.';

  @override
  String get settingsDeleteButton => 'Excluir';

  @override
  String get settingsDeleteAccountFailedError =>
      'Não foi possível excluir a conta. Tente novamente.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Confirme sua senha';

  @override
  String get settingsWrongPasswordError => 'Senha incorreta. Tente novamente.';

  @override
  String get settingsConfirmPasswordBody =>
      'Insira sua senha para excluir permanentemente sua conta.';

  @override
  String get settingsPasswordFieldHint => 'Senha';

  @override
  String get settingsOptionsLabel => 'Opções';

  @override
  String get logsScreenTitle => 'Registros';

  @override
  String get logsScreenSubtitle => 'Todos os registros diários do seu bebê';

  @override
  String get logsCalendarTab => 'Calendário';

  @override
  String get logsWeeklyTab => 'Semanal';

  @override
  String get logsSummaryFeeding => 'Alimentação';

  @override
  String get logsSummaryMore => 'Mais';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dia';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/dia';
  }

  @override
  String get logsDailyLogsHeading => 'Registros Diários';

  @override
  String get logsSevenDaysLabel => '7 dias';

  @override
  String get logsTodayBadge => 'Hoje';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Troca de Fralda';

  @override
  String get logsKindFeedingBottle => 'Alimentação (Mamadeira)';

  @override
  String get logsKindSolidFood => 'Alimento Sólido';

  @override
  String get logsKindBreastfeedingLeft => 'Amamentação (E)';

  @override
  String get logsKindBreastfeedingRight => 'Amamentação (D)';

  @override
  String get logsEditFailedError =>
      'Não foi possível atualizar a entrada. Tente novamente.';

  @override
  String get logsEditSavedMessage => 'Horário atualizado';

  @override
  String get logsDeleteConfirmTitle => 'Excluir esta entrada?';

  @override
  String get logsDeleteConfirmBody =>
      'Este registro será removido permanentemente. Não é possível desfazer.';

  @override
  String get logsDeleteConfirmAction => 'Excluir';

  @override
  String get logsDeleteFailedError =>
      'Não foi possível excluir a entrada. Tente novamente.';

  @override
  String get logsKindGrowth => 'Crescimento';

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
  String get logsAddNewLogButton => 'Adicionar Novo Registro';

  @override
  String get logsEmptyStateForDay => 'Nenhum registro para este dia';

  @override
  String get sleepTrackerTitle => 'Rastreador de Sono';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Registre e monitore cada\njanela de sono do bebê.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Iniciado às $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Salvando...';

  @override
  String get sleepTrackerStopTracking => 'Parar Rastreamento';

  @override
  String get sleepTrackerStartLogging => 'Iniciar Registro de Sono';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sono registrado: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Não foi possível salvar — verifique sua conexão.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Total de sono rastreado hoje';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Registros';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Histórico de Sono de Hoje';

  @override
  String get sleepTrackerNoEntriesToday => 'Nenhuma entrada de sono hoje';

  @override
  String get sleepTrackerErrorLoadingData => 'Erro ao carregar dados';

  @override
  String get sleepAnalysisTitle => 'Análise de Sono';

  @override
  String get sleepAnalysisSubtitle => 'Rastreie os padrões de sono do seu bebê';

  @override
  String get sleepAnalysisEmptyTitle => 'Nenhum dado de sono ainda';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Registre uma soneca para ver seus padrões';

  @override
  String get sleepAnalysisPerDayTitle => 'Sono por Dia';

  @override
  String get sleepAnalysisLast7Days => 'Últimos 7 dias';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Detalhamento Diário';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Rastreie seus padrões de sono';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Média/Dia';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total de Sonecas';

  @override
  String get sleepAnalysisLongestLabel => 'Mais Longo';

  @override
  String get sleepAnalysisTodayLabel => 'Hoje';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonecas',
      one: '1 soneca',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Nenhum lembrete sincronizado';

  @override
  String get remindersSyncErrorBody =>
      'Você ainda pode adicionar lembretes — toque em + para criar um.';

  @override
  String get remindersRetryButton => 'Tentar novamente';

  @override
  String get remindersAddReminderButton => 'Adicionar lembrete';

  @override
  String get remindersNextReminderLabel => 'Próximo Lembrete';

  @override
  String get remindersCouldNotMarkDone =>
      'Não foi possível marcar como concluído';

  @override
  String get remindersDoneButton => 'Concluído';

  @override
  String get remindersTodaySectionTitle => 'Hoje';

  @override
  String get remindersEmptyStateTitle => 'Nenhum lembrete ainda';

  @override
  String get remindersEmptyStateBody =>
      'Adicione alimentações, sono, remédios e consultas';

  @override
  String get remindersAddFirstReminderButton =>
      'Adicionar seu primeiro lembrete';

  @override
  String get remindersCouldNotUpdate => 'Não foi possível atualizar o lembrete';

  @override
  String get remindersUpcomingScheduleHeading => 'Agenda Próxima';

  @override
  String get remindersCompletedTasksHeading => 'Tarefas concluídas';

  @override
  String get remindersDeleteDialogTitle => 'Excluir lembrete?';

  @override
  String get remindersDeleteButton => 'Excluir';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hoje • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Amanhã • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Tabela Alimentar';

  @override
  String get dietChartAppBarSubtitle => 'Refeições saudáveis para cada fase';

  @override
  String get dietChartStage0To4Label => '0–4 meses';

  @override
  String get dietChartStage0To4Title => 'Apenas leite';

  @override
  String get dietChartStage0To4Feed1 => 'Leite materno sob demanda';

  @override
  String get dietChartStage0To4Feed2 => 'Fórmula sob demanda';

  @override
  String get dietChartStage0To4Feed3 => 'Alimentar de 8 a 12 vezes em 24 horas';

  @override
  String get dietChartStage0To4Tip =>
      'Recém-nascidos têm estômagos pequenos. Alimentações frequentes ajudam no crescimento.';

  @override
  String get dietChartStage4To6Label => '4–6 meses';

  @override
  String get dietChartStage4To6Title => 'Observe a prontidão\npara sólidos';

  @override
  String get dietChartStage4To6Feed1 =>
      'Leite materno ou fórmula continua sendo o principal';

  @override
  String get dietChartStage4To6Feed2 =>
      'Você pode começar a introduzir alimentos de ingrediente único';

  @override
  String get dietChartStage4To6Feed3 =>
      'Ofereça pequenas quantidades, 1 a 2 vezes ao dia';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereais antes da prontidão';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Leite de vaca';

  @override
  String get dietChartStage4To6Tip =>
      'Procure sinais: bom controle da cabeça, senta com apoio, mostra interesse na comida.';

  @override
  String get dietChartStage6To8Label => '6–8 meses';

  @override
  String get dietChartStage6To8Title => 'Primeiros alimentos';

  @override
  String get dietChartStage6To8Feed1 => 'Frutas e vegetais amassados';

  @override
  String get dietChartStage6To8Feed2 =>
      'Alimentos ricos em ferro como lentilhas ou cereais';

  @override
  String get dietChartStage6To8Feed3 => 'Continue com leite materno ou fórmula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduza um alimento por vez e espere 3 dias antes de tentar outro.';

  @override
  String get dietChartStage8To12Label => '8–12 meses';

  @override
  String get dietChartStage8To12Title => 'Alimentos para comer com as mãos';

  @override
  String get dietChartStage8To12Feed1 => 'Finger foods macios';

  @override
  String get dietChartStage8To12Feed2 => 'Ovos, iogurte, queijo';

  @override
  String get dietChartStage8To12Feed3 => 'Comida da família sem tempero';

  @override
  String get dietChartStage8To12Tip =>
      'Incentive o bebê a comer sozinho para melhorar as habilidades motoras.';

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
  String get dietChartAvoidWater => 'Água';

  @override
  String get dietChartAvoidJuice => 'Suco';

  @override
  String get dietChartAvoidSolids => 'Sólidos';

  @override
  String get dietChartAvoidHoney => 'Mel';

  @override
  String get dietChartAvoidSalt => 'Sal';

  @override
  String get dietChartAvoidSugar => 'Açúcar';

  @override
  String get dietChartAvoidWholeNuts => 'Nozes inteiras';

  @override
  String get dietChartAvoidPopcorn => 'Pipoca';

  @override
  String get dietChartAvoidWholeGrapes => 'Uvas inteiras';

  @override
  String get dietChartAvoidHardFoods => 'Alimentos duros';

  @override
  String get dietChartMealPlannerTitle => 'Planejador de Refeições';

  @override
  String get dietChartMealPlannerSubtitle => 'Planeje refeições e alimentação';

  @override
  String get dietChartToggleDaily => 'Diário';

  @override
  String get dietChartToggleWeekly => 'Semanal';

  @override
  String get dietChartColumnTime => 'Hora';

  @override
  String get dietChartColumnMeal => 'Refeição';

  @override
  String get dietChartColumnFood => 'Alimento';

  @override
  String get dietChartColumnQuantity => 'Quantidade';

  @override
  String get dietChartColumnAction => 'Ação';

  @override
  String get dietChartAddMealButton => 'Adicionar Refeição';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Café da manhã';

  @override
  String get dietChartMealSnack => 'Lanche';

  @override
  String get dietChartMealLunch => 'Almoço';

  @override
  String get dietChartMealDinner => 'Jantar';

  @override
  String get dietChartFoodBananaPuree => 'Purê de banana';

  @override
  String get dietChartFoodApplePuree => 'Purê de maçã';

  @override
  String get dietChartFoodRiceCereal => 'Cereal de arroz';

  @override
  String get dietChartFoodPearPuree => 'Purê de pera';

  @override
  String get dietChartFoodMashedVegetables => 'Vegetais amassados';

  @override
  String get dietChartQty2Tbsp => '2 colheres de sopa';

  @override
  String get dietChartQty3Tbsp => '3 colheres de sopa';

  @override
  String get dietChartAddMealTitle => 'Adicionar refeição';

  @override
  String get dietChartEditMealTitle => 'Editar refeição';

  @override
  String get dietChartTimeFieldLabel => 'Hora (ex: 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Refeição (ex: Lanche)';

  @override
  String get dietChartFoodFieldLabel => 'Alimento';

  @override
  String get dietChartQuantityFieldLabel => 'Quantidade';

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
      'A faixa colorida mostra os percentis 15 a 85 dos Padrões de Crescimento Infantil da OMS (2006) — a maioria dos bebês fica dentro dela. É uma ferramenta de acompanhamento, não um diagnóstico — o seu pediatra é o melhor guia para o crescimento do seu bebê.';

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
  String get dietChartDefaultMealName => 'Refeição';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Removido $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Desfazer';

  @override
  String get dietChartNowBadge => 'AGORA';

  @override
  String get dietChartWhatToFeedLabel => 'O que oferecer';

  @override
  String get dietChartAvoidLabel => 'Evitar';

  @override
  String get dietChartUniqueBabyTitle => 'Cada bebê é único';

  @override
  String get dietChartUniqueBabyBody =>
      'Siga os sinais do seu bebê e consulte seu pediatra.';

  @override
  String get soundsAppBarTitle => 'Sons e Canções';

  @override
  String get soundsAppBarSubtitle => 'Acalme seu bebê. Gentilmente.';

  @override
  String get soundsTabAllSounds => 'Todos os Sons';

  @override
  String get soundsTabFavorites => 'Favoritos';

  @override
  String get soundsNoFavoritesYet => 'Nenhum favorito adicionado ainda.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Não foi possível reproduzir $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Áudio Ambiente';

  @override
  String get soundsSleepTimerLabel => 'Temporizador de Sono';

  @override
  String get soundsSleepChipOff => 'Desligado';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Parar';

  @override
  String get soundNameAbcdSong => 'Música do ABC';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Ovelha Negra';

  @override
  String get soundNameBingo => 'Cachorro Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Canção de Ninar de Brahms';

  @override
  String get soundNameCalmingRain => 'Chuva Relaxante';

  @override
  String get soundNameHeadShoulders => 'Cabeça, Ombros';

  @override
  String get soundNameHeartbeat => 'Batimento Cardíaco';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Zumbido';

  @override
  String get soundNameHushLittleBaby => 'Dorme Neném';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'Se Você Está Feliz';

  @override
  String get soundNameIncyWincySpider => 'A Dona Aranha';

  @override
  String get soundNameLowPinkNoise => 'Ruído Rosa Baixo';

  @override
  String get soundNameLullaby => 'Canção de Ninar';

  @override
  String get soundNameMaryHadALittleLamb => 'Maria Tinha um Carneirinho';

  @override
  String get soundNameOldMacDonald => 'Seu Lobato';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Chuva Relaxante';

  @override
  String get soundNameRockABye => 'Nana Neném';

  @override
  String get soundNameRowRowRowYourBoat => 'Remando o Barquinho';

  @override
  String get soundNameSoftBrownNoise => 'Ruído Marrom Suave';

  @override
  String get soundNameSoftLullabySpanish => 'Canção de Ninar Suave (Espanhol)';

  @override
  String get soundNameSoothingOceanWaves => 'Ondas do Oceano';

  @override
  String get soundNameTheForestIsDreaming => 'A Floresta Está Sonhando';

  @override
  String get soundNameTwinkleTwinkle => 'Brilha Brilha Estrelinha';

  @override
  String get soundNameWheelsOnTheBus => 'A Roda do Ônibus';

  @override
  String get soundNameWhiteNoise => 'Ruído Branco';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Muito curto para registrar — sono descartado';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sono registrado · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'iniciado às $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'janela passou — ofereça sono agora';

  @override
  String get sleepPredictionSleepingNowLabel => 'DORMINDO AGORA';

  @override
  String get sleepPredictionBedtimeLabel => 'HORA DE DORMIR';

  @override
  String get sleepPredictionNextNapLabel => 'PRÓXIMA SONECA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'em $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Melhor janela: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Agenda de Sono';

  @override
  String get sleepPredictionLearningEllipsis => 'Aprendendo…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence de confiança';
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
      'Isto é uma orientação, não um conselho médico. Cada bebê é diferente — siga os sinais do seu bebê e converse com o pediatra sobre preocupações com o sono.';

  @override
  String get sleepConfidenceHighBadge => 'Confiança alta';

  @override
  String get sleepConfidenceMediumBadge => 'Confiança média';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Próximo cochilo: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Hora de dormir: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Cochilo em breve 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Hora de dormir em breve 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'A janela de sono do bebê abre por volta das $time — comece a acalmar o ambiente.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Dormindo ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min janela de vigília (personalizada)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min janela de vigília';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Última vigília';

  @override
  String get sleepPredictionCompletedLabel => 'Concluído';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Hora de dormir';

  @override
  String get sleepPredictionNextNapTileTitle => 'Próxima soneca';

  @override
  String get sleepPredictionNowLabel => 'Agora';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Em $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Soneca seguinte';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimado';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Baseado em normas de idade — registre sonecas por 3–5 dias para personalizar.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Trate como previsão do tempo — observe sinais de sono: esfregar olhos, bocejar.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Tempo Acordado';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Dormindo — temporizador pausado';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min de $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bebê está dormindo — toque em Parar quando acordar';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Registre um sono para começar a rastrear';

  @override
  String get sleepPredictionStatusOvertired =>
      'Passou da janela — bebê pode estar exausto';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Bebê pode ficar com sono em breve';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Bebê deve estar confortavelmente acordado';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Linha do Tempo de Hoje';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Nenhum sono registrado hoje — inicie uma soneca.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Soneca $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Acordado';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Próxima Soneca (Prevista)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Observe bocejos e irritabilidade — o sinal real é o bebê, não o relógio.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Registre mais sonecas para melhorar a precisão';

  @override
  String get sleepPredictionLogASleepButton => 'Registrar Sono';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Dormindo ${minutes}m — toque para parar & registrar';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Iniciar sono agora';

  @override
  String get sleepPredictionSomethingWentWrong => 'Algo deu errado';

  @override
  String get bfScreenTitle => 'Amamentação';

  @override
  String get bfSessionInProgress => 'Sessão em andamento...';

  @override
  String get bfTrackNursingSessions => 'Rastreie sessões de amamentação.';

  @override
  String get bfLogAndStopButton => 'Registrar & Parar';

  @override
  String get bfStartSessionButton => 'Iniciar Sessão';

  @override
  String get bfSelectSideLabel => 'Selecionar Lado';

  @override
  String get bfSideLeft => 'Esquerdo';

  @override
  String get bfSideRight => 'Direito';

  @override
  String get bfSideBoth => 'Ambos';

  @override
  String get bfAddNotesHint => 'Adicionar notas...';

  @override
  String get bfTodaysSessionsHeading => 'Sessões de Hoje';

  @override
  String bfSideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Erro ao carregar';

  @override
  String get bfSaveError => 'Não foi possível salvar — verifique sua conexão.';

  @override
  String get mythBustersTitle => 'Mitos e Verdades';

  @override
  String get mythBustersSubtitle => 'Toque em um mito para revelar a verdade.';

  @override
  String get mythBustersMythBadge => 'MITO';

  @override
  String get mythBustersFactBadge => 'VERDADE';

  @override
  String get mythCategoryFeeding => 'Alimentação';

  @override
  String get mythCategoryCrying => 'Choro';

  @override
  String get mythCategorySleep => 'Sono';

  @override
  String get mythCategoryHealth => 'Saúde';

  @override
  String get mythCategoryDevelopment => 'Desenvolvimento';

  @override
  String get mythBuster1Myth => 'Bebês devem receber mel para cólica ou sabor.';

  @override
  String get mythBuster1Fact =>
      'Mel NUNCA deve ser dado a bebês menores de 12 meses. Pode conter esporos de botulismo — uma doença paralítica fatal.';

  @override
  String get mythBuster2Myth =>
      'Dar água ajuda a manter o bebê hidratado no calor.';

  @override
  String get mythBuster2Fact =>
      'Bebês menores de 6 meses obtêm toda a hidratação necessária do leite materno ou fórmula.';

  @override
  String get mythBuster3Myth => 'Bebês que tomam fórmula dormem mais e melhor.';

  @override
  String get mythBuster3Fact =>
      'Estudos mostram que bebês que tomam fórmula podem ter trechos de sono ligeiramente mais longos, mas isso não significa melhor sono geral.';

  @override
  String get mythBuster4Myth =>
      'Deixar o bebê chorar desde o nascimento ensina independência.';

  @override
  String get mythBuster4Fact =>
      'Recém-nascidos são neurologicamente incapazes de se autorregular antes dos 4–6 meses.';

  @override
  String get mythBuster5Myth =>
      'Se o bebê está chorando, ele deve estar com fome.';

  @override
  String get mythBuster5Fact =>
      'Fome é apenas uma razão. Outras incluem exaustão, superestimulação, gases, temperatura, fralda suja ou dor.';

  @override
  String get mythBuster6Myth => 'Bebês devem dormir a noite toda aos 3 meses.';

  @override
  String get mythBuster6Fact =>
      'Acordar à noite é biologicamente normal durante o primeiro ano e além.';

  @override
  String get mythBuster7Myth =>
      'Um banho quente antes de dormir sempre fará o bebê dormir.';

  @override
  String get mythBuster7Fact =>
      'O banho pode relaxar alguns bebês, mas estimular outros. Observe seu bebê.';

  @override
  String get mythBuster8Myth => 'Dentição causa febre alta e diarreia.';

  @override
  String get mythBuster8Fact =>
      'Dentição pode causar baba e gengiva dolorida. Febre acima de 38°C e diarreia indicam infecção.';

  @override
  String get mythBuster9Myth =>
      'Passar kajal (kohl) nos olhos do bebê é tradicional e seguro.';

  @override
  String get mythBuster9Fact =>
      'Kajal comercial contém chumbo, que causa danos neurológicos irreversíveis.';

  @override
  String get mythBuster10Myth =>
      'Andadores ajudam bebês a aprender a andar mais rápido.';

  @override
  String get mythBuster10Fact =>
      'Estudos mostram que andadores atrasam o caminhar em até 3–4 semanas.';

  @override
  String get mythBuster11Myth =>
      'Expor o bebê a dois idiomas confunde e atrasa a fala.';

  @override
  String get mythBuster11Fact =>
      'Pesquisas mostram que a exposição bilíngue não causa atraso na linguagem.';

  @override
  String get mythBuster12Myth =>
      'Massagear o bebê com óleo estica os membros e os fortalece.';

  @override
  String get mythBuster12Fact =>
      'Massagem suave é benéfica, mas esticar ou dobrar membros à força pode causar fraturas.';

  @override
  String get mythBuster13Myth =>
      'O colostro (primeiro leite) é sujo e deve ser descartado.';

  @override
  String get mythBuster13Fact =>
      'O colostro é o alimento mais valioso da vida do bebê, rico em anticorpos.';

  @override
  String get mythBuster14Myth =>
      'Dar água com açúcar ou mel a um recém-nascido é uma tradição saudável.';

  @override
  String get mythBuster14Fact =>
      'Nada além de leite materno (ou fórmula) deve ser dado nos primeiros 6 meses.';

  @override
  String get mythBuster15Myth =>
      'Começar sólidos cedo ajuda o bebê a dormir a noite toda.';

  @override
  String get mythBuster15Fact =>
      'Estudos mostram que sólidos antes dos 6 meses não melhoram o sono noturno.';

  @override
  String get mythBuster16Myth =>
      'Raspar a cabeça do bebê faz o cabelo crescer mais grosso.';

  @override
  String get mythBuster16Fact =>
      'A espessura do cabelo é determinada pela genética; raspar não altera isso.';

  @override
  String get mythBuster17Myth =>
      'Bebê com febre deve ser agasalhado para \"suar a febre\".';

  @override
  String get mythBuster17Fact =>
      'Agasalhar um bebê com febre retém calor e aumenta a temperatura — perigoso.';

  @override
  String get mythBuster18Myth => 'Talco mantém o bebê seco e evita assaduras.';

  @override
  String get mythBuster18Fact =>
      'Talco pode danificar os pulmões do bebê. Use cremes de barreira à base de zinco.';

  @override
  String get mythBuster19Myth => 'Segurar o bebê demais vai mimá-lo.';

  @override
  String get mythBuster19Fact =>
      'Você não pode mimar um bebê com contato. O colo constrói apego seguro.';

  @override
  String get mythBuster20Myth =>
      'Deixar o bebê pular no colo causa pernas tortas.';

  @override
  String get mythBuster20Fact =>
      'O arqueamento leve das pernas é normal em todos os bebês e se corrige naturalmente.';

  @override
  String get historyScreenTitle => 'Histórico';

  @override
  String get historyScreenSubtitle => 'Todas as suas atividades rastreadas';

  @override
  String get historyDateToday => 'Hoje';

  @override
  String get historyDateYesterday => 'Ontem';

  @override
  String get historyNoEntriesYet => 'Nenhuma entrada ainda';

  @override
  String get historyStartTrackingPrompt =>
      'Comece a rastrear para ver atividades aqui';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Falha ao carregar histórico';

  @override
  String get historyRetryButton => 'Tentar novamente';

  @override
  String get historyTypeFeed => 'Alimentação';

  @override
  String get historyTypeBreastfeed => 'Amamentação';

  @override
  String get historyTypeBreastLeft => 'Peito (E)';

  @override
  String get historyTypeBreastRight => 'Peito (D)';

  @override
  String get historyTypeBottle => 'Mamadeira';

  @override
  String get historyTypeSolidFood => 'Alimento Sólido';

  @override
  String get historyTypePump => 'Extração';

  @override
  String get historyTypeDiaper => 'Fralda';

  @override
  String get historyTypeSleep => 'Sono';

  @override
  String get historyTypeWater => 'Água';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Crescimento';

  @override
  String get historyTypeActivity => 'Atividade';

  @override
  String historyMlBottle(String ml) {
    return 'Mamadeira ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Alimento sólido';

  @override
  String get historyLeftSide => 'Lado esquerdo';

  @override
  String get historyRightSide => 'Lado direito';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml extraídos';
  }

  @override
  String get historyPumped => 'Extraído';

  @override
  String historySideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String get historySleepSession => 'Sessão de sono';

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
    return '$celsius°C — Febre';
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
  String get helpTipsAppBarTitle => 'Ajuda e Dicas';

  @override
  String get helpTipsAppBarSubtitle =>
      'Orientação gentil para os\nprimeiros 12 meses.';

  @override
  String get helpTipsSearchHint => 'Buscar dicas...';

  @override
  String get helpTipsCategoryAll => 'Todos';

  @override
  String get helpTipsCategoryFeeding => 'Alimentação';

  @override
  String get helpTipsCategorySleep => 'Sono';

  @override
  String get helpTipsCategoryCrying => 'Choro';

  @override
  String get helpTipsCategoryGrowth => 'Crescimento';

  @override
  String get helpTipsCategoryCare => 'Cuidado';

  @override
  String get helpTipsMostPopularSectionTitle => 'Mais Populares';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Essenciais do Sono';

  @override
  String get helpTipsViewAllLink => 'Ver Tudo ›';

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
      'Orientação geral — sempre siga o conselho do seu pediatra.';

  @override
  String get helpTipsCard1Title => 'Alimentação e o que oferecer';

  @override
  String get helpTipsCard1Subtitle =>
      'Alimentação baseada em marcos de 0 a 12 meses.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 meses: apenas leite materno ou fórmula — sem água, suco ou sólidos.';

  @override
  String get helpTipsCard1Point2 =>
      'Recém-nascidos mamam 8–12 vezes ao dia; alimente sob demanda.';

  @override
  String get helpTipsCard1Point3 =>
      'Aos 6 meses: inicie sólidos quando o bebê sentar com apoio.';

  @override
  String get helpTipsCard1Point4 =>
      'Primeiros alimentos: purês ricos em ferro como cereais fortificados, lentilhas, vegetais.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 meses: 2–3 pequenas refeições sólidas ao dia junto com leite.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 meses: finger foods macios; deixe o bebê comer sozinho.';

  @override
  String get helpTipsCard1Point7 =>
      'Evite mel antes de 1 ano e sal ou açúcar adicionado.';

  @override
  String get helpTipsCard2Title => 'Alergias e Alimentos Alergênicos';

  @override
  String get helpTipsCard2Subtitle =>
      'Introduzindo amendoim, ovo, laticínios com segurança.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduza alérgenos um por vez a partir dos 6 meses.';

  @override
  String get helpTipsCard2Point2 =>
      'A introdução precoce é protetora — atrasar NÃO previne alergia.';

  @override
  String get helpTipsCard2Point3 =>
      'Ofereça uma pequena quantidade pela manhã para observar reações.';

  @override
  String get helpTipsCard2Point4 =>
      'Espere 2–3 dias antes de adicionar outro alérgeno.';

  @override
  String get helpTipsCard2Point5 =>
      'Sinais de reação leve: erupção ao redor da boca, urticária, vômito — chame seu médico.';

  @override
  String get helpTipsCard2Point6 =>
      'Dificuldade para respirar, inchaço facial = emergência, busque ajuda imediatamente.';

  @override
  String get helpTipsCard2Point7 =>
      'Continue oferecendo alérgenos tolerados regularmente.';

  @override
  String get helpTipsCard3Title => 'Ajuda com Amamentação';

  @override
  String get helpTipsCard3Subtitle => 'Pega, produção, extração, desmame.';

  @override
  String get helpTipsCard3Point1 =>
      'Boa pega: boca bem aberta, queixo tocando o peito.';

  @override
  String get helpTipsCard3Point2 =>
      'Amamentar não deve doer — dor persistente geralmente significa pega rasa.';

  @override
  String get helpTipsCard3Point3 =>
      'Produção sob demanda: quanto mais o bebê mama, mais leite você produz.';

  @override
  String get helpTipsCard3Point4 =>
      'Expectativa de amamentação em grupo à noite é normal durante saltos de crescimento.';

  @override
  String get helpTipsCard3Point5 =>
      'Fraldas molhadas suficientes (6+ ao dia) é o melhor sinal de que o bebê está recebendo o suficiente.';

  @override
  String get helpTipsCard3Point6 =>
      'Armazenar leite: ~4h em temperatura ambiente, 4 dias na geladeira, 6 meses no freezer.';

  @override
  String get helpTipsCard3Point7 =>
      'Desmame gradualmente — reduza uma mamada a cada poucos dias.';

  @override
  String get helpTipsCard4Title => 'Alimentação com Fórmula';

  @override
  String get helpTipsCard4Subtitle =>
      'Escolha, mistura, armazenamento, mamadeira ritmada.';

  @override
  String get helpTipsCard4Point1 =>
      'Qualquer fórmula infantil fortificada com ferro é adequada — caro ≠ melhor.';

  @override
  String get helpTipsCard4Point2 =>
      'Siga a proporção exata de água/pó da lata; nunca dilua ou concentre.';

  @override
  String get helpTipsCard4Point3 =>
      'Use água segura; ferva e resfrie quando recomendado.';

  @override
  String get helpTipsCard4Point4 =>
      'Descarte fórmula deixada em temperatura ambiente por mais de 1 hora.';

  @override
  String get helpTipsCard4Point5 =>
      'Mamadeiras preparadas duram até 24h na geladeira — nunca reaqueça duas vezes.';

  @override
  String get helpTipsCard4Point6 =>
      'Tente mamadeira ritmada: bebê na vertical, mamadeira horizontal.';

  @override
  String get helpTipsCard4Point7 =>
      'Trocar marcas raramente resolve irritabilidade — fale com seu médico.';

  @override
  String get helpTipsCard5Title => 'Sono – Agendas e Sono Seguro';

  @override
  String get helpTipsCard5Subtitle =>
      'Horas por idade, sonecas, despertar noturno, ABCs do sono seguro.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC do sono seguro: Sozinho, de Barriga para cima, no Berço.';

  @override
  String get helpTipsCard5Point2 =>
      'Berço vazio: sem travesseiros, cobertores ou brinquedos no primeiro ano.';

  @override
  String get helpTipsCard5Point3 =>
      'Recém-nascidos dormem 14–17h em trechos curtos; aos 6 meses muitos fazem noites mais longas.';

  @override
  String get helpTipsCard5Point4 =>
      'Observe janelas de vigília, não o relógio — bebê exausto luta mais contra o sono.';

  @override
  String get helpTipsCard5Point5 =>
      'Rotina consistente (banho, mamada, música) sinaliza que o sono está chegando.';

  @override
  String get helpTipsCard5Point6 =>
      'Despertar noturno é normal no primeiro ano — reduz gradualmente.';

  @override
  String get helpTipsCard5Point7 =>
      'Compartilhe o quarto (não a cama) por pelo menos 6 meses.';

  @override
  String get helpTipsCard6Title => 'Entendendo o Choro';

  @override
  String get helpTipsCard6Subtitle => 'Tipos de choro e como acalmar.';

  @override
  String get helpTipsCard6Point1 =>
      'Choro de fome é rítmico; choro de dor é súbito e agudo.';

  @override
  String get helpTipsCard6Point2 =>
      'Checklist: fome → fralda → cansado → calor/frio → precisa de conforto.';

  @override
  String get helpTipsCard6Point3 =>
      'Os 5 S\'s acalmam a maioria: swaddle (charutinho), side-hold (lado), shush (shhh), swing (balanço), suck (sucção).';

  @override
  String get helpTipsCard6Point4 =>
      'Choro do final da tarde atinge o pico às 6 semanas e melhora aos 3–4 meses.';

  @override
  String get helpTipsCard6Point5 =>
      'Cólica = 3+ horas de choro, 3+ dias por semana — passa, não é sua culpa.';

  @override
  String get helpTipsCard6Point6 =>
      'Tudo bem colocar o bebê em local seguro e tirar 5 minutos para respirar.';

  @override
  String get helpTipsCard6Point7 =>
      'Choro incomum, fraco ou com febre? Contate seu pediatra.';

  @override
  String get helpTipsCard7Title => 'Marcos de Crescimento';

  @override
  String get helpTipsCard7Subtitle =>
      'Peso, altura, metas de circunferência da cabeça.';

  @override
  String get helpTipsCard7Point1 =>
      'A maioria recupera o peso de nascimento em 2 semanas e dobra aos 5 meses.';

  @override
  String get helpTipsCard7Point2 =>
      'Seguir a PRÓPRIA curva de crescimento importa mais que qualquer número único.';

  @override
  String get helpTipsCard7Point3 =>
      'Rastreie peso, comprimento e circunferência da cabeça em cada consulta.';

  @override
  String get helpTipsCard7Point4 =>
      'Saltos ocorrem em picos: ~3 semanas, 6 semanas, 3 meses, 6 meses.';

  @override
  String get helpTipsCard7Point5 =>
      'Intervalos são amplos — engatinhar entre 6–11 meses é normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Registre medidas no Rastreador para ver a curva.';

  @override
  String get helpTipsCard7Point7 =>
      'Cruzando duas linhas de percentil? Vale discutir com seu médico.';

  @override
  String get helpTipsCard8Title => 'Dentição';

  @override
  String get helpTipsCard8Subtitle =>
      'Sinais, conforto e o que NÃO é dentição.';

  @override
  String get helpTipsCard8Point1 =>
      'Primeiro dente geralmente aparece entre 4–10 meses.';

  @override
  String get helpTipsCard8Point2 =>
      'Sinais reais: baba, mastigar tudo, gengiva inchada, irritabilidade leve.';

  @override
  String get helpTipsCard8Point3 =>
      'NÃO é dentição: febre alta, diarreia, erupção — veja um médico.';

  @override
  String get helpTipsCard8Point4 =>
      'Acalme com mordedor gelado (não congelado) ou pano limpo e frio.';

  @override
  String get helpTipsCard8Point5 =>
      'Evite géis/colares de dentição — trazem riscos e pouco benefício.';

  @override
  String get helpTipsCard8Point6 =>
      'Comece a escovar desde o primeiro dente com uma mancha de pasta com flúor.';

  @override
  String get helpTipsCard9Title => 'Banho e Cuidados com a Pele';

  @override
  String get helpTipsCard9Subtitle =>
      'Frequência, cuidado com o coto, pele seca.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 banhos por semana bastam — banhos diários ressecam a pele.';

  @override
  String get helpTipsCard9Point2 =>
      'Banho de esponja até o coto cair (1–3 semanas); mantenha seco.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura da água ~37–38°C — teste com o pulso ou cotovelo.';

  @override
  String get helpTipsCard9Point4 =>
      'Nunca deixe o bebê sozinho na água, nem por um momento.';

  @override
  String get helpTipsCard9Point5 =>
      'Hidratante sem fragrância após o banho ajuda pele seca.';

  @override
  String get helpTipsCard9Point6 =>
      'Acne neonatal e crosta láctea são normais e desaparecem sozinhas.';

  @override
  String get helpTipsCard10Title => 'Básico de Fraldas';

  @override
  String get helpTipsCard10Subtitle => 'Frequência, prevenção de assaduras.';

  @override
  String get helpTipsCard10Point1 =>
      'Espere 6–10 trocas de fralda por dia nas primeiras semanas.';

  @override
  String get helpTipsCard10Point2 =>
      'Troque logo após o cocô; à noite, uma troca durante a mamada basta.';

  @override
  String get helpTipsCard10Point3 =>
      'Previna assaduras: troque prontamente, seque bem e dê tempo sem fralda.';

  @override
  String get helpTipsCard10Point4 =>
      'Creme de barreira com óxido de zinco ao primeiro sinal de vermelhidão funciona melhor.';

  @override
  String get helpTipsCard10Point5 =>
      'Assadura vermelha brilhante, com bolhas ou que dura 3+ dias precisa de médico.';

  @override
  String get helpTipsCard10Point6 =>
      'Limpe da frente para trás, especialmente para meninas.';

  @override
  String get helpTipsCard11Title => 'Tempo de Barriga e Brincadeiras';

  @override
  String get helpTipsCard11Subtitle =>
      'Construindo pescoços fortes e cérebros felizes.';

  @override
  String get helpTipsCard11Point1 =>
      'Comece desde o primeiro dia: 2–3 minutos, algumas vezes ao dia, sempre acordado e vigiado.';

  @override
  String get helpTipsCard11Point2 =>
      'Aumente para 15–30 minutos totais por dia aos 2–3 meses.';

  @override
  String get helpTipsCard11Point3 =>
      'Bebê odeia? Tente barriga com barriga ou uma toalha enrolada sob os braços.';

  @override
  String get helpTipsCard11Point4 =>
      'Falar, cantar e ler é o melhor \"brinquedo\" para o cérebro.';

  @override
  String get helpTipsCard11Point5 =>
      'Padrões de alto contraste fascinam recém-nascidos; objetos domésticos superam brinquedos caros.';

  @override
  String get helpTipsCard11Point6 =>
      'Sem tempo de tela antes dos 18 meses (chamadas de vídeo com família são ok).';

  @override
  String get helpTipsCard12Title => 'Quando chamar o médico';

  @override
  String get helpTipsCard12Subtitle =>
      'Sinais de alerta que todo pai deve saber.';

  @override
  String get helpTipsCard12Point1 =>
      'Menores de 3 meses com febre ≥ 38°C: chame imediatamente — dia ou noite.';

  @override
  String get helpTipsCard12Point2 =>
      'Dificuldade para respirar, lábios azuis ou grunhidos = emergência.';

  @override
  String get helpTipsCard12Point3 =>
      'Sinais de desidratação: menos fraldas molhadas, sem lágrimas, moleira funda.';

  @override
  String get helpTipsCard12Point4 =>
      'Não quer mamar por várias vezes seguidas ou vomita tudo (especialmente vômito verde).';

  @override
  String get helpTipsCard12Point5 =>
      'Incomumente mole, difícil de acordar ou choro agudo inconsolável.';

  @override
  String get helpTipsCard12Point6 =>
      'Erupção que não desaparece ao pressionar com um copo.';

  @override
  String get helpTipsCard12Point7 =>
      'Confie no seu instinto — você conhece seu bebê melhor; nunca é \"incomodar\" o médico.';

  @override
  String get helpfulVideosScreenTitle => 'Vídeos Úteis';

  @override
  String get helpfulVideosSubtitle => 'Tópicos do YouTube para novos pais';

  @override
  String get helpfulVideosWatchOnYoutube => 'Assistir no YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Não foi possível abrir o YouTube. Está instalado?';

  @override
  String get helpfulVideosUnableToConnect => 'Não foi possível conectar.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Amamentação';

  @override
  String get helpfulVideosGoodLatchTitle => 'Como obter uma boa pega';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guia passo a passo para uma pega profunda que evita dor e garante transferência de leite.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Aumentando a produção de leite';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Dicas baseadas em evidências para aumentar a produção.';

  @override
  String get helpfulVideosPositionsTitle => 'Posições de amamentação';

  @override
  String get helpfulVideosPositionsDescription =>
      'Cradle, cross-cradle, football e deitada — encontre a posição mais confortável.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Extração e armazenamento de leite';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Como usar a bomba e diretrizes de armazenamento seguro.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Massagem no Bebê';

  @override
  String get helpfulVideosIndianMassageTitle => 'Massagem indiana com óleo';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Técnica tradicional de maalish com óleo de coco ou gergelim.';

  @override
  String get helpfulVideosColicMassageTitle => 'Massagem para alívio de cólica';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Movimentos suaves na barriga que ajudam a aliviar gases e cólicas.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Rotina de massagem de corpo inteiro';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Uma rotina completa da cabeça aos pés para recém-nascidos.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Treinamento de Sono';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Estabelecendo uma rotina de sono';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Como criar uma rotina consistente e calmante.';

  @override
  String get helpfulVideosSafeSleepTitle => 'Diretrizes de sono seguro';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Recomendações da AAP — barriga para cima, superfície firme, compartilhar quarto.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Entendendo janelas de vigília';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Como cronometrar sonecas por janelas de vigília adequadas à idade.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Métodos gentis de treinamento de sono';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Visão geral de métodos Ferber, fading e abordagens sem choro.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Acalmando o choro';

  @override
  String get helpfulVideosFiveSTitle => 'Os 5 S\'s de Harvey Karp';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — o método comprovado.';

  @override
  String get helpfulVideosSwaddleTitle => 'Como fazer um charutinho';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Técnica correta de swaddle que mantém o bebê seguro e dormindo mais.';

  @override
  String get helpfulVideosColicTitle => 'Entendendo a cólica';

  @override
  String get helpfulVideosColicDescription =>
      'O que é cólica, causas e estratégias baseadas em evidências.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'Babywearing para acalmar o choro';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Como o babywearing reduz o choro e apoia o desenvolvimento.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Primeiros Alimentos';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Iniciando sólidos aos 6 meses';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Sinais de prontidão, o que oferecer primeiro e como introduzir sabores.';

  @override
  String get helpfulVideosBlwTitle => 'Guia de Baby-Led Weaning (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introdução ao BLW — oferecendo finger foods desde o início.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Primeiros alimentos indianos';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, água de lentilha, mingau de ragi e outros alimentos tradicionais.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Introduzindo alérgenos com segurança';

  @override
  String get helpfulVideosAllergensDescription =>
      'Como e quando introduzir os principais alérgenos.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Todo pai se sente sobrecarregado às vezes.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Você não precisa ser perfeito — apenas presente.';

  @override
  String get reassuranceMsgAskForHelp => 'Pedir ajuda é um sinal de força.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Seu bebê sabe que você o ama.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Esta fase vai passar.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Descanse quando puder.';

  @override
  String get reassuranceMsgYouAreEnough => 'Você é suficiente.';

  @override
  String get reassuranceMsgTrustInstincts => 'Confie nos seus instintos.';

  @override
  String get reassuranceMsgOkayToCry => 'Tudo bem chorar também.';

  @override
  String get reassuranceMsgNotAlone => 'Você não está sozinho.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'O fato de você estar preocupado significa que você é um bom pai/mãe.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progresso sobre perfeição — todos os dias.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fundação Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Linha de apoio à saúde mental 24/7 — ligue a qualquer hora.';

  @override
  String get reassuranceHelplineICallName => 'Linha de Apoio Emocional';

  @override
  String get reassuranceHelplineICallDescription =>
      'Aconselhamento psicológico gratuito — Seg–Sáb, 8h às 22h.';

  @override
  String get reassuranceHelplineSnehiName => 'Linha Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Apoio emocional e prevenção ao suicídio — Seg–Sex, 8h às 22h.';

  @override
  String get reassuranceAppBarTitle => 'Você está indo muito bem';

  @override
  String get reassuranceSupportHelplinesTitle => 'Linhas de Apoio';

  @override
  String get reassuranceMoreRemindersTitle => 'Mais Lembretes';

  @override
  String get reassuranceReminderForYouLabel => 'UM LEMBRETE PARA VOCÊ';

  @override
  String get reassuranceTapForNextLabel => 'Toque para o próximo contexto';

  @override
  String get reassuranceBreathingExerciseTitle => 'Exercício de Respiração';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respiração quadrada 4-4-4 para acalmar seu sistema nervoso';

  @override
  String get reassuranceReadyLabel => 'Pronto';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inspire';

  @override
  String get reassuranceBreathPhaseHold => 'Segure';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Expire';

  @override
  String get reassuranceBreathPhaseRest => 'Descanse';

  @override
  String get reassuranceBreathChipIn => 'Inspire';

  @override
  String get reassuranceBreathChipHold => 'Segure';

  @override
  String get reassuranceBreathChipOut => 'Expire';

  @override
  String get reassuranceStopExerciseButton => 'Parar Exercício';

  @override
  String get reassuranceStartBreathingButton => 'Iniciar Respiração';

  @override
  String get reassuranceCallButton => 'Ligar';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Ciclos concluídos: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Não foi possível abrir o discador para $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Rastreador de Água';

  @override
  String get waterTrackerAppBarSubtitle => 'Mantenha-se hidratado.';

  @override
  String get waterTrackerTodaysLogTitle => 'Registro de Hoje';

  @override
  String get waterTrackerErrorLoadingData => 'Erro ao carregar dados';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'de ${goal}ml meta';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Adição Rápida';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Não foi possível salvar — verifique sua conexão.';

  @override
  String get vaccinationAgeBirth => 'Nascimento';

  @override
  String get vaccinationAge6Weeks => '6 Semanas';

  @override
  String get vaccinationAge10Weeks => '10 Semanas';

  @override
  String get vaccinationAge14Weeks => '14 Semanas';

  @override
  String get vaccinationAge6Months => '6 Meses';

  @override
  String get vaccinationAge9Months => '9 Meses';

  @override
  String get vaccinationAge12Months => '12 Meses';

  @override
  String get vaccinationAge15Months => '15 Meses';

  @override
  String get vaccinationAge18Months => '18 Meses';

  @override
  String get vaccinationAge2Years => '2 Anos';

  @override
  String get vaccinationAge4To6Years => '4–6 Anos';

  @override
  String get vaccinationScheduleTitle => 'Calendário de Vacinação';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Rastreie marcos de imunização.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Configure os detalhes do bebê primeiro';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Adicione a data de nascimento para criarmos um calendário personalizado.';

  @override
  String get vaccinationAppBarTitle => 'Vacinação';

  @override
  String get vaccinationAppBarSubtitle =>
      'Rastreie as vacinas do seu filho e mantenha-o protegido';

  @override
  String get vaccinationOnTrackTitle => 'Você está em dia';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vacinas estão atrasadas',
      one: '1 vacina está atrasada',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Nenhuma vacina atrasada no momento.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Por favor, consulte seu pediatra.';

  @override
  String get vaccinationGivenLabel => 'vacinas dadas';

  @override
  String get vaccinationCompletedLabel => 'Concluído';

  @override
  String get vaccinationAgeGroupsTitle => 'Grupos de Idade';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Rastreie vacinas por idade';

  @override
  String get vaccinationSearchHint => 'Buscar vacinas ou doenças...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Nenhuma vacina neste grupo de idade.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Nenhuma correspondência para \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Vencimento em';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'CONCLUÍDO';

  @override
  String get vaccinationStatusOverdue => 'ATRASADO';

  @override
  String get vaccinationStatusUpcoming => 'Próximo';

  @override
  String get vaccinationNotesLabel => 'Notas';

  @override
  String get vaccinationAddNoteLabel => 'Adicionar Nota';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title desmarcado';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marcado como concluído';
  }

  @override
  String get vaccinationUndoButton => 'Desfazer';

  @override
  String get vaccinationMarkDoneButton => 'Marcar como Concluído';

  @override
  String get vaccinationStatusCompleted => 'Concluído';

  @override
  String get vaccinationStatusDueNow => 'Vencendo Agora';
}
