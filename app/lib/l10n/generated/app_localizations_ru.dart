// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Выйти из приложения?';

  @override
  String get shellExitAppBody => 'Вы уверены, что хотите выйти из OneBaby?';

  @override
  String get shellCancelButton => 'Отмена';

  @override
  String get shellExitButton => 'Выйти';

  @override
  String get shellNavHome => 'Главная';

  @override
  String get shellNavCry => 'Плач';

  @override
  String get shellNavSleep => 'Сон';

  @override
  String get shellNavRemind => 'Напоминания';

  @override
  String get shellNavProfile => 'Профиль';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'ИИ-ПОМОЩНИК ДЛЯ УМНОГО РОДИТЕЛЬСТВА';

  @override
  String get splashLoading => 'ЗАГРУЗКА...';

  @override
  String get toolCryAnalyzerTitle => 'Анализатор плача';

  @override
  String get toolCryAnalyzerDescription =>
      'Узнайте, что означает плач вашего ребенка, с помощью ИИ.';

  @override
  String get toolSleepPredictionTitle => 'Прогноз сна';

  @override
  String get toolSleepPredictionDescription =>
      'ИИ-прогноз следующего окна сна.';

  @override
  String get toolTrackerTitle => 'Трекер';

  @override
  String get toolTrackerDescription =>
      'Кормление, сон, подгузники, графики роста и сводка.';

  @override
  String get toolVaccinationTitle => 'Трекер вакцинации';

  @override
  String get toolVaccinationDescription =>
      'График прививок и отслеживание их выполнения.';

  @override
  String get toolDietChartTitle => 'План питания';

  @override
  String get toolDietChartDescription =>
      'Введение прикорма и планы питания по возрасту.';

  @override
  String get toolUsefulTipsTitle => 'Полезные советы';

  @override
  String get toolUsefulTipsDescription =>
      'Советы по воспитанию, основанные на доказательной медицине.';

  @override
  String get toolMythbustersTitle => 'Разрушители мифов';

  @override
  String get toolMythbustersDescription =>
      'Развенчиваем популярные мифы об уходе за ребенком.';

  @override
  String get toolHealthRecordsTitle => 'Медкарты';

  @override
  String get toolHealthRecordsDescription =>
      'Электронные медицинские записи вашего ребенка.';

  @override
  String get toolRemindersTitle => 'Напоминания';

  @override
  String get toolRemindersDescription =>
      'Планируйте и управляйте напоминаниями.';

  @override
  String get toolSoundsTitle => 'Звуки';

  @override
  String get toolSoundsDescription => 'Успокаивающий белый шум и колыбельные.';

  @override
  String get toolCommunityChatTitle => 'Чат сообщества';

  @override
  String get toolCommunityChatDescription =>
      'Общайтесь и делитесь опытом с другими родителями.';

  @override
  String get toolMemoriesTitle => 'Воспоминания';

  @override
  String get toolMemoriesDescription =>
      'Сохраняйте важные вехи и ценные моменты.';

  @override
  String get toolMilestonesTitle => 'Достижения';

  @override
  String get toolMilestonesDescription =>
      'Отмечайте каждый маленький шаг (первая улыбка, сидение, ползание…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Доступные функции';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count пользовательских модулей';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Ничего не найдено по запросу \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Все инструменты';

  @override
  String get allToolsScreenSubtitle =>
      'Изучите ярлыки и специальные\nфункции для родителей.';

  @override
  String get allToolsSearchHint => 'Поиск инструментов...';

  @override
  String get allToolsUtilityTag => 'ИНСТРУМЕНТЫ';

  @override
  String get milestonesScreenTitle => 'Достижения';

  @override
  String get milestonesScreenSubtitle => 'Отмечайте каждый маленький шаг ❤';

  @override
  String get milestoneProgressHeading => 'Прогресс достижений';

  @override
  String get milestonesHeroTitle =>
      'Отслеживайте особые моменты вашего ребенка';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Достижения получены';

  @override
  String get milestonesNoNeedToTypeTitle => 'Не нужно печатать!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Просто нажмите, когда это произойдет. Мы сохраним дату для вас';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days д.';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months м. $days д.';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks недель',
      one: '1 неделя',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев',
      one: '1 месяц',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years лет',
      one: '1 год',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years лет',
      one: '1 год',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев',
      one: '1 месяц',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Еще нет';

  @override
  String get milestoneMarkAsDoneButton => 'Отметить как выполненное';

  @override
  String get milestoneFirstSmileTitle => 'Первая улыбка';

  @override
  String get milestoneFirstSmileSubtitle => 'Улыбнулся впервые';

  @override
  String get milestoneFirstLaughTitle => 'Первый смех';

  @override
  String get milestoneFirstLaughSubtitle => 'Засмеялся в голос';

  @override
  String get milestoneRollsOverTitle => 'Перевороты';

  @override
  String get milestoneRollsOverSubtitle => 'Переворот с живота на спину';

  @override
  String get milestoneFirstSitTitle => 'Первое сидение';

  @override
  String get milestoneFirstSitSubtitle => 'Сидит без поддержки';

  @override
  String get milestoneFirstCrawlTitle => 'Первое ползание';

  @override
  String get milestoneFirstCrawlSubtitle => 'Ползает на четвереньках';

  @override
  String get milestoneFirstStandTitle => 'Первое стояние';

  @override
  String get milestoneFirstStandSubtitle => 'Стоит с поддержкой';

  @override
  String get milestoneWaveByeTitle => 'Машет «пока-пока»';

  @override
  String get milestoneWaveByeSubtitle => 'Машет ручкой на прощание';

  @override
  String get milestoneFirstClapTitle => 'Первые хлопки';

  @override
  String get milestoneFirstClapSubtitle => 'Хлопает в ладоши';

  @override
  String get milestoneFirstWordTitle => 'Первое слово';

  @override
  String get milestoneFirstWordSubtitle => 'Сказал первое слово';

  @override
  String get milestoneFirstStepsTitle => 'Первые шаги';

  @override
  String get milestoneFirstStepsSubtitle => 'Ходит без поддержки';

  @override
  String get trackerAppBarTitle => 'Трекер ребенка';

  @override
  String get trackerAppBarSubtitle => 'Трекинг · Уход · Рост';

  @override
  String get trackerLogsButton => 'Журнал';

  @override
  String get trackerUndoButton => 'ОТМЕНА';

  @override
  String get trackerSectionFeed => 'КОРМЛЕНИЕ';

  @override
  String trackerCountToday(int count) {
    return '$count сегодня';
  }

  @override
  String get trackerBreastfeedingHeading => 'Грудное вскармливание';

  @override
  String get trackerBottleSolidHeading => 'Бутылочка и прикорм';

  @override
  String get updateRequiredTitle => 'Обновите One Baby';

  @override
  String get updateRequiredBody =>
      'Эта версия устарела. Обновите приложение, чтобы продолжить пользоваться One Baby — это займёт мгновение.';

  @override
  String get updateRequiredButton => 'Обновить сейчас';

  @override
  String get updateRequiredStoreError =>
      'Не удалось открыть магазин. Найдите One Baby в Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Грудь\nЛевая';

  @override
  String get trackerBreastfeedingRight => 'Грудь\nПравая';

  @override
  String get trackerTapToStop => 'Нажмите, чтобы остановить';

  @override
  String get trackerTapToStart => 'Нажмите, чтобы начать';

  @override
  String get trackerTapToLog => 'Нажмите, чтобы записать';

  @override
  String get trackerLabelBottle => 'Бутылочка';

  @override
  String get trackerLabelSolidFood => 'Прикорм';

  @override
  String get trackerLabelSolid => 'Прикорм';

  @override
  String get trackerLabelDiaper => 'Подгузник';

  @override
  String get trackerLabelSleep => 'Сон';

  @override
  String get trackerLabelPump => 'Сцеживание';

  @override
  String get trackerLabelTemperature => 'Температура';

  @override
  String get trackerPumpUppercase => 'СЦЕЖИВАНИЕ';

  @override
  String get trackerPumpingInProgress => 'СЦЕЖИВАНИЕ…';

  @override
  String get trackerDiaperUppercase => 'ПОДГУЗНИК';

  @override
  String get trackerSleepUppercase => 'СОН';

  @override
  String get trackerAwake => 'Бодрствует';

  @override
  String get trackerSleepingEllipsis => 'Спит...';

  @override
  String get trackerBabyIsSleepingNow => 'Ребенок сейчас спит';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Ребенок сейчас бодрствует';

  @override
  String get trackerStartSleepButton => 'Начать сон';

  @override
  String get trackerStopSleepButton => 'Завершить сон';

  @override
  String get trackerGrowthUppercase => 'РОСТ';

  @override
  String get trackerGrowthMetricWeight => 'Вес';

  @override
  String get trackerGrowthMetricHeight => 'Рост';

  @override
  String get trackerGrowthMetricHead => 'Голова';

  @override
  String get trackerHeadCircumference => 'Окружность головы';

  @override
  String get trackerLatestEntry => 'Последняя запись';

  @override
  String get trackerTemperatureUppercase => 'ТЕМПЕРАТУРА';

  @override
  String get trackerTempStatusLow => 'Низкая';

  @override
  String get trackerTempStatusHigh => 'Высокая';

  @override
  String get trackerTempStatusNormal => 'Норма';

  @override
  String get trackerDiaperWet => 'Мокрый';

  @override
  String get trackerDiaperDirty => 'Грязный';

  @override
  String get trackerDiaperMixed => 'Смешанный';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label записано';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Слишком короткий сон — запись удалена';

  @override
  String get trackerLogSyncFailedError =>
      'Сохранено только на этом устройстве — проверьте подключение и повторите попытку синхронизации.';

  @override
  String get trackerSleepStarted => 'Сон начат';

  @override
  String get trackerPumpStarted => 'Сцеживание начато';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Грудь $side начата';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Грудь $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Сеанс сцеживания';

  @override
  String get trackerSleepStreamLabel => 'Сон';

  @override
  String get trackerStopButton => 'СТОП';

  @override
  String get trackerLogAFeedTitle => 'Записать кормление';

  @override
  String get trackerPickLoggingCategory => 'Выберите категорию';

  @override
  String get trackerStartLeft => 'Начать с левой';

  @override
  String get trackerStartRight => 'Начать с правой';

  @override
  String get trackerEnterVolume => 'Введите объем';

  @override
  String get trackerFoodName => 'Название еды';

  @override
  String get trackerBottleFeedTitle => 'Кормление из бутылочки';

  @override
  String get trackerHowMuchDidBabyDrink => 'Сколько выпил ребенок?';

  @override
  String get trackerCancelButton => 'Отмена';

  @override
  String get trackerManualFeedTitle => 'Добавить кормление';

  @override
  String get trackerManualFeedSubtitle => 'Записать уже прошедшее кормление';

  @override
  String get trackerStartOrManualSubtitle => 'Как это записать?';

  @override
  String get trackerStartTimerLabel => 'Запустить таймер';

  @override
  String get trackerStartTimerHint => 'Отслеживать вживую с этого момента';

  @override
  String get trackerEnterManuallyLabel => 'Ввести вручную';

  @override
  String get trackerEnterManuallyHint => 'Уже произошло — выберите время';

  @override
  String get trackerManualPumpTitle => 'Добавить сцеживание';

  @override
  String get trackerManualPumpSubtitle => 'Записать уже прошедшее сцеживание';

  @override
  String get trackerManualSleepTitle => 'Добавить сон';

  @override
  String get trackerManualSleepSubtitle => 'Записать уже прошедший сон';

  @override
  String trackerManualStartedAt(String time) {
    return 'Начало $time';
  }

  @override
  String get trackerManualToday => 'Сегодня';

  @override
  String get trackerManualMinutesSuffix => 'мин';

  @override
  String get trackerManualLogButton => 'Записать';

  @override
  String get trackerManualDurationError =>
      'Введите длительность от 1 до 1440 минут';

  @override
  String get trackerSaveDataButton => 'Сохранить';

  @override
  String get trackerEnterVolumeRangeError => 'Введите объем от 1 до 500 мл';

  @override
  String get trackerSolidFoodTitle => 'Прикорм';

  @override
  String get trackerWhatDidBabyEat => 'Что съел ребенок?';

  @override
  String get trackerSolidFoodHint => 'например, банановое пюре, каша';

  @override
  String get trackerSaveLogButton => 'Сохранить запись';

  @override
  String get trackerDiaperChangeTitle => 'Смена подгузника';

  @override
  String get trackerWhatKindWasIt => 'Какой был подгузник?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Сцеживание завершено';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Сколько вы сцедили? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Пропустить объем';

  @override
  String get trackerConfirmSaveButton => 'Подтвердить';

  @override
  String get trackerLogGrowthTitle => 'Записать рост';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Какой показатель вы добавляете?';

  @override
  String get trackerSaveButton => 'Сохранить';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Введите $metric от $lo до $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Записать температуру';

  @override
  String get trackerWhatsBabysTemperature => 'Какая температура у ребенка?';

  @override
  String get trackerLogTemperatureButton => 'Записать температуру';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Введите температуру от $lo до $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Анализатор плача';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Поймите плач ребенка с помощью ИИ';

  @override
  String get homeSlideCryAnalyzerButton => 'Анализировать';

  @override
  String get homeSlideHealthRecordTitle => 'Медкарта';

  @override
  String get homeSlideTrackerTitle => 'Трекер ребенка';

  @override
  String get homeQuickToolDietChart => 'Питание';

  @override
  String get homeQuickToolSounds => 'Звуки';

  @override
  String get homeQuickToolVaccination => 'Прививки';

  @override
  String get homeQuickToolCommunity => 'Сообщество';

  @override
  String get homeQuickToolMilestones => 'Достижения';

  @override
  String get homeQuickToolMemories => 'Воспоминания';

  @override
  String get homeGreetingHello => 'Привет,';

  @override
  String get homeDefaultBabyName => 'Ваш малыш';

  @override
  String get homeWelcomeGreeting => 'Добро пожаловать 👋';

  @override
  String get homeSleepPredictionTitle => 'Прогноз сна';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Точный прогноз следующего окна сна.';

  @override
  String get homeViewSleepPredictionButton => 'Посмотреть прогноз';

  @override
  String get homeSmartToolsSectionTitle => 'УМНЫЕ ИНСТРУМЕНТЫ';

  @override
  String get homeSectionViewAll => 'Все';

  @override
  String get homeTodaysRhythmTitle => 'Режим дня';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'БЫСТРАЯ ЗАПИСЬ';

  @override
  String get homeQuickLogFeedTitle => 'Кормление';

  @override
  String get homeQuickLogSleepTitle => 'Сон';

  @override
  String get homeQuickLogPumpTitle => 'Сцеживание';

  @override
  String get homeQuickLogDiaperTitle => 'Подгузник';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раз',
      one: '1 раз',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сна',
      one: '1 сон',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Совет дня';

  @override
  String get homeOpenFullTrackerButton => 'Открыть весь трекер →';

  @override
  String get homeLogAFeedSheetTitle => 'Записать кормление';

  @override
  String get homeFeedOptionBreastLeft => 'Грудь — Левая';

  @override
  String get homeFeedLabelBreastLeft => 'Грудь Левая';

  @override
  String get homeFeedOptionBreastRight => 'Грудь — Правая';

  @override
  String get homeFeedLabelBreastRight => 'Грудь Правая';

  @override
  String get homeFeedOptionBottle => 'Бутылочка — в мл';

  @override
  String get homeBottleFeedSheetTitle => 'Бутылочка';

  @override
  String get homeFeedLabelBottle => 'Бутылочка';

  @override
  String get homeFeedOptionSolid => 'Прикорм — название';

  @override
  String get homeSolidFoodSheetTitle => 'Прикорм';

  @override
  String get homeSolidFoodHint => 'например, банановое пюре';

  @override
  String get homeFeedLabelSolid => 'Прикорм';

  @override
  String get homeLogPumpingSheetTitle => 'Записать сцеживание';

  @override
  String get homePumpLabel => 'Сцеживание';

  @override
  String get homeLogDiaperSheetTitle => 'Записать подгузник';

  @override
  String get homeDiaperKindWet => 'Мокрый';

  @override
  String get homeDiaperKindDirty => 'Грязный';

  @override
  String get homeDiaperKindMixed => 'Смешанный';

  @override
  String get homeDiaperLabel => 'Подгузник';

  @override
  String get homeAmountVolumeError => 'Введите объем от 1 до 500 мл';

  @override
  String get homeGenericSaveButton => 'Сохранить';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note записано';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label записано';
  }

  @override
  String get homeTipDailyRoutine =>
      'Соблюдайте ритуал перед сном, чтобы ребенок засыпал быстрее.';

  @override
  String get homeTipTummyTime =>
      'Выкладывание на живот во время бодрствования укрепляет мышцы шеи и плеч.';

  @override
  String get homeTipHungerCues =>
      'Реагируйте на ранние признаки голода — поиск груди и сосание рук появляются до плача.';

  @override
  String get homeTipDimRoom =>
      'Спокойная, приглушенная комната ночью помогает ребенку различать день и ночь.';

  @override
  String get homeTipTalkSing =>
      'Чаще разговаривайте и пойте ребенку — это развивает речь с первого дня.';

  @override
  String get homeTipBurping =>
      'Держите ребенка столбиком после каждого кормления, чтобы уменьшить колики.';

  @override
  String get homeTipWakeWindows =>
      'Следите за окнами бодрствования: переутомленному ребенку сложнее уснуть.';

  @override
  String get homeTipSkinToSkin =>
      'Контакт «кожа к коже» успокаивает ребенка и помогает регулировать температуру.';

  @override
  String get homeTipSterilise =>
      'Стерилизуйте бутылочки и мойте руки перед каждым кормлением.';

  @override
  String get homeTipWetDiapers =>
      'Следите за мокрыми подгузниками — 6 и более в день обычно означают, что ребенок сыт.';

  @override
  String get homeTipCereal =>
      'Никогда не добавляйте кашу в бутылочку, если это не рекомендовал педиатр.';

  @override
  String get homeTipReadDaily =>
      'Читайте ребенку ежедневно — даже новорожденные любят ритм вашего голоса.';

  @override
  String get homeTipOneFoodAtATime =>
      'Вводите один новый продукт за раз и ждите 3 дня перед следующим.';

  @override
  String get homeTipBareCrib =>
      'Кроватка должна быть пустой: никаких подушек, одеял или игрушек для безопасности.';

  @override
  String get bottomNavHome => 'Главная';

  @override
  String get bottomNavCry => 'Плач';

  @override
  String get bottomNavQuickLog => 'Запись';

  @override
  String get bottomNavReminders => 'Напоминания';

  @override
  String get bottomNavProfile => 'Профиль';

  @override
  String get phoneOtpInvalidNumber => 'Введите корректный номер телефона';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Код отправлен на +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Введите код';

  @override
  String get phoneOtpLoginTitle => 'Вход по номеру';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Мы отправили 6-значный код на +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Мы пришлем код для подтверждения номера.';

  @override
  String get phoneOtpMobileNumberHint => 'Номер телефона';

  @override
  String get phoneOtpSendCodeButton => 'Отправить код';

  @override
  String get phoneOtpVerifyContinueButton => 'Подтвердить';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Отправить снова через $secondsс';
  }

  @override
  String get phoneOtpResendCodeButton => 'Отправить код';

  @override
  String get phoneOtpChangeNumberButton => 'Изменить номер';

  @override
  String get authEnterEmailFirst =>
      'Введите email, затем нажмите «Забыли пароль».';

  @override
  String get authResetLinkSentIfExists =>
      'Если аккаунт существует, ссылка для сброса отправлена.';

  @override
  String get authResetEmailFailed =>
      'Не удалось отправить письмо. Попробуйте снова.';

  @override
  String get authYourNameLabel => 'Ваше имя';

  @override
  String get authYourNameHint => 'например, Иван Иванов';

  @override
  String get authNameRequiredError => 'Имя обязательно';

  @override
  String get authEmailAddressLabel => 'Email';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'Email обязателен';

  @override
  String get authEmailInvalidError => 'Введите корректный email';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authPasswordHint => 'Мин. 6 символов';

  @override
  String get authPasswordRequiredError => 'Пароль обязателен';

  @override
  String get authPasswordTooShortError =>
      'Пароль должен быть не менее 8 символов';

  @override
  String get authPasswordComplexityError =>
      'Пароль должен содержать букву и цифру';

  @override
  String get authForgotPasswordLink => 'Забыли пароль?';

  @override
  String get authSignInButton => 'Войти';

  @override
  String get authSignUpButton => 'Регистрация';

  @override
  String get authOrContinueWith => 'или войти через';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Телефон';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Нет аккаунта? ';

  @override
  String get authHaveAccountPrompt => 'Уже есть аккаунт? ';

  @override
  String get authContinueAsDemo => 'Демо-режим';

  @override
  String get authGoogleSignInUnavailable => 'Google вход недоступен.';

  @override
  String get authGoogleSignInFailed => 'Ошибка входа через Google.';

  @override
  String get authAppleSignInFailed => 'Ошибка входа через Apple.';

  @override
  String get babyDetailsPhotoPickerError => 'Не удалось открыть фото';

  @override
  String get babyDetailsSelectDobError => 'Выберите дату рождения';

  @override
  String get babyDetailsSelectGenderError => 'Выберите пол';

  @override
  String get babyDetailsDefaultBabyName => 'Ваш малыш';

  @override
  String get babyDetailsSaveError => 'Ошибка сохранения. Попробуйте снова.';

  @override
  String get babyDetailsAppBarTitle => 'Расскажите о малыше';

  @override
  String get babyDetailsAppBarSubtitle => 'Давайте персонализируем приложение';

  @override
  String get babyDetailsNameLabel => 'Имя (необязательно)';

  @override
  String get babyDetailsNameHint => 'Мила';

  @override
  String get babyDetailsBirthDateLabel => 'Дата рождения';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Выберите дату';

  @override
  String get babyDetailsGenderLabel => 'Пол';

  @override
  String get babyDetailsGenderBoy => 'Мальчик';

  @override
  String get babyDetailsGenderGirl => 'Девочка';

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
  String get babyDetailsDimensionsLabel => 'Параметры';

  @override
  String get babyDetailsOptionalTag => '(необязательно)';

  @override
  String get babyDetailsHeightLabel => 'Рост';

  @override
  String get babyDetailsWeightLabel => 'Вес';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Окружность головы';

  @override
  String get babyDetailsUnitCm => 'см';

  @override
  String get babyDetailsUnitKg => 'кг';

  @override
  String get babyDetailsUnitLbs => 'фунты';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Сохранить';

  @override
  String get babyDetailsSkipButton => 'Пропустить';

  @override
  String get languageChooseYourLanguageTitle => 'Выберите язык';

  @override
  String get languageChangeAnytimeInSettings => 'Можно изменить в настройках.';

  @override
  String get languageSearchHint => 'Поиск языка';

  @override
  String get languageNoLanguagesFound => 'Языки не найдены';

  @override
  String get languageTrySearchingDifferentKeywords => 'Попробуйте другие слова';

  @override
  String get languageRecommendedSectionTitle => 'РЕКОМЕНДУЕМЫЕ';

  @override
  String get languageIndianLanguagesSectionTitle => 'ИНДИЙСКИЕ ЯЗЫКИ';

  @override
  String languageCountLanguages(int count) {
    return '$count языков';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'ЯЗЫКИ СТРАН';

  @override
  String languageCountCountries(int count) {
    return '$count стран';
  }

  @override
  String get languageShowLess => 'Свернуть';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count еще';
  }

  @override
  String get languageIndianLanguagesLabel => 'Индийские языки';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count еще';
  }

  @override
  String get languageCountryLanguagesLabel => 'Языки стран';

  @override
  String get languageContinueButton => 'Продолжить';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Другие языки';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Скоро появятся новые языки!';

  @override
  String get languageMoreCountriesDialogTitle => 'Другие страны';

  @override
  String get languageMoreCountriesDialogBody => 'Скоро появятся новые страны!';

  @override
  String get languageOkButton => 'ОК';

  @override
  String get adminTabDashboard => 'Панель';

  @override
  String get adminTabUsers => 'Пользователи';

  @override
  String get adminTabMessages => 'Сообщения';

  @override
  String get adminTabPrompts => 'Подсказки';

  @override
  String get adminTabSamples => 'Образцы';

  @override
  String get adminTabTools => 'Инструменты';

  @override
  String get adminPanelTitle => 'Админ-панель';

  @override
  String get adminNoAccessTitle => 'Нет доступа';

  @override
  String get adminAccessRequiredBody => 'Требуются права администратора';

  @override
  String get adminStatTotalUsers => 'Всего пользователей';

  @override
  String get adminStatActiveUsers => 'Активные';

  @override
  String get adminStatMessages => 'Сообщения';

  @override
  String get adminStatCryAnalyses => 'Анализы плача';

  @override
  String get adminStatPrompts => 'Подсказки';

  @override
  String get adminStatCrySamples => 'Образцы плача';

  @override
  String get adminDashboardHeading => 'Панель управления';

  @override
  String get adminPlatformOverviewSubtitle => 'Обзор платформы One Baby';

  @override
  String get adminPlatformStatsHeading => 'Статистика';

  @override
  String get adminSearchUsersHint => 'Поиск пользователей…';

  @override
  String get adminFilterAll => 'Все';

  @override
  String get adminFilterAdmins => 'Админы';

  @override
  String get adminFilterUsers => 'Пользователи';

  @override
  String get adminFilterBanned => 'Заблокированные';

  @override
  String get adminNoUsersFound => 'Пользователи не найдены';

  @override
  String adminErrorWithMessage(String message) {
    return 'Ошибка: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Удалить пользователя';

  @override
  String adminDeleteUserBody(String name) {
    return 'Удалить $name? Это нельзя отменить.';
  }

  @override
  String get adminCancelButton => 'Отмена';

  @override
  String get adminDeleteButton => 'Удалить';

  @override
  String get adminUnknownLabel => 'Неизвестно';

  @override
  String get adminBadgeAdmin => 'Админ';

  @override
  String get adminBadgeBanned => 'Бан';

  @override
  String get adminMakeAdminAction => 'Сделать админом';

  @override
  String get adminRemoveAdminAction => 'Снять права';

  @override
  String get adminUnbanUserAction => 'Разблокировать';

  @override
  String get adminBanUserAction => 'Заблокировать';

  @override
  String adminSelectedCount(int count) {
    return 'Выбрано: $count';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count сообщений';
  }

  @override
  String get adminSelectAction => 'Выбрать';

  @override
  String get adminNoMessages => 'Нет сообщений';

  @override
  String get adminDeleteMessageTitle => 'Удалить сообщение';

  @override
  String get adminDeleteMessageBody => 'Удалить это сообщение?';

  @override
  String get adminDeleteMessagesTitle => 'Удалить сообщения';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Удалить $count сообщений?';
  }

  @override
  String get adminBadgeAi => 'ИИ';

  @override
  String get adminBadgeUser => 'Пользователь';

  @override
  String adminPromptsCount(int count) {
    return '$count подсказок';
  }

  @override
  String get adminNewButton => 'Новый';

  @override
  String get adminNoPrompts => 'Нет подсказок';

  @override
  String get adminEditPromptTitle => 'Редактировать';

  @override
  String get adminNewPromptTitle => 'Новая подсказка';

  @override
  String get adminNameFieldLabel => 'Имя';

  @override
  String get adminContentFieldLabel => 'Контент';

  @override
  String get adminSaveButton => 'Сохранить';

  @override
  String get adminDeletePromptTitle => 'Удалить подсказку';

  @override
  String adminDeletePromptBody(String name) {
    return 'Удалить \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'эта подсказка';

  @override
  String get adminUntitledLabel => 'Без названия';

  @override
  String get adminBadgeActive => 'Активно';

  @override
  String adminSamplesCount(int count) {
    return '$count образцов';
  }

  @override
  String get adminNoCrySamples => 'Нет образцов';

  @override
  String get adminEditSampleTitle => 'Редактировать';

  @override
  String get adminNewCrySampleTitle => 'Новый образец';

  @override
  String get adminLabelFieldHint => 'Метка (напр. Голод)';

  @override
  String get adminAudioUrlFieldLabel => 'URL аудио';

  @override
  String get adminNotesFieldLabel => 'Заметки';

  @override
  String get adminDeleteSampleTitle => 'Удалить образец';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Удалить \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'этот образец';

  @override
  String get adminToggleToolVisibilityBody =>
      'Настройка видимости инструментов';

  @override
  String get adminHiddenToolsSaved => 'Сохранено';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Ошибка: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Анализатор плача';

  @override
  String get adminDefaultToolSleepTracker => 'Трекер сна';

  @override
  String get adminDefaultToolDailyTracker => 'Трекер дня';

  @override
  String get adminDefaultToolVaccination => 'Вакцинация';

  @override
  String get adminDefaultToolReminders => 'Напоминания';

  @override
  String get adminDefaultToolMemories => 'Воспоминания';

  @override
  String get adminDefaultToolCommunity => 'Сообщество';

  @override
  String get adminDefaultToolSoothingSounds => 'Звуки';

  @override
  String get adminDefaultToolTipsAdvice => 'Советы';

  @override
  String get adminDefaultToolWaterTracker => 'Трекер воды';

  @override
  String get notificationsScreenTitle => 'Уведомления';

  @override
  String get notificationsTimeJustNow => 'Только что';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes мин. назад';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours ч. назад';
  }

  @override
  String get notificationsTimeYesterday => 'Вчера';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days д. назад';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks нед. назад';
  }

  @override
  String get notificationsEmptyTitle => 'Нет уведомлений';

  @override
  String get notificationsEmptyBody =>
      'Здесь будут напоминания, достижения и советы.';

  @override
  String get notificationsSetReminderButton => 'Создать напоминание';

  @override
  String get notificationsErrorTitle => 'Ошибка загрузки';

  @override
  String get notificationsErrorBody => 'Проверьте соединение.';

  @override
  String get notificationsTryAgainButton => 'Повторить';

  @override
  String get communityScreenTitle => 'Сообщество';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 месяца';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 месяцев';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 месяцев';

  @override
  String get communityCategorySleep => 'Сон';

  @override
  String get communityLoadError => 'Ошибка загрузки';

  @override
  String get communityComposerHint => 'Напишите что-нибудь...';

  @override
  String get communityPostFailed => 'Ошибка публикации';

  @override
  String get communityHideReplies => 'Скрыть ответы';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать еще $count ответов',
      one: 'Показать еще 1 ответ',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Родитель';

  @override
  String get communityMenuDelete => 'Удалить публикацию';

  @override
  String get communityMenuReport => 'Пожаловаться';

  @override
  String get communityMenuBlock => 'Заблокировать пользователя';

  @override
  String get communityDeleteConfirmTitle => 'Удалить эту публикацию?';

  @override
  String get communityReportedToast =>
      'Спасибо за жалобу. Мы проверим эту публикацию.';

  @override
  String get communityBlockedToast =>
      'Вы больше не увидите публикации этого пользователя.';

  @override
  String get communityRulesTitle => 'Правила сообщества';

  @override
  String get communityRulesBody =>
      'Это доброжелательное место взаимной поддержки для родителей. Публикуя сообщения, вы соглашаетесь не размещать оскорбительный, разжигающий ненависть, сексуальный или унижающий контент, а также спам. Публикации, нарушающие эти правила, удаляются, а на любого нарушителя можно пожаловаться или заблокировать его.';

  @override
  String get communityRulesAgree => 'Я согласен(-на)';

  @override
  String get communityPostRejected =>
      'Ваш пост содержит недопустимые здесь выражения. Отредактируйте его и попробуйте снова.';

  @override
  String get communityRetryButton => 'Повторить';

  @override
  String get communityEmptyState =>
      'Здесь пока нет публикаций. Поздоровайтесь первым!';

  @override
  String get searchScreenHint => 'Поиск инструментов, советов…';

  @override
  String get searchEmptyStateTitle => 'Что ищем?';

  @override
  String get searchEmptyStateSubtitle =>
      'Поиск по всем инструментам и советам.';

  @override
  String get searchSuggestionSleep => 'Сон';

  @override
  String get searchSuggestionFeed => 'Кормление';

  @override
  String get searchSuggestionCry => 'Плач';

  @override
  String get searchSuggestionVaccine => 'Прививки';

  @override
  String get searchSuggestionSounds => 'Звуки';

  @override
  String get searchSuggestionTips => 'Советы';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Нет результатов для \"$query\"';
  }

  @override
  String get searchNoResultsHint => 'Попробуйте другие слова.';

  @override
  String get searchBrowseAllToolsButton => 'Все инструменты';

  @override
  String get searchItemCryAnalyzerTitle => 'Анализатор плача';

  @override
  String get searchItemCryAnalyzerSubtitle => 'Что означает плач ребенка';

  @override
  String get searchItemSleepTrackerTitle => 'Трекер сна';

  @override
  String get searchItemSleepTrackerSubtitle => 'Запись и мониторинг сна';

  @override
  String get searchItemSleepAnalysisTitle => 'Анализ сна';

  @override
  String get searchItemSleepAnalysisSubtitle => 'Графики и статистика';

  @override
  String get searchItemSleepPredictionTitle => 'Прогноз сна';

  @override
  String get searchItemSleepPredictionSubtitle => 'ИИ-прогноз следующего сна';

  @override
  String get searchItemFeedTrackerTitle => 'Трекер кормления';

  @override
  String get searchItemFeedTrackerSubtitle => 'Бутылочки, прикорм, вода';

  @override
  String get searchItemBreastfeedingTitle => 'Грудное вскармливание';

  @override
  String get searchItemBreastfeedingSubtitle => 'Таймер и журнал кормлений';

  @override
  String get searchItemWaterTrackerTitle => 'Трекер воды';

  @override
  String get searchItemWaterTrackerSubtitle => 'Мониторинг гидратации';

  @override
  String get searchItemVaccinationTitle => 'Вакцинация';

  @override
  String get searchItemVaccinationSubtitle => 'График прививок';

  @override
  String get searchItemDietChartTitle => 'План питания';

  @override
  String get searchItemDietChartSubtitle => 'Введение прикорма';

  @override
  String get searchItemMemoriesTitle => 'Воспоминания';

  @override
  String get searchItemMemoriesSubtitle => 'Важные моменты';

  @override
  String get searchItemSoundsTitle => 'Звуки';

  @override
  String get searchItemSoundsSubtitle => 'Белый шум и колыбельные';

  @override
  String get searchItemTipsHelpTitle => 'Советы';

  @override
  String get searchItemTipsHelpSubtitle => 'Советы по возрасту';

  @override
  String get searchItemMythBustersTitle => 'Разрушители мифов';

  @override
  String get searchItemMythBustersSubtitle => 'Мифы об уходе';

  @override
  String get searchItemHelpfulVideosTitle => 'Видео';

  @override
  String get searchItemHelpfulVideosSubtitle => 'Полезные видео';

  @override
  String get searchItemReassuranceTitle => 'Поддержка';

  @override
  String get searchItemReassuranceSubtitle => 'Для молодых родителей';

  @override
  String get searchItemCommunityTitle => 'Сообщество';

  @override
  String get searchItemCommunitySubtitle => 'Общение с родителями';

  @override
  String get searchItemRemindersTitle => 'Напоминания';

  @override
  String get searchItemRemindersSubtitle => 'Настройка уведомлений';

  @override
  String get searchItemHealthRecordsTitle => 'Медкарты';

  @override
  String get searchItemHealthRecordsSubtitle => 'Электронные записи';

  @override
  String get searchItemMilestonesTitle => 'Достижения';

  @override
  String get searchItemMilestonesSubtitle => 'Первые успехи';

  @override
  String get searchItemProfileTitle => 'Профиль';

  @override
  String get searchItemProfileSubtitle => 'Настройки аккаунта';

  @override
  String get searchItemNotificationsTitle => 'Уведомления';

  @override
  String get searchItemNotificationsSubtitle => 'История уведомлений';

  @override
  String get ehrCategoryAll => 'Все';

  @override
  String get ehrCategoryDoctorVisit => 'Визит к врачу';

  @override
  String get ehrCategoryPrescription => 'Рецепт';

  @override
  String get ehrCategoryAllergy => 'Аллергия';

  @override
  String get ehrCategoryLabResults => 'Анализы';

  @override
  String get ehrScreenTitle => 'Медкарты';

  @override
  String get ehrScreenSubtitle => 'Управление записями';

  @override
  String get ehrAddButton => 'Добавить';

  @override
  String get ehrDataProtectedBanner => 'Данные защищены';

  @override
  String get ehrPrivacyFooterTitle => 'Конфиденциальность';

  @override
  String get ehrPrivacyFooterBody =>
      'Мы используем шифрование для защиты ваших данных.';

  @override
  String get ehrDeleteRecordTitle => 'Удалить запись?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Удалить \"$title\"?';
  }

  @override
  String get ehrDeleteButton => 'Удалить';

  @override
  String get ehrAttachmentFallback => 'Вложение';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Нет записей';

  @override
  String get ehrNoRecordsYetTitle => 'Записей пока нет';

  @override
  String get ehrTryDifferentFilterBody => 'Попробуйте другой фильтр.';

  @override
  String get ehrEmptyStateBody =>
      'Добавляйте визиты, рецепты и анализы, чтобы они всегда были под рукой.';

  @override
  String get ehrAddFirstRecordButton => 'Добавить запись';

  @override
  String get ehrGalleryPermissionError => 'Нет доступа к фото';

  @override
  String get ehrFileTooLargeError => 'Файл слишком большой (макс. 5 МБ)';

  @override
  String get ehrPickDocumentError => 'Ошибка выбора файла';

  @override
  String get ehrTitleRequiredError => 'Введите название';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Прикрепите файл для $category';
  }

  @override
  String get ehrNewRecordTitle => 'Новая запись';

  @override
  String get ehrEditRecordTitle => 'Редактировать';

  @override
  String get ehrTitleFieldLabel => 'Название';

  @override
  String get ehrTitleFieldHint => 'напр. Педиатр';

  @override
  String get ehrCategoryFieldLabel => 'Категория';

  @override
  String get ehrDateFieldLabel => 'Дата';

  @override
  String get ehrDetailsFieldLabel => 'Детали';

  @override
  String get ehrDetailsFieldHint => 'Заметки, дозировка и т.д.';

  @override
  String get ehrAttachmentRequiredLabel => 'Вложение (обязательно)';

  @override
  String get ehrAttachmentOptionalLabel => 'Вложение (необязательно)';

  @override
  String get ehrAttachedFileFallback => 'Файл';

  @override
  String get ehrPhotoButton => 'Фото';

  @override
  String get ehrDocumentButton => 'Документ';

  @override
  String get cryAnalyzerAppBarSubtitle => 'Запишите плач и получите анализ ИИ.';

  @override
  String get cryAnalyzerConsentTitle => 'ИИ-анализ плача';

  @override
  String get cryAnalyzerConsentBody =>
      'Мы записываем короткий фрагмент для анализа OpenAI.\n\n• Аудио не сохраняется\n• Сохраняется только результат (напр. \"Голод\")\n• Историю можно удалить';

  @override
  String get cryAnalyzerConsentCancelButton => 'Отмена';

  @override
  String get cryAnalyzerConsentContinueButton => 'Продолжить';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Кормление записано ✓';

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
      'Покормите малыша — грудью или из бутылочки, как он привык.';

  @override
  String get cryStepsHungry2 =>
      'Обращайте внимание на признаки голода: малыш ищет грудь или сосёт ручки.';

  @override
  String get cryStepsHungry3 =>
      'Дайте малышу срыгнуть во время кормления и после него.';

  @override
  String get cryStepsSleepy1 =>
      'Приглушите свет, в комнате должно быть тихо и спокойно.';

  @override
  String get cryStepsSleepy2 => 'Прижмите малыша к себе и мягко покачайте.';

  @override
  String get cryStepsSleepy3 =>
      'Уложите малыша на спину, когда он сонный, но ещё не уснул.';

  @override
  String get cryStepsPain1 =>
      'Проверьте подгузник и смените его, если он мокрый или грязный.';

  @override
  String get cryStepsPain2 =>
      'Подержите малыша вертикально, чтобы он срыгнул, или мягко помассируйте животик.';

  @override
  String get cryStepsPain3 =>
      'Убедитесь, что малышу не жарко и не холодно, а одежда не тесная.';

  @override
  String get cryStepsAttention1 => 'Возьмите малыша на руки и прижмите к себе.';

  @override
  String get cryStepsAttention2 =>
      'Говорите или пойте тихо и ласково смотрите ему в глаза.';

  @override
  String get cryStepsAttention3 =>
      'Если вокруг шумно или много людей, перейдите в спокойную комнату.';

  @override
  String get cryStepsUncertain1 => 'Прижмите малыша к себе и мягко успокойте.';

  @override
  String get cryStepsUncertain2 =>
      'Проверьте главное: подгузник, последнее кормление и температуру.';

  @override
  String get cryStepsUncertain3 =>
      'Если плач кажется необычным для вашего малыша, позвоните педиатру.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError => 'Нет доступа к микрофону.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Нужен доступ к микрофону.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError => 'Ошибка записи.';

  @override
  String get cryAnalyzerRecordingTooShortError => 'Слишком коротко.';

  @override
  String get cryAnalyzerNoCryHeardError => 'Плач не распознан.';

  @override
  String get cryAnalyzerAnalysisFailedError => 'Ошибка анализа.';

  @override
  String get cryAnalyzerGenericError => 'Что-то пошло не так.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Анализ…';

  @override
  String get cryAnalyzerTapToRecord => 'Нажмите для записи';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed с / $max с';
  }

  @override
  String get cryAnalyzerHelpTagline => 'Мы поможем понять малыша.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Приватно';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'Данные в безопасности';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Надежно';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => 'Любимо родителями';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'Осталось анализов: $count';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'История';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% УВЕРЕННОСТИ';
  }

  @override
  String get cryAnalyzerResultHmm => 'ХМ…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'ВЕРОЯТНО $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'МАЛЫШ $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Это лишь предположение — доверяйте интуиции.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Возможно также: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Если плач необычен, обратитесь к врачу.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Что делать?';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Записать кормление';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Начать сон';

  @override
  String get cryAnalyzerFeedbackThanks => 'Спасибо!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Это верно?';

  @override
  String get cryAnalyzerListenAgainButton => 'Слушать снова';

  @override
  String get cryAnalyzerDoneButton => 'Готово';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Это не диагноз. · $count осталось';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => 'Это не диагноз.';

  @override
  String get cryAnalyzerTryAgainButton => 'Повторить';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Настройки';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'только что';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes мин. назад';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours ч. назад';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days д. назад';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Последнее кормление:';

  @override
  String get memoriesScreenTitle => 'Воспоминания';

  @override
  String get memoriesScreenSubtitle => 'Ценные моменты ⭐';

  @override
  String get memoriesAddMemoryButton => 'Добавить';

  @override
  String get memoriesDeleteConfirmTitle => 'Удалить?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Удалить \"$title\"?';
  }

  @override
  String get memoriesCancelButton => 'Отмена';

  @override
  String get memoriesDeleteButton => 'Удалить';

  @override
  String get memoriesDeletedToast => 'Удалено';

  @override
  String get memoriesDeleteFailedToast => 'Ошибка удаления';

  @override
  String get memoriesSavedToast => 'Сохранено!';

  @override
  String get memoriesSaveFailedToast => 'Ошибка сохранения';

  @override
  String get memoriesRetryButton => 'Повторить';

  @override
  String get memoriesNoMemoriesYet => 'Воспоминаний пока нет.';

  @override
  String get memoriesGalleryPermissionError => 'Нет доступа к фото';

  @override
  String get memoriesTakePhoto => 'Сделать фото';

  @override
  String get memoriesChooseFromGallery => 'Выбрать из галереи';

  @override
  String get memoriesCameraError =>
      'Не удалось открыть камеру. Вы можете выбрать фото из галереи.';

  @override
  String get memoriesTitleRequiredError => 'Введите название';

  @override
  String get memoriesAddNewMemoryTitle => 'Новое воспоминание';

  @override
  String get memoriesTapToAddPhoto => 'Добавить фото';

  @override
  String get memoriesPhotoPrivacyNotice => 'Фото хранятся приватно.';

  @override
  String get memoriesTitleFieldLabel => 'Название *';

  @override
  String get memoriesTitleFieldHint => 'напр. Первая улыбка…';

  @override
  String get memoriesNoteFieldLabel => 'Заметка (необязательно)';

  @override
  String get memoriesNoteFieldHint => 'Опишите момент…';

  @override
  String get memoriesSaveMemoryButton => 'Сохранить';

  @override
  String get memoriesEmptyTitle => 'Добавьте первое фото';

  @override
  String get memoriesEmptyBody => 'Нажмите +, чтобы добавить\nфото или видео.';

  @override
  String get memoriesFeaturePrivateTitle => 'Приватно';

  @override
  String get memoriesFeaturePrivateSubtitle => 'Видно только вам.';

  @override
  String get memoriesFeatureBackupTitle => 'Авто-резерв';

  @override
  String get memoriesFeatureBackupSubtitle => 'Данные в безопасности.';

  @override
  String get memoriesFeatureTimelineTitle => 'Хронология';

  @override
  String get memoriesFeatureTimelineSubtitle => 'Рост день за днем.';

  @override
  String get memoriesSafeFooterTitle => 'Безопасность';

  @override
  String get memoriesSafeFooterBody => 'Ваши данные защищены.';

  @override
  String get userProfileUpdatedSuccess => 'Профиль обновлен!';

  @override
  String get userProfileEditTitle => 'Редактировать';

  @override
  String get userProfileTapToChangePhoto => 'Сменить фото';

  @override
  String get userProfileDisplayNameLabel => 'Имя';

  @override
  String get userProfileYourNameHint => 'Ваше имя';

  @override
  String get userProfileEmailLabel => 'Email';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Сохранить';

  @override
  String get userProfileEmptyNameError => 'Имя не может быть пустым';

  @override
  String get userProfileSaveFailedError => 'Ошибка сохранения.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Сначала укажите данные малыша';

  @override
  String get profilePhotoUpdated => 'Фото обновлено';

  @override
  String get profilePhotoUpdateFailed => 'Ошибка обновления фото';

  @override
  String get profileMetricWeight => 'Вес';

  @override
  String get profileMetricHeight => 'Рост';

  @override
  String get profileMetricHeadCircumference => 'Окружность головы';

  @override
  String get profileWeightHint => 'напр. 5.2';

  @override
  String get profileHeightHint => 'напр. 62.0';

  @override
  String get profileHeadHint => 'напр. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Обновить $metric';
  }

  @override
  String get profileSignOutTitle => 'Выйти';

  @override
  String get profileSignOutConfirmBody => 'Вы уверены?';

  @override
  String get profileSignOutButton => 'Выйти';

  @override
  String get profileWeightLabel => 'ВЕС';

  @override
  String get profileHeightLabel => 'РОСТ';

  @override
  String get profileHeadCircLabel => 'ОКР. ГОЛОВЫ';

  @override
  String get profileEditBabyDetails => 'Данные малыша';

  @override
  String get profileEditBabyDetailsSubtitle => 'Имя, дата, параметры';

  @override
  String get profileNotifications => 'Уведомления';

  @override
  String get profileNotificationsSubtitle => 'Настройки';

  @override
  String get profileLanguage => 'Язык';

  @override
  String get profileLanguageSubtitle => 'Русский';

  @override
  String get profileSettings => 'Настройки';

  @override
  String get profileSettingsSubtitle => 'Общие';

  @override
  String get addReminderScreenTitle => 'Напоминание';

  @override
  String get addReminderScreenSubtitle => 'Что добавить?';

  @override
  String get addReminderCategoryMedicineTitle => 'Лекарство';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Напоминания о приеме';

  @override
  String get addReminderCategoryFeedTitle => 'Кормление';

  @override
  String get addReminderCategoryFeedSubtitle => 'Напоминания о еде';

  @override
  String get addReminderCategorySleepTitle => 'Сон';

  @override
  String get addReminderCategorySleepSubtitle => 'Время сна';

  @override
  String get addReminderCategoryDoctorTitle => 'Врач';

  @override
  String get addReminderCategoryDoctorSubtitle => 'Визит к врачу';

  @override
  String get addReminderCategoryCustomTitle => 'Свое';

  @override
  String get addReminderCategoryCustomSubtitle => 'Создать свое';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Свое напоминание';

  @override
  String get addReminderDialogTitle => 'Добавить';

  @override
  String get addReminderScheduleTitleLabel => 'Название';

  @override
  String get addReminderTitleRequiredError => 'Нужно название';

  @override
  String get addReminderDateLabel => 'Дата';

  @override
  String get addReminderTimeLabel => 'Время';

  @override
  String get addReminderCustomNoteLabel => 'Заметка';

  @override
  String get addReminderCustomNoteHint => 'Напр. после еды';

  @override
  String get addReminderRepeatLabel => 'Повтор';

  @override
  String get addReminderRepeatScheduleLabel => 'Расписание повтора';

  @override
  String get addReminderRepeatTypeLabel => 'Тип повтора';

  @override
  String get addReminderRepeatNever => 'Никогда';

  @override
  String get addReminderRepeatDaily => 'Ежедневно';

  @override
  String get addReminderRepeatWeekly => 'Еженедельно';

  @override
  String get addReminderRepeatMonthly => 'Ежемесячно';

  @override
  String get addReminderSaveButton => 'Сохранить';

  @override
  String get addReminderPastTimeError => 'Время уже прошло';

  @override
  String get addReminderSavedMessage => 'Сохранено';

  @override
  String get addReminderSaveFailedError => 'Ошибка сохранения.';

  @override
  String get settingsScreenTitle => 'Настройки';

  @override
  String get settingsAppBarSubtitle => 'Конфигурация приложения.';

  @override
  String get settingsSectionAppearance => 'Внешний вид';

  @override
  String get settingsDarkModeLabel => 'Темная тема';

  @override
  String get settingsDarkModeSubtitle => 'Для комфорта глаз.';

  @override
  String get settingsDarkModeOnToast => 'Вкл';

  @override
  String get settingsDarkModeOffToast => 'Выкл';

  @override
  String get settingsSectionLanguageRegion => 'Язык и регион';

  @override
  String get settingsAppLanguageLabel => 'Язык приложения';

  @override
  String get settingsAppLanguageSubtitle => 'Локализация.';

  @override
  String get settingsSectionPreferences => 'Предпочтения';

  @override
  String get settingsNotificationsLabel => 'Уведомления';

  @override
  String get settingsNotificationsSubtitle => 'Напоминания.';

  @override
  String get settingsMetricUnitsLabel => 'Метрическая система';

  @override
  String get settingsMetricUnitsSubtitle => 'кг / см.';

  @override
  String get settingsSectionAboutApp => 'О приложении';

  @override
  String get settingsAppVersionLabel => 'Версия';

  @override
  String get settingsAppVersionSubtitle => 'Текущая сборка.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Политика';

  @override
  String get settingsPrivacyPolicySubtitle => 'Конфиденциальность.';

  @override
  String get settingsTermsOfUseLabel => 'Условия';

  @override
  String get settingsTermsOfUseSubtitle => 'Соглашение.';

  @override
  String get settingsSectionDangerZone => 'Опасно';

  @override
  String get settingsLogoutLabel => 'Выйти';

  @override
  String get settingsLogoutSubtitle => 'Выход из аккаунта';

  @override
  String get settingsDeleteAccountLabel => 'Удалить аккаунт';

  @override
  String get settingsDeleteAccountSubtitle => 'Удаление всех данных.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Ошибка открытия $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Выход';

  @override
  String get settingsLogoutDialogBody => 'Вы уверены?';

  @override
  String get settingsLogoutButton => 'Выйти';

  @override
  String get settingsCancelButton => 'Отмена';

  @override
  String get settingsDeleteAccountDialogTitle => 'Удаление';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Это удалит все данные. Нельзя отменить.';

  @override
  String get settingsDeleteButton => 'Удалить';

  @override
  String get settingsDeleteAccountFailedError => 'Ошибка удаления.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Подтвердите пароль';

  @override
  String get settingsWrongPasswordError => 'Неверный пароль.';

  @override
  String get settingsConfirmPasswordBody => 'Введите пароль для удаления.';

  @override
  String get settingsPasswordFieldHint => 'Пароль';

  @override
  String get settingsOptionsLabel => 'Опции';

  @override
  String get logsScreenTitle => 'Журнал';

  @override
  String get logsScreenSubtitle => 'Все записи';

  @override
  String get logsCalendarTab => 'Календарь';

  @override
  String get logsWeeklyTab => 'Неделя';

  @override
  String get logsSummaryFeeding => 'Кормление';

  @override
  String get logsSummaryMore => 'Еще';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/день';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursч $minutesм/день';
  }

  @override
  String get logsDailyLogsHeading => 'Записи';

  @override
  String get logsSevenDaysLabel => '7 дней';

  @override
  String get logsTodayBadge => 'Сегодня';

  @override
  String get logsAmLabel => 'ДП';

  @override
  String get logsPmLabel => 'ПП';

  @override
  String get logsKindDiaperChange => 'Подгузник';

  @override
  String get logsKindFeedingBottle => 'Бутылочка';

  @override
  String get logsKindSolidFood => 'Прикорм';

  @override
  String get logsKindBreastfeedingLeft => 'Грудь (Л)';

  @override
  String get logsKindBreastfeedingRight => 'Грудь (П)';

  @override
  String get logsEditFailedError =>
      'Не удалось обновить запись. Попробуйте снова.';

  @override
  String get logsEditSavedMessage => 'Время обновлено';

  @override
  String get logsDeleteConfirmTitle => 'Удалить эту запись?';

  @override
  String get logsDeleteConfirmBody =>
      'Запись будет удалена навсегда. Это действие нельзя отменить.';

  @override
  String get logsDeleteConfirmAction => 'Удалить';

  @override
  String get logsDeleteFailedError =>
      'Не удалось удалить запись. Попробуйте снова.';

  @override
  String get logsKindGrowth => 'Рост';

  @override
  String get logsKindGeneric => 'Запись';

  @override
  String logsVolumeMl(num ml) {
    return '$ml мл';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesм';
  }

  @override
  String get logsAddNewLogButton => 'Добавить';

  @override
  String get logsEmptyStateForDay => 'Нет записей';

  @override
  String get sleepTrackerTitle => 'Трекер сна';

  @override
  String get sleepTrackerHeaderSubtitle => 'Мониторинг сна.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Начато в $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Сохранение...';

  @override
  String get sleepTrackerStopTracking => 'Стоп';

  @override
  String get sleepTrackerStartLogging => 'Начать сон';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Сон: $minutesм';
  }

  @override
  String get sleepTrackerSaveFailed => 'Ошибка сохранения.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Всего сна сегодня';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count записей';
  }

  @override
  String get sleepTrackerTodaysHistory => 'История';

  @override
  String get sleepTrackerNoEntriesToday => 'Нет записей';

  @override
  String get sleepTrackerErrorLoadingData => 'Ошибка загрузки';

  @override
  String get sleepAnalysisTitle => 'Анализ сна';

  @override
  String get sleepAnalysisSubtitle => 'Паттерны сна';

  @override
  String get sleepAnalysisEmptyTitle => 'Нет данных';

  @override
  String get sleepAnalysisEmptySubtitle => 'Запишите сон';

  @override
  String get sleepAnalysisPerDayTitle => 'Сон в день';

  @override
  String get sleepAnalysisLast7Days => '7 дней';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Разбор дня';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Отслеживание паттернов';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Среднее';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Всего снов';

  @override
  String get sleepAnalysisLongestLabel => 'Самый долгий';

  @override
  String get sleepAnalysisTodayLabel => 'Сегодня';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сна',
      one: '1 сон',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Нет напоминаний';

  @override
  String get remindersSyncErrorBody => 'Добавьте первое через +.';

  @override
  String get remindersRetryButton => 'Повторить';

  @override
  String get remindersAddReminderButton => 'Добавить';

  @override
  String get remindersNextReminderLabel => 'Следующее';

  @override
  String get remindersCouldNotMarkDone => 'Ошибка';

  @override
  String get remindersDoneButton => 'Готово';

  @override
  String get remindersTodaySectionTitle => 'Сегодня';

  @override
  String get remindersEmptyStateTitle => 'Нет напоминаний';

  @override
  String get remindersEmptyStateBody => 'Добавьте кормление, сон, лекарства';

  @override
  String get remindersAddFirstReminderButton => 'Добавить';

  @override
  String get remindersCouldNotUpdate => 'Ошибка обновления';

  @override
  String get remindersUpcomingScheduleHeading => 'Предстоящее';

  @override
  String get remindersCompletedTasksHeading => 'Выполнено';

  @override
  String get remindersDeleteDialogTitle => 'Удалить?';

  @override
  String get remindersDeleteButton => 'Удалить';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Сегодня • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Завтра • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'План питания';

  @override
  String get dietChartAppBarSubtitle => 'Здоровое питание';

  @override
  String get dietChartStage0To4Label => '0–4 месяца';

  @override
  String get dietChartStage0To4Title => 'Только молоко';

  @override
  String get dietChartStage0To4Feed1 => 'Грудное молоко по требованию';

  @override
  String get dietChartStage0To4Feed2 => 'Смесь по требованию';

  @override
  String get dietChartStage0To4Feed3 => '8–12 кормлений в сутки';

  @override
  String get dietChartStage0To4Tip => 'Частые кормления помогают расти.';

  @override
  String get dietChartStage4To6Label => '4–6 месяцев';

  @override
  String get dietChartStage4To6Title => 'Готовность к прикорму';

  @override
  String get dietChartStage4To6Feed1 => 'Молоко — основа';

  @override
  String get dietChartStage4To6Feed2 => 'Начало прикорма';

  @override
  String get dietChartStage4To6Feed3 => '1–2 раза в день';

  @override
  String get dietChartStage4To6AvoidCereals => 'Каши до готовности';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Коровье молоко';

  @override
  String get dietChartStage4To6Tip =>
      'Признаки: держит голову, сидит с поддержкой.';

  @override
  String get dietChartStage6To8Label => '6–8 месяцев';

  @override
  String get dietChartStage6To8Title => 'Первые продукты';

  @override
  String get dietChartStage6To8Feed1 => 'Пюре овощи/фрукты';

  @override
  String get dietChartStage6To8Feed2 => 'Богатые железом продукты';

  @override
  String get dietChartStage6To8Feed3 => 'Продолжать молоко';

  @override
  String get dietChartStage6To8Tip => 'Один продукт за раз, ждите 3 дня.';

  @override
  String get dietChartStage8To12Label => '8–12 месяцев';

  @override
  String get dietChartStage8To12Title => 'Кусочки';

  @override
  String get dietChartStage8To12Feed1 => 'Мягкие кусочки';

  @override
  String get dietChartStage8To12Feed2 => 'Яйца, йогурт';

  @override
  String get dietChartStage8To12Feed3 => 'Семейный стол без специй';

  @override
  String get dietChartStage8To12Tip => 'Развивайте навыки жевания.';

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
  String get dietChartAvoidWater => 'Вода';

  @override
  String get dietChartAvoidJuice => 'Сок';

  @override
  String get dietChartAvoidSolids => 'Прикорм';

  @override
  String get dietChartAvoidHoney => 'Мед';

  @override
  String get dietChartAvoidSalt => 'Соль';

  @override
  String get dietChartAvoidSugar => 'Сахар';

  @override
  String get dietChartAvoidWholeNuts => 'Орехи';

  @override
  String get dietChartAvoidPopcorn => 'Попкорн';

  @override
  String get dietChartAvoidWholeGrapes => 'Виноград';

  @override
  String get dietChartAvoidHardFoods => 'Твердая еда';

  @override
  String get dietChartMealPlannerTitle => 'Планировщик';

  @override
  String get dietChartMealPlannerSubtitle => 'План питания';

  @override
  String get dietChartToggleDaily => 'День';

  @override
  String get dietChartToggleWeekly => 'Неделя';

  @override
  String get dietChartColumnTime => 'Время';

  @override
  String get dietChartColumnMeal => 'Прием';

  @override
  String get dietChartColumnFood => 'Еда';

  @override
  String get dietChartColumnQuantity => 'Кол-во';

  @override
  String get dietChartColumnAction => 'Действие';

  @override
  String get dietChartAddMealButton => 'Добавить';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Завтрак';

  @override
  String get dietChartMealSnack => 'Перекус';

  @override
  String get dietChartMealLunch => 'Обед';

  @override
  String get dietChartMealDinner => 'Ужин';

  @override
  String get dietChartFoodBananaPuree => 'Банановое пюре';

  @override
  String get dietChartFoodApplePuree => 'Яблочное пюре';

  @override
  String get dietChartFoodRiceCereal => 'Рисовая каша';

  @override
  String get dietChartFoodPearPuree => 'Грушевое пюре';

  @override
  String get dietChartFoodMashedVegetables => 'Овощное пюре';

  @override
  String get dietChartQty2Tbsp => '2 ст.л.';

  @override
  String get dietChartQty3Tbsp => '3 ст.л.';

  @override
  String get dietChartAddMealTitle => 'Добавить';

  @override
  String get dietChartEditMealTitle => 'Редактировать';

  @override
  String get dietChartTimeFieldLabel => 'Время (напр. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Прием (напр. Завтрак)';

  @override
  String get dietChartFoodFieldLabel => 'Еда';

  @override
  String get dietChartQuantityFieldLabel => 'Кол-во';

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
      'Цветная полоса показывает диапазон от 15-го до 85-го перцентиля по Стандартам роста детей ВОЗ (2006) — большинство малышей находятся в его пределах. Это инструмент для наблюдения, а не диагноз — лучший советчик по росту вашего малыша — педиатр.';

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
  String get dietChartDefaultMealName => 'Еда';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Удалено $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Отмена';

  @override
  String get dietChartNowBadge => 'СЕЙЧАС';

  @override
  String get dietChartWhatToFeedLabel => 'Что давать';

  @override
  String get dietChartAvoidLabel => 'Избегать';

  @override
  String get dietChartUniqueBabyTitle => 'Каждый малыш уникален';

  @override
  String get dietChartUniqueBabyBody =>
      'Следите за реакцией и консультируйтесь с врачом.';

  @override
  String get soundsAppBarTitle => 'Звуки';

  @override
  String get soundsAppBarSubtitle => 'Успокойте малыша.';

  @override
  String get soundsTabAllSounds => 'Все';

  @override
  String get soundsTabFavorites => 'Избранное';

  @override
  String get soundsNoFavoritesYet => 'Нет избранного.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Ошибка $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Фон';

  @override
  String get soundsSleepTimerLabel => 'Таймер';

  @override
  String get soundsSleepChipOff => 'Выкл';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutesм';
  }

  @override
  String get soundsStopButton => 'Стоп';

  @override
  String get soundNameAbcdSong => 'Песенка ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Бее, бее, черная овечка';

  @override
  String get soundNameBingo => 'Бинго';

  @override
  String get soundNameBrahmsLullaby => 'Колыбельная Брамса';

  @override
  String get soundNameCalmingRain => 'Дождь';

  @override
  String get soundNameHeadShoulders => 'Голова и плечи';

  @override
  String get soundNameHeartbeat => 'Сердцебиение';

  @override
  String get soundNameHeyDiddle => 'Хей, диддл, диддл';

  @override
  String get soundNameHickoryDickory => 'Хикори Дикори Док';

  @override
  String get soundNameHumming => 'Гудение';

  @override
  String get soundNameHushLittleBaby => 'Тише, малыш';

  @override
  String get soundNameIAmALittleTeapot => 'Я маленький чайник';

  @override
  String get soundNameIfYoureHappy => 'Если весело живется';

  @override
  String get soundNameIncyWincySpider => 'Крошечный паучок';

  @override
  String get soundNameLowPinkNoise => 'Розовый шум';

  @override
  String get soundNameLullaby => 'Колыбельная';

  @override
  String get soundNameMaryHadALittleLamb => 'У Мэри был барашек';

  @override
  String get soundNameOldMacDonald => 'Старый Макдональд';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Раз, два, застегни пряжку';

  @override
  String get soundNamePatACake => 'Ладушки-ладушки';

  @override
  String get soundNamePeaceRelaxRain => 'Дождь для релакса';

  @override
  String get soundNameRockABye => 'Баю-баюшки-баю';

  @override
  String get soundNameRowRowRowYourBoat => 'Плыви, плыви, лодочка';

  @override
  String get soundNameSoftBrownNoise => 'Коричневый шум';

  @override
  String get soundNameSoftLullabySpanish => 'Колыбельная (исп.)';

  @override
  String get soundNameSoothingOceanWaves => 'Океан';

  @override
  String get soundNameTheForestIsDreaming => 'Лес';

  @override
  String get soundNameTwinkleTwinkle => 'Сияй, сияй, звездочка';

  @override
  String get soundNameWheelsOnTheBus => 'Колеса автобуса';

  @override
  String get soundNameWhiteNoise => 'Белый шум';

  @override
  String get sleepPredictionDiscardedTooShort => 'Слишком коротко';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Сон · $minutesм';
  }

  @override
  String get sleepPredictionPm => 'ПП';

  @override
  String get sleepPredictionAm => 'ДП';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'начато в $time';
  }

  @override
  String get sleepPredictionWindowPassed => 'окно прошло';

  @override
  String get sleepPredictionSleepingNowLabel => 'СПИТ';

  @override
  String get sleepPredictionBedtimeLabel => 'ВРЕМЯ СНА';

  @override
  String get sleepPredictionNextNapLabel => 'СЛЕДУЮЩИЙ СОН';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutesм';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'через $minutes мин';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Лучшее время: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'График сна';

  @override
  String get sleepPredictionLearningEllipsis => 'Обучение…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence уверенности';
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
      'Это рекомендация, а не медицинский совет. Каждый ребёнок разный — следите за сигналами малыша и обсудите вопросы сна с педиатром.';

  @override
  String get sleepConfidenceHighBadge => 'Высокая уверенность';

  @override
  String get sleepConfidenceMediumBadge => 'Средняя уверенность';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Следующий сон: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Время сна: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Скоро дневной сон 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Скоро время сна 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Окно сна малыша откроется около $time — пора успокаиваться.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Спит $minutesм 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window мин бодрствования';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window мин бодрствования';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Последнее бодрствование';

  @override
  String get sleepPredictionCompletedLabel => 'Завершено';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Время сна';

  @override
  String get sleepPredictionNextNapTileTitle => 'Следующий сон';

  @override
  String get sleepPredictionNowLabel => 'Сейчас';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Через $minutes мин';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Следующий сон';

  @override
  String get sleepPredictionEstimatedLabel => 'Оценка';

  @override
  String get sleepPredictionAgeNormsTip =>
      'По нормам возраста — запишите 3-5 дней для персонализации.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Как прогноз погоды — следите за признаками усталости.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Бодрствование';

  @override
  String get sleepPredictionAwakeTimerPaused => 'Спит — таймер на паузе';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed мин из $window';
  }

  @override
  String get sleepPredictionStatusSleepingNow => 'Ребенок спит — нажмите Стоп';

  @override
  String get sleepPredictionStatusNoLogYet => 'Запишите сон';

  @override
  String get sleepPredictionStatusOvertired => 'Переутомление';

  @override
  String get sleepPredictionStatusSleepySoon => 'Скоро захочет спать';

  @override
  String get sleepPredictionStatusComfortablyAwake => 'Бодрствует';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Хронология';

  @override
  String get sleepPredictionNoSleepLoggedToday => 'Нет записей — начните сон.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Сон $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Бодрствует';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'След. сон (прогноз)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Следите за зеванием и трением глаз.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Записывайте больше снов для точности';

  @override
  String get sleepPredictionLogASleepButton => 'Записать сон';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Спит $minutesм — стоп';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Начать сон';

  @override
  String get sleepPredictionSomethingWentWrong => 'Ошибка';

  @override
  String get bfScreenTitle => 'Грудное вскармливание';

  @override
  String get bfSessionInProgress => 'Сеанс идет...';

  @override
  String get bfTrackNursingSessions => 'Трекинг кормлений.';

  @override
  String get bfLogAndStopButton => 'Записать и стоп';

  @override
  String get bfStartSessionButton => 'Начать';

  @override
  String get bfSelectSideLabel => 'Выберите сторону';

  @override
  String get bfSideLeft => 'Левая';

  @override
  String get bfSideRight => 'Правая';

  @override
  String get bfSideBoth => 'Обе';

  @override
  String get bfAddNotesHint => 'Заметки...';

  @override
  String get bfTodaysSessionsHeading => 'Сегодня';

  @override
  String bfSideLabel(String side) {
    return 'Сторона $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get bfErrorLoading => 'Ошибка';

  @override
  String get bfSaveError => 'Ошибка сохранения.';

  @override
  String get mythBustersTitle => 'Разрушители мифов';

  @override
  String get mythBustersSubtitle => 'Нажмите, чтобы узнать правду.';

  @override
  String get mythBustersMythBadge => 'МИФ';

  @override
  String get mythBustersFactBadge => 'ФАКТ';

  @override
  String get mythCategoryFeeding => 'Питание';

  @override
  String get mythCategoryCrying => 'Плач';

  @override
  String get mythCategorySleep => 'Сон';

  @override
  String get mythCategoryHealth => 'Здоровье';

  @override
  String get mythCategoryDevelopment => 'Развитие';

  @override
  String get mythBuster1Myth => 'Мед помогает от колик.';

  @override
  String get mythBuster1Fact =>
      'Мед НЕЛЬЗЯ детям до 12 месяцев. Риск ботулизма.';

  @override
  String get mythBuster2Myth => 'Вода нужна для гидратации.';

  @override
  String get mythBuster2Fact =>
      'До 6 месяцев достаточно молока. Вода опасна (гипонатриемия).';

  @override
  String get mythBuster3Myth => 'Смесь помогает спать лучше.';

  @override
  String get mythBuster3Fact =>
      'Смесь переваривается дольше, но это не значит, что сон лучше.';

  @override
  String get mythBuster4Myth => 'Плач учит независимости.';

  @override
  String get mythBuster4Fact =>
      'Новорожденные не могут успокаивать себя. Отклик на плач создает привязанность.';

  @override
  String get mythBuster5Myth => 'Плач — всегда голод.';

  @override
  String get mythBuster5Fact =>
      'Причин много: усталость, подгузник, боль, контакт.';

  @override
  String get mythBuster6Myth => 'Сон всю ночь в 3 месяца.';

  @override
  String get mythBuster6Fact => 'Ночные пробуждения — норма в первый год.';

  @override
  String get mythBuster7Myth => 'Ванна всегда помогает уснуть.';

  @override
  String get mythBuster7Fact => 'Некоторых ванна бодрит. Наблюдайте.';

  @override
  String get mythBuster8Myth => 'Прорезывание зубов — это жар и диарея.';

  @override
  String get mythBuster8Fact => 'Это признаки инфекции, а не зубов.';

  @override
  String get mythBuster9Myth => 'Каджал (сурьма) полезен.';

  @override
  String get mythBuster9Fact => 'Содержит свинец. Опасно для мозга.';

  @override
  String get mythBuster10Myth => 'Ходунки помогают ходить.';

  @override
  String get mythBuster10Fact => 'Ходунки ЗАДЕРЖИВАЮТ развитие и опасны.';

  @override
  String get mythBuster11Myth => 'Два языка путают ребенка.';

  @override
  String get mythBuster11Fact => 'Исследования доказывают обратное.';

  @override
  String get mythBuster12Myth => 'Массаж растягивает конечности.';

  @override
  String get mythBuster12Fact =>
      'Силовое растягивание опасно. Массаж должен быть мягким.';

  @override
  String get mythBuster13Myth => 'Молозиво — это грязь.';

  @override
  String get mythBuster13Fact =>
      'Молозиво — \"жидкое золото\", защита от инфекций.';

  @override
  String get mythBuster14Myth => 'Сахарная вода — традиция.';

  @override
  String get mythBuster14Fact => 'Опасно для сахара в крови и ГВ.';

  @override
  String get mythBuster15Myth => 'Прикорм помогает спать.';

  @override
  String get mythBuster15Fact => 'Нет связи. Риск аллергии и проблем с ЖКТ.';

  @override
  String get mythBuster16Myth => 'Бритье головы делает волосы гуще.';

  @override
  String get mythBuster16Fact => 'Густота зависит от генетики.';

  @override
  String get mythBuster17Myth => 'При жаре нужно укутать.';

  @override
  String get mythBuster17Fact => 'Опасно! Перегрев ведет к росту температуры.';

  @override
  String get mythBuster18Myth => 'Тальк защищает от сыпи.';

  @override
  String get mythBuster18Fact => 'Вдыхание талька опасно для легких.';

  @override
  String get mythBuster19Myth => 'Ребенка можно избаловать руками.';

  @override
  String get mythBuster19Fact => 'Контакт с родителями — основа развития.';

  @override
  String get mythBuster20Myth => 'Стояние на коленях ведет к кривизне ног.';

  @override
  String get mythBuster20Fact => 'Легкое искривление — норма до 2-3 лет.';

  @override
  String get historyScreenTitle => 'История';

  @override
  String get historyScreenSubtitle => 'Все записи';

  @override
  String get historyDateToday => 'Сегодня';

  @override
  String get historyDateYesterday => 'Вчера';

  @override
  String get historyNoEntriesYet => 'Нет записей';

  @override
  String get historyStartTrackingPrompt => 'Начните трекинг';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Ошибка загрузки';

  @override
  String get historyRetryButton => 'Повторить';

  @override
  String get historyTypeFeed => 'Кормление';

  @override
  String get historyTypeBreastfeed => 'ГВ';

  @override
  String get historyTypeBreastLeft => 'Грудь (Л)';

  @override
  String get historyTypeBreastRight => 'Грудь (П)';

  @override
  String get historyTypeBottle => 'Бутылочка';

  @override
  String get historyTypeSolidFood => 'Прикорм';

  @override
  String get historyTypePump => 'Сцеживание';

  @override
  String get historyTypeDiaper => 'Подгузник';

  @override
  String get historyTypeSleep => 'Сон';

  @override
  String get historyTypeWater => 'Вода';

  @override
  String get historyTypeTemperature => 'Температура';

  @override
  String get historyTypeGrowth => 'Рост';

  @override
  String get historyTypeActivity => 'Активность';

  @override
  String historyMlBottle(String ml) {
    return '$ml мл';
  }

  @override
  String get historyDefaultSolidFood => 'Прикорм';

  @override
  String get historyLeftSide => 'Левая';

  @override
  String get historyRightSide => 'Правая';

  @override
  String historyMlPumped(String ml) {
    return '$ml мл';
  }

  @override
  String get historyPumped => 'Сцежено';

  @override
  String historySideLabel(String side) {
    return 'Сторона $side';
  }

  @override
  String get historySleepSession => 'Сон';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesм';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml мл';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — Жар';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weightкг · $heightсм';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weightкг';
  }

  @override
  String historyHeightCm(String height) {
    return '$heightсм';
  }

  @override
  String get helpTipsAppBarTitle => 'Советы';

  @override
  String get helpTipsAppBarSubtitle => 'Гид на первый год.';

  @override
  String get helpTipsSearchHint => 'Поиск советов...';

  @override
  String get helpTipsCategoryAll => 'Все';

  @override
  String get helpTipsCategoryFeeding => 'Питание';

  @override
  String get helpTipsCategorySleep => 'Сон';

  @override
  String get helpTipsCategoryCrying => 'Плач';

  @override
  String get helpTipsCategoryGrowth => 'Рост';

  @override
  String get helpTipsCategoryCare => 'Уход';

  @override
  String get helpTipsMostPopularSectionTitle => 'Популярное';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Основы сна';

  @override
  String get helpTipsViewAllLink => 'Все ›';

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
  String get helpTipsGeneralGuidanceDisclaimer => 'Только общие советы.';

  @override
  String get helpTipsCard1Title => 'Кормление';

  @override
  String get helpTipsCard1Subtitle => '0-12 месяцев.';

  @override
  String get helpTipsCard1Point1 => '0-6 мес: только молоко.';

  @override
  String get helpTipsCard1Point2 => 'Кормите по требованию.';

  @override
  String get helpTipsCard1Point3 => '6 мес: начало прикорма.';

  @override
  String get helpTipsCard1Point4 => 'Первое: каши, овощи.';

  @override
  String get helpTipsCard1Point5 => '6-9 мес: 2-3 приема пищи.';

  @override
  String get helpTipsCard1Point6 => '9-12 мес: кусочки.';

  @override
  String get helpTipsCard1Point7 => 'Без меда и соли.';

  @override
  String get helpTipsCard2Title => 'Аллергии';

  @override
  String get helpTipsCard2Subtitle => 'Введение продуктов.';

  @override
  String get helpTipsCard2Point1 => 'Вводите по одному.';

  @override
  String get helpTipsCard2Point2 => 'Раннее введение — защита.';

  @override
  String get helpTipsCard2Point3 => 'Утром для наблюдения.';

  @override
  String get helpTipsCard2Point4 => 'Ждите 2-3 дня.';

  @override
  String get helpTipsCard2Point5 => 'Сыпь — к врачу.';

  @override
  String get helpTipsCard2Point6 => 'Отек — скорая.';

  @override
  String get helpTipsCard2Point7 => 'Регулярность важна.';

  @override
  String get helpTipsCard3Title => 'Грудное вскармливание';

  @override
  String get helpTipsCard3Subtitle => 'Лактация.';

  @override
  String get helpTipsCard3Point1 => 'Правильный захват.';

  @override
  String get helpTipsCard3Point2 => 'Не должно быть боли.';

  @override
  String get helpTipsCard3Point3 => 'Спрос рождает предложение.';

  @override
  String get helpTipsCard3Point4 => 'Кластерное кормление — норма.';

  @override
  String get helpTipsCard3Point5 => 'Мокрые подгузники — показатель.';

  @override
  String get helpTipsCard3Point6 => 'Хранение молока.';

  @override
  String get helpTipsCard3Point7 => 'Постепенное отлучение.';

  @override
  String get helpTipsCard4Title => 'Смесь';

  @override
  String get helpTipsCard4Subtitle => 'Приготовление.';

  @override
  String get helpTipsCard4Point1 => 'Любая смесь подходит.';

  @override
  String get helpTipsCard4Point2 => 'Соблюдайте пропорции.';

  @override
  String get helpTipsCard4Point3 => 'Безопасная вода.';

  @override
  String get helpTipsCard4Point4 => 'Не хранить остатки.';

  @override
  String get helpTipsCard4Point5 => 'Хранение в холодильнике.';

  @override
  String get helpTipsCard4Point6 => 'Темп кормления.';

  @override
  String get helpTipsCard4Point7 => 'Смена бренда — к врачу.';

  @override
  String get helpTipsCard5Title => 'Сон';

  @override
  String get helpTipsCard5Subtitle => 'Безопасность.';

  @override
  String get helpTipsCard5Point1 => 'Сон на спине.';

  @override
  String get helpTipsCard5Point2 => 'Пустая кроватка.';

  @override
  String get helpTipsCard5Point3 => 'Нормы сна.';

  @override
  String get helpTipsCard5Point4 => 'Окна бодрствования.';

  @override
  String get helpTipsCard5Point5 => 'Ритуал перед сном.';

  @override
  String get helpTipsCard5Point6 => 'Ночные пробуждения.';

  @override
  String get helpTipsCard5Point7 => 'Совместный сон в комнате.';

  @override
  String get helpTipsCard6Title => 'Плач';

  @override
  String get helpTipsCard6Subtitle => 'Как успокоить.';

  @override
  String get helpTipsCard6Point1 => 'Типы плача.';

  @override
  String get helpTipsCard6Point2 => 'Чек-лист причин.';

  @override
  String get helpTipsCard6Point3 => '5 S (пеленание и др).';

  @override
  String get helpTipsCard6Point4 => 'Вечерний плач.';

  @override
  String get helpTipsCard6Point5 => 'Колики проходят.';

  @override
  String get helpTipsCard6Point6 => 'Перерыв для мамы.';

  @override
  String get helpTipsCard6Point7 => 'Необычный плач — к врачу.';

  @override
  String get helpTipsCard7Title => 'Рост';

  @override
  String get helpTipsCard7Subtitle => 'Параметры.';

  @override
  String get helpTipsCard7Point1 => 'Восстановление веса.';

  @override
  String get helpTipsCard7Point2 => 'Своя кривая роста.';

  @override
  String get helpTipsCard7Point3 => 'Регулярный трекинг.';

  @override
  String get helpTipsCard7Point4 => 'Скачки роста.';

  @override
  String get helpTipsCard7Point5 => 'Нормы достижений.';

  @override
  String get helpTipsCard7Point6 => 'Графики в приложении.';

  @override
  String get helpTipsCard7Point7 => 'Консультация при отклонениях.';

  @override
  String get helpTipsCard8Title => 'Зубы';

  @override
  String get helpTipsCard8Subtitle => 'Прорезывание.';

  @override
  String get helpTipsCard8Point1 => 'Сроки появления.';

  @override
  String get helpTipsCard8Point2 => 'Признаки.';

  @override
  String get helpTipsCard8Point3 => 'Что НЕ зубы.';

  @override
  String get helpTipsCard8Point4 => 'Охлажденные прорезыватели.';

  @override
  String get helpTipsCard8Point5 => 'Без гелей.';

  @override
  String get helpTipsCard8Point6 => 'Чистка с первого зуба.';

  @override
  String get helpTipsCard9Title => 'Купание';

  @override
  String get helpTipsCard9Subtitle => 'Уход.';

  @override
  String get helpTipsCard9Point1 => '2-3 раза в неделю.';

  @override
  String get helpTipsCard9Point2 => 'Уход за пупком.';

  @override
  String get helpTipsCard9Point3 => 'Температура воды.';

  @override
  String get helpTipsCard9Point4 => 'Никогда не оставлять одного.';

  @override
  String get helpTipsCard9Point5 => 'Увлажнение.';

  @override
  String get helpTipsCard9Point6 => 'Акне — норма.';

  @override
  String get helpTipsCard10Title => 'Подгузники';

  @override
  String get helpTipsCard10Subtitle => 'Смена.';

  @override
  String get helpTipsCard10Point1 => 'Частота смены.';

  @override
  String get helpTipsCard10Point2 => 'Ночью по необходимости.';

  @override
  String get helpTipsCard10Point3 => 'Воздушные ванны.';

  @override
  String get helpTipsCard10Point4 => 'Крем с цинком.';

  @override
  String get helpTipsCard10Point5 => 'Сыпь — к врачу.';

  @override
  String get helpTipsCard10Point6 => 'Спереди назад.';

  @override
  String get helpTipsCard11Title => 'Игры';

  @override
  String get helpTipsCard11Subtitle => 'Развитие.';

  @override
  String get helpTipsCard11Point1 => 'Выкладывание на живот.';

  @override
  String get helpTipsCard11Point2 => 'Нормы времени.';

  @override
  String get helpTipsCard11Point3 => 'Если не любит.';

  @override
  String get helpTipsCard11Point4 => 'Общение — лучшая игрушка.';

  @override
  String get helpTipsCard11Point5 => 'Контрастные картинки.';

  @override
  String get helpTipsCard11Point6 => 'Без экранов.';

  @override
  String get helpTipsCard12Title => 'Когда к врачу';

  @override
  String get helpTipsCard12Subtitle => 'Красные флаги.';

  @override
  String get helpTipsCard12Point1 => 'Жар до 3 мес.';

  @override
  String get helpTipsCard12Point2 => 'Проблемы с дыханием.';

  @override
  String get helpTipsCard12Point3 => 'Обезвоживание.';

  @override
  String get helpTipsCard12Point4 => 'Отказ от еды.';

  @override
  String get helpTipsCard12Point5 => 'Вялость.';

  @override
  String get helpTipsCard12Point6 => 'Сыпь.';

  @override
  String get helpTipsCard12Point7 => 'Доверяйте интуиции.';

  @override
  String get helpfulVideosScreenTitle => 'Видео';

  @override
  String get helpfulVideosSubtitle => 'Полезные темы';

  @override
  String get helpfulVideosWatchOnYoutube => 'Смотреть на YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'YouTube не найден.';

  @override
  String get helpfulVideosUnableToConnect => 'Ошибка сети.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'ГВ';

  @override
  String get helpfulVideosGoodLatchTitle => 'Правильный захват';

  @override
  String get helpfulVideosGoodLatchDescription => 'Гид по захвату.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Увеличение молока';

  @override
  String get helpfulVideosIncreaseSupplyDescription => 'Советы по лактации.';

  @override
  String get helpfulVideosPositionsTitle => 'Позы для кормления';

  @override
  String get helpfulVideosPositionsDescription => 'Удобные позы.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Сцеживание и хранение';

  @override
  String get helpfulVideosPumpingStoringDescription => 'Правила хранения.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Массаж';

  @override
  String get helpfulVideosIndianMassageTitle => 'Индийский массаж';

  @override
  String get helpfulVideosIndianMassageDescription => 'Традиционная техника.';

  @override
  String get helpfulVideosColicMassageTitle => 'Массаж от колик';

  @override
  String get helpfulVideosColicMassageDescription => 'Помощь при газах.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'Массаж всего тела';

  @override
  String get helpfulVideosFullBodyMassageDescription => 'Рутина массажа.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Сон';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Ритуал сна';

  @override
  String get helpfulVideosBedtimeRoutineDescription => 'Создание ритуала.';

  @override
  String get helpfulVideosSafeSleepTitle => 'Безопасный сон';

  @override
  String get helpfulVideosSafeSleepDescription => 'Рекомендации.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Окна бодрствования';

  @override
  String get helpfulVideosWakeWindowsDescription => 'Тайминг сна.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle => 'Методы обучения сну';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription => 'Обзор методов.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Успокоение';

  @override
  String get helpfulVideosFiveSTitle => '5 S Харви Карпа';

  @override
  String get helpfulVideosFiveSDescription => 'Метод успокоения.';

  @override
  String get helpfulVideosSwaddleTitle => 'Пеленание';

  @override
  String get helpfulVideosSwaddleDescription => 'Техника пеленания.';

  @override
  String get helpfulVideosColicTitle => 'Колики';

  @override
  String get helpfulVideosColicDescription => 'Что это такое.';

  @override
  String get helpfulVideosBabywearingTitle => 'Слинг';

  @override
  String get helpfulVideosBabywearingDescription => 'Ношение ребенка.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Прикорм';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Начало прикорма';

  @override
  String get helpfulVideosStartingSolidsDescription => 'Первые шаги.';

  @override
  String get helpfulVideosBlwTitle => 'BLW (самоприкорм)';

  @override
  String get helpfulVideosBlwDescription => 'Введение BLW.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Первые продукты';

  @override
  String get helpfulVideosIndianFirstFoodsDescription => 'Традиционные блюда.';

  @override
  String get helpfulVideosAllergensTitle => 'Аллергены';

  @override
  String get helpfulVideosAllergensDescription => 'Безопасное введение.';

  @override
  String get reassuranceMsgOverwhelmed => 'Вы не одни.';

  @override
  String get reassuranceMsgNotPerfect => 'Не нужно быть идеальной.';

  @override
  String get reassuranceMsgAskForHelp => 'Просить о помощи — это сила.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Малыш вас любит.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Это пройдет.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Отдыхайте.';

  @override
  String get reassuranceMsgYouAreEnough => 'Вы справляетесь.';

  @override
  String get reassuranceMsgTrustInstincts => 'Верьте себе.';

  @override
  String get reassuranceMsgOkayToCry => 'Плакать — нормально.';

  @override
  String get reassuranceMsgNotAlone => 'Вы не одни.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent => 'Вы хороший родитель.';

  @override
  String get reassuranceMsgProgressOverPerfection => 'Главное — прогресс.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Фонд Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '24/7 линия поддержки.';

  @override
  String get reassuranceHelplineICallName => 'iCall';

  @override
  String get reassuranceHelplineICallDescription => 'Психологическая помощь.';

  @override
  String get reassuranceHelplineSnehiName => 'Линия доверия Snehi';

  @override
  String get reassuranceHelplineSnehiDescription => 'Эмоциональная поддержка.';

  @override
  String get reassuranceAppBarTitle => 'Вы молодец';

  @override
  String get reassuranceSupportHelplinesTitle => 'Линии поддержки';

  @override
  String get reassuranceMoreRemindersTitle => 'Напоминания';

  @override
  String get reassuranceReminderForYouLabel => 'НАПОМИНАНИЕ';

  @override
  String get reassuranceTapForNextLabel => 'Нажмите для следующего';

  @override
  String get reassuranceBreathingExerciseTitle => 'Дыхание';

  @override
  String get reassuranceBoxBreathingSubtitle => 'Квадратное дыхание.';

  @override
  String get reassuranceReadyLabel => 'Готовы';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Вдох';

  @override
  String get reassuranceBreathPhaseHold => 'Задержка';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Выдох';

  @override
  String get reassuranceBreathPhaseRest => 'Отдых';

  @override
  String get reassuranceBreathChipIn => 'Вдох';

  @override
  String get reassuranceBreathChipHold => 'Задержка';

  @override
  String get reassuranceBreathChipOut => 'Выдох';

  @override
  String get reassuranceStopExerciseButton => 'Стоп';

  @override
  String get reassuranceStartBreathingButton => 'Начать';

  @override
  String get reassuranceCallButton => 'Позвонить';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Циклов: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Не удалось открыть набор номера для $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Трекер воды';

  @override
  String get waterTrackerAppBarSubtitle => 'Пейте воду.';

  @override
  String get waterTrackerTodaysLogTitle => 'Сегодня';

  @override
  String get waterTrackerErrorLoadingData => 'Ошибка';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml мл';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'из $goal мл';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Быстрое добавление';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml мл';
  }

  @override
  String get waterTrackerSaveError => 'Ошибка сохранения.';

  @override
  String get vaccinationAgeBirth => 'Рождение';

  @override
  String get vaccinationAge6Weeks => '6 недель';

  @override
  String get vaccinationAge10Weeks => '10 недель';

  @override
  String get vaccinationAge14Weeks => '14 недель';

  @override
  String get vaccinationAge6Months => '6 месяцев';

  @override
  String get vaccinationAge9Months => '9 месяцев';

  @override
  String get vaccinationAge12Months => '12 месяцев';

  @override
  String get vaccinationAge15Months => '15 месяцев';

  @override
  String get vaccinationAge18Months => '18 месяцев';

  @override
  String get vaccinationAge2Years => '2 года';

  @override
  String get vaccinationAge4To6Years => '4–6 лет';

  @override
  String get vaccinationScheduleTitle => 'График прививок';

  @override
  String get vaccinationTrackImmunizationSubtitle => 'Трекинг прививок.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Укажите данные малыша';

  @override
  String get vaccinationSetupBabyFirstBody => 'Добавьте дату рождения.';

  @override
  String get vaccinationAppBarTitle => 'Вакцинация';

  @override
  String get vaccinationAppBarSubtitle => 'График прививок';

  @override
  String get vaccinationOnTrackTitle => 'Все по графику';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Просрочено $count прививок',
      one: 'Просрочена 1 прививка',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Все в порядке.';

  @override
  String get vaccinationConsultPediatricianBody => 'Консультируйтесь с врачом.';

  @override
  String get vaccinationGivenLabel => 'сделано';

  @override
  String get vaccinationCompletedLabel => 'Завершено';

  @override
  String get vaccinationAgeGroupsTitle => 'Возраст';

  @override
  String get vaccinationTrackByAgeSubtitle => 'По возрасту';

  @override
  String get vaccinationSearchHint => 'Поиск...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'Нет прививок.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Нет для \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Дата';

  @override
  String get vaccinationStatusLabel => 'Статус';

  @override
  String get vaccinationStatusDone => 'ГОТОВО';

  @override
  String get vaccinationStatusOverdue => 'ПРОСРОЧЕНО';

  @override
  String get vaccinationStatusUpcoming => 'ПРЕДСТОИТ';

  @override
  String get vaccinationNotesLabel => 'Заметки';

  @override
  String get vaccinationAddNoteLabel => 'Добавить заметку';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title отменено';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title готово';
  }

  @override
  String get vaccinationUndoButton => 'Отмена';

  @override
  String get vaccinationMarkDoneButton => 'Готово';

  @override
  String get vaccinationStatusCompleted => 'Завершено';

  @override
  String get vaccinationStatusDueNow => 'Сделать сейчас';
}
