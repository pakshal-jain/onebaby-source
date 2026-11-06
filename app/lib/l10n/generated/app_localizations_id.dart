// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Keluar Aplikasi?';

  @override
  String get shellExitAppBody => 'Apakah Anda yakin ingin keluar dari OneBaby?';

  @override
  String get shellCancelButton => 'Batal';

  @override
  String get shellExitButton => 'Keluar';

  @override
  String get shellNavHome => 'Beranda';

  @override
  String get shellNavCry => 'Tangisan';

  @override
  String get shellNavSleep => 'Tidur';

  @override
  String get shellNavRemind => 'Pengingat';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline =>
      'PERAWATAN BAYI BERBASIS AI UNTUK ORANG TUA CERDAS';

  @override
  String get splashLoading => 'MEMUAT...';

  @override
  String get toolCryAnalyzerTitle => 'Penganalisis Tangisan';

  @override
  String get toolCryAnalyzerDescription =>
      'Identifikasi arti tangisan bayi Anda menggunakan AI.';

  @override
  String get toolSleepPredictionTitle => 'Prediksi Tidur';

  @override
  String get toolSleepPredictionDescription =>
      'Prediksi waktu tidur berikutnya dengan dukungan AI.';

  @override
  String get toolTrackerTitle => 'Pelacak';

  @override
  String get toolTrackerDescription =>
      'Makan, tidur, popok, grafik pertumbuhan & ringkasan.';

  @override
  String get toolVaccinationTitle => 'Pelacak Vaksinasi';

  @override
  String get toolVaccinationDescription =>
      'Jadwal imunisasi dan pelacakan penyelesaian.';

  @override
  String get toolDietChartTitle => 'Jadwal Makan Bayi';

  @override
  String get toolDietChartDescription =>
      'Pengenalan makanan sesuai usia dan rencana diet.';

  @override
  String get toolUsefulTipsTitle => 'Tips Bermanfaat';

  @override
  String get toolUsefulTipsDescription =>
      'Tips pengasuhan berbasis bukti yang disusun berdasarkan usia.';

  @override
  String get toolMythbustersTitle => 'Mitos & Fakta';

  @override
  String get toolMythbustersDescription =>
      'Bongkar mitos umum tentang perawatan bayi.';

  @override
  String get toolHealthRecordsTitle => 'Catatan Kesehatan';

  @override
  String get toolHealthRecordsDescription =>
      'Catatan kesehatan elektronik untuk bayi Anda.';

  @override
  String get toolRemindersTitle => 'Pengingat';

  @override
  String get toolRemindersDescription => 'Jadwalkan dan kelola pengingat bayi.';

  @override
  String get toolSoundsTitle => 'Suara';

  @override
  String get toolSoundsDescription =>
      'White noise dan lagu pengantar tidur yang menenangkan.';

  @override
  String get toolCommunityChatTitle => 'Obrolan Komunitas';

  @override
  String get toolCommunityChatDescription =>
      'Terhubung dan berbagi dengan orang tua lainnya.';

  @override
  String get toolMemoriesTitle => 'Kenangan';

  @override
  String get toolMemoriesDescription =>
      'Abadikan tonggak sejarah dan momen berharga.';

  @override
  String get toolMilestonesTitle => 'Tonggak Perkembangan';

  @override
  String get toolMilestonesDescription =>
      'Rayakan setiap langkah kecil (senyum pertama, duduk, merangkak…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Fitur yang Tersedia';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Modul Kustom';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Tidak ada modul yang cocok dengan \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Semua Alat';

  @override
  String get allToolsScreenSubtitle =>
      'Jelajahi pintasan & fitur pengasuhan kustom.';

  @override
  String get allToolsSearchHint => 'Cari pintasan...';

  @override
  String get allToolsUtilityTag => 'UTILITAS';

  @override
  String get milestonesScreenTitle => 'Tonggak Perkembangan';

  @override
  String get milestonesScreenSubtitle => 'Rayakan setiap langkah kecil ❤';

  @override
  String get milestoneProgressHeading => 'Kemajuan Tonggak Perkembangan';

  @override
  String get milestonesHeroTitle => 'Lacak momen spesial bayi Anda';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Tonggak tercapai';

  @override
  String get milestonesNoNeedToTypeTitle => 'Tidak perlu mengetik!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Cukup ketuk saat itu terjadi. Kami akan mencatat tanggalnya untuk Anda.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '${days}h';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '${months}b ${days}h';
  }

  @override
  String babyAgeDisplayDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks minggu',
      one: '1 minggu',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months bulan',
      one: '1 bulan',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years tahun',
      one: '1 tahun',
    );
    return '$_temp0';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years tahun',
      one: '1 tahun',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months bulan',
      one: '1 bulan',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get milestoneNotYetLabel => 'Belum';

  @override
  String get milestoneMarkAsDoneButton => 'Tandai selesai';

  @override
  String get milestoneFirstSmileTitle => 'Senyum Pertama';

  @override
  String get milestoneFirstSmileSubtitle => 'Tersenyum untuk pertama kalinya';

  @override
  String get milestoneFirstLaughTitle => 'Tawa Pertama';

  @override
  String get milestoneFirstLaughSubtitle => 'Tertawa terbahak-bahak';

  @override
  String get milestoneRollsOverTitle => 'Berguling';

  @override
  String get milestoneRollsOverSubtitle => 'Berguling dari perut ke punggung';

  @override
  String get milestoneFirstSitTitle => 'Duduk Pertama';

  @override
  String get milestoneFirstSitSubtitle => 'Duduk tanpa bantuan';

  @override
  String get milestoneFirstCrawlTitle => 'Merangkak Pertama';

  @override
  String get milestoneFirstCrawlSubtitle => 'Merangkak dengan tangan dan lutut';

  @override
  String get milestoneFirstStandTitle => 'Berdiri Pertama';

  @override
  String get milestoneFirstStandSubtitle => 'Berdiri dengan bantuan';

  @override
  String get milestoneWaveByeTitle => 'Melambaikan Tangan';

  @override
  String get milestoneWaveByeSubtitle => 'Melambaikan tangan selamat tinggal';

  @override
  String get milestoneFirstClapTitle => 'Bertepuk Tangan Pertama';

  @override
  String get milestoneFirstClapSubtitle => 'Bertepuk tangan';

  @override
  String get milestoneFirstWordTitle => 'Kata Pertama';

  @override
  String get milestoneFirstWordSubtitle => 'Mengucapkan kata pertama Anda';

  @override
  String get milestoneFirstStepsTitle => 'Langkah Pertama';

  @override
  String get milestoneFirstStepsSubtitle => 'Berjalan tanpa bantuan';

  @override
  String get trackerAppBarTitle => 'Pelacak Bayi';

  @override
  String get trackerAppBarSubtitle => 'Lacak · Perawatan · Pertumbuhan';

  @override
  String get trackerLogsButton => 'Catatan';

  @override
  String get trackerUndoButton => 'BATALKAN';

  @override
  String get trackerSectionFeed => 'MAKAN';

  @override
  String trackerCountToday(int count) {
    return '$count hari ini';
  }

  @override
  String get trackerBreastfeedingHeading => 'Menyusui';

  @override
  String get trackerBottleSolidHeading => 'Botol & makanan padat';

  @override
  String get updateRequiredTitle => 'Perbarui One Baby';

  @override
  String get updateRequiredBody =>
      'Versi ini sudah usang. Perbarui untuk terus menggunakan One Baby — hanya perlu sebentar.';

  @override
  String get updateRequiredButton => 'Perbarui sekarang';

  @override
  String get updateRequiredStoreError =>
      'Tidak dapat membuka toko. Cari One Baby di Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Menyusui\nKiri';

  @override
  String get trackerBreastfeedingRight => 'Menyusui\nKanan';

  @override
  String get trackerTapToStop => 'Ketuk untuk berhenti';

  @override
  String get trackerTapToStart => 'Ketuk untuk mulai';

  @override
  String get trackerTapToLog => 'Ketuk untuk mencatat';

  @override
  String get trackerLabelBottle => 'Botol';

  @override
  String get trackerLabelSolidFood => 'Makanan Padat';

  @override
  String get trackerLabelSolid => 'Padat';

  @override
  String get trackerLabelDiaper => 'Popok';

  @override
  String get trackerLabelSleep => 'Tidur';

  @override
  String get trackerLabelPump => 'Pompa';

  @override
  String get trackerLabelTemperature => 'Suhu';

  @override
  String get trackerPumpUppercase => 'POMPA';

  @override
  String get trackerPumpingInProgress => 'MEMOMPA…';

  @override
  String get trackerDiaperUppercase => 'POPOK';

  @override
  String get trackerSleepUppercase => 'TIDUR';

  @override
  String get trackerAwake => 'Bangun';

  @override
  String get trackerSleepingEllipsis => 'Sedang tidur...';

  @override
  String get trackerBabyIsSleepingNow => 'Bayi sedang tidur sekarang';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Bayi sedang bangun sekarang';

  @override
  String get trackerStartSleepButton => 'Mulai Tidur';

  @override
  String get trackerStopSleepButton => 'Berhenti Tidur';

  @override
  String get trackerGrowthUppercase => 'PERTUMBUHAN';

  @override
  String get trackerGrowthMetricWeight => 'Berat';

  @override
  String get trackerGrowthMetricHeight => 'Tinggi';

  @override
  String get trackerGrowthMetricHead => 'Kepala';

  @override
  String get trackerHeadCircumference => 'Lingkar Kepala';

  @override
  String get trackerLatestEntry => 'Entri terbaru';

  @override
  String get trackerTemperatureUppercase => 'SUHU';

  @override
  String get trackerTempStatusLow => 'Rendah';

  @override
  String get trackerTempStatusHigh => 'Tinggi';

  @override
  String get trackerTempStatusNormal => 'Normal';

  @override
  String get trackerDiaperWet => 'Basah';

  @override
  String get trackerDiaperDirty => 'Kotor';

  @override
  String get trackerDiaperMixed => 'Campuran';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label dicatat';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Terlalu singkat untuk dicatat — tidur dibatalkan';

  @override
  String get trackerLogSyncFailedError =>
      'Hanya tersimpan di perangkat ini — periksa koneksi Anda dan coba sinkron lagi.';

  @override
  String get trackerSleepStarted => 'Tidur dimulai';

  @override
  String get trackerPumpStarted => 'Memompa dimulai';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Menyusui $side dimulai';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Menyusui $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Sesi Memompa';

  @override
  String get trackerSleepStreamLabel => 'Sesi Tidur';

  @override
  String get trackerStopButton => 'BERHENTI';

  @override
  String get trackerLogAFeedTitle => 'Catat Makan';

  @override
  String get trackerPickLoggingCategory => 'Pilih kategori catatan';

  @override
  String get trackerStartLeft => 'Mulai Kiri';

  @override
  String get trackerStartRight => 'Mulai Kanan';

  @override
  String get trackerEnterVolume => 'Masukkan volume';

  @override
  String get trackerFoodName => 'Nama makanan';

  @override
  String get trackerBottleFeedTitle => 'Minum Botol';

  @override
  String get trackerHowMuchDidBabyDrink => 'Berapa banyak bayi minum?';

  @override
  String get trackerCancelButton => 'Batal';

  @override
  String get trackerManualFeedTitle => 'Tambah menyusui';

  @override
  String get trackerManualFeedSubtitle => 'Catat menyusui yang sudah terjadi';

  @override
  String get trackerStartOrManualSubtitle => 'Bagaimana ingin mencatatnya?';

  @override
  String get trackerStartTimerLabel => 'Mulai pengatur waktu';

  @override
  String get trackerStartTimerHint => 'Lacak langsung mulai sekarang';

  @override
  String get trackerEnterManuallyLabel => 'Masukkan manual';

  @override
  String get trackerEnterManuallyHint => 'Sudah terjadi — pilih waktunya';

  @override
  String get trackerManualPumpTitle => 'Tambah pumping';

  @override
  String get trackerManualPumpSubtitle =>
      'Catat sesi pumping yang sudah terjadi';

  @override
  String get trackerManualSleepTitle => 'Tambah tidur';

  @override
  String get trackerManualSleepSubtitle => 'Catat tidur yang sudah terjadi';

  @override
  String trackerManualStartedAt(String time) {
    return 'Mulai $time';
  }

  @override
  String get trackerManualToday => 'Hari ini';

  @override
  String get trackerManualMinutesSuffix => 'mnt';

  @override
  String get trackerManualLogButton => 'Catat';

  @override
  String get trackerManualDurationError =>
      'Masukkan durasi antara 1 dan 1440 menit';

  @override
  String get trackerSaveDataButton => 'Simpan Data';

  @override
  String get trackerEnterVolumeRangeError =>
      'Masukkan volume antara 1 dan 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Makanan Padat';

  @override
  String get trackerWhatDidBabyEat => 'Apa yang dimakan bayi?';

  @override
  String get trackerSolidFoodHint => 'contoh: Pisang lumat, bubur';

  @override
  String get trackerSaveLogButton => 'Simpan Catatan';

  @override
  String get trackerDiaperChangeTitle => 'Ganti Popok';

  @override
  String get trackerWhatKindWasIt => 'Jenis apa itu?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Sesi Memompa Selesai';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Berapa banyak yang Anda pompa? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Lewati Volume';

  @override
  String get trackerConfirmSaveButton => 'Konfirmasi Simpan';

  @override
  String get trackerLogGrowthTitle => 'Catat Pertumbuhan';

  @override
  String get trackerWhichMeasurementAreYouAdding =>
      'Pengukuran mana yang Anda tambahkan?';

  @override
  String get trackerSaveButton => 'Simpan';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Masukkan $metric antara $lo dan $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Catat Suhu';

  @override
  String get trackerWhatsBabysTemperature => 'Berapa suhu bayi?';

  @override
  String get trackerLogTemperatureButton => 'Catat Suhu';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Masukkan suhu antara $lo dan $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Penganalisis Tangisan';

  @override
  String get homeSlideCryAnalyzerSubtitle =>
      'Pahami tangisan bayi Anda dengan wawasan AI';

  @override
  String get homeSlideCryAnalyzerButton => 'Analisis Sekarang';

  @override
  String get homeSlideHealthRecordTitle => 'Catatan Kesehatan Bayi';

  @override
  String get homeSlideTrackerTitle => 'Pelacak Bayi';

  @override
  String get homeQuickToolDietChart => 'Jadwal Makan';

  @override
  String get homeQuickToolSounds => 'Suara';

  @override
  String get homeQuickToolVaccination => 'Vaksinasi';

  @override
  String get homeQuickToolCommunity => 'Komunitas';

  @override
  String get homeQuickToolMilestones => 'Tonggak Perkembangan';

  @override
  String get homeQuickToolMemories => 'Kenangan';

  @override
  String get homeGreetingHello => 'Halo,';

  @override
  String get homeDefaultBabyName => 'Bayi Anda';

  @override
  String get homeWelcomeGreeting => 'Selamat Datang 👋';

  @override
  String get homeSleepPredictionTitle => 'Prediksi Tidur';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Prediksi waktu tidur bayi Anda berikutnya dengan akurat.';

  @override
  String get homeViewSleepPredictionButton => 'Lihat Prediksi Tidur';

  @override
  String get homeSmartToolsSectionTitle => 'ALAT PINTAR';

  @override
  String get homeSectionViewAll => 'Lihat Semua';

  @override
  String get homeTodaysRhythmTitle => 'Ritme Hari Ini';

  @override
  String get homeTimeAxis12Am => '12 AM';

  @override
  String get homeTimeAxis6Am => '6 AM';

  @override
  String get homeTimeAxis12Pm => '12 PM';

  @override
  String get homeTimeAxis6Pm => '6 PM';

  @override
  String get homeQuickLogSectionTitle => 'CATATAN CEPAT';

  @override
  String get homeQuickLogFeedTitle => 'Makan';

  @override
  String get homeQuickLogSleepTitle => 'Tidur';

  @override
  String get homeQuickLogPumpTitle => 'Pompa';

  @override
  String get homeQuickLogDiaperTitle => 'Popok';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
      one: '1 kali',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tidur siang',
      one: '1 tidur siang',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Tips Hari Ini';

  @override
  String get homeOpenFullTrackerButton => 'Buka pelacak lengkap →';

  @override
  String get homeLogAFeedSheetTitle => 'Catat makan';

  @override
  String get homeFeedOptionBreastLeft => 'Menyusui — Kiri';

  @override
  String get homeFeedLabelBreastLeft => 'Menyusui Kiri';

  @override
  String get homeFeedOptionBreastRight => 'Menyusui — Kanan';

  @override
  String get homeFeedLabelBreastRight => 'Menyusui Kanan';

  @override
  String get homeFeedOptionBottle => 'Botol — masukkan ml';

  @override
  String get homeBottleFeedSheetTitle => 'Minum botol';

  @override
  String get homeFeedLabelBottle => 'Botol';

  @override
  String get homeFeedOptionSolid => 'Makanan padat — masukkan nama';

  @override
  String get homeSolidFoodSheetTitle => 'Makanan padat';

  @override
  String get homeSolidFoodHint => 'contoh: Pisang lumat';

  @override
  String get homeFeedLabelSolid => 'Padat';

  @override
  String get homeLogPumpingSheetTitle => 'Catat memompa';

  @override
  String get homePumpLabel => 'Pompa';

  @override
  String get homeLogDiaperSheetTitle => 'Catat ganti popok';

  @override
  String get homeDiaperKindWet => 'Basah';

  @override
  String get homeDiaperKindDirty => 'Kotor';

  @override
  String get homeDiaperKindMixed => 'Campuran';

  @override
  String get homeDiaperLabel => 'Popok';

  @override
  String get homeAmountVolumeError => 'Masukkan volume antara 1 dan 500 ml';

  @override
  String get homeGenericSaveButton => 'Simpan';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note dicatat';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label dicatat';
  }

  @override
  String get homeTipDailyRoutine =>
      'Ikuti rutinitas sebelum tidur untuk membantu bayi Anda tidur lebih cepat.';

  @override
  String get homeTipTummyTime =>
      'Tummy time saat bangun membangun otot leher dan bahu yang kuat.';

  @override
  String get homeTipHungerCues =>
      'Tanggapi isyarat lapar awal — mengisap tangan dan mencari puting terjadi sebelum menangis.';

  @override
  String get homeTipDimRoom =>
      'Ruangan yang tenang dan redup di malam hari membantu bayi membedakan siang dan malam.';

  @override
  String get homeTipTalkSing =>
      'Seringlah berbicara dan bernyanyi kepada bayi Anda — ini membangun bahasa sejak hari pertama.';

  @override
  String get homeTipBurping =>
      'Sendawakan bayi Anda di tengah dan setelah setiap kali makan untuk mengurangi gas.';

  @override
  String get homeTipWakeWindows =>
      'Perhatikan jendela bangun: bayi yang terlalu lelah lebih sulit untuk tidur.';

  @override
  String get homeTipSkinToSkin =>
      'Kontak kulit-ke-kulit menenangkan bayi Anda dan membantu mengatur suhu.';

  @override
  String get homeTipSterilise =>
      'Sterilkan botol dan cuci tangan sebelum menyiapkan setiap makanan.';

  @override
  String get homeTipWetDiapers =>
      'Lacak popok basah — 6 atau lebih sehari biasanya berarti bayi makan dengan baik.';

  @override
  String get homeTipCereal =>
      'Jangan pernah menambahkan sereal ke dalam botol kecuali disarankan oleh dokter anak Anda.';

  @override
  String get homeTipReadDaily =>
      'Bacakan buku untuk bayi Anda setiap hari — bayi baru lahir pun menyukai irama suara Anda.';

  @override
  String get homeTipOneFoodAtATime =>
      'Tawarkan satu makanan baru dalam satu waktu dan tunggu 3 hari sebelum yang berikutnya.';

  @override
  String get homeTipBareCrib =>
      'Jaga tempat tidur bayi tetap kosong: tanpa bantal, selimut, atau mainan untuk tidur yang aman.';

  @override
  String get bottomNavHome => 'Beranda';

  @override
  String get bottomNavCry => 'Tangisan';

  @override
  String get bottomNavQuickLog => 'Catatan Cepat';

  @override
  String get bottomNavReminders => 'Pengingat';

  @override
  String get bottomNavProfile => 'Profil';

  @override
  String get phoneOtpInvalidNumber =>
      'Masukkan nomor ponsel 10 digit yang valid';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Kode dikirim ke +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Masukkan kode';

  @override
  String get phoneOtpLoginTitle => 'Masuk dengan telepon';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Kami mengirim kode 6 digit ke +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Kami akan mengirimkan kode 6 digit untuk memverifikasi nomor Anda.';

  @override
  String get phoneOtpMobileNumberHint => 'Nomor ponsel';

  @override
  String get phoneOtpSendCodeButton => 'Kirim Kode';

  @override
  String get phoneOtpVerifyContinueButton => 'Verifikasi & Lanjutkan';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Kirim ulang kode dalam ${seconds}d';
  }

  @override
  String get phoneOtpResendCodeButton => 'Kirim ulang kode';

  @override
  String get phoneOtpChangeNumberButton => 'Ubah nomor';

  @override
  String get authEnterEmailFirst =>
      'Masukkan email Anda di atas, lalu ketuk Lupa kata sandi.';

  @override
  String get authResetLinkSentIfExists =>
      'Jika akun untuk email tersebut ada, tautan pengaturan ulang telah dikirim.';

  @override
  String get authResetEmailFailed =>
      'Tidak dapat mengirim email pengaturan ulang. Silakan coba lagi.';

  @override
  String get authYourNameLabel => 'Nama Anda';

  @override
  String get authYourNameHint => 'contoh: Priya Sharma';

  @override
  String get authNameRequiredError => 'Nama wajib diisi';

  @override
  String get authEmailAddressLabel => 'Alamat email';

  @override
  String get authEmailAddressHint => 'anda@contoh.com';

  @override
  String get authEmailRequiredError => 'Email wajib diisi';

  @override
  String get authEmailInvalidError => 'Masukkan email yang valid';

  @override
  String get authPasswordLabel => 'Kata sandi';

  @override
  String get authPasswordHint => 'Min. 6 karakter';

  @override
  String get authPasswordRequiredError => 'Kata sandi wajib diisi';

  @override
  String get authPasswordTooShortError => 'Kata sandi minimal 8 karakter';

  @override
  String get authPasswordComplexityError =>
      'Kata sandi harus mengandung huruf dan angka';

  @override
  String get authForgotPasswordLink => 'Lupa kata sandi?';

  @override
  String get authSignInButton => 'Masuk';

  @override
  String get authSignUpButton => 'Daftar';

  @override
  String get authOrContinueWith => 'atau lanjutkan dengan';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Telepon';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Belum punya akun? ';

  @override
  String get authHaveAccountPrompt => 'Sudah punya akun? ';

  @override
  String get authContinueAsDemo => 'Lanjutkan sebagai Demo';

  @override
  String get authGoogleSignInUnavailable =>
      'Masuk dengan Google tidak tersedia — konfigurasi hilang.';

  @override
  String get authGoogleSignInFailed =>
      'Masuk dengan Google gagal. Silakan coba lagi.';

  @override
  String get authAppleSignInFailed =>
      'Masuk dengan Apple gagal. Silakan coba lagi.';

  @override
  String get babyDetailsPhotoPickerError => 'Tidak dapat membuka pemilih foto';

  @override
  String get babyDetailsSelectDobError =>
      'Silakan pilih tanggal lahir bayi Anda';

  @override
  String get babyDetailsSelectGenderError =>
      'Silakan pilih jenis kelamin bayi Anda';

  @override
  String get babyDetailsDefaultBabyName => 'Bayi Anda';

  @override
  String get babyDetailsSaveError =>
      'Tidak dapat menyimpan. Silakan coba lagi.';

  @override
  String get babyDetailsAppBarTitle => 'Ceritakan tentang bayi Anda';

  @override
  String get babyDetailsAppBarSubtitle =>
      'Mari personalisasikan perjalanan si kecil';

  @override
  String get babyDetailsNameLabel => 'Nama bayi (opsional)';

  @override
  String get babyDetailsNameHint => 'Mila';

  @override
  String get babyDetailsBirthDateLabel => 'Tanggal lahir';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Pilih tanggal';

  @override
  String get babyDetailsGenderLabel => 'Jenis kelamin';

  @override
  String get babyDetailsGenderBoy => 'Laki-laki';

  @override
  String get babyDetailsGenderGirl => 'Perempuan';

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
  String get babyDetailsDimensionsLabel => 'Dimensi';

  @override
  String get babyDetailsOptionalTag => '(opsional)';

  @override
  String get babyDetailsHeightLabel => 'Tinggi';

  @override
  String get babyDetailsWeightLabel => 'Berat';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Lingkar kepala';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Simpan semua detail';

  @override
  String get babyDetailsSkipButton => 'Lewati untuk saat ini';

  @override
  String get languageChooseYourLanguageTitle => 'Pilih Bahasa Anda';

  @override
  String get languageChangeAnytimeInSettings =>
      'Anda dapat mengubahnya kapan saja di Pengaturan.';

  @override
  String get languageSearchHint => 'Cari bahasa';

  @override
  String get languageNoLanguagesFound => 'Bahasa tidak ditemukan';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Coba cari dengan kata kunci berbeda';

  @override
  String get languageRecommendedSectionTitle => 'DIREKOMENDASIKAN';

  @override
  String get languageIndianLanguagesSectionTitle => 'BAHASA INDIA';

  @override
  String languageCountLanguages(int count) {
    return '$count bahasa';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'BAHASA NEGARA';

  @override
  String languageCountCountries(int count) {
    return '$count negara';
  }

  @override
  String get languageShowLess => 'Tampilkan lebih sedikit';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count bahasa lainnya';
  }

  @override
  String get languageIndianLanguagesLabel => 'Bahasa India';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count negara lainnya';
  }

  @override
  String get languageCountryLanguagesLabel => 'Bahasa Negara';

  @override
  String get languageContinueButton => 'Lanjutkan';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Bahasa India Lainnya';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Bahasa India tambahan akan segera tersedia!';

  @override
  String get languageMoreCountriesDialogTitle => 'Negara Lainnya';

  @override
  String get languageMoreCountriesDialogBody =>
      'Negara tambahan akan segera tersedia!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Dasbor';

  @override
  String get adminTabUsers => 'Pengguna';

  @override
  String get adminTabMessages => 'Pesan';

  @override
  String get adminTabPrompts => 'Prompt';

  @override
  String get adminTabSamples => 'Sampel';

  @override
  String get adminTabTools => 'Alat';

  @override
  String get adminPanelTitle => 'Panel Admin';

  @override
  String get adminNoAccessTitle => 'Tidak Ada Akses';

  @override
  String get adminAccessRequiredBody => 'Akses admin diperlukan';

  @override
  String get adminStatTotalUsers => 'Total Pengguna';

  @override
  String get adminStatActiveUsers => 'Pengguna Aktif';

  @override
  String get adminStatMessages => 'Pesan';

  @override
  String get adminStatCryAnalyses => 'Analisis Tangisan';

  @override
  String get adminStatPrompts => 'Prompt';

  @override
  String get adminStatCrySamples => 'Sampel Tangisan';

  @override
  String get adminDashboardHeading => 'Dasbor Admin';

  @override
  String get adminPlatformOverviewSubtitle => 'Ikhtisar Platform One Baby';

  @override
  String get adminPlatformStatsHeading => 'Statistik Platform';

  @override
  String get adminSearchUsersHint => 'Cari pengguna…';

  @override
  String get adminFilterAll => 'Semua';

  @override
  String get adminFilterAdmins => 'Admin';

  @override
  String get adminFilterUsers => 'Pengguna';

  @override
  String get adminFilterBanned => 'Diblokir';

  @override
  String get adminNoUsersFound => 'Pengguna tidak ditemukan';

  @override
  String adminErrorWithMessage(String message) {
    return 'Kesalahan: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Hapus Pengguna';

  @override
  String adminDeleteUserBody(String name) {
    return 'Hapus $name? Ini tidak dapat dibatalkan.';
  }

  @override
  String get adminCancelButton => 'Batal';

  @override
  String get adminDeleteButton => 'Hapus';

  @override
  String get adminUnknownLabel => 'Tidak diketahui';

  @override
  String get adminBadgeAdmin => 'Admin';

  @override
  String get adminBadgeBanned => 'Diblokir';

  @override
  String get adminMakeAdminAction => 'Jadikan Admin';

  @override
  String get adminRemoveAdminAction => 'Hapus Admin';

  @override
  String get adminUnbanUserAction => 'Buka Blokir Pengguna';

  @override
  String get adminBanUserAction => 'Blokir Pengguna';

  @override
  String adminSelectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count pesan';
  }

  @override
  String get adminSelectAction => 'Pilih';

  @override
  String get adminNoMessages => 'Tidak ada pesan';

  @override
  String get adminDeleteMessageTitle => 'Hapus Pesan';

  @override
  String get adminDeleteMessageBody =>
      'Hapus pesan ini? Ini tidak dapat dibatalkan.';

  @override
  String get adminDeleteMessagesTitle => 'Hapus Pesan';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Hapus $count pesan?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Pengguna';

  @override
  String adminPromptsCount(int count) {
    return '$count prompt';
  }

  @override
  String get adminNewButton => 'Baru';

  @override
  String get adminNoPrompts => 'Tidak ada prompt';

  @override
  String get adminEditPromptTitle => 'Edit Prompt';

  @override
  String get adminNewPromptTitle => 'Prompt Baru';

  @override
  String get adminNameFieldLabel => 'Nama';

  @override
  String get adminContentFieldLabel => 'Konten';

  @override
  String get adminSaveButton => 'Simpan';

  @override
  String get adminDeletePromptTitle => 'Hapus Prompt';

  @override
  String adminDeletePromptBody(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'prompt ini';

  @override
  String get adminUntitledLabel => 'Tanpa Judul';

  @override
  String get adminBadgeActive => 'Aktif';

  @override
  String adminSamplesCount(int count) {
    return '$count sampel';
  }

  @override
  String get adminNoCrySamples => 'Tidak ada sampel tangisan';

  @override
  String get adminEditSampleTitle => 'Edit Sampel';

  @override
  String get adminNewCrySampleTitle => 'Sampel Tangisan Baru';

  @override
  String get adminLabelFieldHint => 'Label (contoh: Lapar)';

  @override
  String get adminAudioUrlFieldLabel => 'URL Audio';

  @override
  String get adminNotesFieldLabel => 'Catatan';

  @override
  String get adminDeleteSampleTitle => 'Hapus Sampel';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Hapus \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'sampel ini';

  @override
  String get adminToggleToolVisibilityBody =>
      'Ubah visibilitas alat untuk semua pengguna';

  @override
  String get adminHiddenToolsSaved => 'Alat tersembunyi disimpan';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Gagal menyimpan alat tersembunyi: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Penganalisis Tangisan';

  @override
  String get adminDefaultToolSleepTracker => 'Pelacak Tidur';

  @override
  String get adminDefaultToolDailyTracker => 'Pelacak Harian';

  @override
  String get adminDefaultToolVaccination => 'Vaksinasi';

  @override
  String get adminDefaultToolReminders => 'Pengingat';

  @override
  String get adminDefaultToolMemories => 'Kenangan';

  @override
  String get adminDefaultToolCommunity => 'Komunitas';

  @override
  String get adminDefaultToolSoothingSounds => 'Suara Menenangkan';

  @override
  String get adminDefaultToolTipsAdvice => 'Tips & Saran';

  @override
  String get adminDefaultToolWaterTracker => 'Pelacak Air';

  @override
  String get notificationsScreenTitle => 'Notifikasi';

  @override
  String get notificationsTimeJustNow => 'Baru saja';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '${minutes}m yang lalu';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '${hours}j yang lalu';
  }

  @override
  String get notificationsTimeYesterday => 'Kemarin';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '${days}h yang lalu';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '${weeks}m yang lalu';
  }

  @override
  String get notificationsEmptyTitle => 'Belum ada notifikasi';

  @override
  String get notificationsEmptyBody =>
      'Anda sudah mengikuti semuanya! Kami akan memberi tahu Anda tentang pengingat, tonggak perkembangan, dan tips bermanfaat.';

  @override
  String get notificationsSetReminderButton => 'Atur Pengingat';

  @override
  String get notificationsErrorTitle => 'Tidak dapat memuat notifikasi';

  @override
  String get notificationsErrorBody => 'Periksa koneksi Anda dan coba lagi.';

  @override
  String get notificationsTryAgainButton => 'Coba Lagi';

  @override
  String get communityScreenTitle => 'Komunitas';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 bulan';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 bulan';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 bulan';

  @override
  String get communityCategorySleep => 'Tidur';

  @override
  String get communityLoadError => 'Tidak dapat memuat komunitas';

  @override
  String get communityComposerHint => 'Ketik sesuatu...';

  @override
  String get communityPostFailed => 'Tidak dapat memposting — coba lagi';

  @override
  String get communityHideReplies => 'Sembunyikan balasan';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat $count balasan lagi',
      one: 'Lihat 1 balasan lagi',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Orang tua';

  @override
  String get communityMenuDelete => 'Hapus postingan';

  @override
  String get communityMenuReport => 'Laporkan postingan';

  @override
  String get communityMenuBlock => 'Blokir pengguna ini';

  @override
  String get communityDeleteConfirmTitle => 'Hapus postingan ini?';

  @override
  String get communityReportedToast =>
      'Terima kasih telah melapor. Kami akan meninjau postingan ini.';

  @override
  String get communityBlockedToast =>
      'Anda tidak akan melihat postingan dari pengguna ini lagi.';

  @override
  String get communityRulesTitle => 'Aturan komunitas';

  @override
  String get communityRulesBody =>
      'Ini adalah ruang yang ramah dan saling mendukung bagi orang tua. Dengan memposting, Anda setuju untuk tidak membagikan konten yang kasar, penuh kebencian, seksual, atau melecehkan, maupun spam. Postingan yang melanggar aturan ini akan dihapus, dan Anda dapat melaporkan atau memblokir siapa pun yang melanggarnya.';

  @override
  String get communityRulesAgree => 'Saya setuju';

  @override
  String get communityPostRejected =>
      'Postingan Anda berisi bahasa yang tidak diizinkan di sini. Silakan edit dan coba lagi.';

  @override
  String get communityRetryButton => 'Coba lagi';

  @override
  String get communityEmptyState =>
      'Belum ada postingan. Jadilah yang pertama menyapa!';

  @override
  String get searchScreenHint => 'Cari alat, tips, layar…';

  @override
  String get searchEmptyStateTitle => 'Apa yang Anda cari?';

  @override
  String get searchEmptyStateSubtitle =>
      'Cari alat, layar, dan tips bermanfaat di satu tempat.';

  @override
  String get searchSuggestionSleep => 'Tidur';

  @override
  String get searchSuggestionFeed => 'Makan';

  @override
  String get searchSuggestionCry => 'Tangisan';

  @override
  String get searchSuggestionVaccine => 'Vaksin';

  @override
  String get searchSuggestionSounds => 'Suara';

  @override
  String get searchSuggestionTips => 'Tips';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Tidak ada hasil untuk \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Coba kata kunci berbeda atau telusuri Semua Alat.';

  @override
  String get searchBrowseAllToolsButton => 'Telusuri Semua Alat';

  @override
  String get searchItemCryAnalyzerTitle => 'Penganalisis Tangisan';

  @override
  String get searchItemCryAnalyzerSubtitle =>
      'Identifikasi arti tangisan bayi Anda';

  @override
  String get searchItemSleepTrackerTitle => 'Pelacak Tidur';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Catat dan pantau setiap sesi tidur';

  @override
  String get searchItemSleepAnalysisTitle => 'Analisis Tidur';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Grafik dan wawasan dari data tidur Anda';

  @override
  String get searchItemSleepPredictionTitle => 'Prediksi Tidur';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Prediksi waktu tidur berikutnya dengan AI';

  @override
  String get searchItemFeedTrackerTitle => 'Pelacak Makan';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Lacak minum botol, makanan padat, dan air';

  @override
  String get searchItemBreastfeedingTitle => 'Menyusui';

  @override
  String get searchItemBreastfeedingSubtitle => 'Waktu dan catat sesi menyusui';

  @override
  String get searchItemWaterTrackerTitle => 'Pelacak Air';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Pantau asupan air dan hidrasi harian Anda';

  @override
  String get searchItemVaccinationTitle => 'Vaksinasi';

  @override
  String get searchItemVaccinationSubtitle => 'Jadwal dan pelacakan imunisasi';

  @override
  String get searchItemDietChartTitle => 'Jadwal Makan';

  @override
  String get searchItemDietChartSubtitle => 'Pengenalan makanan sesuai usia';

  @override
  String get searchItemMemoriesTitle => 'Kenangan';

  @override
  String get searchItemMemoriesSubtitle =>
      'Abadikan tonggak sejarah dan momen berharga';

  @override
  String get searchItemSoundsTitle => 'Suara';

  @override
  String get searchItemSoundsSubtitle =>
      'White noise dan lagu pengantar tidur untuk bayi Anda';

  @override
  String get searchItemTipsHelpTitle => 'Tips & Bantuan';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Tips pengasuhan berbasis bukti berdasarkan usia';

  @override
  String get searchItemMythBustersTitle => 'Mitos & Fakta';

  @override
  String get searchItemMythBustersSubtitle =>
      'Bongkar mitos umum tentang perawatan bayi';

  @override
  String get searchItemHelpfulVideosTitle => 'Video Bermanfaat';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Video pilihan tentang makan, tidur, dan lainnya';

  @override
  String get searchItemReassuranceTitle => 'Penenteraman';

  @override
  String get searchItemReassuranceSubtitle =>
      'Pengingat lembut untuk orang tua baru';

  @override
  String get searchItemCommunityTitle => 'Komunitas';

  @override
  String get searchItemCommunitySubtitle =>
      'Terhubung dan berbagi dengan orang tua lainnya';

  @override
  String get searchItemRemindersTitle => 'Pengingat';

  @override
  String get searchItemRemindersSubtitle =>
      'Atur peringatan kustom untuk makan dan obat';

  @override
  String get searchItemHealthRecordsTitle => 'Catatan Kesehatan';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Catatan kesehatan elektronik terenkripsi untuk bayi Anda';

  @override
  String get searchItemMilestonesTitle => 'Tonggak Perkembangan';

  @override
  String get searchItemMilestonesSubtitle =>
      'Rayakan setiap langkah kecil (senyum pertama, duduk, merangkak…)';

  @override
  String get searchItemProfileTitle => 'Profil';

  @override
  String get searchItemProfileSubtitle =>
      'Lihat dan perbarui pengaturan akun Anda';

  @override
  String get searchItemNotificationsTitle => 'Notifikasi';

  @override
  String get searchItemNotificationsSubtitle =>
      'Lihat semua notifikasi aplikasi terbaru Anda';

  @override
  String get ehrCategoryAll => 'Semua';

  @override
  String get ehrCategoryDoctorVisit => 'Kunjungan dokter';

  @override
  String get ehrCategoryPrescription => 'Resep';

  @override
  String get ehrCategoryAllergy => 'Alergi';

  @override
  String get ehrCategoryLabResults => 'Hasil lab';

  @override
  String get ehrScreenTitle => 'Catatan Kesehatan';

  @override
  String get ehrScreenSubtitle =>
      'Kelola dan akses informasi kesehatan dengan aman';

  @override
  String get ehrAddButton => 'Tambah';

  @override
  String get ehrDataProtectedBanner => 'Data Anda dilindungi dan dienkripsi';

  @override
  String get ehrPrivacyFooterTitle => 'Privasi Anda, prioritas kami';

  @override
  String get ehrPrivacyFooterBody =>
      'Kami menggunakan enkripsi standar industri untuk menjaga informasi kesehatan Anda tetap pribadi dan aman.';

  @override
  String get ehrDeleteRecordTitle => 'Hapus catatan?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Hapus \"$title\"? Ini tidak dapat dibatalkan.';
  }

  @override
  String get ehrDeleteButton => 'Hapus';

  @override
  String get ehrAttachmentFallback => 'Lampiran';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Tidak ada catatan yang cocok';

  @override
  String get ehrNoRecordsYetTitle => 'Belum ada catatan kesehatan';

  @override
  String get ehrTryDifferentFilterBody =>
      'Coba pilih filter kategori yang berbeda.';

  @override
  String get ehrEmptyStateBody =>
      'Tambahkan kunjungan dokter, resep, alergi, dan hasil lab agar mudah diakses saat janji temu berikutnya.';

  @override
  String get ehrAddFirstRecordButton => 'Tambahkan catatan pertama Anda';

  @override
  String get ehrGalleryPermissionError =>
      'Tidak dapat membuka galeri — periksa izin foto';

  @override
  String get ehrFileTooLargeError => 'File terlalu besar — maks 5 MB';

  @override
  String get ehrPickDocumentError => 'Tidak dapat memilih dokumen';

  @override
  String get ehrTitleRequiredError => 'Silakan tambahkan judul';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Silakan lampirkan dokumen atau foto untuk $category';
  }

  @override
  String get ehrNewRecordTitle => 'Catatan kesehatan baru';

  @override
  String get ehrEditRecordTitle => 'Edit catatan';

  @override
  String get ehrTitleFieldLabel => 'Judul';

  @override
  String get ehrTitleFieldHint => 'contoh: Pemeriksaan dokter anak';

  @override
  String get ehrCategoryFieldLabel => 'Kategori';

  @override
  String get ehrDateFieldLabel => 'Tanggal';

  @override
  String get ehrDetailsFieldLabel => 'Detail';

  @override
  String get ehrDetailsFieldHint => 'Catatan, dosis, nama dokter, dll.';

  @override
  String get ehrAttachmentRequiredLabel => 'Lampiran (wajib)';

  @override
  String get ehrAttachmentOptionalLabel => 'Lampiran (opsional)';

  @override
  String get ehrAttachedFileFallback => 'File terlampir';

  @override
  String get ehrPhotoButton => 'Foto';

  @override
  String get ehrDocumentButton => 'Dokumen';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Rekam tangisan dan dapatkan wawasan berbasis AI dalam hitungan detik.';

  @override
  String get cryAnalyzerConsentTitle => 'Analisis Tangisan Berbasis AI';

  @override
  String get cryAnalyzerConsentBody =>
      'Kami merekam klip audio singkat dan mengirimkannya ke server aman kami, yang menggunakan OpenAI untuk menganalisis tangisan.\n\n• Audio diproses dalam memori dan tidak pernah disimpan\n• Hanya hasilnya (contoh: \"Lapar\") yang disimpan dalam riwayat Anda\n• Anda dapat menghapus entri riwayat kapan saja';

  @override
  String get cryAnalyzerConsentCancelButton => 'Batal';

  @override
  String get cryAnalyzerConsentContinueButton => 'Lanjutkan';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Makan dicatat ✓';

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
      'Beri ASI atau susu botol, sesuai kebiasaan bayi Anda.';

  @override
  String get cryStepsHungry2 =>
      'Perhatikan tanda lapar, seperti mencari puting atau mengisap tangan.';

  @override
  String get cryStepsHungry3 =>
      'Sendawakan bayi di tengah dan setelah menyusu.';

  @override
  String get cryStepsSleepy1 => 'Redupkan lampu dan jaga ruangan tetap tenang.';

  @override
  String get cryStepsSleepy2 => 'Dekap bayi Anda dan ayun dengan lembut.';

  @override
  String get cryStepsSleepy3 =>
      'Baringkan bayi telentang saat mengantuk tapi masih terjaga.';

  @override
  String get cryStepsPain1 => 'Periksa popok dan ganti jika basah atau kotor.';

  @override
  String get cryStepsPain2 =>
      'Gendong bayi tegak untuk bersendawa, atau usap perutnya dengan lembut.';

  @override
  String get cryStepsPain3 =>
      'Pastikan bayi tidak kepanasan atau kedinginan dan pakaiannya tidak ketat.';

  @override
  String get cryStepsAttention1 => 'Gendong bayi Anda dan dekap erat.';

  @override
  String get cryStepsAttention2 =>
      'Ajak bicara atau bernyanyi pelan sambil menatap matanya dengan lembut.';

  @override
  String get cryStepsAttention3 =>
      'Jika ramai atau bising, pindah ke ruangan yang lebih tenang.';

  @override
  String get cryStepsUncertain1 =>
      'Dekap bayi Anda dan tenangkan dengan lembut.';

  @override
  String get cryStepsUncertain2 =>
      'Periksa hal dasar: popok, waktu menyusu terakhir, dan suhu tubuh.';

  @override
  String get cryStepsUncertain3 =>
      'Jika tangisannya terdengar tidak biasa, hubungi dokter anak Anda.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Akses mikrofon dimatikan. Aktifkan di Pengaturan untuk merekam tangisan.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Izin mikrofon diperlukan.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Tidak dapat memulai perekaman. Silakan coba lagi.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Terlalu singkat. Rekam setidaknya beberapa detik tangisan.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Saya tidak mendengar tangisan — mendekatlah ke bayi Anda dan coba lagi.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Terjadi kesalahan saat menganalisis tangisan. Silakan coba lagi.';

  @override
  String get cryAnalyzerGenericError => 'Terjadi kesalahan. Silakan coba lagi.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Menganalisis…';

  @override
  String get cryAnalyzerTapToRecord => 'Ketuk untuk Merekam';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed d / $max d';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Kami di sini untuk membantu Anda memahami bayi Anda dengan lebih baik.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Pribadi';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Data Anda tetap aman dan terlindungi';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Terpercaya';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Digunakan dan disukai oleh orang tua';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count analisis tersisa hari ini';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Analisis terbaru';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% YAKIN';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM…';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'TEBAKAN TERBAIK $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BAYI TAMPAK $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Tangisan tidak cukup jelas untuk dipastikan — anggap ini sebagai titik awal dan percayai insting Anda.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Bisa juga: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Jika tangisan ini berlanjut atau terasa tidak biasa bagi bayi Anda, percayai insting Anda dan hubungi dokter anak Anda.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading =>
      'Apa yang harus dilakukan sekarang';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Catat makan yang menyusul';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'Mulai tidur di pelacak';

  @override
  String get cryAnalyzerFeedbackThanks => 'Terima kasih atas masukannya!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Apakah ini benar?';

  @override
  String get cryAnalyzerListenAgainButton => 'Dengarkan lagi';

  @override
  String get cryAnalyzerDoneButton => 'Selesai';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Ini adalah panduan, bukan diagnosis medis. · $count tersisa hari ini';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Ini adalah panduan, bukan diagnosis medis.';

  @override
  String get cryAnalyzerTryAgainButton => 'Coba Lagi';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Buka Pengaturan';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'baru saja';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '${minutes}m yang lalu';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '${hours}j yang lalu';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '${days}h yang lalu';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Terakhir makan:';

  @override
  String get memoriesScreenTitle => 'Kenangan';

  @override
  String get memoriesScreenSubtitle => 'Hargai setiap momen kecil ⭐';

  @override
  String get memoriesAddMemoryButton => 'Tambah Kenangan';

  @override
  String get memoriesDeleteConfirmTitle => 'Hapus kenangan?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Hapus \"$title\"? Ini tidak dapat dibatalkan.';
  }

  @override
  String get memoriesCancelButton => 'Batal';

  @override
  String get memoriesDeleteButton => 'Hapus';

  @override
  String get memoriesDeletedToast => 'Kenangan dihapus';

  @override
  String get memoriesDeleteFailedToast => 'Gagal menghapus kenangan';

  @override
  String get memoriesSavedToast => 'Kenangan tersimpan dengan indah!';

  @override
  String get memoriesSaveFailedToast =>
      'Tidak dapat menyimpan — periksa koneksi Anda dan coba lagi';

  @override
  String get memoriesRetryButton => 'Coba Lagi';

  @override
  String get memoriesNoMemoriesYet =>
      'Belum ada kenangan yang diabadikan. Ketuk di bawah untuk memulai!';

  @override
  String get memoriesGalleryPermissionError =>
      'Tidak dapat membuka galeri — periksa izin foto';

  @override
  String get memoriesTakePhoto => 'Ambil foto';

  @override
  String get memoriesChooseFromGallery => 'Pilih dari galeri';

  @override
  String get memoriesCameraError =>
      'Kamera tidak dapat dibuka. Anda bisa memilih foto dari galeri.';

  @override
  String get memoriesTitleRequiredError =>
      'Silakan tambahkan judul untuk kenangan ini';

  @override
  String get memoriesAddNewMemoryTitle => 'Tambah Kenangan Baru';

  @override
  String get memoriesTapToAddPhoto => 'Ketuk untuk menambah foto';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Foto disimpan dengan aman di akun Anda dan hanya terlihat oleh Anda. Hindari foto dengan informasi sensitif.';

  @override
  String get memoriesTitleFieldLabel => 'Judul *';

  @override
  String get memoriesTitleFieldHint =>
      'contoh: Senyum pertama, langkah pertama…';

  @override
  String get memoriesNoteFieldLabel => 'Catatan (opsional)';

  @override
  String get memoriesNoteFieldHint => 'Deskripsikan momen spesial ini…';

  @override
  String get memoriesSaveMemoryButton => 'Simpan Kenangan';

  @override
  String get memoriesEmptyTitle => 'Tambahkan kenangan pertama Anda';

  @override
  String get memoriesEmptyBody =>
      'Ketuk tombol + di atas untuk menambah\nfoto atau video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Pribadi & Aman';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Hanya Anda yang dapat melihat kenangan Anda.';

  @override
  String get memoriesFeatureBackupTitle => 'Cadangan Otomatis';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Kenangan Anda aman bersama kami.';

  @override
  String get memoriesFeatureTimelineTitle => 'Linimasa Momen';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'Lihat bayi Anda tumbuh dari hari ke hari.';

  @override
  String get memoriesSafeFooterTitle => 'Kenangan Anda aman';

  @override
  String get memoriesSafeFooterBody =>
      'Kami menjaga kenangan Anda tetap pribadi dan aman.';

  @override
  String get userProfileUpdatedSuccess => 'Profil berhasil diperbarui!';

  @override
  String get userProfileEditTitle => 'Edit Profil';

  @override
  String get userProfileTapToChangePhoto => 'Ketuk untuk mengubah foto';

  @override
  String get userProfileDisplayNameLabel => 'Nama Tampilan';

  @override
  String get userProfileYourNameHint => 'Nama Anda';

  @override
  String get userProfileEmailLabel => 'Email';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Simpan Perubahan';

  @override
  String get userProfileEmptyNameError => 'Nama tampilan tidak boleh kosong';

  @override
  String get userProfileSaveFailedError =>
      'Gagal menyimpan profil. Silakan coba lagi.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Atur detail bayi terlebih dahulu';

  @override
  String get profilePhotoUpdated => 'Foto diperbarui';

  @override
  String get profilePhotoUpdateFailed => 'Tidak dapat memperbarui foto';

  @override
  String get profileMetricWeight => 'Berat';

  @override
  String get profileMetricHeight => 'Tinggi';

  @override
  String get profileMetricHeadCircumference => 'Lingkar Kepala';

  @override
  String get profileWeightHint => 'contoh: 5.2';

  @override
  String get profileHeightHint => 'contoh: 62.0';

  @override
  String get profileHeadHint => 'contoh: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Perbarui $metric';
  }

  @override
  String get profileSignOutTitle => 'Keluar';

  @override
  String get profileSignOutConfirmBody => 'Apakah Anda yakin?';

  @override
  String get profileSignOutButton => 'Keluar';

  @override
  String get profileWeightLabel => 'BERAT';

  @override
  String get profileHeightLabel => 'TINGGI';

  @override
  String get profileHeadCircLabel => 'LINGKAR KEPALA';

  @override
  String get profileEditBabyDetails => 'Edit detail bayi';

  @override
  String get profileEditBabyDetailsSubtitle => 'Nama, ulang tahun, pengukuran';

  @override
  String get profileNotifications => 'Notifikasi';

  @override
  String get profileNotificationsSubtitle => 'Peringatan & suara';

  @override
  String get profileLanguage => 'Bahasa';

  @override
  String get profileLanguageSubtitle => 'Bahasa Indonesia';

  @override
  String get profileSettings => 'Pengaturan';

  @override
  String get profileSettingsSubtitle => 'Preferensi umum';

  @override
  String get addReminderScreenTitle => 'Tambah Pengingat';

  @override
  String get addReminderScreenSubtitle => 'Apa yang ingin Anda tambahkan?';

  @override
  String get addReminderCategoryMedicineTitle => 'Obat';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Atur pengingat obat';

  @override
  String get addReminderCategoryFeedTitle => 'Makan';

  @override
  String get addReminderCategoryFeedSubtitle => 'Atur pengingat makan';

  @override
  String get addReminderCategorySleepTitle => 'Tidur';

  @override
  String get addReminderCategorySleepSubtitle => 'Atur pengingat waktu tidur';

  @override
  String get addReminderCategoryDoctorTitle => 'Janji Dokter';

  @override
  String get addReminderCategoryDoctorSubtitle =>
      'Atur pengingat kunjungan dokter';

  @override
  String get addReminderCategoryCustomTitle => 'Kustom';

  @override
  String get addReminderCategoryCustomSubtitle => 'Buat pengingat kustom';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Pengingat Kustom';

  @override
  String get addReminderDialogTitle => 'Tambah Pengingat';

  @override
  String get addReminderScheduleTitleLabel => 'Judul Jadwal';

  @override
  String get addReminderTitleRequiredError => 'Judul wajib diisi';

  @override
  String get addReminderDateLabel => 'Tanggal';

  @override
  String get addReminderTimeLabel => 'Waktu';

  @override
  String get addReminderCustomNoteLabel => 'Catatan Kustom (Opsional)';

  @override
  String get addReminderCustomNoteHint => 'Berikan obat setelah makan';

  @override
  String get addReminderRepeatLabel => 'Ulangi';

  @override
  String get addReminderRepeatScheduleLabel => 'Jadwal pengulangan';

  @override
  String get addReminderRepeatTypeLabel => 'Jenis pengulangan';

  @override
  String get addReminderRepeatNever => 'Tidak pernah';

  @override
  String get addReminderRepeatDaily => 'Harian';

  @override
  String get addReminderRepeatWeekly => 'Mingguan';

  @override
  String get addReminderRepeatMonthly => 'Bulanan';

  @override
  String get addReminderSaveButton => 'Simpan Pengingat';

  @override
  String get addReminderPastTimeError =>
      'Waktu tersebut sudah berlalu — pilih waktu di masa depan';

  @override
  String get addReminderSavedMessage => 'Pengingat disimpan';

  @override
  String get addReminderSaveFailedError =>
      'Tidak dapat menyimpan pengingat — periksa koneksi Anda dan coba lagi.';

  @override
  String get settingsScreenTitle => 'Pengaturan';

  @override
  String get settingsAppBarSubtitle =>
      'Konfigurasi tata letak, preferensi & akun.';

  @override
  String get settingsSectionAppearance => 'Tampilan';

  @override
  String get settingsDarkModeLabel => 'Mode Gelap';

  @override
  String get settingsDarkModeSubtitle =>
      'Kurangi ketegangan mata di lingkungan minim cahaya.';

  @override
  String get settingsDarkModeOnToast => 'Mode gelap aktif';

  @override
  String get settingsDarkModeOffToast => 'Mode gelap nonaktif';

  @override
  String get settingsSectionLanguageRegion => 'Bahasa & Wilayah';

  @override
  String get settingsAppLanguageLabel => 'Bahasa Aplikasi';

  @override
  String get settingsAppLanguageSubtitle =>
      'Ubah lokalisasi dan format regional.';

  @override
  String get settingsSectionPreferences => 'Preferensi';

  @override
  String get settingsNotificationsLabel => 'Notifikasi';

  @override
  String get settingsNotificationsSubtitle =>
      'Dapatkan pembaruan tonggak perkembangan dan konfigurasi.';

  @override
  String get settingsMetricUnitsLabel => 'Unit Metrik';

  @override
  String get settingsMetricUnitsSubtitle =>
      'Tampilkan detail pelacakan struktural dalam (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Tentang Aplikasi';

  @override
  String get settingsAppVersionLabel => 'Versi Aplikasi';

  @override
  String get settingsAppVersionSubtitle =>
      'Pelacakan versi metadata build saat ini.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Kebijakan Privasi';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Bagaimana kami menangani data bayi Anda.';

  @override
  String get settingsTermsOfUseLabel => 'Ketentuan Penggunaan';

  @override
  String get settingsTermsOfUseSubtitle =>
      'Perjanjian penggunaan yang dapat diterima.';

  @override
  String get settingsSectionDangerZone => 'Zona Bahaya';

  @override
  String get settingsLogoutLabel => 'Keluar';

  @override
  String get settingsLogoutSubtitle => 'Keluar dari perangkat ini';

  @override
  String get settingsDeleteAccountLabel => 'Hapus Akun';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Hapus detail akun dan catatan yang cocok secara permanen.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Tidak dapat membuka $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Keluar';

  @override
  String get settingsLogoutDialogBody => 'Apakah Anda yakin ingin keluar?';

  @override
  String get settingsLogoutButton => 'Keluar';

  @override
  String get settingsCancelButton => 'Batal';

  @override
  String get settingsDeleteAccountDialogTitle => 'Hapus Akun';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Ini akan menghapus akun Anda dan semua data Anda secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get settingsDeleteButton => 'Hapus';

  @override
  String get settingsDeleteAccountFailedError =>
      'Tidak dapat menghapus akun. Periksa koneksi Anda dan coba lagi.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Konfirmasi kata sandi Anda';

  @override
  String get settingsWrongPasswordError =>
      'Kata sandi salah. Silakan coba lagi.';

  @override
  String get settingsConfirmPasswordBody =>
      'Masukkan kata sandi akun Anda untuk menghapus akun Anda secara permanen.';

  @override
  String get settingsPasswordFieldHint => 'Kata sandi';

  @override
  String get settingsOptionsLabel => 'Opsi';

  @override
  String get logsScreenTitle => 'Catatan';

  @override
  String get logsScreenSubtitle => 'Semua catatan harian bayi Anda';

  @override
  String get logsCalendarTab => 'Kalender';

  @override
  String get logsWeeklyTab => 'Mingguan';

  @override
  String get logsSummaryFeeding => 'Makan';

  @override
  String get logsSummaryMore => 'Lainnya';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/hari';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}j ${minutes}m/hari';
  }

  @override
  String get logsDailyLogsHeading => 'Catatan Harian';

  @override
  String get logsSevenDaysLabel => '7 hari';

  @override
  String get logsTodayBadge => 'Hari ini';

  @override
  String get logsAmLabel => 'AM';

  @override
  String get logsPmLabel => 'PM';

  @override
  String get logsKindDiaperChange => 'Ganti Popok';

  @override
  String get logsKindFeedingBottle => 'Makan (Botol)';

  @override
  String get logsKindSolidFood => 'Makanan Padat';

  @override
  String get logsKindBreastfeedingLeft => 'Menyusui (K)';

  @override
  String get logsKindBreastfeedingRight => 'Menyusui (Kanan)';

  @override
  String get logsEditFailedError => 'Tidak dapat memperbarui entri. Coba lagi.';

  @override
  String get logsEditSavedMessage => 'Waktu diperbarui';

  @override
  String get logsDeleteConfirmTitle => 'Hapus entri ini?';

  @override
  String get logsDeleteConfirmBody =>
      'Log ini akan dihapus permanen dan tidak dapat dikembalikan.';

  @override
  String get logsDeleteConfirmAction => 'Hapus';

  @override
  String get logsDeleteFailedError => 'Tidak dapat menghapus entri. Coba lagi.';

  @override
  String get logsKindGrowth => 'Pertumbuhan';

  @override
  String get logsKindGeneric => 'Catatan';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get logsAddNewLogButton => 'Tambah Catatan Baru';

  @override
  String get logsEmptyStateForDay => 'Belum ada catatan untuk hari ini';

  @override
  String get sleepTrackerTitle => 'Pelacak Tidur';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Catat dan pantau setiap\njendela tidur bayi.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Dimulai pada $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Menyimpan...';

  @override
  String get sleepTrackerStopTracking => 'Berhenti Melacak';

  @override
  String get sleepTrackerStartLogging => 'Mulai Mencatat Tidur';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Tidur dicatat: ${minutes}m';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Tidak dapat menyimpan tidur — periksa koneksi Anda dan coba lagi.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Total tidur terlacak hari ini';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Catatan';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Riwayat Tidur Hari Ini';

  @override
  String get sleepTrackerNoEntriesToday =>
      'Tidak ada entri tidur yang dicatat hari ini';

  @override
  String get sleepTrackerErrorLoadingData =>
      'Kesalahan memuat pipa sinkronisasi data';

  @override
  String get sleepAnalysisTitle => 'Analisis Tidur';

  @override
  String get sleepAnalysisSubtitle => 'Lacak pola tidur bayi Anda';

  @override
  String get sleepAnalysisEmptyTitle => 'Belum ada data tidur';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Catat tidur siang untuk melihat pola Anda';

  @override
  String get sleepAnalysisPerDayTitle => 'Tidur per Hari';

  @override
  String get sleepAnalysisLast7Days => '7 hari terakhir';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Rincian Harian';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Lacak pola tidur Anda';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'Rata-rata/Hari';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Total Tidur Siang';

  @override
  String get sleepAnalysisLongestLabel => 'Terlama';

  @override
  String get sleepAnalysisTodayLabel => 'Hari ini';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tidur siang',
      one: '1 tidur siang',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Tidak ada pengingat yang disinkronkan';

  @override
  String get remindersSyncErrorBody =>
      'Anda masih dapat menambahkan pengingat — ketuk + untuk membuatnya.';

  @override
  String get remindersRetryButton => 'Coba Lagi';

  @override
  String get remindersAddReminderButton => 'Tambah pengingat';

  @override
  String get remindersNextReminderLabel => 'Pengingat Berikutnya';

  @override
  String get remindersCouldNotMarkDone => 'Tidak dapat menandai selesai';

  @override
  String get remindersDoneButton => 'Selesai';

  @override
  String get remindersTodaySectionTitle => 'Hari ini';

  @override
  String get remindersEmptyStateTitle => 'Belum ada pengingat';

  @override
  String get remindersEmptyStateBody =>
      'Tambahkan makan, tidur, obat & kunjungan dokter';

  @override
  String get remindersAddFirstReminderButton =>
      'Tambahkan pengingat pertama Anda';

  @override
  String get remindersCouldNotUpdate => 'Tidak dapat memperbarui pengingat';

  @override
  String get remindersUpcomingScheduleHeading => 'Jadwal Mendatang';

  @override
  String get remindersCompletedTasksHeading => 'Tugas selesai';

  @override
  String get remindersDeleteDialogTitle => 'Hapus pengingat?';

  @override
  String get remindersDeleteButton => 'Hapus';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hari ini • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Besok • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Jadwal Makan Bayi';

  @override
  String get dietChartAppBarSubtitle => 'Makanan sehat untuk setiap tahap';

  @override
  String get dietChartStage0To4Label => '0–4 bulan';

  @override
  String get dietChartStage0To4Title => 'Hanya ASI/Susu';

  @override
  String get dietChartStage0To4Feed1 => 'ASI sesuai permintaan';

  @override
  String get dietChartStage0To4Feed2 => 'Formula sesuai permintaan';

  @override
  String get dietChartStage0To4Feed3 => 'Makan 8 hingga 12 kali dalam 24 jam';

  @override
  String get dietChartStage0To4Tip =>
      'Bayi baru lahir memiliki perut kecil. Sering makan membantu mereka tumbuh dan tetap kenyang.';

  @override
  String get dietChartStage4To6Label => '4–6 bulan';

  @override
  String get dietChartStage4To6Title => 'Perhatikan kesiapan\nmakanan padat';

  @override
  String get dietChartStage4To6Feed1 =>
      'ASI atau formula tetap menjadi makanan utama';

  @override
  String get dietChartStage4To6Feed2 =>
      'Anda dapat mulai memperkenalkan makanan satu bahan';

  @override
  String get dietChartStage4To6Feed3 =>
      'Tawarkan dalam jumlah kecil, 1 hingga 2 kali sehari';

  @override
  String get dietChartStage4To6AvoidCereals => 'Sereal sebelum siap';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Susu sapi';

  @override
  String get dietChartStage4To6Tip =>
      'Cari tanda: kontrol kepala yang baik, duduk dengan bantuan, menunjukkan minat pada makanan.';

  @override
  String get dietChartStage6To8Label => '6–8 bulan';

  @override
  String get dietChartStage6To8Title => 'Mulai makanan pertama';

  @override
  String get dietChartStage6To8Feed1 => 'Buah dan sayuran lumat';

  @override
  String get dietChartStage6To8Feed2 =>
      'Makanan kaya zat besi seperti dal atau sereal';

  @override
  String get dietChartStage6To8Feed3 => 'Lanjutkan ASI atau formula';

  @override
  String get dietChartStage6To8Tip =>
      'Perkenalkan satu makanan dalam satu waktu dan tunggu 3 hari sebelum mencoba yang lain.';

  @override
  String get dietChartStage8To12Label => '8–12 bulan';

  @override
  String get dietChartStage8To12Title => 'Finger food';

  @override
  String get dietChartStage8To12Feed1 => 'Finger food lunak';

  @override
  String get dietChartStage8To12Feed2 => 'Telur, yogurt, paneer';

  @override
  String get dietChartStage8To12Feed3 => 'Makanan keluarga tanpa bumbu';

  @override
  String get dietChartStage8To12Tip =>
      'Dorong makan sendiri untuk meningkatkan keterampilan motorik.';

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
  String get dietChartAvoidWater => 'Air';

  @override
  String get dietChartAvoidJuice => 'Jus';

  @override
  String get dietChartAvoidSolids => 'Padatan';

  @override
  String get dietChartAvoidHoney => 'Madu';

  @override
  String get dietChartAvoidSalt => 'Garam';

  @override
  String get dietChartAvoidSugar => 'Gula';

  @override
  String get dietChartAvoidWholeNuts => 'Kacang utuh';

  @override
  String get dietChartAvoidPopcorn => 'Berondong jagung';

  @override
  String get dietChartAvoidWholeGrapes => 'Anggur utuh';

  @override
  String get dietChartAvoidHardFoods => 'Makanan keras';

  @override
  String get dietChartMealPlannerTitle => 'Perencana Makan';

  @override
  String get dietChartMealPlannerSubtitle =>
      'Rencanakan makan & pemberian makan';

  @override
  String get dietChartToggleDaily => 'Harian';

  @override
  String get dietChartToggleWeekly => 'Mingguan';

  @override
  String get dietChartColumnTime => 'Waktu';

  @override
  String get dietChartColumnMeal => 'Makan';

  @override
  String get dietChartColumnFood => 'Makanan';

  @override
  String get dietChartColumnQuantity => 'Kuantitas';

  @override
  String get dietChartColumnAction => 'Tindakan';

  @override
  String get dietChartAddMealButton => 'Tambah Makan';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Sarapan';

  @override
  String get dietChartMealSnack => 'Camilan';

  @override
  String get dietChartMealLunch => 'Makan Siang';

  @override
  String get dietChartMealDinner => 'Makan Malam';

  @override
  String get dietChartFoodBananaPuree => 'Pure Pisang';

  @override
  String get dietChartFoodApplePuree => 'Pure Apel';

  @override
  String get dietChartFoodRiceCereal => 'Sereal Beras';

  @override
  String get dietChartFoodPearPuree => 'Pure Pir';

  @override
  String get dietChartFoodMashedVegetables => 'Sayuran Lumat';

  @override
  String get dietChartQty2Tbsp => '2 sdm';

  @override
  String get dietChartQty3Tbsp => '3 sdm';

  @override
  String get dietChartAddMealTitle => 'Tambah makan';

  @override
  String get dietChartEditMealTitle => 'Edit makan';

  @override
  String get dietChartTimeFieldLabel => 'Waktu (contoh: 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Makan (contoh: Camilan)';

  @override
  String get dietChartFoodFieldLabel => 'Makanan';

  @override
  String get dietChartQuantityFieldLabel => 'Kuantitas';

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
      'Pita berwarna menunjukkan persentil ke-15 hingga ke-85 dari Standar Pertumbuhan Anak WHO (2006) — sebagian besar bayi berada di dalamnya. Ini alat pemantauan, bukan diagnosis — dokter anak Anda adalah panduan terbaik untuk pertumbuhan bayi Anda.';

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
  String get dietChartDefaultMealName => 'Makan';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Dihapus $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Batalkan';

  @override
  String get dietChartNowBadge => 'SEKARANG';

  @override
  String get dietChartWhatToFeedLabel => 'Apa yang harus diberikan';

  @override
  String get dietChartAvoidLabel => 'Hindari';

  @override
  String get dietChartUniqueBabyTitle => 'Setiap bayi unik';

  @override
  String get dietChartUniqueBabyBody =>
      'Ikuti isyarat bayi Anda dan konsultasikan dengan dokter anak Anda.';

  @override
  String get soundsAppBarTitle => 'Suara & Lagu Pengantar Tidur';

  @override
  String get soundsAppBarSubtitle => 'Tenangkan bayi Anda. Dengan lembut.';

  @override
  String get soundsTabAllSounds => 'Semua Suara';

  @override
  String get soundsTabFavorites => 'Favorit';

  @override
  String get soundsNoFavoritesYet => 'Belum ada favorit yang ditambahkan.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Tidak dapat memutar $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Audio Sekitar';

  @override
  String get soundsSleepTimerLabel => 'Pengatur Waktu Tidur';

  @override
  String get soundsSleepChipOff => 'Nonaktif';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get soundsStopButton => 'Berhenti';

  @override
  String get soundNameAbcdSong => 'Lagu ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Lagu Pengantar Tidur Brahms';

  @override
  String get soundNameCalmingRain => 'Hujan yang Menenangkan';

  @override
  String get soundNameHeadShoulders => 'Kepala Pundak Lutut Kaki';

  @override
  String get soundNameHeartbeat => 'Detak Jantung';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Bersenandung';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'Aku Teko Kecil';

  @override
  String get soundNameIfYoureHappy => 'Kalau Kau Suka Hati';

  @override
  String get soundNameIncyWincySpider => 'Laba-Laba Kecil';

  @override
  String get soundNameLowPinkNoise => 'Pink Noise Rendah';

  @override
  String get soundNameLullaby => 'Lagu Pengantar Tidur';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Hujan Relaksasi';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Brown Noise Lembut';

  @override
  String get soundNameSoftLullabySpanish =>
      'Lagu Pengantar Tidur Lembut (Spanyol)';

  @override
  String get soundNameSoothingOceanWaves => 'Ombak Laut yang Menenangkan';

  @override
  String get soundNameTheForestIsDreaming => 'Hutan yang Bermimpi';

  @override
  String get soundNameTwinkleTwinkle => 'Bintang Kecil';

  @override
  String get soundNameWheelsOnTheBus => 'Roda Bus';

  @override
  String get soundNameWhiteNoise => 'White Noise';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Terlalu singkat untuk dicatat — tidur dibatalkan';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Tidur dicatat · ${minutes}m';
  }

  @override
  String get sleepPredictionPm => 'PM';

  @override
  String get sleepPredictionAm => 'AM';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'dimulai pada $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'jendela terlewati — tawarkan tidur sekarang';

  @override
  String get sleepPredictionSleepingNowLabel => 'SEDANG TIDUR';

  @override
  String get sleepPredictionBedtimeLabel => 'WAKTU TIDUR';

  @override
  String get sleepPredictionNextNapLabel => 'TIDUR SIANG BERIKUTNYA';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'dalam $minutes menit';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Jendela terbaik: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Jadwal Tidur';

  @override
  String get sleepPredictionLearningEllipsis => 'Mempelajari…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence keyakinan';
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
      'Ini panduan, bukan saran medis. Setiap bayi berbeda — ikuti isyarat bayi Anda, dan bicarakan kekhawatiran soal tidur dengan dokter anak.';

  @override
  String get sleepConfidenceHighBadge => 'Keyakinan tinggi';

  @override
  String get sleepConfidenceMediumBadge => 'Keyakinan sedang';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Waktu tidur siang berikutnya: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Waktu tidur malam: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Sebentar lagi waktu tidur siang 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Sebentar lagi waktu tidur malam 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Waktu tidur bayi dimulai sekitar $time — mulai tenangkan suasana.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Tidur ${minutes}m 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window menit jendela bangun (dipersonalisasi)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window menit jendela bangun';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Bangun terakhir';

  @override
  String get sleepPredictionCompletedLabel => 'Selesai';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Waktu tidur';

  @override
  String get sleepPredictionNextNapTileTitle => 'Tidur siang berikutnya';

  @override
  String get sleepPredictionNowLabel => 'Sekarang';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Dalam $minutes menit';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Tidur siang berikutnya';

  @override
  String get sleepPredictionEstimatedLabel => 'Diperkirakan';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Berdasarkan norma usia saat ini — catat tidur siang selama 3–5 hari dan prediksi ini akan dipersonalisasi untuk bayi Anda.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Anggap ini seperti ramalan cuaca — perhatikan juga isyarat mengantuk: menggosok mata, menguap, melamun.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Waktu Bangun';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Tidur — pengatur waktu bangun dijeda';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed menit dari $window menit';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bayi sedang tidur — ketuk Berhenti di bawah saat mereka bangun';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Catat tidur untuk mulai melacak waktu bangun';

  @override
  String get sleepPredictionStatusOvertired =>
      'Melewati jendela — bayi mungkin terlalu lelah';

  @override
  String get sleepPredictionStatusSleepySoon =>
      'Bayi mungkin akan segera mengantuk';

  @override
  String get sleepPredictionStatusComfortablyAwake =>
      'Bayi seharusnya bangun dengan nyaman';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Linimasa Hari Ini';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Belum ada tidur yang dicatat hari ini — mulai tidur siang untuk membangun linimasa Anda.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Tidur siang $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Bangun';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Tidur Siang Berikutnya (Diprediksi)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Perhatikan menguap, menggosok mata, dan rewel — sinyal sebenarnya adalah bayi, bukan jam.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Catat lebih banyak tidur siang untuk meningkatkan akurasi';

  @override
  String get sleepPredictionLogASleepButton => 'Catat Tidur';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Tidur ${minutes}m — ketuk untuk berhenti & catat';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Mulai tidur sekarang';

  @override
  String get sleepPredictionSomethingWentWrong => 'Terjadi kesalahan';

  @override
  String get bfScreenTitle => 'Menyusui';

  @override
  String get bfSessionInProgress => 'Sesi sedang berlangsung...';

  @override
  String get bfTrackNursingSessions => 'Lacak sesi menyusui.';

  @override
  String get bfLogAndStopButton => 'Catat & Berhenti';

  @override
  String get bfStartSessionButton => 'Mulai Sesi';

  @override
  String get bfSelectSideLabel => 'Pilih Sisi';

  @override
  String get bfSideLeft => 'Kiri';

  @override
  String get bfSideRight => 'Kanan';

  @override
  String get bfSideBoth => 'Keduanya';

  @override
  String get bfAddNotesHint => 'Tambahkan catatan...';

  @override
  String get bfTodaysSessionsHeading => 'Sesi Hari Ini';

  @override
  String bfSideLabel(String side) {
    return 'Sisi $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes menit';
  }

  @override
  String get bfErrorLoading => 'Kesalahan memuat';

  @override
  String get bfSaveError =>
      'Tidak dapat menyimpan — periksa koneksi Anda dan coba lagi.';

  @override
  String get mythBustersTitle => 'Mitos & Fakta';

  @override
  String get mythBustersSubtitle =>
      'Ketuk mitos untuk mengungkapkan kebenaran.';

  @override
  String get mythBustersMythBadge => 'MITOS';

  @override
  String get mythBustersFactBadge => 'FAKTA';

  @override
  String get mythCategoryFeeding => 'Makan';

  @override
  String get mythCategoryCrying => 'Tangisan';

  @override
  String get mythCategorySleep => 'Tidur';

  @override
  String get mythCategoryHealth => 'Kesehatan';

  @override
  String get mythCategoryDevelopment => 'Perkembangan';

  @override
  String get mythBuster1Myth =>
      'Bayi harus diberi madu untuk meredakan kolik atau untuk rasa.';

  @override
  String get mythBuster1Fact =>
      'Madu TIDAK BOLEH diberikan kepada bayi di bawah 12 bulan. Madu dapat mengandung spora Clostridium botulinum yang menyebabkan botulisme bayi — penyakit kelumpuhan yang mengancam jiwa. Usus bayi tidak dapat mencegah perkecambahan spora seperti orang dewasa.';

  @override
  String get mythBuster2Myth =>
      'Memberi air membantu menjaga bayi tetap terhidrasi, terutama dalam cuaca panas.';

  @override
  String get mythBuster2Fact =>
      'Bayi di bawah 6 bulan mendapatkan semua hidrasi yang mereka butuhkan dari ASI atau formula, yang 87–88% air. Memberi air tambahan mengencerkan natrium dalam darah (hiponatremia) dan dapat menyebabkan kejang. Ini juga mengurangi asupan dan suplai ASI.';

  @override
  String get mythBuster3Myth =>
      'Bayi yang diberi formula tidur lebih lama dan lebih baik daripada bayi yang disusui.';

  @override
  String get mythBuster3Fact =>
      'Penelitian menunjukkan bayi yang diberi formula mungkin memiliki waktu tidur yang sedikit lebih lama di awal, tetapi ini tidak berarti hasil tidur keseluruhan lebih baik. Bayi yang disusui bangun lebih sering karena ASI lebih cepat dicerna — ini normal secara biologis dan protektif.';

  @override
  String get mythBuster4Myth =>
      'Membiarkan bayi Anda menangis sejak lahir mengajarkan kemandirian.';

  @override
  String get mythBuster4Fact =>
      'Bayi baru lahir secara neurologis tidak mampu menenangkan diri sebelum 4–6 bulan. Menanggapi tangisan bayi dengan segera membangun keterikatan yang aman dan regulasi emosional. Penelitian menunjukkan pengasuhan yang responsif pada masa bayi TIDAK menghasilkan anak yang bergantung.';

  @override
  String get mythBuster5Myth => 'Jika bayi Anda menangis, mereka pasti lapar.';

  @override
  String get mythBuster5Fact =>
      'Lapar hanyalah salah satu alasan bayi menangis. Alasan lain termasuk terlalu lelah, stimulasi berlebihan, gas terjebak, ketidaknyamanan suhu, popok basah, butuh kontak, atau rasa sakit. Menggunakan daftar periksa makan sebelum menawarkan setiap kali makan mencegah makan berlebihan.';

  @override
  String get mythBuster6Myth =>
      'Bayi harus tidur sepanjang malam pada usia 3 bulan.';

  @override
  String get mythBuster6Fact =>
      'Bangun malam hari adalah normal secara biologis bagi bayi sepanjang tahun pertama dan seterusnya. Bangun yang sering mendukung menyusui, memungkinkan orang tua memeriksa bayi, dan bahkan mungkin melindungi terhadap SIDS. \"Tidur sepanjang malam\" didefinisikan secara budaya, bukan tonggak perkembangan.';

  @override
  String get mythBuster7Myth =>
      'Mandi air hangat sebelum tidur akan selalu membuat bayi Anda tidur.';

  @override
  String get mythBuster7Fact =>
      'Mandi memicu kenaikan lalu penurunan suhu tubuh yang cepat yang meningkatkan tidur pada beberapa bayi tetapi dapat menstimulasi yang lain. Amati bayi Anda — jika mandi membuat mereka berenergi, pindahkan waktu mandi ke pagi hari.';

  @override
  String get mythBuster8Myth =>
      'Tumbuh gigi menyebabkan demam tinggi dan diare.';

  @override
  String get mythBuster8Fact =>
      'Tumbuh gigi dapat menyebabkan air liur berlebih, nyeri gusi, dan sedikit kenaikan suhu (di bawah 38°C). Demam di atas 38°C dan diare tidak disebabkan oleh tumbuh gigi — itu menunjukkan infeksi dan memerlukan penilaian medis. Menggunakan tumbuh gigi sebagai penjelasan umum dapat menunda diagnosis.';

  @override
  String get mythBuster9Myth =>
      'Memakai kajal (celak) di dalam atau di sekitar mata bayi adalah tradisional dan aman.';

  @override
  String get mythBuster9Fact =>
      'Kajal/surma komersial mengandung timbal, yang diserap langsung melalui mukosa mata dan kulit. Paparan timbal menyebabkan kerusakan neurologis permanen dan keterlambatan perkembangan. Tidak ada jumlah timbal yang aman untuk bayi. Praktik ini, meskipun bermaksud baik, menimbulkan risiko kesehatan yang serius.';

  @override
  String get mythBuster10Myth =>
      'Alat bantu jalan bayi membantu bayi belajar berjalan lebih cepat.';

  @override
  String get mythBuster10Fact =>
      'Berbagai penelitian menunjukkan alat bantu jalan justru MENUNDA berjalan hingga 3–4 minggu. Mereka memungkinkan bayi bergerak tanpa mengembangkan kekuatan inti dan kaki yang dibutuhkan untuk berjalan mandiri. Mereka juga merupakan penyebab utama cedera jatuh di tangga dan dilarang di Kanada. Pilih pusat aktivitas stasioner sebagai gantinya.';

  @override
  String get mythBuster11Myth =>
      'Mengenalkan bayi pada dua bahasa membingungkan mereka dan menunda bicara.';

  @override
  String get mythBuster11Fact =>
      'Penelitian secara konsisten menunjukkan bahwa paparan bilingual tidak menyebabkan keterlambatan bahasa. Bayi bilingual mungkin mencampur bahasa secara singkat (code-switching), yang merupakan tanda kompetensi, bukan kebingungan. Mereka mengembangkan total kosakata yang sama di kedua bahasa seperti rekan monolingual.';

  @override
  String get mythBuster12Myth =>
      'Memijat bayi dengan minyak meregangkan anggota tubuh dan membuat mereka lebih kuat.';

  @override
  String get mythBuster12Fact =>
      'Pijat bayi lembut dengan minyak kelapa atau wijen bermanfaat untuk ikatan, hidrasi kulit, dan kenaikan berat badan pada bayi prematur. Namun, secara paksa meregangkan atau menekuk anggota tubuh — praktik yang terkadang disebut malish — dapat menyebabkan patah tulang, cedera sendi, dan rasa sakit. Pijat harus selalu lembut dan mengikuti isyarat bayi.';

  @override
  String get mythBuster13Myth =>
      'Kolostrum (susu kuning kental pertama) kotor dan harus dibuang.';

  @override
  String get mythBuster13Fact =>
      'Kolostrum adalah makanan paling berharga dalam hidup bayi — sering disebut \"emas cair\". Kolostrum dikemas dengan antibodi, protein, dan sel darah putih yang melapisi usus bayi baru lahir dan melindungi dari infeksi. Membuangnya merampas imunisasi pertama bayi. Berikan kolostrum dalam satu jam pertama kelahiran jika memungkinkan.';

  @override
  String get mythBuster14Myth =>
      'Memberi air gula, air madu, atau janam ghutti kepada bayi baru lahir adalah tradisi yang sehat.';

  @override
  String get mythBuster14Fact =>
      'Pemberian pra-laktal (apa pun sebelum ASI) meningkatkan risiko infeksi, mengganggu menyusui, dan dapat menyebabkan fluktuasi gula darah yang berbahaya. WHO dan IAP merekomendasikan sama sekali tidak ada selain ASI (atau formula yang diresepkan) selama 6 bulan pertama. Madu juga membawa risiko botulisme di bawah 12 bulan.';

  @override
  String get mythBuster15Myth =>
      'Memulai makanan padat lebih awal membantu bayi tidur sepanjang malam.';

  @override
  String get mythBuster15Fact =>
      'Penelitian terkontrol menunjukkan menambahkan sereal atau makanan padat sebelum 6 bulan TIDAK meningkatkan tidur malam — bangun malam didorong oleh perkembangan, bukan hanya lapar. Makanan padat dini meningkatkan risiko gangguan perut, alergi, dan berkurangnya asupan ASI. Mulai makanan padat sekitar 6 bulan ketika bayi menunjukkan tanda-tanda kesiapan.';

  @override
  String get mythBuster16Myth =>
      'Mencukur kepala bayi membuat rambut tumbuh lebih tebal dan kuat.';

  @override
  String get mythBuster16Fact =>
      'Ketebalan rambut ditentukan oleh genetika dan folikel di bawah kulit — mencukur tidak dapat mengubahnya. Rambut bayi baru lahir secara alami rontok dan diganti pada tahun pertama terlepas dari itu. Upacara mundan adalah tradisi budaya yang bermakna, tetapi tidak berpengaruh pada kualitas rambut di masa depan, jadi tidak ada alasan medis untuk melakukannya.';

  @override
  String get mythBuster17Myth =>
      'Bayi dengan demam harus dibungkus dengan hangat untuk \"mengeluarkan keringat\".';

  @override
  String get mythBuster17Fact =>
      'Membungkus bayi yang demam memerangkap panas dan mendorong suhu lebih tinggi — berbahaya pada bayi. Pakaikan bayi yang demam dengan pakaian ringan, jaga ruangan tetap nyaman, tawarkan asupan tambahan, dan gunakan dosis parasetamol yang disetujui dokter. Demam ≥38°C di bawah 3 bulan memerlukan dokter segera.';

  @override
  String get mythBuster18Myth =>
      'Bedak talek menjaga bayi tetap kering dan mencegah ruam.';

  @override
  String get mythBuster18Fact =>
      'Partikel talek yang terhirup dapat merusak paru-paru bayi secara serius, dan bedak tidak banyak membantu mencegah ruam popok. Panduan pediatrik sekarang menyarankan untuk tidak menggunakan bedak tabur sama sekali. Untuk pencegahan ruam, gunakan penggantian popok segera, pengeringan lembut, dan krim pelindung seng oksida sebagai gantinya.';

  @override
  String get mythBuster19Myth =>
      'Terlalu sering menggendong bayi akan memanjakan mereka.';

  @override
  String get mythBuster19Fact =>
      'Anda tidak bisa memanjakan bayi dengan kontak. Menggendong responsif pada bulan-bulan pertama menurunkan hormon stres, mendukung perkembangan otak, meningkatkan pemberian makan, dan membangun keterikatan yang aman. Bayi yang digendong dan ditanggapi dengan andal justru menjadi balita yang LEBIH mandiri, bukan sebaliknya.';

  @override
  String get mythBuster20Myth =>
      'Membiarkan bayi berdiri atau melompat di pangkuan Anda menyebabkan kaki bengkok.';

  @override
  String get mythBuster20Fact =>
      'Kaki sedikit bengkok adalah normal pada semua bayi dan akan lurus secara alami pada usia 2–3 tahun. Berdiri dan melompat dengan bantuan tidak membengkokkan tulang — itu memperkuat otot kaki dan merupakan bagian sehat dari perkembangan motorik. Kaki bengkok yang menetap atau memburuk setelah usia 2 tahun adalah hal yang perlu ditinjau oleh dokter.';

  @override
  String get historyScreenTitle => 'Riwayat';

  @override
  String get historyScreenSubtitle => 'Semua aktivitas yang Anda lacak';

  @override
  String get historyDateToday => 'Hari ini';

  @override
  String get historyDateYesterday => 'Kemarin';

  @override
  String get historyNoEntriesYet => 'Belum ada entri';

  @override
  String get historyStartTrackingPrompt =>
      'Mulai melacak untuk melihat aktivitas di sini';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Gagal memuat riwayat';

  @override
  String get historyRetryButton => 'Coba Lagi';

  @override
  String get historyTypeFeed => 'Makan';

  @override
  String get historyTypeBreastfeed => 'Menyusui';

  @override
  String get historyTypeBreastLeft => 'Menyusui (K)';

  @override
  String get historyTypeBreastRight => 'Menyusui (Kanan)';

  @override
  String get historyTypeBottle => 'Botol';

  @override
  String get historyTypeSolidFood => 'Makanan Padat';

  @override
  String get historyTypePump => 'Pompa';

  @override
  String get historyTypeDiaper => 'Popok';

  @override
  String get historyTypeSleep => 'Tidur';

  @override
  String get historyTypeWater => 'Air';

  @override
  String get historyTypeTemperature => 'Suhu';

  @override
  String get historyTypeGrowth => 'Pertumbuhan';

  @override
  String get historyTypeActivity => 'Aktivitas';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml botol';
  }

  @override
  String get historyDefaultSolidFood => 'Makanan padat';

  @override
  String get historyLeftSide => 'Sisi kiri';

  @override
  String get historyRightSide => 'Sisi kanan';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml dipompa';
  }

  @override
  String get historyPumped => 'Dipompa';

  @override
  String historySideLabel(String side) {
    return 'Sisi $side';
  }

  @override
  String get historySleepSession => 'Sesi tidur';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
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
    return '$celsius°C — Demam';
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
  String get helpTipsAppBarTitle => 'Bantuan & Tips';

  @override
  String get helpTipsAppBarSubtitle =>
      'Panduan lembut untuk\n12 bulan pertama.';

  @override
  String get helpTipsSearchHint => 'Cari tips...';

  @override
  String get helpTipsCategoryAll => 'Semua';

  @override
  String get helpTipsCategoryFeeding => 'Makan';

  @override
  String get helpTipsCategorySleep => 'Tidur';

  @override
  String get helpTipsCategoryCrying => 'Tangisan';

  @override
  String get helpTipsCategoryGrowth => 'Pertumbuhan';

  @override
  String get helpTipsCategoryCare => 'Perawatan';

  @override
  String get helpTipsMostPopularSectionTitle => 'Paling Populer';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Esensi Tidur';

  @override
  String get helpTipsViewAllLink => 'Lihat Semua ›';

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
      'Hanya panduan umum — selalu ikuti saran dokter anak Anda.';

  @override
  String get helpTipsCard1Title => 'Waktu Makan & Apa yang Diberikan';

  @override
  String get helpTipsCard1Subtitle =>
      'Pemberian makan berbasis tonggak perkembangan dari 0 hingga 12 bulan.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 bulan: hanya ASI atau formula — tidak perlu air, jus, atau makanan padat.';

  @override
  String get helpTipsCard1Point2 =>
      'Bayi baru lahir makan 8–12 kali sehari; makan sesuai permintaan, bukan berdasarkan jam.';

  @override
  String get helpTipsCard1Point3 =>
      'Sekitar 6 bulan: mulai makanan padat ketika bayi duduk dengan bantuan dan menunjukkan minat pada makanan.';

  @override
  String get helpTipsCard1Point4 =>
      'Makanan pertama: pure kaya zat besi seperti sereal yang diperkaya, lentil, sayuran lumat.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 bulan: 2–3 kali makan padat kecil sehari bersama ASI/formula.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 bulan: finger food lunak; biarkan bayi makan sendiri untuk membangun keterampilan.';

  @override
  String get helpTipsCard1Point7 =>
      'Hindari madu sebelum usia 1 tahun dan tambahan garam atau gula dalam makanan bayi.';

  @override
  String get helpTipsCard2Title => 'Alergi & Makanan Alergenik';

  @override
  String get helpTipsCard2Subtitle =>
      'Memperkenalkan kacang, telur, produk susu dengan aman.';

  @override
  String get helpTipsCard2Point1 =>
      'Perkenalkan alergen (kacang, telur, produk susu, gandum, ikan) satu per satu mulai ~6 bulan.';

  @override
  String get helpTipsCard2Point2 =>
      'Pengenalan dini bersifat protektif — menunda TIDAK mencegah alergi.';

  @override
  String get helpTipsCard2Point3 =>
      'Tawarkan dalam jumlah kecil di pagi hari agar Anda dapat memantau reaksi sepanjang hari.';

  @override
  String get helpTipsCard2Point4 =>
      'Tunggu 2–3 hari sebelum menambahkan alergen baru lainnya.';

  @override
  String get helpTipsCard2Point5 =>
      'Tanda reaksi ringan: ruam di sekitar mulut, gatal-gatal, muntah — hubungi dokter Anda.';

  @override
  String get helpTipsCard2Point6 =>
      'Kesulitan bernapas, pembengkakan wajah/lidah atau lemas = darurat, cari bantuan segera.';

  @override
  String get helpTipsCard2Point7 =>
      'Terus tawarkan alergen yang ditoleransi secara teratur untuk mempertahankan toleransi.';

  @override
  String get helpTipsCard3Title => 'Bantuan Menyusui';

  @override
  String get helpTipsCard3Subtitle => 'Pelekatan, suplai, memompa, menyapih.';

  @override
  String get helpTipsCard3Point1 =>
      'Pelekatan yang baik: mulut bayi terbuka lebar, dagu menyentuh payudara, lebih banyak areola terlihat di atas bibir atas.';

  @override
  String get helpTipsCard3Point2 =>
      'Menyusui tidak boleh menyakitkan — rasa sakit yang terus-menerus biasanya berarti pelekatan yang dangkal.';

  @override
  String get helpTipsCard3Point3 =>
      'Suplai bekerja sesuai permintaan: semakin sering bayi menyusu (atau Anda memompa), semakin banyak ASI yang Anda buat.';

  @override
  String get helpTipsCard3Point4 =>
      'Harapkan cluster feeding di malam hari dan selama lonjakan pertumbuhan — itu normal, bukan suplai rendah.';

  @override
  String get helpTipsCard3Point5 =>
      'Popok basah yang cukup (6+ sehari setelah hari ke-5) adalah tanda terbaik bayi mendapatkan cukup.';

  @override
  String get helpTipsCard3Point6 =>
      'Simpan ASI perah: ~4 jam suhu ruangan, 4 hari kulkas, 6 bulan freezer.';

  @override
  String get helpTipsCard3Point7 =>
      'Menyapih secara bertahap — kurangi satu sesi menyusui setiap beberapa hari untuk menghindari pembengkakan.';

  @override
  String get helpTipsCard4Title => 'Pemberian Formula';

  @override
  String get helpTipsCard4Subtitle =>
      'Memilih, mencampur, menyimpan, botol berirama.';

  @override
  String get helpTipsCard4Point1 =>
      'Formula bayi yang diperkaya zat besi apa pun yang cocok untuk bayi Anda baik-baik saja — mahal ≠ lebih baik.';

  @override
  String get helpTipsCard4Point2 =>
      'Selalu ikuti rasio air-ke-bubuk yang tepat pada kaleng; jangan pernah mengencerkan atau memekatkan.';

  @override
  String get helpTipsCard4Point3 =>
      'Gunakan air yang aman; untuk bayi muda rebus dan dinginkan air jika disarankan.';

  @override
  String get helpTipsCard4Point4 =>
      'Buang formula yang dibiarkan pada suhu ruangan selama lebih dari 1 jam setelah makan dimulai.';

  @override
  String get helpTipsCard4Point5 =>
      'Botol yang sudah disiapkan bertahan hingga 24 jam di kulkas — jangan pernah memanaskan kembali dua kali.';

  @override
  String get helpTipsCard4Point6 =>
      'Coba pemberian botol berirama: pegang bayi tegak, botol horizontal, biarkan bayi jeda.';

  @override
  String get helpTipsCard4Point7 =>
      'Mengganti merek jarang memperbaiki kerewelan — bicaralah dengan dokter Anda sebelum mengganti.';

  @override
  String get helpTipsCard5Title => 'Tidur – Jadwal & Tidur Aman';

  @override
  String get helpTipsCard5Subtitle =>
      'Jam berdasarkan usia, tidur siang, bangun malam, ABC tidur aman.';

  @override
  String get helpTipsCard5Point1 =>
      'ABC tidur aman: Sendiri (Alone), di punggung (Back), di tempat tidur bayi (Crib) — setiap tidur, setiap saat.';

  @override
  String get helpTipsCard5Point2 =>
      'Jaga tempat tidur bayi tetap kosong: tanpa bantal, selimut, bumper, atau mainan lunak di tahun pertama.';

  @override
  String get helpTipsCard5Point3 =>
      'Bayi baru lahir tidur 14–17 jam dalam waktu singkat; pada usia 6 bulan banyak yang tidur lebih lama di malam hari.';

  @override
  String get helpTipsCard5Point4 =>
      'Perhatikan jendela bangun, bukan jam — bayi yang terlalu lelah lebih sulit untuk tidur.';

  @override
  String get helpTipsCard5Point5 =>
      'Rutinitas sebelum tidur yang singkat dan konsisten (mandi, makan, lagu) menandakan tidur akan datang.';

  @override
  String get helpTipsCard5Point6 =>
      'Bangun malam hari adalah normal hingga tahun pertama — mereka berkurang secara bertahap.';

  @override
  String get helpTipsCard5Point7 =>
      'Berbagi kamar (bukan berbagi tempat tidur) setidaknya selama 6 bulan pertama.';

  @override
  String get helpTipsCard6Title => 'Memahami Tangisan';

  @override
  String get helpTipsCard6Subtitle => 'Jenis tangisan dan cara menenangkan.';

  @override
  String get helpTipsCard6Point1 =>
      'Tangisan lapar berirama dan meningkat; tangisan sakit tiba-tiba dan bernada tinggi.';

  @override
  String get helpTipsCard6Point2 =>
      'Jalankan daftar periksa: lapar → popok → lelah → terlalu panas/dingin → butuh kenyamanan.';

  @override
  String get helpTipsCard6Point3 =>
      '5 S menenangkan sebagian besar bayi: bedong (swaddle), posisi samping (side-hold), shush, ayun (swing), isap (suck).';

  @override
  String get helpTipsCard6Point4 =>
      'Tangisan \"jam penyihir\" malam hari memuncak sekitar 6 minggu dan mereda pada 3–4 bulan.';

  @override
  String get helpTipsCard6Point5 =>
      'Kolik = 3+ jam menangis, 3+ hari seminggu pada bayi sehat — itu berlalu, itu bukan salah Anda.';

  @override
  String get helpTipsCard6Point6 =>
      'Tidak apa-apa untuk meletakkan bayi dengan aman dan mengambil napas 5 menit.';

  @override
  String get helpTipsCard6Point7 =>
      'Suara tangisan tidak biasa, lemah, atau dengan demam? Hubungi dokter anak Anda.';

  @override
  String get helpTipsCard7Title => 'Tonggak Pertumbuhan';

  @override
  String get helpTipsCard7Subtitle => 'Target berat, tinggi, lingkar kepala.';

  @override
  String get helpTipsCard7Point1 =>
      'Kebanyakan bayi mendapatkan kembali berat lahir mereka pada 2 minggu dan menggandakannya pada ~5 bulan.';

  @override
  String get helpTipsCard7Point2 =>
      'Mengikuti kurva pertumbuhan MEREKA SENDIRI lebih penting daripada angka tunggal apa pun.';

  @override
  String get helpTipsCard7Point3 =>
      'Lacak berat, panjang, dan lingkar kepala pada setiap pemeriksaan.';

  @override
  String get helpTipsCard7Point4 =>
      'Lompatan besar terjadi sekitar lonjakan pertumbuhan: ~3 minggu, 6 minggu, 3 bulan, 6 bulan.';

  @override
  String get helpTipsCard7Point5 =>
      'Rentang tonggak perkembangan lebar — merangkak kapan saja 6–11 bulan adalah normal.';

  @override
  String get helpTipsCard7Point6 =>
      'Catat pengukuran di Pelacak untuk melihat kurva dari waktu ke waktu.';

  @override
  String get helpTipsCard7Point7 =>
      'Melewati dua garis persentil ke atas atau ke bawah? Layak didiskusikan dengan dokter Anda.';

  @override
  String get helpTipsCard8Title => 'Tumbuh Gigi';

  @override
  String get helpTipsCard8Subtitle =>
      'Tanda, menenangkan, dan apa yang BUKAN tumbuh gigi.';

  @override
  String get helpTipsCard8Point1 =>
      'Gigi pertama biasanya muncul antara 4–10 bulan (rentang normal yang besar).';

  @override
  String get helpTipsCard8Point2 =>
      'Tanda nyata: air liur berlebih, mengunyah segalanya, gusi bengkak, kerewelan ringan.';

  @override
  String get helpTipsCard8Point3 =>
      'BUKAN tumbuh gigi: demam tinggi, diare, ruam — temui dokter untuk itu.';

  @override
  String get helpTipsCard8Point4 =>
      'Tenangkan dengan teether dingin (bukan beku) atau kain lap dingin yang bersih untuk dikunyah.';

  @override
  String get helpTipsCard8Point5 =>
      'Hindari gel/kalung tumbuh gigi — mereka membawa risiko nyata dan sedikit manfaat.';

  @override
  String get helpTipsCard8Point6 =>
      'Mulai menyikat dari gigi pertama dengan sedikit pasta gigi berfluoride seukuran butiran beras.';

  @override
  String get helpTipsCard9Title => 'Mandi & Perawatan Kulit';

  @override
  String get helpTipsCard9Subtitle =>
      'Frekuensi mandi, perawatan tali pusat, kulit kering.';

  @override
  String get helpTipsCard9Point1 =>
      '2–3 kali mandi seminggu sudah cukup untuk bayi muda — mandi setiap hari mengeringkan kulit.';

  @override
  String get helpTipsCard9Point2 =>
      'Mandi spons sampai tunggul tali pusat lepas (1–3 minggu); jaga tunggul tetap kering.';

  @override
  String get helpTipsCard9Point3 =>
      'Suhu air ~37–38°C — selalu tes dengan pergelangan tangan atau siku Anda terlebih dahulu.';

  @override
  String get helpTipsCard9Point4 =>
      'Jangan pernah meninggalkan bayi tanpa pengawasan di air, bahkan untuk sesaat.';

  @override
  String get helpTipsCard9Point5 =>
      'Pelembap bebas pewangi setelah mandi membantu kulit kering atau bersisik.';

  @override
  String get helpTipsCard9Point6 =>
      'Jerawat bayi dan cradle cap ringan adalah normal dan hilang dengan sendirinya.';

  @override
  String get helpTipsCard10Title => 'Dasar-Dasar Popok';

  @override
  String get helpTipsCard10Subtitle =>
      'Frekuensi ganti, pencegahan ruam dan perawatan.';

  @override
  String get helpTipsCard10Point1 =>
      'Harapkan 6–10 kali ganti popok sehari pada minggu-minggu bayi baru lahir.';

  @override
  String get helpTipsCard10Point2 =>
      'Ganti segera setelah setiap buang air besar; semalam, ganti saat makan sudah cukup kecuali kotor.';

  @override
  String get helpTipsCard10Point3 =>
      'Cegah ruam: ganti segera, tepuk kering, dan berikan waktu bebas popok setiap hari.';

  @override
  String get helpTipsCard10Point4 =>
      'Krim pelindung seng oksida tebal pada tanda kemerahan pertama bekerja paling baik.';

  @override
  String get helpTipsCard10Point5 =>
      'Ruam yang merah cerah, melepuh, atau berlangsung 3+ hari memerlukan pemeriksaan dokter.';

  @override
  String get helpTipsCard10Point6 =>
      'Lap dari depan ke belakang, terutama untuk anak perempuan.';

  @override
  String get helpTipsCard11Title => 'Tummy Time & Bermain';

  @override
  String get helpTipsCard11Subtitle =>
      'Membangun leher yang kuat dan otak yang bahagia.';

  @override
  String get helpTipsCard11Point1 =>
      'Mulai tummy time sejak hari pertama: 2–3 menit, beberapa kali sehari, selalu bangun dan diawasi.';

  @override
  String get helpTipsCard11Point2 =>
      'Bangun hingga total 15–30 menit sehari pada 2–3 bulan.';

  @override
  String get helpTipsCard11Point3 =>
      'Bayi membencinya? Coba tummy time dada-ke-dada atau handuk yang digulung di bawah lengan.';

  @override
  String get helpTipsCard11Point4 =>
      'Berbicara, bernyanyi, dan membacakan buku untuk bayi Anda adalah \"mainan\" pembangun otak terbaik.';

  @override
  String get helpTipsCard11Point5 =>
      'Pola kontras tinggi memikat bayi baru lahir; benda rumah tangga sederhana mengalahkan mainan mewah.';

  @override
  String get helpTipsCard11Point6 =>
      'Tidak ada waktu layar sebelum 18 bulan (panggilan video dengan keluarga tidak apa-apa).';

  @override
  String get helpTipsCard12Title => 'Kapan Harus Menghubungi Dokter';

  @override
  String get helpTipsCard12Subtitle =>
      'Bendera merah yang harus diketahui setiap orang tua.';

  @override
  String get helpTipsCard12Point1 =>
      'Di bawah 3 bulan dengan demam ≥ 38°C (100.4°F): hubungi segera — siang atau malam.';

  @override
  String get helpTipsCard12Point2 =>
      'Kesulitan bernapas, bibir biru, atau mendengkur dengan setiap napas = darurat.';

  @override
  String get helpTipsCard12Point3 =>
      'Tanda dehidrasi: lebih sedikit popok basah, tidak ada air mata, ubun-ubun cekung.';

  @override
  String get helpTipsCard12Point4 =>
      'Tidak mau makan selama beberapa kali berturut-turut, atau memuntahkan semuanya (terutama muntah hijau).';

  @override
  String get helpTipsCard12Point5 =>
      'Lemas yang tidak biasa, sulit dibangunkan, atau tangisan bernada tinggi yang tidak bisa ditenangkan.';

  @override
  String get helpTipsCard12Point6 =>
      'Ruam yang tidak pudar saat ditekan dengan gelas.';

  @override
  String get helpTipsCard12Point7 =>
      'Percayai insting Anda — Anda paling mengenal bayi Anda; itu tidak pernah \"mengganggu\" dokter.';

  @override
  String get helpfulVideosScreenTitle => 'Video Bermanfaat';

  @override
  String get helpfulVideosSubtitle =>
      'Topik YouTube pilihan untuk orang tua baru';

  @override
  String get helpfulVideosWatchOnYoutube => 'Tonton di YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Tidak dapat membuka YouTube. Apakah sudah terinstal?';

  @override
  String get helpfulVideosUnableToConnect =>
      'Tidak dapat terhubung ke router platform tautan.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Menyusui';

  @override
  String get helpfulVideosGoodLatchTitle =>
      'Cara Mendapatkan Pelekatan yang Baik';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Panduan langkah demi langkah untuk mencapai pelekatan dalam yang mencegah nyeri puting dan memastikan transfer ASI yang efisien.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Meningkatkan Suplai ASI';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Tips berbasis bukti untuk meningkatkan produksi ASI termasuk frekuensi menyusui dan posisi.';

  @override
  String get helpfulVideosPositionsTitle => 'Posisi Menyusui';

  @override
  String get helpfulVideosPositionsDescription =>
      'Cradle hold, cross-cradle, football hold, dan side-lying — temukan posisi paling nyaman untuk Anda.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Memompa dan Menyimpan ASI';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Cara menggunakan pompa ASI secara efektif dan pedoman penyimpanan aman untuk ASI perah.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Pijat Bayi';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'Pijat Bayi India dengan Minyak';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Teknik maalish tradisional menggunakan minyak kelapa atau wijen — meningkatkan ikatan, pertumbuhan, dan tidur.';

  @override
  String get helpfulVideosColicMassageTitle =>
      'Pijat Bayi untuk Meredakan Kolik';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Pijatan perut lembut yang membantu meredakan gas terjebak dan nyeri kolik pada bayi.';

  @override
  String get helpfulVideosFullBodyMassageTitle =>
      'Rutinitas Pijat Seluruh Tubuh Bayi';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Rutinitas pijat lengkap dari kepala hingga kaki untuk bayi baru lahir dan bayi muda — aman dan menenangkan.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Pelatihan Tidur';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Menyiapkan Rutinitas Sebelum Tidur';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Cara membuat rutinitas sebelum tidur yang konsisten dan menenangkan yang menandakan waktu tidur ke otak bayi Anda.';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'Pedoman Tidur Aman (Pencegahan SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Rekomendasi tidur aman AAP — kembali tidur, permukaan kokoh, berbagi kamar, dan lainnya.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Memahami Jendela Bangun';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Cara mengatur waktu tidur siang berdasarkan jendela bangun yang sesuai usia untuk mencegah kelelahan berlebih dan bangun malam.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Metode Pelatihan Tidur Lembut';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Ikhtisar metode Ferber, metode fading, dan pendekatan tanpa tangisan — pro, kontra, dan cara memilih.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Menenangkan Tangisan';

  @override
  String get helpfulVideosFiveSTitle => '5 S Harvey Karp untuk Menenangkan';

  @override
  String get helpfulVideosFiveSDescription =>
      'Swaddle, Side/Stomach, Shush, Swing, Suck — metode terbukti untuk menenangkan bayi baru lahir yang rewel dengan cepat.';

  @override
  String get helpfulVideosSwaddleTitle => 'Cara Membedong Bayi Baru Lahir';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Teknik membedong yang benar yang menjaga bayi tetap nyaman, aman, dan tidur lebih lama tanpa melonggar.';

  @override
  String get helpfulVideosColicTitle => 'Memahami Kolik';

  @override
  String get helpfulVideosColicDescription =>
      'Apa itu kolik, apa penyebabnya, dan strategi berbasis bukti yang dapat membantu mengurangi tangisan intens.';

  @override
  String get helpfulVideosBabywearingTitle =>
      'Menggendong Bayi untuk Menenangkan Tangisan';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Bagaimana menggendong bayi mengurangi tangisan, mendukung perkembangan, dan membiarkan Anda tetap bebas tangan.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Makanan Pertama';

  @override
  String get helpfulVideosStartingSolidsTitle =>
      'Memulai Makanan Padat pada 6 Bulan';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Tanda kesiapan untuk makanan padat, apa yang ditawarkan pertama kali, dan cara memperkenalkan rasa baru dengan aman.';

  @override
  String get helpfulVideosBlwTitle => 'Panduan Baby-Led Weaning';

  @override
  String get helpfulVideosBlwDescription =>
      'Pengantar BLW — menawarkan finger food lunak sejak awal alih-alih pure, dan cara melakukannya dengan aman.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => 'Makanan Pertama Bayi India';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, air dal, bubur ragi, dan makanan tradisional India lainnya yang sempurna untuk pemakan pertama kali.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Memperkenalkan Alergen dengan Aman';

  @override
  String get helpfulVideosAllergensDescription =>
      'Cara dan kapan memperkenalkan alergen utama (kacang, telur, produk susu, ikan) untuk mengurangi risiko alergi.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Setiap orang tua terkadang merasa kewalahan.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Anda tidak harus sempurna — cukup hadir.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Meminta bantuan adalah tanda kekuatan.';

  @override
  String get reassuranceMsgBabyKnowsLove =>
      'Bayi Anda tahu Anda mencintai mereka.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Fase ini akan berlalu.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Istirahatlah saat Anda bisa.';

  @override
  String get reassuranceMsgYouAreEnough => 'Anda sudah cukup.';

  @override
  String get reassuranceMsgTrustInstincts => 'Percayai insting Anda.';

  @override
  String get reassuranceMsgOkayToCry => 'Tidak apa-apa untuk menangis juga.';

  @override
  String get reassuranceMsgNotAlone => 'Anda tidak sendirian.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Fakta bahwa Anda khawatir berarti Anda adalah orang tua yang baik.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Kemajuan di atas kesempurnaan — setiap hari.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Yayasan Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Saluran bantuan kesehatan mental gratis 24/7 — hubungi kapan saja, siang atau malam.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'Konseling psikologis gratis — Senin–Sabtu, 8 pagi hingga 10 malam.';

  @override
  String get reassuranceHelplineSnehiName => 'Saluran Bantuan Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Dukungan emosional dan pencegahan bunuh diri — Senin–Jumat, 8 pagi hingga 10 malam.';

  @override
  String get reassuranceAppBarTitle => 'Anda Melakukannya dengan Baik';

  @override
  String get reassuranceSupportHelplinesTitle => 'Saluran Bantuan Dukungan';

  @override
  String get reassuranceMoreRemindersTitle => 'Pengingat Lainnya';

  @override
  String get reassuranceReminderForYouLabel => 'PENGINGAT UNTUK ANDA';

  @override
  String get reassuranceTapForNextLabel =>
      'Ketuk untuk konteks templat berikutnya';

  @override
  String get reassuranceBreathingExerciseTitle => 'Latihan Pernapasan';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Pernapasan kotak 4-4-4 untuk menenangkan sistem saraf Anda';

  @override
  String get reassuranceReadyLabel => 'Siap';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Tarik Napas';

  @override
  String get reassuranceBreathPhaseHold => 'Tahan';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Buang Napas';

  @override
  String get reassuranceBreathPhaseRest => 'Istirahat';

  @override
  String get reassuranceBreathChipIn => 'Tarik';

  @override
  String get reassuranceBreathChipHold => 'Tahan';

  @override
  String get reassuranceBreathChipOut => 'Buang';

  @override
  String get reassuranceStopExerciseButton => 'Berhenti Latihan';

  @override
  String get reassuranceStartBreathingButton => 'Mulai Bernapas';

  @override
  String get reassuranceCallButton => 'Hubungi';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Siklus selesai: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Tidak dapat membuka dialer untuk $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Pelacak Air';

  @override
  String get waterTrackerAppBarSubtitle => 'Jaga diri Anda tetap terhidrasi.';

  @override
  String get waterTrackerTodaysLogTitle => 'Catatan Hari Ini';

  @override
  String get waterTrackerErrorLoadingData => 'Kesalahan memuat data';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'dari target ${goal}ml';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Tambah Cepat';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Tidak dapat menyimpan — periksa koneksi Anda dan coba lagi.';

  @override
  String get vaccinationAgeBirth => 'Lahir';

  @override
  String get vaccinationAge6Weeks => '6 Minggu';

  @override
  String get vaccinationAge10Weeks => '10 Minggu';

  @override
  String get vaccinationAge14Weeks => '14 Minggu';

  @override
  String get vaccinationAge6Months => '6 Bulan';

  @override
  String get vaccinationAge9Months => '9 Bulan';

  @override
  String get vaccinationAge12Months => '12 Bulan';

  @override
  String get vaccinationAge15Months => '15 Bulan';

  @override
  String get vaccinationAge18Months => '18 Bulan';

  @override
  String get vaccinationAge2Years => '2 Tahun';

  @override
  String get vaccinationAge4To6Years => '4–6 Tahun';

  @override
  String get vaccinationScheduleTitle => 'Jadwal Vaksinasi';

  @override
  String get vaccinationTrackImmunizationSubtitle => 'Lacak tonggak imunisasi.';

  @override
  String get vaccinationSetupBabyFirstTitle =>
      'Atur detail bayi terlebih dahulu';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Tambahkan tanggal lahir bayi Anda agar kami dapat membuat jadwal vaksinasi yang dipersonalisasi.';

  @override
  String get vaccinationAppBarTitle => 'Vaksinasi';

  @override
  String get vaccinationAppBarSubtitle =>
      'Lacak vaksin anak Anda dan tetap terlindungi';

  @override
  String get vaccinationOnTrackTitle => 'Anda berada di jalur yang benar';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaksin terlambat',
      one: '1 vaksin terlambat',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody =>
      'Tidak ada vaksin yang terlambat saat ini.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Silakan konsultasikan dengan dokter anak Anda.';

  @override
  String get vaccinationGivenLabel => 'vaksin diberikan';

  @override
  String get vaccinationCompletedLabel => 'Selesai';

  @override
  String get vaccinationAgeGroupsTitle => 'Kelompok Usia';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Lacak vaksin berdasarkan usia';

  @override
  String get vaccinationSearchHint => 'Cari vaksin atau penyakit...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Tidak ada vaksin dalam kelompok usia ini.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Tidak ada kecocokan untuk \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Jatuh tempo pada';

  @override
  String get vaccinationStatusLabel => 'Status';

  @override
  String get vaccinationStatusDone => 'SELESAI';

  @override
  String get vaccinationStatusOverdue => 'TERLAMBAT';

  @override
  String get vaccinationStatusUpcoming => 'Mendatang';

  @override
  String get vaccinationNotesLabel => 'Catatan';

  @override
  String get vaccinationAddNoteLabel => 'Tambah Catatan';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title tidak ditandai';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title ditandai selesai';
  }

  @override
  String get vaccinationUndoButton => 'Batalkan';

  @override
  String get vaccinationMarkDoneButton => 'Tandai Selesai';

  @override
  String get vaccinationStatusCompleted => 'Selesai';

  @override
  String get vaccinationStatusDueNow => 'Jatuh Tempo Sekarang';
}
