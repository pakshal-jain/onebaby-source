// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Uygulamadan Çıkılsın mı?';

  @override
  String get shellExitAppBody =>
      'OneBaby uygulamasından çıkmak istediğinize emin misiniz?';

  @override
  String get shellCancelButton => 'İptal';

  @override
  String get shellExitButton => 'Çıkış';

  @override
  String get shellNavHome => 'Ana Sayfa';

  @override
  String get shellNavCry => 'Ağlama';

  @override
  String get shellNavSleep => 'Uyku';

  @override
  String get shellNavRemind => 'Hatırlatıcı';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'DAHA AKILLI EBEVEYNLİK İÇİN YAPAY ZEKA DESTEKLİ BEBEK BAKIMI';

  @override
  String get splashLoading => 'YÜKLENİYOR...';

  @override
  String get toolCryAnalyzerTitle => 'Ağlama Analizcisi';

  @override
  String get toolCryAnalyzerDescription =>
      'Yapay zeka ile bebeğinizin ağlamasının ne anlama geldiğini belirleyin.';

  @override
  String get toolSleepPredictionTitle => 'Uyku Tahmini';

  @override
  String get toolSleepPredictionDescription =>
      'Yapay zeka destekli bir sonraki uyku aralığı tahmini.';

  @override
  String get toolTrackerTitle => 'Takipçi';

  @override
  String get toolTrackerDescription =>
      'Beslenme, uyku, bez, büyüme grafikleri ve özet.';

  @override
  String get toolVaccinationTitle => 'Aşı Takipçisi';

  @override
  String get toolVaccinationDescription => 'Aşı takvimi ve tamamlanma takibi.';

  @override
  String get toolDietChartTitle => 'Bebek Beslenme Tablosu';

  @override
  String get toolDietChartDescription =>
      'Yaşa uygun gıda geçişleri ve beslenme planları.';

  @override
  String get toolUsefulTipsTitle => 'Faydalı İpuçları';

  @override
  String get toolUsefulTipsDescription =>
      'Yaşa göre düzenlenmiş, kanıta dayalı ebeveynlik ipuçları.';

  @override
  String get toolMythbustersTitle => 'Efsane Avcıları';

  @override
  String get toolMythbustersDescription =>
      'Bebek bakımıyla ilgili yaygın yanlış inanışları çürütün.';

  @override
  String get toolHealthRecordsTitle => 'Sağlık Kayıtları';

  @override
  String get toolHealthRecordsDescription =>
      'Bebeğiniz için elektronik sağlık kayıtları.';

  @override
  String get toolRemindersTitle => 'Hatırlatıcılar';

  @override
  String get toolRemindersDescription =>
      'Bebek hatırlatıcılarını planlayın ve yönetin.';

  @override
  String get toolSoundsTitle => 'Sesler';

  @override
  String get toolSoundsDescription =>
      'Bebeğiniz için rahatlatıcı beyaz gürültü ve ninniler.';

  @override
  String get toolCommunityChatTitle => 'Topluluk Sohbeti';

  @override
  String get toolCommunityChatDescription =>
      'Diğer ebeveynlerle bağlantı kurun ve paylaşımda bulunun.';

  @override
  String get toolMemoriesTitle => 'Anılar';

  @override
  String get toolMemoriesDescription =>
      'Dönüm noktalarını ve değerli anları yakalayın.';

  @override
  String get toolMilestonesTitle => 'Dönüm Noktaları';

  @override
  String get toolMilestonesDescription =>
      'Her küçük adımı kutlayın (ilk gülümseme, oturma, emekleme...).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Mevcut Özellikler';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Özel Modül';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\" ile eşleşen modül bulunamadı';
  }

  @override
  String get allToolsScreenTitle => 'Tüm Araçlar';

  @override
  String get allToolsScreenSubtitle =>
      'Kısayolları ve özel\nebeveynlik özelliklerini keşfedin.';

  @override
  String get allToolsSearchHint => 'Kısayollarda ara...';

  @override
  String get allToolsUtilityTag => 'ARAÇLAR';

  @override
  String get milestonesScreenTitle => 'Dönüm Noktaları';

  @override
  String get milestonesScreenSubtitle => 'Her küçük adımı kutlayın ❤';

  @override
  String get milestoneProgressHeading => 'Dönüm Noktası İlerlemesi';

  @override
  String get milestonesHeroTitle => 'Bebeğinizin özel anlarını takip edin';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Ulaşılan dönüm noktaları';

  @override
  String get milestonesNoNeedToTypeTitle => 'Yazmanıza gerek yok!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Gerçekleştiğinde dokunmanız yeterli. Tarihi sizin için kaydedeceğiz.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '${days}g';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '${months}a ${days}g';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days günlük',
      one: '1 günlük',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks haftalık',
      one: '1 haftalık',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months aylık',
      one: '1 aylık',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years yaşında',
      one: '1 yaşında',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years yıl',
      one: '1 yıl',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months aylık',
      one: '1 aylık',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Henüz değil';

  @override
  String get milestoneMarkAsDoneButton => 'Tamamlandı olarak işaretle';

  @override
  String get milestoneFirstSmileTitle => 'İlk Gülümseme';

  @override
  String get milestoneFirstSmileSubtitle => 'İlk kez gülümseme';

  @override
  String get milestoneFirstLaughTitle => 'İlk Kahkaha';

  @override
  String get milestoneFirstLaughSubtitle => 'Sesli gülme';

  @override
  String get milestoneRollsOverTitle => 'Dönme';

  @override
  String get milestoneRollsOverSubtitle => 'Karın üstünden sırt üstüne dönme';

  @override
  String get milestoneFirstSitTitle => 'İlk Oturuş';

  @override
  String get milestoneFirstSitSubtitle => 'Desteksiz oturma';

  @override
  String get milestoneFirstCrawlTitle => 'İlk Emekleme';

  @override
  String get milestoneFirstCrawlSubtitle => 'Eller ve dizler üzerinde emekleme';

  @override
  String get milestoneFirstStandTitle => 'İlk Ayağa Kalkış';

  @override
  String get milestoneFirstStandSubtitle => 'Destekle ayakta durma';

  @override
  String get milestoneWaveByeTitle => 'El Sallama';

  @override
  String get milestoneWaveByeSubtitle => 'El sallayarak veda etme';

  @override
  String get milestoneFirstClapTitle => 'İlk Alkış';

  @override
  String get milestoneFirstClapSubtitle => 'El çırpma';

  @override
  String get milestoneFirstWordTitle => 'İlk Kelime';

  @override
  String get milestoneFirstWordSubtitle => 'İlk kelimesini söyleme';

  @override
  String get milestoneFirstStepsTitle => 'İlk Adımlar';

  @override
  String get milestoneFirstStepsSubtitle => 'Desteksiz yürüme';

  @override
  String get trackerAppBarTitle => 'Bebek Takipçisi';

  @override
  String get trackerAppBarSubtitle => 'Takip Et · Bakım · Gelişim';

  @override
  String get trackerLogsButton => 'Kayıtlar';

  @override
  String get trackerUndoButton => 'GERİ AL';

  @override
  String get trackerSectionFeed => 'BESLENME';

  @override
  String trackerCountToday(int count) {
    return 'Bugün $count';
  }

  @override
  String get trackerBreastfeedingHeading => 'Emzirme';

  @override
  String get trackerBottleSolidHeading => 'Biberon ve katı gıda';

  @override
  String get updateRequiredTitle => 'One Baby uygulamasını güncelleyin';

  @override
  String get updateRequiredBody =>
      'Bu sürüm güncel değil. One Baby kullanmaya devam etmek için lütfen güncelleyin — yalnızca bir an sürer.';

  @override
  String get updateRequiredButton => 'Şimdi güncelle';

  @override
  String get updateRequiredStoreError =>
      'Mağaza açılamadı. Lütfen Google Play’de One Baby araması yapın.';

  @override
  String get trackerBreastfeedingLeft => 'Emzirme\nSol';

  @override
  String get trackerBreastfeedingRight => 'Emzirme\nSağ';

  @override
  String get trackerTapToStop => 'Durdurmak için dokunun';

  @override
  String get trackerTapToStart => 'Başlatmak için dokunun';

  @override
  String get trackerTapToLog => 'Kaydetmek için dokunun';

  @override
  String get trackerLabelBottle => 'Biberon';

  @override
  String get trackerLabelSolidFood => 'Katı Gıda';

  @override
  String get trackerLabelSolid => 'Katı';

  @override
  String get trackerLabelDiaper => 'Bez';

  @override
  String get trackerLabelSleep => 'Uyku';

  @override
  String get trackerLabelPump => 'Sağım';

  @override
  String get trackerLabelTemperature => 'Sıcaklık';

  @override
  String get trackerPumpUppercase => 'SAĞIM';

  @override
  String get trackerPumpingInProgress => 'SAĞIM YAPILIYOR…';

  @override
  String get trackerDiaperUppercase => 'BEZ';

  @override
  String get trackerSleepUppercase => 'UYKU';

  @override
  String get trackerAwake => 'Uyanık';

  @override
  String get trackerSleepingEllipsis => 'Uyuyor...';

  @override
  String get trackerBabyIsSleepingNow => 'Bebek şu an uyuyor';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Bebek şu an uyanık';

  @override
  String get trackerStartSleepButton => 'Uykuya Başla';

  @override
  String get trackerStopSleepButton => 'Uykuya Son Ver';

  @override
  String get trackerGrowthUppercase => 'GELİŞİM';

  @override
  String get trackerGrowthMetricWeight => 'Ağırlık';

  @override
  String get trackerGrowthMetricHeight => 'Boy';

  @override
  String get trackerGrowthMetricHead => 'Baş';

  @override
  String get trackerHeadCircumference => 'Baş Çevresi';

  @override
  String get trackerLatestEntry => 'Son kayıt';

  @override
  String get trackerTemperatureUppercase => 'SICAKLIK';

  @override
  String get trackerTempStatusLow => 'Düşük';

  @override
  String get trackerTempStatusHigh => 'Yüksek';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Islak';

  @override
  String get trackerDiaperDirty => 'Kirli';

  @override
  String get trackerDiaperMixed => 'Karışık';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label kaydedildi';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Çok kısa olduğu için uyku kaydedilmedi';

  @override
  String get trackerLogSyncFailedError =>
      'Yalnızca bu cihazda kaydedildi — bağlantınızı kontrol edip tekrar senkronize etmeyi deneyin.';

  @override
  String get trackerSleepStarted => 'Uyku başladı';

  @override
  String get trackerPumpStarted => 'Sağım başladı';

  @override
  String trackerBreastSideStarted(String side) {
    return '$side göğüs başladı';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return '$side Göğüs';
  }

  @override
  String get trackerPumpSessionLabel => 'Sağım Seansı';

  @override
  String get trackerSleepStreamLabel => 'Uyku Akışı';

  @override
  String get trackerStopButton => 'DURDUR';

  @override
  String get trackerLogAFeedTitle => 'Beslenme Kaydet';

  @override
  String get trackerPickLoggingCategory => 'Bir kategori seçin';

  @override
  String get trackerStartLeft => 'Soldan Başla';

  @override
  String get trackerStartRight => 'Sağdan Başla';

  @override
  String get trackerEnterVolume => 'Miktarı girin';

  @override
  String get trackerFoodName => 'Gıda adı';

  @override
  String get trackerBottleFeedTitle => 'Biberonla Besleme';

  @override
  String get trackerHowMuchDidBabyDrink => 'Bebek ne kadar içti?';

  @override
  String get trackerCancelButton => 'İptal';

  @override
  String get trackerManualFeedTitle => 'Beslenme ekle';

  @override
  String get trackerManualFeedSubtitle =>
      'Daha önce olan bir beslenmeyi kaydet';

  @override
  String get trackerStartOrManualSubtitle => 'Bunu nasıl kaydetmek istersin?';

  @override
  String get trackerStartTimerLabel => 'Kronometreyi başlat';

  @override
  String get trackerStartTimerHint => 'Şu andan itibaren canlı takip et';

  @override
  String get trackerEnterManuallyLabel => 'Elle gir';

  @override
  String get trackerEnterManuallyHint => 'Zaten oldu — saati seç';

  @override
  String get trackerManualPumpTitle => 'Pompa ekle';

  @override
  String get trackerManualPumpSubtitle =>
      'Daha önce olan bir pompa seansını kaydet';

  @override
  String get trackerManualSleepTitle => 'Uyku ekle';

  @override
  String get trackerManualSleepSubtitle => 'Daha önce olan bir uykuyu kaydet';

  @override
  String trackerManualStartedAt(String time) {
    return '$time başladı';
  }

  @override
  String get trackerManualToday => 'Bugün';

  @override
  String get trackerManualMinutesSuffix => 'dk';

  @override
  String get trackerManualLogButton => 'Kaydet';

  @override
  String get trackerManualDurationError =>
      '1 ile 1440 dakika arasında bir süre girin';

  @override
  String get trackerSaveDataButton => 'Veriyi Kaydet';

  @override
  String get trackerEnterVolumeRangeError =>
      '1 ile 500 ml arasında bir miktar girin';

  @override
  String get trackerSolidFoodTitle => 'Katı Gıda';

  @override
  String get trackerWhatDidBabyEat => 'Bebek ne yedi?';

  @override
  String get trackerSolidFoodHint => 'Örn: Muz püresi, yulaf lapası';

  @override
  String get trackerSaveLogButton => 'Kaydı Kaydet';

  @override
  String get trackerDiaperChangeTitle => 'Bez Değişimi';

  @override
  String get trackerWhatKindWasIt => 'Ne türdü?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Sağım Seansı Tamamlandı';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Ne kadar sağdınız? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Miktarı Atla';

  @override
  String get trackerConfirmSaveButton => 'Kaydı Onayla';

  @override
  String get trackerLogGrowthTitle => 'Gelişim Kaydet';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Hangi ölçümü ekliyorsunuz?';

  @override
  String get trackerSaveButton => 'Kaydet';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$lo ile $hi $unit arasında bir $metric girin';
  }

  @override
  String get trackerLogTemperatureTitle => 'Sıcaklık Kaydet';

  @override
  String get trackerWhatsBabysTemperature => 'Bebeğin ateşi kaç?';

  @override
  String get trackerLogTemperatureButton => 'Sıcaklığı Kaydet';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo ile $hi °$unit arasında bir sıcaklık girin';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Ağlama Analizcisi';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Yapay zeka içgörüleriyle bebeğinizin ağlamasını anlayın';

  @override
  String get homeSlideCryAnalyzerButton => 'Şimdi Analiz Et';

  @override
  String get homeSlideHealthRecordTitle => 'Bebek Sağlık Kaydı';

  @override
  String get homeSlideTrackerTitle => 'Bebek Takipçisi';

  @override
  String get homeQuickToolDietChart => 'Beslenme Tablosu';

  @override
  String get homeQuickToolSounds => 'Sesler';

  @override
  String get homeQuickToolVaccination => 'Aşı';

  @override
  String get homeQuickToolCommunity => 'Topluluk';

  @override
  String get homeQuickToolMilestones => 'Dönüm Noktaları';

  @override
  String get homeQuickToolMemories => 'Anılar';

  @override
  String get homeGreetingHello => 'Merhaba,';

  @override
  String get homeDefaultBabyName => 'Bebeğiniz';

  @override
  String get homeWelcomeGreeting => 'Hoş geldiniz 👋';

  @override
  String get homeSleepPredictionTitle => 'Uyku Tahmini';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Bebeğinizin bir sonraki uyku aralığını doğrulukla tahmin edin.';

  @override
  String get homeViewSleepPredictionButton => 'Uyku Tahminini Görüntüle';

  @override
  String get homeSmartToolsSectionTitle => 'AKILLI ARAÇLAR';

  @override
  String get homeSectionViewAll => 'Tümünü Görüntüle';

  @override
  String get homeTodaysRhythmTitle => 'Bugünün Ritmi';

  @override
  String get homeTimeAxis12Am => '00:00';

  @override
  String get homeTimeAxis6Am => '06:00';

  @override
  String get homeTimeAxis12Pm => '12:00';

  @override
  String get homeTimeAxis6Pm => '18:00';

  @override
  String get homeQuickLogSectionTitle => 'HIZLI KAYIT';

  @override
  String get homeQuickLogFeedTitle => 'Beslenme';

  @override
  String get homeQuickLogSleepTitle => 'Uyku';

  @override
  String get homeQuickLogPumpTitle => 'Sağım';

  @override
  String get homeQuickLogDiaperTitle => 'Bez';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez',
      one: '1 kez',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şekerleme',
      one: '1 şekerleme',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Günün İpucu';

  @override
  String get homeOpenFullTrackerButton => 'Tam takipçiyi aç →';

  @override
  String get homeLogAFeedSheetTitle => 'Beslenme kaydet';

  @override
  String get homeFeedOptionBreastLeft => 'Emzirme — Sol';

  @override
  String get homeFeedLabelBreastLeft => 'Sol Göğüs';

  @override
  String get homeFeedOptionBreastRight => 'Emzirme — Sağ';

  @override
  String get homeFeedLabelBreastRight => 'Sağ Göğüs';

  @override
  String get homeFeedOptionBottle => 'Biberon — ml girin';

  @override
  String get homeBottleFeedSheetTitle => 'Biberonla besleme';

  @override
  String get homeFeedLabelBottle => 'Biberon';

  @override
  String get homeFeedOptionSolid => 'Katı gıda — isim girin';

  @override
  String get homeSolidFoodSheetTitle => 'Katı gıda';

  @override
  String get homeSolidFoodHint => 'Örn: Muz püresi';

  @override
  String get homeFeedLabelSolid => 'Katı';

  @override
  String get homeLogPumpingSheetTitle => 'Sağım kaydet';

  @override
  String get homePumpLabel => 'Sağım';

  @override
  String get homeLogDiaperSheetTitle => 'Bez değişimi kaydet';

  @override
  String get homeDiaperKindWet => 'Islak';

  @override
  String get homeDiaperKindDirty => 'Kirli';

  @override
  String get homeDiaperKindMixed => 'Karışık';

  @override
  String get homeDiaperLabel => 'Bez';

  @override
  String get homeAmountVolumeError => '1 ile 500 ml arasında bir miktar girin';

  @override
  String get homeGenericSaveButton => 'Kaydet';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note kaydedildi';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label kaydedildi';
  }

  @override
  String get homeTipDailyRoutine =>
      'Bebeğinizin daha hızlı uyumasına yardımcı olmak için bir uyku rutini oluşturun.';

  @override
  String get homeTipTummyTime =>
      'Uyanıkken karın üstü zaman geçirmek boyun ve omuz kaslarını güçlendirir.';

  @override
  String get homeTipHungerCues =>
      'Erken açlık belirtilerine yanıt verin; ağlamadan önce parmak emme ve aranma başlar.';

  @override
  String get homeTipDimRoom =>
      'Gece sakin ve loş bir oda, bebeğinizin gece ile gündüzü ayırt etmesine yardımcı olur.';

  @override
  String get homeTipTalkSing =>
      'Bebeğinizle sık sık konuşun ve şarkı söyleyin; bu, ilk günden itibaren dil gelişimini destekler.';

  @override
  String get homeTipBurping =>
      'Gazı azaltmak için her beslenmenin ortasında ve sonunda bebeğinizin gazını çıkarın.';

  @override
  String get homeTipWakeWindows =>
      'Uyanıklık sürelerine dikkat edin; aşırı yorulan bir bebeğin uykuya dalması daha zordur.';

  @override
  String get homeTipSkinToSkin =>
      'Ten tene temas bebeğinizi sakinleştirir ve vücut ısısını düzenlemeye yardımcı olur.';

  @override
  String get homeTipSterilise =>
      'Her beslenmeden önce biberonları sterilize edin ve ellerinizi yıkayın.';

  @override
  String get homeTipWetDiapers =>
      'Islak bezleri takip edin; günde 6 veya daha fazla ıslak bez, bebeğin iyi beslendiğini gösterir.';

  @override
  String get homeTipCereal =>
      'Pediatristiniz önermedikçe biberona asla tahıl eklemeyin.';

  @override
  String get homeTipReadDaily =>
      'Bebeğinize her gün kitap okuyun; yenidoğanlar bile sesinizin ritmini sever.';

  @override
  String get homeTipOneFoodAtATime =>
      'Her seferinde bir yeni gıda deneyin ve bir sonrakine geçmeden önce 3 gün bekleyin.';

  @override
  String get homeTipBareCrib =>
      'Güvenli uyku için beşiği boş tutun: yastık, battaniye veya oyuncak koymayın.';

  @override
  String get bottomNavHome => 'Ana Sayfa';

  @override
  String get bottomNavCry => 'Ağlama';

  @override
  String get bottomNavQuickLog => 'Hızlı Kayıt';

  @override
  String get bottomNavReminders => 'Hatırlatıcılar';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber => 'Geçerli bir 10 haneli numara girin';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Kod +91 $phone numarasına gönderildi';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Kodu girin';

  @override
  String get phoneOtpLoginTitle => 'Telefonla giriş yap';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return '+91 $phone numarasına 6 haneli bir kod gönderdik';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Numaranızı doğrulamak için size 6 haneli bir kod göndereceğiz.';

  @override
  String get phoneOtpMobileNumberHint => 'Cep telefonu numarası';

  @override
  String get phoneOtpSendCodeButton => 'Kod Gönder';

  @override
  String get phoneOtpVerifyContinueButton => 'Doğrula ve Devam Et';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds saniye içinde tekrar gönder';
  }

  @override
  String get phoneOtpResendCodeButton => 'Kodu tekrar gönder';

  @override
  String get phoneOtpChangeNumberButton => 'Numarayı değiştir';

  @override
  String get authEnterEmailFirst =>
      'Önce e-postanızı girin, ardından Şifremi unuttum\'a dokunun.';

  @override
  String get authResetLinkSentIfExists =>
      'Bu e-posta ile bir hesap varsa, bir sıfırlama bağlantısı gönderilmiştir.';

  @override
  String get authResetEmailFailed =>
      'Sıfırlama e-postası gönderilemedi. Lütfen tekrar deneyin.';

  @override
  String get authYourNameLabel => 'Adınız';

  @override
  String get authYourNameHint => 'Örn: Priya Sharma';

  @override
  String get authNameRequiredError => 'İsim gereklidir';

  @override
  String get authEmailAddressLabel => 'E-posta adresi';

  @override
  String get authEmailAddressHint => 'siz@ornek.com';

  @override
  String get authEmailRequiredError => 'E-posta gereklidir';

  @override
  String get authEmailInvalidError => 'Geçerli bir e-posta girin';

  @override
  String get authPasswordLabel => 'Şifre';

  @override
  String get authPasswordHint => 'En az 6 karakter';

  @override
  String get authPasswordRequiredError => 'Şifre gereklidir';

  @override
  String get authPasswordTooShortError => 'Şifre en az 8 karakter olmalıdır';

  @override
  String get authPasswordComplexityError =>
      'Şifre bir harf ve bir rakam içermelidir';

  @override
  String get authForgotPasswordLink => 'Şifremi unuttum?';

  @override
  String get authSignInButton => 'Giriş Yap';

  @override
  String get authSignUpButton => 'Kayıt Ol';

  @override
  String get authOrContinueWith => 'veya şununla devam et';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telefon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Hesabınız yok mu? ';

  @override
  String get authHaveAccountPrompt => 'Zaten hesabınız var mı? ';

  @override
  String get authContinueAsDemo => 'Demo olarak devam et';

  @override
  String get authGoogleSignInUnavailable =>
      'Google ile giriş yapılamıyor — yapılandırma eksik.';

  @override
  String get authGoogleSignInFailed =>
      'Google ile giriş başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get authAppleSignInFailed =>
      'Apple ile giriş başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get babyDetailsPhotoPickerError => 'Fotoğraf seçici açılamadı';

  @override
  String get babyDetailsSelectDobError =>
      'Lütfen bebeğinizin doğum tarihini seçin';

  @override
  String get babyDetailsSelectGenderError =>
      'Lütfen bebeğinizin cinsiyetini seçin';

  @override
  String get babyDetailsDefaultBabyName => 'Bebeğiniz';

  @override
  String get babyDetailsSaveError => 'Kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get babyDetailsAppBarTitle => 'Bebeğiniz hakkında bilgi verin';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Küçük olanın yolculuğunu kişiselleştirelim';

  @override
  String get babyDetailsNameLabel => 'Bebek ismi (isteğe bağlı)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Doğum tarihi';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Tarih seçin';

  @override
  String get babyDetailsGenderLabel => 'Cinsiyet';

  @override
  String get babyDetailsGenderBoy => 'Erkek';

  @override
  String get babyDetailsGenderGirl => 'Kız';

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
  String get babyDetailsDimensionsLabel => 'Boyutlar';

  @override
  String get babyDetailsOptionalTag => '(isteğe bağlı)';

  @override
  String get babyDetailsHeightLabel => 'Boy';

  @override
  String get babyDetailsWeightLabel => 'Ağırlık';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Baş çevresi';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Tüm detayları kaydet';

  @override
  String get babyDetailsSkipButton => 'Şimdilik atla';

  @override
  String get languageChooseYourLanguageTitle => 'Dilinizi Seçin';

  @override
  String get languageChangeAnytimeInSettings =>
      'Bunu Ayarlar\'dan istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get languageSearchHint => 'Dillerde ara';

  @override
  String get languageNoLanguagesFound => 'Dil bulunamadı';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Farklı anahtar kelimelerle aramayı deneyin';

  @override
  String get languageRecommendedSectionTitle => 'ÖNERİLEN';

  @override
  String get languageIndianLanguagesSectionTitle => 'HİNT DİLLERİ';

  @override
  String languageCountLanguages(int count) {
    return '$count dil';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'ÜLKE DİLLERİ';

  @override
  String languageCountCountries(int count) {
    return '$count ülke';
  }

  @override
  String get languageShowLess => 'Daha az göster';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count dil daha';
  }

  @override
  String get languageIndianLanguagesLabel => 'Hint Dilleri';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count ülke daha';
  }

  @override
  String get languageCountryLanguagesLabel => 'Ülke Dilleri';

  @override
  String get languageContinueButton => 'Devam Et';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Daha Fazla Hint Dili';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Ek Hint dilleri yakında eklenecektir!';

  @override
  String get languageMoreCountriesDialogTitle => 'Daha Fazla Ülke';

  @override
  String get languageMoreCountriesDialogBody =>
      'Ek ülkeler yakında eklenecektir!';

  @override
  String get languageOkButton => 'TAMAM';

  @override
  String get adminTabDashboard => 'Panel';

  @override
  String get adminTabUsers => 'Kullanıcılar';

  @override
  String get adminTabMessages => 'Mesajlar';

  @override
  String get adminTabPrompts => 'İstemler';

  @override
  String get adminTabSamples => 'Örnekler';

  @override
  String get adminTabTools => 'Araçlar';

  @override
  String get adminPanelTitle => 'Yönetici Paneli';

  @override
  String get adminNoAccessTitle => 'Erişim Yok';

  @override
  String get adminAccessRequiredBody => 'Yönetici erişimi gereklidir';

  @override
  String get adminStatTotalUsers => 'Toplam Kullanıcı';

  @override
  String get adminStatActiveUsers => 'Aktif Kullanıcı';

  @override
  String get adminStatMessages => 'Mesajlar';

  @override
  String get adminStatCryAnalyses => 'Ağlama Analizleri';

  @override
  String get adminStatPrompts => 'İstemler';

  @override
  String get adminStatCrySamples => 'Ağlama Örnekleri';

  @override
  String get adminDashboardHeading => 'Yönetici Paneli';

  @override
  String get adminPlatformOverviewSubtitle =>
      'One Baby Platformuna Genel Bakış';

  @override
  String get adminPlatformStatsHeading => 'Platform İstatistikleri';

  @override
  String get adminSearchUsersHint => 'Kullanıcıları ara…';

  @override
  String get adminFilterAll => 'Tümü';

  @override
  String get adminFilterAdmins => 'Yöneticiler';

  @override
  String get adminFilterUsers => 'Kullanıcılar';

  @override
  String get adminFilterBanned => 'Yasaklı';

  @override
  String get adminNoUsersFound => 'Kullanıcı bulunamadı';

  @override
  String adminErrorWithMessage(String message) {
    return 'Hata: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Kullanıcıyı Sil';

  @override
  String adminDeleteUserBody(String name) {
    return '$name silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get adminCancelButton => 'İptal';

  @override
  String get adminDeleteButton => 'Sil';

  @override
  String get adminUnknownLabel => 'Bilinmiyor';

  @override
  String get adminBadgeAdmin => 'Yönetici';

  @override
  String get adminBadgeBanned => 'Yasaklı';

  @override
  String get adminMakeAdminAction => 'Yönetici Yap';

  @override
  String get adminRemoveAdminAction => 'Yöneticiliği Kaldır';

  @override
  String get adminUnbanUserAction => 'Yasağı Kaldır';

  @override
  String get adminBanUserAction => 'Kullanıcıyı Yasakla';

  @override
  String adminSelectedCount(int count) {
    return '$count seçildi';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count mesaj';
  }

  @override
  String get adminSelectAction => 'Seç';

  @override
  String get adminNoMessages => 'Mesaj yok';

  @override
  String get adminDeleteMessageTitle => 'Mesajı Sil';

  @override
  String get adminDeleteMessageBody =>
      'Bu mesaj silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get adminDeleteMessagesTitle => 'Mesajları Sil';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count mesaj silinsin mi?';
  }

  @override
  String get adminBadgeAi => 'Yapay Zeka';

  @override
  String get adminBadgeUser => 'Kullanıcı';

  @override
  String adminPromptsCount(int count) {
    return '$count istem';
  }

  @override
  String get adminNewButton => 'Yeni';

  @override
  String get adminNoPrompts => 'İstem yok';

  @override
  String get adminEditPromptTitle => 'İstemi Düzenle';

  @override
  String get adminNewPromptTitle => 'Yeni İstem';

  @override
  String get adminNameFieldLabel => 'İsim';

  @override
  String get adminContentFieldLabel => 'İçerik';

  @override
  String get adminSaveButton => 'Kaydet';

  @override
  String get adminDeletePromptTitle => 'İstemi Sil';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get adminThisPromptFallback => 'bu istem';

  @override
  String get adminUntitledLabel => 'Başlıksız';

  @override
  String get adminBadgeActive => 'Aktif';

  @override
  String adminSamplesCount(int count) {
    return '$count örnek';
  }

  @override
  String get adminNoCrySamples => 'Ağlama örneği yok';

  @override
  String get adminEditSampleTitle => 'Örneği Düzenle';

  @override
  String get adminNewCrySampleTitle => 'Yeni Ağlama Örneği';

  @override
  String get adminLabelFieldHint => 'Etiket (örn: Açlık)';

  @override
  String get adminAudioUrlFieldLabel => 'Ses URL\'si';

  @override
  String get adminNotesFieldLabel => 'Notlar';

  @override
  String get adminDeleteSampleTitle => 'Örneği Sil';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\" silinsin mi?';
  }

  @override
  String get adminThisSampleFallback => 'bu örnek';

  @override
  String get adminToggleToolVisibilityBody =>
      'Tüm kullanıcılar için araç görünürlüğünü değiştir';

  @override
  String get adminHiddenToolsSaved => 'Gizli araçlar kaydedildi';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Gizli araçlar kaydedilemedi: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Ağlama Analizcisi';

  @override
  String get adminDefaultToolSleepTracker => 'Uyku Takipçisi';

  @override
  String get adminDefaultToolDailyTracker => 'Günlük Takipçi';

  @override
  String get adminDefaultToolVaccination => 'Aşı';

  @override
  String get adminDefaultToolReminders => 'Hatırlatıcılar';

  @override
  String get adminDefaultToolMemories => 'Anılar';

  @override
  String get adminDefaultToolCommunity => 'Topluluk';

  @override
  String get adminDefaultToolSoothingSounds => 'Rahatlatıcı Sesler';

  @override
  String get adminDefaultToolTipsAdvice => 'İpuçları ve Tavsiyeler';

  @override
  String get adminDefaultToolWaterTracker => 'Su Takipçisi';

  @override
  String get notificationsScreenTitle => 'Bildirimler';

  @override
  String get notificationsTimeJustNow => 'Az önce';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours sa önce';
  }

  @override
  String get notificationsTimeYesterday => 'Dün';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days gün önce';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks hafta önce';
  }

  @override
  String get notificationsEmptyTitle => 'Henüz bildirim yok';

  @override
  String get notificationsEmptyBody =>
      'Her şey güncel! Hatırlatıcılar, dönüm noktaları ve faydalı ipuçları hakkında sizi bilgilendireceğiz.';

  @override
  String get notificationsSetReminderButton => 'Hatırlatıcı Kur';

  @override
  String get notificationsErrorTitle => 'Bildirimler yüklenemedi';

  @override
  String get notificationsErrorBody =>
      'Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get notificationsTryAgainButton => 'Tekrar Dene';

  @override
  String get communityScreenTitle => 'Topluluk';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 ay';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 ay';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 ay';

  @override
  String get communityCategorySleep => 'Uyku';

  @override
  String get communityLoadError => 'Topluluk yüklenemedi';

  @override
  String get communityComposerHint => 'Bir şeyler yazın...';

  @override
  String get communityPostFailed => 'Gönderilemedi — tekrar deneyin';

  @override
  String get communityHideReplies => 'Yanıtları gizle';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanıtı daha görüntüle',
      one: '1 yanıtı daha görüntüle',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Ebeveyn';

  @override
  String get communityMenuDelete => 'Gönderiyi sil';

  @override
  String get communityMenuReport => 'Gönderiyi bildir';

  @override
  String get communityMenuBlock => 'Bu kullanıcıyı engelle';

  @override
  String get communityDeleteConfirmTitle => 'Bu gönderi silinsin mi?';

  @override
  String get communityReportedToast =>
      'Bildiriminiz için teşekkürler. Bu gönderiyi inceleyeceğiz.';

  @override
  String get communityBlockedToast =>
      'Artık bu kullanıcının gönderilerini görmeyeceksiniz.';

  @override
  String get communityRulesTitle => 'Topluluk kuralları';

  @override
  String get communityRulesBody =>
      'Burası ebeveynler için nazik ve destekleyici bir alandır. Paylaşım yaparak hakaret içeren, nefret söylemi barındıran, cinsel veya taciz edici içerik ya da spam paylaşmamayı kabul edersiniz. Bu kuralları ihlal eden gönderiler kaldırılır ve kuralları ihlal eden herkesi bildirebilir veya engelleyebilirsiniz.';

  @override
  String get communityRulesAgree => 'Kabul ediyorum';

  @override
  String get communityPostRejected =>
      'Gönderiniz burada izin verilmeyen ifadeler içeriyor. Lütfen düzenleyip tekrar deneyin.';

  @override
  String get communityRetryButton => 'Tekrar dene';

  @override
  String get communityEmptyState => 'Henüz gönderi yok. İlk merhabayı sen de!';

  @override
  String get searchScreenHint => 'Araçlar, ipuçları, ekranlar ara…';

  @override
  String get searchEmptyStateTitle => 'Ne arıyorsunuz?';

  @override
  String get searchEmptyStateSubtitle =>
      'Araçları, ekranları ve faydalı ipuçlarını tek bir yerden arayın.';

  @override
  String get searchSuggestionSleep => 'Uyku';

  @override
  String get searchSuggestionFeed => 'Beslenme';

  @override
  String get searchSuggestionCry => 'Ağlama';

  @override
  String get searchSuggestionVaccine => 'Aşı';

  @override
  String get searchSuggestionSounds => 'Sesler';

  @override
  String get searchSuggestionTips => 'İpuçları';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\" için sonuç bulunamadı';
  }

  @override
  String get searchNoResultsHint =>
      'Farklı anahtar kelimeler deneyin veya Tüm Araçlara göz atın.';

  @override
  String get searchBrowseAllToolsButton => 'Tüm Araçlara Göz At';

  @override
  String get searchItemCryAnalyzerTitle => 'Ağlama Analizcisi';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Bebeğinizin ağlamasının ne anlama geldiğini belirleyin';

  @override
  String get searchItemSleepTrackerTitle => 'Uyku Takipçisi';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Her uyku seansını kaydedin ve izleyin';

  @override
  String get searchItemSleepAnalysisTitle => 'Uyku Analizi';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Uyku verilerinizden grafikler ve içgörüler';

  @override
  String get searchItemSleepPredictionTitle => 'Uyku Tahmini';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Yapay zeka destekli bir sonraki uyku aralığı tahmini';

  @override
  String get searchItemFeedTrackerTitle => 'Beslenme Takipçisi';

  @override
  String get searchItemFeedTrackerSubtitle => 'Biberon, katı gıda ve su takibi';

  @override
  String get searchItemBreastfeedingTitle => 'Emzirme';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Emzirme seanslarını zamanlayın ve kaydedin';

  @override
  String get searchItemWaterTrackerTitle => 'Su Takipçisi';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Günlük su ve sıvı alımınızı izleyin';

  @override
  String get searchItemVaccinationTitle => 'Aşı';

  @override
  String get searchItemVaccinationSubtitle => 'Aşı takvimi ve takibi';

  @override
  String get searchItemDietChartTitle => 'Beslenme Tablosu';

  @override
  String get searchItemDietChartSubtitle => 'Yaşa uygun gıda geçişleri';

  @override
  String get searchItemMemoriesTitle => 'Anılar';

  @override
  String get searchItemMemoriesSubtitle =>
      'Dönüm noktalarını ve değerli anları yakalayın';

  @override
  String get searchItemSoundsTitle => 'Sesler';

  @override
  String get searchItemSoundsSubtitle =>
      'Bebeğiniz için beyaz gürültü ve ninniler';

  @override
  String get searchItemTipsHelpTitle => 'İpuçları ve Yardım';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Yaşa göre kanıta dayalı ebeveynlik ipuçları';

  @override
  String get searchItemMythBustersTitle => 'Efsane Avcıları';

  @override
  String get searchItemMythBustersSubtitle =>
      'Bebek bakımıyla ilgili yaygın yanlış inanışları çürütün';

  @override
  String get searchItemHelpfulVideosTitle => 'Faydalı Videolar';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Beslenme, uyku ve daha fazlası hakkında seçilmiş videolar';

  @override
  String get searchItemReassuranceTitle => 'Güvence';

  @override
  String get searchItemReassuranceSubtitle =>
      'İlk kez ebeveyn olanlar için nazik hatırlatıcılar';

  @override
  String get searchItemCommunityTitle => 'Topluluk';

  @override
  String get searchItemCommunitySubtitle =>
      'Diğer ebeveynlerle bağlantı kurun ve paylaşın';

  @override
  String get searchItemRemindersTitle => 'Hatırlatıcılar';

  @override
  String get searchItemRemindersSubtitle =>
      'Beslenme ve ilaçlar için özel uyarılar ayarlayın';

  @override
  String get searchItemHealthRecordsTitle => 'Sağlık Kayıtları';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Bebeğiniz için şifreli elektronik sağlık kayıtları';

  @override
  String get searchItemMilestonesTitle => 'Dönüm Noktaları';

  @override
  String get searchItemMilestonesSubtitle =>
      'Her küçük adımı kutlayın (ilk gülümseme, oturma, emekleme…)';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Hesap ayarlarınızı görüntüleyin ve güncelleyin';

  @override
  String get searchItemNotificationsTitle => 'Bildirimler';

  @override
  String get searchItemNotificationsSubtitle =>
      'Tüm son uygulama bildirimlerinizi görün';

  @override
  String get ehrCategoryAll => 'Tümü';

  @override
  String get ehrCategoryDoctorVisit => 'Doktor ziyareti';

  @override
  String get ehrCategoryPrescription => 'Reçete';

  @override
  String get ehrCategoryAllergy => 'Alerji';

  @override
  String get ehrCategoryLabResults => 'Laboratuvar sonuçları';

  @override
  String get ehrScreenTitle => 'Sağlık Kayıtları';

  @override
  String get ehrScreenSubtitle =>
      'Sağlık bilgilerinizi yönetin ve güvenle erişin';

  @override
  String get ehrAddButton => 'Ekle';

  @override
  String get ehrDataProtectedBanner => 'Verileriniz korunuyor ve şifreleniyor';

  @override
  String get ehrPrivacyFooterTitle => 'Gizliliğiniz, önceliğimizdir';

  @override
  String get ehrPrivacyFooterBody =>
      'Sağlık bilgilerinizi gizli ve güvende tutmak için endüstri standardı şifreleme kullanıyoruz.';

  @override
  String get ehrDeleteRecordTitle => 'Kayıt silinsin mi?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\" kaldırılsın mı? Bu işlem geri alınamaz.';
  }

  @override
  String get ehrDeleteButton => 'Sil';

  @override
  String get ehrAttachmentFallback => 'Ek';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Eşleşen kayıt yok';

  @override
  String get ehrNoRecordsYetTitle => 'Henüz sağlık kaydı yok';

  @override
  String get ehrTryDifferentFilterBody =>
      'Farklı bir kategori filtresi seçmeyi deneyin.';

  @override
  String get ehrEmptyStateBody =>
      'Doktor ziyaretlerini, reçeteleri, alerjileri ve laboratuvar sonuçlarını ekleyin, böylece bir sonraki randevuda elinizin altında olsunlar.';

  @override
  String get ehrAddFirstRecordButton => 'İlk kaydınızı ekleyin';

  @override
  String get ehrGalleryPermissionError =>
      'Galeri açılamadı — fotoğraf iznini kontrol edin';

  @override
  String get ehrFileTooLargeError => 'Dosya çok büyük — maksimum 5 MB';

  @override
  String get ehrPickDocumentError => 'Belge seçilemedi';

  @override
  String get ehrTitleRequiredError => 'Lütfen bir başlık ekleyin';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category için lütfen bir belge veya fotoğraf ekleyin';
  }

  @override
  String get ehrNewRecordTitle => 'Yeni sağlık kaydı';

  @override
  String get ehrEditRecordTitle => 'Kaydı düzenle';

  @override
  String get ehrTitleFieldLabel => 'Başlık';

  @override
  String get ehrTitleFieldHint => 'Örn: Pediatrik kontrol';

  @override
  String get ehrCategoryFieldLabel => 'Kategori';

  @override
  String get ehrDateFieldLabel => 'Tarih';

  @override
  String get ehrDetailsFieldLabel => 'Detaylar';

  @override
  String get ehrDetailsFieldHint => 'Notlar, dozaj, doktor adı vb.';

  @override
  String get ehrAttachmentRequiredLabel => 'Ek (gerekli)';

  @override
  String get ehrAttachmentOptionalLabel => 'Ek (isteğe bağlı)';

  @override
  String get ehrAttachedFileFallback => 'Ekli dosya';

  @override
  String get ehrPhotoButton => 'Fotoğraf';

  @override
  String get ehrDocumentButton => 'Belge';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Bir ağlama kaydedin ve saniyeler içinde yapay zeka destekli içgörüler alın.';

  @override
  String get cryAnalyzerConsentTitle => 'Yapay Zeka Destekli Ağlama Analizi';

  @override
  String get cryAnalyzerConsentBody =>
      'Kısa bir ses klibi kaydedip, ağlamayı analiz etmek için OpenAI kullanan güvenli sunucumuza gönderiyoruz.\n\n• Ses bellekte işlenir ve asla kaydedilmez\n• Sadece sonuç (örn: \"Aç\") geçmişinizde tutulur\n• Geçmiş kayıtlarını istediğiniz zaman silebilirsiniz';

  @override
  String get cryAnalyzerConsentCancelButton => 'İptal';

  @override
  String get cryAnalyzerConsentContinueButton => 'Devam Et';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Beslenme kaydedildi ✓';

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
      'Bebeğinizi besleyin; alışık olduğu gibi emzirin ya da biberon verin.';

  @override
  String get cryStepsHungry2 =>
      'Ağzıyla meme arama veya elini emme gibi açlık işaretlerini takip edin.';

  @override
  String get cryStepsHungry3 =>
      'Beslemenin ortasında ve sonunda bebeğinizin gazını çıkarın.';

  @override
  String get cryStepsSleepy1 => 'Işıkları kısın ve odayı sakin, sessiz tutun.';

  @override
  String get cryStepsSleepy2 => 'Bebeğinize sarılın ve hafifçe sallayın.';

  @override
  String get cryStepsSleepy3 =>
      'Bebeğiniz uykulu ama henüz uyanıkken onu sırtüstü yatırın.';

  @override
  String get cryStepsPain1 =>
      'Bezini kontrol edin; ıslak ya da kirliyse değiştirin.';

  @override
  String get cryStepsPain2 =>
      'Gazını çıkarmak için bebeğinizi dik tutun ya da karnına nazikçe masaj yapın.';

  @override
  String get cryStepsPain3 =>
      'Çok sıcak ya da soğuk olmadığından ve kıyafetlerinin sıkmadığından emin olun.';

  @override
  String get cryStepsAttention1 => 'Bebeğinizi kucağınıza alın ve yakın tutun.';

  @override
  String get cryStepsAttention2 =>
      'Yumuşak sesle konuşun ya da şarkı söyleyin, şefkatle gözlerine bakın.';

  @override
  String get cryStepsAttention3 =>
      'Ortam kalabalık ya da gürültülüyse daha sakin bir odaya geçin.';

  @override
  String get cryStepsUncertain1 =>
      'Bebeğinizi yakın tutun ve nazikçe sakinleştirin.';

  @override
  String get cryStepsUncertain2 =>
      'Temel şeyleri kontrol edin: bez, son beslenme ve vücut ısısı.';

  @override
  String get cryStepsUncertain3 =>
      'Ağlama bebeğiniz için olağan dışı geliyorsa çocuk doktorunuzu arayın.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Mikrofon erişimi kapalı. Ağlamayı kaydetmek için Ayarlar\'dan etkinleştirin.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Mikrofon izni gereklidir.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Kayıt başlatılamadı. Lütfen tekrar deneyin.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Çok kısaydı. En az birkaç saniyelik ağlama kaydedin.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Ağlama duyamadım — bebeğinize yaklaşın ve tekrar deneyin.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Ağlama analiz edilirken bir sorun oluştu. Lütfen tekrar deneyin.';

  @override
  String get cryAnalyzerGenericError =>
      'Bir sorun oluştu. Lütfen tekrar deneyin.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Analiz ediliyor…';

  @override
  String get cryAnalyzerTapToRecord => 'Kaydetmek için Dokunun';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed sn / $max sn';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Bebeğinizi daha iyi anlamanıza yardımcı olmak için buradayız.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Özel';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Verileriniz güvende ve korunur';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Güvenilir';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Ebeveynler tarafından kullanılır ve sevilir';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'Bugün $count analiz hakkınız kaldı';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Son analizler';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· %$percent EMİN';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'EN İYİ TAHMİN $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BEBEK $confidenceSuffix GİBİ GÖRÜNÜYOR';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Ağlama emin olmak için yeterince net değildi — bunu bir başlangıç noktası olarak kabul edin ve içgüdülerinize güvenin.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Şu da olabilir: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Bu ağlama devam ederse veya bebeğiniz için alışılmadık gelirse, içgüdülerinize güvenin ve pediatristinizle iletişime geçin.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Şimdi ne yapmalı';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton =>
      'Takip eden beslenmeyi kaydet';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Takipçide uykuya başla';

  @override
  String get cryAnalyzerFeedbackThanks => 'Geri bildiriminiz için teşekkürler!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Bu doğru muydu?';

  @override
  String get cryAnalyzerListenAgainButton => 'Tekrar dinle';

  @override
  String get cryAnalyzerDoneButton => 'Tamam';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Bu bir rehberdir, tıbbi teşhis değildir. · Bugün $count kaldı';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Bu bir rehberdir, tıbbi teşhis değildir.';

  @override
  String get cryAnalyzerTryAgainButton => 'Tekrar Dene';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Ayarları Aç';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'az önce';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours sa önce';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days gün önce';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Son beslenme:';

  @override
  String get memoriesScreenTitle => 'Anılar';

  @override
  String get memoriesScreenSubtitle => 'Her küçük anı yaşatın ⭐';

  @override
  String get memoriesAddMemoryButton => 'Anı Ekle';

  @override
  String get memoriesDeleteConfirmTitle => 'Anı silinsin mi?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\" kaldırılsın mı? Bu işlem geri alınamaz.';
  }

  @override
  String get memoriesCancelButton => 'İptal';

  @override
  String get memoriesDeleteButton => 'Sil';

  @override
  String get memoriesDeletedToast => 'Anı silindi';

  @override
  String get memoriesDeleteFailedToast => 'Anı silinemedi';

  @override
  String get memoriesSavedToast => 'Anı başarıyla kaydedildi!';

  @override
  String get memoriesSaveFailedToast =>
      'Kaydedilemedi — bağlantınızı kontrol edin ve tekrar deneyin';

  @override
  String get memoriesRetryButton => 'Tekrar Dene';

  @override
  String get memoriesNoMemoriesYet =>
      'Henüz anı yakalanmadı. Başlamak için aşağıya dokunun!';

  @override
  String get memoriesGalleryPermissionError =>
      'Galeri açılamadı — fotoğraf iznini kontrol edin';

  @override
  String get memoriesTakePhoto => 'Fotoğraf çek';

  @override
  String get memoriesChooseFromGallery => 'Galeriden seç';

  @override
  String get memoriesCameraError =>
      'Kamera açılamadı. Bunun yerine galeriden bir fotoğraf seçebilirsiniz.';

  @override
  String get memoriesTitleRequiredError =>
      'Lütfen bu anı için bir başlık ekleyin';

  @override
  String get memoriesAddNewMemoryTitle => 'Yeni Anı Ekle';

  @override
  String get memoriesTapToAddPhoto => 'Fotoğraf eklemek için dokunun';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Fotoğraflar hesabınızla güvenli bir şekilde saklanır ve sadece sizin tarafınızdan görülebilir. Hassas bilgiler içeren fotoğraflardan kaçının.';

  @override
  String get memoriesTitleFieldLabel => 'Başlık *';

  @override
  String get memoriesTitleFieldHint => 'Örn: İlk gülümseme, ilk adımlar…';

  @override
  String get memoriesNoteFieldLabel => 'Not (isteğe bağlı)';

  @override
  String get memoriesNoteFieldHint => 'Bu özel anı tanımlayın…';

  @override
  String get memoriesSaveMemoryButton => 'Anıyı Kaydet';

  @override
  String get memoriesEmptyTitle => 'İlk anınızı ekleyin';

  @override
  String get memoriesEmptyBody =>
      'Fotoğraf veya video eklemek için\nyukarıdaki + düğmesine dokunun.';

  @override
  String get memoriesFeaturePrivateTitle => 'Özel ve Güvenli';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Anılarınızı sadece siz görebilirsiniz.';

  @override
  String get memoriesFeatureBackupTitle => 'Otomatik Yedekleme';

  @override
  String get memoriesFeatureBackupSubtitle => 'Anılarınız bizimle güvende.';

  @override
  String get memoriesFeatureTimelineTitle => 'Anılar Zaman Çizelgesi';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Bebeğinizin gün gün büyümesini izleyin.';

  @override
  String get memoriesSafeFooterTitle => 'Anılarınız güvende';

  @override
  String get memoriesSafeFooterBody =>
      'Anılarınızı gizli ve güvende tutuyoruz.';

  @override
  String get userProfileUpdatedSuccess => 'Profil başarıyla güncellendi!';

  @override
  String get userProfileEditTitle => 'Profili Düzenle';

  @override
  String get userProfileTapToChangePhoto =>
      'Fotoğrafı değiştirmek için dokunun';

  @override
  String get userProfileDisplayNameLabel => 'Görünen Ad';

  @override
  String get userProfileYourNameHint => 'Adınız';

  @override
  String get userProfileEmailLabel => 'E-posta';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Değişiklikleri Kaydet';

  @override
  String get userProfileEmptyNameError => 'Görünen ad boş olamaz';

  @override
  String get userProfileSaveFailedError =>
      'Profil kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Önce bebek detaylarını ayarlayın';

  @override
  String get profilePhotoUpdated => 'Fotoğraf güncellendi';

  @override
  String get profilePhotoUpdateFailed => 'Fotoğraf güncellenemedi';

  @override
  String get profileMetricWeight => 'Ağırlık';

  @override
  String get profileMetricHeight => 'Boy';

  @override
  String get profileMetricHeadCircumference => 'Baş Çevresi';

  @override
  String get profileWeightHint => 'Örn: 5.2';

  @override
  String get profileHeightHint => 'Örn: 62.0';

  @override
  String get profileHeadHint => 'Örn: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric Güncelle';
  }

  @override
  String get profileSignOutTitle => 'Çıkış yap';

  @override
  String get profileSignOutConfirmBody => 'Emin misiniz?';

  @override
  String get profileSignOutButton => 'Çıkış yap';

  @override
  String get profileWeightLabel => 'AĞIRLIK';

  @override
  String get profileHeightLabel => 'BOY';

  @override
  String get profileHeadCircLabel => 'BAŞ ÇEV.';

  @override
  String get profileEditBabyDetails => 'Bebek detaylarını düzenle';

  @override
  String get profileEditBabyDetailsSubtitle => 'İsim, doğum günü, ölçümler';

  @override
  String get profileNotifications => 'Bildirimler';

  @override
  String get profileNotificationsSubtitle => 'Uyarılar ve sesler';

  @override
  String get profileLanguage => 'Dil';

  @override
  String get profileLanguageSubtitle => 'Türkçe';

  @override
  String get profileSettings => 'Ayarlar';

  @override
  String get profileSettingsSubtitle => 'Genel tercihler';

  @override
  String get addReminderScreenTitle => 'Hatırlatıcı Ekle';

  @override
  String get addReminderScreenSubtitle => 'Ne eklemek istersiniz?';

  @override
  String get addReminderCategoryMedicineTitle => 'İlaç';

  @override
  String get addReminderCategoryMedicineSubtitle =>
      'İlaç hatırlatıcıları kurun';

  @override
  String get addReminderCategoryFeedTitle => 'Beslenme';

  @override
  String get addReminderCategoryFeedSubtitle =>
      'Beslenme hatırlatıcıları kurun';

  @override
  String get addReminderCategorySleepTitle => 'Uyku';

  @override
  String get addReminderCategorySleepSubtitle =>
      'Uyku zamanı hatırlatıcıları kurun';

  @override
  String get addReminderCategoryDoctorTitle => 'Doktor Randevusu';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Doktor ziyareti hatırlatıcıları kurun';

  @override
  String get addReminderCategoryCustomTitle => 'Özel';

  @override
  String get addReminderCategoryCustomSubtitle =>
      'Özel bir hatırlatıcı oluşturun';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Özel Hatırlatıcı';

  @override
  String get addReminderDialogTitle => 'Hatırlatıcı Ekle';

  @override
  String get addReminderScheduleTitleLabel => 'Hatırlatıcı Başlığı';

  @override
  String get addReminderTitleRequiredError => 'Başlık gereklidir';

  @override
  String get addReminderDateLabel => 'Tarih';

  @override
  String get addReminderTimeLabel => 'Saat';

  @override
  String get addReminderCustomNoteLabel => 'Özel Not (İsteğe bağlı)';

  @override
  String get addReminderCustomNoteHint => 'Yemekten sonra ilaç verin';

  @override
  String get addReminderRepeatLabel => 'Tekrar';

  @override
  String get addReminderRepeatScheduleLabel => 'Tekrar programı';

  @override
  String get addReminderRepeatTypeLabel => 'Tekrar türü';

  @override
  String get addReminderRepeatNever => 'Asla';

  @override
  String get addReminderRepeatDaily => 'Günlük';

  @override
  String get addReminderRepeatWeekly => 'Haftalık';

  @override
  String get addReminderRepeatMonthly => 'Aylık';

  @override
  String get addReminderSaveButton => 'Hatırlatıcıyı Kaydet';

  @override
  String get addReminderPastTimeError =>
      'O saat geçti — gelecek bir saat seçin';

  @override
  String get addReminderSavedMessage => 'Hatırlatıcı kaydedildi';

  @override
  String get addReminderSaveFailedError =>
      'Hatırlatıcı kaydedilemedi — bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get settingsScreenTitle => 'Ayarlar';

  @override
  String get settingsAppBarSubtitle =>
      'Düzenleri, tercihleri ve hesapları yapılandırın.';

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get settingsDarkModeLabel => 'Karanlık Mod';

  @override
  String get settingsDarkModeSubtitle =>
      'Düşük ışıklı ortamlarda göz yorgunluğunu azaltın.';

  @override
  String get settingsDarkModeOnToast => 'Karanlık mod açık';

  @override
  String get settingsDarkModeOffToast => 'Karanlık mod kapalı';

  @override
  String get settingsSectionLanguageRegion => 'Dil ve Bölge';

  @override
  String get settingsAppLanguageLabel => 'Uygulama Dili';

  @override
  String get settingsAppLanguageSubtitle =>
      'Yerelleştirmeyi ve bölgesel formatları değiştirin.';

  @override
  String get settingsSectionPreferences => 'Tercihler';

  @override
  String get settingsNotificationsLabel => 'Bildirimler';

  @override
  String get settingsNotificationsSubtitle =>
      'Dönüm noktaları ve güncellemeleri alın.';

  @override
  String get settingsMetricUnitsLabel => 'Metrik Birimler';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Takip detaylarını (kg / cm) olarak görüntüleyin.';

  @override
  String get settingsSectionAboutApp => 'Uygulama Hakkında';

  @override
  String get settingsAppVersionLabel => 'Uygulama Sürümü';

  @override
  String get settingsAppVersionSubtitle => 'Mevcut yapı sürümü takibi.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Gizlilik Politikası';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Bebeğinizin verilerini nasıl işliyoruz.';

  @override
  String get settingsTermsOfUseLabel => 'Kullanım Şartları';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Kabul edilebilir kullanım sözleşmesi.';

  @override
  String get settingsSectionDangerZone => 'Tehlike Bölgesi';

  @override
  String get settingsLogoutLabel => 'Çıkış Yap';

  @override
  String get settingsLogoutSubtitle => 'Bu cihazdan çıkış yap';

  @override
  String get settingsDeleteAccountLabel => 'Hesabı Sil';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Hesap detaylarını ve eşleşen kayıtları kalıcı olarak kaldır.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url açılamadı';
  }

  @override
  String get settingsLogoutDialogTitle => 'Çıkış Yap';

  @override
  String get settingsLogoutDialogBody =>
      'Çıkış yapmak istediğinize emin misiniz?';

  @override
  String get settingsLogoutButton => 'Çıkış Yap';

  @override
  String get settingsCancelButton => 'İptal';

  @override
  String get settingsDeleteAccountDialogTitle => 'Hesabı Sil';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Bu işlem hesabınızı ve tüm verilerinizi kalıcı olarak silecektir. Bu işlem geri alınamaz.';

  @override
  String get settingsDeleteButton => 'Sil';

  @override
  String get settingsDeleteAccountFailedError =>
      'Hesap silinemedi. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Şifrenizi onaylayın';

  @override
  String get settingsWrongPasswordError =>
      'Şifre hatalı. Lütfen tekrar deneyin.';

  @override
  String get settingsConfirmPasswordBody =>
      'Hesabınızı kalıcı olarak silmek için hesap şifrenizi girin.';

  @override
  String get settingsPasswordFieldHint => 'Şifre';

  @override
  String get settingsOptionsLabel => 'Seçenekler';

  @override
  String get logsScreenTitle => 'Kayıtlar';

  @override
  String get logsScreenSubtitle => 'Bebeğinizin tüm günlük kayıtları';

  @override
  String get logsCalendarTab => 'Takvim';

  @override
  String get logsWeeklyTab => 'Haftalık';

  @override
  String get logsSummaryFeeding => 'Beslenme';

  @override
  String get logsSummaryMore => 'Daha fazla';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/gün';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}s ${minutes}dk/gün';
  }

  @override
  String get logsDailyLogsHeading => 'Günlük Kayıtlar';

  @override
  String get logsSevenDaysLabel => '7 gün';

  @override
  String get logsTodayBadge => 'Bugün';

  @override
  String get logsAmLabel => 'ÖÖ';

  @override
  String get logsPmLabel => 'ÖS';

  @override
  String get logsKindDiaperChange => 'Bez Değişimi';

  @override
  String get logsKindFeedingBottle => 'Beslenme (Biberon)';

  @override
  String get logsKindSolidFood => 'Katı Gıda';

  @override
  String get logsKindBreastfeedingLeft => 'Emzirme (Sol)';

  @override
  String get logsKindBreastfeedingRight => 'Emzirme (Sağ)';

  @override
  String get logsEditFailedError =>
      'Kayıt güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get logsEditSavedMessage => 'Saat güncellendi';

  @override
  String get logsDeleteConfirmTitle => 'Bu kayıt silinsin mi?';

  @override
  String get logsDeleteConfirmBody =>
      'Bu kayıt kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get logsDeleteConfirmAction => 'Sil';

  @override
  String get logsDeleteFailedError =>
      'Kayıt silinemedi. Lütfen tekrar deneyin.';

  @override
  String get logsKindGrowth => 'Büyüme';

  @override
  String get logsKindGeneric => 'Kayıt';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}s ${minutes}dk';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}dk';
  }

  @override
  String get logsAddNewLogButton => 'Yeni Kayıt Ekle';

  @override
  String get logsEmptyStateForDay => 'Bu gün için henüz kayıt yok';

  @override
  String get sleepTrackerTitle => 'Uyku Takipçisi';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Her bebeğin uyku aralığını\nkaydedin ve izleyin.';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time saatinde başladı';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Kaydediliyor...';

  @override
  String get sleepTrackerStopTracking => 'Takibi Durdur';

  @override
  String get sleepTrackerStartLogging => 'Uyku Kaydını Başlat';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Uyku kaydedildi: ${minutes}dk';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Uyku kaydedilemedi — bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Bugün toplam takip edilen uyku';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Kayıt';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Bugünün Uyku Geçmişi';

  @override
  String get sleepTrackerNoEntriesToday => 'Bugün uyku kaydı yok';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Veri senkronizasyon hattı yüklenirken hata oluştu';

  @override
  String get sleepAnalysisTitle => 'Uyku Analizi';

  @override
  String get sleepAnalysisSubtitle => 'Bebeğinizin uyku düzenini takip edin';

  @override
  String get sleepAnalysisEmptyTitle => 'Henüz uyku verisi yok';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Düzeninizi görmek için bir şekerleme kaydedin';

  @override
  String get sleepAnalysisPerDayTitle => 'Günlük Uyku';

  @override
  String get sleepAnalysisLast7Days => 'Son 7 gün';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Günlük Döküm';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Uyku düzeninizi takip edin';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Ort/Gün';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Toplam Şekerleme';

  @override
  String get sleepAnalysisLongestLabel => 'En Uzun';

  @override
  String get sleepAnalysisTodayLabel => 'Bugün';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şekerleme',
      one: '1 şekerleme',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Senkronize edilmiş hatırlatıcı yok';

  @override
  String get remindersSyncErrorBody =>
      'Hala hatırlatıcı ekleyebilirsiniz — oluşturmak için + düğmesine dokunun.';

  @override
  String get remindersRetryButton => 'Tekrar Dene';

  @override
  String get remindersAddReminderButton => 'Hatırlatıcı ekle';

  @override
  String get remindersNextReminderLabel => 'Sıradaki Hatırlatıcı';

  @override
  String get remindersCouldNotMarkDone => 'Tamamlandı olarak işaretlenemedi';

  @override
  String get remindersDoneButton => 'Tamam';

  @override
  String get remindersTodaySectionTitle => 'Bugün';

  @override
  String get remindersEmptyStateTitle => 'Henüz hatırlatıcı yok';

  @override
  String get remindersEmptyStateBody =>
      'Beslenme, uyku, ilaç ve doktor ziyaretleri ekleyin';

  @override
  String get remindersAddFirstReminderButton => 'İlk hatırlatıcınızı ekleyin';

  @override
  String get remindersCouldNotUpdate => 'Hatırlatıcı güncellenemedi';

  @override
  String get remindersUpcomingScheduleHeading => 'Yaklaşan Program';

  @override
  String get remindersCompletedTasksHeading => 'Tamamlanan görevler';

  @override
  String get remindersDeleteDialogTitle => 'Hatırlatıcı silinsin mi?';

  @override
  String get remindersDeleteButton => 'Sil';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Bugün • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Yarın • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Bebek Beslenme Tablosu';

  @override
  String get dietChartAppBarSubtitle => 'Her aşama için sağlıklı öğünler';

  @override
  String get dietChartStage0To4Label => '0–4 ay';

  @override
  String get dietChartStage0To4Title => 'Sadece süt';

  @override
  String get dietChartStage0To4Feed1 => 'İsteğe bağlı anne sütü';

  @override
  String get dietChartStage0To4Feed2 => 'İsteğe bağlı mama';

  @override
  String get dietChartStage0To4Feed3 => '24 saatte 8 ila 12 kez besleme';

  @override
  String get dietChartStage0To4Tip =>
      'Yenidoğanların mideleri küçüktür. Sık besleme büyümelerine ve tok kalmalarına yardımcı olur.';

  @override
  String get dietChartStage4To6Label => '4–6 ay';

  @override
  String get dietChartStage4To6Title => 'Katı gıda hazırlığına dikkat';

  @override
  String get dietChartStage4To6Feed1 =>
      'Anne sütü veya mama ana gıda olmaya devam eder';

  @override
  String get dietChartStage4To6Feed2 =>
      'Tek bileşenli gıdalar tanıtmaya başlayabilirsiniz';

  @override
  String get dietChartStage4To6Feed3 => 'Günde 1-2 kez küçük miktarlar sunun';

  @override
  String get dietChartStage4To6AvoidCereals => 'Hazırlıktan önce tahıllar';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'İnek sütü';

  @override
  String get dietChartStage4To6Tip =>
      'İşaretleri arayın: iyi baş kontrolü, destekle oturma, gıdaya ilgi gösterme.';

  @override
  String get dietChartStage6To8Label => '6–8 ay';

  @override
  String get dietChartStage6To8Title => 'İlk gıdalara başla';

  @override
  String get dietChartStage6To8Feed1 =>
      'Püre haline getirilmiş meyve ve sebzeler';

  @override
  String get dietChartStage6To8Feed2 =>
      'Bakliyat veya tahıl gibi demir açısından zengin gıdalar';

  @override
  String get dietChartStage6To8Feed3 => 'Anne sütü veya mamaya devam edin';

  @override
  String get dietChartStage6To8Tip =>
      'Her seferinde bir gıda tanıtın ve bir sonrakini denemeden önce 3 gün bekleyin.';

  @override
  String get dietChartStage8To12Label => '8–12 ay';

  @override
  String get dietChartStage8To12Title => 'Parmak gıdalar';

  @override
  String get dietChartStage8To12Feed1 => 'Yumuşak parmak gıdalar';

  @override
  String get dietChartStage8To12Feed2 => 'Yumurta, yoğurt, peynir';

  @override
  String get dietChartStage8To12Feed3 => 'Baharat içermeyen aile yemekleri';

  @override
  String get dietChartStage8To12Tip =>
      'Motor becerilerini geliştirmek için kendi kendine beslenmeyi teşvik edin.';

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
  String get dietChartAvoidWater => 'Su';

  @override
  String get dietChartAvoidJuice => 'Meyve suyu';

  @override
  String get dietChartAvoidSolids => 'Katılar';

  @override
  String get dietChartAvoidHoney => 'Bal';

  @override
  String get dietChartAvoidSalt => 'Tuz';

  @override
  String get dietChartAvoidSugar => 'Şeker';

  @override
  String get dietChartAvoidWholeNuts => 'Bütün kuruyemişler';

  @override
  String get dietChartAvoidPopcorn => 'Patlamış mısır';

  @override
  String get dietChartAvoidWholeGrapes => 'Bütün üzümler';

  @override
  String get dietChartAvoidHardFoods => 'Sert gıdalar';

  @override
  String get dietChartMealPlannerTitle => 'Öğün Planlayıcı';

  @override
  String get dietChartMealPlannerSubtitle => 'Öğünleri ve beslenmeyi planlayın';

  @override
  String get dietChartToggleDaily => 'Günlük';

  @override
  String get dietChartToggleWeekly => 'Haftalık';

  @override
  String get dietChartColumnTime => 'Saat';

  @override
  String get dietChartColumnMeal => 'Öğün';

  @override
  String get dietChartColumnFood => 'Gıda';

  @override
  String get dietChartColumnQuantity => 'Miktar';

  @override
  String get dietChartColumnAction => 'Eylem';

  @override
  String get dietChartAddMealButton => 'Öğün Ekle';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Kahvaltı';

  @override
  String get dietChartMealSnack => 'Atıştırmalık';

  @override
  String get dietChartMealLunch => 'Öğle Yemeği';

  @override
  String get dietChartMealDinner => 'Akşam Yemeği';

  @override
  String get dietChartFoodBananaPuree => 'Muz Püresi';

  @override
  String get dietChartFoodApplePuree => 'Elma Püresi';

  @override
  String get dietChartFoodRiceCereal => 'Pirinç Tahılı';

  @override
  String get dietChartFoodPearPuree => 'Armut Püresi';

  @override
  String get dietChartFoodMashedVegetables => 'Püre Sebzeler';

  @override
  String get dietChartQty2Tbsp => '2 yemek kaşığı';

  @override
  String get dietChartQty3Tbsp => '3 yemek kaşığı';

  @override
  String get dietChartAddMealTitle => 'Öğün ekle';

  @override
  String get dietChartEditMealTitle => 'Öğünü düzenle';

  @override
  String get dietChartTimeFieldLabel => 'Saat (örn: 09:00)';

  @override
  String get dietChartMealFieldLabel => 'Öğün (örn: Atıştırmalık)';

  @override
  String get dietChartFoodFieldLabel => 'Gıda';

  @override
  String get dietChartQuantityFieldLabel => 'Miktar';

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
      'Renkli bant, DSÖ Çocuk Büyüme Standartları’na (2006) göre 15. ile 85. persentil arasını gösterir — bebeklerin çoğu bu aralıktadır. Bu bir takip aracıdır, tanı değildir — bebeğinizin büyümesi konusunda en iyi rehber çocuk doktorunuzdur.';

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
  String get dietChartDefaultMealName => 'Öğün';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal kaldırıldı — $food';
  }

  @override
  String get dietChartUndoButton => 'Geri Al';

  @override
  String get dietChartNowBadge => 'ŞİMDİ';

  @override
  String get dietChartWhatToFeedLabel => 'Ne yedirmeli';

  @override
  String get dietChartAvoidLabel => 'Kaçınmalı';

  @override
  String get dietChartUniqueBabyTitle => 'Her bebek benzersizdir';

  @override
  String get dietChartUniqueBabyBody =>
      'Bebeğinizin işaretlerini takip edin ve pediatristinize danışın.';

  @override
  String get soundsAppBarTitle => 'Sesler ve Ninniler';

  @override
  String get soundsAppBarSubtitle => 'Bebeğinizi sakinleştirin. Nazikçe.';

  @override
  String get soundsTabAllSounds => 'Tüm Sesler';

  @override
  String get soundsTabFavorites => 'Favoriler';

  @override
  String get soundsNoFavoritesYet => 'Henüz favori eklenmedi.';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name çalınamadı';
  }

  @override
  String get soundsAmbientAudioLabel => 'Ortam Sesi';

  @override
  String get soundsSleepTimerLabel => 'Uyku Zamanlayıcısı';

  @override
  String get soundsSleepChipOff => 'Kapalı';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}dk';
  }

  @override
  String get soundsStopButton => 'Durdur';

  @override
  String get soundNameAbcdSong => 'ABCD Şarkısı';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Brahms Ninnisi';

  @override
  String get soundNameCalmingRain => 'Sakinleştirici Yağmur';

  @override
  String get soundNameHeadShoulders => 'Baş, Omuzlar';

  @override
  String get soundNameHeartbeat => 'Kalp Atışı';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Mırıldanma';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'Düşük Pembe Gürültü';

  @override
  String get soundNameLullaby => 'Ninni';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Ali Baba\'nın Bir Çiftliği Var';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Huzurlu Yağmur';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Yumuşak Kahverengi Gürültü';

  @override
  String get soundNameSoftLullabySpanish => 'Yumuşak Ninni (İspanyolca)';

  @override
  String get soundNameSoothingOceanWaves => 'Sakinleştirici Okyanus Dalgaları';

  @override
  String get soundNameTheForestIsDreaming => 'Orman Rüya Görüyor';

  @override
  String get soundNameTwinkleTwinkle => 'Dandini Dandini Dastana';

  @override
  String get soundNameWheelsOnTheBus => 'Otobüsün Tekerlekleri';

  @override
  String get soundNameWhiteNoise => 'Beyaz Gürültü';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Çok kısa olduğu için uyku kaydedilmedi';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Uyku kaydedildi · ${minutes}dk';
  }

  @override
  String get sleepPredictionPm => 'ÖS';

  @override
  String get sleepPredictionAm => 'ÖÖ';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time saatinde başladı';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'aralık geçti — şimdi uyku teklif edin';

  @override
  String get sleepPredictionSleepingNowLabel => 'ŞU AN UYUYOR';

  @override
  String get sleepPredictionBedtimeLabel => 'UYKU ZAMANI';

  @override
  String get sleepPredictionNextNapLabel => 'SIRADAKİ ŞEKERLEME';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}dk';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes dk içinde';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'En iyi aralık: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Uyku Programı';

  @override
  String get sleepPredictionLearningEllipsis => 'Öğreniliyor…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '%$confidence güven';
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
      'Bu bir yönlendirmedir, tıbbi tavsiye değildir. Her bebek farklıdır — bebeğinizin işaretlerini izleyin ve uykuyla ilgili endişeleriniz için çocuk doktorunuza danışın.';

  @override
  String get sleepConfidenceHighBadge => 'Yüksek güven';

  @override
  String get sleepConfidenceMediumBadge => 'Orta güven';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Sonraki uyku aralığı: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Uyku vakti: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Uyku vakti yaklaşıyor 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Gece uykusu yaklaşıyor 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Bebeğinizin uyku aralığı yaklaşık $time civarında başlıyor — sakinleşmeye başlayın.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Uyuyor ${minutes}dk 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window dk uyanıklık süresi (kişiselleştirilmiş)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window dk uyanıklık süresi';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Son uyanış';

  @override
  String get sleepPredictionCompletedLabel => 'Tamamlandı';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Uyku Zamanı';

  @override
  String get sleepPredictionNextNapTileTitle => 'Sıradaki şekerleme';

  @override
  String get sleepPredictionNowLabel => 'Şimdi';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes dk içinde';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Takip eden şekerleme';

  @override
  String get sleepPredictionEstimatedLabel => 'Tahmini';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Şimdilik yaş normlarına göre — 3-5 gün şekerleme kaydedin, bu tahmin bebeğinize göre kişiselleşecektir.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Bunu hava durumu tahmini gibi düşünün — ayrıca uyku belirtilerine dikkat edin: göz ovuşturma, esneme, dalıp gitme.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Uyanıklık Süresi';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Uyuyor — uyanıklık zamanlayıcısı duraklatıldı';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed dk / $window dk';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bebek uyuyor — uyandığında aşağıdan Durdur\'a dokunun';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Uyanıklık süresini takip etmeye başlamak için bir uyku kaydedin';

  @override
  String get sleepPredictionStatusOvertired =>
      'Aralık geçti — bebek aşırı yorulmuş olabilir';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Bebek yakında uykusu gelebilir';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Bebek rahat bir şekilde uyanık olmalı';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Bugünün Zaman Çizelgesi';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Bugün henüz uyku kaydedilmedi — zaman çizelgenizi oluşturmak için bir şekerleme başlatın.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Şekerleme $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Uyanık';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Sıradaki Şekerleme (Tahmini)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Esneme, göz ovuşturma ve huzursuzluğa dikkat edin — asıl sinyal saat değil, bebektir.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Doğruluğu artırmak için daha fazla şekerleme kaydedin';

  @override
  String get sleepPredictionLogASleepButton => 'Uyku Kaydet';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Uyuyor ${minutes}dk — durdurmak ve kaydetmek için dokunun';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Şimdi uykuya başla';

  @override
  String get sleepPredictionSomethingWentWrong => 'Bir sorun oluştu';

  @override
  String get bfScreenTitle => 'Emzirme';

  @override
  String get bfSessionInProgress => 'Seans devam ediyor...';

  @override
  String get bfTrackNursingSessions => 'Emzirme seanslarını takip edin.';

  @override
  String get bfLogAndStopButton => 'Kaydet ve Durdur';

  @override
  String get bfStartSessionButton => 'Seansı Başlat';

  @override
  String get bfSelectSideLabel => 'Taraf Seçin';

  @override
  String get bfSideLeft => 'Sol';

  @override
  String get bfSideRight => 'Sağ';

  @override
  String get bfSideBoth => 'Her ikisi';

  @override
  String get bfAddNotesHint => 'Not ekleyin...';

  @override
  String get bfTodaysSessionsHeading => 'Bugünün Seansları';

  @override
  String bfSideLabel(String side) {
    return '$side Taraf';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes dk';
  }

  @override
  String get bfErrorLoading => 'Yükleme hatası';

  @override
  String get bfSaveError =>
      'Kaydedilemedi — bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get mythBustersTitle => 'Efsane Avcıları';

  @override
  String get mythBustersSubtitle =>
      'Gerçeği ortaya çıkarmak için bir efsaneye dokunun.';

  @override
  String get mythBustersMythBadge => 'EFSANE';

  @override
  String get mythBustersFactBadge => 'GERÇEK';

  @override
  String get mythCategoryFeeding => 'Beslenme';

  @override
  String get mythCategoryCrying => 'Ağlama';

  @override
  String get mythCategorySleep => 'Uyku';

  @override
  String get mythCategoryHealth => 'Sağlık';

  @override
  String get mythCategoryDevelopment => 'Gelişim';

  @override
  String get mythBuster1Myth =>
      'Bebeklere kolik için veya tat için bal verilmelidir.';

  @override
  String get mythBuster1Fact =>
      '12 aydan küçük bebeklere ASLA bal verilmemelidir. Bebek botulizmine neden olan Clostridium botulinum sporları içerebilir. Bebeğin bağırsakları spor çimlenmesini yetişkinler gibi engelleyemez.';

  @override
  String get mythBuster2Myth =>
      'Su vermek, özellikle sıcak havalarda bebeğin susuz kalmamasına yardımcı olur.';

  @override
  String get mythBuster2Fact =>
      '6 aydan küçük bebekler tüm hidrasyonu %87-88\'i su olan anne sütü veya mamadan alır. Ekstra su vermek kandaki sodyumu seyreltir (hiponatremi) ve nöbetlere neden olabilir. Ayrıca süt alımını azaltır.';

  @override
  String get mythBuster3Myth =>
      'Mama ile beslenen bebekler anne sütü alanlardan daha uzun ve iyi uyur.';

  @override
  String get mythBuster3Fact =>
      'Araştırmalar, mama ile beslenen bebeklerin erken dönemde biraz daha uzun uyuyabildiğini ancak bunun daha iyi genel uyku sonuçlarına dönüşmediğini gösteriyor. Anne sütü alan bebekler daha sık uyanır çünkü anne sütü daha hızlı sindirilir — bu biyolojik olarak normal ve koruyucudur.';

  @override
  String get mythBuster4Myth =>
      'Bebeğinizin doğuştan ağlamasına izin vermek bağımsızlığı öğretir.';

  @override
  String get mythBuster4Fact =>
      'Yenidoğanlar 4-6 aydan önce kendi kendilerini sakinleştiremezler. Bebek ağlamalarına hemen yanıt vermek güvenli bağlanma ve duygusal düzenleme oluşturur. Araştırmalar, bebeklik döneminde duyarlı ebeveynliğin bağımlı çocuklar YARATMADIĞINI gösteriyor.';

  @override
  String get mythBuster5Myth => 'Bebeğiniz ağlıyorsa, mutlaka açtır.';

  @override
  String get mythBuster5Fact =>
      'Açlık, bebeklerin ağlamasının sadece bir nedenidir. Diğerleri arasında aşırı yorgunluk, aşırı uyarılma, gaz, sıcaklık rahatsızlığı, ıslak bez, temas ihtiyacı veya ağrı bulunur. Her beslemeden önce bir kontrol listesi kullanmak aşırı beslemeyi önler.';

  @override
  String get mythBuster6Myth => 'Bebekler 3 ayda gece boyunca uyumalıdır.';

  @override
  String get mythBuster6Fact =>
      'Gece uyanması, ilk yıl ve sonrasında bebekler için biyolojik olarak normaldir. Sık uyanma emzirmeyi destekler, ebeveynlerin bebeği kontrol etmesini sağlar ve SIDS\'e karşı koruyucu olabilir. \"Gece boyunca uyumak\" kültürel bir tanımdır, gelişimsel bir dönüm noktası değildir.';

  @override
  String get mythBuster7Myth =>
      'Yatmadan önce ılık bir banyo bebeğinizi her zaman uyutur.';

  @override
  String get mythBuster7Fact =>
      'Banyo, bazı bebeklerde uykuyu teşvik eden ancak diğerlerini uyarabilen vücut ısısında bir yükselmeye ve ardından hızlı bir düşüşe neden olur. Bebeğinizi gözlemleyin — eğer banyolar onları enerjik yapıyorsa, banyo zamanını sabaha alın.';

  @override
  String get mythBuster8Myth => 'Diş çıkarma yüksek ateş ve ishale neden olur.';

  @override
  String get mythBuster8Fact =>
      'Diş çıkarma hafif salya, diş eti ağrısı ve hafif sıcaklık artışına (38°C altı) neden olabilir. 38°C üzerindeki ateş ve ishal diş çıkarmadan kaynaklanmaz — enfeksiyonu gösterir ve tıbbi değerlendirme gerektirir.';

  @override
  String get mythBuster9Myth =>
      'Bebeğin gözlerine veya çevresine sürme (kajal) sürmek geleneksel ve güvenlidir.';

  @override
  String get mythBuster9Fact =>
      'Ticari sürme, göz mukozası ve cilt yoluyla doğrudan emilen kurşun içerir. Kurşun maruziyeti geri dönüşü olmayan nörolojik hasara ve gelişimsel gecikmelere neden olur. Bebek için hiçbir kurşun miktarı güvenli değildir.';

  @override
  String get mythBuster10Myth =>
      'Yürüteçler bebeklerin daha hızlı yürümesine yardımcı olur.';

  @override
  String get mythBuster10Fact =>
      'Birden fazla çalışma, yürüteçlerin yürümeyi 3-4 haftaya kadar GECİKTİRDİĞİNİ göstermektedir. Bebeklerin bağımsız yürümek için gereken çekirdek ve bacak gücünü geliştirmeden hareket etmelerine izin verirler. Ayrıca merdiven düşme yaralanmalarının önde gelen nedenidir.';

  @override
  String get mythBuster11Myth =>
      'Bebeği iki dile maruz bırakmak kafalarını karıştırır ve konuşmayı geciktirir.';

  @override
  String get mythBuster11Fact =>
      'Araştırmalar, iki dilli maruziyetin dil gecikmesine neden olmadığını tutarlı bir şekilde göstermektedir. İki dilli bebekler dilleri kısaca karıştırabilir (kod değiştirme), bu bir kafa karışıklığı değil, yetkinlik işaretidir.';

  @override
  String get mythBuster12Myth =>
      'Bebeğe yağ ile masaj yapmak uzuvları uzatır ve güçlendirir.';

  @override
  String get mythBuster12Fact =>
      'Hindistan cevizi veya susam yağı ile nazik bebek masajı bağ kurma, cilt hidrasyonu ve kilo alımı için faydalıdır. Ancak uzuvları zorla germek veya bükmek kırıklara, eklem yaralanmalarına ve ağrıya neden olabilir. Masaj her zaman nazik olmalıdır.';

  @override
  String get mythBuster13Myth =>
      'Kolostrum (ilk kalın sarı süt) kirlidir ve atılmalıdır.';

  @override
  String get mythBuster13Fact =>
      'Kolostrum, bir bebeğin hayatındaki en değerli besindir — genellikle \"sıvı altın\" olarak adlandırılır. Antikorlar, protein ve beyaz kan hücreleri ile doludur. Atılması, bebeği ilk aşılamasından mahrum bırakır.';

  @override
  String get mythBuster14Myth =>
      'Yenidoğana şekerli su, ballı su veya janam ghutti vermek sağlıklı bir gelenektir.';

  @override
  String get mythBuster14Fact =>
      'Anne sütünden önceki her şey enfeksiyon riskini artırır, emzirmeye müdahale eder ve tehlikeli kan şekeri dalgalanmalarına neden olabilir. WHO ve IAP, ilk 6 ay boyunca anne sütü (veya reçeteli mama) dışında hiçbir şey önermemektedir.';

  @override
  String get mythBuster15Myth =>
      'Katı gıdalara erken başlamak bebeğin gece boyunca uyumasına yardımcı olur.';

  @override
  String get mythBuster15Fact =>
      'Kontrollü çalışmalar, 6 aydan önce tahıl veya katı gıda eklemenin gece uykusunu iyileştirmediğini göstermektedir — gece uyanması sadece açlıktan değil, gelişimden kaynaklanır. Erken katı gıdalar mide rahatsızlığı ve alerji riskini artırır.';

  @override
  String get mythBuster16Myth =>
      'Bebeğin kafasını tıraş etmek saçın daha kalın ve güçlü çıkmasını sağlar.';

  @override
  String get mythBuster16Fact =>
      'Saç kalınlığı genetik ve cilt altındaki foliküller tarafından belirlenir — tıraş etmek bunu değiştiremez. Yenidoğan saçı doğal olarak dökülür ve ilk yıl içinde yenilenir. Tıraşın gelecekteki saç kalitesi üzerinde hiçbir etkisi yoktur.';

  @override
  String get mythBuster17Myth =>
      'Ateşi olan bir bebek \"terlemesi için\" sıcak tutulmalıdır.';

  @override
  String get mythBuster17Fact =>
      'Ateşli bir bebeği sarmak ısıyı hapseder ve sıcaklığı yükseltir — bebeklerde tehlikelidir. Ateşli bir bebeği hafif giydirin, odayı rahat tutun, ekstra besleme sunun ve doktor onaylı parasetamol dozajı kullanın.';

  @override
  String get mythBuster18Myth => 'Pudra bebeği kuru tutar ve pişiği önler.';

  @override
  String get mythBuster18Fact =>
      'Solunan pudra parçacıkları bebek akciğerlerine ciddi şekilde zarar verebilir ve pudra pişiği önlemede pek işe yaramaz. Pediatrik rehberlik artık pudralardan tamamen kaçınılmasını önermektedir. Pişik önleme için hızlı değişim ve çinko oksit bariyer kremi kullanın.';

  @override
  String get mythBuster19Myth => 'Bebeğinizi çok fazla tutmak onları şımartır.';

  @override
  String get mythBuster19Fact =>
      'Bir bebeği temasla şımartamazsınız. İlk aylarda duyarlı tutma, stres hormonlarını düşürür, beyin gelişimini destekler, beslenmeyi iyileştirir ve güvenli bağlanma oluşturur.';

  @override
  String get mythBuster20Myth =>
      'Bebeğin kucağınızda durmasına veya zıplamasına izin vermek bacakların eğri olmasına neden olur.';

  @override
  String get mythBuster20Fact =>
      'Bacakların hafif eğriliği tüm bebeklerde normaldir ve 2-3 yaşlarında doğal olarak düzelir. Destekli ayakta durma ve zıplama kemikleri bükmez — bacak kaslarını güçlendirir ve motor gelişimin sağlıklı bir parçasıdır.';

  @override
  String get historyScreenTitle => 'Geçmiş';

  @override
  String get historyScreenSubtitle => 'Takip edilen tüm aktiviteleriniz';

  @override
  String get historyDateToday => 'Bugün';

  @override
  String get historyDateYesterday => 'Dün';

  @override
  String get historyNoEntriesYet => 'Henüz kayıt yok';

  @override
  String get historyStartTrackingPrompt =>
      'Burada aktivite görmek için takibe başlayın';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Geçmiş yüklenemedi';

  @override
  String get historyRetryButton => 'Tekrar Dene';

  @override
  String get historyTypeFeed => 'Beslenme';

  @override
  String get historyTypeBreastfeed => 'Emzirme';

  @override
  String get historyTypeBreastLeft => 'Göğüs (L)';

  @override
  String get historyTypeBreastRight => 'Göğüs (R)';

  @override
  String get historyTypeBottle => 'Biberon';

  @override
  String get historyTypeSolidFood => 'Katı Gıda';

  @override
  String get historyTypePump => 'Sağım';

  @override
  String get historyTypeDiaper => 'Bez';

  @override
  String get historyTypeSleep => 'Uyku';

  @override
  String get historyTypeWater => 'Su';

  @override
  String get historyTypeTemperature => 'Sıcaklık';

  @override
  String get historyTypeGrowth => 'Gelişim';

  @override
  String get historyTypeActivity => 'Aktivite';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml biberon';
  }

  @override
  String get historyDefaultSolidFood => 'Katı gıda';

  @override
  String get historyLeftSide => 'Sol taraf';

  @override
  String get historyRightSide => 'Sağ taraf';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml sağıldı';
  }

  @override
  String get historyPumped => 'Sağıldı';

  @override
  String historySideLabel(String side) {
    return 'Taraf $side';
  }

  @override
  String get historySleepSession => 'Uyku seansı';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}s ${minutes}dk';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '${minutes}dk';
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
    return '$celsius°C — Ateş';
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
  String get helpTipsAppBarTitle => 'Yardım ve İpuçları';

  @override
  String get helpTipsAppBarSubtitle => 'İlk 12 ay için nazik rehberlik.';

  @override
  String get helpTipsSearchHint => 'İpuçlarında ara...';

  @override
  String get helpTipsCategoryAll => 'Tümü';

  @override
  String get helpTipsCategoryFeeding => 'Beslenme';

  @override
  String get helpTipsCategorySleep => 'Uyku';

  @override
  String get helpTipsCategoryCrying => 'Ağlama';

  @override
  String get helpTipsCategoryGrowth => 'Gelişim';

  @override
  String get helpTipsCategoryCare => 'Bakım';

  @override
  String get helpTipsMostPopularSectionTitle => 'En Popüler';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Uyku Temelleri';

  @override
  String get helpTipsViewAllLink => 'Tümünü Görüntüle ›';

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
      'Sadece genel rehberlik — her zaman pediatristinizin tavsiyesine uyun.';

  @override
  String get helpTipsCard1Title => 'Beslenme Zamanı ve Ne Yedirmeli';

  @override
  String get helpTipsCard1Subtitle =>
      '0-12 ay arası dönüm noktasına dayalı beslenme.';

  @override
  String get helpTipsCard1Point1 =>
      '0-6 ay: sadece anne sütü veya mama — su, meyve suyu veya katı gıdaya gerek yok.';

  @override
  String get helpTipsCard1Point2 =>
      'Yenidoğanlar günde 8-12 kez beslenir; saate göre değil, isteğe göre besleyin.';

  @override
  String get helpTipsCard1Point3 =>
      '6 ay civarı: bebek destekle oturduğunda ve gıdaya ilgi gösterdiğinde katı gıdaya başlayın.';

  @override
  String get helpTipsCard1Point4 =>
      'İlk gıdalar: zenginleştirilmiş tahıl, mercimek, püre sebzeler gibi demir açısından zengin püreler.';

  @override
  String get helpTipsCard1Point5 =>
      '6-9 ay: süt beslemelerinin yanında günde 2-3 küçük katı öğün.';

  @override
  String get helpTipsCard1Point6 =>
      '9-12 ay: yumuşak parmak gıdalar; beceri kazanmak için bebeğin kendi kendine beslenmesine izin verin.';

  @override
  String get helpTipsCard1Point7 =>
      '1 yaşından önce baldan ve bebek mamasına eklenen tuz veya şekerden kaçının.';

  @override
  String get helpTipsCard2Title => 'Alerjiler ve Alerjen Gıdalar';

  @override
  String get helpTipsCard2Subtitle =>
      'Fıstık, yumurta, süt ürünlerini güvenle tanıtma.';

  @override
  String get helpTipsCard2Point1 =>
      'Alerjenleri (fıstık, yumurta, süt, buğday, balık) ~6 aydan itibaren birer birer tanıtın.';

  @override
  String get helpTipsCard2Point2 =>
      'Erken tanıtım koruyucudur — geciktirmek alerjiyi önlemez.';

  @override
  String get helpTipsCard2Point3 =>
      'Gün içinde reaksiyonları izleyebilmek için sabah küçük bir miktar sunun.';

  @override
  String get helpTipsCard2Point4 =>
      'Başka bir yeni alerjen eklemeden önce 2-3 gün bekleyin.';

  @override
  String get helpTipsCard2Point5 =>
      'Hafif reaksiyon belirtileri: ağız çevresinde döküntü, kurdeşen, kusma — doktorunuzu arayın.';

  @override
  String get helpTipsCard2Point6 =>
      'Nefes almada zorluk, yüz/dil şişmesi = acil durum, hemen yardım alın.';

  @override
  String get helpTipsCard2Point7 =>
      'Toleransı korumak için tolere edilen alerjenleri düzenli olarak sunmaya devam edin.';

  @override
  String get helpTipsCard3Title => 'Emzirme Yardımı';

  @override
  String get helpTipsCard3Subtitle =>
      'Kavrama, süt üretimi, sağma, sütten kesme.';

  @override
  String get helpTipsCard3Point1 =>
      'İyi bir kavrama: bebeğin ağzı geniş açık, çene memeye değiyor, üst dudağın üzerinde daha fazla areola görünür.';

  @override
  String get helpTipsCard3Point2 =>
      'Besleme acı verici olmamalıdır — kalıcı ağrı genellikle sığ bir kavramayı gösterir.';

  @override
  String get helpTipsCard3Point3 =>
      'Üretim isteğe bağlı çalışır: bebek ne kadar çok beslenirse (veya siz sağarsanız), o kadar çok süt üretirsiniz.';

  @override
  String get helpTipsCard3Point4 =>
      'Akşamları ve büyüme ataklarında küme beslenmesi bekleyin — bu normaldir, düşük süt üretimi değildir.';

  @override
  String get helpTipsCard3Point5 =>
      'Yeterli ıslak bez (5. günden sonra günde 6+) bebeğin yeterince aldığının en iyi işaretidir.';

  @override
  String get helpTipsCard3Point6 =>
      'Sağılmış sütü saklayın: ~4 saat oda sıcaklığı, 4 gün buzdolabı, 6 ay dondurucu.';

  @override
  String get helpTipsCard3Point7 =>
      'Kademeli olarak sütten kesin — şişmeyi önlemek için birkaç günde bir beslemeyi bırakın.';

  @override
  String get helpTipsCard4Title => 'Mama ile Besleme';

  @override
  String get helpTipsCard4Subtitle =>
      'Seçme, karıştırma, saklama, biberonla besleme.';

  @override
  String get helpTipsCard4Point1 =>
      'Bebeğinize uygun herhangi bir demir takviyeli bebek maması iyidir — pahalı olması daha iyi olduğu anlamına gelmez.';

  @override
  String get helpTipsCard4Point2 =>
      'Her zaman kutunun tam su-toz oranına uyun; asla seyreltmeyin veya yoğunlaştırmayın.';

  @override
  String get helpTipsCard4Point3 =>
      'Güvenli su kullanın; küçük bebekler için önerilen yerlerde suyu kaynatıp soğutun.';

  @override
  String get helpTipsCard4Point4 =>
      'Besleme başladıktan sonra 1 saatten fazla oda sıcaklığında kalan mamayı atın.';

  @override
  String get helpTipsCard4Point5 =>
      'Hazırlanmış biberonlar buzdolabında 24 saate kadar saklanabilir — asla iki kez ısıtmayın.';

  @override
  String get helpTipsCard4Point6 =>
      'Biberonla beslemeyi deneyin: bebeği dik tutun, biberonu yatay tutun, bebeğin duraklamasına izin verin.';

  @override
  String get helpTipsCard4Point7 =>
      'Marka değiştirmek huzursuzluğu nadiren düzeltir — değiştirmeden önce doktorunuzla konuşun.';

  @override
  String get helpTipsCard5Title => 'Uyku – Programlar ve Güvenli Uyku';

  @override
  String get helpTipsCard5Subtitle =>
      'Yaşa göre saatler, şekerlemeler, gece uyanması, güvenli uyku ABC\'leri.';

  @override
  String get helpTipsCard5Point1 =>
      'Güvenli uyku ABC: Yalnız, Sırtüstü, Beşikte — her uyku, her zaman.';

  @override
  String get helpTipsCard5Point2 =>
      'Beşiği boş tutun: ilk yıl yastık, battaniye, kenar koruyucu veya yumuşak oyuncak yok.';

  @override
  String get helpTipsCard5Point3 =>
      'Yenidoğanlar kısa sürelerle 14-17 saat uyur; 6 ayda çoğu daha uzun geceler yapar.';

  @override
  String get helpTipsCard5Point4 =>
      'Saate değil, uyanıklık sürelerine bakın — aşırı yorulan bir bebek uykuyla daha çok savaşır.';

  @override
  String get helpTipsCard5Point5 =>
      'Kısa, tutarlı bir uyku rutini (banyo, besleme, şarkı) uykunun geldiğini işaret eder.';

  @override
  String get helpTipsCard5Point6 =>
      'Gece uyanmaları ilk yıl boyunca normaldir — kademeli olarak azalırlar.';

  @override
  String get helpTipsCard5Point7 =>
      'En az ilk 6 ay oda paylaşımı (yatak paylaşımı değil) yapın.';

  @override
  String get helpTipsCard6Title => 'Ağlamaları Anlamak';

  @override
  String get helpTipsCard6Subtitle =>
      'Ağlama türleri ve nasıl sakinleştirilir.';

  @override
  String get helpTipsCard6Point1 =>
      'Açlık ağlamaları ritmiktir ve artar; ağrı ağlamaları ani ve tizdir.';

  @override
  String get helpTipsCard6Point2 =>
      'Kontrol listesini çalıştırın: aç → bez → yorgun → çok sıcak/soğuk → konfor ihtiyacı.';

  @override
  String get helpTipsCard6Point3 =>
      '5 S yöntemi çoğu bebeği sakinleştirir: kundak, yan tutuş, pışpış, sallama, emme.';

  @override
  String get helpTipsCard6Point4 =>
      'Akşam \"cadı saati\" ağlaması 6 hafta civarında zirve yapar ve 3-4 ayda hafifler.';

  @override
  String get helpTipsCard6Point5 =>
      'Kolik = sağlıklı bir bebekte haftada 3+ gün, 3+ saat ağlama — geçer, sizin hatanız değildir.';

  @override
  String get helpTipsCard6Point6 =>
      'Bebeği güvenli bir yere bırakıp 5 dakikalık bir mola vermek sorun değildir.';

  @override
  String get helpTipsCard6Point7 =>
      'Ağlama sesi alışılmadık, zayıf veya ateşle birlikte mi? Pediatristinizle iletişime geçin.';

  @override
  String get helpTipsCard7Title => 'Gelişim Dönüm Noktaları';

  @override
  String get helpTipsCard7Subtitle => 'Ağırlık, boy, baş çevresi hedefleri.';

  @override
  String get helpTipsCard7Point1 =>
      'Çoğu bebek doğum ağırlığını 2 haftada geri kazanır ve ~5 ayda ikiye katlar.';

  @override
  String get helpTipsCard7Point2 =>
      'KENDİ büyüme eğrilerini takip etmek, herhangi bir tek sayıdan daha önemlidir.';

  @override
  String get helpTipsCard7Point3 =>
      'Her kontrolde ağırlık, boy ve baş çevresini takip edin.';

  @override
  String get helpTipsCard7Point4 =>
      'Büyük sıçramalar büyüme ataklarında olur: ~3 hafta, 6 hafta, 3 ay, 6 ay.';

  @override
  String get helpTipsCard7Point5 =>
      'Dönüm noktası aralıkları geniştir — 6-11 ay arası emeklemek normaldir.';

  @override
  String get helpTipsCard7Point6 =>
      'Eğriyi zaman içinde görmek için ölçümleri Takipçiye kaydedin.';

  @override
  String get helpTipsCard7Point7 =>
      'İki persentil çizgisi yukarı veya aşağı mı geçiyor? Doktorunuzla tartışmaya değer.';

  @override
  String get helpTipsCard8Title => 'Diş Çıkarma';

  @override
  String get helpTipsCard8Subtitle =>
      'Belirtiler, rahatlatma ve diş çıkarma OLMAYAN durumlar.';

  @override
  String get helpTipsCard8Point1 =>
      'İlk diş genellikle 4-10 ay arasında görünür (büyük normal aralık).';

  @override
  String get helpTipsCard8Point2 =>
      'Gerçek belirtiler: salya, her şeyi çiğneme, şişmiş diş etleri, hafif huzursuzluk.';

  @override
  String get helpTipsCard8Point3 =>
      'Diş çıkarma DEĞİLDİR: yüksek ateş, ishal, döküntü — bunlar için doktora görünün.';

  @override
  String get helpTipsCard8Point4 =>
      'Soğutulmuş (dondurulmamış) bir diş kaşıyıcı veya çiğnemek için temiz soğuk bir bezle rahatlatın.';

  @override
  String get helpTipsCard8Point5 =>
      'Diş çıkarma jellerinden/kolyelerinden kaçının — gerçek riskler taşırlar ve çok az faydaları vardır.';

  @override
  String get helpTipsCard8Point6 =>
      'İlk dişten itibaren pirinç tanesi kadar florürlü diş macunu ile fırçalamaya başlayın.';

  @override
  String get helpTipsCard9Title => 'Banyo ve Cilt Bakımı';

  @override
  String get helpTipsCard9Subtitle => 'Banyo sıklığı, göbek bakımı, kuru cilt.';

  @override
  String get helpTipsCard9Point1 =>
      'Genç bebekler için haftada 2-3 banyo yeterlidir — günlük banyolar cildi kurutur.';

  @override
  String get helpTipsCard9Point2 =>
      'Göbek bağı düşene kadar (1-3 hafta) sünger banyosu yaptırın; göbeği kuru tutun.';

  @override
  String get helpTipsCard9Point3 =>
      'Su sıcaklığı ~37-38°C — her zaman önce bileğinizle veya dirseğinizle test edin.';

  @override
  String get helpTipsCard9Point4 =>
      'Bebeği suda asla bir an bile yalnız bırakmayın.';

  @override
  String get helpTipsCard9Point5 =>
      'Banyolardan sonra kokusuz nemlendirici, kuru veya pullu cilde yardımcı olur.';

  @override
  String get helpTipsCard9Point6 =>
      'Bebek aknesi ve hafif konak normaldir ve kendiliğinden geçer.';

  @override
  String get helpTipsCard10Title => 'Bez Değiştirme Temelleri';

  @override
  String get helpTipsCard10Subtitle =>
      'Değişim sıklığı, pişik önleme ve bakım.';

  @override
  String get helpTipsCard10Point1 =>
      'Yenidoğan haftalarında günde 6-10 bez değişimi bekleyin.';

  @override
  String get helpTipsCard10Point2 =>
      'Her kakadan sonra hemen değiştirin; gece, kirlenmedikçe beslenme zamanı değişimi yeterlidir.';

  @override
  String get helpTipsCard10Point3 =>
      'Pişiği önleyin: hemen değiştirin, kurulayın ve günlük bezsiz zaman tanıyın.';

  @override
  String get helpTipsCard10Point4 =>
      'Kızarıklığın ilk belirtisinde kalın bir çinko oksit bariyer kremi en iyi sonucu verir.';

  @override
  String get helpTipsCard10Point5 =>
      'Parlak kırmızı, kabarcıklı veya 3+ gün süren döküntü doktor kontrolü gerektirir.';

  @override
  String get helpTipsCard10Point6 =>
      'Özellikle kızlar için önden arkaya silin.';

  @override
  String get helpTipsCard11Title => 'Karın Üstü Zaman ve Oyun';

  @override
  String get helpTipsCard11Subtitle =>
      'Güçlü boyunlar ve mutlu beyinler oluşturma.';

  @override
  String get helpTipsCard11Point1 =>
      'İlk günden itibaren karın üstü zamana başlayın: 2-3 dakika, günde birkaç kez, her zaman uyanık ve izleniyor.';

  @override
  String get helpTipsCard11Point2 =>
      '2-3 ayda günde toplam 15-30 dakikaya kadar çıkın.';

  @override
  String get helpTipsCard11Point3 =>
      'Bebek nefret mi ediyor? Göğüs göğüse karın üstü zamanı veya kolların altına rulo havlu koymayı deneyin.';

  @override
  String get helpTipsCard11Point4 =>
      'Bebeğinizle konuşmak, şarkı söylemek ve okumak en iyi beyin geliştirici \"oyuncaktır\".';

  @override
  String get helpTipsCard11Point5 =>
      'Yüksek kontrastlı desenler yenidoğanları büyüler; basit ev eşyaları süslü oyuncakları yener.';

  @override
  String get helpTipsCard11Point6 =>
      '18 aydan önce ekran süresi yok (aileyle görüntülü görüşmeler iyidir).';

  @override
  String get helpTipsCard12Title => 'Doktoru Ne Zaman Aramalı';

  @override
  String get helpTipsCard12Subtitle =>
      'Her ebeveynin bilmesi gereken kırmızı bayraklar.';

  @override
  String get helpTipsCard12Point1 =>
      '3 ayın altında ateş ≥ 38°C (100.4°F): hemen arayın — gece veya gündüz.';

  @override
  String get helpTipsCard12Point2 =>
      'Nefes almada zorluk, mavi dudaklar veya her nefeste inleme = acil durum.';

  @override
  String get helpTipsCard12Point3 =>
      'Dehidrasyon belirtileri: daha az ıslak bez, gözyaşı yok, çökmüş bıngıldak.';

  @override
  String get helpTipsCard12Point4 =>
      'Arka arkaya birkaç beslemede beslenmiyor veya her şeyi kusuyor (özellikle yeşil kusma).';

  @override
  String get helpTipsCard12Point5 =>
      'Olağandışı gevşeklik, uyanmakta zorluk veya teselli edilemez tiz bir ağlama.';

  @override
  String get helpTipsCard12Point6 =>
      'Bir bardakla bastırıldığında solmayan döküntü.';

  @override
  String get helpTipsCard12Point7 =>
      'İçgüdünüze güvenin — bebeğinizi en iyi siz tanırsınız; doktoru \"rahatsız etmek\" diye bir şey yoktur.';

  @override
  String get helpfulVideosScreenTitle => 'Faydalı Videolar';

  @override
  String get helpfulVideosSubtitle =>
      'Yeni ebeveynler için seçilmiş YouTube konuları';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTube\'da izle';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'YouTube açılamadı. Yüklü mü?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Bağlantı platformuna bağlanılamadı.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Emzirme';

  @override
  String get helpfulVideosGoodLatchTitle => 'İyi Bir Kavrama Nasıl Sağlanır';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Meme ağrısını önleyen ve verimli süt transferini sağlayan derin bir kavrama elde etmek için adım adım kılavuz.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Anne Sütünü Artırma';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Emzirme sıklığı ve pozisyonlama dahil süt üretimini artırmak için kanıta dayalı ipuçları.';

  @override
  String get helpfulVideosPositionsTitle => 'Emzirme Pozisyonları';

  @override
  String get helpfulVideosPositionsDescription =>
      'Beşik tutuşu, çapraz beşik, futbol tutuşu ve yan yatış — sizin için en rahat pozisyonu bulun.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Anne Sütünü Sağma ve Saklama';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Göğüs pompasını etkili bir şekilde nasıl kullanacağınız ve sağılmış süt için güvenli saklama kuralları.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Bebek Masajı';

  @override
  String get helpfulVideosIndianMassageTitle => 'Yağ ile Hint Bebek Masajı';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Hindistan cevizi veya susam yağı kullanılarak yapılan geleneksel maalish tekniği — bağ kurmayı, büyümeyi ve uykuyu destekler.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Kolik Rahatlaması için Bebek Masajı';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Bebeklerde gaz ve kolik ağrısını hafifletmeye yardımcı olan nazik karın masajı hareketleri.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Tüm Vücut Bebek Masajı Rutini';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Yenidoğanlar ve küçük bebekler için baştan ayağa tam bir masaj rutini — güvenli ve rahatlatıcı.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Uyku Eğitimi';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'Uyku Rutini Oluşturma';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Bebeğinizin beynine uyku zamanını işaret eden tutarlı, sakinleştirici bir uyku rutini nasıl oluşturulur.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Güvenli Uyku Kuralları (SIDS Önleme)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'AAP güvenli uyku önerileri — sırtüstü uyku, sert yüzey, oda paylaşımı ve daha fazlası.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Uyanıklık Sürelerini Anlamak';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Aşırı yorgunluğu ve gece uyanmasını önlemek için şekerlemeleri yaşa uygun uyanıklık sürelerine göre nasıl zamanlayacağınız.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Nazik Uyku Eğitimi Yöntemleri';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Ferber yöntemi, kademeli yöntem ve ağlatmayan yaklaşımlara genel bakış — artıları, eksileri ve nasıl seçileceği.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Ağlamayı Sakinleştirme';

  @override
  String get helpfulVideosFiveSTitle => 'Harvey Karp\'ın 5 S Yöntemi';

  @override
  String get helpfulVideosFiveSDescription =>
      'Kundak, Yan/Karın, Pışpış, Sallama, Emme — huzursuz bir yenidoğanı hızlıca sakinleştirmek için kanıtlanmış yöntem.';

  @override
  String get helpfulVideosSwaddleTitle => 'Yenidoğan Nasıl Kundaklanır';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Bebeği gevşemeden rahat, güvenli ve daha uzun süre uyuyan doğru kundaklama tekniği.';

  @override
  String get helpfulVideosColicTitle => 'Koliği Anlamak';

  @override
  String get helpfulVideosColicDescription =>
      'Kolik nedir, nedenleri nelerdir ve yoğun ağlamayı azaltmaya yardımcı olabilecek kanıta dayalı stratejiler.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'Ağlamayı Sakinleştirmek için Bebek Taşıma';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Bebek taşımanın ağlamayı nasıl azalttığı, gelişimi nasıl desteklediği ve ellerinizi nasıl serbest bıraktığı.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'İlk Gıdalar';

  @override
  String get helpfulVideosStartingSolidsTitle => '6 Ayda Katı Gıdaya Başlama';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Katı gıdaya hazır olma belirtileri, ilk ne sunulmalı ve yeni tatlar nasıl güvenle tanıtılır.';

  @override
  String get helpfulVideosBlwTitle =>
      'Bebek Önderliğinde Sütten Kesme Kılavuzu';

  @override
  String get helpfulVideosBlwDescription =>
      'BLW\'ye giriş — püre yerine baştan itibaren yumuşak parmak gıdalar sunmak ve bunu güvenle yapmak.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Bebek İçin İlk Hint Gıdaları';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, mercimek suyu, ragi lapası ve ilk kez yiyenler için mükemmel diğer geleneksel Hint gıdaları.';

  @override
  String get helpfulVideosAllergensTitle => 'Alerjenleri Güvenle Tanıtma';

  @override
  String get helpfulVideosAllergensDescription =>
      'Alerji riskini azaltmak için en iyi alerjenleri (fıstık, yumurta, süt, balık) nasıl ve ne zaman tanıtacağınız.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Her ebeveyn bazen bunalmış hisseder.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Mükemmel olmak zorunda değilsiniz — sadece orada olun.';

  @override
  String get reassuranceMsgAskForHelp => 'Yardım istemek bir güç işaretidir.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'Bebeğiniz onu sevdiğinizi biliyor.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Bu aşama geçecek.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Yapabildiğinizde dinlenin.';

  @override
  String get reassuranceMsgYouAreEnough => 'Yeterlisiniz.';

  @override
  String get reassuranceMsgTrustInstincts => 'İçgüdülerinize güvenin.';

  @override
  String get reassuranceMsgOkayToCry => 'Ağlamak da sorun değil.';

  @override
  String get reassuranceMsgNotAlone => 'Yalnız değilsiniz.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Endişelenmeniz, iyi bir ebeveyn olduğunuz anlamına gelir.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Mükemmeliyetten ziyade ilerleme — her gün.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala Vakfı';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      '7/24 ücretsiz ruh sağlığı yardım hattı — gece veya gündüz istediğiniz zaman arayın.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Ücretsiz psikolojik danışmanlık — Pzt–Cmt, 08:00 - 22:00.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi Yardım Hattı';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Duygusal destek ve intiharı önleme — Pzt–Cum, 08:00 - 22:00.';

  @override
  String get reassuranceAppBarTitle => 'Harika İş Çıkarıyorsunuz';

  @override
  String get reassuranceSupportHelplinesTitle => 'Destek Yardım Hatları';

  @override
  String get reassuranceMoreRemindersTitle => 'Daha Fazla Hatırlatıcı';

  @override
  String get reassuranceReminderForYouLabel => 'SİZİN İÇİN BİR HATIRLATICI';

  @override
  String get reassuranceTapForNextLabel =>
      'Sonraki şablon içeriği için dokunun';

  @override
  String get reassuranceBreathingExerciseTitle => 'Nefes Egzersizi';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Sinir sisteminizi sakinleştirmek için 4-4-4 kutu nefesi';

  @override
  String get reassuranceReadyLabel => 'Hazır';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Nefes Al';

  @override
  String get reassuranceBreathPhaseHold => 'Tut';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Nefes Ver';

  @override
  String get reassuranceBreathPhaseRest => 'Dinlen';

  @override
  String get reassuranceBreathChipIn => 'Al';

  @override
  String get reassuranceBreathChipHold => 'Tut';

  @override
  String get reassuranceBreathChipOut => 'Ver';

  @override
  String get reassuranceStopExerciseButton => 'Egzersizi Durdur';

  @override
  String get reassuranceStartBreathingButton => 'Nefes Almaya Başla';

  @override
  String get reassuranceCallButton => 'Ara';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Tamamlanan döngüler: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number için arama ekranı açılamadı';
  }

  @override
  String get waterTrackerAppBarTitle => 'Su Takipçisi';

  @override
  String get waterTrackerAppBarSubtitle => 'Kendinizi nemli tutun.';

  @override
  String get waterTrackerTodaysLogTitle => 'Bugünün Kaydı';

  @override
  String get waterTrackerErrorLoadingData => 'Veri yükleme hatası';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '${goal}ml hedefin';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Hızlı Ekle';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Kaydedilemedi — bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get vaccinationAgeBirth => 'Doğum';

  @override
  String get vaccinationAge6Weeks => '6 Hafta';

  @override
  String get vaccinationAge10Weeks => '10 Hafta';

  @override
  String get vaccinationAge14Weeks => '14 Hafta';

  @override
  String get vaccinationAge6Months => '6 Ay';

  @override
  String get vaccinationAge9Months => '9 Ay';

  @override
  String get vaccinationAge12Months => '12 Ay';

  @override
  String get vaccinationAge15Months => '15 Ay';

  @override
  String get vaccinationAge18Months => '18 Ay';

  @override
  String get vaccinationAge2Years => '2 Yıl';

  @override
  String get vaccinationAge4To6Years => '4–6 Yıl';

  @override
  String get vaccinationScheduleTitle => 'Aşı Takvimi';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Aşı dönüm noktalarını takip edin.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Önce bebek detaylarını ayarlayın';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Kişiselleştirilmiş bir aşı takvimi oluşturabilmemiz için bebeğinizin doğum tarihini ekleyin.';

  @override
  String get vaccinationAppBarTitle => 'Aşı';

  @override
  String get vaccinationAppBarSubtitle =>
      'Çocuğunuzun aşılarını takip edin ve korunun';

  @override
  String get vaccinationOnTrackTitle => 'Programdasınız';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aşı gecikti',
      one: '1 aşı gecikti',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Şu an gecikmiş aşı yok.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Lütfen pediatristinize danışın.';

  @override
  String get vaccinationGivenLabel => 'yapılan aşılar';

  @override
  String get vaccinationCompletedLabel => 'Tamamlandı';

  @override
  String get vaccinationAgeGroupsTitle => 'Yaş Grupları';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Aşıları yaşa göre takip edin';

  @override
  String get vaccinationSearchHint => 'Aşı veya hastalık ara...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'Bu yaş grubunda aşı yok.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\" için eşleşme yok.';
  }

  @override
  String get vaccinationDueOnLabel => 'Tarihi';

  @override
  String get vaccinationStatusLabel => 'Durum';

  @override
  String get vaccinationStatusDone => 'TAMAMLANDI';

  @override
  String get vaccinationStatusOverdue => 'GECİKMİŞ';

  @override
  String get vaccinationStatusUpcoming => 'Yaklaşan';

  @override
  String get vaccinationNotesLabel => 'Notlar';

  @override
  String get vaccinationAddNoteLabel => 'Not Ekle';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title işareti kaldırıldı';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title tamamlandı olarak işaretlendi';
  }

  @override
  String get vaccinationUndoButton => 'Geri Al';

  @override
  String get vaccinationMarkDoneButton => 'Tamamlandı Olarak İşaretle';

  @override
  String get vaccinationStatusCompleted => 'Tamamlandı';

  @override
  String get vaccinationStatusDueNow => 'Şimdi Yapılmalı';
}
