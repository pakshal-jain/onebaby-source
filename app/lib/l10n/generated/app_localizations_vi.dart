// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'Thoát ứng dụng?';

  @override
  String get shellExitAppBody => 'Bạn có chắc chắn muốn thoát OneBaby không?';

  @override
  String get shellCancelButton => 'Hủy';

  @override
  String get shellExitButton => 'Thoát';

  @override
  String get shellNavHome => 'Trang chủ';

  @override
  String get shellNavCry => 'Tiếng khóc';

  @override
  String get shellNavSleep => 'Giấc ngủ';

  @override
  String get shellNavRemind => 'Nhắc nhở';

  @override
  String get shellNavProfile => 'Hồ sơ';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI CHĂM SÓC BÉ CHO CHA MẸ THÔNG THÁI';

  @override
  String get splashLoading => 'ĐANG TẢI...';

  @override
  String get toolCryAnalyzerTitle => 'Phân tích tiếng khóc';

  @override
  String get toolCryAnalyzerDescription =>
      'Sử dụng AI để hiểu ý nghĩa tiếng khóc của bé.';

  @override
  String get toolSleepPredictionTitle => 'Dự đoán giấc ngủ';

  @override
  String get toolSleepPredictionDescription =>
      'Dự đoán thời điểm ngủ tiếp theo bằng AI.';

  @override
  String get toolTrackerTitle => 'Theo dõi';

  @override
  String get toolTrackerDescription =>
      'Ghi lại ăn uống, giấc ngủ, tã, tăng trưởng & tóm tắt.';

  @override
  String get toolVaccinationTitle => 'Lịch tiêm chủng';

  @override
  String get toolVaccinationDescription =>
      'Theo dõi lịch tiêm phòng và hoàn thành.';

  @override
  String get toolDietChartTitle => 'Thực đơn ăn dặm';

  @override
  String get toolDietChartDescription =>
      'Gợi ý thực phẩm và kế hoạch ăn dặm phù hợp độ tuổi.';

  @override
  String get toolUsefulTipsTitle => 'Mẹo hữu ích';

  @override
  String get toolUsefulTipsDescription =>
      'Lời khuyên nuôi dạy con dựa trên bằng chứng khoa học.';

  @override
  String get toolMythbustersTitle => 'Giải mã lầm tưởng';

  @override
  String get toolMythbustersDescription =>
      'Đính chính các quan niệm sai lầm phổ biến về chăm sóc bé.';

  @override
  String get toolHealthRecordsTitle => 'Hồ sơ sức khỏe';

  @override
  String get toolHealthRecordsDescription => 'Hồ sơ sức khỏe điện tử cho bé.';

  @override
  String get toolRemindersTitle => 'Nhắc nhở';

  @override
  String get toolRemindersDescription =>
      'Lên lịch và quản lý các nhắc nhở cho bé.';

  @override
  String get toolSoundsTitle => 'Âm thanh';

  @override
  String get toolSoundsDescription =>
      'Tiếng ồn trắng và nhạc ru giúp bé ngủ ngon.';

  @override
  String get toolCommunityChatTitle => 'Trò chuyện cộng đồng';

  @override
  String get toolCommunityChatDescription =>
      'Kết nối và chia sẻ với các bậc cha mẹ khác.';

  @override
  String get toolMemoriesTitle => 'Kỷ niệm';

  @override
  String get toolMemoriesDescription =>
      'Lưu giữ các cột mốc và khoảnh khắc đáng nhớ.';

  @override
  String get toolMilestonesTitle => 'Cột mốc phát triển';

  @override
  String get toolMilestonesDescription =>
      'Ăn mừng từng bước nhỏ (lần đầu cười, ngồi, bò…).';

  @override
  String get allToolsAvailableFeaturesTitle => 'Tính năng khả dụng';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count Mô-đun tùy chỉnh';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'Không tìm thấy mô-đun nào khớp với \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'Tất cả công cụ';

  @override
  String get allToolsScreenSubtitle =>
      'Khám phá các phím tắt & tính năng\nnuôi dạy con tùy chỉnh.';

  @override
  String get allToolsSearchHint => 'Tìm kiếm công cụ...';

  @override
  String get allToolsUtilityTag => 'TIỆN ÍCH';

  @override
  String get milestonesScreenTitle => 'Cột mốc phát triển';

  @override
  String get milestonesScreenSubtitle => 'Ăn mừng từng bước nhỏ ❤';

  @override
  String get milestoneProgressHeading => 'Tiến trình cột mốc';

  @override
  String get milestonesHeroTitle =>
      'Theo dõi những khoảnh khắc đặc biệt của bé';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'Cột mốc đã đạt được';

  @override
  String get milestonesNoNeedToTypeTitle => 'Không cần nhập liệu!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'Chỉ cần nhấn khi bé thực hiện. Chúng tôi sẽ ghi lại ngày cho bạn.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days ngày';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months tháng $days ngày';
  }

  @override
  String babyAgeDisplayDays(int days) {
    return '$days ngày tuổi';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    return '$weeks tuần tuổi';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    return '$months tháng tuổi';
  }

  @override
  String babyAgeDisplayYears(int years) {
    return '$years tuổi';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    return '$years tuổi $months tháng';
  }

  @override
  String get milestoneNotYetLabel => 'Chưa đạt';

  @override
  String get milestoneMarkAsDoneButton => 'Đánh dấu đã hoàn thành';

  @override
  String get milestoneFirstSmileTitle => 'Lần đầu mỉm cười';

  @override
  String get milestoneFirstSmileSubtitle => 'Mỉm cười lần đầu tiên';

  @override
  String get milestoneFirstLaughTitle => 'Lần đầu cười thành tiếng';

  @override
  String get milestoneFirstLaughSubtitle => 'Cười lớn';

  @override
  String get milestoneRollsOverTitle => 'Lật người';

  @override
  String get milestoneRollsOverSubtitle => 'Lật từ bụng ra lưng';

  @override
  String get milestoneFirstSitTitle => 'Lần đầu ngồi';

  @override
  String get milestoneFirstSitSubtitle => 'Ngồi mà không cần hỗ trợ';

  @override
  String get milestoneFirstCrawlTitle => 'Lần đầu bò';

  @override
  String get milestoneFirstCrawlSubtitle => 'Bò bằng tay và đầu gối';

  @override
  String get milestoneFirstStandTitle => 'Lần đầu đứng';

  @override
  String get milestoneFirstStandSubtitle => 'Đứng có hỗ trợ';

  @override
  String get milestoneWaveByeTitle => 'Vẫy tay chào';

  @override
  String get milestoneWaveByeSubtitle => 'Vẫy tay tạm biệt';

  @override
  String get milestoneFirstClapTitle => 'Lần đầu vỗ tay';

  @override
  String get milestoneFirstClapSubtitle => 'Vỗ hai tay vào nhau';

  @override
  String get milestoneFirstWordTitle => 'Từ đầu tiên';

  @override
  String get milestoneFirstWordSubtitle => 'Nói từ đầu tiên';

  @override
  String get milestoneFirstStepsTitle => 'Những bước đi đầu tiên';

  @override
  String get milestoneFirstStepsSubtitle => 'Đi bộ mà không cần hỗ trợ';

  @override
  String get trackerAppBarTitle => 'Theo dõi bé';

  @override
  String get trackerAppBarSubtitle => 'Theo dõi · Chăm sóc · Tăng trưởng';

  @override
  String get trackerLogsButton => 'Nhật ký';

  @override
  String get trackerUndoButton => 'HOÀN TÁC';

  @override
  String get trackerSectionFeed => 'ĂN UỐNG';

  @override
  String trackerCountToday(int count) {
    return '$count lần hôm nay';
  }

  @override
  String get trackerBreastfeedingHeading => 'Cho bú mẹ';

  @override
  String get trackerBottleSolidHeading => 'Bình sữa & ăn dặm';

  @override
  String get updateRequiredTitle => 'Cập nhật One Baby';

  @override
  String get updateRequiredBody =>
      'Phiên bản này đã cũ. Vui lòng cập nhật để tiếp tục dùng One Baby — chỉ mất một chút.';

  @override
  String get updateRequiredButton => 'Cập nhật ngay';

  @override
  String get updateRequiredStoreError =>
      'Không mở được cửa hàng. Vui lòng tìm One Baby trên Google Play.';

  @override
  String get trackerBreastfeedingLeft => 'Bú bên\nTrái';

  @override
  String get trackerBreastfeedingRight => 'Bú bên\nPhải';

  @override
  String get trackerTapToStop => 'Nhấn để dừng';

  @override
  String get trackerTapToStart => 'Nhấn để bắt đầu';

  @override
  String get trackerTapToLog => 'Nhấn để ghi lại';

  @override
  String get trackerLabelBottle => 'Bình sữa';

  @override
  String get trackerLabelSolidFood => 'Ăn dặm';

  @override
  String get trackerLabelSolid => 'Thức ăn';

  @override
  String get trackerLabelDiaper => 'Tã';

  @override
  String get trackerLabelSleep => 'Giấc ngủ';

  @override
  String get trackerLabelPump => 'Hút sữa';

  @override
  String get trackerLabelTemperature => 'Nhiệt độ';

  @override
  String get trackerPumpUppercase => 'HÚT SỮA';

  @override
  String get trackerPumpingInProgress => 'ĐANG HÚT…';

  @override
  String get trackerDiaperUppercase => 'TÃ';

  @override
  String get trackerSleepUppercase => 'GIẤC NGỦ';

  @override
  String get trackerAwake => 'Thức';

  @override
  String get trackerSleepingEllipsis => 'Đang ngủ...';

  @override
  String get trackerBabyIsSleepingNow => 'Bé đang ngủ';

  @override
  String get trackerBabyIsCurrentlyAwake => 'Bé hiện đang thức';

  @override
  String get trackerStartSleepButton => 'Bắt đầu ngủ';

  @override
  String get trackerStopSleepButton => 'Dừng ngủ';

  @override
  String get trackerGrowthUppercase => 'TĂNG TRƯỞNG';

  @override
  String get trackerGrowthMetricWeight => 'Cân nặng';

  @override
  String get trackerGrowthMetricHeight => 'Chiều cao';

  @override
  String get trackerGrowthMetricHead => 'Vòng đầu';

  @override
  String get trackerHeadCircumference => 'Chu vi vòng đầu';

  @override
  String get trackerLatestEntry => 'Ghi chép gần nhất';

  @override
  String get trackerTemperatureUppercase => 'NHIỆT ĐỘ';

  @override
  String get trackerTempStatusLow => 'Thấp';

  @override
  String get trackerTempStatusHigh => 'Cao';

  @override
  String get trackerTempStatusNormal => 'Bình thường';

  @override
  String get trackerDiaperWet => 'Ướt';

  @override
  String get trackerDiaperDirty => 'Bẩn';

  @override
  String get trackerDiaperMixed => 'Cả hai';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return 'Đã ghi $label';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'Quá ngắn để ghi lại — giấc ngủ đã bị hủy';

  @override
  String get trackerLogSyncFailedError =>
      'Chỉ được lưu trên thiết bị này — kiểm tra kết nối và thử đồng bộ lại.';

  @override
  String get trackerSleepStarted => 'Đã bắt đầu ngủ';

  @override
  String get trackerPumpStarted => 'Đã bắt đầu hút sữa';

  @override
  String trackerBreastSideStarted(String side) {
    return 'Đã bắt đầu bú bên $side';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'Bú bên $side';
  }

  @override
  String get trackerPumpSessionLabel => 'Phiên hút sữa';

  @override
  String get trackerSleepStreamLabel => 'Giấc ngủ';

  @override
  String get trackerStopButton => 'DỪNG';

  @override
  String get trackerLogAFeedTitle => 'Ghi lại bữa ăn';

  @override
  String get trackerPickLoggingCategory => 'Chọn danh mục ghi lại';

  @override
  String get trackerStartLeft => 'Bắt đầu bên trái';

  @override
  String get trackerStartRight => 'Bắt đầu bên phải';

  @override
  String get trackerEnterVolume => 'Nhập dung tích';

  @override
  String get trackerFoodName => 'Tên món ăn';

  @override
  String get trackerBottleFeedTitle => 'Bú bình';

  @override
  String get trackerHowMuchDidBabyDrink => 'Bé đã uống bao nhiêu?';

  @override
  String get trackerCancelButton => 'Hủy';

  @override
  String get trackerManualFeedTitle => 'Thêm cữ bú';

  @override
  String get trackerManualFeedSubtitle => 'Ghi lại cữ bú đã diễn ra';

  @override
  String get trackerStartOrManualSubtitle => 'Bạn muốn ghi lại thế nào?';

  @override
  String get trackerStartTimerLabel => 'Bắt đầu hẹn giờ';

  @override
  String get trackerStartTimerHint => 'Theo dõi trực tiếp từ bây giờ';

  @override
  String get trackerEnterManuallyLabel => 'Nhập thủ công';

  @override
  String get trackerEnterManuallyHint => 'Đã diễn ra — chọn thời gian';

  @override
  String get trackerManualPumpTitle => 'Thêm hút sữa';

  @override
  String get trackerManualPumpSubtitle => 'Ghi lại lần hút sữa đã diễn ra';

  @override
  String get trackerManualSleepTitle => 'Thêm giấc ngủ';

  @override
  String get trackerManualSleepSubtitle => 'Ghi lại giấc ngủ đã diễn ra';

  @override
  String trackerManualStartedAt(String time) {
    return 'Bắt đầu $time';
  }

  @override
  String get trackerManualToday => 'Hôm nay';

  @override
  String get trackerManualMinutesSuffix => 'phút';

  @override
  String get trackerManualLogButton => 'Ghi lại';

  @override
  String get trackerManualDurationError => 'Nhập thời lượng từ 1 đến 1440 phút';

  @override
  String get trackerSaveDataButton => 'Lưu dữ liệu';

  @override
  String get trackerEnterVolumeRangeError => 'Nhập dung tích từ 1 đến 500 ml';

  @override
  String get trackerSolidFoodTitle => 'Ăn dặm';

  @override
  String get trackerWhatDidBabyEat => 'Bé đã ăn gì?';

  @override
  String get trackerSolidFoodHint => 'VD: Chuối nghiền, cháo';

  @override
  String get trackerSaveLogButton => 'Lưu nhật ký';

  @override
  String get trackerDiaperChangeTitle => 'Thay tã';

  @override
  String get trackerWhatKindWasIt => 'Loại nào?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'Hoàn thành phiên hút sữa';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'Bạn đã hút được bao nhiêu? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'Bỏ qua dung tích';

  @override
  String get trackerConfirmSaveButton => 'Xác nhận lưu';

  @override
  String get trackerLogGrowthTitle => 'Ghi lại tăng trưởng';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'Bạn đang thêm chỉ số nào?';

  @override
  String get trackerSaveButton => 'Lưu';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'Nhập $metric từ $lo đến $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'Ghi lại nhiệt độ';

  @override
  String get trackerWhatsBabysTemperature => 'Nhiệt độ của bé là bao nhiêu?';

  @override
  String get trackerLogTemperatureButton => 'Ghi nhiệt độ';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'Nhập nhiệt độ từ $lo đến $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'Phân tích tiếng khóc';

  @override
  String get homeSlideCryAnalyzerSubtitle => 'Hiểu tiếng khóc của bé với AI';

  @override
  String get homeSlideCryAnalyzerButton => 'Phân tích ngay';

  @override
  String get homeSlideHealthRecordTitle => 'Hồ sơ sức khỏe';

  @override
  String get homeSlideTrackerTitle => 'Theo dõi bé';

  @override
  String get homeQuickToolDietChart => 'Thực đơn';

  @override
  String get homeQuickToolSounds => 'Âm thanh';

  @override
  String get homeQuickToolVaccination => 'Tiêm chủng';

  @override
  String get homeQuickToolCommunity => 'Cộng đồng';

  @override
  String get homeQuickToolMilestones => 'Cột mốc';

  @override
  String get homeQuickToolMemories => 'Kỷ niệm';

  @override
  String get homeGreetingHello => 'Xin chào,';

  @override
  String get homeDefaultBabyName => 'Bé yêu';

  @override
  String get homeWelcomeGreeting => 'Chào mừng 👋';

  @override
  String get homeSleepPredictionTitle => 'Dự đoán giấc ngủ';

  @override
  String get homeSleepPredictionPromptDefault =>
      'Dự đoán thời điểm ngủ tiếp theo của bé một cách chính xác.';

  @override
  String get homeViewSleepPredictionButton => 'Xem dự đoán';

  @override
  String get homeSmartToolsSectionTitle => 'CÔNG CỤ THÔNG MINH';

  @override
  String get homeSectionViewAll => 'Xem tất cả';

  @override
  String get homeTodaysRhythmTitle => 'Nhịp sinh hoạt hôm nay';

  @override
  String get homeTimeAxis12Am => '12 SA';

  @override
  String get homeTimeAxis6Am => '6 SA';

  @override
  String get homeTimeAxis12Pm => '12 CH';

  @override
  String get homeTimeAxis6Pm => '6 CH';

  @override
  String get homeQuickLogSectionTitle => 'GHI NHANH';

  @override
  String get homeQuickLogFeedTitle => 'Ăn';

  @override
  String get homeQuickLogSleepTitle => 'Ngủ';

  @override
  String get homeQuickLogPumpTitle => 'Hút';

  @override
  String get homeQuickLogDiaperTitle => 'Tã';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần',
      one: '1 lần',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giấc',
      one: '1 giấc',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'Mẹo trong ngày';

  @override
  String get homeOpenFullTrackerButton => 'Mở trình theo dõi đầy đủ →';

  @override
  String get homeLogAFeedSheetTitle => 'Ghi lại bữa ăn';

  @override
  String get homeFeedOptionBreastLeft => 'Bú mẹ — Trái';

  @override
  String get homeFeedLabelBreastLeft => 'Bú Trái';

  @override
  String get homeFeedOptionBreastRight => 'Bú mẹ — Phải';

  @override
  String get homeFeedLabelBreastRight => 'Bú Phải';

  @override
  String get homeFeedOptionBottle => 'Bình sữa — nhập ml';

  @override
  String get homeBottleFeedSheetTitle => 'Bú bình';

  @override
  String get homeFeedLabelBottle => 'Bình sữa';

  @override
  String get homeFeedOptionSolid => 'Ăn dặm — nhập tên';

  @override
  String get homeSolidFoodSheetTitle => 'Ăn dặm';

  @override
  String get homeSolidFoodHint => 'VD: Chuối nghiền';

  @override
  String get homeFeedLabelSolid => 'Ăn dặm';

  @override
  String get homeLogPumpingSheetTitle => 'Ghi lại hút sữa';

  @override
  String get homePumpLabel => 'Hút sữa';

  @override
  String get homeLogDiaperSheetTitle => 'Ghi lại thay tã';

  @override
  String get homeDiaperKindWet => 'Ướt';

  @override
  String get homeDiaperKindDirty => 'Bẩn';

  @override
  String get homeDiaperKindMixed => 'Cả hai';

  @override
  String get homeDiaperLabel => 'Tã';

  @override
  String get homeAmountVolumeError => 'Nhập dung tích từ 1 đến 500 ml';

  @override
  String get homeGenericSaveButton => 'Lưu';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return 'Đã ghi $label · $note';
  }

  @override
  String homeEntryLogged(String label) {
    return 'Đã ghi $label';
  }

  @override
  String get homeTipDailyRoutine =>
      'Thiết lập thói quen trước khi ngủ giúp bé ngủ nhanh hơn.';

  @override
  String get homeTipTummyTime =>
      'Nằm sấp khi thức giúp bé phát triển cơ cổ và vai.';

  @override
  String get homeTipHungerCues =>
      'Phản hồi sớm các dấu hiệu đói — mút tay, tìm ti thường xuất hiện trước khi khóc.';

  @override
  String get homeTipDimRoom =>
      'Phòng tối và yên tĩnh giúp bé phân biệt ngày và đêm.';

  @override
  String get homeTipTalkSing =>
      'Trò chuyện và hát cho bé nghe giúp phát triển ngôn ngữ từ ngày đầu.';

  @override
  String get homeTipBurping =>
      'Vỗ ợ hơi giữa và sau mỗi bữa ăn để giảm đầy hơi.';

  @override
  String get homeTipWakeWindows =>
      'Chú ý thời gian thức: bé quá mệt sẽ khó đi vào giấc ngủ hơn.';

  @override
  String get homeTipSkinToSkin =>
      'Tiếp xúc da kề da giúp bé bình tĩnh và điều hòa thân nhiệt.';

  @override
  String get homeTipSterilise =>
      'Tiệt trùng bình sữa và rửa tay trước khi chuẩn bị bữa ăn.';

  @override
  String get homeTipWetDiapers =>
      'Theo dõi tã ướt — 6 tã trở lên mỗi ngày thường là dấu hiệu bé bú tốt.';

  @override
  String get homeTipCereal =>
      'Không thêm ngũ cốc vào bình sữa trừ khi bác sĩ chỉ định.';

  @override
  String get homeTipReadDaily =>
      'Đọc sách cho bé hàng ngày — trẻ sơ sinh rất thích nhịp điệu giọng nói của bạn.';

  @override
  String get homeTipOneFoodAtATime =>
      'Thử từng loại thực phẩm mới và đợi 3 ngày trước khi thử món tiếp theo.';

  @override
  String get homeTipBareCrib =>
      'Giữ cũi trống: không gối, chăn hay đồ chơi để đảm bảo an toàn.';

  @override
  String get bottomNavHome => 'Trang chủ';

  @override
  String get bottomNavCry => 'Tiếng khóc';

  @override
  String get bottomNavQuickLog => 'Ghi nhanh';

  @override
  String get bottomNavReminders => 'Nhắc nhở';

  @override
  String get bottomNavProfile => 'Hồ sơ';

  @override
  String get phoneOtpInvalidNumber => 'Nhập số điện thoại 10 chữ số hợp lệ';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'Mã đã gửi đến +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'Nhập mã';

  @override
  String get phoneOtpLoginTitle => 'Đăng nhập bằng điện thoại';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'Chúng tôi đã gửi mã 6 chữ số đến +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'Chúng tôi sẽ gửi mã 6 chữ số để xác minh số điện thoại của bạn.';

  @override
  String get phoneOtpMobileNumberHint => 'Số điện thoại';

  @override
  String get phoneOtpSendCodeButton => 'Gửi mã';

  @override
  String get phoneOtpVerifyContinueButton => 'Xác minh & Tiếp tục';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'Gửi lại mã sau $seconds giây';
  }

  @override
  String get phoneOtpResendCodeButton => 'Gửi lại mã';

  @override
  String get phoneOtpChangeNumberButton => 'Đổi số điện thoại';

  @override
  String get authEnterEmailFirst =>
      'Nhập email của bạn ở trên, sau đó nhấn Quên mật khẩu.';

  @override
  String get authResetLinkSentIfExists =>
      'Nếu tài khoản tồn tại, liên kết đặt lại mật khẩu đã được gửi.';

  @override
  String get authResetEmailFailed =>
      'Không thể gửi email đặt lại. Vui lòng thử lại.';

  @override
  String get authYourNameLabel => 'Tên của bạn';

  @override
  String get authYourNameHint => 'VD: Nguyễn Văn A';

  @override
  String get authNameRequiredError => 'Tên là bắt buộc';

  @override
  String get authEmailAddressLabel => 'Địa chỉ email';

  @override
  String get authEmailAddressHint => 'ban@example.com';

  @override
  String get authEmailRequiredError => 'Email là bắt buộc';

  @override
  String get authEmailInvalidError => 'Nhập email hợp lệ';

  @override
  String get authPasswordLabel => 'Mật khẩu';

  @override
  String get authPasswordHint => 'Tối thiểu 6 ký tự';

  @override
  String get authPasswordRequiredError => 'Mật khẩu là bắt buộc';

  @override
  String get authPasswordTooShortError => 'Mật khẩu phải có ít nhất 8 ký tự';

  @override
  String get authPasswordComplexityError =>
      'Mật khẩu phải chứa cả chữ cái và số';

  @override
  String get authForgotPasswordLink => 'Quên mật khẩu?';

  @override
  String get authSignInButton => 'Đăng nhập';

  @override
  String get authSignUpButton => 'Đăng ký';

  @override
  String get authOrContinueWith => 'hoặc tiếp tục với';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'Điện thoại';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'Chưa có tài khoản? ';

  @override
  String get authHaveAccountPrompt => 'Đã có tài khoản? ';

  @override
  String get authContinueAsDemo => 'Tiếp tục với bản dùng thử';

  @override
  String get authGoogleSignInUnavailable =>
      'Đăng nhập Google không khả dụng — thiếu cấu hình.';

  @override
  String get authGoogleSignInFailed =>
      'Đăng nhập Google thất bại. Vui lòng thử lại.';

  @override
  String get authAppleSignInFailed =>
      'Đăng nhập Apple thất bại. Vui lòng thử lại.';

  @override
  String get babyDetailsPhotoPickerError => 'Không thể mở trình chọn ảnh';

  @override
  String get babyDetailsSelectDobError => 'Vui lòng chọn ngày sinh của bé';

  @override
  String get babyDetailsSelectGenderError => 'Vui lòng chọn giới tính của bé';

  @override
  String get babyDetailsDefaultBabyName => 'Bé yêu';

  @override
  String get babyDetailsSaveError => 'Không thể lưu. Vui lòng thử lại.';

  @override
  String get babyDetailsAppBarTitle => 'Thông tin về bé';

  @override
  String get babyDetailsAppBarSubtitle => 'Hãy cá nhân hóa hành trình của bé';

  @override
  String get babyDetailsNameLabel => 'Tên bé (tùy chọn)';

  @override
  String get babyDetailsNameHint => 'Cún Con';

  @override
  String get babyDetailsBirthDateLabel => 'Ngày sinh';

  @override
  String get babyDetailsSelectDatePlaceholder => 'Chọn ngày';

  @override
  String get babyDetailsGenderLabel => 'Giới tính';

  @override
  String get babyDetailsGenderBoy => 'Bé trai';

  @override
  String get babyDetailsGenderGirl => 'Bé gái';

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
  String get babyDetailsDimensionsLabel => 'Chỉ số';

  @override
  String get babyDetailsOptionalTag => '(tùy chọn)';

  @override
  String get babyDetailsHeightLabel => 'Chiều cao';

  @override
  String get babyDetailsWeightLabel => 'Cân nặng';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'Chu vi vòng đầu';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'Lưu thông tin';

  @override
  String get babyDetailsSkipButton => 'Bỏ qua lúc này';

  @override
  String get languageChooseYourLanguageTitle => 'Chọn ngôn ngữ';

  @override
  String get languageChangeAnytimeInSettings =>
      'Bạn có thể thay đổi bất cứ lúc nào trong Cài đặt.';

  @override
  String get languageSearchHint => 'Tìm kiếm ngôn ngữ';

  @override
  String get languageNoLanguagesFound => 'Không tìm thấy ngôn ngữ';

  @override
  String get languageTrySearchingDifferentKeywords =>
      'Thử tìm kiếm với từ khóa khác';

  @override
  String get languageRecommendedSectionTitle => 'ĐỀ XUẤT';

  @override
  String get languageIndianLanguagesSectionTitle => 'NGÔN NGỮ ẤN ĐỘ';

  @override
  String languageCountLanguages(int count) {
    return '$count ngôn ngữ';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'NGÔN NGỮ QUỐC GIA';

  @override
  String languageCountCountries(int count) {
    return '$count quốc gia';
  }

  @override
  String get languageShowLess => 'Thu gọn';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count ngôn ngữ khác';
  }

  @override
  String get languageIndianLanguagesLabel => 'Ngôn ngữ Ấn Độ';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count quốc gia khác';
  }

  @override
  String get languageCountryLanguagesLabel => 'Ngôn ngữ quốc gia';

  @override
  String get languageContinueButton => 'Tiếp tục';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'Thêm ngôn ngữ Ấn Độ';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'Các ngôn ngữ Ấn Độ khác sẽ sớm có mặt!';

  @override
  String get languageMoreCountriesDialogTitle => 'Thêm quốc gia';

  @override
  String get languageMoreCountriesDialogBody =>
      'Các quốc gia khác sẽ sớm có mặt!';

  @override
  String get languageOkButton => 'OK';

  @override
  String get adminTabDashboard => 'Bảng điều khiển';

  @override
  String get adminTabUsers => 'Người dùng';

  @override
  String get adminTabMessages => 'Tin nhắn';

  @override
  String get adminTabPrompts => 'Lời nhắc';

  @override
  String get adminTabSamples => 'Mẫu';

  @override
  String get adminTabTools => 'Công cụ';

  @override
  String get adminPanelTitle => 'Bảng quản trị';

  @override
  String get adminNoAccessTitle => 'Không có quyền truy cập';

  @override
  String get adminAccessRequiredBody => 'Yêu cầu quyền quản trị';

  @override
  String get adminStatTotalUsers => 'Tổng người dùng';

  @override
  String get adminStatActiveUsers => 'Người dùng hoạt động';

  @override
  String get adminStatMessages => 'Tin nhắn';

  @override
  String get adminStatCryAnalyses => 'Phân tích tiếng khóc';

  @override
  String get adminStatPrompts => 'Lời nhắc';

  @override
  String get adminStatCrySamples => 'Mẫu tiếng khóc';

  @override
  String get adminDashboardHeading => 'Bảng điều khiển quản trị';

  @override
  String get adminPlatformOverviewSubtitle => 'Tổng quan nền tảng One Baby';

  @override
  String get adminPlatformStatsHeading => 'Thống kê nền tảng';

  @override
  String get adminSearchUsersHint => 'Tìm kiếm người dùng…';

  @override
  String get adminFilterAll => 'Tất cả';

  @override
  String get adminFilterAdmins => 'Quản trị viên';

  @override
  String get adminFilterUsers => 'Người dùng';

  @override
  String get adminFilterBanned => 'Đã chặn';

  @override
  String get adminNoUsersFound => 'Không tìm thấy người dùng';

  @override
  String adminErrorWithMessage(String message) {
    return 'Lỗi: $message';
  }

  @override
  String get adminDeleteUserTitle => 'Xóa người dùng';

  @override
  String adminDeleteUserBody(String name) {
    return 'Xóa $name? Hành động này không thể hoàn tác.';
  }

  @override
  String get adminCancelButton => 'Hủy';

  @override
  String get adminDeleteButton => 'Xóa';

  @override
  String get adminUnknownLabel => 'Không xác định';

  @override
  String get adminBadgeAdmin => 'Quản trị viên';

  @override
  String get adminBadgeBanned => 'Đã chặn';

  @override
  String get adminMakeAdminAction => 'Đặt làm quản trị viên';

  @override
  String get adminRemoveAdminAction => 'Gỡ quyền quản trị';

  @override
  String get adminUnbanUserAction => 'Bỏ chặn người dùng';

  @override
  String get adminBanUserAction => 'Chặn người dùng';

  @override
  String adminSelectedCount(int count) {
    return '$count đã chọn';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count tin nhắn';
  }

  @override
  String get adminSelectAction => 'Chọn';

  @override
  String get adminNoMessages => 'Không có tin nhắn';

  @override
  String get adminDeleteMessageTitle => 'Xóa tin nhắn';

  @override
  String get adminDeleteMessageBody =>
      'Xóa tin nhắn này? Hành động này không thể hoàn tác.';

  @override
  String get adminDeleteMessagesTitle => 'Xóa tin nhắn';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'Xóa $count tin nhắn?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'Người dùng';

  @override
  String adminPromptsCount(int count) {
    return '$count lời nhắc';
  }

  @override
  String get adminNewButton => 'Mới';

  @override
  String get adminNoPrompts => 'Không có lời nhắc';

  @override
  String get adminEditPromptTitle => 'Chỉnh sửa lời nhắc';

  @override
  String get adminNewPromptTitle => 'Lời nhắc mới';

  @override
  String get adminNameFieldLabel => 'Tên';

  @override
  String get adminContentFieldLabel => 'Nội dung';

  @override
  String get adminSaveButton => 'Lưu';

  @override
  String get adminDeletePromptTitle => 'Xóa lời nhắc';

  @override
  String adminDeletePromptBody(String name) {
    return 'Xóa \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'lời nhắc này';

  @override
  String get adminUntitledLabel => 'Không tiêu đề';

  @override
  String get adminBadgeActive => 'Hoạt động';

  @override
  String adminSamplesCount(int count) {
    return '$count mẫu';
  }

  @override
  String get adminNoCrySamples => 'Không có mẫu tiếng khóc';

  @override
  String get adminEditSampleTitle => 'Chỉnh sửa mẫu';

  @override
  String get adminNewCrySampleTitle => 'Mẫu tiếng khóc mới';

  @override
  String get adminLabelFieldHint => 'Nhãn (VD: Đói)';

  @override
  String get adminAudioUrlFieldLabel => 'URL âm thanh';

  @override
  String get adminNotesFieldLabel => 'Ghi chú';

  @override
  String get adminDeleteSampleTitle => 'Xóa mẫu';

  @override
  String adminDeleteSampleBody(String label) {
    return 'Xóa \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'mẫu này';

  @override
  String get adminToggleToolVisibilityBody =>
      'Bật/tắt hiển thị công cụ cho tất cả người dùng';

  @override
  String get adminHiddenToolsSaved => 'Đã lưu các công cụ ẩn';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'Lưu công cụ ẩn thất bại: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'Phân tích tiếng khóc';

  @override
  String get adminDefaultToolSleepTracker => 'Theo dõi giấc ngủ';

  @override
  String get adminDefaultToolDailyTracker => 'Theo dõi hàng ngày';

  @override
  String get adminDefaultToolVaccination => 'Tiêm chủng';

  @override
  String get adminDefaultToolReminders => 'Nhắc nhở';

  @override
  String get adminDefaultToolMemories => 'Kỷ niệm';

  @override
  String get adminDefaultToolCommunity => 'Cộng đồng';

  @override
  String get adminDefaultToolSoothingSounds => 'Âm thanh thư giãn';

  @override
  String get adminDefaultToolTipsAdvice => 'Mẹo & Lời khuyên';

  @override
  String get adminDefaultToolWaterTracker => 'Theo dõi nước';

  @override
  String get notificationsScreenTitle => 'Thông báo';

  @override
  String get notificationsTimeJustNow => 'Vừa xong';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes phút trước';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours giờ trước';
  }

  @override
  String get notificationsTimeYesterday => 'Hôm qua';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days ngày trước';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks tuần trước';
  }

  @override
  String get notificationsEmptyTitle => 'Chưa có thông báo';

  @override
  String get notificationsEmptyBody =>
      'Bạn đã cập nhật tất cả! Chúng tôi sẽ thông báo cho bạn về các nhắc nhở, cột mốc và mẹo hữu ích.';

  @override
  String get notificationsSetReminderButton => 'Đặt nhắc nhở';

  @override
  String get notificationsErrorTitle => 'Không thể tải thông báo';

  @override
  String get notificationsErrorBody => 'Kiểm tra kết nối và thử lại.';

  @override
  String get notificationsTryAgainButton => 'Thử lại';

  @override
  String get communityScreenTitle => 'Cộng đồng';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 tháng';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 tháng';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 tháng';

  @override
  String get communityCategorySleep => 'Giấc ngủ';

  @override
  String get communityLoadError => 'Không thể tải cộng đồng';

  @override
  String get communityComposerHint => 'Nhập nội dung...';

  @override
  String get communityPostFailed => 'Không thể đăng — thử lại';

  @override
  String get communityHideReplies => 'Ẩn phản hồi';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xem $count phản hồi khác',
      one: 'Xem 1 phản hồi khác',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'Phụ huynh';

  @override
  String get communityMenuDelete => 'Xóa bài viết';

  @override
  String get communityMenuReport => 'Báo cáo bài viết';

  @override
  String get communityMenuBlock => 'Chặn người dùng này';

  @override
  String get communityDeleteConfirmTitle => 'Xóa bài viết này?';

  @override
  String get communityReportedToast =>
      'Cảm ơn bạn đã báo cáo. Chúng tôi sẽ xem xét bài viết này.';

  @override
  String get communityBlockedToast =>
      'Bạn sẽ không còn thấy bài viết của người dùng này.';

  @override
  String get communityRulesTitle => 'Quy tắc cộng đồng';

  @override
  String get communityRulesBody =>
      'Đây là không gian thân thiện và hỗ trợ dành cho cha mẹ. Khi đăng bài, bạn đồng ý không chia sẻ nội dung lăng mạ, thù ghét, tình dục hoặc quấy rối, hay thư rác. Bài đăng vi phạm các quy tắc này sẽ bị xóa, và bạn có thể báo cáo hoặc chặn bất kỳ ai vi phạm.';

  @override
  String get communityRulesAgree => 'Tôi đồng ý';

  @override
  String get communityPostRejected =>
      'Bài đăng của bạn có ngôn từ không được phép ở đây. Vui lòng chỉnh sửa và thử lại.';

  @override
  String get communityRetryButton => 'Thử lại';

  @override
  String get communityEmptyState =>
      'Chưa có bài viết nào. Hãy là người đầu tiên chào hỏi!';

  @override
  String get searchScreenHint => 'Tìm kiếm công cụ, mẹo, màn hình…';

  @override
  String get searchEmptyStateTitle => 'Bạn đang tìm gì?';

  @override
  String get searchEmptyStateSubtitle =>
      'Tìm kiếm công cụ, màn hình và mẹo hữu ích ở một nơi.';

  @override
  String get searchSuggestionSleep => 'Giấc ngủ';

  @override
  String get searchSuggestionFeed => 'Ăn uống';

  @override
  String get searchSuggestionCry => 'Tiếng khóc';

  @override
  String get searchSuggestionVaccine => 'Tiêm chủng';

  @override
  String get searchSuggestionSounds => 'Âm thanh';

  @override
  String get searchSuggestionTips => 'Mẹo';

  @override
  String searchNoResultsForQuery(String query) {
    return 'Không có kết quả cho \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'Thử từ khóa khác hoặc duyệt Tất cả công cụ.';

  @override
  String get searchBrowseAllToolsButton => 'Duyệt tất cả công cụ';

  @override
  String get searchItemCryAnalyzerTitle => 'Phân tích tiếng khóc';

  @override
  String get searchItemCryAnalyzerSubtitle => 'Hiểu ý nghĩa tiếng khóc của bé';

  @override
  String get searchItemSleepTrackerTitle => 'Theo dõi giấc ngủ';

  @override
  String get searchItemSleepTrackerSubtitle =>
      'Ghi lại và theo dõi mọi giấc ngủ';

  @override
  String get searchItemSleepAnalysisTitle => 'Phân tích giấc ngủ';

  @override
  String get searchItemSleepAnalysisSubtitle =>
      'Biểu đồ và thông tin từ dữ liệu giấc ngủ';

  @override
  String get searchItemSleepPredictionTitle => 'Dự đoán giấc ngủ';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'Dự đoán thời điểm ngủ tiếp theo bằng AI';

  @override
  String get searchItemFeedTrackerTitle => 'Theo dõi ăn uống';

  @override
  String get searchItemFeedTrackerSubtitle =>
      'Theo dõi bú bình, ăn dặm và nước';

  @override
  String get searchItemBreastfeedingTitle => 'Cho bú mẹ';

  @override
  String get searchItemBreastfeedingSubtitle =>
      'Thời gian và ghi lại các phiên bú mẹ';

  @override
  String get searchItemWaterTrackerTitle => 'Theo dõi nước';

  @override
  String get searchItemWaterTrackerSubtitle =>
      'Theo dõi lượng nước uống hàng ngày';

  @override
  String get searchItemVaccinationTitle => 'Tiêm chủng';

  @override
  String get searchItemVaccinationSubtitle => 'Lịch tiêm phòng và theo dõi';

  @override
  String get searchItemDietChartTitle => 'Thực đơn ăn dặm';

  @override
  String get searchItemDietChartSubtitle => 'Gợi ý thực phẩm theo độ tuổi';

  @override
  String get searchItemMemoriesTitle => 'Kỷ niệm';

  @override
  String get searchItemMemoriesSubtitle =>
      'Lưu giữ các cột mốc và khoảnh khắc đáng nhớ';

  @override
  String get searchItemSoundsTitle => 'Âm thanh';

  @override
  String get searchItemSoundsSubtitle => 'Tiếng ồn trắng và nhạc ru cho bé';

  @override
  String get searchItemTipsHelpTitle => 'Mẹo & Hỗ trợ';

  @override
  String get searchItemTipsHelpSubtitle =>
      'Mẹo nuôi dạy con dựa trên bằng chứng theo độ tuổi';

  @override
  String get searchItemMythBustersTitle => 'Giải mã lầm tưởng';

  @override
  String get searchItemMythBustersSubtitle =>
      'Đính chính các quan niệm sai lầm về chăm sóc bé';

  @override
  String get searchItemHelpfulVideosTitle => 'Video hữu ích';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'Video chọn lọc về ăn uống, giấc ngủ và hơn thế nữa';

  @override
  String get searchItemReassuranceTitle => 'An tâm';

  @override
  String get searchItemReassuranceSubtitle =>
      'Lời nhắc nhẹ nhàng cho cha mẹ lần đầu';

  @override
  String get searchItemCommunityTitle => 'Cộng đồng';

  @override
  String get searchItemCommunitySubtitle =>
      'Kết nối và chia sẻ với các bậc cha mẹ khác';

  @override
  String get searchItemRemindersTitle => 'Nhắc nhở';

  @override
  String get searchItemRemindersSubtitle =>
      'Đặt cảnh báo tùy chỉnh cho ăn uống và thuốc';

  @override
  String get searchItemHealthRecordsTitle => 'Hồ sơ sức khỏe';

  @override
  String get searchItemHealthRecordsSubtitle =>
      'Hồ sơ sức khỏe điện tử được mã hóa cho bé';

  @override
  String get searchItemMilestonesTitle => 'Cột mốc phát triển';

  @override
  String get searchItemMilestonesSubtitle =>
      'Ăn mừng từng bước nhỏ (lần đầu cười, ngồi, bò…)';

  @override
  String get searchItemProfileTitle => 'Hồ sơ';

  @override
  String get searchItemProfileSubtitle => 'Xem và cập nhật cài đặt tài khoản';

  @override
  String get searchItemNotificationsTitle => 'Thông báo';

  @override
  String get searchItemNotificationsSubtitle => 'Xem tất cả thông báo gần đây';

  @override
  String get ehrCategoryAll => 'Tất cả';

  @override
  String get ehrCategoryDoctorVisit => 'Khám bác sĩ';

  @override
  String get ehrCategoryPrescription => 'Đơn thuốc';

  @override
  String get ehrCategoryAllergy => 'Dị ứng';

  @override
  String get ehrCategoryLabResults => 'Kết quả xét nghiệm';

  @override
  String get ehrScreenTitle => 'Hồ sơ sức khỏe';

  @override
  String get ehrScreenSubtitle =>
      'Quản lý và truy cập thông tin sức khỏe an toàn';

  @override
  String get ehrAddButton => 'Thêm';

  @override
  String get ehrDataProtectedBanner => 'Dữ liệu của bạn được bảo vệ và mã hóa';

  @override
  String get ehrPrivacyFooterTitle => 'Quyền riêng tư của bạn là ưu tiên';

  @override
  String get ehrPrivacyFooterBody =>
      'Chúng tôi sử dụng mã hóa tiêu chuẩn ngành để giữ thông tin sức khỏe của bạn riêng tư và an toàn.';

  @override
  String get ehrDeleteRecordTitle => 'Xóa hồ sơ?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'Xóa \"$title\"? Hành động này không thể hoàn tác.';
  }

  @override
  String get ehrDeleteButton => 'Xóa';

  @override
  String get ehrAttachmentFallback => 'Tệp đính kèm';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'Không có hồ sơ khớp';

  @override
  String get ehrNoRecordsYetTitle => 'Chưa có hồ sơ sức khỏe';

  @override
  String get ehrTryDifferentFilterBody => 'Thử chọn bộ lọc danh mục khác.';

  @override
  String get ehrEmptyStateBody =>
      'Thêm các lần khám bác sĩ, đơn thuốc, dị ứng và kết quả xét nghiệm để tiện theo dõi.';

  @override
  String get ehrAddFirstRecordButton => 'Thêm hồ sơ đầu tiên';

  @override
  String get ehrGalleryPermissionError =>
      'Không thể mở thư viện — kiểm tra quyền truy cập ảnh';

  @override
  String get ehrFileTooLargeError => 'Tệp quá lớn — tối đa 5 MB';

  @override
  String get ehrPickDocumentError => 'Không thể chọn tài liệu';

  @override
  String get ehrTitleRequiredError => 'Vui lòng thêm tiêu đề';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'Vui lòng đính kèm tài liệu hoặc ảnh cho $category';
  }

  @override
  String get ehrNewRecordTitle => 'Hồ sơ sức khỏe mới';

  @override
  String get ehrEditRecordTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get ehrTitleFieldLabel => 'Tiêu đề';

  @override
  String get ehrTitleFieldHint => 'VD: Khám nhi';

  @override
  String get ehrCategoryFieldLabel => 'Danh mục';

  @override
  String get ehrDateFieldLabel => 'Ngày';

  @override
  String get ehrDetailsFieldLabel => 'Chi tiết';

  @override
  String get ehrDetailsFieldHint => 'Ghi chú, liều lượng, tên bác sĩ, v.v.';

  @override
  String get ehrAttachmentRequiredLabel => 'Tệp đính kèm (bắt buộc)';

  @override
  String get ehrAttachmentOptionalLabel => 'Tệp đính kèm (tùy chọn)';

  @override
  String get ehrAttachedFileFallback => 'Tệp đã đính kèm';

  @override
  String get ehrPhotoButton => 'Ảnh';

  @override
  String get ehrDocumentButton => 'Tài liệu';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'Ghi âm tiếng khóc và nhận thông tin từ AI trong vài giây.';

  @override
  String get cryAnalyzerConsentTitle => 'Phân tích tiếng khóc bằng AI';

  @override
  String get cryAnalyzerConsentBody =>
      'Chúng tôi ghi lại một đoạn âm thanh ngắn và gửi đến máy chủ bảo mật để AI phân tích.\n\n• Âm thanh được xử lý trong bộ nhớ và không bao giờ được lưu lại\n• Chỉ kết quả (VD: \"Đói\") được lưu trong lịch sử\n• Bạn có thể xóa lịch sử bất cứ lúc nào';

  @override
  String get cryAnalyzerConsentCancelButton => 'Hủy';

  @override
  String get cryAnalyzerConsentContinueButton => 'Tiếp tục';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'Đã ghi bữa ăn ✓';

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
      'Cho bé bú — bú mẹ hoặc bình, theo thói quen của bé.';

  @override
  String get cryStepsHungry2 =>
      'Để ý dấu hiệu đói, như bé rúc tìm vú hoặc mút tay.';

  @override
  String get cryStepsHungry3 => 'Vỗ ợ hơi cho bé giữa và sau cữ bú.';

  @override
  String get cryStepsSleepy1 => 'Giảm ánh sáng và giữ phòng yên tĩnh.';

  @override
  String get cryStepsSleepy2 => 'Ôm bé sát vào lòng và đung đưa nhẹ nhàng.';

  @override
  String get cryStepsSleepy3 =>
      'Đặt bé nằm ngửa khi bé buồn ngủ nhưng vẫn còn thức.';

  @override
  String get cryStepsPain1 => 'Kiểm tra tã và thay nếu tã ướt hoặc bẩn.';

  @override
  String get cryStepsPain2 =>
      'Bế bé thẳng người để ợ hơi, hoặc xoa bụng bé nhẹ nhàng.';

  @override
  String get cryStepsPain3 =>
      'Đảm bảo bé không quá nóng hay quá lạnh và quần áo không bó chật.';

  @override
  String get cryStepsAttention1 => 'Bế bé lên và ôm bé sát vào lòng.';

  @override
  String get cryStepsAttention2 =>
      'Nói chuyện hoặc hát khẽ và nhìn vào mắt bé trìu mến.';

  @override
  String get cryStepsAttention3 =>
      'Nếu xung quanh ồn ào hay đông người, hãy chuyển sang phòng yên tĩnh hơn.';

  @override
  String get cryStepsUncertain1 => 'Ôm bé sát vào lòng và dỗ dành nhẹ nhàng.';

  @override
  String get cryStepsUncertain2 =>
      'Kiểm tra những điều cơ bản: tã, cữ bú gần nhất và thân nhiệt.';

  @override
  String get cryStepsUncertain3 =>
      'Nếu tiếng khóc nghe khác thường với bé, hãy gọi bác sĩ nhi khoa.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'Quyền truy cập micro đã tắt. Bật trong Cài đặt để ghi âm.';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'Yêu cầu quyền truy cập micro.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'Không thể bắt đầu ghi âm. Vui lòng thử lại.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'Quá ngắn. Hãy ghi âm ít nhất vài giây.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'Tôi không nghe thấy tiếng khóc — hãy đưa lại gần bé và thử lại.';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'Có lỗi khi phân tích. Vui lòng thử lại.';

  @override
  String get cryAnalyzerGenericError => 'Có lỗi xảy ra. Vui lòng thử lại.';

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
  String get cryAnalyzerAnalyzingEllipsis => 'Đang phân tích…';

  @override
  String get cryAnalyzerTapToRecord => 'Nhấn để ghi âm';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed giây / $max giây';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'Chúng tôi ở đây để giúp bạn hiểu bé hơn.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'Riêng tư';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'Dữ liệu của bạn luôn an toàn';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'Đáng tin cậy';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'Được các bậc cha mẹ tin dùng';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '$count lượt phân tích còn lại hôm nay';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'Phân tích gần đây';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% CHẮC CHẮN';
  }

  @override
  String get cryAnalyzerResultHmm => 'HMM...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'DỰ ĐOÁN $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'BÉ CÓ VẺ $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'Tiếng khóc không đủ rõ ràng — hãy coi đây là gợi ý và tin vào bản năng của bạn.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'Có thể là: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'Nếu tiếng khóc kéo dài hoặc bất thường, hãy tin vào bản năng và liên hệ bác sĩ.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'Cần làm gì bây giờ';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'Ghi lại bữa ăn tiếp theo';

  @override
  String get cryAnalyzerStartSleepInTrackerButton =>
      'Bắt đầu giấc ngủ trong trình theo dõi';

  @override
  String get cryAnalyzerFeedbackThanks => 'Cảm ơn phản hồi của bạn!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'Kết quả này đúng không?';

  @override
  String get cryAnalyzerListenAgainButton => 'Nghe lại';

  @override
  String get cryAnalyzerDoneButton => 'Xong';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'Đây là hướng dẫn, không phải chẩn đoán y khoa. · $count lượt còn lại';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'Đây là hướng dẫn, không phải chẩn đoán y khoa.';

  @override
  String get cryAnalyzerTryAgainButton => 'Thử lại';

  @override
  String get cryAnalyzerOpenSettingsButton => 'Mở cài đặt';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'vừa xong';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes phút trước';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours giờ trước';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days ngày trước';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'Bữa ăn gần nhất:';

  @override
  String get memoriesScreenTitle => 'Kỷ niệm';

  @override
  String get memoriesScreenSubtitle => 'Trân trọng từng khoảnh khắc nhỏ ⭐';

  @override
  String get memoriesAddMemoryButton => 'Thêm kỷ niệm';

  @override
  String get memoriesDeleteConfirmTitle => 'Xóa kỷ niệm?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'Xóa \"$title\"? Hành động này không thể hoàn tác.';
  }

  @override
  String get memoriesCancelButton => 'Hủy';

  @override
  String get memoriesDeleteButton => 'Xóa';

  @override
  String get memoriesDeletedToast => 'Đã xóa kỷ niệm';

  @override
  String get memoriesDeleteFailedToast => 'Xóa kỷ niệm thất bại';

  @override
  String get memoriesSavedToast => 'Đã lưu kỷ niệm!';

  @override
  String get memoriesSaveFailedToast =>
      'Không thể lưu — kiểm tra kết nối và thử lại';

  @override
  String get memoriesRetryButton => 'Thử lại';

  @override
  String get memoriesNoMemoriesYet =>
      'Chưa có kỷ niệm nào. Nhấn bên dưới để bắt đầu!';

  @override
  String get memoriesGalleryPermissionError =>
      'Không thể mở thư viện — kiểm tra quyền truy cập ảnh';

  @override
  String get memoriesTakePhoto => 'Chụp ảnh';

  @override
  String get memoriesChooseFromGallery => 'Chọn từ thư viện';

  @override
  String get memoriesCameraError =>
      'Không mở được máy ảnh. Bạn có thể chọn ảnh từ thư viện.';

  @override
  String get memoriesTitleRequiredError =>
      'Vui lòng thêm tiêu đề cho kỷ niệm này';

  @override
  String get memoriesAddNewMemoryTitle => 'Thêm kỷ niệm mới';

  @override
  String get memoriesTapToAddPhoto => 'Nhấn để thêm ảnh';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'Ảnh được lưu an toàn với tài khoản của bạn và chỉ bạn mới thấy. Tránh ảnh có thông tin nhạy cảm.';

  @override
  String get memoriesTitleFieldLabel => 'Tiêu đề *';

  @override
  String get memoriesTitleFieldHint => 'VD: Lần đầu cười, bước đi đầu tiên…';

  @override
  String get memoriesNoteFieldLabel => 'Ghi chú (tùy chọn)';

  @override
  String get memoriesNoteFieldHint => 'Mô tả khoảnh khắc đặc biệt này…';

  @override
  String get memoriesSaveMemoryButton => 'Lưu kỷ niệm';

  @override
  String get memoriesEmptyTitle => 'Thêm kỷ niệm đầu tiên';

  @override
  String get memoriesEmptyBody => 'Nhấn nút + ở trên để thêm\nảnh hoặc video.';

  @override
  String get memoriesFeaturePrivateTitle => 'Riêng tư & Bảo mật';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'Chỉ bạn mới có thể xem kỷ niệm của mình.';

  @override
  String get memoriesFeatureBackupTitle => 'Sao lưu tự động';

  @override
  String get memoriesFeatureBackupSubtitle =>
      'Kỷ niệm của bạn luôn an toàn với chúng tôi.';

  @override
  String get memoriesFeatureTimelineTitle => 'Dòng thời gian';

  @override
  String get memoriesFeatureTimelineSubtitle => 'Xem bé lớn lên từng ngày.';

  @override
  String get memoriesSafeFooterTitle => 'Kỷ niệm của bạn được an toàn';

  @override
  String get memoriesSafeFooterBody =>
      'Chúng tôi giữ kỷ niệm của bạn riêng tư và bảo mật.';

  @override
  String get userProfileUpdatedSuccess => 'Hồ sơ đã cập nhật thành công!';

  @override
  String get userProfileEditTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get userProfileTapToChangePhoto => 'Nhấn để thay đổi ảnh';

  @override
  String get userProfileDisplayNameLabel => 'Tên hiển thị';

  @override
  String get userProfileYourNameHint => 'Tên của bạn';

  @override
  String get userProfileEmailLabel => 'Email';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'Lưu thay đổi';

  @override
  String get userProfileEmptyNameError => 'Tên hiển thị không được để trống';

  @override
  String get userProfileSaveFailedError =>
      'Lưu hồ sơ thất bại. Vui lòng thử lại.';

  @override
  String get profileSetUpBabyDetailsFirst => 'Thiết lập thông tin bé trước';

  @override
  String get profilePhotoUpdated => 'Đã cập nhật ảnh';

  @override
  String get profilePhotoUpdateFailed => 'Không thể cập nhật ảnh';

  @override
  String get profileMetricWeight => 'Cân nặng';

  @override
  String get profileMetricHeight => 'Chiều cao';

  @override
  String get profileMetricHeadCircumference => 'Chu vi vòng đầu';

  @override
  String get profileWeightHint => 'VD: 5.2';

  @override
  String get profileHeightHint => 'VD: 62.0';

  @override
  String get profileHeadHint => 'VD: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'Cập nhật $metric';
  }

  @override
  String get profileSignOutTitle => 'Đăng xuất';

  @override
  String get profileSignOutConfirmBody => 'Bạn có chắc không?';

  @override
  String get profileSignOutButton => 'Đăng xuất';

  @override
  String get profileWeightLabel => 'CÂN NẶNG';

  @override
  String get profileHeightLabel => 'CHIỀU CAO';

  @override
  String get profileHeadCircLabel => 'VÒNG ĐẦU';

  @override
  String get profileEditBabyDetails => 'Chỉnh sửa thông tin bé';

  @override
  String get profileEditBabyDetailsSubtitle => 'Tên, ngày sinh, chỉ số';

  @override
  String get profileNotifications => 'Thông báo';

  @override
  String get profileNotificationsSubtitle => 'Cảnh báo & âm thanh';

  @override
  String get profileLanguage => 'Ngôn ngữ';

  @override
  String get profileLanguageSubtitle => 'Tiếng Việt';

  @override
  String get profileSettings => 'Cài đặt';

  @override
  String get profileSettingsSubtitle => 'Tùy chọn chung';

  @override
  String get addReminderScreenTitle => 'Thêm nhắc nhở';

  @override
  String get addReminderScreenSubtitle => 'Bạn muốn thêm gì?';

  @override
  String get addReminderCategoryMedicineTitle => 'Thuốc';

  @override
  String get addReminderCategoryMedicineSubtitle => 'Đặt nhắc nhở uống thuốc';

  @override
  String get addReminderCategoryFeedTitle => 'Ăn uống';

  @override
  String get addReminderCategoryFeedSubtitle => 'Đặt nhắc nhở bữa ăn';

  @override
  String get addReminderCategorySleepTitle => 'Giấc ngủ';

  @override
  String get addReminderCategorySleepSubtitle => 'Đặt nhắc nhở giờ ngủ';

  @override
  String get addReminderCategoryDoctorTitle => 'Khám bác sĩ';

  @override
  String get addReminderCategoryDoctorSubtitle => 'Đặt nhắc nhở lịch khám';

  @override
  String get addReminderCategoryCustomTitle => 'Tùy chỉnh';

  @override
  String get addReminderCategoryCustomSubtitle => 'Tạo nhắc nhở tùy chỉnh';

  @override
  String get addReminderCategoryCustomDialogTitle => 'Nhắc nhở tùy chỉnh';

  @override
  String get addReminderDialogTitle => 'Thêm nhắc nhở';

  @override
  String get addReminderScheduleTitleLabel => 'Tiêu đề nhắc nhở';

  @override
  String get addReminderTitleRequiredError => 'Tiêu đề là bắt buộc';

  @override
  String get addReminderDateLabel => 'Ngày';

  @override
  String get addReminderTimeLabel => 'Giờ';

  @override
  String get addReminderCustomNoteLabel => 'Ghi chú (Tùy chọn)';

  @override
  String get addReminderCustomNoteHint => 'Cho uống thuốc sau khi ăn';

  @override
  String get addReminderRepeatLabel => 'Lặp lại';

  @override
  String get addReminderRepeatScheduleLabel => 'Lịch lặp lại';

  @override
  String get addReminderRepeatTypeLabel => 'Kiểu lặp lại';

  @override
  String get addReminderRepeatNever => 'Không bao giờ';

  @override
  String get addReminderRepeatDaily => 'Hàng ngày';

  @override
  String get addReminderRepeatWeekly => 'Hàng tuần';

  @override
  String get addReminderRepeatMonthly => 'Hàng tháng';

  @override
  String get addReminderSaveButton => 'Lưu nhắc nhở';

  @override
  String get addReminderPastTimeError =>
      'Thời gian đã qua — chọn thời gian trong tương lai';

  @override
  String get addReminderSavedMessage => 'Đã lưu nhắc nhở';

  @override
  String get addReminderSaveFailedError =>
      'Không thể lưu — kiểm tra kết nối và thử lại.';

  @override
  String get settingsScreenTitle => 'Cài đặt';

  @override
  String get settingsAppBarSubtitle => 'Cấu hình bố cục, tùy chọn & tài khoản.';

  @override
  String get settingsSectionAppearance => 'Giao diện';

  @override
  String get settingsDarkModeLabel => 'Chế độ tối';

  @override
  String get settingsDarkModeSubtitle =>
      'Giảm mỏi mắt trong môi trường thiếu sáng.';

  @override
  String get settingsDarkModeOnToast => 'Đã bật chế độ tối';

  @override
  String get settingsDarkModeOffToast => 'Đã tắt chế độ tối';

  @override
  String get settingsSectionLanguageRegion => 'Ngôn ngữ & Khu vực';

  @override
  String get settingsAppLanguageLabel => 'Ngôn ngữ ứng dụng';

  @override
  String get settingsAppLanguageSubtitle =>
      'Thay đổi ngôn ngữ và định dạng khu vực.';

  @override
  String get settingsSectionPreferences => 'Tùy chọn';

  @override
  String get settingsNotificationsLabel => 'Thông báo';

  @override
  String get settingsNotificationsSubtitle =>
      'Nhận cập nhật cột mốc và cấu hình.';

  @override
  String get settingsMetricUnitsLabel => 'Đơn vị đo lường';

  @override
  String get settingsMetricUnitsSubtitle => 'Hiển thị chi tiết theo (kg / cm).';

  @override
  String get settingsSectionAboutApp => 'Về ứng dụng';

  @override
  String get settingsAppVersionLabel => 'Phiên bản ứng dụng';

  @override
  String get settingsAppVersionSubtitle =>
      'Theo dõi phiên bản bản dựng hiện tại.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'Chính sách bảo mật';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cách chúng tôi xử lý dữ liệu của bé.';

  @override
  String get settingsTermsOfUseLabel => 'Điều khoản sử dụng';

  @override
  String get settingsTermsOfUseSubtitle => 'Thỏa thuận sử dụng.';

  @override
  String get settingsSectionDangerZone => 'Khu vực nguy hiểm';

  @override
  String get settingsLogoutLabel => 'Đăng xuất';

  @override
  String get settingsLogoutSubtitle => 'Đăng xuất khỏi thiết bị này';

  @override
  String get settingsDeleteAccountLabel => 'Xóa tài khoản';

  @override
  String get settingsDeleteAccountSubtitle =>
      'Xóa vĩnh viễn chi tiết tài khoản và nhật ký.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'Không thể mở $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'Đăng xuất';

  @override
  String get settingsLogoutDialogBody =>
      'Bạn có chắc chắn muốn đăng xuất không?';

  @override
  String get settingsLogoutButton => 'Đăng xuất';

  @override
  String get settingsCancelButton => 'Hủy';

  @override
  String get settingsDeleteAccountDialogTitle => 'Xóa tài khoản';

  @override
  String get settingsDeleteAccountDialogBody =>
      'Hành động này sẽ xóa vĩnh viễn tài khoản và tất cả dữ liệu của bạn. Không thể hoàn tác.';

  @override
  String get settingsDeleteButton => 'Xóa';

  @override
  String get settingsDeleteAccountFailedError =>
      'Không thể xóa tài khoản. Kiểm tra kết nối và thử lại.';

  @override
  String get settingsConfirmPasswordDialogTitle => 'Xác nhận mật khẩu';

  @override
  String get settingsWrongPasswordError =>
      'Mật khẩu không chính xác. Vui lòng thử lại.';

  @override
  String get settingsConfirmPasswordBody =>
      'Nhập mật khẩu tài khoản để xóa vĩnh viễn.';

  @override
  String get settingsPasswordFieldHint => 'Mật khẩu';

  @override
  String get settingsOptionsLabel => 'Tùy chọn';

  @override
  String get logsScreenTitle => 'Nhật ký';

  @override
  String get logsScreenSubtitle => 'Tất cả nhật ký hàng ngày của bé';

  @override
  String get logsCalendarTab => 'Lịch';

  @override
  String get logsWeeklyTab => 'Hàng tuần';

  @override
  String get logsSummaryFeeding => 'Ăn uống';

  @override
  String get logsSummaryMore => 'Khác';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/ngày';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '${hours}g ${minutes}p/ngày';
  }

  @override
  String get logsDailyLogsHeading => 'Nhật ký hàng ngày';

  @override
  String get logsSevenDaysLabel => '7 ngày';

  @override
  String get logsTodayBadge => 'Hôm nay';

  @override
  String get logsAmLabel => 'Sáng';

  @override
  String get logsPmLabel => 'Chiều';

  @override
  String get logsKindDiaperChange => 'Thay tã';

  @override
  String get logsKindFeedingBottle => 'Ăn (Bình)';

  @override
  String get logsKindSolidFood => 'Ăn dặm';

  @override
  String get logsKindBreastfeedingLeft => 'Bú mẹ (T)';

  @override
  String get logsKindBreastfeedingRight => 'Bú mẹ (P)';

  @override
  String get logsEditFailedError =>
      'Không thể cập nhật mục này. Vui lòng thử lại.';

  @override
  String get logsEditSavedMessage => 'Đã cập nhật thời gian';

  @override
  String get logsDeleteConfirmTitle => 'Xóa mục này?';

  @override
  String get logsDeleteConfirmBody =>
      'Nhật ký này sẽ bị xóa vĩnh viễn và không thể khôi phục.';

  @override
  String get logsDeleteConfirmAction => 'Xóa';

  @override
  String get logsDeleteFailedError =>
      'Không thể xóa mục này. Vui lòng thử lại.';

  @override
  String get logsKindGrowth => 'Tăng trưởng';

  @override
  String get logsKindGeneric => 'Nhật ký';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '${hours}g ${minutes}p';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '${minutes}p';
  }

  @override
  String get logsAddNewLogButton => 'Thêm nhật ký mới';

  @override
  String get logsEmptyStateForDay => 'Chưa có nhật ký cho ngày này';

  @override
  String get sleepTrackerTitle => 'Theo dõi giấc ngủ';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'Ghi lại và theo dõi mọi\ngiấc ngủ của bé.';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'Bắt đầu lúc $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'Đang lưu...';

  @override
  String get sleepTrackerStopTracking => 'Dừng theo dõi';

  @override
  String get sleepTrackerStartLogging => 'Bắt đầu ghi giấc ngủ';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'Đã ghi: ${minutes}p';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'Không thể lưu — kiểm tra kết nối và thử lại.';

  @override
  String get sleepTrackerTotalTrackedToday => 'Tổng thời gian ngủ hôm nay';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count Nhật ký';
  }

  @override
  String get sleepTrackerTodaysHistory => 'Lịch sử giấc ngủ hôm nay';

  @override
  String get sleepTrackerNoEntriesToday => 'Chưa có giấc ngủ nào hôm nay';

  @override
  String get sleepTrackerErrorLoadingData => 'Lỗi tải dữ liệu';

  @override
  String get sleepAnalysisTitle => 'Phân tích giấc ngủ';

  @override
  String get sleepAnalysisSubtitle => 'Theo dõi thói quen ngủ của bé';

  @override
  String get sleepAnalysisEmptyTitle => 'Chưa có dữ liệu';

  @override
  String get sleepAnalysisEmptySubtitle =>
      'Ghi lại một giấc ngủ để xem thói quen';

  @override
  String get sleepAnalysisPerDayTitle => 'Giấc ngủ mỗi ngày';

  @override
  String get sleepAnalysisLast7Days => '7 ngày qua';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'Chi tiết hàng ngày';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'Theo dõi thói quen ngủ';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'TB/Ngày';

  @override
  String get sleepAnalysisTotalNapsLabel => 'Tổng số giấc';

  @override
  String get sleepAnalysisLongestLabel => 'Dài nhất';

  @override
  String get sleepAnalysisTodayLabel => 'Hôm nay';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giấc',
      one: '1 giấc',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'Không có nhắc nhở đồng bộ';

  @override
  String get remindersSyncErrorBody =>
      'Bạn vẫn có thể thêm nhắc nhở — nhấn + để tạo.';

  @override
  String get remindersRetryButton => 'Thử lại';

  @override
  String get remindersAddReminderButton => 'Thêm nhắc nhở';

  @override
  String get remindersNextReminderLabel => 'Nhắc nhở tiếp theo';

  @override
  String get remindersCouldNotMarkDone => 'Không thể đánh dấu hoàn thành';

  @override
  String get remindersDoneButton => 'Xong';

  @override
  String get remindersTodaySectionTitle => 'Hôm nay';

  @override
  String get remindersEmptyStateTitle => 'Chưa có nhắc nhở';

  @override
  String get remindersEmptyStateBody =>
      'Thêm ăn uống, giấc ngủ, thuốc & khám bác sĩ';

  @override
  String get remindersAddFirstReminderButton => 'Thêm nhắc nhở đầu tiên';

  @override
  String get remindersCouldNotUpdate => 'Không thể cập nhật nhắc nhở';

  @override
  String get remindersUpcomingScheduleHeading => 'Lịch trình sắp tới';

  @override
  String get remindersCompletedTasksHeading => 'Đã hoàn thành';

  @override
  String get remindersDeleteDialogTitle => 'Xóa nhắc nhở?';

  @override
  String get remindersDeleteButton => 'Xóa';

  @override
  String reminderTimeTodayAt(String time) {
    return 'Hôm nay • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'Ngày mai • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'Thực đơn ăn dặm';

  @override
  String get dietChartAppBarSubtitle => 'Bữa ăn lành mạnh cho từng giai đoạn';

  @override
  String get dietChartStage0To4Label => '0–4 tháng';

  @override
  String get dietChartStage0To4Title => 'Chỉ bú sữa';

  @override
  String get dietChartStage0To4Feed1 => 'Bú mẹ theo nhu cầu';

  @override
  String get dietChartStage0To4Feed2 => 'Sữa công thức theo nhu cầu';

  @override
  String get dietChartStage0To4Feed3 => 'Bú 8 đến 12 lần trong 24 giờ';

  @override
  String get dietChartStage0To4Tip =>
      'Trẻ sơ sinh có dạ dày nhỏ. Bú thường xuyên giúp bé lớn nhanh.';

  @override
  String get dietChartStage4To6Label => '4–6 tháng';

  @override
  String get dietChartStage4To6Title => 'Sẵn sàng ăn dặm';

  @override
  String get dietChartStage4To6Feed1 => 'Sữa mẹ hoặc sữa công thức là chính';

  @override
  String get dietChartStage4To6Feed2 => 'Bắt đầu làm quen thực phẩm đơn lẻ';

  @override
  String get dietChartStage4To6Feed3 =>
      'Cho ăn lượng nhỏ, 1 đến 2 lần mỗi ngày';

  @override
  String get dietChartStage4To6AvoidCereals => 'Ngũ cốc trước khi sẵn sàng';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'Sữa bò';

  @override
  String get dietChartStage4To6Tip =>
      'Dấu hiệu: kiểm soát đầu tốt, ngồi có hỗ trợ, hứng thú với thức ăn.';

  @override
  String get dietChartStage6To8Label => '6–8 tháng';

  @override
  String get dietChartStage6To8Title => 'Bắt đầu ăn dặm';

  @override
  String get dietChartStage6To8Feed1 => 'Trái cây và rau củ nghiền';

  @override
  String get dietChartStage6To8Feed2 =>
      'Thực phẩm giàu sắt như đậu hoặc ngũ cốc';

  @override
  String get dietChartStage6To8Feed3 => 'Tiếp tục bú mẹ hoặc sữa công thức';

  @override
  String get dietChartStage6To8Tip =>
      'Thử từng loại thực phẩm và đợi 3 ngày trước khi thử món khác.';

  @override
  String get dietChartStage8To12Label => '8–12 tháng';

  @override
  String get dietChartStage8To12Title => 'Thức ăn cầm tay';

  @override
  String get dietChartStage8To12Feed1 => 'Thức ăn cầm tay mềm';

  @override
  String get dietChartStage8To12Feed2 => 'Trứng, sữa chua, phô mai';

  @override
  String get dietChartStage8To12Feed3 => 'Thức ăn gia đình không gia vị';

  @override
  String get dietChartStage8To12Tip =>
      'Khuyến khích bé tự ăn để phát triển kỹ năng vận động.';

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
  String get dietChartAvoidWater => 'Nước';

  @override
  String get dietChartAvoidJuice => 'Nước ép';

  @override
  String get dietChartAvoidSolids => 'Thức ăn thô';

  @override
  String get dietChartAvoidHoney => 'Mật ong';

  @override
  String get dietChartAvoidSalt => 'Muối';

  @override
  String get dietChartAvoidSugar => 'Đường';

  @override
  String get dietChartAvoidWholeNuts => 'Các loại hạt nguyên hạt';

  @override
  String get dietChartAvoidPopcorn => 'Bỏng ngô';

  @override
  String get dietChartAvoidWholeGrapes => 'Nho nguyên quả';

  @override
  String get dietChartAvoidHardFoods => 'Thức ăn cứng';

  @override
  String get dietChartMealPlannerTitle => 'Lên kế hoạch bữa ăn';

  @override
  String get dietChartMealPlannerSubtitle => 'Lên kế hoạch bữa ăn & ăn uống';

  @override
  String get dietChartToggleDaily => 'Hàng ngày';

  @override
  String get dietChartToggleWeekly => 'Hàng tuần';

  @override
  String get dietChartColumnTime => 'Giờ';

  @override
  String get dietChartColumnMeal => 'Bữa ăn';

  @override
  String get dietChartColumnFood => 'Thực phẩm';

  @override
  String get dietChartColumnQuantity => 'Số lượng';

  @override
  String get dietChartColumnAction => 'Hành động';

  @override
  String get dietChartAddMealButton => 'Thêm bữa ăn';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'Bữa sáng';

  @override
  String get dietChartMealSnack => 'Bữa phụ';

  @override
  String get dietChartMealLunch => 'Bữa trưa';

  @override
  String get dietChartMealDinner => 'Bữa tối';

  @override
  String get dietChartFoodBananaPuree => 'Chuối nghiền';

  @override
  String get dietChartFoodApplePuree => 'Táo nghiền';

  @override
  String get dietChartFoodRiceCereal => 'Ngũ cốc gạo';

  @override
  String get dietChartFoodPearPuree => 'Lê nghiền';

  @override
  String get dietChartFoodMashedVegetables => 'Rau củ nghiền';

  @override
  String get dietChartQty2Tbsp => '2 muỗng canh';

  @override
  String get dietChartQty3Tbsp => '3 muỗng canh';

  @override
  String get dietChartAddMealTitle => 'Thêm bữa ăn';

  @override
  String get dietChartEditMealTitle => 'Chỉnh sửa bữa ăn';

  @override
  String get dietChartTimeFieldLabel => 'Giờ (VD: 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => 'Bữa ăn (VD: Bữa phụ)';

  @override
  String get dietChartFoodFieldLabel => 'Thực phẩm';

  @override
  String get dietChartQuantityFieldLabel => 'Số lượng';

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
      'Dải màu thể hiện bách phân vị thứ 15 đến 85 theo Chuẩn tăng trưởng trẻ em của WHO (2006) — hầu hết trẻ đều nằm trong dải này. Đây là công cụ theo dõi, không phải chẩn đoán — bác sĩ nhi khoa là người hướng dẫn tốt nhất về sự phát triển của bé.';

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
  String get dietChartDefaultMealName => 'Bữa ăn';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'Đã xóa $meal — $food';
  }

  @override
  String get dietChartUndoButton => 'Hoàn tác';

  @override
  String get dietChartNowBadge => 'BÂY GIỜ';

  @override
  String get dietChartWhatToFeedLabel => 'Nên cho ăn';

  @override
  String get dietChartAvoidLabel => 'Tránh';

  @override
  String get dietChartUniqueBabyTitle => 'Mỗi bé là duy nhất';

  @override
  String get dietChartUniqueBabyBody =>
      'Theo dõi dấu hiệu của bé và tham khảo ý kiến bác sĩ.';

  @override
  String get soundsAppBarTitle => 'Âm thanh & Nhạc ru';

  @override
  String get soundsAppBarSubtitle => 'Làm dịu bé. Nhẹ nhàng.';

  @override
  String get soundsTabAllSounds => 'Tất cả âm thanh';

  @override
  String get soundsTabFavorites => 'Yêu thích';

  @override
  String get soundsNoFavoritesYet => 'Chưa có mục yêu thích.';

  @override
  String soundsCouldNotPlay(String name) {
    return 'Không thể phát $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'Âm thanh môi trường';

  @override
  String get soundsSleepTimerLabel => 'Hẹn giờ ngủ';

  @override
  String get soundsSleepChipOff => 'Tắt';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '${minutes}p';
  }

  @override
  String get soundsStopButton => 'Dừng';

  @override
  String get soundNameAbcdSong => 'Bài hát ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'Bingo';

  @override
  String get soundNameBrahmsLullaby => 'Nhạc ru Brahms';

  @override
  String get soundNameCalmingRain => 'Mưa rơi';

  @override
  String get soundNameHeadShoulders => 'Đầu, vai, gối, chân';

  @override
  String get soundNameHeartbeat => 'Nhịp tim';

  @override
  String get soundNameHeyDiddle => 'Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'Hickory Dickory';

  @override
  String get soundNameHumming => 'Tiếng ngân nga';

  @override
  String get soundNameHushLittleBaby => 'Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'Nhện Incy Wincy';

  @override
  String get soundNameLowPinkNoise => 'Tiếng ồn hồng thấp';

  @override
  String get soundNameLullaby => 'Nhạc ru';

  @override
  String get soundNameMaryHadALittleLamb => 'Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'Ông MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'Mưa thư giãn';

  @override
  String get soundNameRockABye => 'Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'Tiếng ồn nâu nhẹ';

  @override
  String get soundNameSoftLullabySpanish => 'Nhạc ru nhẹ (Tây Ban Nha)';

  @override
  String get soundNameSoothingOceanWaves => 'Sóng biển';

  @override
  String get soundNameTheForestIsDreaming => 'Khu rừng mơ mộng';

  @override
  String get soundNameTwinkleTwinkle => 'Ngôi Sao Nhỏ Lấp Lánh';

  @override
  String get soundNameWheelsOnTheBus => 'Bánh Xe Buýt';

  @override
  String get soundNameWhiteNoise => 'Tiếng ồn trắng';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'Quá ngắn để ghi lại — giấc ngủ đã bị hủy';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'Đã ghi giấc ngủ · ${minutes}p';
  }

  @override
  String get sleepPredictionPm => 'CH';

  @override
  String get sleepPredictionAm => 'SA';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'bắt đầu lúc $time';
  }

  @override
  String get sleepPredictionWindowPassed =>
      'đã qua thời gian — cho bé ngủ ngay';

  @override
  String get sleepPredictionSleepingNowLabel => 'ĐANG NGỦ';

  @override
  String get sleepPredictionBedtimeLabel => 'GIỜ ĐI NGỦ';

  @override
  String get sleepPredictionNextNapLabel => 'GIẤC NGỦ TIẾP THEO';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '${minutes}p';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'trong $minutes phút';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'Thời gian tốt nhất: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'Lịch trình giấc ngủ';

  @override
  String get sleepPredictionLearningEllipsis => 'Đang học…';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence độ tin cậy';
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
      'Đây là hướng dẫn, không phải lời khuyên y tế. Mỗi em bé mỗi khác — hãy theo dõi tín hiệu của bé và trao đổi với bác sĩ nhi khoa nếu bạn lo lắng về giấc ngủ.';

  @override
  String get sleepConfidenceHighBadge => 'Độ tin cậy cao';

  @override
  String get sleepConfidenceMediumBadge => 'Độ tin cậy trung bình';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'Giấc ngủ tiếp theo: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'Giờ đi ngủ: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'Sắp đến giờ ngủ ngắn 😴';

  @override
  String get sleepReminderBedtimeTitle => 'Sắp đến giờ đi ngủ 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'Khung giờ ngủ của bé bắt đầu khoảng $time — hãy bắt đầu vỗ về cho bé.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'Đang ngủ ${minutes}p 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window phút thời gian thức (cá nhân hóa)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window phút thời gian thức';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'Lần thức gần nhất';

  @override
  String get sleepPredictionCompletedLabel => 'Đã hoàn thành';

  @override
  String get sleepPredictionBedtimeTileTitle => 'Giờ đi ngủ';

  @override
  String get sleepPredictionNextNapTileTitle => 'Giấc ngủ tiếp theo';

  @override
  String get sleepPredictionNowLabel => 'Bây giờ';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'Trong $minutes phút';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'Giấc ngủ sau đó';

  @override
  String get sleepPredictionEstimatedLabel => 'Ước tính';

  @override
  String get sleepPredictionAgeNormsTip =>
      'Dựa trên tiêu chuẩn độ tuổi — ghi lại giấc ngủ trong 3–5 ngày để cá nhân hóa.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'Hãy coi đây như dự báo thời tiết — chú ý dấu hiệu buồn ngủ: dụi mắt, ngáp.';

  @override
  String get sleepPredictionAwakeTimeTitle => 'Thời gian thức';

  @override
  String get sleepPredictionAwakeTimerPaused =>
      'Đang ngủ — bộ đếm thời gian thức đã tạm dừng';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed phút trong $window phút';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'Bé đang ngủ — nhấn Dừng khi bé thức dậy';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'Ghi lại giấc ngủ để bắt đầu theo dõi thời gian thức';

  @override
  String get sleepPredictionStatusOvertired =>
      'Đã quá thời gian — bé có thể quá mệt';

  @override
  String get sleepPredictionStatusSleepySoon => 'Bé có thể sớm buồn ngủ';

  @override
  String get sleepPredictionStatusComfortablyAwake => 'Bé đang thức thoải mái';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'Dòng thời gian hôm nay';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'Chưa có giấc ngủ nào hôm nay — bắt đầu một giấc ngủ để xây dựng dòng thời gian.';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'Giấc $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'Thức';

  @override
  String get sleepPredictionNextNapPredictedLabel =>
      'Giấc ngủ tiếp theo (Dự đoán)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'Chú ý ngáp, dụi mắt và quấy khóc — dấu hiệu thực sự là ở bé, không phải đồng hồ.';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'Ghi lại nhiều giấc ngủ hơn để cải thiện độ chính xác';

  @override
  String get sleepPredictionLogASleepButton => 'Ghi lại giấc ngủ';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'Đang ngủ ${minutes}p — nhấn để dừng & ghi';
  }

  @override
  String get sleepPredictionStartSleepNow => 'Bắt đầu ngủ ngay';

  @override
  String get sleepPredictionSomethingWentWrong => 'Có lỗi xảy ra';

  @override
  String get bfScreenTitle => 'Cho bú mẹ';

  @override
  String get bfSessionInProgress => 'Đang cho bú...';

  @override
  String get bfTrackNursingSessions => 'Theo dõi các phiên bú.';

  @override
  String get bfLogAndStopButton => 'Ghi & Dừng';

  @override
  String get bfStartSessionButton => 'Bắt đầu phiên';

  @override
  String get bfSelectSideLabel => 'Chọn bên';

  @override
  String get bfSideLeft => 'Trái';

  @override
  String get bfSideRight => 'Phải';

  @override
  String get bfSideBoth => 'Cả hai';

  @override
  String get bfAddNotesHint => 'Thêm ghi chú...';

  @override
  String get bfTodaysSessionsHeading => 'Các phiên hôm nay';

  @override
  String bfSideLabel(String side) {
    return 'Bên $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes phút';
  }

  @override
  String get bfErrorLoading => 'Lỗi tải';

  @override
  String get bfSaveError => 'Không thể lưu — kiểm tra kết nối và thử lại.';

  @override
  String get mythBustersTitle => 'Giải mã lầm tưởng';

  @override
  String get mythBustersSubtitle =>
      'Nhấn vào một lầm tưởng để tiết lộ sự thật.';

  @override
  String get mythBustersMythBadge => 'LẦM TƯỞNG';

  @override
  String get mythBustersFactBadge => 'SỰ THẬT';

  @override
  String get mythCategoryFeeding => 'Ăn uống';

  @override
  String get mythCategoryCrying => 'Khóc';

  @override
  String get mythCategorySleep => 'Giấc ngủ';

  @override
  String get mythCategoryHealth => 'Sức khỏe';

  @override
  String get mythCategoryDevelopment => 'Phát triển';

  @override
  String get mythBuster1Myth =>
      'Nên cho bé ăn mật ong để giảm đau bụng hoặc cho ngon miệng.';

  @override
  String get mythBuster1Fact =>
      'TUYỆT ĐỐI KHÔNG cho bé dưới 12 tháng ăn mật ong. Nó chứa bào tử gây ngộ độc botulism — một bệnh nguy hiểm đến tính mạng. Ruột bé chưa đủ khả năng ngăn chặn bào tử này.';

  @override
  String get mythBuster2Myth =>
      'Cho uống thêm nước giúp bé đủ nước, đặc biệt khi trời nóng.';

  @override
  String get mythBuster2Fact =>
      'Bé dưới 6 tháng nhận đủ nước từ sữa mẹ hoặc sữa công thức (chứa 87–88% nước). Cho uống thêm nước làm loãng natri trong máu và có thể gây co giật.';

  @override
  String get mythBuster3Myth => 'Bé bú bình ngủ lâu và ngon hơn bé bú mẹ.';

  @override
  String get mythBuster3Fact =>
      'Nghiên cứu cho thấy bé bú bình có thể ngủ lâu hơn một chút lúc đầu, nhưng không có nghĩa là giấc ngủ tốt hơn. Bé bú mẹ thức dậy thường xuyên hơn vì sữa mẹ tiêu hóa nhanh — đây là điều bình thường và có tính bảo vệ.';

  @override
  String get mythBuster4Myth =>
      'Để bé khóc một mình từ khi mới sinh giúp bé tự lập.';

  @override
  String get mythBuster4Fact =>
      'Trẻ sơ sinh không có khả năng tự trấn an trước 4–6 tháng. Phản hồi kịp thời tiếng khóc giúp bé xây dựng sự gắn kết an toàn và điều tiết cảm xúc.';

  @override
  String get mythBuster5Myth => 'Nếu bé khóc, chắc chắn là bé đói.';

  @override
  String get mythBuster5Fact =>
      'Đói chỉ là một lý do. Các lý do khác bao gồm quá mệt, quá kích thích, đầy hơi, khó chịu nhiệt độ, tã ướt, cần sự gần gũi hoặc đau.';

  @override
  String get mythBuster6Myth => 'Bé nên ngủ xuyên đêm từ 3 tháng tuổi.';

  @override
  String get mythBuster6Fact =>
      'Thức đêm là bình thường trong năm đầu đời. Thức dậy thường xuyên hỗ trợ bú mẹ và giúp cha mẹ kiểm tra bé. \"Ngủ xuyên đêm\" là khái niệm văn hóa, không phải cột mốc phát triển.';

  @override
  String get mythBuster7Myth =>
      'Tắm nước ấm trước khi ngủ luôn giúp bé ngủ ngon.';

  @override
  String get mythBuster7Fact =>
      'Tắm làm tăng rồi giảm thân nhiệt nhanh, giúp ngủ ngon ở một số bé nhưng lại kích thích các bé khác. Hãy quan sát bé.';

  @override
  String get mythBuster8Myth => 'Mọc răng gây sốt cao và tiêu chảy.';

  @override
  String get mythBuster8Fact =>
      'Mọc răng có thể gây chảy dãi, đau nướu và sốt nhẹ (dưới 38°C). Sốt trên 38°C và tiêu chảy không phải do mọc răng — đó là dấu hiệu nhiễm trùng và cần khám bác sĩ.';

  @override
  String get mythBuster9Myth =>
      'Bôi phấn mắt (kajal) cho bé là truyền thống và an toàn.';

  @override
  String get mythBuster9Fact =>
      'Kajal chứa chì, được hấp thụ trực tiếp qua mắt và da. Chì gây tổn thương thần kinh vĩnh viễn và chậm phát triển. Không có mức chì nào là an toàn cho trẻ.';

  @override
  String get mythBuster10Myth => 'Xe tập đi giúp bé biết đi nhanh hơn.';

  @override
  String get mythBuster10Fact =>
      'Nhiều nghiên cứu cho thấy xe tập đi thực sự làm CHẬM quá trình biết đi. Chúng khiến bé di chuyển mà không phát triển cơ cốt lõi và cơ chân cần thiết.';

  @override
  String get mythBuster11Myth =>
      'Tiếp xúc hai ngôn ngữ làm bé bối rối và chậm nói.';

  @override
  String get mythBuster11Fact =>
      'Nghiên cứu cho thấy tiếp xúc song ngữ không gây chậm nói. Bé có thể trộn lẫn ngôn ngữ, đó là dấu hiệu của sự thông minh, không phải bối rối.';

  @override
  String get mythBuster12Myth =>
      'Massage bằng dầu giúp kéo dài chân tay và làm bé khỏe hơn.';

  @override
  String get mythBuster12Fact =>
      'Massage nhẹ nhàng rất tốt cho sự gắn kết và da bé. Tuy nhiên, việc kéo hoặc bẻ chân tay mạnh — đôi khi gọi là malish — có thể gây gãy xương, tổn thương khớp và đau đớn.';

  @override
  String get mythBuster13Myth =>
      'Sữa non (sữa vàng đầu tiên) là bẩn và nên bỏ đi.';

  @override
  String get mythBuster13Fact =>
      'Sữa non là \"vàng lỏng\" — chứa đầy kháng thể, protein và tế bào bạch cầu giúp bảo vệ bé khỏi nhiễm trùng. Hãy cho bé bú ngay trong giờ đầu sau sinh.';

  @override
  String get mythBuster14Myth =>
      'Cho trẻ sơ sinh uống nước đường, nước mật ong hoặc janam ghutti là truyền thống lành mạnh.';

  @override
  String get mythBuster14Fact =>
      'Bất cứ thứ gì trước sữa mẹ đều làm tăng nguy cơ nhiễm trùng và cản trở việc bú mẹ. WHO và IAP khuyến cáo chỉ nên bú mẹ (hoặc sữa công thức) trong 6 tháng đầu.';

  @override
  String get mythBuster15Myth => 'Ăn dặm sớm giúp bé ngủ xuyên đêm.';

  @override
  String get mythBuster15Fact =>
      'Các nghiên cứu cho thấy thêm ngũ cốc trước 6 tháng KHÔNG cải thiện giấc ngủ đêm. Ăn dặm sớm làm tăng nguy cơ đau bụng, dị ứng và giảm lượng sữa bú.';

  @override
  String get mythBuster16Myth => 'Cạo đầu giúp tóc mọc dày và khỏe hơn.';

  @override
  String get mythBuster16Fact =>
      'Độ dày của tóc được quyết định bởi di truyền — cạo đầu không thể thay đổi điều đó. Tóc sơ sinh tự rụng và thay mới trong năm đầu dù có cạo hay không.';

  @override
  String get mythBuster17Myth => 'Bé sốt nên mặc ấm để \"đổ mồ hôi\".';

  @override
  String get mythBuster17Fact =>
      'Ủ ấm bé sốt làm nhiệt độ tăng cao hơn — rất nguy hiểm. Hãy mặc quần áo nhẹ, giữ phòng thoáng mát và cho bú thêm.';

  @override
  String get mythBuster18Myth => 'Phấn rôm giúp bé khô ráo và ngăn ngừa hăm.';

  @override
  String get mythBuster18Fact =>
      'Hít phải bụi phấn có thể làm hỏng phổi bé. Phấn rôm ít có tác dụng ngăn hăm. Hãy thay tã thường xuyên và dùng kem chống hăm chứa kẽm oxit.';

  @override
  String get mythBuster19Myth => 'Bế bé quá nhiều sẽ làm bé hư.';

  @override
  String get mythBuster19Fact =>
      'Bạn không thể làm bé hư bằng sự gần gũi. Bế bé giúp giảm hormone căng thẳng, hỗ trợ phát triển não bộ và xây dựng sự gắn kết an toàn.';

  @override
  String get mythBuster20Myth =>
      'Để bé đứng hoặc nhún trên đùi gây chân vòng kiềng.';

  @override
  String get mythBuster20Fact =>
      'Chân hơi vòng kiềng là bình thường ở tất cả trẻ sơ sinh và tự thẳng lại khi 2–3 tuổi. Đứng và nhún có hỗ trợ giúp phát triển cơ chân.';

  @override
  String get historyScreenTitle => 'Lịch sử';

  @override
  String get historyScreenSubtitle => 'Tất cả hoạt động đã theo dõi';

  @override
  String get historyDateToday => 'Hôm nay';

  @override
  String get historyDateYesterday => 'Hôm qua';

  @override
  String get historyNoEntriesYet => 'Chưa có mục nào';

  @override
  String get historyStartTrackingPrompt =>
      'Bắt đầu theo dõi để xem hoạt động tại đây';

  @override
  String historyEntryCount(int count) {
    return '$count';
  }

  @override
  String get historyFailedToLoad => 'Tải lịch sử thất bại';

  @override
  String get historyRetryButton => 'Thử lại';

  @override
  String get historyTypeFeed => 'Ăn';

  @override
  String get historyTypeBreastfeed => 'Bú mẹ';

  @override
  String get historyTypeBreastLeft => 'Bú (T)';

  @override
  String get historyTypeBreastRight => 'Bú (P)';

  @override
  String get historyTypeBottle => 'Bình sữa';

  @override
  String get historyTypeSolidFood => 'Ăn dặm';

  @override
  String get historyTypePump => 'Hút sữa';

  @override
  String get historyTypeDiaper => 'Tã';

  @override
  String get historyTypeSleep => 'Ngủ';

  @override
  String get historyTypeWater => 'Nước';

  @override
  String get historyTypeTemperature => 'Nhiệt độ';

  @override
  String get historyTypeGrowth => 'Tăng trưởng';

  @override
  String get historyTypeActivity => 'Hoạt động';

  @override
  String historyMlBottle(String ml) {
    return 'Bình ${ml}ml';
  }

  @override
  String get historyDefaultSolidFood => 'Ăn dặm';

  @override
  String get historyLeftSide => 'Bên trái';

  @override
  String get historyRightSide => 'Bên phải';

  @override
  String historyMlPumped(String ml) {
    return 'Hút ${ml}ml';
  }

  @override
  String get historyPumped => 'Đã hút';

  @override
  String historySideLabel(String side) {
    return 'Bên $side';
  }

  @override
  String get historySleepSession => 'Giấc ngủ';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '${hours}g ${minutes}p';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '${minutes}p';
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
    return '$celsius°C — Sốt';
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
  String get helpTipsAppBarTitle => 'Mẹo & Hỗ trợ';

  @override
  String get helpTipsAppBarSubtitle =>
      'Hướng dẫn nhẹ nhàng cho\n12 tháng đầu đời.';

  @override
  String get helpTipsSearchHint => 'Tìm kiếm mẹo...';

  @override
  String get helpTipsCategoryAll => 'Tất cả';

  @override
  String get helpTipsCategoryFeeding => 'Ăn uống';

  @override
  String get helpTipsCategorySleep => 'Giấc ngủ';

  @override
  String get helpTipsCategoryCrying => 'Khóc';

  @override
  String get helpTipsCategoryGrowth => 'Tăng trưởng';

  @override
  String get helpTipsCategoryCare => 'Chăm sóc';

  @override
  String get helpTipsMostPopularSectionTitle => 'Phổ biến nhất';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'Giấc ngủ thiết yếu';

  @override
  String get helpTipsViewAllLink => 'Xem tất cả ›';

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
      'Chỉ là hướng dẫn chung — luôn làm theo lời khuyên của bác sĩ.';

  @override
  String get helpTipsCard1Title => 'Thời gian ăn & Thực phẩm';

  @override
  String get helpTipsCard1Subtitle => 'Ăn dặm theo cột mốc từ 0 đến 12 tháng.';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 tháng: chỉ bú mẹ hoặc sữa công thức — không cần nước, nước ép hay thức ăn thô.';

  @override
  String get helpTipsCard1Point2 =>
      'Trẻ sơ sinh bú 8–12 lần/ngày; bú theo nhu cầu, không theo đồng hồ.';

  @override
  String get helpTipsCard1Point3 =>
      'Khoảng 6 tháng: bắt đầu ăn dặm khi bé ngồi được và hứng thú với thức ăn.';

  @override
  String get helpTipsCard1Point4 =>
      'Thực phẩm đầu tiên: ngũ cốc, đậu, rau củ nghiền giàu sắt.';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 tháng: 2–3 bữa ăn dặm nhỏ mỗi ngày cùng với sữa.';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 tháng: thức ăn cầm tay mềm; để bé tự ăn.';

  @override
  String get helpTipsCard1Point7 =>
      'Tránh mật ong trước 1 tuổi và không thêm muối/đường.';

  @override
  String get helpTipsCard2Title => 'Dị ứng & Thực phẩm gây dị ứng';

  @override
  String get helpTipsCard2Subtitle => 'Giới thiệu lạc, trứng, sữa an toàn.';

  @override
  String get helpTipsCard2Point1 =>
      'Giới thiệu thực phẩm gây dị ứng (lạc, trứng, sữa, lúa mì, cá) từng loại một từ ~6 tháng.';

  @override
  String get helpTipsCard2Point2 =>
      'Giới thiệu sớm giúp bảo vệ — trì hoãn KHÔNG ngăn ngừa dị ứng.';

  @override
  String get helpTipsCard2Point3 =>
      'Cho ăn lượng nhỏ vào buổi sáng để theo dõi phản ứng trong ngày.';

  @override
  String get helpTipsCard2Point4 =>
      'Đợi 2–3 ngày trước khi thêm thực phẩm mới.';

  @override
  String get helpTipsCard2Point5 =>
      'Dấu hiệu phản ứng nhẹ: phát ban quanh miệng, nổi mề đay, nôn — gọi bác sĩ.';

  @override
  String get helpTipsCard2Point6 =>
      'Khó thở, sưng mặt/lưỡi = cấp cứu, tìm sự giúp đỡ ngay.';

  @override
  String get helpTipsCard2Point7 =>
      'Tiếp tục cho ăn các thực phẩm đã dung nạp để duy trì.';

  @override
  String get helpTipsCard3Title => 'Hỗ trợ bú mẹ';

  @override
  String get helpTipsCard3Subtitle => 'Khớp ngậm, nguồn sữa, hút sữa, cai sữa.';

  @override
  String get helpTipsCard3Point1 =>
      'Khớp ngậm tốt: miệng bé mở rộng, cằm chạm vú, quầng vú lộ nhiều ở môi trên.';

  @override
  String get helpTipsCard3Point2 =>
      'Bú mẹ không nên đau — đau kéo dài thường do khớp ngậm nông.';

  @override
  String get helpTipsCard3Point3 =>
      'Nguồn sữa theo nhu cầu: bé bú (hoặc bạn hút) càng nhiều, sữa càng nhiều.';

  @override
  String get helpTipsCard3Point4 =>
      'Bé bú nhiều vào buổi tối hoặc giai đoạn tăng trưởng là bình thường.';

  @override
  String get helpTipsCard3Point5 =>
      'Đủ tã ướt (6+ mỗi ngày sau ngày thứ 5) là dấu hiệu bé bú đủ.';

  @override
  String get helpTipsCard3Point6 =>
      'Lưu trữ sữa: ~4 giờ ở nhiệt độ phòng, 4 ngày trong tủ lạnh, 6 tháng trong tủ đông.';

  @override
  String get helpTipsCard3Point7 =>
      'Cai sữa dần dần — giảm một bữa bú mỗi vài ngày để tránh tắc tia sữa.';

  @override
  String get helpTipsCard4Title => 'Bú sữa công thức';

  @override
  String get helpTipsCard4Subtitle => 'Chọn, pha, lưu trữ, bú bình nhịp nhàng.';

  @override
  String get helpTipsCard4Point1 =>
      'Bất kỳ sữa công thức nào phù hợp với bé đều tốt — đắt không có nghĩa là tốt hơn.';

  @override
  String get helpTipsCard4Point2 =>
      'Luôn tuân thủ tỷ lệ nước-bột trên hộp; không pha loãng hay đậm đặc.';

  @override
  String get helpTipsCard4Point3 =>
      'Sử dụng nước an toàn; đun sôi và để nguội nếu cần.';

  @override
  String get helpTipsCard4Point4 => 'Bỏ sữa thừa ở nhiệt độ phòng sau 1 giờ.';

  @override
  String get helpTipsCard4Point5 =>
      'Sữa đã pha giữ được 24 giờ trong tủ lạnh — không hâm lại hai lần.';

  @override
  String get helpTipsCard4Point6 =>
      'Thử bú bình nhịp nhàng: giữ bé thẳng, bình ngang, để bé nghỉ.';

  @override
  String get helpTipsCard4Point7 =>
      'Đổi nhãn hiệu hiếm khi giải quyết được sự quấy khóc — hỏi bác sĩ trước khi đổi.';

  @override
  String get helpTipsCard5Title => 'Giấc ngủ – Lịch trình & An toàn';

  @override
  String get helpTipsCard5Subtitle => 'Giờ ngủ theo độ tuổi, giấc ngủ an toàn.';

  @override
  String get helpTipsCard5Point1 =>
      'Ngủ an toàn: Một mình, nằm Ngửa, trong Cũi — mọi lúc.';

  @override
  String get helpTipsCard5Point2 =>
      'Giữ cũi trống: không gối, chăn, đồ chơi trong năm đầu.';

  @override
  String get helpTipsCard5Point3 =>
      'Trẻ sơ sinh ngủ 14–17 giờ; 6 tháng nhiều bé ngủ đêm dài hơn.';

  @override
  String get helpTipsCard5Point4 =>
      'Chú ý thời gian thức, không theo đồng hồ — bé quá mệt sẽ khó ngủ.';

  @override
  String get helpTipsCard5Point5 =>
      'Thói quen trước khi ngủ (tắm, bú, hát) báo hiệu giờ ngủ đến.';

  @override
  String get helpTipsCard5Point6 =>
      'Thức đêm là bình thường trong năm đầu — sẽ giảm dần.';

  @override
  String get helpTipsCard5Point7 =>
      'Ngủ chung phòng (không chung giường) ít nhất 6 tháng đầu.';

  @override
  String get helpTipsCard6Title => 'Hiểu tiếng khóc';

  @override
  String get helpTipsCard6Subtitle => 'Các loại tiếng khóc và cách làm dịu.';

  @override
  String get helpTipsCard6Point1 =>
      'Khóc đói có nhịp điệu; khóc đau thường đột ngột và cao giọng.';

  @override
  String get helpTipsCard6Point2 =>
      'Kiểm tra: đói → tã → mệt → nóng/lạnh → cần sự an ủi.';

  @override
  String get helpTipsCard6Point3 =>
      '5S giúp làm dịu: quấn tã, nằm nghiêng, xì xào, đu đưa, mút.';

  @override
  String get helpTipsCard6Point4 =>
      'Khóc \"giờ phù thủy\" buổi tối đạt đỉnh lúc 6 tuần và giảm dần sau 3–4 tháng.';

  @override
  String get helpTipsCard6Point5 =>
      'Đau bụng (Colic) = khóc 3+ giờ, 3+ ngày/tuần ở bé khỏe mạnh — không phải lỗi của bạn.';

  @override
  String get helpTipsCard6Point6 =>
      'Đặt bé xuống an toàn và nghỉ ngơi 5 phút là hoàn toàn ổn.';

  @override
  String get helpTipsCard6Point7 =>
      'Tiếng khóc bất thường, yếu hoặc kèm sốt? Liên hệ bác sĩ.';

  @override
  String get helpTipsCard7Title => 'Cột mốc tăng trưởng';

  @override
  String get helpTipsCard7Subtitle => 'Cân nặng, chiều cao, vòng đầu.';

  @override
  String get helpTipsCard7Point1 =>
      'Hầu hết bé lấy lại cân nặng lúc sinh sau 2 tuần và gấp đôi sau ~5 tháng.';

  @override
  String get helpTipsCard7Point2 =>
      'Theo dõi biểu đồ tăng trưởng CỦA RIÊNG bé quan trọng hơn bất kỳ con số nào.';

  @override
  String get helpTipsCard7Point3 =>
      'Ghi lại cân nặng, chiều dài và vòng đầu mỗi lần khám.';

  @override
  String get helpTipsCard7Point4 =>
      'Nhảy vọt tăng trưởng: ~3 tuần, 6 tuần, 3 tháng, 6 tháng.';

  @override
  String get helpTipsCard7Point5 =>
      'Khoảng cột mốc rất rộng — bò từ 6–11 tháng là bình thường.';

  @override
  String get helpTipsCard7Point6 =>
      'Ghi lại chỉ số để xem biểu đồ theo thời gian.';

  @override
  String get helpTipsCard7Point7 =>
      'Biểu đồ cắt ngang hai đường phần trăm? Nên thảo luận với bác sĩ.';

  @override
  String get helpTipsCard8Title => 'Mọc răng';

  @override
  String get helpTipsCard8Subtitle => 'Dấu hiệu, cách làm dịu.';

  @override
  String get helpTipsCard8Point1 =>
      'Răng đầu tiên thường xuất hiện từ 4–10 tháng.';

  @override
  String get helpTipsCard8Point2 =>
      'Dấu hiệu thật: chảy dãi, nhai mọi thứ, sưng nướu, quấy nhẹ.';

  @override
  String get helpTipsCard8Point3 =>
      'KHÔNG phải mọc răng: sốt cao, tiêu chảy, phát ban — hãy đi khám.';

  @override
  String get helpTipsCard8Point4 =>
      'Làm dịu bằng vòng cắn lạnh (không đông đá) hoặc khăn lạnh sạch.';

  @override
  String get helpTipsCard8Point5 =>
      'Tránh gel/vòng đeo mọc răng — rủi ro cao và ít lợi ích.';

  @override
  String get helpTipsCard8Point6 =>
      'Bắt đầu chải răng từ chiếc răng đầu tiên với một lượng kem đánh răng nhỏ.';

  @override
  String get helpTipsCard9Title => 'Tắm & Chăm sóc da';

  @override
  String get helpTipsCard9Subtitle => 'Tần suất tắm, chăm sóc rốn, da khô.';

  @override
  String get helpTipsCard9Point1 =>
      'Tắm 2–3 lần/tuần là đủ — tắm hàng ngày làm khô da.';

  @override
  String get helpTipsCard9Point2 =>
      'Tắm bằng khăn cho đến khi rụng rốn (1–3 tuần); giữ rốn khô.';

  @override
  String get helpTipsCard9Point3 =>
      'Nhiệt độ nước ~37–38°C — luôn kiểm tra bằng cổ tay hoặc khuỷu tay.';

  @override
  String get helpTipsCard9Point4 => 'Không bao giờ để bé một mình trong nước.';

  @override
  String get helpTipsCard9Point5 =>
      'Kem dưỡng ẩm không mùi sau khi tắm giúp da khô.';

  @override
  String get helpTipsCard9Point6 =>
      'Mụn sữa và cứt trâu nhẹ là bình thường và tự hết.';

  @override
  String get helpTipsCard10Title => 'Cơ bản về tã';

  @override
  String get helpTipsCard10Subtitle => 'Tần suất thay, ngăn ngừa hăm.';

  @override
  String get helpTipsCard10Point1 =>
      'Thay 6–10 tã mỗi ngày trong những tuần đầu.';

  @override
  String get helpTipsCard10Point2 =>
      'Thay ngay sau khi đi ngoài; ban đêm, thay khi bú là đủ.';

  @override
  String get helpTipsCard10Point3 =>
      'Ngăn hăm: thay tã kịp thời, lau khô, để da thoáng khí hàng ngày.';

  @override
  String get helpTipsCard10Point4 =>
      'Kem kẽm oxit dày khi thấy đỏ da là tốt nhất.';

  @override
  String get helpTipsCard10Point5 =>
      'Hăm đỏ rực, phồng rộp hoặc kéo dài 3+ ngày cần bác sĩ xem.';

  @override
  String get helpTipsCard10Point6 =>
      'Lau từ trước ra sau, đặc biệt với bé gái.';

  @override
  String get helpTipsCard11Title => 'Nằm sấp & Vui chơi';

  @override
  String get helpTipsCard11Subtitle => 'Xây dựng cơ cổ khỏe và não bộ vui vẻ.';

  @override
  String get helpTipsCard11Point1 =>
      'Nằm sấp từ ngày đầu: 2–3 phút, vài lần/ngày, luôn có người giám sát.';

  @override
  String get helpTipsCard11Point2 =>
      'Tăng dần lên 15–30 phút/ngày khi 2–3 tháng.';

  @override
  String get helpTipsCard11Point3 =>
      'Bé ghét nằm sấp? Thử nằm trên ngực mẹ hoặc dùng khăn cuộn dưới tay.';

  @override
  String get helpTipsCard11Point4 =>
      'Trò chuyện, hát và đọc sách là \"đồ chơi\" phát triển não tốt nhất.';

  @override
  String get helpTipsCard11Point5 =>
      'Họa tiết tương phản cao thu hút trẻ sơ sinh; đồ vật gia dụng đơn giản tốt hơn đồ chơi đắt tiền.';

  @override
  String get helpTipsCard11Point6 =>
      'Không dùng màn hình trước 18 tháng (gọi video với gia đình thì ổn).';

  @override
  String get helpTipsCard12Title => 'Khi nào cần gọi bác sĩ';

  @override
  String get helpTipsCard12Subtitle => 'Dấu hiệu cảnh báo cha mẹ cần biết.';

  @override
  String get helpTipsCard12Point1 =>
      'Dưới 3 tháng sốt ≥ 38°C: gọi ngay — bất kể ngày đêm.';

  @override
  String get helpTipsCard12Point2 =>
      'Khó thở, môi tím tái, hoặc rên rỉ khi thở = cấp cứu.';

  @override
  String get helpTipsCard12Point3 =>
      'Dấu hiệu mất nước: ít tã ướt, không nước mắt, thóp trũng.';

  @override
  String get helpTipsCard12Point4 =>
      'Không bú nhiều lần liên tiếp, hoặc nôn hết (đặc biệt nôn xanh).';

  @override
  String get helpTipsCard12Point5 =>
      'Mềm nhũn bất thường, khó đánh thức, hoặc khóc cao giọng không dỗ được.';

  @override
  String get helpTipsCard12Point6 => 'Phát ban không mờ khi ấn kính.';

  @override
  String get helpTipsCard12Point7 =>
      'Tin vào bản năng — bạn hiểu bé nhất; không bao giờ là \"làm phiền\" bác sĩ.';

  @override
  String get helpfulVideosScreenTitle => 'Video hữu ích';

  @override
  String get helpfulVideosSubtitle => 'Chủ đề YouTube chọn lọc cho cha mẹ mới';

  @override
  String get helpfulVideosWatchOnYoutube => 'Xem trên YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'Không thể mở YouTube. Đã cài đặt chưa?';

  @override
  String get helpfulVideosUnableToConnect => 'Không thể kết nối.';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'Cho bú mẹ';

  @override
  String get helpfulVideosGoodLatchTitle => 'Cách có khớp ngậm tốt';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'Hướng dẫn từng bước để đạt khớp ngậm sâu giúp tránh đau núm vú.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'Tăng nguồn sữa mẹ';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'Mẹo tăng sản xuất sữa bao gồm tần suất bú và tư thế.';

  @override
  String get helpfulVideosPositionsTitle => 'Tư thế cho bú';

  @override
  String get helpfulVideosPositionsDescription =>
      'Tư thế nôi, chéo nôi, ôm bóng và nằm nghiêng — tìm tư thế thoải mái nhất.';

  @override
  String get helpfulVideosPumpingStoringTitle => 'Hút và lưu trữ sữa mẹ';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'Cách dùng máy hút sữa hiệu quả và hướng dẫn lưu trữ an toàn.';

  @override
  String get helpfulVideosCategoryBabyMassage => 'Massage cho bé';

  @override
  String get helpfulVideosIndianMassageTitle => 'Massage dầu truyền thống';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'Kỹ thuật maalish truyền thống dùng dầu dừa/vừng — thúc đẩy gắn kết, tăng trưởng.';

  @override
  String get helpfulVideosColicMassageTitle => 'Massage giảm đau bụng';

  @override
  String get helpfulVideosColicMassageDescription =>
      'Các động tác massage bụng nhẹ nhàng giúp giảm đầy hơi và đau bụng.';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'Massage toàn thân cho bé';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'Quy trình massage từ đầu đến chân cho trẻ sơ sinh — an toàn và thư giãn.';

  @override
  String get helpfulVideosCategorySleepTraining => 'Luyện ngủ';

  @override
  String get helpfulVideosBedtimeRoutineTitle =>
      'Thiết lập thói quen trước khi ngủ';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'Cách tạo thói quen nhất quán báo hiệu giờ ngủ cho bé.';

  @override
  String get helpfulVideosSafeSleepTitle => 'Hướng dẫn ngủ an toàn (SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'Khuyến nghị ngủ an toàn — nằm ngửa, bề mặt cứng, ngủ chung phòng.';

  @override
  String get helpfulVideosWakeWindowsTitle => 'Hiểu thời gian thức';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'Cách tính giấc ngủ theo thời gian thức phù hợp độ tuổi.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'Phương pháp luyện ngủ nhẹ nhàng';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'Tổng quan về phương pháp Ferber, fading và các cách không để bé khóc.';

  @override
  String get helpfulVideosCategorySoothingCrying => 'Làm dịu tiếng khóc';

  @override
  String get helpfulVideosFiveSTitle => '5S của Harvey Karp';

  @override
  String get helpfulVideosFiveSDescription =>
      'Quấn tã, nằm nghiêng, xì xào, đu đưa, mút — phương pháp đã được chứng minh.';

  @override
  String get helpfulVideosSwaddleTitle => 'Cách quấn tã cho bé';

  @override
  String get helpfulVideosSwaddleDescription =>
      'Kỹ thuật quấn tã đúng cách giúp bé ấm áp, an toàn và ngủ lâu hơn.';

  @override
  String get helpfulVideosColicTitle => 'Hiểu về đau bụng (Colic)';

  @override
  String get helpfulVideosColicDescription =>
      'Đau bụng là gì, nguyên nhân và chiến lược giúp giảm khóc.';

  @override
  String get helpfulVideosBabywearingTitle => 'Địu bé để làm dịu';

  @override
  String get helpfulVideosBabywearingDescription =>
      'Cách địu bé giúp giảm khóc, hỗ trợ phát triển và rảnh tay.';

  @override
  String get helpfulVideosCategoryFirstFoods => 'Ăn dặm';

  @override
  String get helpfulVideosStartingSolidsTitle => 'Bắt đầu ăn dặm lúc 6 tháng';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'Dấu hiệu sẵn sàng, thực phẩm đầu tiên và cách giới thiệu an toàn.';

  @override
  String get helpfulVideosBlwTitle => 'Hướng dẫn ăn dặm tự chỉ huy (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'Giới thiệu BLW — cho ăn thức ăn cầm tay từ đầu thay vì nghiền.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'Thực phẩm đầu tiên kiểu Ấn Độ';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'Khichdi, nước đậu, cháo ragi và các món truyền thống khác.';

  @override
  String get helpfulVideosAllergensTitle =>
      'Giới thiệu thực phẩm dị ứng an toàn';

  @override
  String get helpfulVideosAllergensDescription =>
      'Cách và thời điểm giới thiệu thực phẩm dị ứng để giảm rủi ro.';

  @override
  String get reassuranceMsgOverwhelmed =>
      'Mọi cha mẹ đều cảm thấy quá tải đôi khi.';

  @override
  String get reassuranceMsgNotPerfect =>
      'Bạn không cần phải hoàn hảo — chỉ cần hiện diện.';

  @override
  String get reassuranceMsgAskForHelp =>
      'Yêu cầu giúp đỡ là dấu hiệu của sự mạnh mẽ.';

  @override
  String get reassuranceMsgBabyKnowsLove => 'Bé biết bạn yêu bé.';

  @override
  String get reassuranceMsgPhaseWillPass => 'Giai đoạn này sẽ qua.';

  @override
  String get reassuranceMsgRestWhenYouCan => 'Hãy nghỉ ngơi khi có thể.';

  @override
  String get reassuranceMsgYouAreEnough => 'Bạn đã làm rất tốt.';

  @override
  String get reassuranceMsgTrustInstincts => 'Hãy tin vào bản năng của bạn.';

  @override
  String get reassuranceMsgOkayToCry => 'Khóc cũng không sao.';

  @override
  String get reassuranceMsgNotAlone => 'Bạn không đơn độc.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'Việc bạn lo lắng nghĩa là bạn là cha mẹ tốt.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'Tiến bộ quan trọng hơn hoàn hảo.';

  @override
  String get reassuranceHelplineVandrevalaName =>
      'Tổng đài Hỗ trợ Tâm lý Quốc gia 111';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'Đường dây nóng sức khỏe tâm thần miễn phí 24/7.';

  @override
  String get reassuranceHelplineICallName => 'Đường dây nóng Ngày Mai';

  @override
  String get reassuranceHelplineICallDescription =>
      'Tư vấn tâm lý miễn phí — Thứ 2–Thứ 7, 8h–22h.';

  @override
  String get reassuranceHelplineSnehiName =>
      'Tổng đài Hỗ trợ Sức Khỏe Tâm Thần';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'Hỗ trợ cảm xúc và phòng chống tự tử — Thứ 2–Thứ 6, 8h–22h.';

  @override
  String get reassuranceAppBarTitle => 'Bạn đang làm rất tốt';

  @override
  String get reassuranceSupportHelplinesTitle => 'Đường dây hỗ trợ';

  @override
  String get reassuranceMoreRemindersTitle => 'Thêm nhắc nhở';

  @override
  String get reassuranceReminderForYouLabel => 'NHẮC NHỞ CHO BẠN';

  @override
  String get reassuranceTapForNextLabel => 'Nhấn để xem tiếp';

  @override
  String get reassuranceBreathingExerciseTitle => 'Bài tập thở';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'Thở hộp 4-4-4 để làm dịu hệ thần kinh';

  @override
  String get reassuranceReadyLabel => 'Sẵn sàng';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'Hít vào';

  @override
  String get reassuranceBreathPhaseHold => 'Giữ';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'Thở ra';

  @override
  String get reassuranceBreathPhaseRest => 'Nghỉ';

  @override
  String get reassuranceBreathChipIn => 'Hít';

  @override
  String get reassuranceBreathChipHold => 'Giữ';

  @override
  String get reassuranceBreathChipOut => 'Thở';

  @override
  String get reassuranceStopExerciseButton => 'Dừng bài tập';

  @override
  String get reassuranceStartBreathingButton => 'Bắt đầu thở';

  @override
  String get reassuranceCallButton => 'Gọi';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'Chu kỳ đã hoàn thành: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'Không thể mở trình gọi điện cho $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'Theo dõi nước';

  @override
  String get waterTrackerAppBarSubtitle => 'Giữ cơ thể đủ nước.';

  @override
  String get waterTrackerTodaysLogTitle => 'Nhật ký hôm nay';

  @override
  String get waterTrackerErrorLoadingData => 'Lỗi tải dữ liệu';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'trong mục tiêu ${goal}ml';
  }

  @override
  String get waterTrackerQuickAddTitle => 'Thêm nhanh';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError =>
      'Không thể lưu — kiểm tra kết nối và thử lại.';

  @override
  String get vaccinationAgeBirth => 'Sơ sinh';

  @override
  String get vaccinationAge6Weeks => '6 tuần';

  @override
  String get vaccinationAge10Weeks => '10 tuần';

  @override
  String get vaccinationAge14Weeks => '14 tuần';

  @override
  String get vaccinationAge6Months => '6 tháng';

  @override
  String get vaccinationAge9Months => '9 tháng';

  @override
  String get vaccinationAge12Months => '12 tháng';

  @override
  String get vaccinationAge15Months => '15 tháng';

  @override
  String get vaccinationAge18Months => '18 tháng';

  @override
  String get vaccinationAge2Years => '2 tuổi';

  @override
  String get vaccinationAge4To6Years => '4–6 tuổi';

  @override
  String get vaccinationScheduleTitle => 'Lịch tiêm chủng';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'Theo dõi các cột mốc tiêm chủng.';

  @override
  String get vaccinationSetupBabyFirstTitle => 'Thiết lập thông tin bé trước';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'Thêm ngày sinh của bé để chúng tôi xây dựng lịch tiêm chủng cá nhân hóa.';

  @override
  String get vaccinationAppBarTitle => 'Tiêm chủng';

  @override
  String get vaccinationAppBarSubtitle =>
      'Theo dõi vắc-xin của bé và bảo vệ sức khỏe';

  @override
  String get vaccinationOnTrackTitle => 'Bạn đang đi đúng lịch';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vắc-xin quá hạn',
      one: '1 vắc-xin quá hạn',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'Không có vắc-xin nào quá hạn.';

  @override
  String get vaccinationConsultPediatricianBody =>
      'Vui lòng tham khảo ý kiến bác sĩ nhi khoa.';

  @override
  String get vaccinationGivenLabel => 'vắc-xin đã tiêm';

  @override
  String get vaccinationCompletedLabel => 'Đã hoàn thành';

  @override
  String get vaccinationAgeGroupsTitle => 'Nhóm tuổi';

  @override
  String get vaccinationTrackByAgeSubtitle => 'Theo dõi vắc-xin theo độ tuổi';

  @override
  String get vaccinationSearchHint => 'Tìm kiếm vắc-xin hoặc bệnh...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup =>
      'Không có vắc-xin trong nhóm tuổi này.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'Không có kết quả cho \"$query\".';
  }

  @override
  String get vaccinationDueOnLabel => 'Đến hạn vào';

  @override
  String get vaccinationStatusLabel => 'Trạng thái';

  @override
  String get vaccinationStatusDone => 'XONG';

  @override
  String get vaccinationStatusOverdue => 'QUÁ HẠN';

  @override
  String get vaccinationStatusUpcoming => 'SẮP TỚI';

  @override
  String get vaccinationNotesLabel => 'Ghi chú';

  @override
  String get vaccinationAddNoteLabel => 'Thêm ghi chú';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return 'Đã bỏ đánh dấu $title';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return 'Đã đánh dấu xong $title';
  }

  @override
  String get vaccinationUndoButton => 'Hoàn tác';

  @override
  String get vaccinationMarkDoneButton => 'Đánh dấu xong';

  @override
  String get vaccinationStatusCompleted => 'Đã hoàn thành';

  @override
  String get vaccinationStatusDueNow => 'Đến hạn ngay';
}
