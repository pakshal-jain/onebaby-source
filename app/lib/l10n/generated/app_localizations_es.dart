// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => '¿Salir de la aplicación?';

  @override
  String get shellExitAppBody =>
      '¿Estás seguro de que quieres salir de OneBaby?';

  @override
  String get shellCancelButton => 'Cancelar';

  @override
  String get shellExitButton => 'Salir';

  @override
  String get shellNavHome => 'Inicio';

  @override
  String get shellNavCry => 'Llanto';

  @override
  String get shellNavSleep => 'Sueño';

  @override
  String get shellNavRemind => 'Recordatorios';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'CUIDADO DEL BEBÉ CON IA PARA UNA CRIANZA MÁS INTELIGENTE';

  @override
  String get splashLoading => 'CARGANDO...';

  @override
  String get toolCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifica qué significa el llanto de tu bebé usando IA.';

  @override
  String get toolSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get toolSleepPredictionDescription =>
      'Predicción de la próxima ventana de sueño con IA.';

  @override
  String get toolTrackerTitle => 'Seguimiento';

  @override
  String get toolTrackerDescription =>
      'Alimentación, sueño, pañales, tablas de crecimiento y resumen.';

  @override
  String get toolVaccinationTitle => 'Calendario de vacunación';

  @override
  String get toolVaccinationDescription =>
      'Seguimiento del calendario de inmunización y cumplimiento.';

  @override
  String get toolDietChartTitle => 'Tabla de dieta del bebé';

  @override
  String get toolDietChartDescription =>
      'Introducción de alimentos y planes dietéticos según la edad.';

  @override
  String get toolUsefulTipsTitle => 'Consejos útiles';

  @override
  String get toolUsefulTipsDescription =>
      'Consejos de crianza basados en evidencia organizados por edad.';

  @override
  String get toolMythbustersTitle => 'Cazadores de mitos';

  @override
  String get toolMythbustersDescription =>
      'Desmiente mitos comunes sobre el cuidado del bebé.';

  @override
  String get toolHealthRecordsTitle => 'Registros de salud';

  @override
  String get toolHealthRecordsDescription =>
      'Registros médicos electrónicos de tu bebé.';

  @override
  String get toolRemindersTitle => 'Recordatorios';

  @override
  String get toolRemindersDescription =>
      'Programa y gestiona recordatorios del bebé.';

  @override
  String get toolSoundsTitle => 'Sonidos';

  @override
  String get toolSoundsDescription =>
      'Ruido blanco relajante y canciones de cuna para tu bebé.';

  @override
  String get toolCommunityChatTitle => 'Chat de la comunidad';

  @override
  String get toolCommunityChatDescription =>
      'Conecta y comparte con otros padres.';

  @override
  String get toolMemoriesTitle => 'Recuerdos';

  @override
  String get toolMemoriesDescription => 'Captura hitos y momentos especiales.';

  @override
  String get toolMilestonesTitle => 'Hitos';

  @override
  String get toolMilestonesDescription =>
      'Celebra cada pequeño paso (primera sonrisa, sentarse, gatear...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Funciones disponibles';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count módulos personalizados';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'No hay módulos que coincidan con \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Todas las herramientas';

  @override
  String get allToolsScreenSubtitle =>
      'Explora accesos directos y funciones\nde crianza personalizadas.';

  @override
  String get allToolsSearchHint => 'Buscar herramientas...';

  @override
  String get allToolsUtilityTag => 'UTILIDAD';

  @override
  String get milestonesScreenTitle => 'Hitos';

  @override
  String get milestonesScreenSubtitle => 'Celebra cada pequeño paso ❤';

  @override
  String get milestoneProgressHeading => 'Progreso de hitos';

  @override
  String get milestonesHeroTitle => 'Sigue los momentos especiales de tu bebé';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Hitos alcanzados';

  @override
  String get milestonesNoNeedToTypeTitle => '¡No hace falta escribir!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Solo toca cuando ocurra. Nosotros guardaremos la fecha por ti.';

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
      other: '$days días',
      one: '1 día',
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
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Aún no';

  @override
  String get milestoneMarkAsDoneButton => 'Marcar como completado';

  @override
  String get milestoneFirstSmileTitle => 'Primera sonrisa';

  @override
  String get milestoneFirstSmileSubtitle => 'Sonriendo por primera vez';

  @override
  String get milestoneFirstLaughTitle => 'Primera carcajada';

  @override
  String get milestoneFirstLaughSubtitle => 'Riéndose a carcajadas';

  @override
  String get milestoneRollsOverTitle => 'Darse la vuelta';

  @override
  String get milestoneRollsOverSubtitle => 'Rodar de la barriga a la espalda';

  @override
  String get milestoneFirstSitTitle => 'Sentarse por primera vez';

  @override
  String get milestoneFirstSitSubtitle => 'Sentarse sin apoyo';

  @override
  String get milestoneFirstCrawlTitle => 'Primer gateo';

  @override
  String get milestoneFirstCrawlSubtitle => 'Gatear sobre manos y rodillas';

  @override
  String get milestoneFirstStandTitle => 'Ponerse de pie por primera vez';

  @override
  String get milestoneFirstStandSubtitle => 'De pie con apoyo';

  @override
  String get milestoneWaveByeTitle => 'Decir adiós';

  @override
  String get milestoneWaveByeSubtitle => 'Saludar con la mano';

  @override
  String get milestoneFirstClapTitle => 'Primer aplauso';

  @override
  String get milestoneFirstClapSubtitle => 'Aplaudir con las manos';

  @override
  String get milestoneFirstWordTitle => 'Primera palabra';

  @override
  String get milestoneFirstWordSubtitle => 'Decir tu primera palabra';

  @override
  String get milestoneFirstStepsTitle => 'Primeros pasos';

  @override
  String get milestoneFirstStepsSubtitle => 'Caminar sin apoyo';

  @override
  String get trackerAppBarTitle => 'Seguimiento del bebé';

  @override
  String get trackerAppBarSubtitle => 'Seguimiento · Cuidado · Crecimiento';

  @override
  String get trackerLogsButton => 'Registros';

  @override
  String get trackerUndoButton => 'DESHACER';

  @override
  String get trackerSectionFeed => 'ALIMENTACIÓN';

  @override
  String trackerCountToday(int count) {
    return '$count hoy';
  }

  @override
  String get trackerBreastfeedingHeading => 'Lactancia materna';

  @override
  String get trackerBottleSolidHeading => 'Biberón y sólidos';

  @override
  String get updateRequiredTitle => 'Actualiza One Baby';

  @override
  String get updateRequiredBody =>
      'Esta versión está desactualizada. Actualiza para seguir usando One Baby: solo tomará un momento.';

  @override
  String get updateRequiredButton => 'Actualizar ahora';

  @override
  String get updateRequiredStoreError =>
      'No se pudo abrir la tienda. Busca One Baby en Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Lactancia\nIzquierda';

  @override
  String get trackerBreastfeedingRight => 'Lactancia\nDerecha';

  @override
  String get trackerTapToStop => 'Toca para detener';

  @override
  String get trackerTapToStart => 'Toca para iniciar';

  @override
  String get trackerTapToLog => 'Toca para registrar';

  @override
  String get trackerLabelBottle => 'Biberón';

  @override
  String get trackerLabelSolidFood => 'Alimento sólido';

  @override
  String get trackerLabelSolid => 'Sólido';

  @override
  String get trackerLabelDiaper => 'Pañal';

  @override
  String get trackerLabelSleep => 'Sueño';

  @override
  String get trackerLabelPump => 'Extractor';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'EXTRACTOR';

  @override
  String get trackerPumpingInProgress => 'EXTRAYENDO...';

  @override
  String get trackerDiaperUppercase => 'PAÑAL';

  @override
  String get trackerSleepUppercase => 'SUEÑO';

  @override
  String get trackerAwake => 'Despierto';

  @override
  String get trackerSleepingEllipsis => 'Durmiendo...';

  @override
  String get trackerBabyIsSleepingNow => 'El bebé está durmiendo ahora';

  @override
  String get trackerBabyIsCurrentlyAwake =>
      'El bebé está despierto actualmente';

  @override
  String get trackerStartSleepButton => 'Iniciar sueño';

  @override
  String get trackerStopSleepButton => 'Detener sueño';

  @override
  String get trackerGrowthUppercase => 'CRECIMIENTO';

  @override
  String get trackerGrowthMetricWeight => 'Peso';

  @override
  String get trackerGrowthMetricHeight => 'Altura';

  @override
  String get trackerGrowthMetricHead => 'Cabeza';

  @override
  String get trackerHeadCircumference => 'Circunferencia craneal';

  @override
  String get trackerLatestEntry => 'Última entrada';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Baja';

  @override
  String get trackerTempStatusHigh => 'Alta';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Mojado';

  @override
  String get trackerDiaperDirty => 'Sucio';

  @override
  String get trackerDiaperMixed => 'Mixto';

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
      'Demasiado corto para registrar — sueño descartado';

  @override
  String get trackerLogSyncFailedError =>
      'Guardado solo en este dispositivo — comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get trackerSleepStarted => 'Sueño iniciado';

  @override
  String get trackerPumpStarted => 'Extracción iniciada';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Pecho $side iniciado';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Pecho $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sesión de extracción';

  @override
  String get trackerSleepStreamLabel => 'Registro de sueño';

  @override
  String get trackerStopButton => 'DETENER';

  @override
  String get trackerLogAFeedTitle => 'Registrar alimentación';

  @override
  String get trackerPickLoggingCategory => 'Elige una categoría de registro';

  @override
  String get trackerStartLeft => 'Iniciar izquierda';

  @override
  String get trackerStartRight => 'Iniciar derecha';

  @override
  String get trackerEnterVolume => 'Ingresa el volumen';

  @override
  String get trackerFoodName => 'Nombre del alimento';

  @override
  String get trackerBottleFeedTitle => 'Alimentación con biberón';

  @override
  String get trackerHowMuchDidBabyDrink => '¿Cuánto bebió el bebé?';

  @override
  String get trackerCancelButton => 'Cancelar';

  @override
  String get trackerManualFeedTitle => 'Añadir toma';

  @override
  String get trackerManualFeedSubtitle => 'Registra una toma que ya ocurrió';

  @override
  String get trackerStartOrManualSubtitle => '¿Cómo quieres registrarlo?';

  @override
  String get trackerStartTimerLabel => 'Iniciar cronómetro';

  @override
  String get trackerStartTimerHint => 'Sigue en directo desde ahora';

  @override
  String get trackerEnterManuallyLabel => 'Introducir manualmente';

  @override
  String get trackerEnterManuallyHint => 'Ya ocurrió: elige la hora';

  @override
  String get trackerManualPumpTitle => 'Añadir extracción';

  @override
  String get trackerManualPumpSubtitle =>
      'Registra una extracción que ya ocurrió';

  @override
  String get trackerManualSleepTitle => 'Añadir sueño';

  @override
  String get trackerManualSleepSubtitle => 'Registra una siesta que ya ocurrió';

  @override
  String trackerManualStartedAt(String time) {
    return 'Comenzó $time';
  }

  @override
  String get trackerManualToday => 'Hoy';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registrar';

  @override
  String get trackerManualDurationError =>
      'Introduce una duración entre 1 y 1440 minutos';

  @override
  String get trackerSaveDataButton => 'Guardar datos';

  @override
  String get trackerEnterVolumeRangeError =>
      'Ingresa un volumen entre 1 y 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Alimento sólido';

  @override
  String get trackerWhatDidBabyEat => '¿Qué comió el bebé?';

  @override
  String get trackerSolidFoodHint => 'ej. Plátano machacado, papilla';

  @override
  String get trackerSaveLogButton => 'Guardar registro';

  @override
  String get trackerDiaperChangeTitle => 'Cambio de pañal';

  @override
  String get trackerWhatKindWasIt => '¿Qué tipo fue?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sesión de extracción completada';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return '¿Cuánto extrajiste? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Omitir volumen';

  @override
  String get trackerConfirmSaveButton => 'Confirmar guardado';

  @override
  String get trackerLogGrowthTitle => 'Registrar crecimiento';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      '¿Qué medida estás añadiendo?';

  @override
  String get trackerSaveButton => 'Guardar';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Ingresa un $metric entre $lo y $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Registrar temperatura';

  @override
  String get trackerWhatsBabysTemperature =>
      '¿Cuál es la temperatura del bebé?';

  @override
  String get trackerLogTemperatureButton => 'Registrar temperatura';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Ingresa una temperatura entre $lo y $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Entiende el llanto de tu bebé con IA';

  @override
  String get homeSlideCryAnalyzerButton => 'Analizar ahora';

  @override
  String get homeSlideHealthRecordTitle => 'Registro de salud del bebé';

  @override
  String get homeSlideTrackerTitle => 'Seguimiento del bebé';

  @override
  String get homeQuickToolDietChart => 'Tabla de dieta';

  @override
  String get homeQuickToolSounds => 'Sonidos';

  @override
  String get homeQuickToolVaccination => 'Vacunación';

  @override
  String get homeQuickToolCommunity => 'Comunidad';

  @override
  String get homeQuickToolMilestones => 'Hitos';

  @override
  String get homeQuickToolMemories => 'Recuerdos';

  @override
  String get homeGreetingHello => 'Hola,';

  @override
  String get homeDefaultBabyName => 'Tu bebé';

  @override
  String get homeWelcomeGreeting => 'Bienvenido 👋';

  @override
  String get homeSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Predice la próxima ventana de sueño de tu bebé con precisión.';

  @override
  String get homeViewSleepPredictionButton => 'Ver predicción de sueño';

  @override
  String get homeSmartToolsSectionTitle => 'HERRAMIENTAS INTELIGENTES';

  @override
  String get homeSectionViewAll => 'Ver todo';

  @override
  String get homeTodaysRhythmTitle => 'Ritmo de hoy';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'REGISTRO RÁPIDO';

  @override
  String get homeQuickLogFeedTitle => 'Alimentación';

  @override
  String get homeQuickLogSleepTitle => 'Sueño';

  @override
  String get homeQuickLogPumpTitle => 'Extractor';

  @override
  String get homeQuickLogDiaperTitle => 'Pañal';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestas',
      one: '1 siesta',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Consejo del día';

  @override
  String get homeOpenFullTrackerButton => 'Abrir seguimiento completo →';

  @override
  String get homeLogAFeedSheetTitle => 'Registrar alimentación';

  @override
  String get homeFeedOptionBreastLeft => 'Lactancia — Izquierda';

  @override
  String get homeFeedLabelBreastLeft => 'Pecho izquierdo';

  @override
  String get homeFeedOptionBreastRight => 'Lactancia — Derecha';

  @override
  String get homeFeedLabelBreastRight => 'Pecho derecho';

  @override
  String get homeFeedOptionBottle => 'Biberón — ingresar ml';

  @override
  String get homeBottleFeedSheetTitle => 'Alimentación con biberón';

  @override
  String get homeFeedLabelBottle => 'Biberón';

  @override
  String get homeFeedOptionSolid => 'Sólido — ingresar nombre';

  @override
  String get homeSolidFoodSheetTitle => 'Alimento sólido';

  @override
  String get homeSolidFoodHint => 'ej. Plátano machacado';

  @override
  String get homeFeedLabelSolid => 'Sólido';

  @override
  String get homeLogPumpingSheetTitle => 'Registrar extracción';

  @override
  String get homePumpLabel => 'Extractor';

  @override
  String get homeLogDiaperSheetTitle => 'Registrar cambio de pañal';

  @override
  String get homeDiaperKindWet => 'Mojado';

  @override
  String get homeDiaperKindDirty => 'Sucio';

  @override
  String get homeDiaperKindMixed => 'Mixto';

  @override
  String get homeDiaperLabel => 'Pañal';

  @override
  String get homeAmountVolumeError => 'Ingresa un volumen entre 1 y 500 ml';

  @override
  String get homeGenericSaveButton => 'Guardar';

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
      'Sigue una rutina antes de dormir para ayudar a tu bebé a conciliar el sueño más rápido.';

  @override
  String get homeTipTummyTime =>
      'El tiempo boca abajo mientras está despierto fortalece los músculos del cuello y hombros.';

  @override
  String get homeTipHungerCues =>
      'Responde a las señales tempranas de hambre: chuparse las manos o buscar el pecho ocurren antes del llanto.';

  @override
  String get homeTipDimRoom =>
      'Una habitación tranquila y con luz tenue por la noche ayuda a tu bebé a distinguir el día de la noche.';

  @override
  String get homeTipTalkSing =>
      'Habla y cántale a tu bebé a menudo; esto desarrolla el lenguaje desde el primer día.';

  @override
  String get homeTipBurping =>
      'Haz eructar a tu bebé a mitad y después de cada toma para reducir los gases.';

  @override
  String get homeTipWakeWindows =>
      'Observa las ventanas de sueño: a un bebé sobrecansado le cuesta más dormirse.';

  @override
  String get homeTipSkinToSkin =>
      'El contacto piel con piel calma a tu bebé y ayuda a regular su temperatura.';

  @override
  String get homeTipSterilise =>
      'Esteriliza los biberones y lávate las manos antes de preparar cada toma.';

  @override
  String get homeTipWetDiapers =>
      'Controla los pañales mojados: 6 o más al día suelen significar que el bebé se alimenta bien.';

  @override
  String get homeTipCereal =>
      'Nunca añadas cereales al biberón a menos que tu pediatra lo recomiende.';

  @override
  String get homeTipReadDaily =>
      'Léele a tu bebé a diario; incluso los recién nacidos aman el ritmo de tu voz.';

  @override
  String get homeTipOneFoodAtATime =>
      'Ofrece un alimento nuevo a la vez y espera 3 días antes del siguiente.';

  @override
  String get homeTipBareCrib =>
      'Mantén la cuna despejada: sin almohadas, mantas ni juguetes para un sueño seguro.';

  @override
  String get bottomNavHome => 'Inicio';

  @override
  String get bottomNavCry => 'Llanto';

  @override
  String get bottomNavQuickLog => 'Registro rápido';

  @override
  String get bottomNavReminders => 'Recordatorios';

  @override
  String get bottomNavProfile => 'Perfil';

  @override
  String get phoneOtpInvalidNumber =>
      'Ingresa un número de móvil válido de 10 dígitos';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Código enviado a +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Ingresa el código';

  @override
  String get phoneOtpLoginTitle => 'Iniciar sesión con teléfono';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Enviamos un código de 6 dígitos a +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Te enviaremos un código de 6 dígitos para verificar tu número.';

  @override
  String get phoneOtpMobileNumberHint => 'Número de móvil';

  @override
  String get phoneOtpSendCodeButton => 'Enviar código';

  @override
  String get phoneOtpVerifyContinueButton => 'Verificar y continuar';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Reenviar código en ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Reenviar código';

  @override
  String get phoneOtpChangeNumberButton => 'Cambiar número';

  @override
  String get authEnterEmailFirst =>
      'Ingresa tu correo arriba, luego toca Olvidé mi contraseña.';

  @override
  String get authResetLinkSentIfExists =>
      'Si existe una cuenta con ese correo, se ha enviado un enlace de restablecimiento.';

  @override
  String get authResetEmailFailed =>
      'No se pudo enviar el correo de restablecimiento. Inténtalo de nuevo.';

  @override
  String get authYourNameLabel => 'Tu nombre';

  @override
  String get authYourNameHint => 'ej. Priya Sharma';

  @override
  String get authNameRequiredError => 'El nombre es obligatorio';

  @override
  String get authEmailAddressLabel => 'Dirección de correo';

  @override
  String get authEmailAddressHint => 'tu@ejemplo.com';

  @override
  String get authEmailRequiredError => 'El correo es obligatorio';

  @override
  String get authEmailInvalidError => 'Ingresa un correo válido';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get authPasswordHint => 'Mín. 6 caracteres';

  @override
  String get authPasswordRequiredError => 'La contraseña es obligatoria';

  @override
  String get authPasswordTooShortError =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get authPasswordComplexityError =>
      'La contraseña debe contener una letra y un número';

  @override
  String get authForgotPasswordLink => '¿Olvidaste tu contraseña?';

  @override
  String get authSignInButton => 'Iniciar sesión';

  @override
  String get authSignUpButton => 'Registrarse';

  @override
  String get authOrContinueWith => 'o continúa con';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Teléfono';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => '¿No tienes cuenta? ';

  @override
  String get authHaveAccountPrompt => '¿Ya tienes cuenta? ';

  @override
  String get authContinueAsDemo => 'Continuar como demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Inicio de sesión con Google no disponible — falta configuración.';

  @override
  String get authGoogleSignInFailed =>
      'Error al iniciar sesión con Google. Inténtalo de nuevo.';

  @override
  String get authAppleSignInFailed =>
      'Error al iniciar sesión con Apple. Inténtalo de nuevo.';

  @override
  String get babyDetailsPhotoPickerError =>
      'No se pudo abrir el selector de fotos';

  @override
  String get babyDetailsSelectDobError =>
      'Por favor, selecciona la fecha de nacimiento de tu bebé';

  @override
  String get babyDetailsSelectGenderError =>
      'Por favor, selecciona el género de tu bebé';

  @override
  String get babyDetailsDefaultBabyName => 'Tu bebé';

  @override
  String get babyDetailsSaveError => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get babyDetailsAppBarTitle => 'Cuéntanos sobre tu bebé';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Personalicemos el viaje de tu pequeño';

  @override
  String get babyDetailsNameLabel => 'Nombre del bebé (opcional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Fecha de nacimiento';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Seleccionar fecha';

  @override
  String get babyDetailsGenderLabel => 'Género';

  @override
  String get babyDetailsGenderBoy => 'Niño';

  @override
  String get babyDetailsGenderGirl => 'Niña';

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
  String get babyDetailsDimensionsLabel => 'Dimensiones';

  @override
  String get babyDetailsOptionalTag => '(opcional)';

  @override
  String get babyDetailsHeightLabel => 'Altura';

  @override
  String get babyDetailsWeightLabel => 'Peso';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Circunferencia craneal';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lb';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Guardar todos los detalles';

  @override
  String get babyDetailsSkipButton => 'Omitir por ahora';

  @override
  String get languageChooseYourLanguageTitle => 'Elige tu idioma';

  @override
  String get languageChangeAnytimeInSettings =>
      'Puedes cambiar esto en cualquier momento en Ajustes.';

  @override
  String get languageSearchHint => 'Buscar idiomas';

  @override
  String get languageNoLanguagesFound => 'No se encontraron idiomas';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Intenta buscar con diferentes palabras clave';

  @override
  String get languageRecommendedSectionTitle => 'RECOMENDADO';

  @override
  String get languageIndianLanguagesSectionTitle => 'IDIOMAS DE LA INDIA';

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
    return '+$count más idiomas';
  }

  @override
  String get languageIndianLanguagesLabel => 'Idiomas de la India';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count más países';
  }

  @override
  String get languageCountryLanguagesLabel => 'Idiomas por país';

  @override
  String get languageContinueButton => 'Continuar';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'Más idiomas de la India';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      '¡Pronto habrá más idiomas disponibles!';

  @override
  String get languageMoreCountriesDialogTitle => 'Más países';

  @override
  String get languageMoreCountriesDialogBody =>
      '¡Pronto habrá más países disponibles!';

  @override
  String get languageOkButton => 'Aceptar';

  @override
  String get adminTabDashboard => 'Panel';

  @override
  String get adminTabUsers => 'Usuarios';

  @override
  String get adminTabMessages => 'Mensajes';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Muestras';

  @override
  String get adminTabTools => 'Herramientas';

  @override
  String get adminPanelTitle => 'Panel de administración';

  @override
  String get adminNoAccessTitle => 'Sin acceso';

  @override
  String get adminAccessRequiredBody => 'Se requiere acceso de administrador';

  @override
  String get adminStatTotalUsers => 'Usuarios totales';

  @override
  String get adminStatActiveUsers => 'Usuarios activos';

  @override
  String get adminStatMessages => 'Mensajes';

  @override
  String get adminStatCryAnalyses => 'Análisis de llanto';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Muestras de llanto';

  @override
  String get adminDashboardHeading => 'Panel de administración';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Resumen de la plataforma One Baby';

  @override
  String get adminPlatformStatsHeading => 'Estadísticas de la plataforma';

  @override
  String get adminSearchUsersHint => 'Buscar usuarios…';

  @override
  String get adminFilterAll => 'Todos';

  @override
  String get adminFilterAdmins => 'Administradores';

  @override
  String get adminFilterUsers => 'Usuarios';

  @override
  String get adminFilterBanned => 'Bloqueados';

  @override
  String get adminNoUsersFound => 'No se encontraron usuarios';

  @override
  String adminErrorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Eliminar usuario';

  @override
  String adminDeleteUserBody(String name) {
    return '¿Eliminar a $name? Esto no se puede deshacer.';
  }

  @override
  String get adminCancelButton => 'Cancelar';

  @override
  String get adminDeleteButton => 'Eliminar';

  @override
  String get adminUnknownLabel => 'Desconocido';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Bloqueado';

  @override
  String get adminMakeAdminAction => 'Hacer administrador';

  @override
  String get adminRemoveAdminAction => 'Eliminar administrador';

  @override
  String get adminUnbanUserAction => 'Desbloquear usuario';

  @override
  String get adminBanUserAction => 'Bloquear usuario';

  @override
  String adminSelectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count mensajes';
  }

  @override
  String get adminSelectAction => 'Seleccionar';

  @override
  String get adminNoMessages => 'No hay mensajes';

  @override
  String get adminDeleteMessageTitle => 'Eliminar mensaje';

  @override
  String get adminDeleteMessageBody =>
      '¿Eliminar este mensaje? Esto no se puede deshacer.';

  @override
  String get adminDeleteMessagesTitle => 'Eliminar mensajes';

  @override
  String adminDeleteMessagesBody(int count) {
    return '¿Eliminar $count mensajes?';
  }

  @override
  String get adminBadgeAi => 'IA';

  @override
  String get adminBadgeUser => 'Usuario';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Nuevo';

  @override
  String get adminNoPrompts => 'No hay prompts';

  @override
  String get adminEditPromptTitle => 'Editar prompt';

  @override
  String get adminNewPromptTitle => 'Nuevo prompt';

  @override
  String get adminNameFieldLabel => 'Nombre';

  @override
  String get adminContentFieldLabel => 'Contenido';

  @override
  String get adminSaveButton => 'Guardar';

  @override
  String get adminDeletePromptTitle => 'Eliminar prompt';

  @override
  String adminDeletePromptBody(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'este prompt';

  @override
  String get adminUntitledLabel => 'Sin título';

  @override
  String get adminBadgeActive => 'Activo';

  @override
  String adminSamplesCount(int count) {
    return '$count muestras';
  }

  @override
  String get adminNoCrySamples => 'No hay muestras de llanto';

  @override
  String get adminEditSampleTitle => 'Editar muestra';

  @override
  String get adminNewCrySampleTitle => 'Nueva muestra de llanto';

  @override
  String get adminLabelFieldHint => 'Etiqueta (ej. Hambre)';

  @override
  String get adminAudioUrlFieldLabel => 'URL de audio';

  @override
  String get adminNotesFieldLabel => 'Notas';

  @override
  String get adminDeleteSampleTitle => 'Eliminar muestra';

  @override
  String adminDeleteSampleBody(String label) {
    return '¿Eliminar \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'esta muestra';

  @override
  String get adminToggleToolVisibilityBody =>
      'Alternar visibilidad de herramientas para todos los usuarios';

  @override
  String get adminHiddenToolsSaved => 'Herramientas ocultas guardadas';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Error al guardar herramientas ocultas: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analizador de llanto';

  @override
  String get adminDefaultToolSleepTracker => 'Seguimiento de sueño';

  @override
  String get adminDefaultToolDailyTracker => 'Seguimiento diario';

  @override
  String get adminDefaultToolVaccination => 'Vacunación';

  @override
  String get adminDefaultToolReminders => 'Recordatorios';

  @override
  String get adminDefaultToolMemories => 'Recuerdos';

  @override
  String get adminDefaultToolCommunity => 'Comunidad';

  @override
  String get adminDefaultToolSoothingSounds => 'Sonidos relajantes';

  @override
  String get adminDefaultToolTipsAdvice => 'Consejos y asesoramiento';

  @override
  String get adminDefaultToolWaterTracker => 'Seguimiento de agua';

  @override
  String get notificationsScreenTitle => 'Notificaciones';

  @override
  String get notificationsTimeJustNow => 'Justo ahora';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'hace ${minutes}m';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'hace ${hours}h';
  }

  @override
  String get notificationsTimeYesterday => 'Ayer';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'hace ${days}d';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'hace ${weeks}s';
  }

  @override
  String get notificationsEmptyTitle => 'Aún no hay notificaciones';

  @override
  String get notificationsEmptyBody =>
      '¡Estás al día! Te notificaremos sobre recordatorios, hitos y consejos útiles.';

  @override
  String get notificationsSetReminderButton => 'Establecer un recordatorio';

  @override
  String get notificationsErrorTitle =>
      'No se pudieron cargar las notificaciones';

  @override
  String get notificationsErrorBody =>
      'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get notificationsTryAgainButton => 'Intentar de nuevo';

  @override
  String get communityScreenTitle => 'Comunidad';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 meses';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 meses';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 meses';

  @override
  String get communityCategorySleep => 'Sueño';

  @override
  String get communityLoadError => 'No se pudo cargar la comunidad';

  @override
  String get communityComposerHint => 'Escribe algo...';

  @override
  String get communityPostFailed => 'No se pudo publicar — inténtalo de nuevo';

  @override
  String get communityHideReplies => 'Ocultar respuestas';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count respuestas más',
      one: 'Ver 1 respuesta más',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Padre/Madre';

  @override
  String get communityMenuDelete => 'Eliminar publicación';

  @override
  String get communityMenuReport => 'Denunciar publicación';

  @override
  String get communityMenuBlock => 'Bloquear a este usuario';

  @override
  String get communityDeleteConfirmTitle => '¿Eliminar esta publicación?';

  @override
  String get communityReportedToast =>
      'Gracias por denunciar. Revisaremos esta publicación.';

  @override
  String get communityBlockedToast =>
      'Ya no verás las publicaciones de este usuario.';

  @override
  String get communityRulesTitle => 'Normas de la comunidad';

  @override
  String get communityRulesBody =>
      'Este es un espacio amable y de apoyo para madres y padres. Al publicar, aceptas no compartir contenido ofensivo, de odio, sexual o de acoso, ni spam. Las publicaciones que incumplen estas normas se eliminan, y puedes denunciar o bloquear a cualquiera que las incumpla.';

  @override
  String get communityRulesAgree => 'Acepto';

  @override
  String get communityPostRejected =>
      'Tu publicación contiene lenguaje que no está permitido aquí. Edítala e inténtalo de nuevo.';

  @override
  String get communityRetryButton => 'Reintentar';

  @override
  String get communityEmptyState =>
      'Aún no hay publicaciones. ¡Sé el primero en saludar!';

  @override
  String get searchScreenHint => 'Buscar herramientas, consejos, pantallas…';

  @override
  String get searchEmptyStateTitle => '¿Qué estás buscando?';

  @override
  String get searchEmptyStateSubtitle =>
      'Busca herramientas, pantallas y consejos útiles en un solo lugar.';

  @override
  String get searchSuggestionSleep => 'Sueño';

  @override
  String get searchSuggestionFeed => 'Alimentación';

  @override
  String get searchSuggestionCry => 'Llanto';

  @override
  String get searchSuggestionVaccine => 'Vacuna';

  @override
  String get searchSuggestionSounds => 'Sonidos';

  @override
  String get searchSuggestionTips => 'Consejos';

  @override
  String searchNoResultsForQuery(String query) {
    return 'No hay resultados para \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Intenta con otras palabras clave o explora todas las herramientas.';

  @override
  String get searchBrowseAllToolsButton => 'Explorar todas las herramientas';

  @override
  String get searchItemCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifica qué significa el llanto de tu bebé';

  @override
  String get searchItemSleepTrackerTitle => 'Seguimiento de sueño';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Registra y monitorea cada sesión de sueño';

  @override
  String get searchItemSleepAnalysisTitle => 'Análisis de sueño';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Gráficos e información de tus datos de sueño';

  @override
  String get searchItemSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Predicción de la próxima ventana de sueño con IA';

  @override
  String get searchItemFeedTrackerTitle => 'Seguimiento de alimentación';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Registra biberones, sólidos y agua';

  @override
  String get searchItemBreastfeedingTitle => 'Lactancia materna';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Cronometra y registra sesiones de lactancia';

  @override
  String get searchItemWaterTrackerTitle => 'Seguimiento de agua';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitorea tu hidratación diaria';

  @override
  String get searchItemVaccinationTitle => 'Vacunación';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendario de inmunización y seguimiento';

  @override
  String get searchItemDietChartTitle => 'Tabla de dieta';

  @override
  String get searchItemDietChartSubtitle =>
      'Introducción de alimentos según la edad';

  @override
  String get searchItemMemoriesTitle => 'Recuerdos';

  @override
  String get searchItemMemoriesSubtitle =>
      'Captura hitos y momentos especiales';

  @override
  String get searchItemSoundsTitle => 'Sonidos';

  @override
  String get searchItemSoundsSubtitle => 'Ruido blanco y canciones de cuna';

  @override
  String get searchItemTipsHelpTitle => 'Consejos y ayuda';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Consejos de crianza basados en evidencia por edad';

  @override
  String get searchItemMythBustersTitle => 'Cazadores de mitos';

  @override
  String get searchItemMythBustersSubtitle =>
      'Desmiente mitos comunes sobre el cuidado del bebé';

  @override
  String get searchItemHelpfulVideosTitle => 'Videos útiles';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Videos seleccionados sobre alimentación, sueño y más';

  @override
  String get searchItemReassuranceTitle => 'Tranquilidad';

  @override
  String get searchItemReassuranceSubtitle =>
      'Recordatorios amables para padres primerizos';

  @override
  String get searchItemCommunityTitle => 'Comunidad';

  @override
  String get searchItemCommunitySubtitle =>
      'Conecta y comparte con otros padres';

  @override
  String get searchItemRemindersTitle => 'Recordatorios';

  @override
  String get searchItemRemindersSubtitle =>
      'Establece alertas personalizadas para alimentación y medicinas';

  @override
  String get searchItemHealthRecordsTitle => 'Registros de salud';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Registros médicos electrónicos cifrados';

  @override
  String get searchItemMilestonesTitle => 'Hitos';

  @override
  String get searchItemMilestonesSubtitle =>
      'Celebra cada pequeño paso (primera sonrisa, sentarse, gatear…)';

  @override
  String get searchItemProfileTitle => 'Perfil';

  @override
  String get searchItemProfileSubtitle =>
      'Ver y actualizar los ajustes de tu cuenta';

  @override
  String get searchItemNotificationsTitle => 'Notificaciones';

  @override
  String get searchItemNotificationsSubtitle =>
      'Ver todas tus notificaciones recientes';

  @override
  String get ehrCategoryAll => 'Todos';

  @override
  String get ehrCategoryDoctorVisit => 'Visita al médico';

  @override
  String get ehrCategoryPrescription => 'Receta';

  @override
  String get ehrCategoryAllergy => 'Alergia';

  @override
  String get ehrCategoryLabResults => 'Resultados de laboratorio';

  @override
  String get ehrScreenTitle => 'Registros de salud';

  @override
  String get ehrScreenSubtitle =>
      'Gestiona y accede de forma segura a tu información de salud';

  @override
  String get ehrAddButton => 'Añadir';

  @override
  String get ehrDataProtectedBanner => 'Tus datos están protegidos y cifrados';

  @override
  String get ehrPrivacyFooterTitle => 'Tu privacidad, nuestra prioridad';

  @override
  String get ehrPrivacyFooterBody =>
      'Usamos cifrado estándar de la industria para mantener tu información de salud privada y segura.';

  @override
  String get ehrDeleteRecordTitle => '¿Eliminar registro?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '¿Eliminar \"$title\"? Esto no se puede deshacer.';
  }

  @override
  String get ehrDeleteButton => 'Eliminar';

  @override
  String get ehrAttachmentFallback => 'Adjunto';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'No hay registros coincidentes';

  @override
  String get ehrNoRecordsYetTitle => 'Aún no hay registros de salud';

  @override
  String get ehrTryDifferentFilterBody =>
      'Intenta seleccionar un filtro de categoría diferente.';

  @override
  String get ehrEmptyStateBody =>
      'Añade visitas al médico, recetas, alergias y resultados de laboratorio para tenerlos a mano en la próxima cita.';

  @override
  String get ehrAddFirstRecordButton => 'Añadir tu primer registro';

  @override
  String get ehrGalleryPermissionError =>
      'No se pudo abrir la galería — revisa el permiso de fotos';

  @override
  String get ehrFileTooLargeError => 'Archivo demasiado grande — máx. 5 MB';

  @override
  String get ehrPickDocumentError => 'No se pudo seleccionar un documento';

  @override
  String get ehrTitleRequiredError => 'Por favor, añade un título';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Por favor, adjunta un documento o foto para $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nuevo registro de salud';

  @override
  String get ehrEditRecordTitle => 'Editar registro';

  @override
  String get ehrTitleFieldLabel => 'Título';

  @override
  String get ehrTitleFieldHint => 'ej. Chequeo pediátrico';

  @override
  String get ehrCategoryFieldLabel => 'Categoría';

  @override
  String get ehrDateFieldLabel => 'Fecha';

  @override
  String get ehrDetailsFieldLabel => 'Detalles';

  @override
  String get ehrDetailsFieldHint => 'Notas, dosis, nombre del médico, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Adjunto (obligatorio)';

  @override
  String get ehrAttachmentOptionalLabel => 'Adjunto (opcional)';

  @override
  String get ehrAttachedFileFallback => 'Archivo adjunto';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Documento';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Graba un llanto y obtén información con IA en segundos.';

  @override
  String get cryAnalyzerConsentTitle => 'Análisis de llanto con IA';

  @override
  String get cryAnalyzerConsentBody =>
      'Grabamos un clip de audio corto y lo enviamos a nuestro servidor seguro, que utiliza OpenAI para analizar el llanto.\n\n• El audio se procesa en memoria y nunca se guarda\n• Solo el resultado (ej. \"Hambriento\") se mantiene en tu historial\n• Puedes eliminar entradas del historial en cualquier momento';

  @override
  String get cryAnalyzerConsentCancelButton => 'Cancelar';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continuar';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Alimentación registrada ✓';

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
      'Ofrécele una toma, pecho o biberón, lo que tome normalmente tu bebé.';

  @override
  String get cryStepsHungry2 =>
      'Fíjate en las señales de hambre, como buscar el pecho o chuparse las manos.';

  @override
  String get cryStepsHungry3 =>
      'Haz que tu bebé eructe a mitad y al final de la toma.';

  @override
  String get cryStepsSleepy1 =>
      'Baja la luz y mantén la habitación tranquila y en silencio.';

  @override
  String get cryStepsSleepy2 => 'Sostén a tu bebé cerca y mécelo suavemente.';

  @override
  String get cryStepsSleepy3 =>
      'Acuesta a tu bebé boca arriba cuando esté adormilado pero aún despierto.';

  @override
  String get cryStepsPain1 =>
      'Revisa el pañal y cámbialo si está mojado o sucio.';

  @override
  String get cryStepsPain2 =>
      'Sostén a tu bebé erguido para que eructe o frótale la barriguita con suavidad.';

  @override
  String get cryStepsPain3 =>
      'Comprueba que no tenga calor ni frío y que la ropa no le apriete.';

  @override
  String get cryStepsAttention1 => 'Coge a tu bebé en brazos y tenlo cerca.';

  @override
  String get cryStepsAttention2 =>
      'Háblale o cántale en voz baja y míralo con cariño.';

  @override
  String get cryStepsAttention3 =>
      'Si hay mucho ruido o movimiento, ve a una habitación más tranquila.';

  @override
  String get cryStepsUncertain1 =>
      'Sostén a tu bebé cerca y cálmalo con suavidad.';

  @override
  String get cryStepsUncertain2 =>
      'Revisa lo básico: pañal, última toma y temperatura.';

  @override
  String get cryStepsUncertain3 =>
      'Si el llanto te parece inusual en tu bebé, llama a tu pediatra.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'El acceso al micrófono está desactivado. Actívalo en Ajustes para grabar un llanto.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Se requiere permiso de micrófono.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'No se pudo iniciar la grabación. Inténtalo de nuevo.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Fue demasiado corto. Graba al menos unos segundos de llanto.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'No pude escuchar un llanto — acércate más a tu bebé e inténtalo de nuevo.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Algo salió mal al analizar el llanto. Inténtalo de nuevo.';

  @override
  String get cryAnalyzerGenericError => 'Algo salió mal. Inténtalo de nuevo.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analizando…';

  @override
  String get cryAnalyzerTapToRecord => 'Toca para grabar';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Estamos aquí para ayudarte a entender mejor a tu bebé.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privado';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Tus datos permanecen seguros y protegidos';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'De confianza';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Usado y amado por padres';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count análisis restantes hoy';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Análisis recientes';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SEGURO';
  }

  @override
  String get cryAnalyzerResultHmm => 'MMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'MEJOR ESTIMACIÓN $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'EL BEBÉ PARECE $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'El llanto no fue lo suficientemente claro para estar seguros — tómalo como un punto de partida y confía en tus instintos.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'También podría ser: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Si este llanto continúa o parece inusual para tu bebé, confía en tu instinto y contacta a tu pediatra.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Qué hacer ahora';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Registrar la alimentación que sigue';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Iniciar sueño en el seguimiento';

  @override
  String get cryAnalyzerFeedbackThanks => '¡Gracias por tus comentarios!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => '¿Fue correcto?';

  @override
  String get cryAnalyzerListenAgainButton => 'Escuchar de nuevo';

  @override
  String get cryAnalyzerDoneButton => 'Hecho';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Esto es orientación, no un diagnóstico médico. · $count restantes hoy';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Esto es orientación, no un diagnóstico médico.';

  @override
  String get cryAnalyzerTryAgainButton => 'Intentar de nuevo';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Abrir ajustes';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'justo ahora';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'hace ${minutes}m';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'hace ${hours}h';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'hace ${days}d';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Última alimentación:';

  @override
  String get memoriesScreenTitle => 'Recuerdos';

  @override
  String get memoriesScreenSubtitle => 'Atesora cada pequeño momento ⭐';

  @override
  String get memoriesAddMemoryButton => 'Añadir recuerdo';

  @override
  String get memoriesDeleteConfirmTitle => '¿Eliminar recuerdo?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '¿Eliminar \"$title\"? Esto no se puede deshacer.';
  }

  @override
  String get memoriesCancelButton => 'Cancelar';

  @override
  String get memoriesDeleteButton => 'Eliminar';

  @override
  String get memoriesDeletedToast => 'Recuerdo eliminado';

  @override
  String get memoriesDeleteFailedToast => 'Error al eliminar recuerdo';

  @override
  String get memoriesSavedToast => '¡Recuerdo guardado maravillosamente!';

  @override
  String get memoriesSaveFailedToast =>
      'No se pudo guardar — revisa tu conexión e inténtalo de nuevo';

  @override
  String get memoriesRetryButton => 'Reintentar';

  @override
  String get memoriesNoMemoriesYet =>
      'Aún no hay recuerdos capturados. ¡Toca abajo para empezar!';

  @override
  String get memoriesGalleryPermissionError =>
      'No se pudo abrir la galería — revisa el permiso de fotos';

  @override
  String get memoriesTakePhoto => 'Hacer foto';

  @override
  String get memoriesChooseFromGallery => 'Elegir de la galería';

  @override
  String get memoriesCameraError =>
      'No se pudo abrir la cámara. Puedes elegir una foto de tu galería.';

  @override
  String get memoriesTitleRequiredError =>
      'Por favor, añade un título para este recuerdo';

  @override
  String get memoriesAddNewMemoryTitle => 'Añadir nuevo recuerdo';

  @override
  String get memoriesTapToAddPhoto => 'Toca para añadir una foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Las fotos se almacenan de forma segura con tu cuenta y solo tú puedes verlas. Evita fotos con información sensible.';

  @override
  String get memoriesTitleFieldLabel => 'Título *';

  @override
  String get memoriesTitleFieldHint => 'ej. Primera sonrisa, primeros pasos…';

  @override
  String get memoriesNoteFieldLabel => 'Nota (opcional)';

  @override
  String get memoriesNoteFieldHint => 'Describe este momento especial…';

  @override
  String get memoriesSaveMemoryButton => 'Guardar recuerdo';

  @override
  String get memoriesEmptyTitle => 'Añade tu primer recuerdo';

  @override
  String get memoriesEmptyBody =>
      'Toca el botón + de arriba para añadir\nuna foto o video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privado y seguro';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Solo tú puedes ver tus recuerdos.';

  @override
  String get memoriesFeatureBackupTitle => 'Copia de seguridad automática';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Tus recuerdos están seguros con nosotros.';

  @override
  String get memoriesFeatureTimelineTitle => 'Línea de tiempo de momentos';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Mira a tu bebé crecer día a día.';

  @override
  String get memoriesSafeFooterTitle => 'Tus recuerdos están seguros';

  @override
  String get memoriesSafeFooterBody =>
      'Mantenemos tus recuerdos privados y seguros.';

  @override
  String get userProfileUpdatedSuccess => '¡Perfil actualizado con éxito!';

  @override
  String get userProfileEditTitle => 'Editar perfil';

  @override
  String get userProfileTapToChangePhoto => 'Toca para cambiar foto';

  @override
  String get userProfileDisplayNameLabel => 'Nombre para mostrar';

  @override
  String get userProfileYourNameHint => 'Tu nombre';

  @override
  String get userProfileEmailLabel => 'Correo';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Guardar cambios';

  @override
  String get userProfileEmptyNameError =>
      'El nombre para mostrar no puede estar vacío';

  @override
  String get userProfileSaveFailedError =>
      'Error al guardar perfil. Inténtalo de nuevo.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Configura primero los detalles del bebé';

  @override
  String get profilePhotoUpdated => 'Foto actualizada';

  @override
  String get profilePhotoUpdateFailed => 'No se pudo actualizar la foto';

  @override
  String get profileMetricWeight => 'Peso';

  @override
  String get profileMetricHeight => 'Altura';

  @override
  String get profileMetricHeadCircumference => 'Circunferencia craneal';

  @override
  String get profileWeightHint => 'ej. 5.2';

  @override
  String get profileHeightHint => 'ej. 62.0';

  @override
  String get profileHeadHint => 'ej. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Actualizar $metric';
  }

  @override
  String get profileSignOutTitle => 'Cerrar sesión';

  @override
  String get profileSignOutConfirmBody => '¿Estás seguro?';

  @override
  String get profileSignOutButton => 'Cerrar sesión';

  @override
  String get profileWeightLabel => 'PESO';

  @override
  String get profileHeightLabel => 'ALTURA';

  @override
  String get profileHeadCircLabel => 'CIRC. CRANEAL';

  @override
  String get profileEditBabyDetails => 'Editar detalles del bebé';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nombre, cumpleaños, medidas';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profileNotificationsSubtitle => 'Alertas y sonidos';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageSubtitle => 'Inglés (EE. UU.)';

  @override
  String get profileSettings => 'Ajustes';

  @override
  String get profileSettingsSubtitle => 'Preferencias generales';

  @override
  String get addReminderScreenTitle => 'Añadir recordatorio';

  @override
  String get addReminderScreenSubtitle => '¿Qué te gustaría añadir?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicina';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Establecer recordatorios de medicina';

  @override
  String get addReminderCategoryFeedTitle => 'Alimentación';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Establecer recordatorios de alimentación';

  @override
  String get addReminderCategorySleepTitle => 'Sueño';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Establecer recordatorios de hora de sueño';

  @override
  String get addReminderCategoryDoctorTitle => 'Cita médica';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Establecer recordatorios de visita al médico';

  @override
  String get addReminderCategoryCustomTitle => 'Personalizado';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Crear un recordatorio personalizado';

  @override
  String get addReminderCategoryCustomDialogTitle =>
      'Recordatorio personalizado';

  @override
  String get addReminderDialogTitle => 'Añadir recordatorio';

  @override
  String get addReminderScheduleTitleLabel => 'Título del programa';

  @override
  String get addReminderTitleRequiredError => 'El título es obligatorio';

  @override
  String get addReminderDateLabel => 'Fecha';

  @override
  String get addReminderTimeLabel => 'Hora';

  @override
  String get addReminderCustomNoteLabel => 'Nota personalizada (opcional)';

  @override
  String get addReminderCustomNoteHint => 'Dar medicina después de comer';

  @override
  String get addReminderRepeatLabel => 'Repetir';

  @override
  String get addReminderRepeatScheduleLabel => 'Programación de repetición';

  @override
  String get addReminderRepeatTypeLabel => 'Tipo de repetición';

  @override
  String get addReminderRepeatNever => 'Nunca';

  @override
  String get addReminderRepeatDaily => 'Diariamente';

  @override
  String get addReminderRepeatWeekly => 'Semanalmente';

  @override
  String get addReminderRepeatMonthly => 'Mensualmente';

  @override
  String get addReminderSaveButton => 'Guardar recordatorio';

  @override
  String get addReminderPastTimeError =>
      'Esa hora ya pasó — elige una hora futura';

  @override
  String get addReminderSavedMessage => 'Recordatorio guardado';

  @override
  String get addReminderSaveFailedError =>
      'No se pudo guardar el recordatorio — revisa tu conexión e inténtalo de nuevo.';

  @override
  String get settingsScreenTitle => 'Ajustes';

  @override
  String get settingsAppBarSubtitle =>
      'Configura diseños, preferencias y cuentas.';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsDarkModeLabel => 'Modo oscuro';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduce la fatiga visual en entornos con poca luz.';

  @override
  String get settingsDarkModeOnToast => 'Modo oscuro activado';

  @override
  String get settingsDarkModeOffToast => 'Modo oscuro desactivado';

  @override
  String get settingsSectionLanguageRegion => 'Idioma y región';

  @override
  String get settingsAppLanguageLabel => 'Idioma de la aplicación';

  @override
  String get settingsAppLanguageSubtitle =>
      'Cambia la localización y formatos regionales.';

  @override
  String get settingsSectionPreferences => 'Preferencias';

  @override
  String get settingsNotificationsLabel => 'Notificaciones';

  @override
  String get settingsNotificationsSubtitle =>
      'Recibe actualizaciones de hitos y configuración.';

  @override
  String get settingsMetricUnitsLabel => 'Unidades métricas';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Mostrar detalles de seguimiento en (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Sobre la aplicación';

  @override
  String get settingsAppVersionLabel => 'Versión de la aplicación';

  @override
  String get settingsAppVersionSubtitle =>
      'Seguimiento de la versión de compilación actual.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Política de privacidad';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cómo manejamos los datos de tu bebé.';

  @override
  String get settingsTermsOfUseLabel => 'Términos de uso';

  @override
  String get settingsTermsOfUseSubtitle => 'Acuerdo de uso aceptable.';

  @override
  String get settingsSectionDangerZone => 'Zona de peligro';

  @override
  String get settingsLogoutLabel => 'Cerrar sesión';

  @override
  String get settingsLogoutSubtitle => 'Cerrar sesión en este dispositivo';

  @override
  String get settingsDeleteAccountLabel => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Eliminar permanentemente los detalles de la cuenta y los registros coincidentes.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Cerrar sesión';

  @override
  String get settingsLogoutDialogBody =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get settingsLogoutButton => 'Cerrar sesión';

  @override
  String get settingsCancelButton => 'Cancelar';

  @override
  String get settingsDeleteAccountDialogTitle => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Esto eliminará permanentemente tu cuenta y todos tus datos. Esta acción no se puede deshacer.';

  @override
  String get settingsDeleteButton => 'Eliminar';

  @override
  String get settingsDeleteAccountFailedError =>
      'No se pudo eliminar la cuenta. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Confirma tu contraseña';

  @override
  String get settingsWrongPasswordError =>
      'Esa contraseña era incorrecta. Inténtalo de nuevo.';

  @override
  String get settingsConfirmPasswordBody =>
      'Ingresa la contraseña de tu cuenta para eliminarla permanentemente.';

  @override
  String get settingsPasswordFieldHint => 'Contraseña';

  @override
  String get settingsOptionsLabel => 'Opciones';

  @override
  String get logsScreenTitle => 'Registros';

  @override
  String get logsScreenSubtitle => 'Todos los registros diarios de tu bebé';

  @override
  String get logsCalendarTab => 'Calendario';

  @override
  String get logsWeeklyTab => 'Semanal';

  @override
  String get logsSummaryFeeding => 'Alimentación';

  @override
  String get logsSummaryMore => 'Más';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/día';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/día';
  }

  @override
  String get logsDailyLogsHeading => 'Registros diarios';

  @override
  String get logsSevenDaysLabel => '7 días';

  @override
  String get logsTodayBadge => 'Hoy';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Cambio de pañal';

  @override
  String get logsKindFeedingBottle => 'Alimentación (Biberón)';

  @override
  String get logsKindSolidFood => 'Alimento sólido';

  @override
  String get logsKindBreastfeedingLeft => 'Lactancia (I)';

  @override
  String get logsKindBreastfeedingRight => 'Lactancia (D)';

  @override
  String get logsEditFailedError =>
      'No se pudo actualizar la entrada. Inténtalo de nuevo.';

  @override
  String get logsEditSavedMessage => 'Hora actualizada';

  @override
  String get logsDeleteConfirmTitle => '¿Eliminar esta entrada?';

  @override
  String get logsDeleteConfirmBody =>
      'Este registro se eliminará de forma permanente. No se puede deshacer.';

  @override
  String get logsDeleteConfirmAction => 'Eliminar';

  @override
  String get logsDeleteFailedError =>
      'No se pudo eliminar la entrada. Inténtalo de nuevo.';

  @override
  String get logsKindGrowth => 'Crecimiento';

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
  String get logsAddNewLogButton => 'Añadir nuevo registro';

  @override
  String get logsEmptyStateForDay => 'Aún no hay registros para este día';

  @override
  String get sleepTrackerTitle => 'Seguimiento de sueño';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Registra y monitorea cada\nventana de sueño del bebé.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Iniciado a las $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Guardando...';

  @override
  String get sleepTrackerStopTracking => 'Detener seguimiento';

  @override
  String get sleepTrackerStartLogging => 'Iniciar registro de sueño';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sueño registrado: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'No se pudo guardar el sueño — revisa tu conexión e inténtalo de nuevo.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Sueño total registrado hoy';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count registros';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Historial de sueño de hoy';

  @override
  String get sleepTrackerNoEntriesToday =>
      'No hay entradas de sueño registradas hoy';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Error al cargar la tubería de sincronización de datos';

  @override
  String get sleepAnalysisTitle => 'Análisis de sueño';

  @override
  String get sleepAnalysisSubtitle => 'Sigue los patrones de sueño de tu bebé';

  @override
  String get sleepAnalysisEmptyTitle => 'Aún no hay datos de sueño';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Registra una siesta para ver tus patrones';

  @override
  String get sleepAnalysisPerDayTitle => 'Sueño por día';

  @override
  String get sleepAnalysisLast7Days => 'Últimos 7 días';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Desglose diario';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Sigue tus patrones de sueño';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Promedio/día';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total de siestas';

  @override
  String get sleepAnalysisLongestLabel => 'Más larga';

  @override
  String get sleepAnalysisTodayLabel => 'Hoy';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestas',
      one: '1 siesta',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'No hay recordatorios sincronizados';

  @override
  String get remindersSyncErrorBody =>
      'Aún puedes añadir recordatorios — toca + para crear uno.';

  @override
  String get remindersRetryButton => 'Reintentar';

  @override
  String get remindersAddReminderButton => 'Añadir recordatorio';

  @override
  String get remindersNextReminderLabel => 'Próximo recordatorio';

  @override
  String get remindersCouldNotMarkDone => 'No se pudo marcar como completado';

  @override
  String get remindersDoneButton => 'Hecho';

  @override
  String get remindersTodaySectionTitle => 'Hoy';

  @override
  String get remindersEmptyStateTitle => 'Aún no hay recordatorios';

  @override
  String get remindersEmptyStateBody =>
      'Añade alimentación, sueño, medicinas y visitas al médico';

  @override
  String get remindersAddFirstReminderButton => 'Añadir tu primer recordatorio';

  @override
  String get remindersCouldNotUpdate => 'No se pudo actualizar el recordatorio';

  @override
  String get remindersUpcomingScheduleHeading => 'Próximo programa';

  @override
  String get remindersCompletedTasksHeading => 'Tareas completadas';

  @override
  String get remindersDeleteDialogTitle => '¿Eliminar recordatorio?';

  @override
  String get remindersDeleteButton => 'Eliminar';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hoy • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Mañana • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Tabla de dieta del bebé';

  @override
  String get dietChartAppBarSubtitle => 'Comidas saludables para cada etapa';

  @override
  String get dietChartStage0To4Label => '0–4 meses';

  @override
  String get dietChartStage0To4Title => 'Solo leche';

  @override
  String get dietChartStage0To4Feed1 => 'Leche materna a demanda';

  @override
  String get dietChartStage0To4Feed2 => 'Fórmula a demanda';

  @override
  String get dietChartStage0To4Feed3 => 'Alimentar 8 a 12 veces en 24 horas';

  @override
  String get dietChartStage0To4Tip =>
      'Los recién nacidos tienen estómagos pequeños. Las tomas frecuentes les ayudan a crecer y estar satisfechos.';

  @override
  String get dietChartStage4To6Label => '4–6 meses';

  @override
  String get dietChartStage4To6Title => 'Observa la preparación\npara sólidos';

  @override
  String get dietChartStage4To6Feed1 =>
      'La leche materna o fórmula sigue siendo el alimento principal';

  @override
  String get dietChartStage4To6Feed2 =>
      'Puedes empezar a introducir alimentos de un solo ingrediente';

  @override
  String get dietChartStage4To6Feed3 =>
      'Ofrece pequeñas cantidades, 1 a 2 veces al día';

  @override
  String get dietChartStage4To6AvoidCereals =>
      'Cereales antes de estar preparado';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Leche de vaca';

  @override
  String get dietChartStage4To6Tip =>
      'Busca señales: buen control de cabeza, se sienta con apoyo, muestra interés por la comida.';

  @override
  String get dietChartStage6To8Label => '6–8 meses';

  @override
  String get dietChartStage6To8Title => 'Empieza los primeros alimentos';

  @override
  String get dietChartStage6To8Feed1 => 'Frutas y verduras machacadas';

  @override
  String get dietChartStage6To8Feed2 =>
      'Alimentos ricos en hierro como lentejas o cereales';

  @override
  String get dietChartStage6To8Feed3 => 'Continúa con leche materna o fórmula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduce un alimento a la vez y espera 3 días antes de probar otro.';

  @override
  String get dietChartStage8To12Label => '8–12 meses';

  @override
  String get dietChartStage8To12Title => 'Alimentos para comer con las manos';

  @override
  String get dietChartStage8To12Feed1 =>
      'Alimentos blandos para comer con las manos';

  @override
  String get dietChartStage8To12Feed2 => 'Huevos, yogur, queso paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Comida familiar sin especias';

  @override
  String get dietChartStage8To12Tip =>
      'Fomenta que el bebé coma solo para mejorar sus habilidades motoras.';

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
  String get dietChartAvoidWater => 'Agua';

  @override
  String get dietChartAvoidJuice => 'Jugo';

  @override
  String get dietChartAvoidSolids => 'Sólidos';

  @override
  String get dietChartAvoidHoney => 'Miel';

  @override
  String get dietChartAvoidSalt => 'Sal';

  @override
  String get dietChartAvoidSugar => 'Azúcar';

  @override
  String get dietChartAvoidWholeNuts => 'Frutos secos enteros';

  @override
  String get dietChartAvoidPopcorn => 'Palomitas de maíz';

  @override
  String get dietChartAvoidWholeGrapes => 'Uvas enteras';

  @override
  String get dietChartAvoidHardFoods => 'Alimentos duros';

  @override
  String get dietChartMealPlannerTitle => 'Planificador de comidas';

  @override
  String get dietChartMealPlannerSubtitle => 'Planifica comidas y alimentación';

  @override
  String get dietChartToggleDaily => 'Diario';

  @override
  String get dietChartToggleWeekly => 'Semanal';

  @override
  String get dietChartColumnTime => 'Hora';

  @override
  String get dietChartColumnMeal => 'Comida';

  @override
  String get dietChartColumnFood => 'Alimento';

  @override
  String get dietChartColumnQuantity => 'Cantidad';

  @override
  String get dietChartColumnAction => 'Acción';

  @override
  String get dietChartAddMealButton => 'Añadir comida';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Desayuno';

  @override
  String get dietChartMealSnack => 'Merienda';

  @override
  String get dietChartMealLunch => 'Almuerzo';

  @override
  String get dietChartMealDinner => 'Cena';

  @override
  String get dietChartFoodBananaPuree => 'Puré de plátano';

  @override
  String get dietChartFoodApplePuree => 'Puré de manzana';

  @override
  String get dietChartFoodRiceCereal => 'Cereal de arroz';

  @override
  String get dietChartFoodPearPuree => 'Puré de pera';

  @override
  String get dietChartFoodMashedVegetables => 'Verduras machacadas';

  @override
  String get dietChartQty2Tbsp => '2 cucharadas';

  @override
  String get dietChartQty3Tbsp => '3 cucharadas';

  @override
  String get dietChartAddMealTitle => 'Añadir comida';

  @override
  String get dietChartEditMealTitle => 'Editar comida';

  @override
  String get dietChartTimeFieldLabel => 'Hora (ej. 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Comida (ej. Merienda)';

  @override
  String get dietChartFoodFieldLabel => 'Alimento';

  @override
  String get dietChartQuantityFieldLabel => 'Cantidad';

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
      'La franja de color muestra los percentiles 15 a 85 de los Patrones de Crecimiento Infantil de la OMS (2006): la mayoría de los bebés se encuentran dentro de ella. Es una herramienta de seguimiento, no un diagnóstico: tu pediatra es la mejor guía para el crecimiento de tu bebé.';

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
  String get dietChartDefaultMealName => 'Comida';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Eliminado $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Deshacer';

  @override
  String get dietChartNowBadge => 'AHORA';

  @override
  String get dietChartWhatToFeedLabel => 'Qué alimentar';

  @override
  String get dietChartAvoidLabel => 'Evitar';

  @override
  String get dietChartUniqueBabyTitle => 'Cada bebé es único';

  @override
  String get dietChartUniqueBabyBody =>
      'Sigue las señales de tu bebé y consulta a tu pediatra.';

  @override
  String get soundsAppBarTitle => 'Sonidos y canciones de cuna';

  @override
  String get soundsAppBarSubtitle => 'Calma a tu bebé. Suavemente.';

  @override
  String get soundsTabAllSounds => 'Todos los sonidos';

  @override
  String get soundsTabFavorites => 'Favoritos';

  @override
  String get soundsNoFavoritesYet => 'Aún no hay favoritos añadidos.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'No se pudo reproducir $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Audio ambiental';

  @override
  String get soundsSleepTimerLabel => 'Temporizador de sueño';

  @override
  String get soundsSleepChipOff => 'Apagado';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Detener';

  @override
  String get soundNameAbcdSong => 'Canción del ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Canción de cuna de Brahms';

  @override
  String get soundNameCalmingRain => 'Lluvia relajante';

  @override
  String get soundNameHeadShoulders => 'Cabeza, hombros';

  @override
  String get soundNameHeartbeat => 'Latido del corazón';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Tarareo';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'La Araña Pequeñita';

  @override
  String get soundNameLowPinkNoise => 'Ruido rosa bajo';

  @override
  String get soundNameLullaby => 'Canción de cuna';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Lluvia de paz y relajación';

  @override
  String get soundNameRockABye => 'Duérmete Niño (Rock-a-bye Baby)';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Ruido marrón suave';

  @override
  String get soundNameSoftLullabySpanish => 'Canción de cuna suave (español)';

  @override
  String get soundNameSoothingOceanWaves => 'Olas del océano relajantes';

  @override
  String get soundNameTheForestIsDreaming => 'El bosque está soñando';

  @override
  String get soundNameTwinkleTwinkle => 'Estrellita Dónde Estás';

  @override
  String get soundNameWheelsOnTheBus => 'Las Ruedas del Autobús';

  @override
  String get soundNameWhiteNoise => 'Ruido blanco';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Demasiado corto para registrar — sueño descartado';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sueño registrado · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'iniciado a las $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'ventana pasada — ofrece sueño ahora';

  @override
  String get sleepPredictionSleepingNowLabel => 'DURMIENDO AHORA';

  @override
  String get sleepPredictionBedtimeLabel => 'HORA DE DORMIR';

  @override
  String get sleepPredictionNextNapLabel => 'PRÓXIMA SIESTA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'en $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Mejor ventana: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Programa de sueño';

  @override
  String get sleepPredictionLearningEllipsis => 'Aprendiendo…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence de confianza';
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
      'Es una orientación, no un consejo médico. Cada bebé es diferente: sigue las señales de tu bebé y consulta con tu pediatra si te preocupa el sueño.';

  @override
  String get sleepConfidenceHighBadge => 'Confianza alta';

  @override
  String get sleepConfidenceMediumBadge => 'Confianza media';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Próxima siesta: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Hora de dormir: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'La siesta se acerca 😴';

  @override
  String get sleepReminderBedtimeTitle => 'La hora de dormir se acerca 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'La ventana de sueño del bebé se abre hacia las $time: empieza a calmar el ambiente.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Durmiendo ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min ventana de vigilia (personalizada)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min ventana de vigilia';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Última vigilia';

  @override
  String get sleepPredictionCompletedLabel => 'Completado';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Hora de dormir';

  @override
  String get sleepPredictionNextNapTileTitle => 'Próxima siesta';

  @override
  String get sleepPredictionNowLabel => 'Ahora';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'En $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Siesta siguiente';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimado';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basado en normas de edad por ahora — registra siestas durante 3–5 días y esta predicción se personalizará para tu bebé.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Trata esto como un pronóstico del tiempo — observa también las señales de sueño: frotarse los ojos, bostezar, desconectarse.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Tiempo de vigilia';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Durmiendo — temporizador de vigilia pausado';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min de $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'El bebé está durmiendo — toca Detener abajo cuando despierte';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Registra un sueño para empezar a seguir el tiempo de vigilia';

  @override
  String get sleepPredictionStatusOvertired =>
      'Pasada la ventana — el bebé puede estar sobrecansado';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'El bebé puede tener sueño pronto';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'El bebé debería estar cómodamente despierto';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Línea de tiempo de hoy';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Aún no hay sueño registrado hoy — inicia una siesta para construir tu línea de tiempo.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Siesta $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Despierto';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Próxima siesta (predicha)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Observa si bosteza, se frota los ojos o está irritable — la señal real es el bebé, no el reloj.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Registra más siestas para mejorar la precisión';

  @override
  String get sleepPredictionLogASleepButton => 'Registrar un sueño';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Durmiendo ${minutes}m — toca para detener y registrar';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Iniciar sueño ahora';

  @override
  String get sleepPredictionSomethingWentWrong => 'Algo salió mal';

  @override
  String get bfScreenTitle => 'Lactancia materna';

  @override
  String get bfSessionInProgress => 'Sesión en progreso...';

  @override
  String get bfTrackNursingSessions => 'Sigue las sesiones de lactancia.';

  @override
  String get bfLogAndStopButton => 'Registrar y detener';

  @override
  String get bfStartSessionButton => 'Iniciar sesión';

  @override
  String get bfSelectSideLabel => 'Seleccionar lado';

  @override
  String get bfSideLeft => 'Izquierda';

  @override
  String get bfSideRight => 'Derecha';

  @override
  String get bfSideBoth => 'Ambos';

  @override
  String get bfAddNotesHint => 'Añadir notas...';

  @override
  String get bfTodaysSessionsHeading => 'Sesiones de hoy';

  @override
  String bfSideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Error al cargar';

  @override
  String get bfSaveError =>
      'No se pudo guardar — revisa tu conexión e inténtalo de nuevo.';

  @override
  String get mythBustersTitle => 'Cazadores de mitos';

  @override
  String get mythBustersSubtitle => 'Toca un mito para revelar la verdad.';

  @override
  String get mythBustersMythBadge => 'MITO';

  @override
  String get mythBustersFactBadge => 'HECHO';

  @override
  String get mythCategoryFeeding => 'Alimentación';

  @override
  String get mythCategoryCrying => 'Llanto';

  @override
  String get mythCategorySleep => 'Sueño';

  @override
  String get mythCategoryHealth => 'Salud';

  @override
  String get mythCategoryDevelopment => 'Desarrollo';

  @override
  String get mythBuster1Myth =>
      'A los bebés se les debe dar miel para calmar los cólicos o por sabor.';

  @override
  String get mythBuster1Fact =>
      'NUNCA se debe dar miel a bebés menores de 12 meses. Puede contener esporas de Clostridium botulinum que causan botulismo infantil, una enfermedad paralítica potencialmente mortal. El intestino del bebé no puede prevenir la germinación de esporas como el de un adulto.';

  @override
  String get mythBuster2Myth =>
      'Dar agua ayuda a mantener al bebé hidratado, especialmente en climas cálidos.';

  @override
  String get mythBuster2Fact =>
      'Los bebés menores de 6 meses obtienen toda la hidratación que necesitan de la leche materna o fórmula, que es 87–88% agua. Dar agua extra diluye el sodio en la sangre (hiponatremia) y puede causar convulsiones. También reduce la ingesta y producción de leche.';

  @override
  String get mythBuster3Myth =>
      'Los bebés alimentados con fórmula duermen más y mejor que los bebés amamantados.';

  @override
  String get mythBuster3Fact =>
      'Los estudios muestran que los bebés alimentados con fórmula pueden tener periodos de sueño ligeramente más largos al principio, pero esto no se traduce en mejores resultados de sueño general. Los bebés amamantados despiertan con más frecuencia porque la leche materna se digiere más rápido — esto es biológicamente normal y protector.';

  @override
  String get mythBuster4Myth =>
      'Dejar que tu bebé llore hasta dormirse desde el nacimiento enseña independencia.';

  @override
  String get mythBuster4Fact =>
      'Los recién nacidos son neurológicamente incapaces de calmarse a sí mismos antes de los 4–6 meses. Responder rápidamente al llanto infantil construye un apego seguro y regulación emocional. La investigación muestra que la crianza receptiva en la infancia NO produce niños dependientes.';

  @override
  String get mythBuster5Myth => 'Si tu bebé está llorando, debe tener hambre.';

  @override
  String get mythBuster5Fact =>
      'El hambre es solo una razón por la que los bebés lloran. Otras incluyen sobrecansancio, sobreestimulación, gases atrapados, incomodidad por temperatura, pañal mojado, necesidad de contacto o dolor. Usar una lista de verificación de alimentación antes de ofrecer cada toma evita la sobrealimentación.';

  @override
  String get mythBuster6Myth =>
      'Los bebés deberían dormir toda la noche a los 3 meses.';

  @override
  String get mythBuster6Fact =>
      'Despertar por la noche es biológicamente normal para los bebés durante el primer año y más allá. Despertar frecuentemente apoya la lactancia, permite a los padres revisar al bebé y puede ser protector contra el SMSL. \"Dormir toda la noche\" está definido culturalmente, no es un hito del desarrollo.';

  @override
  String get mythBuster7Myth =>
      'Un baño caliente antes de dormir siempre hará que tu bebé duerma.';

  @override
  String get mythBuster7Fact =>
      'El baño provoca un aumento y luego una caída rápida en la temperatura corporal que promueve el sueño en algunos bebés, pero puede estimular a otros. Observa a tu bebé — si los baños los energizan, mueve la hora del baño a la mañana.';

  @override
  String get mythBuster8Myth => 'La dentición causa fiebre alta y diarrea.';

  @override
  String get mythBuster8Fact =>
      'La dentición puede causar babeo leve, dolor de encías y un ligero aumento de temperatura (por debajo de 38°C). Una fiebre superior a 38°C y la diarrea no son causadas por la dentición — indican infección y requieren evaluación médica. Usar la dentición como explicación general puede retrasar el diagnóstico.';

  @override
  String get mythBuster9Myth =>
      'Poner kajal (kohl) en o alrededor de los ojos del bebé es tradicional y seguro.';

  @override
  String get mythBuster9Fact =>
      'El kajal/surma comercial contiene plomo, que se absorbe directamente a través de la mucosa ocular y la piel. La exposición al plomo causa daño neurológico irreversible y retrasos en el desarrollo. Ninguna cantidad de plomo es segura para un bebé. Esta práctica, aunque bien intencionada, plantea graves riesgos para la salud.';

  @override
  String get mythBuster10Myth =>
      'Los andadores ayudan a los bebés a aprender a caminar más rápido.';

  @override
  String get mythBuster10Fact =>
      'Múltiples estudios muestran que los andadores en realidad RETRASAN caminar hasta 3–4 semanas. Permiten que los bebés se muevan sin desarrollar la fuerza central y de piernas necesaria para caminar de forma independiente. También son la causa principal de lesiones por caídas en escaleras y están prohibidos en Canadá. Elige un centro de actividades estacionario en su lugar.';

  @override
  String get mythBuster11Myth =>
      'Exponer a un bebé a dos idiomas los confunde y retrasa el habla.';

  @override
  String get mythBuster11Fact =>
      'La investigación muestra consistentemente que la exposición bilingüe no causa retraso en el lenguaje. Los bebés bilingües pueden mezclar idiomas brevemente (cambio de código), lo cual es una señal de competencia, no de confusión. Desarrollan el mismo vocabulario total en ambos idiomas que sus pares monolingües.';

  @override
  String get mythBuster12Myth =>
      'Masajear a un bebé con aceite estira las extremidades y los hace más fuertes.';

  @override
  String get mythBuster12Fact =>
      'El masaje suave para bebés con aceite de coco o sésamo es beneficioso para el vínculo, la hidratación de la piel y el aumento de peso en bebés prematuros. Sin embargo, estirar o doblar las extremidades a la fuerza — una práctica a veces llamada malish — puede causar fracturas, lesiones articulares y dolor. El masaje siempre debe ser suave y seguir las señales del bebé.';

  @override
  String get mythBuster13Myth =>
      'El calostro (la primera leche espesa y amarilla) está sucio y debe desecharse.';

  @override
  String get mythBuster13Fact =>
      'El calostro es la alimentación más valiosa de la vida de un bebé — a menudo llamado \"oro líquido\". Está lleno de anticuerpos, proteínas y glóbulos blancos que recubren el intestino del recién nacido y protegen contra infecciones. Desecharlo priva al bebé de su primera inmunización. Alimenta con calostro dentro de la primera hora de nacimiento siempre que sea posible.';

  @override
  String get mythBuster14Myth =>
      'Dar agua con azúcar, agua con miel o janam ghutti a un recién nacido es una tradición saludable.';

  @override
  String get mythBuster14Fact =>
      'Las alimentaciones pre-lactancia (cualquier cosa antes de la leche materna) aumentan el riesgo de infección, interfieren con la lactancia y pueden causar peligrosas oscilaciones de azúcar en sangre. La OMS y la IAP recomiendan absolutamente nada más que leche materna (o fórmula prescrita) durante los primeros 6 meses. La miel adicionalmente conlleva riesgo de botulismo por debajo de los 12 meses.';

  @override
  String get mythBuster15Myth =>
      'Empezar con sólidos temprano ayuda al bebé a dormir toda la noche.';

  @override
  String get mythBuster15Fact =>
      'Los estudios controlados muestran que añadir cereales o sólidos antes de los 6 meses NO mejora el sueño nocturno — despertar por la noche es impulsado por el desarrollo, no solo por el hambre. Los sólidos tempranos aumentan el riesgo de malestar estomacal, alergias y reducción de la ingesta de leche. Empieza los sólidos alrededor de los 6 meses cuando el bebé muestre señales de preparación.';

  @override
  String get mythBuster16Myth =>
      'Afeitar la cabeza del bebé hace que el cabello crezca más grueso y fuerte.';

  @override
  String get mythBuster16Fact =>
      'El grosor del cabello está determinado por la genética y los folículos debajo de la piel — afeitar no puede cambiarlo. El cabello del recién nacido se desprende naturalmente y se reemplaza en el primer año independientemente. La ceremonia mundan es una tradición cultural significativa, pero no tiene efecto en la calidad futura del cabello, por lo que no hay razón médica para hacerlo.';

  @override
  String get mythBuster17Myth =>
      'Un bebé con fiebre debe estar bien abrigado para \"sudarla\".';

  @override
  String get mythBuster17Fact =>
      'Abrigarse un bebé con fiebre atrapa el calor y empuja la temperatura más alto — peligroso en bebés. Viste a un bebé con fiebre con ropa ligera, mantén la habitación cómoda, ofrece tomas extra y usa dosis de paracetamol aprobadas por el médico. Cualquier fiebre ≥38°C por debajo de los 3 meses necesita un médico inmediatamente.';

  @override
  String get mythBuster18Myth =>
      'El talco mantiene al bebé seco y previene erupciones.';

  @override
  String get mythBuster18Fact =>
      'Las partículas de talco inhaladas pueden dañar gravemente los pulmones del bebé, y el polvo hace poco para prevenir la erupción del pañal. La guía pediátrica ahora aconseja no usar polvos sueltos en absoluto. Para la prevención de erupciones, usa cambios rápidos, secado suave y una crema de barrera de óxido de zinc en su lugar.';

  @override
  String get mythBuster19Myth => 'Sostener a tu bebé demasiado lo malcriará.';

  @override
  String get mythBuster19Fact =>
      'No puedes malcriar a un bebé con contacto. Sostenerlo de manera receptiva en los primeros meses reduce las hormonas del estrés, apoya el desarrollo cerebral, mejora la alimentación y construye un apego seguro. Los bebés que son sostenidos y respondidos de manera confiable en realidad se convierten en niños pequeños MÁS independientes, no menos.';

  @override
  String get mythBuster20Myth =>
      'Dejar que un bebé se pare o rebote en tu regazo causa piernas arqueadas.';

  @override
  String get mythBuster20Fact =>
      'El arqueamiento leve de las piernas es normal en todos los bebés y se endereza naturalmente a los 2–3 años. Estar de pie con apoyo y rebotar no dobla los huesos — fortalece los músculos de las piernas y es una parte saludable del desarrollo motor. El arqueamiento persistente o que empeora después de los 2 años es lo que merece una revisión médica.';

  @override
  String get historyScreenTitle => 'Historial';

  @override
  String get historyScreenSubtitle => 'Todas tus actividades registradas';

  @override
  String get historyDateToday => 'Hoy';

  @override
  String get historyDateYesterday => 'Ayer';

  @override
  String get historyNoEntriesYet => 'Aún no hay entradas';

  @override
  String get historyStartTrackingPrompt =>
      'Empieza a registrar para ver la actividad aquí';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Error al cargar el historial';

  @override
  String get historyRetryButton => 'Reintentar';

  @override
  String get historyTypeFeed => 'Alimentación';

  @override
  String get historyTypeBreastfeed => 'Lactancia';

  @override
  String get historyTypeBreastLeft => 'Pecho (I)';

  @override
  String get historyTypeBreastRight => 'Pecho (D)';

  @override
  String get historyTypeBottle => 'Biberón';

  @override
  String get historyTypeSolidFood => 'Alimento sólido';

  @override
  String get historyTypePump => 'Extractor';

  @override
  String get historyTypeDiaper => 'Pañal';

  @override
  String get historyTypeSleep => 'Sueño';

  @override
  String get historyTypeWater => 'Agua';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Crecimiento';

  @override
  String get historyTypeActivity => 'Actividad';

  @override
  String historyMlBottle(String ml) {
    return 'Biberón de ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Alimento sólido';

  @override
  String get historyLeftSide => 'Lado izquierdo';

  @override
  String get historyRightSide => 'Lado derecho';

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
  String get historySleepSession => 'Sesión de sueño';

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
    return '$celsius°C — Fiebre';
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
  String get helpTipsAppBarTitle => 'Ayuda y consejos';

  @override
  String get helpTipsAppBarSubtitle =>
      'Orientación suave para los\nprimeros 12 meses.';

  @override
  String get helpTipsSearchHint => 'Buscar consejos...';

  @override
  String get helpTipsCategoryAll => 'Todos';

  @override
  String get helpTipsCategoryFeeding => 'Alimentación';

  @override
  String get helpTipsCategorySleep => 'Sueño';

  @override
  String get helpTipsCategoryCrying => 'Llanto';

  @override
  String get helpTipsCategoryGrowth => 'Crecimiento';

  @override
  String get helpTipsCategoryCare => 'Cuidado';

  @override
  String get helpTipsMostPopularSectionTitle => 'Más popular';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Esenciales para el sueño';

  @override
  String get helpTipsViewAllLink => 'Ver todo ›';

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
      'Orientación general solamente — sigue siempre el consejo de tu pediatra.';

  @override
  String get helpTipsCard1Title => 'Hora de comer y qué alimentar';

  @override
  String get helpTipsCard1Subtitle =>
      'Alimentación basada en hitos de 0 a 12 meses.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 meses: solo leche materna o fórmula — no se necesita agua, jugo ni sólidos.';

  @override
  String get helpTipsCard1Point2 =>
      'Los recién nacidos se alimentan 8–12 veces al día; alimenta a demanda, no por el reloj.';

  @override
  String get helpTipsCard1Point3 =>
      'Alrededor de los 6 meses: empieza los sólidos cuando el bebé se siente con apoyo y muestre interés por la comida.';

  @override
  String get helpTipsCard1Point4 =>
      'Primeros alimentos: purés ricos en hierro como cereales fortificados, lentejas, verduras machacadas.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 meses: 2–3 comidas sólidas pequeñas al día junto con tomas de leche.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 meses: alimentos blandos para comer con las manos; deja que el bebé coma solo para desarrollar habilidades.';

  @override
  String get helpTipsCard1Point7 =>
      'Evita la miel antes del año y la sal o azúcar añadida en la comida del bebé.';

  @override
  String get helpTipsCard2Title => 'Alergias y alimentos alergénicos';

  @override
  String get helpTipsCard2Subtitle =>
      'Introduciendo cacahuete, huevo, lácteos de forma segura.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduce alérgenos (cacahuete, huevo, lácteos, trigo, pescado) uno a la vez desde los ~6 meses.';

  @override
  String get helpTipsCard2Point2 =>
      'La introducción temprana es protectora — retrasar NO previene la alergia.';

  @override
  String get helpTipsCard2Point3 =>
      'Ofrece una pequeña cantidad por la mañana para que puedas observar reacciones durante el día.';

  @override
  String get helpTipsCard2Point4 =>
      'Espera 2–3 días antes de añadir otro alérgeno nuevo.';

  @override
  String get helpTipsCard2Point5 =>
      'Signos de reacción leve: erupción alrededor de la boca, urticaria, vómitos — llama a tu médico.';

  @override
  String get helpTipsCard2Point6 =>
      'Dificultad para respirar, hinchazón de cara/lengua o flacidez = emergencia, busca ayuda inmediatamente.';

  @override
  String get helpTipsCard2Point7 =>
      'Sigue ofreciendo alérgenos tolerados regularmente para mantener la tolerancia.';

  @override
  String get helpTipsCard3Title => 'Ayuda con la lactancia';

  @override
  String get helpTipsCard3Subtitle =>
      'Agarre, suministro, extracción, destete.';

  @override
  String get helpTipsCard3Point1 =>
      'Un buen agarre: boca del bebé bien abierta, barbilla tocando el pecho, más areola visible sobre el labio superior.';

  @override
  String get helpTipsCard3Point2 =>
      'La alimentación no debería ser dolorosa — el dolor persistente suele significar un agarre superficial.';

  @override
  String get helpTipsCard3Point3 =>
      'El suministro funciona a demanda: cuanto más se alimenta el bebé (o más extraigas), más leche produces.';

  @override
  String get helpTipsCard3Point4 =>
      'Espera alimentación en racimo por las noches y durante los brotes de crecimiento — es normal, no es bajo suministro.';

  @override
  String get helpTipsCard3Point5 =>
      'Suficientes pañales mojados (6+ al día después del día 5) es la mejor señal de que el bebé está recibiendo suficiente.';

  @override
  String get helpTipsCard3Point6 =>
      'Almacena leche extraída: ~4 horas a temperatura ambiente, 4 días en nevera, 6 meses en congelador.';

  @override
  String get helpTipsCard3Point7 =>
      'Desteta gradualmente — elimina una toma cada pocos días para evitar la congestión.';

  @override
  String get helpTipsCard4Title => 'Alimentación con fórmula';

  @override
  String get helpTipsCard4Subtitle =>
      'Elegir, mezclar, almacenar, biberón a ritmo.';

  @override
  String get helpTipsCard4Point1 =>
      'Cualquier fórmula infantil fortificada con hierro que le siente bien a tu bebé está bien — caro ≠ mejor.';

  @override
  String get helpTipsCard4Point2 =>
      'Sigue siempre la proporción exacta de agua a polvo de la lata; nunca diluyas ni concentres.';

  @override
  String get helpTipsCard4Point3 =>
      'Usa agua segura; para bebés pequeños hierve y enfría el agua donde se recomiende.';

  @override
  String get helpTipsCard4Point4 =>
      'Desecha la fórmula dejada a temperatura ambiente por más de 1 hora después de que empiece una toma.';

  @override
  String get helpTipsCard4Point5 =>
      'Los biberones preparados duran hasta 24 horas en la nevera — nunca recalientes dos veces.';

  @override
  String get helpTipsCard4Point6 =>
      'Prueba la alimentación con biberón a ritmo: sostén al bebé erguido, biberón horizontal, deja que el bebé haga pausas.';

  @override
  String get helpTipsCard4Point7 =>
      'Cambiar de marca rara vez soluciona la irritabilidad — habla con tu médico antes de cambiar.';

  @override
  String get helpTipsCard5Title => 'Sueño – Programas y sueño seguro';

  @override
  String get helpTipsCard5Subtitle =>
      'Horas por edad, siestas, despertar nocturno, ABCs del sueño seguro.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC del sueño seguro: Solo, boca Arriba, en una Cuna — cada sueño, cada vez.';

  @override
  String get helpTipsCard5Point2 =>
      'Mantén la cuna despejada: sin almohadas, mantas, protectores o juguetes blandos en el primer año.';

  @override
  String get helpTipsCard5Point3 =>
      'Los recién nacidos duermen 14–17h en periodos cortos; a los 6 meses muchos hacen noches más largas.';

  @override
  String get helpTipsCard5Point4 =>
      'Observa las ventanas de vigilia, no el reloj — un bebé sobrecansado lucha más contra el sueño.';

  @override
  String get helpTipsCard5Point5 =>
      'Una rutina corta y consistente antes de dormir (baño, alimentación, canción) señala que el sueño viene.';

  @override
  String get helpTipsCard5Point6 =>
      'Los despertares nocturnos son normales hasta bien entrado el primer año — se reducen gradualmente.';

  @override
  String get helpTipsCard5Point7 =>
      'Comparte habitación (no cama) durante al menos los primeros 6 meses.';

  @override
  String get helpTipsCard6Title => 'Entendiendo los llantos';

  @override
  String get helpTipsCard6Subtitle => 'Tipos de llanto y cómo calmar.';

  @override
  String get helpTipsCard6Point1 =>
      'Los llantos de hambre son rítmicos y aumentan; los llantos de dolor son repentinos y agudos.';

  @override
  String get helpTipsCard6Point2 =>
      'Ejecuta la lista de verificación: hambre → pañal → cansado → demasiado calor/frío → necesita consuelo.';

  @override
  String get helpTipsCard6Point3 =>
      'Las 5 S calman a la mayoría de los bebés: envolver (swaddle), posición lateral/estómago, shush, balanceo (swing), succión (suck).';

  @override
  String get helpTipsCard6Point4 =>
      'El llanto de la \"hora bruja\" de la tarde alcanza su punto máximo alrededor de las 6 semanas y disminuye a los 3–4 meses.';

  @override
  String get helpTipsCard6Point5 =>
      'Cólico = 3+ horas de llanto, 3+ días a la semana en un bebé sano — pasa, no es tu culpa.';

  @override
  String get helpTipsCard6Point6 =>
      'Está bien dejar al bebé en un lugar seguro y tomarse un respiro de 5 minutos.';

  @override
  String get helpTipsCard6Point7 =>
      '¿El llanto suena inusual, débil o con fiebre? Contacta a tu pediatra.';

  @override
  String get helpTipsCard7Title => 'Hitos de crecimiento';

  @override
  String get helpTipsCard7Subtitle =>
      'Objetivos de peso, altura, circunferencia craneal.';

  @override
  String get helpTipsCard7Point1 =>
      'La mayoría de los bebés recuperan su peso al nacer a las 2 semanas y lo duplican a los ~5 meses.';

  @override
  String get helpTipsCard7Point2 =>
      'Seguir SU PROPIA curva de crecimiento importa más que cualquier número único.';

  @override
  String get helpTipsCard7Point3 =>
      'Registra peso, longitud y circunferencia craneal en cada chequeo.';

  @override
  String get helpTipsCard7Point4 =>
      'Los grandes saltos ocurren alrededor de los brotes de crecimiento: ~3 semanas, 6 semanas, 3 meses, 6 meses.';

  @override
  String get helpTipsCard7Point5 =>
      'Los rangos de hitos son amplios — gatear en cualquier momento entre 6–11 meses es normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Registra las medidas en el Seguimiento para ver la curva a lo largo del tiempo.';

  @override
  String get helpTipsCard7Point7 =>
      '¿Cruzando dos líneas de percentil hacia arriba o abajo? Vale la pena discutirlo con tu médico.';

  @override
  String get helpTipsCard8Title => 'Dentición';

  @override
  String get helpTipsCard8Subtitle =>
      'Señales, alivio y lo que NO es dentición.';

  @override
  String get helpTipsCard8Point1 =>
      'El primer diente suele aparecer entre los 4–10 meses (rango normal enorme).';

  @override
  String get helpTipsCard8Point2 =>
      'Señales reales: babeo, masticar todo, encías hinchadas, irritabilidad leve.';

  @override
  String get helpTipsCard8Point3 =>
      'NO es dentición: fiebre alta, diarrea, erupción — ve a un médico por eso.';

  @override
  String get helpTipsCard8Point4 =>
      'Calma con un mordedor frío (no congelado) o un paño limpio y frío para masticar.';

  @override
  String get helpTipsCard8Point5 =>
      'Evita geles/collares de dentición — conllevan riesgos reales y poco beneficio.';

  @override
  String get helpTipsCard8Point6 =>
      'Empieza a cepillar desde el primer diente con una mancha de pasta de dientes con flúor del tamaño de un grano de arroz.';

  @override
  String get helpTipsCard9Title => 'Baño y cuidado de la piel';

  @override
  String get helpTipsCard9Subtitle =>
      'Frecuencia de baño, cuidado del cordón, piel seca.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 baños a la semana es suficiente para bebés pequeños — los baños diarios secan la piel.';

  @override
  String get helpTipsCard9Point2 =>
      'Baña con esponja hasta que el muñón del cordón se caiga (1–3 semanas); mantén el muñón seco.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura del agua ~37–38°C — prueba siempre con tu muñeca o codo primero.';

  @override
  String get helpTipsCard9Point4 =>
      'Nunca dejes al bebé desatendido en el agua, ni siquiera por un momento.';

  @override
  String get helpTipsCard9Point5 =>
      'Una crema hidratante sin fragancia después de los baños ayuda a la piel seca o escamosa.';

  @override
  String get helpTipsCard9Point6 =>
      'El acné del bebé y la costra láctea leve son normales y desaparecen por sí solos.';

  @override
  String get helpTipsCard10Title => 'Conceptos básicos de pañales';

  @override
  String get helpTipsCard10Subtitle =>
      'Frecuencia de cambio, prevención de erupciones y cuidado.';

  @override
  String get helpTipsCard10Point1 =>
      'Espera 6–10 cambios de pañal al día en las semanas de recién nacido.';

  @override
  String get helpTipsCard10Point2 =>
      'Cambia poco después de cada caca; durante la noche, un cambio en la hora de alimentación es suficiente a menos que esté sucio.';

  @override
  String get helpTipsCard10Point3 =>
      'Previene erupciones: cambia rápidamente, seca con palmaditas y da algo de tiempo diario sin pañal.';

  @override
  String get helpTipsCard10Point4 =>
      'Una crema de barrera espesa de óxido de zinc ante la primera señal de enrojecimiento funciona mejor.';

  @override
  String get helpTipsCard10Point5 =>
      'Una erupción que es de color rojo brillante, con ampollas o dura 3+ días necesita la mirada de un médico.';

  @override
  String get helpTipsCard10Point6 =>
      'Limpia de adelante hacia atrás, especialmente para niñas.';

  @override
  String get helpTipsCard11Title => 'Tiempo boca abajo y juego';

  @override
  String get helpTipsCard11Subtitle =>
      'Construyendo cuellos fuertes y cerebros felices.';

  @override
  String get helpTipsCard11Point1 =>
      'Empieza el tiempo boca abajo desde el primer día: 2–3 minutos, unas pocas veces al día, siempre despierto y vigilado.';

  @override
  String get helpTipsCard11Point2 =>
      'Construye hasta 15–30 minutos totales al día a los 2–3 meses.';

  @override
  String get helpTipsCard11Point3 =>
      '¿El bebé lo odia? Prueba el tiempo boca abajo pecho con pecho o una toalla enrollada bajo los brazos.';

  @override
  String get helpTipsCard11Point4 =>
      'Hablar, cantar y leerle a tu bebé es el mejor \"juguete\" para construir el cerebro.';

  @override
  String get helpTipsCard11Point5 =>
      'Los patrones de alto contraste fascinan a los recién nacidos; objetos domésticos simples superan a los juguetes elegantes.';

  @override
  String get helpTipsCard11Point6 =>
      'Sin tiempo de pantalla antes de los 18 meses (las videollamadas con la familia están bien).';

  @override
  String get helpTipsCard12Title => 'Cuándo llamar al médico';

  @override
  String get helpTipsCard12Subtitle =>
      'Banderas rojas que todo padre debe conocer.';

  @override
  String get helpTipsCard12Point1 =>
      'Menos de 3 meses con fiebre ≥ 38°C (100.4°F): llama inmediatamente — día o noche.';

  @override
  String get helpTipsCard12Point2 =>
      'Dificultad para respirar, labios azules o gruñidos con cada respiración = emergencia.';

  @override
  String get helpTipsCard12Point3 =>
      'Signos de deshidratación: menos pañales mojados, sin lágrimas, punto blando hundido.';

  @override
  String get helpTipsCard12Point4 =>
      'No quiere comer durante varias tomas seguidas, o vomita todo (especialmente vómito verde).';

  @override
  String get helpTipsCard12Point5 =>
      'Inusualmente flácido, difícil de despertar o un llanto agudo inconsolable.';

  @override
  String get helpTipsCard12Point6 =>
      'Una erupción que no se desvanece cuando se presiona con un vaso.';

  @override
  String get helpTipsCard12Point7 =>
      'Confía en tu instinto — conoces mejor a tu bebé; nunca es \"molestar\" al médico.';

  @override
  String get helpfulVideosScreenTitle => 'Videos útiles';

  @override
  String get helpfulVideosSubtitle =>
      'Temas de YouTube seleccionados para nuevos padres';

  @override
  String get helpfulVideosWatchOnYoutube => 'Ver en YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'No se pudo abrir YouTube. ¿Está instalado?';

  @override
  String get helpfulVideosUnableToConnect =>
      'No se pudo conectar a los enrutadores de la plataforma de enlaces.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Lactancia materna';

  @override
  String get helpfulVideosGoodLatchTitle => 'Cómo conseguir un buen agarre';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guía paso a paso para lograr un agarre profundo que evita el dolor en el pezón y asegura una transferencia eficiente de leche.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Aumentar el suministro de leche materna';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Consejos basados en evidencia para aumentar la producción de leche, incluyendo frecuencia de lactancia y posicionamiento.';

  @override
  String get helpfulVideosPositionsTitle => 'Posiciones de lactancia';

  @override
  String get helpfulVideosPositionsDescription =>
      'Sujeción de cuna, cuna cruzada, sujeción de fútbol y acostada de lado — encuentra la posición más cómoda para ti.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Extracción y almacenamiento de leche materna';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Cómo usar un extractor de leche eficazmente y pautas de almacenamiento seguro para la leche extraída.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Masaje para bebés';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Masaje indio para bebés con aceite';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Técnica tradicional de maalish usando aceite de coco o sésamo — promueve el vínculo, el crecimiento y el sueño.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Masaje para bebés para alivio de cólicos';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Movimientos suaves de masaje abdominal que ayudan a aliviar los gases atrapados y el dolor de cólicos en bebés.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Rutina de masaje de cuerpo completo para bebés';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Una rutina completa de masaje de pies a cabeza para recién nacidos y bebés pequeños — segura y relajante.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Entrenamiento de sueño';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Establecer una rutina antes de dormir';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Cómo crear una rutina consistente y relajante antes de dormir que señale la hora de sueño al cerebro de tu bebé.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Pautas de sueño seguro (Prevención del SMSL)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Recomendaciones de sueño seguro de la AAP — dormir boca arriba, superficie firme, compartir habitación y más.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'Entendiendo las ventanas de vigilia';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Cómo cronometrar las siestas según ventanas de vigilia apropiadas para la edad para prevenir el sobrecansancio y el despertar nocturno.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Métodos suaves de entrenamiento de sueño';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Resumen del método Ferber, método de desvanecimiento y enfoques sin llanto — pros, contras y cómo elegir.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Calmar el llanto';

  @override
  String get helpfulVideosFiveSTitle => 'Las 5 S de Harvey Karp para calmar';

  @override
  String get helpfulVideosFiveSDescription =>
      'Envolver (Swaddle), Lado/Estómago (Side/Stomach), Shush, Balanceo (Swing), Succión (Suck) — el método probado para calmar a un recién nacido irritable rápidamente.';

  @override
  String get helpfulVideosSwaddleTitle => 'Cómo envolver a un recién nacido';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Técnica correcta de envolver que mantiene al bebé cómodo, seguro y durmiendo más tiempo sin aflojarse.';

  @override
  String get helpfulVideosColicTitle => 'Entendiendo los cólicos';

  @override
  String get helpfulVideosColicDescription =>
      'Qué es el cólico, qué lo causa y estrategias basadas en evidencia que pueden ayudar a reducir el llanto intenso.';

  @override
  String get helpfulVideosBabywearingTitle => 'Porteo para calmar el llanto';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Cómo el porteo reduce el llanto, apoya el desarrollo y te permite mantener las manos libres.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Primeros alimentos';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Empezar sólidos a los 6 meses';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Señales de preparación para alimentos sólidos, qué ofrecer primero y cómo introducir nuevos sabores de forma segura.';

  @override
  String get helpfulVideosBlwTitle =>
      'Guía de destete dirigido por el bebé (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introducción al BLW — ofrecer alimentos blandos para comer con las manos desde el principio en lugar de purés, y cómo hacerlo de forma segura.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Primeros alimentos indios para bebés';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, agua de lentejas, papilla de ragi y otros alimentos tradicionales indios perfectos para los primeros comensales.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Introduciendo alérgenos de forma segura';

  @override
  String get helpfulVideosAllergensDescription =>
      'Cómo y cuándo introducir los principales alérgenos (cacahuetes, huevos, lácteos, pescado) para reducir el riesgo de alergia.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Todo padre se siente abrumado a veces.';

  @override
  String get reassuranceMsgNotPerfect =>
      'No tienes que ser perfecto — solo presente.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Pedir ayuda es una señal de fortaleza.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Tu bebé sabe que lo amas.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Esta fase pasará.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Descansa cuando puedas.';

  @override
  String get reassuranceMsgYouAreEnough => 'Eres suficiente.';

  @override
  String get reassuranceMsgTrustInstincts => 'Confía en tus instintos.';

  @override
  String get reassuranceMsgOkayToCry => 'Está bien llorar también.';

  @override
  String get reassuranceMsgNotAlone => 'No estás solo.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'El hecho de que estés preocupado significa que eres un buen padre.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progreso sobre perfección — cada día.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fundación Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Línea de ayuda de salud mental gratuita 24/7 — llama en cualquier momento, día o noche.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Asesoramiento psicológico gratuito — Lun–Sáb, 8 AM a 10 PM.';

  @override
  String get reassuranceHelplineSnehiName => 'Línea de ayuda Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Apoyo emocional y prevención del suicidio — Lun–Vie, 8 AM a 10 PM.';

  @override
  String get reassuranceAppBarTitle => 'Lo estás haciendo genial';

  @override
  String get reassuranceSupportHelplinesTitle => 'Líneas de ayuda';

  @override
  String get reassuranceMoreRemindersTitle => 'Más recordatorios';

  @override
  String get reassuranceReminderForYouLabel => 'UN RECORDATORIO PARA TI';

  @override
  String get reassuranceTapForNextLabel =>
      'Toca para el siguiente contexto de plantilla';

  @override
  String get reassuranceBreathingExerciseTitle => 'Ejercicio de respiración';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respiración en caja 4-4-4 para calmar tu sistema nervioso';

  @override
  String get reassuranceReadyLabel => 'Listo';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inhala';

  @override
  String get reassuranceBreathPhaseHold => 'Mantén';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Exhala';

  @override
  String get reassuranceBreathPhaseRest => 'Descansa';

  @override
  String get reassuranceBreathChipIn => 'Inhala';

  @override
  String get reassuranceBreathChipHold => 'Mantén';

  @override
  String get reassuranceBreathChipOut => 'Exhala';

  @override
  String get reassuranceStopExerciseButton => 'Detener ejercicio';

  @override
  String get reassuranceStartBreathingButton => 'Empezar a respirar';

  @override
  String get reassuranceCallButton => 'Llamar';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Ciclos completados: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'No se pudo abrir el marcador para $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Seguimiento de agua';

  @override
  String get waterTrackerAppBarSubtitle => 'Mantente hidratado.';

  @override
  String get waterTrackerTodaysLogTitle => 'Registro de hoy';

  @override
  String get waterTrackerErrorLoadingData => 'Error al cargar datos';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'de ${goal}ml objetivo';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Añadir rápido';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'No se pudo guardar — revisa tu conexión e inténtalo de nuevo.';

  @override
  String get vaccinationAgeBirth => 'Nacimiento';

  @override
  String get vaccinationAge6Weeks => '6 semanas';

  @override
  String get vaccinationAge10Weeks => '10 semanas';

  @override
  String get vaccinationAge14Weeks => '14 semanas';

  @override
  String get vaccinationAge6Months => '6 meses';

  @override
  String get vaccinationAge9Months => '9 meses';

  @override
  String get vaccinationAge12Months => '12 meses';

  @override
  String get vaccinationAge15Months => '15 meses';

  @override
  String get vaccinationAge18Months => '18 meses';

  @override
  String get vaccinationAge2Years => '2 años';

  @override
  String get vaccinationAge4To6Years => '4–6 años';

  @override
  String get vaccinationScheduleTitle => 'Calendario de vacunación';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Sigue los hitos de inmunización.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Configura primero los detalles del bebé';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Añade la fecha de nacimiento de tu bebé para que podamos construir un calendario de vacunación personalizado.';

  @override
  String get vaccinationAppBarTitle => 'Vacunación';

  @override
  String get vaccinationAppBarSubtitle =>
      'Sigue las vacunas de tu hijo y mantente protegido';

  @override
  String get vaccinationOnTrackTitle => 'Estás al día';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vacunas están vencidas',
      one: '1 vacuna está vencida',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'No hay vacunas vencidas en este momento.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Por favor, consulta a tu pediatra.';

  @override
  String get vaccinationGivenLabel => 'vacunas administradas';

  @override
  String get vaccinationCompletedLabel => 'Completado';

  @override
  String get vaccinationAgeGroupsTitle => 'Grupos de edad';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Sigue las vacunas por edad';

  @override
  String get vaccinationSearchHint => 'Buscar vacunas o enfermedades...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'No hay vacunas en este grupo de edad.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'No hay coincidencias para \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Vence el';

  @override
  String get vaccinationStatusLabel => 'Estado';

  @override
  String get vaccinationStatusDone => 'HECHO';

  @override
  String get vaccinationStatusOverdue => 'VENCIDO';

  @override
  String get vaccinationStatusUpcoming => 'Próximo';

  @override
  String get vaccinationNotesLabel => 'Notas';

  @override
  String get vaccinationAddNoteLabel => 'Añadir nota';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title desmarcado';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marcado como hecho';
  }

  @override
  String get vaccinationUndoButton => 'Deshacer';

  @override
  String get vaccinationMarkDoneButton => 'Marcar como hecho';

  @override
  String get vaccinationStatusCompleted => 'Completado';

  @override
  String get vaccinationStatusDueNow => 'Vence ahora';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => '¿Salir de la aplicación?';

  @override
  String get shellExitAppBody =>
      '¿Estás seguro de que quieres salir de OneBaby?';

  @override
  String get shellCancelButton => 'Cancelar';

  @override
  String get shellExitButton => 'Salir';

  @override
  String get shellNavHome => 'Inicio';

  @override
  String get shellNavCry => 'Llanto';

  @override
  String get shellNavSleep => 'Sueño';

  @override
  String get shellNavRemind => 'Recordatorios';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'CUIDADO INFANTIL CON IA PARA UNA CRIANZA MÁS INTELIGENTE';

  @override
  String get splashLoading => 'CARGANDO...';

  @override
  String get toolCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifica qué significa el llanto de tu bebé usando IA.';

  @override
  String get toolSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get toolSleepPredictionDescription =>
      'Predicción de la próxima ventana de sueño con tecnología de IA.';

  @override
  String get toolTrackerTitle => 'Rastreador';

  @override
  String get toolTrackerDescription =>
      'Alimentación, sueño, pañales, tablas de crecimiento y resumen.';

  @override
  String get toolVaccinationTitle => 'Rastreador de vacunas';

  @override
  String get toolVaccinationDescription =>
      'Calendario de inmunización y seguimiento de cumplimiento.';

  @override
  String get toolDietChartTitle => 'Tabla de dieta del bebé';

  @override
  String get toolDietChartDescription =>
      'Introducción de alimentos y planes de dieta según la edad.';

  @override
  String get toolUsefulTipsTitle => 'Consejos útiles';

  @override
  String get toolUsefulTipsDescription =>
      'Consejos de crianza basados en evidencia organizados por edad.';

  @override
  String get toolMythbustersTitle => 'Cazadores de mitos';

  @override
  String get toolMythbustersDescription =>
      'Desmiente mitos comunes sobre el cuidado del bebé.';

  @override
  String get toolHealthRecordsTitle => 'Registros de salud';

  @override
  String get toolHealthRecordsDescription =>
      'Registros médicos electrónicos para tu bebé.';

  @override
  String get toolRemindersTitle => 'Recordatorios';

  @override
  String get toolRemindersDescription =>
      'Programa y gestiona recordatorios para el bebé.';

  @override
  String get toolSoundsTitle => 'Sonidos';

  @override
  String get toolSoundsDescription =>
      'Ruido blanco relajante y canciones de cuna para tu bebé.';

  @override
  String get toolCommunityChatTitle => 'Chat de la comunidad';

  @override
  String get toolCommunityChatDescription =>
      'Conecta y comparte con otros padres.';

  @override
  String get toolMemoriesTitle => 'Recuerdos';

  @override
  String get toolMemoriesDescription => 'Captura hitos y momentos especiales.';

  @override
  String get toolMilestonesTitle => 'Hitos';

  @override
  String get toolMilestonesDescription =>
      'Celebra cada pequeño paso (primera sonrisa, sentarse, gatear...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Funciones disponibles';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count módulos personalizados';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'No hay módulos que coincidan con \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Todas las herramientas';

  @override
  String get allToolsScreenSubtitle =>
      'Explora accesos directos y funciones de crianza personalizadas.';

  @override
  String get allToolsSearchHint => 'Buscar herramientas...';

  @override
  String get allToolsUtilityTag => 'UTILIDAD';

  @override
  String get milestonesScreenTitle => 'Hitos';

  @override
  String get milestonesScreenSubtitle => 'Celebra cada pequeño paso ❤';

  @override
  String get milestoneProgressHeading => 'Progreso de hitos';

  @override
  String get milestonesHeroTitle => 'Sigue los momentos especiales de tu bebé';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Hitos alcanzados';

  @override
  String get milestonesNoNeedToTypeTitle => '¡No necesitas escribir!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Solo toca cuando suceda. Nosotros guardaremos la fecha por ti.';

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
      other: '$days días',
      one: '1 día',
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
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Aún no';

  @override
  String get milestoneMarkAsDoneButton => 'Marcar como completado';

  @override
  String get milestoneFirstSmileTitle => 'Primera sonrisa';

  @override
  String get milestoneFirstSmileSubtitle => 'Sonriendo por primera vez';

  @override
  String get milestoneFirstLaughTitle => 'Primera carcajada';

  @override
  String get milestoneFirstLaughSubtitle => 'Riéndose a carcajadas';

  @override
  String get milestoneRollsOverTitle => 'Darse la vuelta';

  @override
  String get milestoneRollsOverSubtitle => 'Rodar de la barriga a la espalda';

  @override
  String get milestoneFirstSitTitle => 'Sentarse por primera vez';

  @override
  String get milestoneFirstSitSubtitle => 'Sentarse sin apoyo';

  @override
  String get milestoneFirstCrawlTitle => 'Gatear por primera vez';

  @override
  String get milestoneFirstCrawlSubtitle => 'Gatear sobre manos y rodillas';

  @override
  String get milestoneFirstStandTitle => 'Ponerse de pie por primera vez';

  @override
  String get milestoneFirstStandSubtitle => 'Ponerse de pie con apoyo';

  @override
  String get milestoneWaveByeTitle => 'Decir adiós';

  @override
  String get milestoneWaveByeSubtitle => 'Saludar con la mano para decir adiós';

  @override
  String get milestoneFirstClapTitle => 'Aplaudir por primera vez';

  @override
  String get milestoneFirstClapSubtitle => 'Aplaudir con las manos';

  @override
  String get milestoneFirstWordTitle => 'Primera palabra';

  @override
  String get milestoneFirstWordSubtitle => 'Diciendo su primera palabra';

  @override
  String get milestoneFirstStepsTitle => 'Primeros pasos';

  @override
  String get milestoneFirstStepsSubtitle => 'Caminar sin apoyo';

  @override
  String get trackerAppBarTitle => 'Rastreador del bebé';

  @override
  String get trackerAppBarSubtitle => 'Seguimiento · Cuidado · Crecimiento';

  @override
  String get trackerLogsButton => 'Registros';

  @override
  String get trackerUndoButton => 'DESHACER';

  @override
  String get trackerSectionFeed => 'ALIMENTACIÓN';

  @override
  String trackerCountToday(int count) {
    return '$count hoy';
  }

  @override
  String get trackerBreastfeedingHeading => 'Lactancia materna';

  @override
  String get trackerBottleSolidHeading => 'Biberón y sólidos';

  @override
  String get updateRequiredTitle => 'Actualiza One Baby';

  @override
  String get updateRequiredBody =>
      'Esta versión está desactualizada. Actualiza para seguir usando One Baby: solo tomará un momento.';

  @override
  String get updateRequiredButton => 'Actualizar ahora';

  @override
  String get updateRequiredStoreError =>
      'No se pudo abrir la tienda. Busca One Baby en Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Lactancia\nIzquierda';

  @override
  String get trackerBreastfeedingRight => 'Lactancia\nDerecha';

  @override
  String get trackerTapToStop => 'Toca para detener';

  @override
  String get trackerTapToStart => 'Toca para iniciar';

  @override
  String get trackerTapToLog => 'Toca para registrar';

  @override
  String get trackerLabelBottle => 'Biberón';

  @override
  String get trackerLabelSolidFood => 'Alimento sólido';

  @override
  String get trackerLabelSolid => 'Sólido';

  @override
  String get trackerLabelDiaper => 'Pañal';

  @override
  String get trackerLabelSleep => 'Sueño';

  @override
  String get trackerLabelPump => 'Extractor';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'EXTRACTOR';

  @override
  String get trackerPumpingInProgress => 'EXTRAYENDO...';

  @override
  String get trackerDiaperUppercase => 'PAÑAL';

  @override
  String get trackerSleepUppercase => 'SUEÑO';

  @override
  String get trackerAwake => 'Despierto';

  @override
  String get trackerSleepingEllipsis => 'Durmiendo...';

  @override
  String get trackerBabyIsSleepingNow => 'El bebé está durmiendo ahora';

  @override
  String get trackerBabyIsCurrentlyAwake =>
      'El bebé está despierto actualmente';

  @override
  String get trackerStartSleepButton => 'Iniciar sueño';

  @override
  String get trackerStopSleepButton => 'Detener sueño';

  @override
  String get trackerGrowthUppercase => 'CRECIMIENTO';

  @override
  String get trackerGrowthMetricWeight => 'Peso';

  @override
  String get trackerGrowthMetricHeight => 'Altura';

  @override
  String get trackerGrowthMetricHead => 'Cabeza';

  @override
  String get trackerHeadCircumference => 'Circunferencia de la cabeza';

  @override
  String get trackerLatestEntry => 'Última entrada';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Baja';

  @override
  String get trackerTempStatusHigh => 'Alta';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Mojado';

  @override
  String get trackerDiaperDirty => 'Sucio';

  @override
  String get trackerDiaperMixed => 'Mixto';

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
      'Demasiado corto para registrar — sueño descartado';

  @override
  String get trackerLogSyncFailedError =>
      'Guardado solo en este dispositivo — revisa tu conexión e inténtalo de nuevo.';

  @override
  String get trackerSleepStarted => 'Sueño iniciado';

  @override
  String get trackerPumpStarted => 'Extracción iniciada';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Pecho $side iniciado';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Pecho $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sesión de extracción';

  @override
  String get trackerSleepStreamLabel => 'Sesión de sueño';

  @override
  String get trackerStopButton => 'DETENER';

  @override
  String get trackerLogAFeedTitle => 'Registrar alimentación';

  @override
  String get trackerPickLoggingCategory => 'Elige una categoría de registro';

  @override
  String get trackerStartLeft => 'Iniciar izquierda';

  @override
  String get trackerStartRight => 'Iniciar derecha';

  @override
  String get trackerEnterVolume => 'Ingresa el volumen';

  @override
  String get trackerFoodName => 'Nombre del alimento';

  @override
  String get trackerBottleFeedTitle => 'Alimentación con biberón';

  @override
  String get trackerHowMuchDidBabyDrink => '¿Cuánto bebió el bebé?';

  @override
  String get trackerCancelButton => 'Cancelar';

  @override
  String get trackerManualFeedTitle => 'Añadir toma';

  @override
  String get trackerManualFeedSubtitle => 'Registra una toma que ya ocurrió';

  @override
  String get trackerStartOrManualSubtitle => '¿Cómo quieres registrarlo?';

  @override
  String get trackerStartTimerLabel => 'Iniciar cronómetro';

  @override
  String get trackerStartTimerHint => 'Sigue en vivo desde ahora';

  @override
  String get trackerEnterManuallyLabel => 'Introducir manualmente';

  @override
  String get trackerEnterManuallyHint => 'Ya ocurrió: elige la hora';

  @override
  String get trackerManualPumpTitle => 'Añadir extracción';

  @override
  String get trackerManualPumpSubtitle =>
      'Registra una extracción que ya ocurrió';

  @override
  String get trackerManualSleepTitle => 'Añadir sueño';

  @override
  String get trackerManualSleepSubtitle => 'Registra una siesta que ya ocurrió';

  @override
  String trackerManualStartedAt(String time) {
    return 'Comenzó $time';
  }

  @override
  String get trackerManualToday => 'Hoy';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Registrar';

  @override
  String get trackerManualDurationError =>
      'Introduce una duración entre 1 y 1440 minutos';

  @override
  String get trackerSaveDataButton => 'Guardar datos';

  @override
  String get trackerEnterVolumeRangeError =>
      'Ingresa un volumen entre 1 y 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Alimento sólido';

  @override
  String get trackerWhatDidBabyEat => '¿Qué comió el bebé?';

  @override
  String get trackerSolidFoodHint => 'ej. Puré de plátano, avena';

  @override
  String get trackerSaveLogButton => 'Guardar registro';

  @override
  String get trackerDiaperChangeTitle => 'Cambio de pañal';

  @override
  String get trackerWhatKindWasIt => '¿Qué tipo fue?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sesión de extracción completada';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return '¿Cuánto extrajiste? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Omitir volumen';

  @override
  String get trackerConfirmSaveButton => 'Confirmar guardado';

  @override
  String get trackerLogGrowthTitle => 'Registrar crecimiento';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      '¿Qué medida estás agregando?';

  @override
  String get trackerSaveButton => 'Guardar';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Ingresa un $metric entre $lo y $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Registrar temperatura';

  @override
  String get trackerWhatsBabysTemperature =>
      '¿Cuál es la temperatura del bebé?';

  @override
  String get trackerLogTemperatureButton => 'Registrar temperatura';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Ingresa una temperatura entre $lo y $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Entiende el llanto de tu bebé con IA';

  @override
  String get homeSlideCryAnalyzerButton => 'Analizar ahora';

  @override
  String get homeSlideHealthRecordTitle => 'Registro de salud del bebé';

  @override
  String get homeSlideTrackerTitle => 'Rastreador del bebé';

  @override
  String get homeQuickToolDietChart => 'Tabla de dieta';

  @override
  String get homeQuickToolSounds => 'Sonidos';

  @override
  String get homeQuickToolVaccination => 'Vacunación';

  @override
  String get homeQuickToolCommunity => 'Comunidad';

  @override
  String get homeQuickToolMilestones => 'Hitos';

  @override
  String get homeQuickToolMemories => 'Recuerdos';

  @override
  String get homeGreetingHello => 'Hola,';

  @override
  String get homeDefaultBabyName => 'Tu bebé';

  @override
  String get homeWelcomeGreeting => 'Bienvenido 👋';

  @override
  String get homeSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Predice la próxima ventana de sueño de tu bebé con precisión.';

  @override
  String get homeViewSleepPredictionButton => 'Ver predicción de sueño';

  @override
  String get homeSmartToolsSectionTitle => 'HERRAMIENTAS INTELIGENTES';

  @override
  String get homeSectionViewAll => 'Ver todo';

  @override
  String get homeTodaysRhythmTitle => 'Ritmo de hoy';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'REGISTRO RÁPIDO';

  @override
  String get homeQuickLogFeedTitle => 'Alimentación';

  @override
  String get homeQuickLogSleepTitle => 'Sueño';

  @override
  String get homeQuickLogPumpTitle => 'Extractor';

  @override
  String get homeQuickLogDiaperTitle => 'Pañal';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestas',
      one: '1 siesta',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Consejo del día';

  @override
  String get homeOpenFullTrackerButton => 'Abrir rastreador completo →';

  @override
  String get homeLogAFeedSheetTitle => 'Registrar alimentación';

  @override
  String get homeFeedOptionBreastLeft => 'Lactancia — Izquierda';

  @override
  String get homeFeedLabelBreastLeft => 'Pecho izquierdo';

  @override
  String get homeFeedOptionBreastRight => 'Lactancia — Derecha';

  @override
  String get homeFeedLabelBreastRight => 'Pecho derecho';

  @override
  String get homeFeedOptionBottle => 'Biberón — ingresar ml';

  @override
  String get homeBottleFeedSheetTitle => 'Alimentación con biberón';

  @override
  String get homeFeedLabelBottle => 'Biberón';

  @override
  String get homeFeedOptionSolid => 'Sólido — ingresar nombre';

  @override
  String get homeSolidFoodSheetTitle => 'Alimento sólido';

  @override
  String get homeSolidFoodHint => 'ej. Puré de plátano';

  @override
  String get homeFeedLabelSolid => 'Sólido';

  @override
  String get homeLogPumpingSheetTitle => 'Registrar extracción';

  @override
  String get homePumpLabel => 'Extractor';

  @override
  String get homeLogDiaperSheetTitle => 'Registrar cambio de pañal';

  @override
  String get homeDiaperKindWet => 'Mojado';

  @override
  String get homeDiaperKindDirty => 'Sucio';

  @override
  String get homeDiaperKindMixed => 'Mixto';

  @override
  String get homeDiaperLabel => 'Pañal';

  @override
  String get homeAmountVolumeError => 'Ingresa un volumen entre 1 y 500 ml';

  @override
  String get homeGenericSaveButton => 'Guardar';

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
      'Sigue una rutina antes de dormir para ayudar a tu bebé a dormir más rápido.';

  @override
  String get homeTipTummyTime =>
      'El tiempo boca abajo mientras está despierto fortalece los músculos del cuello y hombros.';

  @override
  String get homeTipHungerCues =>
      'Responde a las señales tempranas de hambre: buscar el pecho y chuparse las manos ocurren antes del llanto.';

  @override
  String get homeTipDimRoom =>
      'Una habitación tranquila y con luz tenue por la noche ayuda a tu bebé a distinguir el día de la noche.';

  @override
  String get homeTipTalkSing =>
      'Habla y cántale a tu bebé a menudo; esto desarrolla el lenguaje desde el primer día.';

  @override
  String get homeTipBurping =>
      'Haz eructar a tu bebé a mitad y al final de cada toma para reducir los gases.';

  @override
  String get homeTipWakeWindows =>
      'Observa las ventanas de sueño: un bebé sobrecansado tiene más dificultades para dormir.';

  @override
  String get homeTipSkinToSkin =>
      'El contacto piel con piel calma a tu bebé y ayuda a regular su temperatura.';

  @override
  String get homeTipSterilise =>
      'Esteriliza los biberones y lávate las manos antes de preparar cada toma.';

  @override
  String get homeTipWetDiapers =>
      'Monitorea los pañales mojados: 6 o más al día suelen significar que el bebé se está alimentando bien.';

  @override
  String get homeTipCereal =>
      'Nunca añadas cereal al biberón a menos que tu pediatra lo recomiende.';

  @override
  String get homeTipReadDaily =>
      'Léele a tu bebé a diario; incluso los recién nacidos aman el ritmo de tu voz.';

  @override
  String get homeTipOneFoodAtATime =>
      'Ofrece un alimento nuevo a la vez y espera 3 días antes del siguiente.';

  @override
  String get homeTipBareCrib =>
      'Mantén la cuna despejada: sin almohadas, mantas ni juguetes para un sueño seguro.';

  @override
  String get bottomNavHome => 'Inicio';

  @override
  String get bottomNavCry => 'Llanto';

  @override
  String get bottomNavQuickLog => 'Registro rápido';

  @override
  String get bottomNavReminders => 'Recordatorios';

  @override
  String get bottomNavProfile => 'Perfil';

  @override
  String get phoneOtpInvalidNumber =>
      'Ingresa un número móvil válido de 10 dígitos';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Código enviado a +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Ingresa el código';

  @override
  String get phoneOtpLoginTitle => 'Iniciar sesión con teléfono';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Enviamos un código de 6 dígitos a +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Te enviaremos un código de 6 dígitos por mensaje para verificar tu número.';

  @override
  String get phoneOtpMobileNumberHint => 'Número móvil';

  @override
  String get phoneOtpSendCodeButton => 'Enviar código';

  @override
  String get phoneOtpVerifyContinueButton => 'Verificar y continuar';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Reenviar código en ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Reenviar código';

  @override
  String get phoneOtpChangeNumberButton => 'Cambiar número';

  @override
  String get authEnterEmailFirst =>
      'Ingresa tu correo electrónico arriba, luego toca Olvidé mi contraseña.';

  @override
  String get authResetLinkSentIfExists =>
      'Si existe una cuenta para ese correo, se ha enviado un enlace de restablecimiento.';

  @override
  String get authResetEmailFailed =>
      'No se pudo enviar el correo de restablecimiento. Por favor, intenta de nuevo.';

  @override
  String get authYourNameLabel => 'Tu nombre';

  @override
  String get authYourNameHint => 'ej. Priya Sharma';

  @override
  String get authNameRequiredError => 'El nombre es obligatorio';

  @override
  String get authEmailAddressLabel => 'Dirección de correo electrónico';

  @override
  String get authEmailAddressHint => 'tu@ejemplo.com';

  @override
  String get authEmailRequiredError => 'El correo electrónico es obligatorio';

  @override
  String get authEmailInvalidError => 'Ingresa un correo electrónico válido';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get authPasswordHint => 'Mín. 6 caracteres';

  @override
  String get authPasswordRequiredError => 'La contraseña es obligatoria';

  @override
  String get authPasswordTooShortError =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get authPasswordComplexityError =>
      'La contraseña debe contener una letra y un número';

  @override
  String get authForgotPasswordLink => '¿Olvidaste tu contraseña?';

  @override
  String get authSignInButton => 'Iniciar sesión';

  @override
  String get authSignUpButton => 'Registrarse';

  @override
  String get authOrContinueWith => 'o continúa con';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Teléfono';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => '¿No tienes una cuenta? ';

  @override
  String get authHaveAccountPrompt => '¿Ya tienes una cuenta? ';

  @override
  String get authContinueAsDemo => 'Continuar como demostración';

  @override
  String get authGoogleSignInUnavailable =>
      'Inicio de sesión con Google no disponible — falta configuración.';

  @override
  String get authGoogleSignInFailed =>
      'Inicio de sesión con Google fallido. Por favor, intenta de nuevo.';

  @override
  String get authAppleSignInFailed =>
      'Inicio de sesión con Apple fallido. Por favor, intenta de nuevo.';

  @override
  String get babyDetailsPhotoPickerError =>
      'No se pudo abrir el selector de fotos';

  @override
  String get babyDetailsSelectDobError =>
      'Por favor, selecciona la fecha de nacimiento de tu bebé';

  @override
  String get babyDetailsSelectGenderError =>
      'Por favor, selecciona el género de tu bebé';

  @override
  String get babyDetailsDefaultBabyName => 'Tu bebé';

  @override
  String get babyDetailsSaveError =>
      'No se pudo guardar. Por favor, intenta de nuevo.';

  @override
  String get babyDetailsAppBarTitle => 'Cuéntanos sobre tu bebé';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Personalicemos el viaje de tu pequeño';

  @override
  String get babyDetailsNameLabel => 'Nombre del bebé (opcional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Fecha de nacimiento';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Seleccionar fecha';

  @override
  String get babyDetailsGenderLabel => 'Género';

  @override
  String get babyDetailsGenderBoy => 'Niño';

  @override
  String get babyDetailsGenderGirl => 'Niña';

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
  String get babyDetailsDimensionsLabel => 'Dimensiones';

  @override
  String get babyDetailsOptionalTag => '(opcional)';

  @override
  String get babyDetailsHeightLabel => 'Altura';

  @override
  String get babyDetailsWeightLabel => 'Peso';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Circunferencia de la cabeza';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Guardar todos los detalles';

  @override
  String get babyDetailsSkipButton => 'Omitir por ahora';

  @override
  String get languageChooseYourLanguageTitle => 'Elige tu idioma';

  @override
  String get languageChangeAnytimeInSettings =>
      'Puedes cambiar esto en cualquier momento en Configuración.';

  @override
  String get languageSearchHint => 'Buscar idiomas';

  @override
  String get languageNoLanguagesFound => 'No se encontraron idiomas';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Intenta buscar con diferentes palabras clave';

  @override
  String get languageRecommendedSectionTitle => 'RECOMENDADO';

  @override
  String get languageIndianLanguagesSectionTitle => 'IDIOMAS DE LA INDIA';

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
    return '+$count idiomas más';
  }

  @override
  String get languageIndianLanguagesLabel => 'Idiomas de la India';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count países más';
  }

  @override
  String get languageCountryLanguagesLabel => 'Idiomas por país';

  @override
  String get languageContinueButton => 'Continuar';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'Más idiomas de la India';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      '¡Pronto habrá más idiomas de la India disponibles!';

  @override
  String get languageMoreCountriesDialogTitle => 'Más países';

  @override
  String get languageMoreCountriesDialogBody =>
      '¡Pronto habrá más países disponibles!';

  @override
  String get languageOkButton => 'Aceptar';

  @override
  String get adminTabDashboard => 'Panel';

  @override
  String get adminTabUsers => 'Usuarios';

  @override
  String get adminTabMessages => 'Mensajes';

  @override
  String get adminTabPrompts => 'Prompts';

  @override
  String get adminTabSamples => 'Muestras';

  @override
  String get adminTabTools => 'Herramientas';

  @override
  String get adminPanelTitle => 'Panel de administración';

  @override
  String get adminNoAccessTitle => 'Sin acceso';

  @override
  String get adminAccessRequiredBody => 'Se requiere acceso de administrador';

  @override
  String get adminStatTotalUsers => 'Usuarios totales';

  @override
  String get adminStatActiveUsers => 'Usuarios activos';

  @override
  String get adminStatMessages => 'Mensajes';

  @override
  String get adminStatCryAnalyses => 'Análisis de llanto';

  @override
  String get adminStatPrompts => 'Prompts';

  @override
  String get adminStatCrySamples => 'Muestras de llanto';

  @override
  String get adminDashboardHeading => 'Panel de administración';

  @override
  String get adminPlatformOverviewSubtitle =>
      'Resumen de la plataforma One Baby';

  @override
  String get adminPlatformStatsHeading => 'Estadísticas de la plataforma';

  @override
  String get adminSearchUsersHint => 'Buscar usuarios...';

  @override
  String get adminFilterAll => 'Todos';

  @override
  String get adminFilterAdmins => 'Administradores';

  @override
  String get adminFilterUsers => 'Usuarios';

  @override
  String get adminFilterBanned => 'Bloqueados';

  @override
  String get adminNoUsersFound => 'No se encontraron usuarios';

  @override
  String adminErrorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Eliminar usuario';

  @override
  String adminDeleteUserBody(String name) {
    return '¿Eliminar a $name? Esto no se puede deshacer.';
  }

  @override
  String get adminCancelButton => 'Cancelar';

  @override
  String get adminDeleteButton => 'Eliminar';

  @override
  String get adminUnknownLabel => 'Desconocido';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Bloqueado';

  @override
  String get adminMakeAdminAction => 'Hacer administrador';

  @override
  String get adminRemoveAdminAction => 'Eliminar administrador';

  @override
  String get adminUnbanUserAction => 'Desbloquear usuario';

  @override
  String get adminBanUserAction => 'Bloquear usuario';

  @override
  String adminSelectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count mensajes';
  }

  @override
  String get adminSelectAction => 'Seleccionar';

  @override
  String get adminNoMessages => 'No hay mensajes';

  @override
  String get adminDeleteMessageTitle => 'Eliminar mensaje';

  @override
  String get adminDeleteMessageBody =>
      '¿Eliminar este mensaje? Esto no se puede deshacer.';

  @override
  String get adminDeleteMessagesTitle => 'Eliminar mensajes';

  @override
  String adminDeleteMessagesBody(int count) {
    return '¿Eliminar $count mensajes?';
  }

  @override
  String get adminBadgeAi => 'IA';

  @override
  String get adminBadgeUser => 'Usuario';

  @override
  String adminPromptsCount(int count) {
    return '$count prompts';
  }

  @override
  String get adminNewButton => 'Nuevo';

  @override
  String get adminNoPrompts => 'No hay prompts';

  @override
  String get adminEditPromptTitle => 'Editar prompt';

  @override
  String get adminNewPromptTitle => 'Nuevo prompt';

  @override
  String get adminNameFieldLabel => 'Nombre';

  @override
  String get adminContentFieldLabel => 'Contenido';

  @override
  String get adminSaveButton => 'Guardar';

  @override
  String get adminDeletePromptTitle => 'Eliminar prompt';

  @override
  String adminDeletePromptBody(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'este prompt';

  @override
  String get adminUntitledLabel => 'Sin título';

  @override
  String get adminBadgeActive => 'Activo';

  @override
  String adminSamplesCount(int count) {
    return '$count muestras';
  }

  @override
  String get adminNoCrySamples => 'No hay muestras de llanto';

  @override
  String get adminEditSampleTitle => 'Editar muestra';

  @override
  String get adminNewCrySampleTitle => 'Nueva muestra de llanto';

  @override
  String get adminLabelFieldHint => 'Etiqueta (ej. Hambre)';

  @override
  String get adminAudioUrlFieldLabel => 'URL de audio';

  @override
  String get adminNotesFieldLabel => 'Notas';

  @override
  String get adminDeleteSampleTitle => 'Eliminar muestra';

  @override
  String adminDeleteSampleBody(String label) {
    return '¿Eliminar \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'esta muestra';

  @override
  String get adminToggleToolVisibilityBody =>
      'Alternar visibilidad de herramientas para todos los usuarios';

  @override
  String get adminHiddenToolsSaved => 'Herramientas ocultas guardadas';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Error al guardar herramientas ocultas: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analizador de llanto';

  @override
  String get adminDefaultToolSleepTracker => 'Rastreador de sueño';

  @override
  String get adminDefaultToolDailyTracker => 'Rastreador diario';

  @override
  String get adminDefaultToolVaccination => 'Vacunación';

  @override
  String get adminDefaultToolReminders => 'Recordatorios';

  @override
  String get adminDefaultToolMemories => 'Recuerdos';

  @override
  String get adminDefaultToolCommunity => 'Comunidad';

  @override
  String get adminDefaultToolSoothingSounds => 'Sonidos relajantes';

  @override
  String get adminDefaultToolTipsAdvice => 'Consejos y asesoramiento';

  @override
  String get adminDefaultToolWaterTracker => 'Rastreador de agua';

  @override
  String get notificationsScreenTitle => 'Notificaciones';

  @override
  String get notificationsTimeJustNow => 'Justo ahora';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return 'Hace ${minutes}m';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return 'Hace ${hours}h';
  }

  @override
  String get notificationsTimeYesterday => 'Ayer';

  @override
  String notificationsTimeDaysAgo(int days) {
    return 'Hace ${days}d';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return 'Hace ${weeks}s';
  }

  @override
  String get notificationsEmptyTitle => 'Aún no hay notificaciones';

  @override
  String get notificationsEmptyBody =>
      '¡Estás al día! Te notificaremos sobre recordatorios, hitos y consejos útiles.';

  @override
  String get notificationsSetReminderButton => 'Establecer un recordatorio';

  @override
  String get notificationsErrorTitle =>
      'No se pudieron cargar las notificaciones';

  @override
  String get notificationsErrorBody => 'Revisa tu conexión e intenta de nuevo.';

  @override
  String get notificationsTryAgainButton => 'Intentar de nuevo';

  @override
  String get communityScreenTitle => 'Comunidad';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 meses';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 meses';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 meses';

  @override
  String get communityCategorySleep => 'Sueño';

  @override
  String get communityLoadError => 'No se pudo cargar la comunidad';

  @override
  String get communityComposerHint => 'Escribe algo...';

  @override
  String get communityPostFailed => 'No se pudo publicar — intenta de nuevo';

  @override
  String get communityHideReplies => 'Ocultar respuestas';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count respuestas más',
      one: 'Ver 1 respuesta más',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Papá/Mamá';

  @override
  String get communityMenuDelete => 'Eliminar publicación';

  @override
  String get communityMenuReport => 'Reportar publicación';

  @override
  String get communityMenuBlock => 'Bloquear a este usuario';

  @override
  String get communityDeleteConfirmTitle => '¿Eliminar esta publicación?';

  @override
  String get communityReportedToast =>
      'Gracias por reportar. Revisaremos esta publicación.';

  @override
  String get communityBlockedToast =>
      'Ya no verás las publicaciones de este usuario.';

  @override
  String get communityRulesTitle => 'Reglas de la comunidad';

  @override
  String get communityRulesBody =>
      'Este es un espacio amable y de apoyo para mamás y papás. Al publicar, aceptas no compartir contenido ofensivo, de odio, sexual o de acoso, ni spam. Las publicaciones que no cumplen estas reglas se eliminan, y puedes reportar o bloquear a cualquiera que no las cumpla.';

  @override
  String get communityRulesAgree => 'Acepto';

  @override
  String get communityPostRejected =>
      'Tu publicación contiene lenguaje que no está permitido aquí. Edítala e inténtalo de nuevo.';

  @override
  String get communityRetryButton => 'Reintentar';

  @override
  String get communityEmptyState =>
      'Aún no hay publicaciones. ¡Sé el primero en saludar!';

  @override
  String get searchScreenHint => 'Buscar herramientas, consejos, pantallas...';

  @override
  String get searchEmptyStateTitle => '¿Qué estás buscando?';

  @override
  String get searchEmptyStateSubtitle =>
      'Busca herramientas, pantallas y consejos útiles en un solo lugar.';

  @override
  String get searchSuggestionSleep => 'Sueño';

  @override
  String get searchSuggestionFeed => 'Alimentación';

  @override
  String get searchSuggestionCry => 'Llanto';

  @override
  String get searchSuggestionVaccine => 'Vacuna';

  @override
  String get searchSuggestionSounds => 'Sonidos';

  @override
  String get searchSuggestionTips => 'Consejos';

  @override
  String searchNoResultsForQuery(String query) {
    return 'No hay resultados para \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Intenta con otras palabras clave o explora todas las herramientas.';

  @override
  String get searchBrowseAllToolsButton => 'Explorar todas las herramientas';

  @override
  String get searchItemCryAnalyzerTitle => 'Analizador de llanto';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifica qué significa el llanto de tu bebé';

  @override
  String get searchItemSleepTrackerTitle => 'Rastreador de sueño';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Registra y monitorea cada sesión de sueño';

  @override
  String get searchItemSleepAnalysisTitle => 'Análisis de sueño';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Gráficos y perspectivas de tus datos de sueño';

  @override
  String get searchItemSleepPredictionTitle => 'Predicción de sueño';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Predicción de la próxima ventana de sueño con IA';

  @override
  String get searchItemFeedTrackerTitle => 'Rastreador de alimentación';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Registra biberones, sólidos y agua';

  @override
  String get searchItemBreastfeedingTitle => 'Lactancia materna';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Cronometra y registra sesiones de lactancia';

  @override
  String get searchItemWaterTrackerTitle => 'Rastreador de agua';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitorea tu agua diaria e hidratación';

  @override
  String get searchItemVaccinationTitle => 'Vacunación';

  @override
  String get searchItemVaccinationSubtitle =>
      'Calendario de inmunización y seguimiento';

  @override
  String get searchItemDietChartTitle => 'Tabla de dieta';

  @override
  String get searchItemDietChartSubtitle =>
      'Introducción de alimentos según la edad';

  @override
  String get searchItemMemoriesTitle => 'Recuerdos';

  @override
  String get searchItemMemoriesSubtitle =>
      'Captura hitos y momentos especiales';

  @override
  String get searchItemSoundsTitle => 'Sonidos';

  @override
  String get searchItemSoundsSubtitle => 'Ruido blanco y canciones de cuna';

  @override
  String get searchItemTipsHelpTitle => 'Consejos y ayuda';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Consejos de crianza basados en evidencia por edad';

  @override
  String get searchItemMythBustersTitle => 'Cazadores de mitos';

  @override
  String get searchItemMythBustersSubtitle =>
      'Desmiente mitos comunes sobre el cuidado del bebé';

  @override
  String get searchItemHelpfulVideosTitle => 'Videos útiles';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Videos seleccionados sobre alimentación, sueño y más';

  @override
  String get searchItemReassuranceTitle => 'Tranquilidad';

  @override
  String get searchItemReassuranceSubtitle =>
      'Recordatorios amables para padres primerizos';

  @override
  String get searchItemCommunityTitle => 'Comunidad';

  @override
  String get searchItemCommunitySubtitle =>
      'Conecta y comparte con otros padres';

  @override
  String get searchItemRemindersTitle => 'Recordatorios';

  @override
  String get searchItemRemindersSubtitle =>
      'Establece alertas personalizadas para alimentación y medicamentos';

  @override
  String get searchItemHealthRecordsTitle => 'Registros de salud';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Registros médicos electrónicos cifrados para tu bebé';

  @override
  String get searchItemMilestonesTitle => 'Hitos';

  @override
  String get searchItemMilestonesSubtitle =>
      'Celebra cada pequeño paso (primera sonrisa, sentarse, gatear...)';

  @override
  String get searchItemProfileTitle => 'Perfil';

  @override
  String get searchItemProfileSubtitle =>
      'Ver y actualizar la configuración de tu cuenta';

  @override
  String get searchItemNotificationsTitle => 'Notificaciones';

  @override
  String get searchItemNotificationsSubtitle =>
      'Ver todas tus notificaciones recientes';

  @override
  String get ehrCategoryAll => 'Todos';

  @override
  String get ehrCategoryDoctorVisit => 'Visita al médico';

  @override
  String get ehrCategoryPrescription => 'Receta';

  @override
  String get ehrCategoryAllergy => 'Alergia';

  @override
  String get ehrCategoryLabResults => 'Resultados de laboratorio';

  @override
  String get ehrScreenTitle => 'Registros de salud';

  @override
  String get ehrScreenSubtitle =>
      'Gestiona y accede de forma segura a tu información de salud';

  @override
  String get ehrAddButton => 'Agregar';

  @override
  String get ehrDataProtectedBanner => 'Tus datos están protegidos y cifrados';

  @override
  String get ehrPrivacyFooterTitle => 'Tu privacidad, nuestra prioridad';

  @override
  String get ehrPrivacyFooterBody =>
      'Usamos cifrado estándar de la industria para mantener tu información de salud privada y segura.';

  @override
  String get ehrDeleteRecordTitle => '¿Eliminar registro?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '¿Eliminar \"$title\"? Esto no se puede deshacer.';
  }

  @override
  String get ehrDeleteButton => 'Eliminar';

  @override
  String get ehrAttachmentFallback => 'Adjunto';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'No hay registros coincidentes';

  @override
  String get ehrNoRecordsYetTitle => 'Aún no hay registros de salud';

  @override
  String get ehrTryDifferentFilterBody =>
      'Intenta seleccionar un filtro de categoría diferente.';

  @override
  String get ehrEmptyStateBody =>
      'Agrega visitas al médico, recetas, alergias y resultados de laboratorio para tenerlos a mano en la próxima cita.';

  @override
  String get ehrAddFirstRecordButton => 'Agregar tu primer registro';

  @override
  String get ehrGalleryPermissionError =>
      'No se pudo abrir la galería — revisa el permiso de fotos';

  @override
  String get ehrFileTooLargeError => 'Archivo demasiado grande — máx. 5 MB';

  @override
  String get ehrPickDocumentError => 'No se pudo seleccionar un documento';

  @override
  String get ehrTitleRequiredError => 'Por favor, agrega un título';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Por favor, adjunta un documento o foto para $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nuevo registro de salud';

  @override
  String get ehrEditRecordTitle => 'Editar registro';

  @override
  String get ehrTitleFieldLabel => 'Título';

  @override
  String get ehrTitleFieldHint => 'ej. Chequeo pediátrico';

  @override
  String get ehrCategoryFieldLabel => 'Categoría';

  @override
  String get ehrDateFieldLabel => 'Fecha';

  @override
  String get ehrDetailsFieldLabel => 'Detalles';

  @override
  String get ehrDetailsFieldHint => 'Notas, dosis, nombre del médico, etc.';

  @override
  String get ehrAttachmentRequiredLabel => 'Adjunto (obligatorio)';

  @override
  String get ehrAttachmentOptionalLabel => 'Adjunto (opcional)';

  @override
  String get ehrAttachedFileFallback => 'Archivo adjunto';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Documento';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Graba un llanto y obtén perspectivas con IA en segundos.';

  @override
  String get cryAnalyzerConsentTitle => 'Análisis de llanto con IA';

  @override
  String get cryAnalyzerConsentBody =>
      'Grabamos un clip de audio corto y lo enviamos a nuestro servidor seguro, que utiliza OpenAI para analizar el llanto.\n\n• El audio se procesa en memoria y nunca se guarda\n• Solo el resultado (ej. \"Hambriento\") se mantiene en tu historial\n• Puedes eliminar entradas del historial en cualquier momento';

  @override
  String get cryAnalyzerConsentCancelButton => 'Cancelar';

  @override
  String get cryAnalyzerConsentContinueButton => 'Continuar';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Alimentación registrada ✓';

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
      'Ofrécele de comer, pecho o biberón, lo que tome normalmente tu bebé.';

  @override
  String get cryStepsHungry2 =>
      'Fíjate en las señales de hambre, como buscar el pecho o chuparse las manos.';

  @override
  String get cryStepsHungry3 =>
      'Saca el aire a tu bebé a la mitad y al final de la toma.';

  @override
  String get cryStepsSleepy1 =>
      'Baja la luz y mantén el cuarto tranquilo y en silencio.';

  @override
  String get cryStepsSleepy2 =>
      'Carga a tu bebé cerca de ti y arrúllalo suavemente.';

  @override
  String get cryStepsSleepy3 =>
      'Acuesta a tu bebé boca arriba cuando esté adormilado pero aún despierto.';

  @override
  String get cryStepsPain1 =>
      'Revisa el pañal y cámbialo si está mojado o sucio.';

  @override
  String get cryStepsPain2 =>
      'Carga a tu bebé derechito para sacarle el aire o sóbale la pancita con suavidad.';

  @override
  String get cryStepsPain3 =>
      'Revisa que no tenga calor ni frío y que la ropa no le apriete.';

  @override
  String get cryStepsAttention1 => 'Carga a tu bebé y tenlo cerca de ti.';

  @override
  String get cryStepsAttention2 =>
      'Háblale o cántale bajito y míralo con cariño.';

  @override
  String get cryStepsAttention3 =>
      'Si hay mucho ruido o gente, ve a un cuarto más tranquilo.';

  @override
  String get cryStepsUncertain1 =>
      'Carga a tu bebé cerca de ti y cálmalo con suavidad.';

  @override
  String get cryStepsUncertain2 =>
      'Revisa lo básico: pañal, última toma y temperatura.';

  @override
  String get cryStepsUncertain3 =>
      'Si el llanto te parece raro en tu bebé, llama a tu pediatra.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'El acceso al micrófono está desactivado. Habilítalo en Configuración para grabar un llanto.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Se requiere permiso de micrófono.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'No se pudo iniciar la grabación. Por favor, intenta de nuevo.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Fue demasiado corto. Graba al menos unos segundos de llanto.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'No pude escuchar un llanto — acércate más a tu bebé e intenta de nuevo.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Algo salió mal al analizar el llanto. Por favor, intenta de nuevo.';

  @override
  String get cryAnalyzerGenericError =>
      'Algo salió mal. Por favor, intenta de nuevo.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analizando...';

  @override
  String get cryAnalyzerTapToRecord => 'Toca para grabar';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Estamos aquí para ayudarte a entender mejor a tu bebé.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Privado';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Tus datos se mantienen seguros y protegidos';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Confiable';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Usado y amado por padres';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count análisis restantes hoy';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Análisis recientes';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% SEGURO';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'MEJOR ESTIMACIÓN $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'EL BEBÉ PARECE $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'El llanto no fue lo suficientemente claro para estar seguros — tómalo como un punto de partida y confía en tus instintos.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'También podría ser: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Si este llanto continúa o se siente inusual para tu bebé, confía en tu instinto y contacta a tu pediatra.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Qué hacer ahora';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Registrar la alimentación que sigue';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Iniciar sueño en el rastreador';

  @override
  String get cryAnalyzerFeedbackThanks => '¡Gracias por tus comentarios!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => '¿Fue correcto?';

  @override
  String get cryAnalyzerListenAgainButton => 'Escuchar de nuevo';

  @override
  String get cryAnalyzerDoneButton => 'Hecho';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Esto es orientación, no un diagnóstico médico. · $count restantes hoy';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Esto es orientación, no un diagnóstico médico.';

  @override
  String get cryAnalyzerTryAgainButton => 'Intentar de nuevo';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Abrir configuración';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'justo ahora';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return 'hace ${minutes}m';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return 'hace ${hours}h';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return 'hace ${days}d';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Última alimentación:';

  @override
  String get memoriesScreenTitle => 'Recuerdos';

  @override
  String get memoriesScreenSubtitle => 'Atesora cada pequeño momento ⭐';

  @override
  String get memoriesAddMemoryButton => 'Agregar recuerdo';

  @override
  String get memoriesDeleteConfirmTitle => '¿Eliminar recuerdo?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '¿Eliminar \"$title\"? Esto no se puede deshacer.';
  }

  @override
  String get memoriesCancelButton => 'Cancelar';

  @override
  String get memoriesDeleteButton => 'Eliminar';

  @override
  String get memoriesDeletedToast => 'Recuerdo eliminado';

  @override
  String get memoriesDeleteFailedToast => 'Error al eliminar el recuerdo';

  @override
  String get memoriesSavedToast => '¡Recuerdo guardado maravillosamente!';

  @override
  String get memoriesSaveFailedToast =>
      'No se pudo guardar — revisa tu conexión e intenta de nuevo';

  @override
  String get memoriesRetryButton => 'Reintentar';

  @override
  String get memoriesNoMemoriesYet =>
      'Aún no hay recuerdos capturados. ¡Toca abajo para comenzar!';

  @override
  String get memoriesGalleryPermissionError =>
      'No se pudo abrir la galería — revisa el permiso de fotos';

  @override
  String get memoriesTakePhoto => 'Tomar foto';

  @override
  String get memoriesChooseFromGallery => 'Elegir de la galería';

  @override
  String get memoriesCameraError =>
      'No se pudo abrir la cámara. Puedes elegir una foto de tu galería.';

  @override
  String get memoriesTitleRequiredError =>
      'Por favor, agrega un título para este recuerdo';

  @override
  String get memoriesAddNewMemoryTitle => 'Agregar nuevo recuerdo';

  @override
  String get memoriesTapToAddPhoto => 'Toca para agregar una foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Las fotos se almacenan de forma segura en tu cuenta y solo tú puedes verlas. Evita fotos con información sensible.';

  @override
  String get memoriesTitleFieldLabel => 'Título *';

  @override
  String get memoriesTitleFieldHint => 'ej. Primera sonrisa, primeros pasos...';

  @override
  String get memoriesNoteFieldLabel => 'Nota (opcional)';

  @override
  String get memoriesNoteFieldHint => 'Describe este momento especial...';

  @override
  String get memoriesSaveMemoryButton => 'Guardar recuerdo';

  @override
  String get memoriesEmptyTitle => 'Agrega tu primer recuerdo';

  @override
  String get memoriesEmptyBody =>
      'Toca el botón + arriba para agregar\nuna foto o video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Privado y seguro';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Solo tú puedes ver tus recuerdos.';

  @override
  String get memoriesFeatureBackupTitle => 'Copia de seguridad automática';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Tus recuerdos están seguros con nosotros.';

  @override
  String get memoriesFeatureTimelineTitle => 'Línea de tiempo de momentos';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Mira a tu bebé crecer día a día.';

  @override
  String get memoriesSafeFooterTitle => 'Tus recuerdos están seguros';

  @override
  String get memoriesSafeFooterBody =>
      'Mantenemos tus recuerdos privados y seguros.';

  @override
  String get userProfileUpdatedSuccess => '¡Perfil actualizado con éxito!';

  @override
  String get userProfileEditTitle => 'Editar perfil';

  @override
  String get userProfileTapToChangePhoto => 'Toca para cambiar la foto';

  @override
  String get userProfileDisplayNameLabel => 'Nombre para mostrar';

  @override
  String get userProfileYourNameHint => 'Tu nombre';

  @override
  String get userProfileEmailLabel => 'Correo electrónico';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Guardar cambios';

  @override
  String get userProfileEmptyNameError =>
      'El nombre para mostrar no puede estar vacío';

  @override
  String get userProfileSaveFailedError =>
      'Error al guardar el perfil. Por favor, intenta de nuevo.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Configura primero los detalles del bebé';

  @override
  String get profilePhotoUpdated => 'Foto actualizada';

  @override
  String get profilePhotoUpdateFailed => 'No se pudo actualizar la foto';

  @override
  String get profileMetricWeight => 'Peso';

  @override
  String get profileMetricHeight => 'Altura';

  @override
  String get profileMetricHeadCircumference => 'Circunferencia de la cabeza';

  @override
  String get profileWeightHint => 'ej. 5.2';

  @override
  String get profileHeightHint => 'ej. 62.0';

  @override
  String get profileHeadHint => 'ej. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Actualizar $metric';
  }

  @override
  String get profileSignOutTitle => 'Cerrar sesión';

  @override
  String get profileSignOutConfirmBody => '¿Estás seguro?';

  @override
  String get profileSignOutButton => 'Cerrar sesión';

  @override
  String get profileWeightLabel => 'PESO';

  @override
  String get profileHeightLabel => 'ALTURA';

  @override
  String get profileHeadCircLabel => 'CIRC. CABEZA';

  @override
  String get profileEditBabyDetails => 'Editar detalles del bebé';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nombre, cumpleaños, medidas';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profileNotificationsSubtitle => 'Alertas y sonidos';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileLanguageSubtitle => 'Español (México)';

  @override
  String get profileSettings => 'Configuración';

  @override
  String get profileSettingsSubtitle => 'Preferencias generales';

  @override
  String get addReminderScreenTitle => 'Agregar recordatorio';

  @override
  String get addReminderScreenSubtitle => '¿Qué te gustaría agregar?';

  @override
  String get addReminderCategoryMedicineTitle => 'Medicamento';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Establecer recordatorios de medicamentos';

  @override
  String get addReminderCategoryFeedTitle => 'Alimentación';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Establecer recordatorios de alimentación';

  @override
  String get addReminderCategorySleepTitle => 'Sueño';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Establecer recordatorios de hora de sueño';

  @override
  String get addReminderCategoryDoctorTitle => 'Cita médica';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Establecer recordatorios de visita al médico';

  @override
  String get addReminderCategoryCustomTitle => 'Personalizado';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Crear un recordatorio personalizado';

  @override
  String get addReminderCategoryCustomDialogTitle =>
      'Recordatorio personalizado';

  @override
  String get addReminderDialogTitle => 'Agregar recordatorio';

  @override
  String get addReminderScheduleTitleLabel => 'Título del programa';

  @override
  String get addReminderTitleRequiredError => 'El título es obligatorio';

  @override
  String get addReminderDateLabel => 'Fecha';

  @override
  String get addReminderTimeLabel => 'Hora';

  @override
  String get addReminderCustomNoteLabel => 'Nota personalizada (opcional)';

  @override
  String get addReminderCustomNoteHint => 'Dar medicamento después de comer';

  @override
  String get addReminderRepeatLabel => 'Repetir';

  @override
  String get addReminderRepeatScheduleLabel => 'Programación de repetición';

  @override
  String get addReminderRepeatTypeLabel => 'Tipo de repetición';

  @override
  String get addReminderRepeatNever => 'Nunca';

  @override
  String get addReminderRepeatDaily => 'Diariamente';

  @override
  String get addReminderRepeatWeekly => 'Semanalmente';

  @override
  String get addReminderRepeatMonthly => 'Mensualmente';

  @override
  String get addReminderSaveButton => 'Guardar recordatorio';

  @override
  String get addReminderPastTimeError =>
      'Esa hora ya pasó — elige una hora futura';

  @override
  String get addReminderSavedMessage => 'Recordatorio guardado';

  @override
  String get addReminderSaveFailedError =>
      'No se pudo guardar el recordatorio — revisa tu conexión e intenta de nuevo.';

  @override
  String get settingsScreenTitle => 'Configuración';

  @override
  String get settingsAppBarSubtitle =>
      'Configura diseños, preferencias y cuentas.';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsDarkModeLabel => 'Modo oscuro';

  @override
  String get settingsDarkModeSubtitle =>
      'Reduce la fatiga visual en entornos con poca luz.';

  @override
  String get settingsDarkModeOnToast => 'Modo oscuro activado';

  @override
  String get settingsDarkModeOffToast => 'Modo oscuro desactivado';

  @override
  String get settingsSectionLanguageRegion => 'Idioma y región';

  @override
  String get settingsAppLanguageLabel => 'Idioma de la aplicación';

  @override
  String get settingsAppLanguageSubtitle =>
      'Cambia la localización y formatos regionales.';

  @override
  String get settingsSectionPreferences => 'Preferencias';

  @override
  String get settingsNotificationsLabel => 'Notificaciones';

  @override
  String get settingsNotificationsSubtitle =>
      'Recibe actualizaciones de hitos y configuración.';

  @override
  String get settingsMetricUnitsLabel => 'Unidades métricas';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Mostrar detalles de seguimiento en (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Acerca de la aplicación';

  @override
  String get settingsAppVersionLabel => 'Versión de la aplicación';

  @override
  String get settingsAppVersionSubtitle =>
      'Seguimiento de la versión de metadatos de compilación actual.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Política de privacidad';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cómo manejamos los datos de tu bebé.';

  @override
  String get settingsTermsOfUseLabel => 'Términos de uso';

  @override
  String get settingsTermsOfUseSubtitle => 'Acuerdo de uso aceptable.';

  @override
  String get settingsSectionDangerZone => 'Zona de peligro';

  @override
  String get settingsLogoutLabel => 'Cerrar sesión';

  @override
  String get settingsLogoutSubtitle => 'Cerrar sesión en este dispositivo';

  @override
  String get settingsDeleteAccountLabel => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Eliminar permanentemente los detalles de la cuenta y los registros coincidentes.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Cerrar sesión';

  @override
  String get settingsLogoutDialogBody =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get settingsLogoutButton => 'Cerrar sesión';

  @override
  String get settingsCancelButton => 'Cancelar';

  @override
  String get settingsDeleteAccountDialogTitle => 'Eliminar cuenta';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Esto eliminará permanentemente tu cuenta y todos tus datos. Esta acción no se puede deshacer.';

  @override
  String get settingsDeleteButton => 'Eliminar';

  @override
  String get settingsDeleteAccountFailedError =>
      'No se pudo eliminar la cuenta. Revisa tu conexión e intenta de nuevo.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Confirma tu contraseña';

  @override
  String get settingsWrongPasswordError =>
      'Esa contraseña fue incorrecta. Por favor, intenta de nuevo.';

  @override
  String get settingsConfirmPasswordBody =>
      'Ingresa la contraseña de tu cuenta para eliminarla permanentemente.';

  @override
  String get settingsPasswordFieldHint => 'Contraseña';

  @override
  String get settingsOptionsLabel => 'Opciones';

  @override
  String get logsScreenTitle => 'Registros';

  @override
  String get logsScreenSubtitle => 'Todos los registros diarios de tu bebé';

  @override
  String get logsCalendarTab => 'Calendario';

  @override
  String get logsWeeklyTab => 'Semanal';

  @override
  String get logsSummaryFeeding => 'Alimentación';

  @override
  String get logsSummaryMore => 'Más';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/día';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}h ${minutes}m/día';
  }

  @override
  String get logsDailyLogsHeading => 'Registros diarios';

  @override
  String get logsSevenDaysLabel => '7 días';

  @override
  String get logsTodayBadge => 'Hoy';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Cambio de pañal';

  @override
  String get logsKindFeedingBottle => 'Alimentación (Biberón)';

  @override
  String get logsKindSolidFood => 'Alimento sólido';

  @override
  String get logsKindBreastfeedingLeft => 'Lactancia (I)';

  @override
  String get logsKindBreastfeedingRight => 'Lactancia (D)';

  @override
  String get logsEditFailedError =>
      'No se pudo actualizar la entrada. Inténtalo de nuevo.';

  @override
  String get logsEditSavedMessage => 'Hora actualizada';

  @override
  String get logsDeleteConfirmTitle => '¿Eliminar esta entrada?';

  @override
  String get logsDeleteConfirmBody =>
      'Este registro se eliminará de forma permanente. No se puede deshacer.';

  @override
  String get logsDeleteConfirmAction => 'Eliminar';

  @override
  String get logsDeleteFailedError =>
      'No se pudo eliminar la entrada. Inténtalo de nuevo.';

  @override
  String get logsKindGrowth => 'Crecimiento';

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
  String get logsAddNewLogButton => 'Agregar nuevo registro';

  @override
  String get logsEmptyStateForDay => 'Aún no hay registros para este día';

  @override
  String get sleepTrackerTitle => 'Rastreador de sueño';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Registra y monitorea cada\nventana de sueño del bebé.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Iniciado a las $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Guardando...';

  @override
  String get sleepTrackerStopTracking => 'Detener seguimiento';

  @override
  String get sleepTrackerStartLogging => 'Iniciar registro de sueño';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Sueño registrado: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'No se pudo guardar el sueño — revisa tu conexión e intenta de nuevo.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Sueño total registrado hoy';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count registros';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Historial de sueño de hoy';

  @override
  String get sleepTrackerNoEntriesToday =>
      'No hay entradas de sueño registradas hoy';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Error al cargar la tubería de sincronización de datos';

  @override
  String get sleepAnalysisTitle => 'Análisis de sueño';

  @override
  String get sleepAnalysisSubtitle => 'Sigue los patrones de sueño de tu bebé';

  @override
  String get sleepAnalysisEmptyTitle => 'Aún no hay datos de sueño';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Registra una siesta para ver tus patrones';

  @override
  String get sleepAnalysisPerDayTitle => 'Sueño por día';

  @override
  String get sleepAnalysisLast7Days => 'Últimos 7 días';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Desglose diario';

  @override
  String get sleepAnalysisTrackPatternsSubtitle =>
      'Sigue tus patrones de sueño';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Prom/Día';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total de siestas';

  @override
  String get sleepAnalysisLongestLabel => 'Más largo';

  @override
  String get sleepAnalysisTodayLabel => 'Hoy';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siestas',
      one: '1 siesta',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'No hay recordatorios sincronizados';

  @override
  String get remindersSyncErrorBody =>
      'Aún puedes agregar recordatorios — toca + para crear uno.';

  @override
  String get remindersRetryButton => 'Reintentar';

  @override
  String get remindersAddReminderButton => 'Agregar recordatorio';

  @override
  String get remindersNextReminderLabel => 'Siguiente recordatorio';

  @override
  String get remindersCouldNotMarkDone => 'No se pudo marcar como completado';

  @override
  String get remindersDoneButton => 'Hecho';

  @override
  String get remindersTodaySectionTitle => 'Hoy';

  @override
  String get remindersEmptyStateTitle => 'Aún no hay recordatorios';

  @override
  String get remindersEmptyStateBody =>
      'Agrega alimentación, sueño, medicamentos y visitas al médico';

  @override
  String get remindersAddFirstReminderButton =>
      'Agregar tu primer recordatorio';

  @override
  String get remindersCouldNotUpdate => 'No se pudo actualizar el recordatorio';

  @override
  String get remindersUpcomingScheduleHeading => 'Próximo programa';

  @override
  String get remindersCompletedTasksHeading => 'Tareas completadas';

  @override
  String get remindersDeleteDialogTitle => '¿Eliminar recordatorio?';

  @override
  String get remindersDeleteButton => 'Eliminar';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hoy • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Mañana • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Tabla de dieta del bebé';

  @override
  String get dietChartAppBarSubtitle => 'Comidas saludables para cada etapa';

  @override
  String get dietChartStage0To4Label => '0–4 meses';

  @override
  String get dietChartStage0To4Title => 'Solo leche';

  @override
  String get dietChartStage0To4Feed1 => 'Leche materna a demanda';

  @override
  String get dietChartStage0To4Feed2 => 'Fórmula a demanda';

  @override
  String get dietChartStage0To4Feed3 => 'Alimentar de 8 a 12 veces en 24 horas';

  @override
  String get dietChartStage0To4Tip =>
      'Los recién nacidos tienen estómagos pequeños. Las tomas frecuentes les ayudan a crecer y estar satisfechos.';

  @override
  String get dietChartStage4To6Label => '4–6 meses';

  @override
  String get dietChartStage4To6Title => 'Observa la preparación\npara sólidos';

  @override
  String get dietChartStage4To6Feed1 =>
      'La leche materna o fórmula sigue siendo el alimento principal';

  @override
  String get dietChartStage4To6Feed2 =>
      'Puedes comenzar a introducir alimentos de un solo ingrediente';

  @override
  String get dietChartStage4To6Feed3 =>
      'Ofrece pequeñas cantidades, 1 a 2 veces al día';

  @override
  String get dietChartStage4To6AvoidCereals => 'Cereales antes de estar listos';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Leche de vaca';

  @override
  String get dietChartStage4To6Tip =>
      'Busca señales: buen control de cabeza, se sienta con apoyo, muestra interés en la comida.';

  @override
  String get dietChartStage6To8Label => '6–8 meses';

  @override
  String get dietChartStage6To8Title => 'Comenzar primeros alimentos';

  @override
  String get dietChartStage6To8Feed1 => 'Purés de frutas y verduras';

  @override
  String get dietChartStage6To8Feed2 =>
      'Alimentos ricos en hierro como lentejas o cereales';

  @override
  String get dietChartStage6To8Feed3 => 'Continuar con leche materna o fórmula';

  @override
  String get dietChartStage6To8Tip =>
      'Introduce un alimento a la vez y espera 3 días antes de probar otro.';

  @override
  String get dietChartStage8To12Label => '8–12 meses';

  @override
  String get dietChartStage8To12Title => 'Alimentos con los dedos';

  @override
  String get dietChartStage8To12Feed1 =>
      'Alimentos blandos para comer con los dedos';

  @override
  String get dietChartStage8To12Feed2 => 'Huevos, yogur, queso';

  @override
  String get dietChartStage8To12Feed3 => 'Comida familiar sin especias';

  @override
  String get dietChartStage8To12Tip =>
      'Fomenta la autoalimentación para mejorar las habilidades motoras.';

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
  String get dietChartAvoidWater => 'Agua';

  @override
  String get dietChartAvoidJuice => 'Jugo';

  @override
  String get dietChartAvoidSolids => 'Sólidos';

  @override
  String get dietChartAvoidHoney => 'Miel';

  @override
  String get dietChartAvoidSalt => 'Sal';

  @override
  String get dietChartAvoidSugar => 'Azúcar';

  @override
  String get dietChartAvoidWholeNuts => 'Frutos secos enteros';

  @override
  String get dietChartAvoidPopcorn => 'Palomitas de maíz';

  @override
  String get dietChartAvoidWholeGrapes => 'Uvas enteras';

  @override
  String get dietChartAvoidHardFoods => 'Alimentos duros';

  @override
  String get dietChartMealPlannerTitle => 'Planificador de comidas';

  @override
  String get dietChartMealPlannerSubtitle => 'Planifica comidas y alimentación';

  @override
  String get dietChartToggleDaily => 'Diario';

  @override
  String get dietChartToggleWeekly => 'Semanal';

  @override
  String get dietChartColumnTime => 'Hora';

  @override
  String get dietChartColumnMeal => 'Comida';

  @override
  String get dietChartColumnFood => 'Alimento';

  @override
  String get dietChartColumnQuantity => 'Cantidad';

  @override
  String get dietChartColumnAction => 'Acción';

  @override
  String get dietChartAddMealButton => 'Agregar comida';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Desayuno';

  @override
  String get dietChartMealSnack => 'Snack';

  @override
  String get dietChartMealLunch => 'Almuerzo';

  @override
  String get dietChartMealDinner => 'Cena';

  @override
  String get dietChartFoodBananaPuree => 'Puré de plátano';

  @override
  String get dietChartFoodApplePuree => 'Puré de manzana';

  @override
  String get dietChartFoodRiceCereal => 'Cereal de arroz';

  @override
  String get dietChartFoodPearPuree => 'Puré de pera';

  @override
  String get dietChartFoodMashedVegetables => 'Puré de verduras';

  @override
  String get dietChartQty2Tbsp => '2 cdas';

  @override
  String get dietChartQty3Tbsp => '3 cdas';

  @override
  String get dietChartAddMealTitle => 'Agregar comida';

  @override
  String get dietChartEditMealTitle => 'Editar comida';

  @override
  String get dietChartTimeFieldLabel => 'Hora (ej. 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Comida (ej. Snack)';

  @override
  String get dietChartFoodFieldLabel => 'Alimento';

  @override
  String get dietChartQuantityFieldLabel => 'Cantidad';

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
      'La franja de color muestra los percentiles 15 a 85 de los Patrones de Crecimiento Infantil de la OMS (2006): la mayoría de los bebés están dentro de ella. Es una herramienta de seguimiento, no un diagnóstico: tu pediatra es la mejor guía para el crecimiento de tu bebé.';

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
  String get dietChartDefaultMealName => 'Comida';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Se eliminó $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Deshacer';

  @override
  String get dietChartNowBadge => 'AHORA';

  @override
  String get dietChartWhatToFeedLabel => 'Qué alimentar';

  @override
  String get dietChartAvoidLabel => 'Evitar';

  @override
  String get dietChartUniqueBabyTitle => 'Cada bebé es único';

  @override
  String get dietChartUniqueBabyBody =>
      'Sigue las señales de tu bebé y consulta a tu pediatra.';

  @override
  String get soundsAppBarTitle => 'Sonidos y canciones de cuna';

  @override
  String get soundsAppBarSubtitle => 'Calma a tu bebé. Suavemente.';

  @override
  String get soundsTabAllSounds => 'Todos los sonidos';

  @override
  String get soundsTabFavorites => 'Favoritos';

  @override
  String get soundsNoFavoritesYet => 'Aún no hay favoritos agregados.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'No se pudo reproducir $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Audio ambiental';

  @override
  String get soundsSleepTimerLabel => 'Temporizador de sueño';

  @override
  String get soundsSleepChipOff => 'Apagado';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Detener';

  @override
  String get soundNameAbcdSong => 'Canción del abecedario';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Oveja Negra';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Canción de cuna de Brahms';

  @override
  String get soundNameCalmingRain => 'Lluvia relajante';

  @override
  String get soundNameHeadShoulders => 'Cabeza, hombros';

  @override
  String get soundNameHeartbeat => 'Latido del corazón';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Tarareo';

  @override
  String get soundNameHushLittleBaby => 'Duérmete niño';

  @override
  String get soundNameIAmALittleTeapot => 'Soy una tetera';

  @override
  String get soundNameIfYoureHappy => 'Si estás feliz';

  @override
  String get soundNameIncyWincySpider => 'Araña pequeñita';

  @override
  String get soundNameLowPinkNoise => 'Ruido rosa bajo';

  @override
  String get soundNameLullaby => 'Canción de cuna';

  @override
  String get soundNameMaryHadALittleLamb => 'María tenía un corderito';

  @override
  String get soundNameOldMacDonald => 'El viejo MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Un, dos, abróchame el zapato';

  @override
  String get soundNamePatACake => 'Palmas, palmitas';

  @override
  String get soundNamePeaceRelaxRain => 'Lluvia de paz y relajación';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Rema, rema tu bote';

  @override
  String get soundNameSoftBrownNoise => 'Ruido marrón suave';

  @override
  String get soundNameSoftLullabySpanish => 'Canción de cuna suave (Español)';

  @override
  String get soundNameSoothingOceanWaves => 'Olas del mar relajantes';

  @override
  String get soundNameTheForestIsDreaming => 'El bosque está soñando';

  @override
  String get soundNameTwinkleTwinkle => 'Estrellita dónde estás';

  @override
  String get soundNameWheelsOnTheBus => 'Las ruedas del autobús';

  @override
  String get soundNameWhiteNoise => 'Ruido blanco';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Demasiado corto para registrar — sueño descartado';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Sueño registrado · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'iniciado a las $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'ventana pasada — ofrecer sueño ahora';

  @override
  String get sleepPredictionSleepingNowLabel => 'DURMIENDO AHORA';

  @override
  String get sleepPredictionBedtimeLabel => 'HORA DE DORMIR';

  @override
  String get sleepPredictionNextNapLabel => 'PRÓXIMA SIESTA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'en $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Mejor ventana: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Programa de sueño';

  @override
  String get sleepPredictionLearningEllipsis => 'Aprendiendo...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence confianza';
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
      'Es una orientación, no un consejo médico. Cada bebé es diferente: sigue las señales de tu bebé y consulta con tu pediatra si te preocupa el sueño.';

  @override
  String get sleepConfidenceHighBadge => 'Confianza alta';

  @override
  String get sleepConfidenceMediumBadge => 'Confianza media';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Próxima siesta: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Hora de dormir: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'La siesta se acerca 😴';

  @override
  String get sleepReminderBedtimeTitle => 'La hora de dormir se acerca 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'La ventana de sueño del bebé se abre alrededor de las $time: empieza a calmar el ambiente.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Durmiendo ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min ventana de vigilia (personalizada)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min ventana de vigilia';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Última vigilia';

  @override
  String get sleepPredictionCompletedLabel => 'Completado';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Hora de dormir';

  @override
  String get sleepPredictionNextNapTileTitle => 'Próxima siesta';

  @override
  String get sleepPredictionNowLabel => 'Ahora';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'En $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Siesta siguiente';

  @override
  String get sleepPredictionEstimatedLabel => 'Estimado';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Basado en normas de edad por ahora — registra siestas durante 3–5 días y esta predicción se personalizará para tu bebé.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Trata esto como un pronóstico del tiempo — observa también las señales de sueño: frotarse los ojos, bostezar, desconectarse.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Tiempo de vigilia';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Durmiendo — temporizador de vigilia pausado';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min de $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'El bebé está durmiendo — toca Detener abajo cuando despierte';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Registra un sueño para comenzar a seguir el tiempo de vigilia';

  @override
  String get sleepPredictionStatusOvertired =>
      'Pasada la ventana — el bebé puede estar sobrecansado';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'El bebé puede tener sueño pronto';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'El bebé debería estar cómodamente despierto';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Línea de tiempo de hoy';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Aún no hay sueño registrado hoy — inicia una siesta para construir tu línea de tiempo.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Siesta $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Despierto';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Próxima siesta (Predicha)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Observa si bosteza, se frota los ojos o está inquieto — la señal real es el bebé, no el reloj.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Registra más siestas para mejorar la precisión';

  @override
  String get sleepPredictionLogASleepButton => 'Registrar un sueño';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Durmiendo ${minutes}m — toca para detener y registrar';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Iniciar sueño ahora';

  @override
  String get sleepPredictionSomethingWentWrong => 'Algo salió mal';

  @override
  String get bfScreenTitle => 'Lactancia materna';

  @override
  String get bfSessionInProgress => 'Sesión en progreso...';

  @override
  String get bfTrackNursingSessions => 'Sigue las sesiones de lactancia.';

  @override
  String get bfLogAndStopButton => 'Registrar y detener';

  @override
  String get bfStartSessionButton => 'Iniciar sesión';

  @override
  String get bfSelectSideLabel => 'Seleccionar lado';

  @override
  String get bfSideLeft => 'Izquierda';

  @override
  String get bfSideRight => 'Derecha';

  @override
  String get bfSideBoth => 'Ambos';

  @override
  String get bfAddNotesHint => 'Agregar notas...';

  @override
  String get bfTodaysSessionsHeading => 'Sesiones de hoy';

  @override
  String bfSideLabel(String side) {
    return 'Lado $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Error al cargar';

  @override
  String get bfSaveError =>
      'No se pudo guardar — revisa tu conexión e intenta de nuevo.';

  @override
  String get mythBustersTitle => 'Cazadores de mitos';

  @override
  String get mythBustersSubtitle => 'Toca un mito para revelar la verdad.';

  @override
  String get mythBustersMythBadge => 'MITO';

  @override
  String get mythBustersFactBadge => 'HECHO';

  @override
  String get mythCategoryFeeding => 'Alimentación';

  @override
  String get mythCategoryCrying => 'Llanto';

  @override
  String get mythCategorySleep => 'Sueño';

  @override
  String get mythCategoryHealth => 'Salud';

  @override
  String get mythCategoryDevelopment => 'Desarrollo';

  @override
  String get mythBuster1Myth =>
      'A los bebés se les debe dar miel para calmar los cólicos o por sabor.';

  @override
  String get mythBuster1Fact =>
      'La miel NUNCA debe darse a bebés menores de 12 meses. Puede contener esporas de Clostridium botulinum que causan botulismo infantil, una enfermedad paralítica potencialmente mortal. El intestino de un bebé no puede prevenir la germinación de esporas como el de un adulto.';

  @override
  String get mythBuster2Myth =>
      'Dar agua ayuda a mantener al bebé hidratado, especialmente en climas cálidos.';

  @override
  String get mythBuster2Fact =>
      'Los bebés menores de 6 meses obtienen toda la hidratación que necesitan de la leche materna o fórmula, que es 87–88% agua. Dar agua extra diluye el sodio en la sangre (hiponatremia) y puede causar convulsiones. También reduce la ingesta y producción de leche.';

  @override
  String get mythBuster3Myth =>
      'Los bebés alimentados con fórmula duermen más y mejor que los bebés amamantados.';

  @override
  String get mythBuster3Fact =>
      'Los estudios muestran que los bebés alimentados con fórmula pueden tener tramos de sueño ligeramente más largos al principio, pero esto no se traduce en mejores resultados generales de sueño. Los bebés amamantados se despiertan con más frecuencia porque la leche materna se digiere más rápido; esto es biológicamente normal y protector.';

  @override
  String get mythBuster4Myth =>
      'Dejar que tu bebé llore desde el nacimiento enseña independencia.';

  @override
  String get mythBuster4Fact =>
      'Los recién nacidos son neurológicamente incapaces de calmarse por sí mismos antes de los 4–6 meses. Responder rápidamente al llanto infantil construye un apego seguro y regulación emocional. La investigación muestra que la crianza receptiva en la infancia NO produce niños dependientes.';

  @override
  String get mythBuster5Myth => 'Si tu bebé está llorando, debe tener hambre.';

  @override
  String get mythBuster5Fact =>
      'El hambre es solo una razón por la que los bebés lloran. Otras incluyen sobrecansancio, sobreestimulación, gases atrapados, incomodidad por temperatura, pañal mojado, necesidad de contacto o dolor. Usar una lista de verificación de alimentación antes de ofrecer cada toma evita la sobrealimentación.';

  @override
  String get mythBuster6Myth =>
      'Los bebés deberían dormir toda la noche a los 3 meses.';

  @override
  String get mythBuster6Fact =>
      'Despertarse por la noche es biológicamente normal para los bebés durante el primer año y más allá. Despertarse con frecuencia apoya la lactancia, permite a los padres revisar al bebé y puede incluso ser protector contra el SMSL. \"Dormir toda la noche\" está definido culturalmente, no es un hito del desarrollo.';

  @override
  String get mythBuster7Myth =>
      'Un baño tibio antes de dormir siempre hará que tu bebé duerma.';

  @override
  String get mythBuster7Fact =>
      'El baño provoca un aumento y luego una caída rápida en la temperatura corporal que promueve el sueño en algunos bebés, pero puede estimular a otros. Observa a tu bebé: si los baños los energizan, mueve la hora del baño a la mañana.';

  @override
  String get mythBuster8Myth => 'La dentición causa fiebre alta y diarrea.';

  @override
  String get mythBuster8Fact =>
      'La dentición puede causar babeo leve, dolor de encías y un ligero aumento de temperatura (por debajo de 38°C). Una fiebre superior a 38°C y la diarrea no son causadas por la dentición; indican infección y requieren evaluación médica. Usar la dentición como explicación general puede retrasar el diagnóstico.';

  @override
  String get mythBuster9Myth =>
      'Poner kajal (kohl) dentro o alrededor de los ojos de un bebé es tradicional y seguro.';

  @override
  String get mythBuster9Fact =>
      'El kajal/surma comercial contiene plomo, que se absorbe directamente a través de la mucosa ocular y la piel. La exposición al plomo causa daño neurológico irreversible y retrasos en el desarrollo. Ninguna cantidad de plomo es segura para un bebé. Esta práctica, aunque bien intencionada, plantea graves riesgos para la salud.';

  @override
  String get mythBuster10Myth =>
      'Los andadores ayudan a los bebés a aprender a caminar más rápido.';

  @override
  String get mythBuster10Fact =>
      'Múltiples estudios muestran que los andadores en realidad RETRASAN caminar hasta 3–4 semanas. Permiten que los bebés se muevan sin desarrollar la fuerza central y de las piernas necesaria para caminar de forma independiente. También son la principal causa de lesiones por caídas en escaleras y están prohibidos en Canadá. Elige un centro de actividades estacionario en su lugar.';

  @override
  String get mythBuster11Myth =>
      'Exponer a un bebé a dos idiomas los confunde y retrasa el habla.';

  @override
  String get mythBuster11Fact =>
      'La investigación muestra consistentemente que la exposición bilingüe no causa retraso en el lenguaje. Los bebés bilingües pueden mezclar idiomas brevemente (cambio de código), lo cual es una señal de competencia, no de confusión. Desarrollan el mismo vocabulario total en ambos idiomas que sus pares monolingües.';

  @override
  String get mythBuster12Myth =>
      'Masajear a un bebé con aceite estira las extremidades y los hace más fuertes.';

  @override
  String get mythBuster12Fact =>
      'El masaje suave para bebés con aceite de coco o sésamo es beneficioso para el vínculo, la hidratación de la piel y el aumento de peso en bebés prematuros. Sin embargo, estirar o doblar las extremidades a la fuerza — una práctica a veces llamada malish — puede causar fracturas, lesiones articulares y dolor. El masaje siempre debe ser suave y seguir las señales del bebé.';

  @override
  String get mythBuster13Myth =>
      'El calostro (la primera leche amarilla espesa) está sucio y debe desecharse.';

  @override
  String get mythBuster13Fact =>
      'El calostro es la alimentación más valiosa de la vida de un bebé, a menudo llamada \"oro líquido\". Está lleno de anticuerpos, proteínas y glóbulos blancos que recubren el intestino del recién nacido y protegen contra infecciones. Desecharlo priva al bebé de su primera inmunización. Alimenta con calostro dentro de la primera hora de nacimiento siempre que sea posible.';

  @override
  String get mythBuster14Myth =>
      'Dar agua con azúcar, agua con miel o janam ghutti a un recién nacido es una tradición saludable.';

  @override
  String get mythBuster14Fact =>
      'Las alimentaciones pre-lactancia (cualquier cosa antes de la leche materna) aumentan el riesgo de infección, interfieren con la lactancia y pueden causar peligrosas oscilaciones de azúcar en la sangre. La OMS y la IAP recomiendan absolutamente nada más que leche materna (o fórmula prescrita) durante los primeros 6 meses. La miel adicionalmente conlleva riesgo de botulismo antes de los 12 meses.';

  @override
  String get mythBuster15Myth =>
      'Comenzar con sólidos temprano ayuda al bebé a dormir toda la noche.';

  @override
  String get mythBuster15Fact =>
      'Los estudios controlados muestran que agregar cereal o sólidos antes de los 6 meses NO mejora el sueño nocturno — despertarse por la noche es impulsado por el desarrollo, no solo por el hambre. Los sólidos tempranos aumentan el riesgo de malestar estomacal, alergias y reducción de la ingesta de leche. Comienza con sólidos alrededor de los 6 meses cuando el bebé muestre señales de preparación.';

  @override
  String get mythBuster16Myth =>
      'Afeitar la cabeza de un bebé hace que el cabello crezca más grueso y fuerte.';

  @override
  String get mythBuster16Fact =>
      'El grosor del cabello está determinado por la genética y los folículos debajo de la piel — afeitar no puede cambiarlo. El cabello del recién nacido se desprende naturalmente y se reemplaza en el primer año independientemente. La ceremonia mundan es una tradición cultural significativa, pero no tiene efecto en la calidad futura del cabello, por lo que no hay razón médica para hacerlo.';

  @override
  String get mythBuster17Myth =>
      'Un bebé con fiebre debe estar bien abrigado para \"sudarla\".';

  @override
  String get mythBuster17Fact =>
      'Abrigar a un bebé con fiebre atrapa el calor y empuja la temperatura más alto — peligroso en bebés. Viste a un bebé con fiebre con ropa ligera, mantén la habitación cómoda, ofrece tomas adicionales y usa dosis de paracetamol aprobadas por el médico. Cualquier fiebre ≥38°C antes de los 3 meses necesita un médico inmediatamente.';

  @override
  String get mythBuster18Myth =>
      'El talco mantiene al bebé seco y previene erupciones.';

  @override
  String get mythBuster18Fact =>
      'Las partículas de talco inhaladas pueden dañar seriamente los pulmones del bebé, y el polvo hace poco para prevenir la erupción del pañal. La guía pediátrica ahora aconseja no usar polvos sueltos en absoluto. Para la prevención de erupciones, usa cambios rápidos, secado suave y una crema de barrera de óxido de zinc en su lugar.';

  @override
  String get mythBuster19Myth => 'Cargar a tu bebé demasiado lo malcriará.';

  @override
  String get mythBuster19Fact =>
      'No puedes malcriar a un bebé con contacto. Cargar de forma receptiva en los primeros meses reduce las hormonas del estrés, apoya el desarrollo cerebral, mejora la alimentación y construye un apego seguro. Los bebés que son cargados y atendidos de manera confiable realmente se convierten en niños pequeños MÁS independientes, no menos.';

  @override
  String get mythBuster20Myth =>
      'Dejar que un bebé se pare o rebote en tu regazo causa piernas arqueadas.';

  @override
  String get mythBuster20Fact =>
      'El arqueamiento leve de las piernas es normal en todos los bebés y se endereza naturalmente a los 2–3 años. Estar de pie con apoyo y rebotar no dobla los huesos — fortalece los músculos de las piernas y es una parte saludable del desarrollo motor. El arqueamiento persistente o que empeora después de los 2 años es lo que merece una revisión médica.';

  @override
  String get historyScreenTitle => 'Historial';

  @override
  String get historyScreenSubtitle => 'Todas tus actividades registradas';

  @override
  String get historyDateToday => 'Hoy';

  @override
  String get historyDateYesterday => 'Ayer';

  @override
  String get historyNoEntriesYet => 'Aún no hay entradas';

  @override
  String get historyStartTrackingPrompt =>
      'Comienza a registrar para ver la actividad aquí';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Error al cargar el historial';

  @override
  String get historyRetryButton => 'Reintentar';

  @override
  String get historyTypeFeed => 'Alimentación';

  @override
  String get historyTypeBreastfeed => 'Lactancia';

  @override
  String get historyTypeBreastLeft => 'Pecho (I)';

  @override
  String get historyTypeBreastRight => 'Pecho (D)';

  @override
  String get historyTypeBottle => 'Biberón';

  @override
  String get historyTypeSolidFood => 'Alimento sólido';

  @override
  String get historyTypePump => 'Extractor';

  @override
  String get historyTypeDiaper => 'Pañal';

  @override
  String get historyTypeSleep => 'Sueño';

  @override
  String get historyTypeWater => 'Agua';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Crecimiento';

  @override
  String get historyTypeActivity => 'Actividad';

  @override
  String historyMlBottle(String ml) {
    return 'Biberón de ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Alimento sólido';

  @override
  String get historyLeftSide => 'Lado izquierdo';

  @override
  String get historyRightSide => 'Lado derecho';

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
  String get historySleepSession => 'Sesión de sueño';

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
    return '$celsius°C — Fiebre';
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
  String get helpTipsAppBarTitle => 'Consejos y ayuda';

  @override
  String get helpTipsAppBarSubtitle =>
      'Orientación suave para los\nprimeros 12 meses.';

  @override
  String get helpTipsSearchHint => 'Buscar consejos...';

  @override
  String get helpTipsCategoryAll => 'Todos';

  @override
  String get helpTipsCategoryFeeding => 'Alimentación';

  @override
  String get helpTipsCategorySleep => 'Sueño';

  @override
  String get helpTipsCategoryCrying => 'Llanto';

  @override
  String get helpTipsCategoryGrowth => 'Crecimiento';

  @override
  String get helpTipsCategoryCare => 'Cuidado';

  @override
  String get helpTipsMostPopularSectionTitle => 'Más popular';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Esenciales para el sueño';

  @override
  String get helpTipsViewAllLink => 'Ver todo ›';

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
      'Solo orientación general — sigue siempre el consejo de tu pediatra.';

  @override
  String get helpTipsCard1Title => 'Hora de comer y qué alimentar';

  @override
  String get helpTipsCard1Subtitle =>
      'Alimentación basada en hitos de 0 a 12 meses.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 meses: solo leche materna o fórmula — no se necesita agua, jugo o sólidos.';

  @override
  String get helpTipsCard1Point2 =>
      'Los recién nacidos se alimentan de 8 a 12 veces al día; alimenta a demanda, no por reloj.';

  @override
  String get helpTipsCard1Point3 =>
      'Alrededor de los 6 meses: comienza con sólidos cuando el bebé se siente con apoyo y muestra interés en la comida.';

  @override
  String get helpTipsCard1Point4 =>
      'Primeros alimentos: purés ricos en hierro como cereal fortificado, lentejas, puré de verduras.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 meses: 2–3 comidas sólidas pequeñas al día junto con tomas de leche.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 meses: alimentos blandos para comer con los dedos; deja que el bebé se autoalimente para desarrollar habilidades.';

  @override
  String get helpTipsCard1Point7 =>
      'Evita la miel antes del año y la sal o azúcar añadida en la comida del bebé.';

  @override
  String get helpTipsCard2Title => 'Alergias y alimentos alergénicos';

  @override
  String get helpTipsCard2Subtitle =>
      'Introducción segura de maní, huevo, lácteos.';

  @override
  String get helpTipsCard2Point1 =>
      'Introduce alérgenos (maní, huevo, lácteos, trigo, pescado) uno a la vez desde los ~6 meses.';

  @override
  String get helpTipsCard2Point2 =>
      'La introducción temprana es protectora — retrasar NO previene alergias.';

  @override
  String get helpTipsCard2Point3 =>
      'Ofrece una pequeña cantidad por la mañana para que puedas observar reacciones durante el día.';

  @override
  String get helpTipsCard2Point4 =>
      'Espera 2–3 días antes de agregar otro alérgeno nuevo.';

  @override
  String get helpTipsCard2Point5 =>
      'Signos de reacción leve: erupción alrededor de la boca, urticaria, vómitos — llama a tu médico.';

  @override
  String get helpTipsCard2Point6 =>
      'Dificultad para respirar, hinchazón de cara/lengua o flacidez = emergencia, busca ayuda inmediatamente.';

  @override
  String get helpTipsCard2Point7 =>
      'Sigue ofreciendo alérgenos tolerados regularmente para mantener la tolerancia.';

  @override
  String get helpTipsCard3Title => 'Ayuda con la lactancia materna';

  @override
  String get helpTipsCard3Subtitle =>
      'Agarre, suministro, extracción, destete.';

  @override
  String get helpTipsCard3Point1 =>
      'Un buen agarre: boca del bebé bien abierta, barbilla tocando el pecho, más areola visible sobre el labio superior.';

  @override
  String get helpTipsCard3Point2 =>
      'La alimentación no debe ser dolorosa — el dolor persistente suele significar un agarre superficial.';

  @override
  String get helpTipsCard3Point3 =>
      'El suministro funciona a demanda: cuanto más se alimenta el bebé (o más extraes), más leche produces.';

  @override
  String get helpTipsCard3Point4 =>
      'Espera alimentación en racimo por las noches y durante los brotes de crecimiento — es normal, no es bajo suministro.';

  @override
  String get helpTipsCard3Point5 =>
      'Suficientes pañales mojados (6+ al día después del día 5) es la mejor señal de que el bebé está recibiendo suficiente.';

  @override
  String get helpTipsCard3Point6 =>
      'Almacena leche extraída: ~4 horas a temperatura ambiente, 4 días en refrigerador, 6 meses en congelador.';

  @override
  String get helpTipsCard3Point7 =>
      'Desteta gradualmente — elimina una toma cada pocos días para evitar la congestión.';

  @override
  String get helpTipsCard4Title => 'Alimentación con fórmula';

  @override
  String get helpTipsCard4Subtitle =>
      'Elegir, mezclar, almacenar, biberón a ritmo.';

  @override
  String get helpTipsCard4Point1 =>
      'Cualquier fórmula infantil fortificada con hierro que le siente bien a tu bebé está bien — caro ≠ mejor.';

  @override
  String get helpTipsCard4Point2 =>
      'Sigue siempre la proporción exacta de agua a polvo de la lata; nunca diluyas ni concentres.';

  @override
  String get helpTipsCard4Point3 =>
      'Usa agua segura; para bebés pequeños hierve y enfría el agua donde se recomiende.';

  @override
  String get helpTipsCard4Point4 =>
      'Desecha la fórmula dejada a temperatura ambiente por más de 1 hora después de que comienza una toma.';

  @override
  String get helpTipsCard4Point5 =>
      'Los biberones preparados duran hasta 24 horas en el refrigerador — nunca recalientes dos veces.';

  @override
  String get helpTipsCard4Point6 =>
      'Intenta la alimentación con biberón a ritmo: mantén al bebé erguido, biberón horizontal, deja que el bebé haga pausas.';

  @override
  String get helpTipsCard4Point7 =>
      'Cambiar de marca rara vez soluciona la inquietud — habla con tu médico antes de cambiar.';

  @override
  String get helpTipsCard5Title => 'Sueño – Programas y sueño seguro';

  @override
  String get helpTipsCard5Subtitle =>
      'Horas por edad, siestas, despertares nocturnos, ABC del sueño seguro.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC del sueño seguro: Solo, boca Arriba, en una Cuna — cada sueño, cada vez.';

  @override
  String get helpTipsCard5Point2 =>
      'Mantén la cuna despejada: sin almohadas, mantas, protectores o juguetes blandos en el primer año.';

  @override
  String get helpTipsCard5Point3 =>
      'Los recién nacidos duermen 14–17h en tramos cortos; a los 6 meses muchos hacen noches más largas.';

  @override
  String get helpTipsCard5Point4 =>
      'Observa las ventanas de vigilia, no el reloj — un bebé sobrecansado lucha más contra el sueño.';

  @override
  String get helpTipsCard5Point5 =>
      'Una rutina corta y consistente antes de dormir (baño, alimentación, canción) señala que el sueño se acerca.';

  @override
  String get helpTipsCard5Point6 =>
      'Los despertares nocturnos son normales hasta bien entrado el primer año — se reducen gradualmente.';

  @override
  String get helpTipsCard5Point7 =>
      'Comparte habitación (no cama) durante al menos los primeros 6 meses.';

  @override
  String get helpTipsCard6Title => 'Entendiendo los llantos';

  @override
  String get helpTipsCard6Subtitle => 'Tipos de llanto y cómo calmar.';

  @override
  String get helpTipsCard6Point1 =>
      'Los llantos de hambre son rítmicos y aumentan; los llantos de dolor son repentinos y agudos.';

  @override
  String get helpTipsCard6Point2 =>
      'Ejecuta la lista de verificación: hambre → pañal → cansado → demasiado calor/frío → necesita consuelo.';

  @override
  String get helpTipsCard6Point3 =>
      'Las 5 S calman a la mayoría de los bebés: envolver (swaddle), posición lateral/estómago, shush (sonido), balanceo (swing), succión (suck).';

  @override
  String get helpTipsCard6Point4 =>
      'El llanto de la \"hora de brujas\" de la tarde alcanza su punto máximo alrededor de las 6 semanas y disminuye a los 3–4 meses.';

  @override
  String get helpTipsCard6Point5 =>
      'Cólico = 3+ horas de llanto, 3+ días a la semana en un bebé sano — pasa, no es tu culpa.';

  @override
  String get helpTipsCard6Point6 =>
      'Está bien dejar al bebé en un lugar seguro y tomarse un respiro de 5 minutos.';

  @override
  String get helpTipsCard6Point7 =>
      '¿El llanto suena inusual, débil o con fiebre? Contacta a tu pediatra.';

  @override
  String get helpTipsCard7Title => 'Hitos de crecimiento';

  @override
  String get helpTipsCard7Subtitle =>
      'Objetivos de peso, altura, circunferencia de la cabeza.';

  @override
  String get helpTipsCard7Point1 =>
      'La mayoría de los bebés recuperan su peso al nacer a las 2 semanas y lo duplican a los ~5 meses.';

  @override
  String get helpTipsCard7Point2 =>
      'Seguir su PROPIA curva de crecimiento importa más que cualquier número único.';

  @override
  String get helpTipsCard7Point3 =>
      'Registra el peso, la longitud y la circunferencia de la cabeza en cada chequeo.';

  @override
  String get helpTipsCard7Point4 =>
      'Los grandes saltos ocurren alrededor de los brotes de crecimiento: ~3 semanas, 6 semanas, 3 meses, 6 meses.';

  @override
  String get helpTipsCard7Point5 =>
      'Los rangos de hitos son amplios — gatear en cualquier momento entre 6–11 meses es normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Registra las medidas en el Rastreador para ver la curva con el tiempo.';

  @override
  String get helpTipsCard7Point7 =>
      '¿Cruzando dos líneas de percentil hacia arriba o hacia abajo? Vale la pena discutirlo con tu médico.';

  @override
  String get helpTipsCard8Title => 'Dentición';

  @override
  String get helpTipsCard8Subtitle =>
      'Señales, alivio y lo que NO es dentición.';

  @override
  String get helpTipsCard8Point1 =>
      'El primer diente suele aparecer entre los 4–10 meses (rango normal enorme).';

  @override
  String get helpTipsCard8Point2 =>
      'Señales reales: babeo, masticar todo, encías hinchadas, inquietud leve.';

  @override
  String get helpTipsCard8Point3 =>
      'NO es dentición: fiebre alta, diarrea, erupción — consulta a un médico por eso.';

  @override
  String get helpTipsCard8Point4 =>
      'Calma con un mordedor frío (no congelado) o un paño limpio y frío para masticar.';

  @override
  String get helpTipsCard8Point5 =>
      'Evita geles/collares de dentición — conllevan riesgos reales y poco beneficio.';

  @override
  String get helpTipsCard8Point6 =>
      'Comienza a cepillar desde el primer diente con una pizca de pasta dental con flúor del tamaño de un grano de arroz.';

  @override
  String get helpTipsCard9Title => 'Baño y cuidado de la piel';

  @override
  String get helpTipsCard9Subtitle =>
      'Frecuencia de baño, cuidado del cordón, piel seca.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 baños a la semana son suficientes para bebés pequeños — los baños diarios resecan la piel.';

  @override
  String get helpTipsCard9Point2 =>
      'Baña con esponja hasta que el muñón del cordón se caiga (1–3 semanas); mantén el muñón seco.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura del agua ~37–38°C — prueba siempre con tu muñeca o codo primero.';

  @override
  String get helpTipsCard9Point4 =>
      'Nunca dejes al bebé desatendido en el agua, ni siquiera por un momento.';

  @override
  String get helpTipsCard9Point5 =>
      'Una crema hidratante sin fragancia después de los baños ayuda a la piel seca o escamosa.';

  @override
  String get helpTipsCard9Point6 =>
      'El acné del bebé y la costra láctea leve son normales y desaparecen por sí solos.';

  @override
  String get helpTipsCard10Title => 'Conceptos básicos de pañales';

  @override
  String get helpTipsCard10Subtitle =>
      'Frecuencia de cambio, prevención y cuidado de erupciones.';

  @override
  String get helpTipsCard10Point1 =>
      'Espera de 6–10 cambios de pañal al día en las semanas de recién nacido.';

  @override
  String get helpTipsCard10Point2 =>
      'Cambia poco después de cada caca; durante la noche, un cambio en la hora de alimentación es suficiente a menos que esté sucio.';

  @override
  String get helpTipsCard10Point3 =>
      'Previene erupciones: cambia rápidamente, seca con palmaditas y da algo de tiempo diario sin pañal.';

  @override
  String get helpTipsCard10Point4 =>
      'Una crema de barrera espesa de óxido de zinc a la primera señal de enrojecimiento funciona mejor.';

  @override
  String get helpTipsCard10Point5 =>
      'Una erupción que es de color rojo brillante, con ampollas o que dura 3+ días necesita la mirada de un médico.';

  @override
  String get helpTipsCard10Point6 =>
      'Limpia de adelante hacia atrás, especialmente para las niñas.';

  @override
  String get helpTipsCard11Title => 'Tiempo boca abajo y juego';

  @override
  String get helpTipsCard11Subtitle =>
      'Construyendo cuellos fuertes y cerebros felices.';

  @override
  String get helpTipsCard11Point1 =>
      'Comienza el tiempo boca abajo desde el primer día: 2–3 minutos, varias veces al día, siempre despierto y vigilado.';

  @override
  String get helpTipsCard11Point2 =>
      'Aumenta a 15–30 minutos totales al día a los 2–3 meses.';

  @override
  String get helpTipsCard11Point3 =>
      '¿El bebé lo odia? Intenta el tiempo boca abajo pecho con pecho o una toalla enrollada debajo de los brazos.';

  @override
  String get helpTipsCard11Point4 =>
      'Hablar, cantar y leerle a tu bebé es el mejor \"juguete\" para construir el cerebro.';

  @override
  String get helpTipsCard11Point5 =>
      'Los patrones de alto contraste fascinan a los recién nacidos; los objetos domésticos simples superan a los juguetes elegantes.';

  @override
  String get helpTipsCard11Point6 =>
      'Sin tiempo de pantalla antes de los 18 meses (las videollamadas con la familia están bien).';

  @override
  String get helpTipsCard12Title => 'Cuándo llamar al médico';

  @override
  String get helpTipsCard12Subtitle =>
      'Banderas rojas que todo padre debe conocer.';

  @override
  String get helpTipsCard12Point1 =>
      'Menores de 3 meses con fiebre ≥ 38°C (100.4°F): llama inmediatamente — día o noche.';

  @override
  String get helpTipsCard12Point2 =>
      'Dificultad para respirar, labios azules o gruñidos con cada respiración = emergencia.';

  @override
  String get helpTipsCard12Point3 =>
      'Signos de deshidratación: menos pañales mojados, sin lágrimas, punto blando hundido.';

  @override
  String get helpTipsCard12Point4 =>
      'No quiere comer durante varias tomas seguidas, o vomita todo (especialmente vómito verde).';

  @override
  String get helpTipsCard12Point5 =>
      'Inusualmente flácido, difícil de despertar o un llanto agudo inconsolable.';

  @override
  String get helpTipsCard12Point6 =>
      'Una erupción que no se desvanece al presionar con un vaso.';

  @override
  String get helpTipsCard12Point7 =>
      'Confía en tu instinto — conoces mejor a tu bebé; nunca es \"molestar\" al médico.';

  @override
  String get helpfulVideosScreenTitle => 'Videos útiles';

  @override
  String get helpfulVideosSubtitle =>
      'Temas de YouTube seleccionados para padres primerizos';

  @override
  String get helpfulVideosWatchOnYoutube => 'Ver en YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'No se pudo abrir YouTube. ¿Está instalado?';

  @override
  String get helpfulVideosUnableToConnect =>
      'No se pudo conectar a los enrutadores de la plataforma de enlaces.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Lactancia materna';

  @override
  String get helpfulVideosGoodLatchTitle => 'Cómo lograr un buen agarre';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Guía paso a paso para lograr un agarre profundo que previene el dolor en el pezón y asegura una transferencia eficiente de leche.';

  @override
  String get helpfulVideosIncreaseSupplyTitle =>
      'Aumentar el suministro de leche materna';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Consejos basados en evidencia para aumentar la producción de leche, incluyendo frecuencia de lactancia y posicionamiento.';

  @override
  String get helpfulVideosPositionsTitle => 'Posiciones de lactancia';

  @override
  String get helpfulVideosPositionsDescription =>
      'Sujeción de cuna, cuna cruzada, sujeción de fútbol y acostada de lado — encuentra la posición más cómoda para ti.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Extracción y almacenamiento de leche materna';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Cómo usar un extractor de leche de manera efectiva y pautas de almacenamiento seguro para la leche extraída.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Masaje para bebés';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Masaje indio para bebés con aceite';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Técnica tradicional de maalish usando aceite de coco o sésamo — promueve el vínculo, el crecimiento y el sueño.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Masaje para bebés para alivio de cólicos';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Movimientos suaves de masaje abdominal que ayudan a aliviar los gases atrapados y el dolor de cólicos en bebés.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Rutina de masaje de cuerpo completo para bebés';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Una rutina completa de masaje de pies a cabeza para recién nacidos y bebés pequeños — segura y relajante.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Entrenamiento del sueño';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Establecer una rutina antes de dormir';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Cómo crear una rutina consistente y relajante antes de dormir que señale la hora de dormir al cerebro de tu bebé.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Pautas de sueño seguro (Prevención del SMSL)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Recomendaciones de sueño seguro de la AAP — boca arriba, superficie firme, compartir habitación y más.';

  @override
  String get helpfulVideosWakeWindowsTitle =>
      'Entendiendo las ventanas de vigilia';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Cómo cronometrar las siestas según las ventanas de vigilia apropiadas para la edad para prevenir el sobrecansancio y los despertares nocturnos.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Métodos suaves de entrenamiento del sueño';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Resumen del método Ferber, método de desvanecimiento y enfoques sin llanto — pros, contras y cómo elegir.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Calmar el llanto';

  @override
  String get helpfulVideosFiveSTitle => 'Las 5 S de Harvey Karp para calmar';

  @override
  String get helpfulVideosFiveSDescription =>
      'Envolver, Posición lateral/estómago, Sonido, Balanceo, Succión — el método probado para calmar a un recién nacido inquieto rápidamente.';

  @override
  String get helpfulVideosSwaddleTitle => 'Cómo envolver a un recién nacido';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Técnica correcta de envolver que mantiene al bebé cómodo, seguro y durmiendo más tiempo sin aflojarse.';

  @override
  String get helpfulVideosColicTitle => 'Entendiendo los cólicos';

  @override
  String get helpfulVideosColicDescription =>
      'Qué es el cólico, qué lo causa y estrategias basadas en evidencia que pueden ayudar a reducir el llanto intenso.';

  @override
  String get helpfulVideosBabywearingTitle => 'Porteo para calmar el llanto';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Cómo el porteo reduce el llanto, apoya el desarrollo y te permite mantener las manos libres.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Primeros alimentos';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Comenzar con sólidos a los 6 meses';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Señales de preparación para alimentos sólidos, qué ofrecer primero y cómo introducir nuevos sabores de forma segura.';

  @override
  String get helpfulVideosBlwTitle =>
      'Guía de destete dirigido por el bebé (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Introducción al BLW — ofrecer alimentos blandos para comer con los dedos desde el principio en lugar de purés, y cómo hacerlo de forma segura.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Primeros alimentos indios para bebés';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, agua de lentejas, avena de ragi y otros alimentos tradicionales indios perfectos para los primeros comensales.';

  @override
  String get helpfulVideosAllergensTitle => 'Introducción segura de alérgenos';

  @override
  String get helpfulVideosAllergensDescription =>
      'Cómo y cuándo introducir los principales alérgenos (maní, huevos, lácteos, pescado) para reducir el riesgo de alergias.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Todo padre se siente abrumado a veces.';

  @override
  String get reassuranceMsgNotPerfect =>
      'No tienes que ser perfecto — solo presente.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Pedir ayuda es una señal de fortaleza.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Tu bebé sabe que lo amas.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Esta fase pasará.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Descansa cuando puedas.';

  @override
  String get reassuranceMsgYouAreEnough => 'Eres suficiente.';

  @override
  String get reassuranceMsgTrustInstincts => 'Confía en tus instintos.';

  @override
  String get reassuranceMsgOkayToCry => 'Está bien llorar también.';

  @override
  String get reassuranceMsgNotAlone => 'No estás solo.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'El hecho de que estés preocupado significa que eres un buen padre.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Progreso sobre perfección — cada día.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fundación Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Línea de ayuda de salud mental gratuita 24/7 — llama en cualquier momento, día o noche.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Asesoramiento psicológico gratuito — Lun–Sáb, 8 AM a 10 PM.';

  @override
  String get reassuranceHelplineSnehiName => 'Línea de ayuda Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Apoyo emocional y prevención del suicidio — Lun–Vie, 8 AM a 10 PM.';

  @override
  String get reassuranceAppBarTitle => 'Lo estás haciendo genial';

  @override
  String get reassuranceSupportHelplinesTitle => 'Líneas de ayuda de apoyo';

  @override
  String get reassuranceMoreRemindersTitle => 'Más recordatorios';

  @override
  String get reassuranceReminderForYouLabel => 'UN RECORDATORIO PARA TI';

  @override
  String get reassuranceTapForNextLabel =>
      'Toca para el siguiente contexto de plantilla';

  @override
  String get reassuranceBreathingExerciseTitle => 'Ejercicio de respiración';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Respiración en caja 4-4-4 para calmar tu sistema nervioso';

  @override
  String get reassuranceReadyLabel => 'Listo';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Inhala';

  @override
  String get reassuranceBreathPhaseHold => 'Mantén';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Exhala';

  @override
  String get reassuranceBreathPhaseRest => 'Descansa';

  @override
  String get reassuranceBreathChipIn => 'Inhalar';

  @override
  String get reassuranceBreathChipHold => 'Mantén';

  @override
  String get reassuranceBreathChipOut => 'Ex';

  @override
  String get reassuranceStopExerciseButton => 'Detener ejercicio';

  @override
  String get reassuranceStartBreathingButton => 'Comenzar a respirar';

  @override
  String get reassuranceCallButton => 'Llamar';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Ciclos completados: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'No se pudo abrir el marcador para $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Rastreador de agua';

  @override
  String get waterTrackerAppBarSubtitle => 'Mantente hidratado.';

  @override
  String get waterTrackerTodaysLogTitle => 'Registro de hoy';

  @override
  String get waterTrackerErrorLoadingData => 'Error al cargar datos';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'de ${goal}ml meta';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Agregar rápido';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'No se pudo guardar — revisa tu conexión e intenta de nuevo.';

  @override
  String get vaccinationAgeBirth => 'Nacimiento';

  @override
  String get vaccinationAge6Weeks => '6 semanas';

  @override
  String get vaccinationAge10Weeks => '10 semanas';

  @override
  String get vaccinationAge14Weeks => '14 semanas';

  @override
  String get vaccinationAge6Months => '6 meses';

  @override
  String get vaccinationAge9Months => '9 meses';

  @override
  String get vaccinationAge12Months => '12 meses';

  @override
  String get vaccinationAge15Months => '15 meses';

  @override
  String get vaccinationAge18Months => '18 meses';

  @override
  String get vaccinationAge2Years => '2 años';

  @override
  String get vaccinationAge4To6Years => '4–6 años';

  @override
  String get vaccinationScheduleTitle => 'Calendario de vacunación';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Sigue los hitos de inmunización.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Configura primero los detalles del bebé';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Agrega la fecha de nacimiento de tu bebé para que podamos crear un calendario de vacunación personalizado.';

  @override
  String get vaccinationAppBarTitle => 'Vacunación';

  @override
  String get vaccinationAppBarSubtitle =>
      'Sigue las vacunas de tu hijo y mantente protegido';

  @override
  String get vaccinationOnTrackTitle => 'Estás al día';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vacunas están vencidas',
      one: '1 vacuna está vencida',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'No hay vacunas vencidas en este momento.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Por favor, consulta a tu pediatra.';

  @override
  String get vaccinationGivenLabel => 'vacunas administradas';

  @override
  String get vaccinationCompletedLabel => 'Completado';

  @override
  String get vaccinationAgeGroupsTitle => 'Grupos de edad';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Sigue las vacunas por edad';

  @override
  String get vaccinationSearchHint => 'Buscar vacunas o enfermedades...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'No hay vacunas en este grupo de edad.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'No hay coincidencias para \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Vence el';

  @override
  String get vaccinationStatusLabel => 'Estado';

  @override
  String get vaccinationStatusDone => 'HECHO';

  @override
  String get vaccinationStatusOverdue => 'VENCIDO';

  @override
  String get vaccinationStatusUpcoming => 'Próximo';

  @override
  String get vaccinationNotesLabel => 'Notas';

  @override
  String get vaccinationAddNoteLabel => 'Agregar nota';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title desmarcado';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title marcado como hecho';
  }

  @override
  String get vaccinationUndoButton => 'Deshacer';

  @override
  String get vaccinationMarkDoneButton => 'Marcar como hecho';

  @override
  String get vaccinationStatusCompleted => 'Completado';

  @override
  String get vaccinationStatusDueNow => 'Vence ahora';
}
