// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Wyjść z aplikacji?';

  @override
  String get shellExitAppBody => 'Czy na pewno chcesz wyjść z OneBaby?';

  @override
  String get shellCancelButton => 'Anuluj';

  @override
  String get shellExitButton => 'Wyjdź';

  @override
  String get shellNavHome => 'Start';

  @override
  String get shellNavCry => 'Płacz';

  @override
  String get shellNavSleep => 'Sen';

  @override
  String get shellNavRemind => 'Przypomnienia';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'INTELIGENTNA OPIEKA NAD DZIECKIEM Z AI';

  @override
  String get splashLoading => 'ŁADOWANIE...';

  @override
  String get toolCryAnalyzerTitle => 'Analizator płaczu';

  @override
  String get toolCryAnalyzerDescription =>
      'Zrozum, co oznacza płacz Twojego dziecka dzięki AI.';

  @override
  String get toolSleepPredictionTitle => 'Prognoza snu';

  @override
  String get toolSleepPredictionDescription =>
      'Przewidywanie kolejnej drzemki oparte na AI.';

  @override
  String get toolTrackerTitle => 'Monitor';

  @override
  String get toolTrackerDescription =>
      'Karmienie, sen, pieluchy, wykresy wzrostu i podsumowania.';

  @override
  String get toolVaccinationTitle => 'Kalendarz szczepień';

  @override
  String get toolVaccinationDescription =>
      'Harmonogram szczepień i śledzenie ich realizacji.';

  @override
  String get toolDietChartTitle => 'Dieta dziecka';

  @override
  String get toolDietChartDescription =>
      'Wprowadzanie pokarmów odpowiednich do wieku i plany żywieniowe.';

  @override
  String get toolUsefulTipsTitle => 'Przydatne porady';

  @override
  String get toolUsefulTipsDescription =>
      'Oparte na dowodach wskazówki dla rodziców uporządkowane według wieku.';

  @override
  String get toolMythbustersTitle => 'Pogromcy mitów';

  @override
  String get toolMythbustersDescription =>
      'Obalanie popularnych mitów dotyczących opieki nad dzieckiem.';

  @override
  String get toolHealthRecordsTitle => 'Dokumentacja medyczna';

  @override
  String get toolHealthRecordsDescription =>
      'Elektroniczna dokumentacja zdrowia Twojego dziecka.';

  @override
  String get toolRemindersTitle => 'Przypomnienia';

  @override
  String get toolRemindersDescription =>
      'Planuj i zarządzaj przypomnieniami dla dziecka.';

  @override
  String get toolSoundsTitle => 'Dźwięki';

  @override
  String get toolSoundsDescription =>
      'Uspokajający biały szum i kołysanki dla Twojego dziecka.';

  @override
  String get toolCommunityChatTitle => 'Czat społeczności';

  @override
  String get toolCommunityChatDescription =>
      'Kontaktuj się i dziel doświadczeniami z innymi rodzicami.';

  @override
  String get toolMemoriesTitle => 'Wspomnienia';

  @override
  String get toolMemoriesDescription =>
      'Uchwyć kamienie milowe i cenne chwile.';

  @override
  String get toolMilestonesTitle => 'Kamienie milowe';

  @override
  String get toolMilestonesDescription =>
      'Świętuj każdy mały krok (pierwszy uśmiech, siadanie, raczkowanie…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Dostępne funkcje';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count modułów własnych';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Brak modułów pasujących do \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Wszystkie narzędzia';

  @override
  String get allToolsScreenSubtitle => 'Odkryj skróty i funkcje\ndla rodziców.';

  @override
  String get allToolsSearchHint => 'Szukaj skrótów...';

  @override
  String get allToolsUtilityTag => 'NARZĘDZIA';

  @override
  String get milestonesScreenTitle => 'Kamienie milowe';

  @override
  String get milestonesScreenSubtitle => 'Świętuj każdy mały krok ❤';

  @override
  String get milestoneProgressHeading => 'Postęp kamieni milowych';

  @override
  String get milestonesHeroTitle => 'Śledź wyjątkowe chwile swojego dziecka';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Osiągnięte kamienie milowe';

  @override
  String get milestonesNoNeedToTypeTitle => 'Nie musisz nic wpisywać!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Po prostu dotknij, gdy to się stanie. My zapiszemy datę.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days dni';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months mies. $days dni';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks tygodnie',
      one: '1 tydzień',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months miesięcy',
      one: '1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years lat',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years lat',
      one: '1 rok',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months miesięcy',
      one: '1 miesiąc',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Jeszcze nie';

  @override
  String get milestoneMarkAsDoneButton => 'Oznacz jako wykonane';

  @override
  String get milestoneFirstSmileTitle => 'Pierwszy uśmiech';

  @override
  String get milestoneFirstSmileSubtitle => 'Uśmiecha się po raz pierwszy';

  @override
  String get milestoneFirstLaughTitle => 'Pierwszy śmiech';

  @override
  String get milestoneFirstLaughSubtitle => 'Śmieje się na głos';

  @override
  String get milestoneRollsOverTitle => 'Przewracanie się';

  @override
  String get milestoneRollsOverSubtitle => 'Przewraca się z brzuszka na plecy';

  @override
  String get milestoneFirstSitTitle => 'Pierwsze siadanie';

  @override
  String get milestoneFirstSitSubtitle => 'Siedzi bez podparcia';

  @override
  String get milestoneFirstCrawlTitle => 'Pierwsze raczkowanie';

  @override
  String get milestoneFirstCrawlSubtitle =>
      'Raczkowanie na dłoniach i kolanach';

  @override
  String get milestoneFirstStandTitle => 'Pierwsze stawanie';

  @override
  String get milestoneFirstStandSubtitle => 'Stoi z podparciem';

  @override
  String get milestoneWaveByeTitle => 'Machanie papa';

  @override
  String get milestoneWaveByeSubtitle => 'Machanie na pożegnanie';

  @override
  String get milestoneFirstClapTitle => 'Pierwsze klaskanie';

  @override
  String get milestoneFirstClapSubtitle => 'Klaskanie w dłonie';

  @override
  String get milestoneFirstWordTitle => 'Pierwsze słowo';

  @override
  String get milestoneFirstWordSubtitle => 'Wypowiedzenie pierwszego słowa';

  @override
  String get milestoneFirstStepsTitle => 'Pierwsze kroki';

  @override
  String get milestoneFirstStepsSubtitle => 'Chodzenie bez podparcia';

  @override
  String get trackerAppBarTitle => 'Monitor dziecka';

  @override
  String get trackerAppBarSubtitle => 'Śledź · Opiekuj się · Rozwijaj';

  @override
  String get trackerLogsButton => 'Dziennik';

  @override
  String get trackerUndoButton => 'COFNIJ';

  @override
  String get trackerSectionFeed => 'KARMIENIE';

  @override
  String trackerCountToday(int count) {
    return '$count dzisiaj';
  }

  @override
  String get trackerBreastfeedingHeading => 'Karmienie piersią';

  @override
  String get trackerBottleSolidHeading => 'Butelka i pokarmy stałe';

  @override
  String get updateRequiredTitle => 'Zaktualizuj One Baby';

  @override
  String get updateRequiredBody =>
      'Ta wersja jest nieaktualna. Zaktualizuj, aby dalej korzystać z One Baby — to zajmie chwilę.';

  @override
  String get updateRequiredButton => 'Zaktualizuj teraz';

  @override
  String get updateRequiredStoreError =>
      'Nie udało się otworzyć sklepu. Wyszukaj One Baby w Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Pierś\nlewa';

  @override
  String get trackerBreastfeedingRight => 'Pierś\nprawa';

  @override
  String get trackerTapToStop => 'Dotknij, aby zatrzymać';

  @override
  String get trackerTapToStart => 'Dotknij, aby rozpocząć';

  @override
  String get trackerTapToLog => 'Dotknij, aby zapisać';

  @override
  String get trackerLabelBottle => 'Butelka';

  @override
  String get trackerLabelSolidFood => 'Pokarmy stałe';

  @override
  String get trackerLabelSolid => 'Stałe';

  @override
  String get trackerLabelDiaper => 'Pielucha';

  @override
  String get trackerLabelSleep => 'Sen';

  @override
  String get trackerLabelPump => 'Laktator';

  @override
  String get trackerLabelTemperature => 'Temperatura';

  @override
  String get trackerPumpUppercase => 'LAKTATOR';

  @override
  String get trackerPumpingInProgress => 'ODCIĄGANIE…';

  @override
  String get trackerDiaperUppercase => 'PIELUCHA';

  @override
  String get trackerSleepUppercase => 'SEN';

  @override
  String get trackerAwake => 'Czuwanie';

  @override
  String get trackerSleepingEllipsis => 'Śpi...';

  @override
  String get trackerBabyIsSleepingNow => 'Dziecko teraz śpi';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Dziecko obecnie czuwa';

  @override
  String get trackerStartSleepButton => 'Rozpocznij sen';

  @override
  String get trackerStopSleepButton => 'Zakończ sen';

  @override
  String get trackerGrowthUppercase => 'WZROST';

  @override
  String get trackerGrowthMetricWeight => 'Waga';

  @override
  String get trackerGrowthMetricHeight => 'Wzrost';

  @override
  String get trackerGrowthMetricHead => 'Głowa';

  @override
  String get trackerHeadCircumference => 'Obwód głowy';

  @override
  String get trackerLatestEntry => 'Ostatni wpis';

  @override
  String get trackerTemperatureUppercase => 'TEMPERATURA';

  @override
  String get trackerTempStatusLow => 'Niska';

  @override
  String get trackerTempStatusHigh => 'Wysoka';

  @override
  String get trackerTempStatusNormal => 'Normalna';

  @override
  String get trackerDiaperWet => 'Mokra';

  @override
  String get trackerDiaperDirty => 'Brudna';

  @override
  String get trackerDiaperMixed => 'Mieszana';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return 'Zapisano: $label';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Zbyt krótki czas — sen odrzucony';

  @override
  String get trackerLogSyncFailedError =>
      'Zapisano tylko na tym urządzeniu — sprawdź połączenie i spróbuj zsynchronizować ponownie.';

  @override
  String get trackerSleepStarted => 'Sen rozpoczęty';

  @override
  String get trackerPumpStarted => 'Odciąganie rozpoczęte';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Karmienie z piersi $side rozpoczęte';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Pierś $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sesja odciągania';

  @override
  String get trackerSleepStreamLabel => 'Sesja snu';

  @override
  String get trackerStopButton => 'STOP';

  @override
  String get trackerLogAFeedTitle => 'Zapisz karmienie';

  @override
  String get trackerPickLoggingCategory => 'Wybierz kategorię';

  @override
  String get trackerStartLeft => 'Start lewa';

  @override
  String get trackerStartRight => 'Start prawa';

  @override
  String get trackerEnterVolume => 'Wpisz ilość';

  @override
  String get trackerFoodName => 'Nazwa pokarmu';

  @override
  String get trackerBottleFeedTitle => 'Karmienie butelką';

  @override
  String get trackerHowMuchDidBabyDrink => 'Ile wypiło dziecko?';

  @override
  String get trackerCancelButton => 'Anuluj';

  @override
  String get trackerManualFeedTitle => 'Dodaj karmienie';

  @override
  String get trackerManualFeedSubtitle =>
      'Zapisz karmienie, które już się odbyło';

  @override
  String get trackerStartOrManualSubtitle => 'Jak chcesz to zapisać?';

  @override
  String get trackerStartTimerLabel => 'Uruchom stoper';

  @override
  String get trackerStartTimerHint => 'Śledź na żywo od teraz';

  @override
  String get trackerEnterManuallyLabel => 'Wprowadź ręcznie';

  @override
  String get trackerEnterManuallyHint => 'Już się wydarzyło — wybierz godzinę';

  @override
  String get trackerManualPumpTitle => 'Dodaj odciąganie';

  @override
  String get trackerManualPumpSubtitle =>
      'Zapisz sesję odciągania, która już się odbyła';

  @override
  String get trackerManualSleepTitle => 'Dodaj sen';

  @override
  String get trackerManualSleepSubtitle =>
      'Zapisz drzemkę, która już się odbyła';

  @override
  String trackerManualStartedAt(String time) {
    return 'Rozpoczęto $time';
  }

  @override
  String get trackerManualToday => 'Dzisiaj';

  @override
  String get trackerManualMinutesSuffix => 'min';

  @override
  String get trackerManualLogButton => 'Zapisz';

  @override
  String get trackerManualDurationError => 'Podaj czas od 1 do 1440 minut';

  @override
  String get trackerSaveDataButton => 'Zapisz dane';

  @override
  String get trackerEnterVolumeRangeError => 'Wpisz ilość od 1 do 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Pokarmy stałe';

  @override
  String get trackerWhatDidBabyEat => 'Co zjadło dziecko?';

  @override
  String get trackerSolidFoodHint => 'np. rozgnieciony banan, kaszka';

  @override
  String get trackerSaveLogButton => 'Zapisz';

  @override
  String get trackerDiaperChangeTitle => 'Zmiana pieluchy';

  @override
  String get trackerWhatKindWasIt => 'Jaki był rodzaj?';

  @override
  String get trackerPumpingSessionCompleteTitle =>
      'Sesja odciągania zakończona';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Ile odciągnięto? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Pomiń ilość';

  @override
  String get trackerConfirmSaveButton => 'Potwierdź zapis';

  @override
  String get trackerLogGrowthTitle => 'Zapisz wzrost';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'Który pomiar dodajesz?';

  @override
  String get trackerSaveButton => 'Zapisz';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Wpisz $metric między $lo a $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Zapisz temperaturę';

  @override
  String get trackerWhatsBabysTemperature => 'Jaka jest temperatura dziecka?';

  @override
  String get trackerLogTemperatureButton => 'Zapisz temperaturę';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Wpisz temperaturę między $lo a $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Analizator płaczu';

  @override
  String get homeSlideCryAnalyzerSubtitle => 'Zrozum płacz dziecka dzięki AI';

  @override
  String get homeSlideCryAnalyzerButton => 'Analizuj teraz';

  @override
  String get homeSlideHealthRecordTitle => 'Dokumentacja medyczna';

  @override
  String get homeSlideTrackerTitle => 'Monitor dziecka';

  @override
  String get homeQuickToolDietChart => 'Dieta';

  @override
  String get homeQuickToolSounds => 'Dźwięki';

  @override
  String get homeQuickToolVaccination => 'Szczepienia';

  @override
  String get homeQuickToolCommunity => 'Społeczność';

  @override
  String get homeQuickToolMilestones => 'Kamienie milowe';

  @override
  String get homeQuickToolMemories => 'Wspomnienia';

  @override
  String get homeGreetingHello => 'Witaj,';

  @override
  String get homeDefaultBabyName => 'Twoje dziecko';

  @override
  String get homeWelcomeGreeting => 'Witaj 👋';

  @override
  String get homeSleepPredictionTitle => 'Prognoza snu';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Precyzyjnie przewiduj kolejne okno snu dziecka.';

  @override
  String get homeViewSleepPredictionButton => 'Zobacz prognozę';

  @override
  String get homeSmartToolsSectionTitle => 'INTELIGENTNE NARZĘDZIA';

  @override
  String get homeSectionViewAll => 'Zobacz wszystko';

  @override
  String get homeTodaysRhythmTitle => 'Dzisiejszy rytm';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'SZYBKI ZAPIS';

  @override
  String get homeQuickLogFeedTitle => 'Karmienie';

  @override
  String get homeQuickLogSleepTitle => 'Sen';

  @override
  String get homeQuickLogPumpTitle => 'Laktator';

  @override
  String get homeQuickLogDiaperTitle => 'Pielucha';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      one: '1 raz',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drzemek',
      one: '1 drzemka',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Porada dnia';

  @override
  String get homeOpenFullTrackerButton => 'Otwórz pełny monitor →';

  @override
  String get homeLogAFeedSheetTitle => 'Zapisz karmienie';

  @override
  String get homeFeedOptionBreastLeft => 'Pierś — lewa';

  @override
  String get homeFeedLabelBreastLeft => 'Pierś lewa';

  @override
  String get homeFeedOptionBreastRight => 'Pierś — prawa';

  @override
  String get homeFeedLabelBreastRight => 'Pierś prawa';

  @override
  String get homeFeedOptionBottle => 'Butelka — wpisz ml';

  @override
  String get homeBottleFeedSheetTitle => 'Karmienie butelką';

  @override
  String get homeFeedLabelBottle => 'Butelka';

  @override
  String get homeFeedOptionSolid => 'Pokarm stały — wpisz nazwę';

  @override
  String get homeSolidFoodSheetTitle => 'Pokarm stały';

  @override
  String get homeSolidFoodHint => 'np. rozgnieciony banan';

  @override
  String get homeFeedLabelSolid => 'Stałe';

  @override
  String get homeLogPumpingSheetTitle => 'Zapisz odciąganie';

  @override
  String get homePumpLabel => 'Laktator';

  @override
  String get homeLogDiaperSheetTitle => 'Zapisz zmianę pieluchy';

  @override
  String get homeDiaperKindWet => 'Mokra';

  @override
  String get homeDiaperKindDirty => 'Brudna';

  @override
  String get homeDiaperKindMixed => 'Mieszana';

  @override
  String get homeDiaperLabel => 'Pielucha';

  @override
  String get homeAmountVolumeError => 'Wpisz ilość od 1 do 500 ml';

  @override
  String get homeGenericSaveButton => 'Zapisz';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return 'Zapisano: $label · $note';
  }

  @override
  String homeEntryLogged(String label) {
    return 'Zapisano: $label';
  }

  @override
  String get homeTipDailyRoutine =>
      'Stosuj rutynę przed snem, aby dziecko szybciej zasypiało.';

  @override
  String get homeTipTummyTime =>
      'Czas na brzuszku podczas czuwania wzmacnia mięśnie szyi i ramion.';

  @override
  String get homeTipHungerCues =>
      'Reaguj na wczesne sygnały głodu — ssanie rączek poprzedza płacz.';

  @override
  String get homeTipDimRoom =>
      'Spokojny, przyciemniony pokój w nocy pomaga dziecku odróżnić dzień od nocy.';

  @override
  String get homeTipTalkSing =>
      'Często mów i śpiewaj do dziecka — buduje to język od pierwszego dnia.';

  @override
  String get homeTipBurping =>
      'Odbijaj dziecko w połowie i po każdym karmieniu, aby zmniejszyć gazy.';

  @override
  String get homeTipWakeWindows =>
      'Obserwuj okna aktywności: przemęczonemu dziecku trudniej zasnąć.';

  @override
  String get homeTipSkinToSkin =>
      'Kontakt skóra do skóry uspokaja dziecko i pomaga regulować temperaturę.';

  @override
  String get homeTipSterilise =>
      'Sterylizuj butelki i myj ręce przed przygotowaniem każdego karmienia.';

  @override
  String get homeTipWetDiapers =>
      'Monitoruj mokre pieluchy — 6 lub więcej dziennie zazwyczaj oznacza, że dziecko dobrze je.';

  @override
  String get homeTipCereal =>
      'Nigdy nie dodawaj kaszki do butelki, chyba że zaleci to pediatra.';

  @override
  String get homeTipReadDaily =>
      'Czytaj dziecku codziennie — nawet noworodki kochają rytm Twojego głosu.';

  @override
  String get homeTipOneFoodAtATime =>
      'Wprowadzaj jeden nowy pokarm na raz i odczekaj 3 dni przed kolejnym.';

  @override
  String get homeTipBareCrib =>
      'Łóżeczko powinno być puste: bez poduszek, kocyków i zabawek dla bezpieczeństwa.';

  @override
  String get bottomNavHome => 'Start';

  @override
  String get bottomNavCry => 'Płacz';

  @override
  String get bottomNavQuickLog => 'Szybki zapis';

  @override
  String get bottomNavReminders => 'Przypomnienia';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber =>
      'Wpisz poprawny 10-cyfrowy numer telefonu';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Kod wysłany na +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Wpisz kod';

  @override
  String get phoneOtpLoginTitle => 'Logowanie telefonem';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Wysłaliśmy 6-cyfrowy kod na +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle => 'Wyślemy Ci 6-cyfrowy kod weryfikacyjny.';

  @override
  String get phoneOtpMobileNumberHint => 'Numer telefonu';

  @override
  String get phoneOtpSendCodeButton => 'Wyślij kod';

  @override
  String get phoneOtpVerifyContinueButton => 'Weryfikuj i kontynuuj';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Wyślij ponownie za ${seconds}s';
  }

  @override
  String get phoneOtpResendCodeButton => 'Wyślij ponownie';

  @override
  String get phoneOtpChangeNumberButton => 'Zmień numer';

  @override
  String get authEnterEmailFirst =>
      'Wpisz adres e-mail, a następnie dotknij \"Zapomniałem hasła\".';

  @override
  String get authResetLinkSentIfExists =>
      'Jeśli konto istnieje, wysłaliśmy link do resetowania hasła.';

  @override
  String get authResetEmailFailed =>
      'Nie udało się wysłać e-maila. Spróbuj ponownie.';

  @override
  String get authYourNameLabel => 'Twoje imię';

  @override
  String get authYourNameHint => 'np. Anna Kowalska';

  @override
  String get authNameRequiredError => 'Imię jest wymagane';

  @override
  String get authEmailAddressLabel => 'Adres e-mail';

  @override
  String get authEmailAddressHint => 'ty@example.com';

  @override
  String get authEmailRequiredError => 'E-mail jest wymagany';

  @override
  String get authEmailInvalidError => 'Wpisz poprawny e-mail';

  @override
  String get authPasswordLabel => 'Hasło';

  @override
  String get authPasswordHint => 'Min. 6 znaków';

  @override
  String get authPasswordRequiredError => 'Hasło jest wymagane';

  @override
  String get authPasswordTooShortError =>
      'Hasło musi mieć co najmniej 8 znaków';

  @override
  String get authPasswordComplexityError =>
      'Hasło musi zawierać literę i cyfrę';

  @override
  String get authForgotPasswordLink => 'Zapomniałeś hasła?';

  @override
  String get authSignInButton => 'Zaloguj się';

  @override
  String get authSignUpButton => 'Zarejestruj się';

  @override
  String get authOrContinueWith => 'lub kontynuuj przez';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Nie masz konta? ';

  @override
  String get authHaveAccountPrompt => 'Masz już konto? ';

  @override
  String get authContinueAsDemo => 'Kontynuuj jako demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Logowanie Google niedostępne — brak konfiguracji.';

  @override
  String get authGoogleSignInFailed =>
      'Logowanie Google nie powiodło się. Spróbuj ponownie.';

  @override
  String get authAppleSignInFailed =>
      'Logowanie Apple nie powiodło się. Spróbuj ponownie.';

  @override
  String get babyDetailsPhotoPickerError => 'Nie można otworzyć wyboru zdjęć';

  @override
  String get babyDetailsSelectDobError => 'Wybierz datę urodzenia dziecka';

  @override
  String get babyDetailsSelectGenderError => 'Wybierz płeć dziecka';

  @override
  String get babyDetailsDefaultBabyName => 'Twoje dziecko';

  @override
  String get babyDetailsSaveError => 'Nie można zapisać. Spróbuj ponownie.';

  @override
  String get babyDetailsAppBarTitle => 'Opowiedz nam o swoim dziecku';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Spersonalizujmy podróż Twojego malucha';

  @override
  String get babyDetailsNameLabel => 'Imię dziecka (opcjonalnie)';

  @override
  String get babyDetailsNameHint => 'Zosia';

  @override
  String get babyDetailsBirthDateLabel => 'Data urodzenia';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Wybierz datę';

  @override
  String get babyDetailsGenderLabel => 'Płeć';

  @override
  String get babyDetailsGenderBoy => 'Chłopiec';

  @override
  String get babyDetailsGenderGirl => 'Dziewczynka';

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
  String get babyDetailsDimensionsLabel => 'Wymiary';

  @override
  String get babyDetailsOptionalTag => '(opcjonalnie)';

  @override
  String get babyDetailsHeightLabel => 'Wzrost';

  @override
  String get babyDetailsWeightLabel => 'Waga';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Obwód głowy';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Zapisz szczegóły';

  @override
  String get babyDetailsSkipButton => 'Pomiń na razie';

  @override
  String get languageChooseYourLanguageTitle => 'Wybierz język';

  @override
  String get languageChangeAnytimeInSettings =>
      'Możesz to zmienić w dowolnym momencie w Ustawieniach.';

  @override
  String get languageSearchHint => 'Szukaj języków';

  @override
  String get languageNoLanguagesFound => 'Nie znaleziono języków';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Spróbuj użyć innych słów kluczowych';

  @override
  String get languageRecommendedSectionTitle => 'ZALECANE';

  @override
  String get languageIndianLanguagesSectionTitle => 'JĘZYKI INDYJSKIE';

  @override
  String languageCountLanguages(int count) {
    return '$count języków';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'JĘZYKI KRAJOWE';

  @override
  String languageCountCountries(int count) {
    return '$count krajów';
  }

  @override
  String get languageShowLess => 'Pokaż mniej';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count więcej języków';
  }

  @override
  String get languageIndianLanguagesLabel => 'Języki indyjskie';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count więcej krajów';
  }

  @override
  String get languageCountryLanguagesLabel => 'Języki krajowe';

  @override
  String get languageContinueButton => 'Kontynuuj';

  @override
  String get languageMoreIndianLanguagesDialogTitle =>
      'Więcej języków indyjskich';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Dodatkowe języki indyjskie będą dostępne wkrótce!';

  @override
  String get languageMoreCountriesDialogTitle => 'Więcej krajów';

  @override
  String get languageMoreCountriesDialogBody =>
      'Dodatkowe kraje będą dostępne wkrótce!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Panel';

  @override
  String get adminTabUsers => 'Użytkownicy';

  @override
  String get adminTabMessages => 'Wiadomości';

  @override
  String get adminTabPrompts => 'Prompty';

  @override
  String get adminTabSamples => 'Próbki';

  @override
  String get adminTabTools => 'Narzędzia';

  @override
  String get adminPanelTitle => 'Panel administratora';

  @override
  String get adminNoAccessTitle => 'Brak dostępu';

  @override
  String get adminAccessRequiredBody => 'Wymagany dostęp administratora';

  @override
  String get adminStatTotalUsers => 'Wszyscy użytkownicy';

  @override
  String get adminStatActiveUsers => 'Aktywni użytkownicy';

  @override
  String get adminStatMessages => 'Wiadomości';

  @override
  String get adminStatCryAnalyses => 'Analizy płaczu';

  @override
  String get adminStatPrompts => 'Prompty';

  @override
  String get adminStatCrySamples => 'Próbki płaczu';

  @override
  String get adminDashboardHeading => 'Panel administratora';

  @override
  String get adminPlatformOverviewSubtitle => 'Przegląd platformy One Baby';

  @override
  String get adminPlatformStatsHeading => 'Statystyki platformy';

  @override
  String get adminSearchUsersHint => 'Szukaj użytkowników…';

  @override
  String get adminFilterAll => 'Wszyscy';

  @override
  String get adminFilterAdmins => 'Administratorzy';

  @override
  String get adminFilterUsers => 'Użytkownicy';

  @override
  String get adminFilterBanned => 'Zablokowani';

  @override
  String get adminNoUsersFound => 'Nie znaleziono użytkowników';

  @override
  String adminErrorWithMessage(String message) {
    return 'Błąd: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Usuń użytkownika';

  @override
  String adminDeleteUserBody(String name) {
    return 'Usunąć $name? Tego nie można cofnąć.';
  }

  @override
  String get adminCancelButton => 'Anuluj';

  @override
  String get adminDeleteButton => 'Usuń';

  @override
  String get adminUnknownLabel => 'Nieznany';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Zablokowany';

  @override
  String get adminMakeAdminAction => 'Nadaj uprawnienia administratora';

  @override
  String get adminRemoveAdminAction => 'Odbierz uprawnienia administratora';

  @override
  String get adminUnbanUserAction => 'Odblokuj użytkownika';

  @override
  String get adminBanUserAction => 'Zablokuj użytkownika';

  @override
  String adminSelectedCount(int count) {
    return '$count zaznaczonych';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count wiadomości';
  }

  @override
  String get adminSelectAction => 'Wybierz';

  @override
  String get adminNoMessages => 'Brak wiadomości';

  @override
  String get adminDeleteMessageTitle => 'Usuń wiadomość';

  @override
  String get adminDeleteMessageBody =>
      'Usunąć tę wiadomość? Tego nie można cofnąć.';

  @override
  String get adminDeleteMessagesTitle => 'Usuń wiadomości';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Usunąć $count wiadomości?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Użytkownik';

  @override
  String adminPromptsCount(int count) {
    return '$count promptów';
  }

  @override
  String get adminNewButton => 'Nowy';

  @override
  String get adminNoPrompts => 'Brak promptów';

  @override
  String get adminEditPromptTitle => 'Edytuj prompt';

  @override
  String get adminNewPromptTitle => 'Nowy prompt';

  @override
  String get adminNameFieldLabel => 'Nazwa';

  @override
  String get adminContentFieldLabel => 'Treść';

  @override
  String get adminSaveButton => 'Zapisz';

  @override
  String get adminDeletePromptTitle => 'Usuń prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Usunąć \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'ten prompt';

  @override
  String get adminUntitledLabel => 'Bez tytułu';

  @override
  String get adminBadgeActive => 'Aktywny';

  @override
  String adminSamplesCount(int count) {
    return '$count próbek';
  }

  @override
  String get adminNoCrySamples => 'Brak próbek płaczu';

  @override
  String get adminEditSampleTitle => 'Edytuj próbkę';

  @override
  String get adminNewCrySampleTitle => 'Nowa próbka płaczu';

  @override
  String get adminLabelFieldHint => 'Etykieta (np. Głód)';

  @override
  String get adminAudioUrlFieldLabel => 'URL audio';

  @override
  String get adminNotesFieldLabel => 'Notatki';

  @override
  String get adminDeleteSampleTitle => 'Usuń próbkę';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Usunąć \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'tę próbkę';

  @override
  String get adminToggleToolVisibilityBody =>
      'Przełącz widoczność narzędzia dla wszystkich użytkowników';

  @override
  String get adminHiddenToolsSaved => 'Zapisano ukryte narzędzia';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Nie udało się zapisać ukrytych narzędzi: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Analizator płaczu';

  @override
  String get adminDefaultToolSleepTracker => 'Monitor snu';

  @override
  String get adminDefaultToolDailyTracker => 'Dzienny monitor';

  @override
  String get adminDefaultToolVaccination => 'Szczepienia';

  @override
  String get adminDefaultToolReminders => 'Przypomnienia';

  @override
  String get adminDefaultToolMemories => 'Wspomnienia';

  @override
  String get adminDefaultToolCommunity => 'Społeczność';

  @override
  String get adminDefaultToolSoothingSounds => 'Uspokajające dźwięki';

  @override
  String get adminDefaultToolTipsAdvice => 'Porady i wskazówki';

  @override
  String get adminDefaultToolWaterTracker => 'Monitor nawodnienia';

  @override
  String get notificationsScreenTitle => 'Powiadomienia';

  @override
  String get notificationsTimeJustNow => 'Przed chwilą';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes min temu';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours godz. temu';
  }

  @override
  String get notificationsTimeYesterday => 'Wczoraj';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks tyg. temu';
  }

  @override
  String get notificationsEmptyTitle => 'Brak powiadomień';

  @override
  String get notificationsEmptyBody =>
      'Jesteś na bieżąco! Będziemy Cię informować o przypomnieniach, kamieniach milowych i poradach.';

  @override
  String get notificationsSetReminderButton => 'Ustaw przypomnienie';

  @override
  String get notificationsErrorTitle => 'Nie udało się załadować powiadomień';

  @override
  String get notificationsErrorBody => 'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get notificationsTryAgainButton => 'Spróbuj ponownie';

  @override
  String get communityScreenTitle => 'Społeczność';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 miesiące';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 miesięcy';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 miesięcy';

  @override
  String get communityCategorySleep => 'Sen';

  @override
  String get communityLoadError => 'Nie udało się załadować społeczności';

  @override
  String get communityComposerHint => 'Napisz coś...';

  @override
  String get communityPostFailed =>
      'Nie udało się opublikować — spróbuj ponownie';

  @override
  String get communityHideReplies => 'Ukryj odpowiedzi';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobacz $count odpowiedzi',
      one: 'Zobacz 1 odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Rodzic';

  @override
  String get communityMenuDelete => 'Usuń post';

  @override
  String get communityMenuReport => 'Zgłoś post';

  @override
  String get communityMenuBlock => 'Zablokuj tego użytkownika';

  @override
  String get communityDeleteConfirmTitle => 'Usunąć ten post?';

  @override
  String get communityReportedToast =>
      'Dziękujemy za zgłoszenie. Sprawdzimy ten post.';

  @override
  String get communityBlockedToast =>
      'Nie będziesz już widzieć postów tego użytkownika.';

  @override
  String get communityRulesTitle => 'Zasady społeczności';

  @override
  String get communityRulesBody =>
      'To życzliwe i wspierające miejsce dla rodziców. Publikując, zgadzasz się nie udostępniać obraźliwych, nienawistnych, seksualnych ani nękających treści ani spamu. Posty łamiące te zasady są usuwane, a każdego, kto je łamie, możesz zgłosić lub zablokować.';

  @override
  String get communityRulesAgree => 'Zgadzam się';

  @override
  String get communityPostRejected =>
      'Twój post zawiera słowa, które są tu niedozwolone. Popraw go i spróbuj ponownie.';

  @override
  String get communityRetryButton => 'Spróbuj ponownie';

  @override
  String get communityEmptyState =>
      'Nie ma jeszcze postów. Przywitaj się jako pierwszy!';

  @override
  String get searchScreenHint => 'Szukaj narzędzi, porad, ekranów…';

  @override
  String get searchEmptyStateTitle => 'Czego szukasz?';

  @override
  String get searchEmptyStateSubtitle =>
      'Szukaj narzędzi, ekranów i porad w jednym miejscu.';

  @override
  String get searchSuggestionSleep => 'Sen';

  @override
  String get searchSuggestionFeed => 'Karmienie';

  @override
  String get searchSuggestionCry => 'Płacz';

  @override
  String get searchSuggestionVaccine => 'Szczepienia';

  @override
  String get searchSuggestionSounds => 'Dźwięki';

  @override
  String get searchSuggestionTips => 'Porady';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Brak wyników dla \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Spróbuj innych słów kluczowych lub przejrzyj wszystkie narzędzia.';

  @override
  String get searchBrowseAllToolsButton => 'Przeglądaj wszystkie narzędzia';

  @override
  String get searchItemCryAnalyzerTitle => 'Analizator płaczu';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Zrozum, co oznacza płacz dziecka';

  @override
  String get searchItemSleepTrackerTitle => 'Monitor snu';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Zapisuj i monitoruj każdą sesję snu';

  @override
  String get searchItemSleepAnalysisTitle => 'Analiza snu';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Wykresy i wnioski z danych o śnie';

  @override
  String get searchItemSleepPredictionTitle => 'Prognoza snu';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Przewidywanie kolejnego okna snu oparte na AI';

  @override
  String get searchItemFeedTrackerTitle => 'Monitor karmienia';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Śledź karmienie butelką, stałe pokarmy i wodę';

  @override
  String get searchItemBreastfeedingTitle => 'Karmienie piersią';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Mierz i zapisuj sesje karmienia piersią';

  @override
  String get searchItemWaterTrackerTitle => 'Monitor nawodnienia';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Monitoruj dzienne spożycie wody';

  @override
  String get searchItemVaccinationTitle => 'Szczepienia';

  @override
  String get searchItemVaccinationSubtitle =>
      'Harmonogram i śledzenie szczepień';

  @override
  String get searchItemDietChartTitle => 'Dieta dziecka';

  @override
  String get searchItemDietChartSubtitle =>
      'Wprowadzanie pokarmów odpowiednich do wieku';

  @override
  String get searchItemMemoriesTitle => 'Wspomnienia';

  @override
  String get searchItemMemoriesSubtitle =>
      'Uchwyć kamienie milowe i cenne chwile';

  @override
  String get searchItemSoundsTitle => 'Dźwięki';

  @override
  String get searchItemSoundsSubtitle => 'Biały szum i kołysanki dla dziecka';

  @override
  String get searchItemTipsHelpTitle => 'Porady i pomoc';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Porady dla rodziców oparte na dowodach';

  @override
  String get searchItemMythBustersTitle => 'Pogromcy mitów';

  @override
  String get searchItemMythBustersSubtitle =>
      'Obalanie mitów o opiece nad dzieckiem';

  @override
  String get searchItemHelpfulVideosTitle => 'Pomocne filmy';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Wyselekcjonowane filmy o karmieniu, śnie i innych';

  @override
  String get searchItemReassuranceTitle => 'Wsparcie';

  @override
  String get searchItemReassuranceSubtitle =>
      'Delikatne przypomnienia dla nowych rodziców';

  @override
  String get searchItemCommunityTitle => 'Społeczność';

  @override
  String get searchItemCommunitySubtitle => 'Kontaktuj się z innymi rodzicami';

  @override
  String get searchItemRemindersTitle => 'Przypomnienia';

  @override
  String get searchItemRemindersSubtitle =>
      'Ustaw alerty dla karmienia i leków';

  @override
  String get searchItemHealthRecordsTitle => 'Dokumentacja medyczna';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Szyfrowana dokumentacja zdrowia dziecka';

  @override
  String get searchItemMilestonesTitle => 'Kamienie milowe';

  @override
  String get searchItemMilestonesSubtitle => 'Świętuj każdy mały krok';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Wyświetl i zaktualizuj ustawienia konta';

  @override
  String get searchItemNotificationsTitle => 'Powiadomienia';

  @override
  String get searchItemNotificationsSubtitle => 'Zobacz ostatnie powiadomienia';

  @override
  String get ehrCategoryAll => 'Wszystkie';

  @override
  String get ehrCategoryDoctorVisit => 'Wizyta lekarska';

  @override
  String get ehrCategoryPrescription => 'Recepta';

  @override
  String get ehrCategoryAllergy => 'Alergia';

  @override
  String get ehrCategoryLabResults => 'Wyniki badań';

  @override
  String get ehrScreenTitle => 'Dokumentacja medyczna';

  @override
  String get ehrScreenSubtitle =>
      'Zarządzaj i bezpiecznie uzyskuj dostęp do informacji zdrowotnych';

  @override
  String get ehrAddButton => 'Dodaj';

  @override
  String get ehrDataProtectedBanner => 'Twoje dane są chronione i szyfrowane';

  @override
  String get ehrPrivacyFooterTitle =>
      'Twoja prywatność jest naszym priorytetem';

  @override
  String get ehrPrivacyFooterBody =>
      'Używamy standardowego szyfrowania, aby Twoje informacje zdrowotne były prywatne i bezpieczne.';

  @override
  String get ehrDeleteRecordTitle => 'Usunąć rekord?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Usunąć \"$title\"? Tego nie można cofnąć.';
  }

  @override
  String get ehrDeleteButton => 'Usuń';

  @override
  String get ehrAttachmentFallback => 'Załącznik';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Brak pasujących rekordów';

  @override
  String get ehrNoRecordsYetTitle => 'Brak dokumentacji medycznej';

  @override
  String get ehrTryDifferentFilterBody =>
      'Spróbuj wybrać inny filtr kategorii.';

  @override
  String get ehrEmptyStateBody =>
      'Dodaj wizyty lekarskie, recepty, alergie i wyniki badań, aby mieć je pod ręką podczas wizyty.';

  @override
  String get ehrAddFirstRecordButton => 'Dodaj pierwszy rekord';

  @override
  String get ehrGalleryPermissionError =>
      'Nie można otworzyć galerii — sprawdź uprawnienia';

  @override
  String get ehrFileTooLargeError => 'Plik zbyt duży — maks. 5 MB';

  @override
  String get ehrPickDocumentError => 'Nie można wybrać dokumentu';

  @override
  String get ehrTitleRequiredError => 'Dodaj tytuł';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Dołącz dokument lub zdjęcie dla $category';
  }

  @override
  String get ehrNewRecordTitle => 'Nowy rekord medyczny';

  @override
  String get ehrEditRecordTitle => 'Edytuj rekord';

  @override
  String get ehrTitleFieldLabel => 'Tytuł';

  @override
  String get ehrTitleFieldHint => 'np. Kontrola pediatryczna';

  @override
  String get ehrCategoryFieldLabel => 'Kategoria';

  @override
  String get ehrDateFieldLabel => 'Data';

  @override
  String get ehrDetailsFieldLabel => 'Szczegóły';

  @override
  String get ehrDetailsFieldHint => 'Notatki, dawkowanie, lekarz itp.';

  @override
  String get ehrAttachmentRequiredLabel => 'Załącznik (wymagany)';

  @override
  String get ehrAttachmentOptionalLabel => 'Załącznik (opcjonalny)';

  @override
  String get ehrAttachedFileFallback => 'Załączony plik';

  @override
  String get ehrPhotoButton => 'Zdjęcie';

  @override
  String get ehrDocumentButton => 'Dokument';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Nagraj płacz i uzyskaj analizę AI w kilka sekund.';

  @override
  String get cryAnalyzerConsentTitle => 'Analiza płaczu AI';

  @override
  String get cryAnalyzerConsentBody =>
      'Nagrywamy krótki klip audio i wysyłamy go na nasz bezpieczny serwer, który używa OpenAI do analizy płaczu.\n\n• Audio jest przetwarzane w pamięci i nigdy nie jest zapisywane\n• W historii zapisywany jest tylko wynik (np. \"Głodny\")\n• Możesz usunąć wpisy z historii w dowolnym momencie';

  @override
  String get cryAnalyzerConsentCancelButton => 'Anuluj';

  @override
  String get cryAnalyzerConsentContinueButton => 'Kontynuuj';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Karmienie zapisane ✓';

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
      'Zaproponuj karmienie — piersią lub butelką, tak jak zwykle.';

  @override
  String get cryStepsHungry2 =>
      'Obserwuj oznaki głodu, np. szukanie piersi buzią czy ssanie rączek.';

  @override
  String get cryStepsHungry3 =>
      'Pozwól dziecku odbić się w trakcie i po karmieniu.';

  @override
  String get cryStepsSleepy1 =>
      'Przyciemnij światło i zadbaj o ciszę i spokój w pokoju.';

  @override
  String get cryStepsSleepy2 => 'Przytul dziecko i delikatnie je kołysz.';

  @override
  String get cryStepsSleepy3 =>
      'Połóż dziecko na plecach, gdy jest senne, ale jeszcze nie śpi.';

  @override
  String get cryStepsPain1 =>
      'Sprawdź pieluszkę i zmień ją, jeśli jest mokra lub brudna.';

  @override
  String get cryStepsPain2 =>
      'Trzymaj dziecko pionowo, by mu się odbiło, albo delikatnie masuj brzuszek.';

  @override
  String get cryStepsPain3 =>
      'Upewnij się, że dziecku nie jest za ciepło ani za zimno, a ubranko nie uciska.';

  @override
  String get cryStepsAttention1 => 'Weź dziecko na ręce i przytul je.';

  @override
  String get cryStepsAttention2 =>
      'Mów lub śpiewaj cicho i patrz mu czule w oczy.';

  @override
  String get cryStepsAttention3 =>
      'Jeśli jest tłoczno lub głośno, przejdź do spokojniejszego pokoju.';

  @override
  String get cryStepsUncertain1 => 'Przytul dziecko i delikatnie je uspokój.';

  @override
  String get cryStepsUncertain2 =>
      'Sprawdź podstawy: pieluszkę, ostatnie karmienie i temperaturę.';

  @override
  String get cryStepsUncertain3 =>
      'Jeśli płacz brzmi nietypowo dla Twojego dziecka, zadzwoń do pediatry.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Dostęp do mikrofonu jest wyłączony. Włącz go w ustawieniach.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Wymagane jest zezwolenie na mikrofon.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Nie można rozpocząć nagrywania. Spróbuj ponownie.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Zbyt krótkie nagranie. Nagraj przynajmniej kilka sekund płaczu.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Nie słyszę płaczu — zbliż się do dziecka i spróbuj ponownie.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Coś poszło nie tak podczas analizy. Spróbuj ponownie.';

  @override
  String get cryAnalyzerGenericError => 'Coś poszło nie tak. Spróbuj ponownie.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analizowanie…';

  @override
  String get cryAnalyzerTapToRecord => 'Dotknij, aby nagrać';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed s / $max s';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Jesteśmy tu, aby pomóc Ci lepiej zrozumieć Twoje dziecko.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Prywatność';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => 'Twoje dane są bezpieczne';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Zaufanie';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Używana i kochana przez rodziców';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analiz pozostało na dziś';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Ostatnie analizy';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% PEWNOŚCI';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'NAJLEPSZE PRZYPUSZCZENIE $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'DZIECKO WYDAJE SIĘ $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Płacz nie był wystarczająco wyraźny — potraktuj to jako punkt wyjścia i zaufaj instynktowi.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Może to być również: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Jeśli płacz trwa lub wydaje się nietypowy, zaufaj instynktowi i skontaktuj się z pediatrą.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Co teraz zrobić';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Zapisz karmienie';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Rozpocznij sen w monitorze';

  @override
  String get cryAnalyzerFeedbackThanks => 'Dzięki za opinię!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Czy to było trafne?';

  @override
  String get cryAnalyzerListenAgainButton => 'Posłuchaj ponownie';

  @override
  String get cryAnalyzerDoneButton => 'Gotowe';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'To wskazówka, nie diagnoza medyczna. · $count pozostało na dziś';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'To wskazówka, nie diagnoza medyczna.';

  @override
  String get cryAnalyzerTryAgainButton => 'Spróbuj ponownie';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Otwórz ustawienia';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'przed chwilą';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes min temu';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours godz. temu';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days dni temu';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Ostatnie karmienie:';

  @override
  String get memoriesScreenTitle => 'Wspomnienia';

  @override
  String get memoriesScreenSubtitle => 'Ciesz się każdą chwilą ⭐';

  @override
  String get memoriesAddMemoryButton => 'Dodaj wspomnienie';

  @override
  String get memoriesDeleteConfirmTitle => 'Usunąć wspomnienie?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Usunąć \"$title\"? Tego nie można cofnąć.';
  }

  @override
  String get memoriesCancelButton => 'Anuluj';

  @override
  String get memoriesDeleteButton => 'Usuń';

  @override
  String get memoriesDeletedToast => 'Wspomnienie usunięte';

  @override
  String get memoriesDeleteFailedToast => 'Nie udało się usunąć wspomnienia';

  @override
  String get memoriesSavedToast => 'Wspomnienie zapisane!';

  @override
  String get memoriesSaveFailedToast =>
      'Nie udało się zapisać — sprawdź połączenie';

  @override
  String get memoriesRetryButton => 'Ponów';

  @override
  String get memoriesNoMemoriesYet =>
      'Brak wspomnień. Dotknij poniżej, aby zacząć!';

  @override
  String get memoriesGalleryPermissionError =>
      'Nie można otworzyć galerii — sprawdź uprawnienia';

  @override
  String get memoriesTakePhoto => 'Zrób zdjęcie';

  @override
  String get memoriesChooseFromGallery => 'Wybierz z galerii';

  @override
  String get memoriesCameraError =>
      'Nie udało się otworzyć aparatu. Możesz wybrać zdjęcie z galerii.';

  @override
  String get memoriesTitleRequiredError => 'Dodaj tytuł wspomnienia';

  @override
  String get memoriesAddNewMemoryTitle => 'Dodaj nowe wspomnienie';

  @override
  String get memoriesTapToAddPhoto => 'Dotknij, aby dodać zdjęcie';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Zdjęcia są przechowywane bezpiecznie i widoczne tylko dla Ciebie.';

  @override
  String get memoriesTitleFieldLabel => 'Tytuł *';

  @override
  String get memoriesTitleFieldHint => 'np. Pierwszy uśmiech, pierwsze kroki…';

  @override
  String get memoriesNoteFieldLabel => 'Notatka (opcjonalnie)';

  @override
  String get memoriesNoteFieldHint => 'Opisz tę wyjątkową chwilę…';

  @override
  String get memoriesSaveMemoryButton => 'Zapisz wspomnienie';

  @override
  String get memoriesEmptyTitle => 'Dodaj pierwsze wspomnienie';

  @override
  String get memoriesEmptyBody =>
      'Dotknij przycisku + powyżej, aby dodać\nzdjęcie lub film.';

  @override
  String get memoriesFeaturePrivateTitle => 'Prywatne i bezpieczne';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Tylko Ty widzisz swoje wspomnienia.';

  @override
  String get memoriesFeatureBackupTitle => 'Automatyczna kopia';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Twoje wspomnienia są u nas bezpieczne.';

  @override
  String get memoriesFeatureTimelineTitle => 'Oś czasu';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Zobacz, jak Twoje dziecko rośnie.';

  @override
  String get memoriesSafeFooterTitle => 'Twoje wspomnienia są bezpieczne';

  @override
  String get memoriesSafeFooterBody =>
      'Dbamy o prywatność i bezpieczeństwo Twoich wspomnień.';

  @override
  String get userProfileUpdatedSuccess => 'Profil zaktualizowany!';

  @override
  String get userProfileEditTitle => 'Edytuj profil';

  @override
  String get userProfileTapToChangePhoto => 'Dotknij, aby zmienić zdjęcie';

  @override
  String get userProfileDisplayNameLabel => 'Nazwa wyświetlana';

  @override
  String get userProfileYourNameHint => 'Twoje imię';

  @override
  String get userProfileEmailLabel => 'E-mail';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Zapisz zmiany';

  @override
  String get userProfileEmptyNameError => 'Nazwa nie może być pusta';

  @override
  String get userProfileSaveFailedError => 'Nie udało się zapisać profilu.';

  @override
  String get profileSetUpBabyDetailsFirst =>
      'Najpierw skonfiguruj dane dziecka';

  @override
  String get profilePhotoUpdated => 'Zdjęcie zaktualizowane';

  @override
  String get profilePhotoUpdateFailed => 'Nie udało się zaktualizować zdjęcia';

  @override
  String get profileMetricWeight => 'Waga';

  @override
  String get profileMetricHeight => 'Wzrost';

  @override
  String get profileMetricHeadCircumference => 'Obwód głowy';

  @override
  String get profileWeightHint => 'np. 5.2';

  @override
  String get profileHeightHint => 'np. 62.0';

  @override
  String get profileHeadHint => 'np. 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Zaktualizuj $metric';
  }

  @override
  String get profileSignOutTitle => 'Wyloguj się';

  @override
  String get profileSignOutConfirmBody => 'Czy na pewno?';

  @override
  String get profileSignOutButton => 'Wyloguj się';

  @override
  String get profileWeightLabel => 'WAGA';

  @override
  String get profileHeightLabel => 'WZROST';

  @override
  String get profileHeadCircLabel => 'OBWÓD GŁOWY';

  @override
  String get profileEditBabyDetails => 'Edytuj dane dziecka';

  @override
  String get profileEditBabyDetailsSubtitle => 'Imię, urodziny, wymiary';

  @override
  String get profileNotifications => 'Powiadomienia';

  @override
  String get profileNotificationsSubtitle => 'Alerty i dźwięki';

  @override
  String get profileLanguage => 'Język';

  @override
  String get profileLanguageSubtitle => 'Polski';

  @override
  String get profileSettings => 'Ustawienia';

  @override
  String get profileSettingsSubtitle => 'Preferencje ogólne';

  @override
  String get addReminderScreenTitle => 'Dodaj przypomnienie';

  @override
  String get addReminderScreenSubtitle => 'Co chcesz dodać?';

  @override
  String get addReminderCategoryMedicineTitle => 'Leki';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'Ustaw przypomnienia o lekach';

  @override
  String get addReminderCategoryFeedTitle => 'Karmienie';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Ustaw przypomnienia o karmieniu';

  @override
  String get addReminderCategorySleepTitle => 'Sen';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Ustaw przypomnienia o porze snu';

  @override
  String get addReminderCategoryDoctorTitle => 'Wizyta lekarska';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Ustaw przypomnienia o wizytach';

  @override
  String get addReminderCategoryCustomTitle => 'Własne';

  @override
  String get addReminderCategoryCustomSubtitle => 'Stwórz własne przypomnienie';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Własne przypomnienie';

  @override
  String get addReminderDialogTitle => 'Dodaj przypomnienie';

  @override
  String get addReminderScheduleTitleLabel => 'Tytuł przypomnienia';

  @override
  String get addReminderTitleRequiredError => 'Tytuł jest wymagany';

  @override
  String get addReminderDateLabel => 'Data';

  @override
  String get addReminderTimeLabel => 'Godzina';

  @override
  String get addReminderCustomNoteLabel => 'Notatka (opcjonalnie)';

  @override
  String get addReminderCustomNoteHint => 'Podaj lek po jedzeniu';

  @override
  String get addReminderRepeatLabel => 'Powtarzaj';

  @override
  String get addReminderRepeatScheduleLabel => 'Harmonogram powtarzania';

  @override
  String get addReminderRepeatTypeLabel => 'Typ powtarzania';

  @override
  String get addReminderRepeatNever => 'Nigdy';

  @override
  String get addReminderRepeatDaily => 'Codziennie';

  @override
  String get addReminderRepeatWeekly => 'Co tydzień';

  @override
  String get addReminderRepeatMonthly => 'Co miesiąc';

  @override
  String get addReminderSaveButton => 'Zapisz przypomnienie';

  @override
  String get addReminderPastTimeError =>
      'Ten czas już minął — wybierz przyszły';

  @override
  String get addReminderSavedMessage => 'Przypomnienie zapisane';

  @override
  String get addReminderSaveFailedError =>
      'Nie udało się zapisać — sprawdź połączenie.';

  @override
  String get settingsScreenTitle => 'Ustawienia';

  @override
  String get settingsAppBarSubtitle =>
      'Konfiguruj układy, preferencje i konta.';

  @override
  String get settingsSectionAppearance => 'Wygląd';

  @override
  String get settingsDarkModeLabel => 'Tryb ciemny';

  @override
  String get settingsDarkModeSubtitle =>
      'Zmniejsz zmęczenie oczu w słabym świetle.';

  @override
  String get settingsDarkModeOnToast => 'Tryb ciemny włączony';

  @override
  String get settingsDarkModeOffToast => 'Tryb ciemny wyłączony';

  @override
  String get settingsSectionLanguageRegion => 'Język i region';

  @override
  String get settingsAppLanguageLabel => 'Język aplikacji';

  @override
  String get settingsAppLanguageSubtitle =>
      'Zmień lokalizację i formaty regionalne.';

  @override
  String get settingsSectionPreferences => 'Preferencje';

  @override
  String get settingsNotificationsLabel => 'Powiadomienia';

  @override
  String get settingsNotificationsSubtitle => 'Otrzymuj aktualizacje.';

  @override
  String get settingsMetricUnitsLabel => 'Jednostki metryczne';

  @override
  String get settingsMetricUnitsSubtitle => 'Wyświetlaj szczegóły w (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'O aplikacji';

  @override
  String get settingsAppVersionLabel => 'Wersja aplikacji';

  @override
  String get settingsAppVersionSubtitle => 'Śledzenie wersji kompilacji.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Polityka prywatności';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Jak dbamy o dane Twojego dziecka.';

  @override
  String get settingsTermsOfUseLabel => 'Warunki użytkowania';

  @override
  String get settingsTermsOfUseSubtitle => 'Umowa o dopuszczalnym użytkowaniu.';

  @override
  String get settingsSectionDangerZone => 'Strefa zagrożenia';

  @override
  String get settingsLogoutLabel => 'Wyloguj się';

  @override
  String get settingsLogoutSubtitle => 'Wyloguj się z tego urządzenia';

  @override
  String get settingsDeleteAccountLabel => 'Usuń konto';

  @override
  String get settingsDeleteAccountSubtitle => 'Trwale usuń dane konta i logi.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Nie można otworzyć $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Wyloguj się';

  @override
  String get settingsLogoutDialogBody => 'Czy na pewno chcesz się wylogować?';

  @override
  String get settingsLogoutButton => 'Wyloguj się';

  @override
  String get settingsCancelButton => 'Anuluj';

  @override
  String get settingsDeleteAccountDialogTitle => 'Usuń konto';

  @override
  String get settingsDeleteAccountDialogBody =>
      'To trwale usunie Twoje konto i wszystkie dane. Tego nie można cofnąć.';

  @override
  String get settingsDeleteButton => 'Usuń';

  @override
  String get settingsDeleteAccountFailedError =>
      'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Potwierdź hasło';

  @override
  String get settingsWrongPasswordError =>
      'Nieprawidłowe hasło. Spróbuj ponownie.';

  @override
  String get settingsConfirmPasswordBody =>
      'Wpisz hasło, aby trwale usunąć konto.';

  @override
  String get settingsPasswordFieldHint => 'Hasło';

  @override
  String get settingsOptionsLabel => 'Opcje';

  @override
  String get logsScreenTitle => 'Dziennik';

  @override
  String get logsScreenSubtitle => 'Wszystkie dzienne logi Twojego dziecka';

  @override
  String get logsCalendarTab => 'Kalendarz';

  @override
  String get logsWeeklyTab => 'Tygodniowo';

  @override
  String get logsSummaryFeeding => 'Karmienie';

  @override
  String get logsSummaryMore => 'Więcej';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/dzień';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}g ${minutes}m/dzień';
  }

  @override
  String get logsDailyLogsHeading => 'Dzienne logi';

  @override
  String get logsSevenDaysLabel => '7 dni';

  @override
  String get logsTodayBadge => 'Dzisiaj';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Zmiana pieluchy';

  @override
  String get logsKindFeedingBottle => 'Karmienie (butelka)';

  @override
  String get logsKindSolidFood => 'Pokarm stały';

  @override
  String get logsKindBreastfeedingLeft => 'Karmienie (L)';

  @override
  String get logsKindBreastfeedingRight => 'Karmienie (P)';

  @override
  String get logsEditFailedError =>
      'Nie udało się zaktualizować wpisu. Spróbuj ponownie.';

  @override
  String get logsEditSavedMessage => 'Godzina zaktualizowana';

  @override
  String get logsDeleteConfirmTitle => 'Usunąć ten wpis?';

  @override
  String get logsDeleteConfirmBody =>
      'Ten wpis zostanie trwale usunięty. Nie można tego cofnąć.';

  @override
  String get logsDeleteConfirmAction => 'Usuń';

  @override
  String get logsDeleteFailedError =>
      'Nie udało się usunąć wpisu. Spróbuj ponownie.';

  @override
  String get logsKindGrowth => 'Wzrost';

  @override
  String get logsKindGeneric => 'Wpis';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}g ${minutes}m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get logsAddNewLogButton => 'Dodaj nowy log';

  @override
  String get logsEmptyStateForDay => 'Brak logów na ten dzień';

  @override
  String get sleepTrackerTitle => 'Monitor snu';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Zapisuj i monitoruj każde\nokno snu dziecka.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Rozpoczęto o $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Zapisywanie...';

  @override
  String get sleepTrackerStopTracking => 'Zatrzymaj monitorowanie';

  @override
  String get sleepTrackerStartLogging => 'Rozpocznij zapis snu';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Zapisano snu: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Nie udało się zapisać — sprawdź połączenie.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Całkowity czas snu dzisiaj';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count logów';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Dzisiejsza historia snu';

  @override
  String get sleepTrackerNoEntriesToday => 'Brak wpisów snu dzisiaj';

  @override
  String get sleepTrackerErrorLoadingData => 'Błąd ładowania danych';

  @override
  String get sleepAnalysisTitle => 'Analiza snu';

  @override
  String get sleepAnalysisSubtitle => 'Śledź wzorce snu dziecka';

  @override
  String get sleepAnalysisEmptyTitle => 'Brak danych o śnie';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Zapisz drzemkę, aby zobaczyć wzorce';

  @override
  String get sleepAnalysisPerDayTitle => 'Sen na dzień';

  @override
  String get sleepAnalysisLast7Days => 'Ostatnie 7 dni';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Dzienny podział';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Śledź wzorce snu';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Śr./dzień';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Wszystkie drzemki';

  @override
  String get sleepAnalysisLongestLabel => 'Najdłuższy';

  @override
  String get sleepAnalysisTodayLabel => 'Dzisiaj';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drzemek',
      one: '1 drzemka',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Brak zsynchronizowanych przypomnień';

  @override
  String get remindersSyncErrorBody =>
      'Możesz nadal dodawać przypomnienia — dotknij +, aby stworzyć nowe.';

  @override
  String get remindersRetryButton => 'Ponów';

  @override
  String get remindersAddReminderButton => 'Dodaj przypomnienie';

  @override
  String get remindersNextReminderLabel => 'Następne przypomnienie';

  @override
  String get remindersCouldNotMarkDone =>
      'Nie udało się oznaczyć jako wykonane';

  @override
  String get remindersDoneButton => 'Gotowe';

  @override
  String get remindersTodaySectionTitle => 'Dzisiaj';

  @override
  String get remindersEmptyStateTitle => 'Brak przypomnień';

  @override
  String get remindersEmptyStateBody => 'Dodaj karmienia, sen, leki i wizyty';

  @override
  String get remindersAddFirstReminderButton => 'Dodaj pierwsze przypomnienie';

  @override
  String get remindersCouldNotUpdate =>
      'Nie udało się zaktualizować przypomnienia';

  @override
  String get remindersUpcomingScheduleHeading => 'Nadchodzący harmonogram';

  @override
  String get remindersCompletedTasksHeading => 'Wykonane zadania';

  @override
  String get remindersDeleteDialogTitle => 'Usunąć przypomnienie?';

  @override
  String get remindersDeleteButton => 'Usuń';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Dzisiaj • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Jutro • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Dieta dziecka';

  @override
  String get dietChartAppBarSubtitle => 'Zdrowe posiłki na każdym etapie';

  @override
  String get dietChartStage0To4Label => '0–4 miesiące';

  @override
  String get dietChartStage0To4Title => 'Tylko mleko';

  @override
  String get dietChartStage0To4Feed1 => 'Mleko matki na żądanie';

  @override
  String get dietChartStage0To4Feed2 => 'Mleko modyfikowane na żądanie';

  @override
  String get dietChartStage0To4Feed3 => '8 do 12 karmień na dobę';

  @override
  String get dietChartStage0To4Tip =>
      'Noworodki mają małe brzuszki. Częste karmienia pomagają im rosnąć.';

  @override
  String get dietChartStage4To6Label => '4–6 miesięcy';

  @override
  String get dietChartStage4To6Title => 'Gotowość na stałe pokarmy';

  @override
  String get dietChartStage4To6Feed1 =>
      'Mleko matki lub modyfikowane pozostaje głównym pokarmem';

  @override
  String get dietChartStage4To6Feed2 =>
      'Możesz zacząć wprowadzać jednoskładnikowe pokarmy';

  @override
  String get dietChartStage4To6Feed3 =>
      'Podawaj małe ilości, 1 do 2 razy dziennie';

  @override
  String get dietChartStage4To6AvoidCereals => 'Kasze przed gotowością';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Mleko krowie';

  @override
  String get dietChartStage4To6Tip =>
      'Szukaj oznak: dobra kontrola głowy, siedzenie z podparciem, zainteresowanie jedzeniem.';

  @override
  String get dietChartStage6To8Label => '6–8 miesięcy';

  @override
  String get dietChartStage6To8Title => 'Pierwsze pokarmy';

  @override
  String get dietChartStage6To8Feed1 => 'Rozgniecione owoce i warzywa';

  @override
  String get dietChartStage6To8Feed2 =>
      'Pokarmy bogate w żelazo, jak soczewica lub kasze';

  @override
  String get dietChartStage6To8Feed3 => 'Kontynuuj karmienie mlekiem';

  @override
  String get dietChartStage6To8Tip =>
      'Wprowadzaj jeden pokarm na raz i odczekaj 3 dni.';

  @override
  String get dietChartStage8To12Label => '8–12 miesięcy';

  @override
  String get dietChartStage8To12Title => 'Pokarmy do rączki';

  @override
  String get dietChartStage8To12Feed1 => 'Miękkie pokarmy do rączki';

  @override
  String get dietChartStage8To12Feed2 => 'Jajka, jogurt, twaróg';

  @override
  String get dietChartStage8To12Feed3 => 'Posiłki rodzinne bez przypraw';

  @override
  String get dietChartStage8To12Tip => 'Zachęcaj do samodzielnego jedzenia.';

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
  String get dietChartAvoidWater => 'Woda';

  @override
  String get dietChartAvoidJuice => 'Sok';

  @override
  String get dietChartAvoidSolids => 'Stałe pokarmy';

  @override
  String get dietChartAvoidHoney => 'Miód';

  @override
  String get dietChartAvoidSalt => 'Sól';

  @override
  String get dietChartAvoidSugar => 'Cukier';

  @override
  String get dietChartAvoidWholeNuts => 'Całe orzechy';

  @override
  String get dietChartAvoidPopcorn => 'Popcornu';

  @override
  String get dietChartAvoidWholeGrapes => 'Całe winogrona';

  @override
  String get dietChartAvoidHardFoods => 'Twarde pokarmy';

  @override
  String get dietChartMealPlannerTitle => 'Planer posiłków';

  @override
  String get dietChartMealPlannerSubtitle => 'Planuj posiłki';

  @override
  String get dietChartToggleDaily => 'Dziennie';

  @override
  String get dietChartToggleWeekly => 'Tygodniowo';

  @override
  String get dietChartColumnTime => 'Czas';

  @override
  String get dietChartColumnMeal => 'Posiłek';

  @override
  String get dietChartColumnFood => 'Jedzenie';

  @override
  String get dietChartColumnQuantity => 'Ilość';

  @override
  String get dietChartColumnAction => 'Akcja';

  @override
  String get dietChartAddMealButton => 'Dodaj posiłek';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Śniadanie';

  @override
  String get dietChartMealSnack => 'Przekąska';

  @override
  String get dietChartMealLunch => 'Obiad';

  @override
  String get dietChartMealDinner => 'Kolacja';

  @override
  String get dietChartFoodBananaPuree => 'Puree z banana';

  @override
  String get dietChartFoodApplePuree => 'Puree z jabłka';

  @override
  String get dietChartFoodRiceCereal => 'Kaszka ryżowa';

  @override
  String get dietChartFoodPearPuree => 'Puree z gruszki';

  @override
  String get dietChartFoodMashedVegetables => 'Rozgniecione warzywa';

  @override
  String get dietChartQty2Tbsp => '2 łyżki';

  @override
  String get dietChartQty3Tbsp => '3 łyżki';

  @override
  String get dietChartAddMealTitle => 'Dodaj posiłek';

  @override
  String get dietChartEditMealTitle => 'Edytuj posiłek';

  @override
  String get dietChartTimeFieldLabel => 'Czas (np. 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Posiłek (np. Przekąska)';

  @override
  String get dietChartFoodFieldLabel => 'Jedzenie';

  @override
  String get dietChartQuantityFieldLabel => 'Ilość';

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
      'Kolorowy pas pokazuje zakres od 15. do 85. centyla według Standardów Wzrastania Dzieci WHO (2006) — większość niemowląt mieści się w nim. To narzędzie do śledzenia, a nie diagnoza — najlepszym przewodnikiem po rozwoju Twojego dziecka jest pediatra.';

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
  String get dietChartDefaultMealName => 'Posiłek';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Usunięto $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Cofnij';

  @override
  String get dietChartNowBadge => 'TERAZ';

  @override
  String get dietChartWhatToFeedLabel => 'Co podawać';

  @override
  String get dietChartAvoidLabel => 'Unikać';

  @override
  String get dietChartUniqueBabyTitle => 'Każde dziecko jest wyjątkowe';

  @override
  String get dietChartUniqueBabyBody =>
      'Obserwuj sygnały dziecka i konsultuj się z pediatrą.';

  @override
  String get soundsAppBarTitle => 'Dźwięki i kołysanki';

  @override
  String get soundsAppBarSubtitle => 'Uspokój swoje dziecko.';

  @override
  String get soundsTabAllSounds => 'Wszystkie dźwięki';

  @override
  String get soundsTabFavorites => 'Ulubione';

  @override
  String get soundsNoFavoritesYet => 'Brak ulubionych.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Nie można odtworzyć $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Dźwięki otoczenia';

  @override
  String get soundsSleepTimerLabel => 'Wyłącznik czasowy';

  @override
  String get soundsSleepChipOff => 'Wył.';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Stop';

  @override
  String get soundNameAbcdSong => 'Piosenka ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Kołysanka Brahmsa';

  @override
  String get soundNameCalmingRain => 'Uspokajający deszcz';

  @override
  String get soundNameHeadShoulders => 'Głowa, ramiona';

  @override
  String get soundNameHeartbeat => 'Bicie serca';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Mruczenie';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'Jeśli jesteś wesoły';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'Niski różowy szum';

  @override
  String get soundNameLullaby => 'Kołysanka';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Stary MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'Raz, dwa';

  @override
  String get soundNamePatACake => 'Kosi kosi łapci';

  @override
  String get soundNamePeaceRelaxRain => 'Spokojny deszcz';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Miękki brązowy szum';

  @override
  String get soundNameSoftLullabySpanish => 'Miękka kołysanka (hiszpańska)';

  @override
  String get soundNameSoothingOceanWaves => 'Uspokajające fale oceanu';

  @override
  String get soundNameTheForestIsDreaming => 'Las śni';

  @override
  String get soundNameTwinkleTwinkle => 'Mrugaj, mrugaj gwiazdko';

  @override
  String get soundNameWheelsOnTheBus => 'Koła autobusu kręcą się';

  @override
  String get soundNameWhiteNoise => 'Biały szum';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Zbyt krótki czas — sen odrzucony';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Zapisano sen · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'rozpoczęto o $time';
  }

  @override
  String get sleepPredictionWindowPassed => 'okno minęło — połóż dziecko spać';

  @override
  String get sleepPredictionSleepingNowLabel => 'ŚPI TERAZ';

  @override
  String get sleepPredictionBedtimeLabel => 'PORA SNU';

  @override
  String get sleepPredictionNextNapLabel => 'NASTĘPNA DRZEMKA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'za $minutes min';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Najlepsze okno: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Harmonogram snu';

  @override
  String get sleepPredictionLearningEllipsis => 'Uczenie się…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence pewności';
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
      'To wskazówka, nie porada medyczna. Każde dziecko jest inne — obserwuj sygnały swojego dziecka, a w razie obaw o sen porozmawiaj z pediatrą.';

  @override
  String get sleepConfidenceHighBadge => 'Wysoka pewność';

  @override
  String get sleepConfidenceMediumBadge => 'Średnia pewność';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Następna drzemka: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Pora snu: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Wkrótce drzemka 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Wkrótce pora snu 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Okno snu dziecka zaczyna się około $time — czas na wyciszenie.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Śpi ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window min okno aktywności (spersonalizowane)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window min okno aktywności';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Ostatnie czuwanie';

  @override
  String get sleepPredictionCompletedLabel => 'Zakończono';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Pora snu';

  @override
  String get sleepPredictionNextNapTileTitle => 'Następna drzemka';

  @override
  String get sleepPredictionNowLabel => 'Teraz';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Za $minutes min';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Kolejna drzemka';

  @override
  String get sleepPredictionEstimatedLabel => 'Szacunkowo';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Na podstawie norm wiekowych — zapisuj drzemki przez 3–5 dni, aby spersonalizować prognozę.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Traktuj to jak prognozę pogody — obserwuj sygnały: pocieranie oczu, ziewanie.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Czas czuwania';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Śpi — licznik czuwania wstrzymany';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed min z $window min';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Dziecko śpi — dotknij Stop, gdy się obudzi';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Zapisz sen, aby zacząć śledzić czas czuwania';

  @override
  String get sleepPredictionStatusOvertired =>
      'Po oknie — dziecko może być przemęczone';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Dziecko może wkrótce być śpiące';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Dziecko powinno być wypoczęte';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Dzisiejsza oś czasu';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Brak zapisanego snu — rozpocznij drzemkę.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Drzemka $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Czuwanie';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Następna drzemka (prognoza)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Obserwuj ziewanie i pocieranie oczu — prawdziwym sygnałem jest dziecko, nie zegar.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Zapisuj więcej drzemek, aby poprawić dokładność';

  @override
  String get sleepPredictionLogASleepButton => 'Zapisz sen';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Śpi ${minutes}m — dotknij, aby zatrzymać';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Rozpocznij sen teraz';

  @override
  String get sleepPredictionSomethingWentWrong => 'Coś poszło nie tak';

  @override
  String get bfScreenTitle => 'Karmienie piersią';

  @override
  String get bfSessionInProgress => 'Sesja w toku...';

  @override
  String get bfTrackNursingSessions => 'Śledź sesje karmienia.';

  @override
  String get bfLogAndStopButton => 'Zapisz i zatrzymaj';

  @override
  String get bfStartSessionButton => 'Rozpocznij sesję';

  @override
  String get bfSelectSideLabel => 'Wybierz stronę';

  @override
  String get bfSideLeft => 'Lewa';

  @override
  String get bfSideRight => 'Prawa';

  @override
  String get bfSideBoth => 'Obie';

  @override
  String get bfAddNotesHint => 'Dodaj notatki...';

  @override
  String get bfTodaysSessionsHeading => 'Dzisiejsze sesje';

  @override
  String bfSideLabel(String side) {
    return 'Strona $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get bfErrorLoading => 'Błąd ładowania';

  @override
  String get bfSaveError => 'Nie udało się zapisać — sprawdź połączenie.';

  @override
  String get mythBustersTitle => 'Pogromcy mitów';

  @override
  String get mythBustersSubtitle => 'Dotknij mitu, aby poznać prawdę.';

  @override
  String get mythBustersMythBadge => 'MIT';

  @override
  String get mythBustersFactBadge => 'FAKT';

  @override
  String get mythCategoryFeeding => 'Karmienie';

  @override
  String get mythCategoryCrying => 'Płacz';

  @override
  String get mythCategorySleep => 'Sen';

  @override
  String get mythCategoryHealth => 'Zdrowie';

  @override
  String get mythCategoryDevelopment => 'Rozwój';

  @override
  String get mythBuster1Myth =>
      'Dzieciom należy podawać miód na kolkę lub dla smaku.';

  @override
  String get mythBuster1Fact =>
      'Miodu NIGDY nie wolno podawać dzieciom poniżej 12 miesiąca życia. Może zawierać zarodniki Clostridium botulinum, które powodują botulizm niemowlęcy — zagrażającą życiu chorobę.';

  @override
  String get mythBuster2Myth =>
      'Podawanie wody pomaga nawodnić dziecko, zwłaszcza w upały.';

  @override
  String get mythBuster2Fact =>
      'Dzieci poniżej 6 miesiąca życia otrzymują całe potrzebne nawodnienie z mleka matki lub modyfikowanego. Dodatkowa woda może być niebezpieczna.';

  @override
  String get mythBuster3Myth =>
      'Dzieci karmione mlekiem modyfikowanym śpią dłużej i lepiej.';

  @override
  String get mythBuster3Fact =>
      'Badania pokazują, że dzieci karmione mlekiem modyfikowanym mogą spać nieco dłużej, ale nie przekłada się to na lepszą jakość snu. Częstsze budzenie się dzieci karmionych piersią jest biologicznie normalne.';

  @override
  String get mythBuster4Myth =>
      'Pozwalanie dziecku na wypłakanie się od urodzenia uczy niezależności.';

  @override
  String get mythBuster4Fact =>
      'Noworodki nie są neurologicznie zdolne do samouspokojenia przed 4–6 miesiącem życia. Szybka reakcja na płacz buduje bezpieczne przywiązanie.';

  @override
  String get mythBuster5Myth => 'Jeśli dziecko płacze, musi być głodne.';

  @override
  String get mythBuster5Fact =>
      'Głód to tylko jeden z powodów płaczu. Inne to przemęczenie, przebodźcowanie, gazy, dyskomfort termiczny, mokra pielucha lub potrzeba bliskości.';

  @override
  String get mythBuster6Myth =>
      'Dzieci powinny przesypiać całą noc w wieku 3 miesięcy.';

  @override
  String get mythBuster6Fact =>
      'Budzenie się w nocy jest biologicznie normalne przez cały pierwszy rok życia i dłużej. \"Przesypianie nocy\" to pojęcie kulturowe, a nie kamień milowy rozwoju.';

  @override
  String get mythBuster7Myth =>
      'Ciepła kąpiel przed snem zawsze sprawi, że dziecko zaśnie.';

  @override
  String get mythBuster7Fact =>
      'Kąpiel podnosi, a potem obniża temperaturę ciała, co u niektórych dzieci promuje sen, ale inne może pobudzić. Obserwuj swoje dziecko.';

  @override
  String get mythBuster8Myth =>
      'Ząbkowanie powoduje wysoką gorączkę i biegunkę.';

  @override
  String get mythBuster8Fact =>
      'Ząbkowanie może powodować ślinienie i ból dziąseł. Gorączka powyżej 38°C i biegunka nie są spowodowane ząbkowaniem — wymagają konsultacji lekarskiej.';

  @override
  String get mythBuster9Myth =>
      'Stosowanie kajalu (kohl) w oczach dziecka jest tradycyjne i bezpieczne.';

  @override
  String get mythBuster9Fact =>
      'Kajal zawiera ołów, który jest wchłaniany przez błony śluzowe oczu. Narażenie na ołów powoduje nieodwracalne uszkodzenia neurologiczne.';

  @override
  String get mythBuster10Myth =>
      'Chodziki pomagają dzieciom szybciej nauczyć się chodzić.';

  @override
  String get mythBuster10Fact =>
      'Badania pokazują, że chodziki opóźniają naukę chodzenia. Pozwalają dzieciom poruszać się bez rozwijania siły mięśni nóg potrzebnej do samodzielnego chodzenia.';

  @override
  String get mythBuster11Myth =>
      'Wystawianie dziecka na dwa języki dezorientuje je i opóźnia mowę.';

  @override
  String get mythBuster11Fact =>
      'Badania konsekwentnie pokazują, że dwujęzyczność nie powoduje opóźnień językowych. Dzieci dwujęzyczne rozwijają taki sam zasób słownictwa jak rówieśnicy.';

  @override
  String get mythBuster12Myth =>
      'Masowanie dziecka z rozciąganiem kończyn czyni je silniejszymi.';

  @override
  String get mythBuster12Fact =>
      'Delikatny masaż jest korzystny dla więzi. Siłowe rozciąganie lub wyginanie kończyn może powodować złamania, urazy stawów i ból.';

  @override
  String get mythBuster13Myth =>
      'Siara (pierwsze żółte mleko) jest brudna i należy ją wyrzucić.';

  @override
  String get mythBuster13Fact =>
      'Siara to najcenniejszy pokarm w życiu dziecka, nazywany \"płynnym złotem\". Jest pełna przeciwciał i białych krwinek chroniących przed infekcjami.';

  @override
  String get mythBuster14Myth =>
      'Podawanie wody z cukrem lub miodem noworodkowi to zdrowa tradycja.';

  @override
  String get mythBuster14Fact =>
      'Podawanie czegokolwiek przed mlekiem matki zwiększa ryzyko infekcji i zakłóca karmienie piersią. WHO zaleca wyłącznie mleko matki przez pierwsze 6 miesięcy.';

  @override
  String get mythBuster15Myth =>
      'Wprowadzanie stałych pokarmów wcześniej pomaga dziecku przespać noc.';

  @override
  String get mythBuster15Fact =>
      'Badania pokazują, że dodawanie kaszek przed 6 miesiącem życia nie poprawia snu nocnego. Wczesne wprowadzanie pokarmów zwiększa ryzyko alergii.';

  @override
  String get mythBuster16Myth =>
      'Golenie głowy dziecka sprawia, że włosy rosną gęstsze i mocniejsze.';

  @override
  String get mythBuster16Fact =>
      'Grubość włosów jest określona genetycznie. Golenie nie zmienia struktury włosów.';

  @override
  String get mythBuster17Myth =>
      'Dziecko z gorączką powinno być ciepło owinięte, aby \"wypocić\" chorobę.';

  @override
  String get mythBuster17Fact =>
      'Owijanie gorączkującego dziecka zatrzymuje ciepło i podnosi temperaturę — to niebezpieczne. Ubieraj dziecko lekko.';

  @override
  String get mythBuster18Myth =>
      'Puder talkowy utrzymuje dziecko w suchości i zapobiega odparzeniom.';

  @override
  String get mythBuster18Fact =>
      'Wdychanie cząsteczek talku może uszkodzić płuca niemowlęcia. Pediatrzy odradzają stosowanie sypkich pudrów.';

  @override
  String get mythBuster19Myth =>
      'Zbyt częste trzymanie dziecka na rękach je rozpieszcza.';

  @override
  String get mythBuster19Fact =>
      'Nie można rozpieścić dziecka bliskością. Reagowanie na potrzeby dziecka buduje bezpieczne przywiązanie i pewność siebie.';

  @override
  String get mythBuster20Myth =>
      'Pozwalanie dziecku na stanie lub skakanie na kolanach powoduje krzywe nogi.';

  @override
  String get mythBuster20Fact =>
      'Lekkie wygięcie nóg jest normalne u wszystkich niemowląt i prostuje się naturalnie do 2–3 roku życia. Stanie i skakanie wzmacnia mięśnie nóg.';

  @override
  String get historyScreenTitle => 'Historia';

  @override
  String get historyScreenSubtitle => 'Wszystkie Twoje aktywności';

  @override
  String get historyDateToday => 'Dzisiaj';

  @override
  String get historyDateYesterday => 'Wczoraj';

  @override
  String get historyNoEntriesYet => 'Brak wpisów';

  @override
  String get historyStartTrackingPrompt =>
      'Zacznij śledzić, aby zobaczyć aktywność';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Nie udało się załadować historii';

  @override
  String get historyRetryButton => 'Ponów';

  @override
  String get historyTypeFeed => 'Karmienie';

  @override
  String get historyTypeBreastfeed => 'Karmienie piersią';

  @override
  String get historyTypeBreastLeft => 'Pierś (L)';

  @override
  String get historyTypeBreastRight => 'Pierś (P)';

  @override
  String get historyTypeBottle => 'Butelka';

  @override
  String get historyTypeSolidFood => 'Pokarm stały';

  @override
  String get historyTypePump => 'Laktator';

  @override
  String get historyTypeDiaper => 'Pielucha';

  @override
  String get historyTypeSleep => 'Sen';

  @override
  String get historyTypeWater => 'Woda';

  @override
  String get historyTypeTemperature => 'Temperatura';

  @override
  String get historyTypeGrowth => 'Wzrost';

  @override
  String get historyTypeActivity => 'Aktywność';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml butelka';
  }

  @override
  String get historyDefaultSolidFood => 'Pokarm stały';

  @override
  String get historyLeftSide => 'Lewa strona';

  @override
  String get historyRightSide => 'Prawa strona';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml odciągnięto';
  }

  @override
  String get historyPumped => 'Odciągnięto';

  @override
  String historySideLabel(String side) {
    return 'Strona $side';
  }

  @override
  String get historySleepSession => 'Sesja snu';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}g ${minutes}m';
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
    return '$celsius°C — Gorączka';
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
  String get helpTipsAppBarTitle => 'Porady i pomoc';

  @override
  String get helpTipsAppBarSubtitle =>
      'Delikatne wskazówki na\npierwsze 12 miesięcy.';

  @override
  String get helpTipsSearchHint => 'Szukaj porad...';

  @override
  String get helpTipsCategoryAll => 'Wszystkie';

  @override
  String get helpTipsCategoryFeeding => 'Karmienie';

  @override
  String get helpTipsCategorySleep => 'Sen';

  @override
  String get helpTipsCategoryCrying => 'Płacz';

  @override
  String get helpTipsCategoryGrowth => 'Wzrost';

  @override
  String get helpTipsCategoryCare => 'Opieka';

  @override
  String get helpTipsMostPopularSectionTitle => 'Najpopularniejsze';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Podstawy snu';

  @override
  String get helpTipsViewAllLink => 'Zobacz wszystko ›';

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
      'Tylko ogólne wskazówki — zawsze postępuj zgodnie z zaleceniami pediatry.';

  @override
  String get helpTipsCard1Title => 'Karmienie i co podawać';

  @override
  String get helpTipsCard1Subtitle => 'Karmienie od 0 do 12 miesięcy.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 miesięcy: tylko mleko matki lub modyfikowane — bez wody, soków czy stałych pokarmów.';

  @override
  String get helpTipsCard1Point2 =>
      'Noworodki jedzą 8–12 razy dziennie; karm na żądanie, nie według zegara.';

  @override
  String get helpTipsCard1Point3 =>
      'Około 6 miesiąca: zacznij stałe pokarmy, gdy dziecko siedzi z podparciem.';

  @override
  String get helpTipsCard1Point4 =>
      'Pierwsze pokarmy: puree bogate w żelazo, kaszki, rozgniecione warzywa.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 miesięcy: 2–3 małe posiłki stałe dziennie obok mleka.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 miesięcy: miękkie pokarmy do rączki; pozwól dziecku jeść samodzielnie.';

  @override
  String get helpTipsCard1Point7 =>
      'Unikaj miodu przed 1 rokiem życia oraz dodawania soli i cukru.';

  @override
  String get helpTipsCard2Title => 'Alergie i pokarmy alergizujące';

  @override
  String get helpTipsCard2Subtitle =>
      'Bezpieczne wprowadzanie orzeszków, jajek, nabiału.';

  @override
  String get helpTipsCard2Point1 =>
      'Wprowadzaj alergeny (orzeszki, jajka, nabiał, pszenica, ryby) jeden po drugim od ok. 6 miesiąca.';

  @override
  String get helpTipsCard2Point2 =>
      'Wczesne wprowadzanie chroni — opóźnianie NIE zapobiega alergii.';

  @override
  String get helpTipsCard2Point3 =>
      'Podawaj małą ilość rano, aby obserwować reakcje w ciągu dnia.';

  @override
  String get helpTipsCard2Point4 =>
      'Odczekaj 2–3 dni przed dodaniem kolejnego alergenu.';

  @override
  String get helpTipsCard2Point5 =>
      'Łagodne reakcje: wysypka wokół ust, pokrzywka, wymioty — zadzwoń do lekarza.';

  @override
  String get helpTipsCard2Point6 =>
      'Problemy z oddychaniem, obrzęk twarzy/języka = nagły wypadek, szukaj pomocy.';

  @override
  String get helpTipsCard2Point7 =>
      'Podawaj tolerowane alergeny regularnie, aby utrzymać tolerancję.';

  @override
  String get helpTipsCard3Title => 'Pomoc w karmieniu piersią';

  @override
  String get helpTipsCard3Subtitle =>
      'Przyssanie, laktacja, odciąganie, odstawianie.';

  @override
  String get helpTipsCard3Point1 =>
      'Dobre przyssanie: usta szeroko otwarte, broda dotyka piersi.';

  @override
  String get helpTipsCard3Point2 =>
      'Karmienie nie powinno boleć — ból zazwyczaj oznacza płytkie przyssanie.';

  @override
  String get helpTipsCard3Point3 =>
      'Laktacja działa na żądanie: im częściej dziecko ssie (lub odciągasz), tym więcej mleka produkujesz.';

  @override
  String get helpTipsCard3Point4 =>
      'Spodziewaj się częstszego karmienia wieczorami i podczas skoków rozwojowych — to normalne.';

  @override
  String get helpTipsCard3Point5 =>
      'Wystarczająca liczba mokrych pieluch (6+ dziennie) to najlepszy znak, że dziecko je wystarczająco.';

  @override
  String get helpTipsCard3Point6 =>
      'Przechowywanie mleka: ~4h w temp. pokojowej, 4 dni w lodówce, 6 miesięcy w zamrażarce.';

  @override
  String get helpTipsCard3Point7 =>
      'Odstawiaj stopniowo — pomijaj jedno karmienie co kilka dni.';

  @override
  String get helpTipsCard4Title => 'Karmienie mlekiem modyfikowanym';

  @override
  String get helpTipsCard4Subtitle => 'Wybór, mieszanie, przechowywanie.';

  @override
  String get helpTipsCard4Point1 =>
      'Każde wzbogacone żelazem mleko modyfikowane jest dobre — droższe nie znaczy lepsze.';

  @override
  String get helpTipsCard4Point2 =>
      'Zawsze przestrzegaj proporcji wody do proszku; nigdy nie rozcieńczaj ani nie zagęszczaj.';

  @override
  String get helpTipsCard4Point3 =>
      'Używaj bezpiecznej wody; dla niemowląt przegotuj i ostudź wodę.';

  @override
  String get helpTipsCard4Point4 =>
      'Wyrzuć mleko pozostawione w temp. pokojowej dłużej niż 1 godzinę po rozpoczęciu karmienia.';

  @override
  String get helpTipsCard4Point5 =>
      'Przygotowane butelki można przechowywać do 24h w lodówce — nigdy nie podgrzewaj dwa razy.';

  @override
  String get helpTipsCard4Point6 =>
      'Wypróbuj karmienie w tempie: trzymaj dziecko pionowo, butelkę poziomo, pozwól dziecku robić przerwy.';

  @override
  String get helpTipsCard4Point7 =>
      'Zmiana marki rzadko pomaga na marudzenie — porozmawiaj z lekarzem.';

  @override
  String get helpTipsCard5Title => 'Sen – harmonogramy i bezpieczeństwo';

  @override
  String get helpTipsCard5Subtitle =>
      'Godziny według wieku, drzemki, budzenie w nocy.';

  @override
  String get helpTipsCard5Point1 =>
      'Bezpieczny sen ABC: Samotnie, na plecach, w łóżeczku — zawsze.';

  @override
  String get helpTipsCard5Point2 =>
      'Łóżeczko powinno być puste: bez poduszek, kocyków, ochraniaczy w pierwszym roku.';

  @override
  String get helpTipsCard5Point3 =>
      'Noworodki śpią 14–17h w krótkich odcinkach; po 6 miesiącach wiele śpi dłużej w nocy.';

  @override
  String get helpTipsCard5Point4 =>
      'Obserwuj okna aktywności, nie zegar — przemęczone dziecko trudniej zasypia.';

  @override
  String get helpTipsCard5Point5 =>
      'Krótka, spójna rutyna przed snem (kąpiel, karmienie, piosenka) sygnalizuje sen.';

  @override
  String get helpTipsCard5Point6 =>
      'Budzenie się w nocy jest normalne przez pierwszy rok — stopniowo się zmniejsza.';

  @override
  String get helpTipsCard5Point7 =>
      'Śpij w jednym pokoju (nie w jednym łóżku) przez co najmniej 6 miesięcy.';

  @override
  String get helpTipsCard6Title => 'Zrozumienie płaczu';

  @override
  String get helpTipsCard6Subtitle => 'Rodzaje płaczu i jak uspokoić.';

  @override
  String get helpTipsCard6Point1 =>
      'Płacz z głodu jest rytmiczny; płacz z bólu jest nagły i wysoki.';

  @override
  String get helpTipsCard6Point2 =>
      'Lista kontrolna: głód → pielucha → zmęczenie → za gorąco/zimno → potrzeba bliskości.';

  @override
  String get helpTipsCard6Point3 =>
      '5 S uspokaja większość dzieci: otulanie, pozycja boczna, szum, kołysanie, ssanie.';

  @override
  String get helpTipsCard6Point4 =>
      'Wieczorny płacz szczytuje około 6 tygodnia i mija po 3–4 miesiącach.';

  @override
  String get helpTipsCard6Point5 =>
      'Kolka = 3+ godziny płaczu, 3+ dni w tygodniu u zdrowego dziecka — to mija, to nie Twoja wina.';

  @override
  String get helpTipsCard6Point6 =>
      'Możesz bezpiecznie odłożyć dziecko i zrobić 5-minutową przerwę.';

  @override
  String get helpTipsCard6Point7 =>
      'Płacz brzmi nietypowo, słabo lub z gorączką? Skontaktuj się z pediatrą.';

  @override
  String get helpTipsCard7Title => 'Kamienie milowe wzrostu';

  @override
  String get helpTipsCard7Subtitle => 'Waga, wzrost, obwód głowy.';

  @override
  String get helpTipsCard7Point1 =>
      'Większość dzieci odzyskuje wagę urodzeniową w 2 tygodnie i podwaja ją w ok. 5 miesięcy.';

  @override
  String get helpTipsCard7Point2 =>
      'Podążanie za WŁASNĄ krzywą wzrostu jest ważniejsze niż jakakolwiek pojedyncza liczba.';

  @override
  String get helpTipsCard7Point3 =>
      'Śledź wagę, długość i obwód głowy przy każdej kontroli.';

  @override
  String get helpTipsCard7Point4 =>
      'Skoki wzrostu: ok. 3 tygodnia, 6 tygodnia, 3 miesiąca, 6 miesiąca.';

  @override
  String get helpTipsCard7Point5 =>
      'Zakresy kamieni milowych są szerokie — raczkowanie między 6 a 11 miesiącem jest normalne.';

  @override
  String get helpTipsCard7Point6 =>
      'Zapisuj pomiary w monitorze, aby zobaczyć krzywą w czasie.';

  @override
  String get helpTipsCard7Point7 =>
      'Przekroczenie dwóch linii percentylowych w górę lub w dół? Warto omówić z lekarzem.';

  @override
  String get helpTipsCard8Title => 'Ząbkowanie';

  @override
  String get helpTipsCard8Subtitle =>
      'Oznaki, łagodzenie i co NIE jest ząbkowaniem.';

  @override
  String get helpTipsCard8Point1 =>
      'Pierwszy ząb pojawia się zazwyczaj między 4–10 miesiącem.';

  @override
  String get helpTipsCard8Point2 =>
      'Prawdziwe oznaki: ślinienie, gryzienie wszystkiego, obrzęk dziąseł, marudzenie.';

  @override
  String get helpTipsCard8Point3 =>
      'NIE ząbkowanie: wysoka gorączka, biegunka, wysypka — zobacz lekarza.';

  @override
  String get helpTipsCard8Point4 =>
      'Łagodź schłodzonym (nie zamrożonym) gryzakiem lub czystą, zimną szmatką.';

  @override
  String get helpTipsCard8Point5 =>
      'Unikaj żeli/naszyjników na ząbkowanie — niosą ryzyko i dają mało korzyści.';

  @override
  String get helpTipsCard8Point6 =>
      'Zacznij szczotkować od pierwszego zęba pastą z fluorem (ilość wielkości ziarna ryżu).';

  @override
  String get helpTipsCard9Title => 'Kąpiel i pielęgnacja skóry';

  @override
  String get helpTipsCard9Subtitle =>
      'Częstotliwość, pielęgnacja pępka, sucha skóra.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 kąpiele w tygodniu wystarczą dla niemowląt — codzienne kąpiele wysuszają skórę.';

  @override
  String get helpTipsCard9Point2 =>
      'Myj gąbką do czasu odpadnięcia kikuta pępowiny (1–3 tygodnie); utrzymuj go w suchości.';

  @override
  String get helpTipsCard9Point3 =>
      'Temperatura wody ~37–38°C — zawsze testuj nadgarstkiem lub łokciem.';

  @override
  String get helpTipsCard9Point4 =>
      'Nigdy nie zostawiaj dziecka bez opieki w wodzie, nawet na chwilę.';

  @override
  String get helpTipsCard9Point5 =>
      'Bezzapachowy balsam po kąpieli pomaga na suchą skórę.';

  @override
  String get helpTipsCard9Point6 =>
      'Trądzik niemowlęcy i ciemieniucha są normalne i mijają same.';

  @override
  String get helpTipsCard10Title => 'Podstawy pieluchowania';

  @override
  String get helpTipsCard10Subtitle =>
      'Częstotliwość zmian, zapobieganie odparzeniom.';

  @override
  String get helpTipsCard10Point1 =>
      'Spodziewaj się 6–10 zmian pieluchy dziennie w pierwszych tygodniach.';

  @override
  String get helpTipsCard10Point2 =>
      'Zmieniaj szybko po każdej kupie; w nocy wystarczy zmiana przy karmieniu.';

  @override
  String get helpTipsCard10Point3 =>
      'Zapobieganie: zmieniaj szybko, osuszaj, daj dziecku czas bez pieluchy.';

  @override
  String get helpTipsCard10Point4 =>
      'Gruba warstwa kremu z tlenkiem cynku przy pierwszych oznakach zaczerwienienia działa najlepiej.';

  @override
  String get helpTipsCard10Point5 =>
      'Wysypka, która jest jaskrawoczerwona, pęcherzowata lub trwa 3+ dni, wymaga lekarza.';

  @override
  String get helpTipsCard10Point6 =>
      'Wycieraj od przodu do tyłu, zwłaszcza u dziewczynek.';

  @override
  String get helpTipsCard11Title => 'Czas na brzuszku i zabawa';

  @override
  String get helpTipsCard11Subtitle =>
      'Budowanie silnej szyi i szczęśliwego mózgu.';

  @override
  String get helpTipsCard11Point1 =>
      'Zacznij od pierwszego dnia: 2–3 minuty, kilka razy dziennie, zawsze pod nadzorem.';

  @override
  String get helpTipsCard11Point2 =>
      'Zbuduj do 15–30 minut dziennie do 2–3 miesiąca.';

  @override
  String get helpTipsCard11Point3 =>
      'Dziecko nie lubi? Spróbuj pozycji klatka do klatki lub zrolowanego ręcznika pod ramionami.';

  @override
  String get helpTipsCard11Point4 =>
      'Mówienie, śpiewanie i czytanie to najlepsza \"zabawka\" budująca mózg.';

  @override
  String get helpTipsCard11Point5 =>
      'Wzory o wysokim kontraście fascynują noworodki; proste przedmioty domowe są lepsze niż drogie zabawki.';

  @override
  String get helpTipsCard11Point6 =>
      'Brak czasu przed ekranem przed 18 miesiącem (rozmowy wideo z rodziną są OK).';

  @override
  String get helpTipsCard12Title => 'Kiedy dzwonić do lekarza';

  @override
  String get helpTipsCard12Subtitle =>
      'Czerwone flagi, które każdy rodzic powinien znać.';

  @override
  String get helpTipsCard12Point1 =>
      'Poniżej 3 miesiąca z gorączką ≥ 38°C: dzwoń natychmiast — dzień lub noc.';

  @override
  String get helpTipsCard12Point2 =>
      'Problemy z oddychaniem, sine usta lub stękanie przy każdym oddechu = nagły wypadek.';

  @override
  String get helpTipsCard12Point3 =>
      'Oznaki odwodnienia: mniej mokrych pieluch, brak łez, zapadnięte ciemiączko.';

  @override
  String get helpTipsCard12Point4 =>
      'Nie chce jeść przez kilka karmień z rzędu lub wymiotuje wszystko (zwłaszcza zielone wymioty).';

  @override
  String get helpTipsCard12Point5 =>
      'Nietypowo wiotkie, trudne do wybudzenia lub niepocieszony płacz o wysokim tonie.';

  @override
  String get helpTipsCard12Point6 =>
      'Wysypka, która nie znika po uciśnięciu szklanką.';

  @override
  String get helpTipsCard12Point7 =>
      'Zaufaj instynktowi — znasz swoje dziecko najlepiej; nigdy nie \"niepokoisz\" lekarza.';

  @override
  String get helpfulVideosScreenTitle => 'Pomocne filmy';

  @override
  String get helpfulVideosSubtitle => 'Wyselekcjonowane tematy z YouTube';

  @override
  String get helpfulVideosWatchOnYoutube => 'Oglądaj na YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Nie można otworzyć YouTube. Czy jest zainstalowany?';

  @override
  String get helpfulVideosUnableToConnect => 'Nie można połączyć z platformą.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Karmienie piersią';

  @override
  String get helpfulVideosGoodLatchTitle => 'Jak uzyskać dobre przyssanie';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Przewodnik krok po kroku do głębokiego przyssania, które zapobiega bólowi.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Zwiększanie laktacji';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Wskazówki dotyczące zwiększania produkcji mleka.';

  @override
  String get helpfulVideosPositionsTitle => 'Pozycje do karmienia';

  @override
  String get helpfulVideosPositionsDescription =>
      'Znajdź najwygodniejszą pozycję dla siebie.';

  @override
  String get helpfulVideosPumpingStoringTitle =>
      'Odciąganie i przechowywanie mleka';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Jak efektywnie używać laktatora i bezpiecznie przechowywać mleko.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Masaż dziecka';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Indyjski masaż dziecka z olejem';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Tradycyjna technika maalish z użyciem oleju kokosowego lub sezamowego.';

  @override
  String get helpfulVideosColicMassageTitle => 'Masaż na kolkę';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Delikatne ruchy masujące brzuch, które pomagają złagodzić gazy i ból.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'Masaż całego ciała';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Kompletna rutyna masażu od stóp do głów dla noworodków.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Trening snu';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Ustalanie rutyny przed snem';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Jak stworzyć spokojną rutynę, która sygnalizuje sen.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Bezpieczny sen (zapobieganie SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Zalecenia AAP dotyczące bezpiecznego snu.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Zrozumienie okien aktywności';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Jak planować drzemki według wieku.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Łagodne metody treningu snu';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Przegląd metod treningu snu — jak wybrać.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Uspokajanie płaczu';

  @override
  String get helpfulVideosFiveSTitle => '5 S Harveya Karpa';

  @override
  String get helpfulVideosFiveSDescription =>
      'Sprawdzona metoda na szybkie uspokojenie noworodka.';

  @override
  String get helpfulVideosSwaddleTitle => 'Jak otulać noworodka';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Prawidłowa technika otulania, która zapewnia dziecku bezpieczeństwo.';

  @override
  String get helpfulVideosColicTitle => 'Zrozumienie kolki';

  @override
  String get helpfulVideosColicDescription =>
      'Czym jest kolka i jak sobie z nią radzić.';

  @override
  String get helpfulVideosBabywearingTitle => 'Noszenie dziecka';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Jak noszenie zmniejsza płacz i wspiera rozwój.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Pierwsze pokarmy';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Wprowadzanie stałych pokarmów w 6 miesiącu';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Oznaki gotowości i jak bezpiecznie wprowadzać smaki.';

  @override
  String get helpfulVideosBlwTitle => 'Przewodnik BLW';

  @override
  String get helpfulVideosBlwDescription =>
      'Wprowadzenie do BLW — podawanie pokarmów do rączki od początku.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Indyjskie pierwsze pokarmy';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, woda z soczewicy, kaszka ragi i inne tradycyjne potrawy.';

  @override
  String get helpfulVideosAllergensTitle => 'Bezpieczne wprowadzanie alergenów';

  @override
  String get helpfulVideosAllergensDescription =>
      'Jak i kiedy wprowadzać alergeny, aby zmniejszyć ryzyko alergii.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Każdy rodzic czuje się czasem przytłoczony.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Nie musisz być idealny — wystarczy, że jesteś.';

  @override
  String get reassuranceMsgAskForHelp => 'Proszenie o pomoc to oznaka siły.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Twoje dziecko wie, że je kochasz.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Ta faza minie.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Odpoczywaj, kiedy możesz.';

  @override
  String get reassuranceMsgYouAreEnough => 'Jesteś wystarczająco dobry/a.';

  @override
  String get reassuranceMsgTrustInstincts => 'Zaufaj instynktowi.';

  @override
  String get reassuranceMsgOkayToCry => 'Płacz też jest w porządku.';

  @override
  String get reassuranceMsgNotAlone => 'Nie jesteś sam/a.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'To, że się martwisz, oznacza, że jesteś dobrym rodzicem.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Postęp ponad perfekcję — każdego dnia.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Fundacja Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Bezpłatna infolinia zdrowia psychicznego 24/7.';

  @override
  String get reassuranceHelplineICallName =>
      '116 123 – Dla dorosłych w kryzysie';

  @override
  String get reassuranceHelplineICallDescription =>
      'Bezpłatne poradnictwo psychologiczne — pon.–sob., 8:00–22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Infolinia Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Wsparcie emocjonalne i zapobieganie samobójstwom — pon.–pt., 8:00–22:00.';

  @override
  String get reassuranceAppBarTitle => 'Świetnie sobie radzisz';

  @override
  String get reassuranceSupportHelplinesTitle => 'Infolinie wsparcia';

  @override
  String get reassuranceMoreRemindersTitle => 'Więcej przypomnień';

  @override
  String get reassuranceReminderForYouLabel => 'PRZYPOMNIENIE DLA CIEBIE';

  @override
  String get reassuranceTapForNextLabel => 'Dotknij dla następnego szablonu';

  @override
  String get reassuranceBreathingExerciseTitle => 'Ćwiczenie oddechowe';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Oddychanie pudełkowe 4-4-4, aby uspokoić układ nerwowy';

  @override
  String get reassuranceReadyLabel => 'Gotowy';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Wdech';

  @override
  String get reassuranceBreathPhaseHold => 'Zatrzymaj';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Wydech';

  @override
  String get reassuranceBreathPhaseRest => 'Odpocznij';

  @override
  String get reassuranceBreathChipIn => 'Wdech';

  @override
  String get reassuranceBreathChipHold => 'Zatrzymaj';

  @override
  String get reassuranceBreathChipOut => 'Wydech';

  @override
  String get reassuranceStopExerciseButton => 'Zatrzymaj ćwiczenie';

  @override
  String get reassuranceStartBreathingButton => 'Rozpocznij oddychanie';

  @override
  String get reassuranceCallButton => 'Zadzwoń';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Ukończone cykle: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Nie można otworzyć dialera dla $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Monitor nawodnienia';

  @override
  String get waterTrackerAppBarSubtitle => 'Dbaj o nawodnienie.';

  @override
  String get waterTrackerTodaysLogTitle => 'Dzisiejszy log';

  @override
  String get waterTrackerErrorLoadingData => 'Błąd ładowania danych';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'z ${goal}ml celu';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Szybkie dodawanie';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Nie udało się zapisać — sprawdź połączenie.';

  @override
  String get vaccinationAgeBirth => 'Urodzenie';

  @override
  String get vaccinationAge6Weeks => '6 tygodni';

  @override
  String get vaccinationAge10Weeks => '10 tygodni';

  @override
  String get vaccinationAge14Weeks => '14 tygodni';

  @override
  String get vaccinationAge6Months => '6 miesięcy';

  @override
  String get vaccinationAge9Months => '9 miesięcy';

  @override
  String get vaccinationAge12Months => '12 miesięcy';

  @override
  String get vaccinationAge15Months => '15 miesięcy';

  @override
  String get vaccinationAge18Months => '18 miesięcy';

  @override
  String get vaccinationAge2Years => '2 lata';

  @override
  String get vaccinationAge4To6Years => '4–6 lat';

  @override
  String get vaccinationScheduleTitle => 'Harmonogram szczepień';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Śledź kamienie milowe szczepień.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Najpierw skonfiguruj dane dziecka';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Dodaj datę urodzenia dziecka, abyśmy mogli stworzyć spersonalizowany harmonogram.';

  @override
  String get vaccinationAppBarTitle => 'Szczepienia';

  @override
  String get vaccinationAppBarSubtitle =>
      'Śledź szczepienia dziecka i bądź chroniony';

  @override
  String get vaccinationOnTrackTitle => 'Jesteś na bieżąco';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szczepień jest zaległych',
      one: '1 szczepienie jest zaległe',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Brak zaległych szczepień.';

  @override
  String get vaccinationConsultPediatricianBody => 'Skonsultuj się z pediatrą.';

  @override
  String get vaccinationGivenLabel => 'szczepienia wykonane';

  @override
  String get vaccinationCompletedLabel => 'Ukończono';

  @override
  String get vaccinationAgeGroupsTitle => 'Grupy wiekowe';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Śledź szczepienia według wieku';

  @override
  String get vaccinationSearchHint => 'Szukaj szczepień lub chorób...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Brak szczepień w tej grupie wiekowej.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Brak wyników dla \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Termin';

  @override
  String get vaccinationStatusLabel => 'Stan od';

  @override
  String get vaccinationStatusDone => 'GOTOWE';

  @override
  String get vaccinationStatusOverdue => 'ZALEGŁE';

  @override
  String get vaccinationStatusUpcoming => 'NADCHODZĄCE';

  @override
  String get vaccinationNotesLabel => 'Notatki';

  @override
  String get vaccinationAddNoteLabel => 'Dodaj notatkę';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title odznaczone';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title oznaczone jako wykonane';
  }

  @override
  String get vaccinationUndoButton => 'Cofnij';

  @override
  String get vaccinationMarkDoneButton => 'Oznacz jako wykonane';

  @override
  String get vaccinationStatusCompleted => 'Ukończono';

  @override
  String get vaccinationStatusDueNow => 'Termin teraz';
}
