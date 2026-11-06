// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => 'ออกจากแอป?';

  @override
  String get shellExitAppBody => 'คุณแน่ใจหรือไม่ว่าต้องการออกจาก OneBaby?';

  @override
  String get shellCancelButton => 'ยกเลิก';

  @override
  String get shellExitButton => 'ออก';

  @override
  String get shellNavHome => 'หน้าหลัก';

  @override
  String get shellNavCry => 'เสียงร้อง';

  @override
  String get shellNavSleep => 'การนอน';

  @override
  String get shellNavRemind => 'เตือนความจำ';

  @override
  String get shellNavProfile => 'โปรไฟล์';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI ช่วยดูแลลูกน้อย เพื่อการเลี้ยงดูที่ชาญฉลาด';

  @override
  String get splashLoading => 'กำลังโหลด...';

  @override
  String get toolCryAnalyzerTitle => 'วิเคราะห์เสียงร้อง';

  @override
  String get toolCryAnalyzerDescription =>
      'ใช้ AI ช่วยวิเคราะห์ว่าเสียงร้องของลูกหมายถึงอะไร';

  @override
  String get toolSleepPredictionTitle => 'คาดการณ์การนอน';

  @override
  String get toolSleepPredictionDescription =>
      'AI ช่วยทำนายช่วงเวลาที่ลูกควรนอนหลับครั้งถัดไป';

  @override
  String get toolTrackerTitle => 'บันทึกกิจกรรม';

  @override
  String get toolTrackerDescription =>
      'บันทึกการกิน การนอน การเปลี่ยนผ้าอ้อม การเติบโต และสรุปผล';

  @override
  String get toolVaccinationTitle => 'บันทึกวัคซีน';

  @override
  String get toolVaccinationDescription =>
      'ติดตามตารางการฉีดวัคซีนและความครบถ้วน';

  @override
  String get toolDietChartTitle => 'ตารางอาหาร';

  @override
  String get toolDietChartDescription =>
      'คำแนะนำการเริ่มอาหารตามวัยและแผนโภชนาการ';

  @override
  String get toolUsefulTipsTitle => 'เคล็ดลับน่ารู้';

  @override
  String get toolUsefulTipsDescription =>
      'เคล็ดลับการเลี้ยงลูกตามหลักวิชาการแบ่งตามช่วงวัย';

  @override
  String get toolMythbustersTitle => 'ไขความเชื่อผิดๆ';

  @override
  String get toolMythbustersDescription =>
      'เจาะลึกความเชื่อผิดๆ เกี่ยวกับการดูแลลูกน้อย';

  @override
  String get toolHealthRecordsTitle => 'บันทึกสุขภาพ';

  @override
  String get toolHealthRecordsDescription =>
      'บันทึกข้อมูลสุขภาพอิเล็กทรอนิกส์สำหรับลูกน้อยของคุณ';

  @override
  String get toolRemindersTitle => 'การแจ้งเตือน';

  @override
  String get toolRemindersDescription =>
      'ตั้งค่าและจัดการการแจ้งเตือนต่างๆ สำหรับลูกน้อย';

  @override
  String get toolSoundsTitle => 'เสียงกล่อม';

  @override
  String get toolSoundsDescription =>
      'เสียง White Noise และเพลงกล่อมเด็กเพื่อช่วยให้ลูกหลับสบาย';

  @override
  String get toolCommunityChatTitle => 'ชุมชนพ่อแม่';

  @override
  String get toolCommunityChatDescription =>
      'เชื่อมต่อและแบ่งปันประสบการณ์กับพ่อแม่ท่านอื่น';

  @override
  String get toolMemoriesTitle => 'ความทรงจำ';

  @override
  String get toolMemoriesDescription =>
      'เก็บภาพเหตุการณ์สำคัญและช่วงเวลาที่น่าประทับใจ';

  @override
  String get toolMilestonesTitle => 'พัฒนาการ';

  @override
  String get toolMilestonesDescription =>
      'ฉลองทุกก้าวเล็กๆ (ยิ้มครั้งแรก, นั่ง, คลาน...)';

  @override
  String get allToolsAvailableFeaturesTitle => 'ฟีเจอร์ที่มีให้ใช้งาน';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count โมดูลที่กำหนดเอง';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return 'ไม่พบโมดูลที่ตรงกับ \"$query\"';
  }

  @override
  String get allToolsScreenTitle => 'เครื่องมือทั้งหมด';

  @override
  String get allToolsScreenSubtitle =>
      'สำรวจทางลัดและฟีเจอร์การเลี้ยงลูก\nที่ปรับแต่งได้';

  @override
  String get allToolsSearchHint => 'ค้นหาเครื่องมือ...';

  @override
  String get allToolsUtilityTag => 'เครื่องมือ';

  @override
  String get milestonesScreenTitle => 'พัฒนาการ';

  @override
  String get milestonesScreenSubtitle => 'ฉลองทุกก้าวเล็กๆ ของลูกน้อย ❤';

  @override
  String get milestoneProgressHeading => 'ความคืบหน้าพัฒนาการ';

  @override
  String get milestonesHeroTitle => 'ติดตามช่วงเวลาพิเศษของลูกน้อย';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => 'พัฒนาการที่ทำสำเร็จ';

  @override
  String get milestonesNoNeedToTypeTitle => 'ไม่ต้องพิมพ์!';

  @override
  String get milestonesNoNeedToTypeBody =>
      'แค่แตะเมื่อเหตุการณ์เกิดขึ้น เราจะบันทึกวันที่ให้คุณเอง';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days วัน';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months เดือน $days วัน';
  }

  @override
  String babyAgeDisplayDays(int days) {
    return 'อายุ $days วัน';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    return 'อายุ $weeks สัปดาห์';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    return 'อายุ $months เดือน';
  }

  @override
  String babyAgeDisplayYears(int years) {
    return 'อายุ $years ปี';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    return 'อายุ $years ปี $months เดือน';
  }

  @override
  String get milestoneNotYetLabel => 'ยังไม่ถึง';

  @override
  String get milestoneMarkAsDoneButton => 'ทำเครื่องหมายว่าสำเร็จ';

  @override
  String get milestoneFirstSmileTitle => 'ยิ้มครั้งแรก';

  @override
  String get milestoneFirstSmileSubtitle => 'ยิ้มเป็นครั้งแรก';

  @override
  String get milestoneFirstLaughTitle => 'หัวเราะครั้งแรก';

  @override
  String get milestoneFirstLaughSubtitle => 'หัวเราะออกมาดังๆ';

  @override
  String get milestoneRollsOverTitle => 'พลิกตัว';

  @override
  String get milestoneRollsOverSubtitle => 'พลิกจากท้องไปหลัง';

  @override
  String get milestoneFirstSitTitle => 'นั่งครั้งแรก';

  @override
  String get milestoneFirstSitSubtitle => 'นั่งได้โดยไม่ต้องมีคนช่วยพยุง';

  @override
  String get milestoneFirstCrawlTitle => 'คลานครั้งแรก';

  @override
  String get milestoneFirstCrawlSubtitle => 'คลานด้วยมือและเข่า';

  @override
  String get milestoneFirstStandTitle => 'ยืนครั้งแรก';

  @override
  String get milestoneFirstStandSubtitle => 'ยืนโดยมีคนช่วยพยุง';

  @override
  String get milestoneWaveByeTitle => 'โบกมือลา';

  @override
  String get milestoneWaveByeSubtitle => 'โบกมือบ๊ายบาย';

  @override
  String get milestoneFirstClapTitle => 'ปรบมือครั้งแรก';

  @override
  String get milestoneFirstClapSubtitle => 'ปรบมือ';

  @override
  String get milestoneFirstWordTitle => 'คำแรก';

  @override
  String get milestoneFirstWordSubtitle => 'พูดคำแรกออกมา';

  @override
  String get milestoneFirstStepsTitle => 'ก้าวแรก';

  @override
  String get milestoneFirstStepsSubtitle => 'เดินได้โดยไม่ต้องมีคนช่วยพยุง';

  @override
  String get trackerAppBarTitle => 'บันทึกกิจกรรมลูกน้อย';

  @override
  String get trackerAppBarSubtitle => 'บันทึก · ดูแล · การเติบโต';

  @override
  String get trackerLogsButton => 'ประวัติ';

  @override
  String get trackerUndoButton => 'ย้อนกลับ';

  @override
  String get trackerSectionFeed => 'การกิน';

  @override
  String trackerCountToday(int count) {
    return '$count ครั้งวันนี้';
  }

  @override
  String get trackerBreastfeedingHeading => 'การให้นมแม่';

  @override
  String get trackerBottleSolidHeading => 'ขวดนมและอาหารแข็ง';

  @override
  String get updateRequiredTitle => 'อัปเดต One Baby';

  @override
  String get updateRequiredBody =>
      'เวอร์ชันนี้ล้าสมัยแล้ว กรุณาอัปเดตเพื่อใช้ One Baby ต่อ ใช้เวลาเพียงครู่เดียว';

  @override
  String get updateRequiredButton => 'อัปเดตตอนนี้';

  @override
  String get updateRequiredStoreError =>
      'เปิดสโตร์ไม่ได้ กรุณาค้นหา One Baby ใน Google Play';

  @override
  String get trackerBreastfeedingLeft => 'นมแม่\nข้างซ้าย';

  @override
  String get trackerBreastfeedingRight => 'นมแม่\nข้างขวา';

  @override
  String get trackerTapToStop => 'แตะเพื่อหยุด';

  @override
  String get trackerTapToStart => 'แตะเพื่อเริ่ม';

  @override
  String get trackerTapToLog => 'แตะเพื่อบันทึก';

  @override
  String get trackerLabelBottle => 'ขวดนม';

  @override
  String get trackerLabelSolidFood => 'อาหารเสริม';

  @override
  String get trackerLabelSolid => 'อาหาร';

  @override
  String get trackerLabelDiaper => 'ผ้าอ้อม';

  @override
  String get trackerLabelSleep => 'การนอน';

  @override
  String get trackerLabelPump => 'ปั๊มนม';

  @override
  String get trackerLabelTemperature => 'อุณหภูมิ';

  @override
  String get trackerPumpUppercase => 'ปั๊มนม';

  @override
  String get trackerPumpingInProgress => 'กำลังปั๊มนม...';

  @override
  String get trackerDiaperUppercase => 'ผ้าอ้อม';

  @override
  String get trackerSleepUppercase => 'การนอน';

  @override
  String get trackerAwake => 'ตื่น';

  @override
  String get trackerSleepingEllipsis => 'กำลังนอน...';

  @override
  String get trackerBabyIsSleepingNow => 'ลูกน้อยกำลังนอนหลับ';

  @override
  String get trackerBabyIsCurrentlyAwake => 'ลูกน้อยกำลังตื่นอยู่';

  @override
  String get trackerStartSleepButton => 'เริ่มนอน';

  @override
  String get trackerStopSleepButton => 'หยุดนอน';

  @override
  String get trackerGrowthUppercase => 'การเติบโต';

  @override
  String get trackerGrowthMetricWeight => 'น้ำหนัก';

  @override
  String get trackerGrowthMetricHeight => 'ส่วนสูง';

  @override
  String get trackerGrowthMetricHead => 'รอบศีรษะ';

  @override
  String get trackerHeadCircumference => 'รอบศีรษะ';

  @override
  String get trackerLatestEntry => 'บันทึกล่าสุด';

  @override
  String get trackerTemperatureUppercase => 'อุณหภูมิ';

  @override
  String get trackerTempStatusLow => 'ต่ำ';

  @override
  String get trackerTempStatusHigh => 'สูง';

  @override
  String get trackerTempStatusNormal => 'ปกติ';

  @override
  String get trackerDiaperWet => 'ฉี่';

  @override
  String get trackerDiaperDirty => 'อึ';

  @override
  String get trackerDiaperMixed => 'ทั้งสองอย่าง';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return 'บันทึก $label แล้ว';
  }

  @override
  String get trackerSleepDiscardedTooShort =>
      'เวลาสั้นเกินไป — ไม่บันทึกการนอน';

  @override
  String get trackerLogSyncFailedError =>
      'บันทึกไว้ในอุปกรณ์นี้เท่านั้น — ตรวจสอบการเชื่อมต่อของคุณแล้วลองซิงค์อีกครั้ง';

  @override
  String get trackerSleepStarted => 'เริ่มนอนแล้ว';

  @override
  String get trackerPumpStarted => 'เริ่มปั๊มนมแล้ว';

  @override
  String trackerBreastSideStarted(String side) {
    return 'เริ่มให้นมข้าง $side';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return 'นมข้าง $side';
  }

  @override
  String get trackerPumpSessionLabel => 'รอบการปั๊มนม';

  @override
  String get trackerSleepStreamLabel => 'ช่วงการนอน';

  @override
  String get trackerStopButton => 'หยุด';

  @override
  String get trackerLogAFeedTitle => 'บันทึกการกิน';

  @override
  String get trackerPickLoggingCategory => 'เลือกหมวดหมู่ที่ต้องการบันทึก';

  @override
  String get trackerStartLeft => 'เริ่มข้างซ้าย';

  @override
  String get trackerStartRight => 'เริ่มข้างขวา';

  @override
  String get trackerEnterVolume => 'ระบุปริมาณ';

  @override
  String get trackerFoodName => 'ชื่ออาหาร';

  @override
  String get trackerBottleFeedTitle => 'กินนมขวด';

  @override
  String get trackerHowMuchDidBabyDrink => 'ลูกดื่มไปเท่าไหร่?';

  @override
  String get trackerCancelButton => 'ยกเลิก';

  @override
  String get trackerManualFeedTitle => 'เพิ่มการให้นม';

  @override
  String get trackerManualFeedSubtitle => 'บันทึกการให้นมที่เกิดขึ้นแล้ว';

  @override
  String get trackerStartOrManualSubtitle => 'คุณต้องการบันทึกอย่างไร?';

  @override
  String get trackerStartTimerLabel => 'เริ่มจับเวลา';

  @override
  String get trackerStartTimerHint => 'ติดตามสดตั้งแต่ตอนนี้';

  @override
  String get trackerEnterManuallyLabel => 'กรอกเอง';

  @override
  String get trackerEnterManuallyHint => 'เกิดขึ้นแล้ว — เลือกเวลา';

  @override
  String get trackerManualPumpTitle => 'เพิ่มการปั๊มนม';

  @override
  String get trackerManualPumpSubtitle => 'บันทึกการปั๊มนมที่เกิดขึ้นแล้ว';

  @override
  String get trackerManualSleepTitle => 'เพิ่มการนอน';

  @override
  String get trackerManualSleepSubtitle => 'บันทึกการนอนที่เกิดขึ้นแล้ว';

  @override
  String trackerManualStartedAt(String time) {
    return 'เริ่ม $time';
  }

  @override
  String get trackerManualToday => 'วันนี้';

  @override
  String get trackerManualMinutesSuffix => 'นาที';

  @override
  String get trackerManualLogButton => 'บันทึก';

  @override
  String get trackerManualDurationError => 'ใส่ระยะเวลาระหว่าง 1 ถึง 1440 นาที';

  @override
  String get trackerSaveDataButton => 'บันทึกข้อมูล';

  @override
  String get trackerEnterVolumeRangeError =>
      'กรุณาระบุปริมาณระหว่าง 1 ถึง 500 มล.';

  @override
  String get trackerSolidFoodTitle => 'อาหารเสริม';

  @override
  String get trackerWhatDidBabyEat => 'ลูกทานอะไร?';

  @override
  String get trackerSolidFoodHint => 'เช่น กล้วยบด, ข้าวต้ม';

  @override
  String get trackerSaveLogButton => 'บันทึก';

  @override
  String get trackerDiaperChangeTitle => 'เปลี่ยนผ้าอ้อม';

  @override
  String get trackerWhatKindWasIt => 'ลักษณะเป็นอย่างไร?';

  @override
  String get trackerPumpingSessionCompleteTitle => 'ปั๊มนมเสร็จสิ้น';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return 'ปั๊มได้เท่าไหร่? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => 'ข้ามการระบุปริมาณ';

  @override
  String get trackerConfirmSaveButton => 'ยืนยันการบันทึก';

  @override
  String get trackerLogGrowthTitle => 'บันทึกการเติบโต';

  @override
  String get trackerWhichMeasurementAreYouAdding => 'คุณต้องการบันทึกค่าใด?';

  @override
  String get trackerSaveButton => 'บันทึก';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return 'กรุณาระบุ $metric ระหว่าง $lo ถึง $hi $unit';
  }

  @override
  String get trackerLogTemperatureTitle => 'บันทึกอุณหภูมิ';

  @override
  String get trackerWhatsBabysTemperature => 'อุณหภูมิของลูกน้อยคือเท่าไหร่?';

  @override
  String get trackerLogTemperatureButton => 'บันทึกอุณหภูมิ';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return 'กรุณาระบุอุณหภูมิระหว่าง $lo ถึง $hi °$unit';
  }

  @override
  String get homeSlideCryAnalyzerTitle => 'วิเคราะห์เสียงร้อง';

  @override
  String get homeSlideCryAnalyzerSubtitle => 'เข้าใจเสียงร้องของลูกด้วย AI';

  @override
  String get homeSlideCryAnalyzerButton => 'วิเคราะห์เลย';

  @override
  String get homeSlideHealthRecordTitle => 'บันทึกสุขภาพ';

  @override
  String get homeSlideTrackerTitle => 'บันทึกกิจกรรม';

  @override
  String get homeQuickToolDietChart => 'ตารางอาหาร';

  @override
  String get homeQuickToolSounds => 'เสียงกล่อม';

  @override
  String get homeQuickToolVaccination => 'วัคซีน';

  @override
  String get homeQuickToolCommunity => 'ชุมชน';

  @override
  String get homeQuickToolMilestones => 'พัฒนาการ';

  @override
  String get homeQuickToolMemories => 'ความทรงจำ';

  @override
  String get homeGreetingHello => 'สวัสดี,';

  @override
  String get homeDefaultBabyName => 'ลูกน้อยของคุณ';

  @override
  String get homeWelcomeGreeting => 'ยินดีต้อนรับ 👋';

  @override
  String get homeSleepPredictionTitle => 'คาดการณ์การนอน';

  @override
  String get homeSleepPredictionPromptDefault =>
      'ทำนายช่วงเวลาที่ลูกควรนอนหลับครั้งถัดไปอย่างแม่นยำ';

  @override
  String get homeViewSleepPredictionButton => 'ดูการคาดการณ์การนอน';

  @override
  String get homeSmartToolsSectionTitle => 'เครื่องมืออัจฉริยะ';

  @override
  String get homeSectionViewAll => 'ดูทั้งหมด';

  @override
  String get homeTodaysRhythmTitle => 'กิจวัตรวันนี้';

  @override
  String get homeTimeAxis12Am => 'เที่ยงคืน';

  @override
  String get homeTimeAxis6Am => '6 โมงเช้า';

  @override
  String get homeTimeAxis12Pm => 'เที่ยงวัน';

  @override
  String get homeTimeAxis6Pm => '6 โมงเย็น';

  @override
  String get homeQuickLogSectionTitle => 'บันทึกด่วน';

  @override
  String get homeQuickLogFeedTitle => 'การกิน';

  @override
  String get homeQuickLogSleepTitle => 'การนอน';

  @override
  String get homeQuickLogPumpTitle => 'ปั๊มนม';

  @override
  String get homeQuickLogDiaperTitle => 'ผ้าอ้อม';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ครั้ง',
      one: '1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count งีบ',
      one: '1 งีบ',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => 'เคล็ดลับประจำวัน';

  @override
  String get homeOpenFullTrackerButton => 'เปิดบันทึกทั้งหมด →';

  @override
  String get homeLogAFeedSheetTitle => 'บันทึกการกิน';

  @override
  String get homeFeedOptionBreastLeft => 'นมแม่ — ข้างซ้าย';

  @override
  String get homeFeedLabelBreastLeft => 'นมข้างซ้าย';

  @override
  String get homeFeedOptionBreastRight => 'นมแม่ — ข้างขวา';

  @override
  String get homeFeedLabelBreastRight => 'นมข้างขวา';

  @override
  String get homeFeedOptionBottle => 'ขวดนม — ระบุ มล.';

  @override
  String get homeBottleFeedSheetTitle => 'กินนมขวด';

  @override
  String get homeFeedLabelBottle => 'ขวดนม';

  @override
  String get homeFeedOptionSolid => 'อาหารเสริม — ระบุชื่อ';

  @override
  String get homeSolidFoodSheetTitle => 'อาหารเสริม';

  @override
  String get homeSolidFoodHint => 'เช่น กล้วยบด';

  @override
  String get homeFeedLabelSolid => 'อาหาร';

  @override
  String get homeLogPumpingSheetTitle => 'บันทึกการปั๊มนม';

  @override
  String get homePumpLabel => 'ปั๊มนม';

  @override
  String get homeLogDiaperSheetTitle => 'บันทึกการเปลี่ยนผ้าอ้อม';

  @override
  String get homeDiaperKindWet => 'ฉี่';

  @override
  String get homeDiaperKindDirty => 'อึ';

  @override
  String get homeDiaperKindMixed => 'ทั้งสองอย่าง';

  @override
  String get homeDiaperLabel => 'ผ้าอ้อม';

  @override
  String get homeAmountVolumeError => 'กรุณาระบุปริมาณระหว่าง 1 ถึง 500 มล.';

  @override
  String get homeGenericSaveButton => 'บันทึก';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return 'บันทึก $label · $note แล้ว';
  }

  @override
  String homeEntryLogged(String label) {
    return 'บันทึก $label แล้ว';
  }

  @override
  String get homeTipDailyRoutine => 'การทำกิจวัตรก่อนนอนช่วยให้ลูกหลับเร็วขึ้น';

  @override
  String get homeTipTummyTime =>
      'การฝึกนอนคว่ำช่วยสร้างกล้ามเนื้อคอและไหล่ให้แข็งแรง';

  @override
  String get homeTipHungerCues =>
      'ตอบสนองต่อสัญญาณหิวแต่เนิ่นๆ เช่น การดูดนิ้วหรือหันหน้าหา';

  @override
  String get homeTipDimRoom =>
      'ห้องที่มืดและสงบช่วยให้ลูกเรียนรู้ความแตกต่างระหว่างกลางวันและกลางคืน';

  @override
  String get homeTipTalkSing =>
      'พูดคุยและร้องเพลงให้ลูกฟังบ่อยๆ ช่วยพัฒนาทักษะภาษา';

  @override
  String get homeTipBurping =>
      'จับลูกเรอระหว่างและหลังมื้ออาหารเพื่อลดลมในท้อง';

  @override
  String get homeTipWakeWindows =>
      'สังเกตช่วงเวลาตื่น: ลูกที่เหนื่อยเกินไปจะหลับยากขึ้น';

  @override
  String get homeTipSkinToSkin =>
      'การสัมผัสแบบเนื้อแนบเนื้อช่วยให้ลูกสงบและปรับอุณหภูมิร่างกาย';

  @override
  String get homeTipSterilise => 'นึ่งขวดนมและล้างมือก่อนเตรียมอาหารทุกครั้ง';

  @override
  String get homeTipWetDiapers =>
      'สังเกตผ้าอ้อมเปียก: 6 ผืนขึ้นไปต่อวันมักหมายถึงลูกได้รับนมเพียงพอ';

  @override
  String get homeTipCereal => 'อย่าผสมซีเรียลในขวดนมเว้นแต่กุมารแพทย์จะแนะนำ';

  @override
  String get homeTipReadDaily =>
      'อ่านหนังสือให้ลูกฟังทุกวัน ลูกจะชอบจังหวะเสียงของคุณ';

  @override
  String get homeTipOneFoodAtATime =>
      'เริ่มอาหารใหม่ทีละอย่างและรอ 3 วันก่อนเริ่มอย่างถัดไป';

  @override
  String get homeTipBareCrib =>
      'เตียงนอนควรโล่ง: ไม่มีหมอน ผ้าห่ม หรือของเล่น เพื่อความปลอดภัย';

  @override
  String get bottomNavHome => 'หน้าหลัก';

  @override
  String get bottomNavCry => 'เสียงร้อง';

  @override
  String get bottomNavQuickLog => 'บันทึกด่วน';

  @override
  String get bottomNavReminders => 'เตือนความจำ';

  @override
  String get bottomNavProfile => 'โปรไฟล์';

  @override
  String get phoneOtpInvalidNumber => 'กรุณาระบุเบอร์มือถือ 10 หลักที่ถูกต้อง';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return 'ส่งรหัสไปที่ +91 $phone';
  }

  @override
  String get phoneOtpEnterCodeTitle => 'กรอกรหัส';

  @override
  String get phoneOtpLoginTitle => 'เข้าสู่ระบบด้วยเบอร์โทร';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return 'เราส่งรหัส 6 หลักไปที่ +91 $phone';
  }

  @override
  String get phoneOtpLoginSubtitle =>
      'เราจะส่งรหัส 6 หลักเพื่อยืนยันเบอร์โทรของคุณ';

  @override
  String get phoneOtpMobileNumberHint => 'เบอร์มือถือ';

  @override
  String get phoneOtpSendCodeButton => 'ส่งรหัส';

  @override
  String get phoneOtpVerifyContinueButton => 'ยืนยันและดำเนินการต่อ';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return 'ส่งรหัสอีกครั้งใน $seconds วินาที';
  }

  @override
  String get phoneOtpResendCodeButton => 'ส่งรหัสอีกครั้ง';

  @override
  String get phoneOtpChangeNumberButton => 'เปลี่ยนเบอร์';

  @override
  String get authEnterEmailFirst => 'กรอกอีเมลด้านบน แล้วแตะ ลืมรหัสผ่าน';

  @override
  String get authResetLinkSentIfExists =>
      'หากมีบัญชีที่ใช้อีเมลนี้ เราได้ส่งลิงก์รีเซ็ตรหัสผ่านไปให้แล้ว';

  @override
  String get authResetEmailFailed =>
      'ไม่สามารถส่งอีเมลรีเซ็ตรหัสผ่านได้ กรุณาลองใหม่อีกครั้ง';

  @override
  String get authYourNameLabel => 'ชื่อของคุณ';

  @override
  String get authYourNameHint => 'เช่น ปรียา ชาร์มา';

  @override
  String get authNameRequiredError => 'กรุณาระบุชื่อ';

  @override
  String get authEmailAddressLabel => 'อีเมล';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => 'กรุณาระบุอีเมล';

  @override
  String get authEmailInvalidError => 'กรุณาระบุอีเมลที่ถูกต้อง';

  @override
  String get authPasswordLabel => 'รหัสผ่าน';

  @override
  String get authPasswordHint => 'อย่างน้อย 6 ตัวอักษร';

  @override
  String get authPasswordRequiredError => 'กรุณาระบุรหัสผ่าน';

  @override
  String get authPasswordTooShortError =>
      'รหัสผ่านต้องมีความยาวอย่างน้อย 8 ตัวอักษร';

  @override
  String get authPasswordComplexityError =>
      'รหัสผ่านต้องประกอบด้วยตัวอักษรและตัวเลข';

  @override
  String get authForgotPasswordLink => 'ลืมรหัสผ่าน?';

  @override
  String get authSignInButton => 'เข้าสู่ระบบ';

  @override
  String get authSignUpButton => 'สมัครสมาชิก';

  @override
  String get authOrContinueWith => 'หรือดำเนินการต่อด้วย';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => 'เบอร์โทร';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => 'ยังไม่มีบัญชี? ';

  @override
  String get authHaveAccountPrompt => 'มีบัญชีอยู่แล้ว? ';

  @override
  String get authContinueAsDemo => 'ทดลองใช้งาน';

  @override
  String get authGoogleSignInUnavailable =>
      'ไม่สามารถเข้าสู่ระบบด้วย Google ได้';

  @override
  String get authGoogleSignInFailed =>
      'เข้าสู่ระบบด้วย Google ล้มเหลว กรุณาลองใหม่';

  @override
  String get authAppleSignInFailed =>
      'เข้าสู่ระบบด้วย Apple ล้มเหลว กรุณาลองใหม่';

  @override
  String get babyDetailsPhotoPickerError => 'ไม่สามารถเปิดตัวเลือกรูปภาพ';

  @override
  String get babyDetailsSelectDobError => 'กรุณาระบุวันเกิดของลูกน้อย';

  @override
  String get babyDetailsSelectGenderError => 'กรุณาระบุเพศของลูกน้อย';

  @override
  String get babyDetailsDefaultBabyName => 'ลูกน้อยของคุณ';

  @override
  String get babyDetailsSaveError => 'ไม่สามารถบันทึกได้ กรุณาลองใหม่อีกครั้ง';

  @override
  String get babyDetailsAppBarTitle => 'ข้อมูลลูกน้อย';

  @override
  String get babyDetailsAppBarSubtitle =>
      'มาปรับแต่งประสบการณ์การใช้งานให้เหมาะกับลูกน้อยของคุณ';

  @override
  String get babyDetailsNameLabel => 'ชื่อลูกน้อย (ไม่บังคับ)';

  @override
  String get babyDetailsNameHint => 'มีล่า';

  @override
  String get babyDetailsBirthDateLabel => 'วันเกิด';

  @override
  String get babyDetailsSelectDatePlaceholder => 'เลือกวันที่';

  @override
  String get babyDetailsGenderLabel => 'เพศ';

  @override
  String get babyDetailsGenderBoy => 'ชาย';

  @override
  String get babyDetailsGenderGirl => 'หญิง';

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
  String get babyDetailsDimensionsLabel => 'ขนาดร่างกาย';

  @override
  String get babyDetailsOptionalTag => '(ไม่บังคับ)';

  @override
  String get babyDetailsHeightLabel => 'ส่วนสูง';

  @override
  String get babyDetailsWeightLabel => 'น้ำหนัก';

  @override
  String get babyDetailsHeadCircumferenceLabel => 'รอบศีรษะ';

  @override
  String get babyDetailsUnitCm => 'ซม.';

  @override
  String get babyDetailsUnitKg => 'กก.';

  @override
  String get babyDetailsUnitLbs => 'ปอนด์';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => 'บันทึกข้อมูลทั้งหมด';

  @override
  String get babyDetailsSkipButton => 'ข้ามไปก่อน';

  @override
  String get languageChooseYourLanguageTitle => 'เลือกภาษา';

  @override
  String get languageChangeAnytimeInSettings =>
      'คุณสามารถเปลี่ยนภาษาได้ตลอดเวลาในการตั้งค่า';

  @override
  String get languageSearchHint => 'ค้นหาภาษา';

  @override
  String get languageNoLanguagesFound => 'ไม่พบภาษาที่ค้นหา';

  @override
  String get languageTrySearchingDifferentKeywords => 'ลองใช้คำค้นหาอื่น';

  @override
  String get languageRecommendedSectionTitle => 'แนะนำ';

  @override
  String get languageIndianLanguagesSectionTitle => 'ภาษาในอินเดีย';

  @override
  String languageCountLanguages(int count) {
    return '$count ภาษา';
  }

  @override
  String get languageCountryLanguagesSectionTitle => 'ภาษาตามประเทศ';

  @override
  String languageCountCountries(int count) {
    return '$count ประเทศ';
  }

  @override
  String get languageShowLess => 'แสดงน้อยลง';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+อีก $count ภาษา';
  }

  @override
  String get languageIndianLanguagesLabel => 'ภาษาในอินเดีย';

  @override
  String languageMoreCountriesCount(int count) {
    return '+อีก $count ประเทศ';
  }

  @override
  String get languageCountryLanguagesLabel => 'ภาษาตามประเทศ';

  @override
  String get languageContinueButton => 'ดำเนินการต่อ';

  @override
  String get languageMoreIndianLanguagesDialogTitle => 'ภาษาในอินเดียเพิ่มเติม';

  @override
  String get languageMoreIndianLanguagesDialogBody =>
      'ภาษาเพิ่มเติมจะพร้อมใช้งานเร็วๆ นี้!';

  @override
  String get languageMoreCountriesDialogTitle => 'ประเทศเพิ่มเติม';

  @override
  String get languageMoreCountriesDialogBody =>
      'ประเทศเพิ่มเติมจะพร้อมใช้งานเร็วๆ นี้!';

  @override
  String get languageOkButton => 'ตกลง';

  @override
  String get adminTabDashboard => 'แดชบอร์ด';

  @override
  String get adminTabUsers => 'ผู้ใช้';

  @override
  String get adminTabMessages => 'ข้อความ';

  @override
  String get adminTabPrompts => 'คำสั่ง AI';

  @override
  String get adminTabSamples => 'ตัวอย่าง';

  @override
  String get adminTabTools => 'เครื่องมือ';

  @override
  String get adminPanelTitle => 'แผงควบคุมผู้ดูแล';

  @override
  String get adminNoAccessTitle => 'ไม่มีสิทธิ์เข้าถึง';

  @override
  String get adminAccessRequiredBody => 'ต้องมีสิทธิ์ผู้ดูแลระบบ';

  @override
  String get adminStatTotalUsers => 'ผู้ใช้ทั้งหมด';

  @override
  String get adminStatActiveUsers => 'ผู้ใช้งานปัจจุบัน';

  @override
  String get adminStatMessages => 'ข้อความ';

  @override
  String get adminStatCryAnalyses => 'การวิเคราะห์เสียงร้อง';

  @override
  String get adminStatPrompts => 'คำสั่ง AI';

  @override
  String get adminStatCrySamples => 'ตัวอย่างเสียงร้อง';

  @override
  String get adminDashboardHeading => 'แดชบอร์ดผู้ดูแล';

  @override
  String get adminPlatformOverviewSubtitle => 'ภาพรวมแพลตฟอร์ม One Baby';

  @override
  String get adminPlatformStatsHeading => 'สถิติแพลตฟอร์ม';

  @override
  String get adminSearchUsersHint => 'ค้นหาผู้ใช้...';

  @override
  String get adminFilterAll => 'ทั้งหมด';

  @override
  String get adminFilterAdmins => 'ผู้ดูแล';

  @override
  String get adminFilterUsers => 'ผู้ใช้';

  @override
  String get adminFilterBanned => 'ถูกแบน';

  @override
  String get adminNoUsersFound => 'ไม่พบผู้ใช้';

  @override
  String adminErrorWithMessage(String message) {
    return 'ข้อผิดพลาด: $message';
  }

  @override
  String get adminDeleteUserTitle => 'ลบผู้ใช้';

  @override
  String adminDeleteUserBody(String name) {
    return 'ลบ $name? การกระทำนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get adminCancelButton => 'ยกเลิก';

  @override
  String get adminDeleteButton => 'ลบ';

  @override
  String get adminUnknownLabel => 'ไม่ทราบ';

  @override
  String get adminBadgeAdmin => 'ผู้ดูแล';

  @override
  String get adminBadgeBanned => 'ถูกแบน';

  @override
  String get adminMakeAdminAction => 'ตั้งเป็นผู้ดูแล';

  @override
  String get adminRemoveAdminAction => 'ถอดสิทธิ์ผู้ดูแล';

  @override
  String get adminUnbanUserAction => 'ปลดแบน';

  @override
  String get adminBanUserAction => 'แบนผู้ใช้';

  @override
  String adminSelectedCount(int count) {
    return 'เลือกแล้ว $count';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count ข้อความ';
  }

  @override
  String get adminSelectAction => 'เลือก';

  @override
  String get adminNoMessages => 'ไม่มีข้อความ';

  @override
  String get adminDeleteMessageTitle => 'ลบข้อความ';

  @override
  String get adminDeleteMessageBody =>
      'ลบข้อความนี้? การกระทำนี้ไม่สามารถย้อนกลับได้';

  @override
  String get adminDeleteMessagesTitle => 'ลบข้อความ';

  @override
  String adminDeleteMessagesBody(int count) {
    return 'ลบ $count ข้อความ?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => 'ผู้ใช้';

  @override
  String adminPromptsCount(int count) {
    return '$count คำสั่ง';
  }

  @override
  String get adminNewButton => 'ใหม่';

  @override
  String get adminNoPrompts => 'ไม่มีคำสั่ง';

  @override
  String get adminEditPromptTitle => 'แก้ไขคำสั่ง';

  @override
  String get adminNewPromptTitle => 'คำสั่งใหม่';

  @override
  String get adminNameFieldLabel => 'ชื่อ';

  @override
  String get adminContentFieldLabel => 'เนื้อหา';

  @override
  String get adminSaveButton => 'บันทึก';

  @override
  String get adminDeletePromptTitle => 'ลบคำสั่ง';

  @override
  String adminDeletePromptBody(String name) {
    return 'ลบ \"$name\"?';
  }

  @override
  String get adminThisPromptFallback => 'คำสั่งนี้';

  @override
  String get adminUntitledLabel => 'ไม่มีชื่อ';

  @override
  String get adminBadgeActive => 'ใช้งานอยู่';

  @override
  String adminSamplesCount(int count) {
    return '$count ตัวอย่าง';
  }

  @override
  String get adminNoCrySamples => 'ไม่มีตัวอย่างเสียงร้อง';

  @override
  String get adminEditSampleTitle => 'แก้ไขตัวอย่าง';

  @override
  String get adminNewCrySampleTitle => 'ตัวอย่างเสียงร้องใหม่';

  @override
  String get adminLabelFieldHint => 'ป้ายกำกับ (เช่น หิว)';

  @override
  String get adminAudioUrlFieldLabel => 'URL เสียง';

  @override
  String get adminNotesFieldLabel => 'หมายเหตุ';

  @override
  String get adminDeleteSampleTitle => 'ลบตัวอย่าง';

  @override
  String adminDeleteSampleBody(String label) {
    return 'ลบ \"$label\"?';
  }

  @override
  String get adminThisSampleFallback => 'ตัวอย่างนี้';

  @override
  String get adminToggleToolVisibilityBody =>
      'สลับการมองเห็นเครื่องมือสำหรับผู้ใช้ทุกคน';

  @override
  String get adminHiddenToolsSaved => 'บันทึกการซ่อนเครื่องมือแล้ว';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return 'บันทึกการซ่อนเครื่องมือล้มเหลว: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => 'วิเคราะห์เสียงร้อง';

  @override
  String get adminDefaultToolSleepTracker => 'บันทึกการนอน';

  @override
  String get adminDefaultToolDailyTracker => 'บันทึกกิจกรรม';

  @override
  String get adminDefaultToolVaccination => 'วัคซีน';

  @override
  String get adminDefaultToolReminders => 'เตือนความจำ';

  @override
  String get adminDefaultToolMemories => 'ความทรงจำ';

  @override
  String get adminDefaultToolCommunity => 'ชุมชน';

  @override
  String get adminDefaultToolSoothingSounds => 'เสียงกล่อม';

  @override
  String get adminDefaultToolTipsAdvice => 'เคล็ดลับและคำแนะนำ';

  @override
  String get adminDefaultToolWaterTracker => 'บันทึกการดื่มน้ำ';

  @override
  String get notificationsScreenTitle => 'การแจ้งเตือน';

  @override
  String get notificationsTimeJustNow => 'เมื่อสักครู่';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes นาทีที่แล้ว';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours ชั่วโมงที่แล้ว';
  }

  @override
  String get notificationsTimeYesterday => 'เมื่อวาน';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days วันที่แล้ว';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks สัปดาห์ที่แล้ว';
  }

  @override
  String get notificationsEmptyTitle => 'ยังไม่มีการแจ้งเตือน';

  @override
  String get notificationsEmptyBody =>
      'คุณได้รับข้อมูลครบถ้วนแล้ว! เราจะแจ้งเตือนคุณเกี่ยวกับสิ่งที่ต้องทำ พัฒนาการ และเคล็ดลับที่เป็นประโยชน์';

  @override
  String get notificationsSetReminderButton => 'ตั้งการแจ้งเตือน';

  @override
  String get notificationsErrorTitle => 'ไม่สามารถโหลดการแจ้งเตือน';

  @override
  String get notificationsErrorBody => 'ตรวจสอบการเชื่อมต่อแล้วลองใหม่อีกครั้ง';

  @override
  String get notificationsTryAgainButton => 'ลองใหม่อีกครั้ง';

  @override
  String get communityScreenTitle => 'ชุมชน';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3 เดือน';

  @override
  String get communityCategoryThreeToSixMonths => '3–6 เดือน';

  @override
  String get communityCategorySixToTwelveMonths => '6–12 เดือน';

  @override
  String get communityCategorySleep => 'การนอน';

  @override
  String get communityLoadError => 'ไม่สามารถโหลดชุมชนได้';

  @override
  String get communityComposerHint => 'พิมพ์อะไรบางอย่าง...';

  @override
  String get communityPostFailed => 'ไม่สามารถโพสต์ได้ — ลองใหม่อีกครั้ง';

  @override
  String get communityHideReplies => 'ซ่อนคำตอบ';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดูอีก $count คำตอบ',
      one: 'ดูอีก 1 คำตอบ',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => 'ผู้ปกครอง';

  @override
  String get communityMenuDelete => 'ลบโพสต์';

  @override
  String get communityMenuReport => 'รายงานโพสต์';

  @override
  String get communityMenuBlock => 'บล็อกผู้ใช้นี้';

  @override
  String get communityDeleteConfirmTitle => 'ลบโพสต์นี้ใช่ไหม';

  @override
  String get communityReportedToast => 'ขอบคุณที่รายงาน เราจะตรวจสอบโพสต์นี้';

  @override
  String get communityBlockedToast => 'คุณจะไม่เห็นโพสต์จากผู้ใช้นี้อีก';

  @override
  String get communityRulesTitle => 'กฎของชุมชน';

  @override
  String get communityRulesBody =>
      'ที่นี่เป็นพื้นที่ที่อบอุ่นและช่วยเหลือกันสำหรับพ่อแม่ เมื่อโพสต์ คุณยอมรับว่าจะไม่แชร์เนื้อหาที่หยาบคาย สร้างความเกลียดชัง มีเนื้อหาทางเพศ หรือคุกคาม รวมถึงสแปม โพสต์ที่ละเมิดกฎเหล่านี้จะถูกลบ และคุณสามารถรายงานหรือบล็อกผู้ที่ละเมิดได้';

  @override
  String get communityRulesAgree => 'ฉันยอมรับ';

  @override
  String get communityPostRejected =>
      'โพสต์ของคุณมีถ้อยคำที่ไม่อนุญาตในที่นี้ โปรดแก้ไขแล้วลองอีกครั้ง';

  @override
  String get communityRetryButton => 'ลองอีกครั้ง';

  @override
  String get communityEmptyState => 'ยังไม่มีโพสต์ มาเป็นคนแรกที่ทักทายกัน!';

  @override
  String get searchScreenHint => 'ค้นหาเครื่องมือ, เคล็ดลับ, หน้าจอ...';

  @override
  String get searchEmptyStateTitle => 'คุณกำลังมองหาอะไร?';

  @override
  String get searchEmptyStateSubtitle =>
      'ค้นหาเครื่องมือ หน้าจอ และเคล็ดลับที่เป็นประโยชน์ได้ในที่เดียว';

  @override
  String get searchSuggestionSleep => 'การนอน';

  @override
  String get searchSuggestionFeed => 'การกิน';

  @override
  String get searchSuggestionCry => 'เสียงร้อง';

  @override
  String get searchSuggestionVaccine => 'วัคซีน';

  @override
  String get searchSuggestionSounds => 'เสียงกล่อม';

  @override
  String get searchSuggestionTips => 'เคล็ดลับ';

  @override
  String searchNoResultsForQuery(String query) {
    return 'ไม่พบผลลัพธ์สำหรับ \"$query\"';
  }

  @override
  String get searchNoResultsHint =>
      'ลองใช้คำค้นหาอื่นหรือเรียกดูเครื่องมือทั้งหมด';

  @override
  String get searchBrowseAllToolsButton => 'เรียกดูเครื่องมือทั้งหมด';

  @override
  String get searchItemCryAnalyzerTitle => 'วิเคราะห์เสียงร้อง';

  @override
  String get searchItemCryAnalyzerSubtitle => 'ระบุความหมายเสียงร้องของลูก';

  @override
  String get searchItemSleepTrackerTitle => 'บันทึกการนอน';

  @override
  String get searchItemSleepTrackerSubtitle => 'บันทึกและติดตามทุกช่วงการนอน';

  @override
  String get searchItemSleepAnalysisTitle => 'วิเคราะห์การนอน';

  @override
  String get searchItemSleepAnalysisSubtitle => 'กราฟและข้อมูลเชิงลึกจากการนอน';

  @override
  String get searchItemSleepPredictionTitle => 'คาดการณ์การนอน';

  @override
  String get searchItemSleepPredictionSubtitle =>
      'AI ช่วยทำนายช่วงเวลาที่ลูกควรนอน';

  @override
  String get searchItemFeedTrackerTitle => 'บันทึกการกิน';

  @override
  String get searchItemFeedTrackerSubtitle => 'บันทึกนมขวด อาหารเสริม และน้ำ';

  @override
  String get searchItemBreastfeedingTitle => 'การให้นมแม่';

  @override
  String get searchItemBreastfeedingSubtitle => 'จับเวลาและบันทึกการให้นมแม่';

  @override
  String get searchItemWaterTrackerTitle => 'บันทึกการดื่มน้ำ';

  @override
  String get searchItemWaterTrackerSubtitle => 'ติดตามการดื่มน้ำของคุณ';

  @override
  String get searchItemVaccinationTitle => 'วัคซีน';

  @override
  String get searchItemVaccinationSubtitle => 'ตารางการฉีดวัคซีนและการติดตาม';

  @override
  String get searchItemDietChartTitle => 'ตารางอาหาร';

  @override
  String get searchItemDietChartSubtitle => 'คำแนะนำการเริ่มอาหารตามวัย';

  @override
  String get searchItemMemoriesTitle => 'ความทรงจำ';

  @override
  String get searchItemMemoriesSubtitle => 'เก็บภาพเหตุการณ์สำคัญ';

  @override
  String get searchItemSoundsTitle => 'เสียงกล่อม';

  @override
  String get searchItemSoundsSubtitle => 'White Noise และเพลงกล่อมเด็ก';

  @override
  String get searchItemTipsHelpTitle => 'เคล็ดลับและคำแนะนำ';

  @override
  String get searchItemTipsHelpSubtitle => 'เคล็ดลับการเลี้ยงลูกตามช่วงวัย';

  @override
  String get searchItemMythBustersTitle => 'ไขความเชื่อผิดๆ';

  @override
  String get searchItemMythBustersSubtitle =>
      'เจาะลึกความเชื่อผิดๆ เกี่ยวกับการดูแลลูก';

  @override
  String get searchItemHelpfulVideosTitle => 'วิดีโอแนะนำ';

  @override
  String get searchItemHelpfulVideosSubtitle =>
      'วิดีโอเกี่ยวกับการกิน การนอน และอื่นๆ';

  @override
  String get searchItemReassuranceTitle => 'กำลังใจ';

  @override
  String get searchItemReassuranceSubtitle => 'คำแนะนำสำหรับพ่อแม่มือใหม่';

  @override
  String get searchItemCommunityTitle => 'ชุมชน';

  @override
  String get searchItemCommunitySubtitle => 'เชื่อมต่อกับพ่อแม่ท่านอื่น';

  @override
  String get searchItemRemindersTitle => 'การแจ้งเตือน';

  @override
  String get searchItemRemindersSubtitle => 'ตั้งค่าการแจ้งเตือนการกินและยา';

  @override
  String get searchItemHealthRecordsTitle => 'บันทึกสุขภาพ';

  @override
  String get searchItemHealthRecordsSubtitle => 'บันทึกสุขภาพอิเล็กทรอนิกส์';

  @override
  String get searchItemMilestonesTitle => 'พัฒนาการ';

  @override
  String get searchItemMilestonesSubtitle => 'ฉลองทุกก้าวเล็กๆ ของลูกน้อย';

  @override
  String get searchItemProfileTitle => 'โปรไฟล์';

  @override
  String get searchItemProfileSubtitle => 'ดูและอัปเดตการตั้งค่าบัญชี';

  @override
  String get searchItemNotificationsTitle => 'การแจ้งเตือน';

  @override
  String get searchItemNotificationsSubtitle => 'ดูการแจ้งเตือนล่าสุด';

  @override
  String get ehrCategoryAll => 'ทั้งหมด';

  @override
  String get ehrCategoryDoctorVisit => 'พบแพทย์';

  @override
  String get ehrCategoryPrescription => 'ใบสั่งยา';

  @override
  String get ehrCategoryAllergy => 'อาการแพ้';

  @override
  String get ehrCategoryLabResults => 'ผลแล็บ';

  @override
  String get ehrScreenTitle => 'บันทึกสุขภาพ';

  @override
  String get ehrScreenSubtitle => 'จัดการและเข้าถึงข้อมูลสุขภาพอย่างปลอดภัย';

  @override
  String get ehrAddButton => 'เพิ่ม';

  @override
  String get ehrDataProtectedBanner => 'ข้อมูลของคุณได้รับการปกป้องและเข้ารหัส';

  @override
  String get ehrPrivacyFooterTitle => 'ความเป็นส่วนตัวของคุณคือสิ่งสำคัญ';

  @override
  String get ehrPrivacyFooterBody =>
      'เราใช้การเข้ารหัสมาตรฐานอุตสาหกรรมเพื่อรักษาข้อมูลสุขภาพของคุณให้เป็นส่วนตัวและปลอดภัย';

  @override
  String get ehrDeleteRecordTitle => 'ลบบันทึก?';

  @override
  String ehrDeleteRecordBody(String title) {
    return 'ลบ \"$title\"? การกระทำนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get ehrDeleteButton => 'ลบ';

  @override
  String get ehrAttachmentFallback => 'ไฟล์แนบ';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => 'ไม่พบบันทึกที่ตรงกัน';

  @override
  String get ehrNoRecordsYetTitle => 'ยังไม่มีบันทึกสุขภาพ';

  @override
  String get ehrTryDifferentFilterBody => 'ลองเลือกตัวกรองหมวดหมู่ใหม่';

  @override
  String get ehrEmptyStateBody =>
      'เพิ่มบันทึกการพบแพทย์ ใบสั่งยา อาการแพ้ และผลแล็บ เพื่อให้พร้อมใช้งานในการนัดหมายครั้งถัดไป';

  @override
  String get ehrAddFirstRecordButton => 'เพิ่มบันทึกแรกของคุณ';

  @override
  String get ehrGalleryPermissionError =>
      'ไม่สามารถเปิดแกลเลอรี — ตรวจสอบสิทธิ์การเข้าถึงรูปภาพ';

  @override
  String get ehrFileTooLargeError => 'ไฟล์ใหญ่เกินไป — สูงสุด 5 MB';

  @override
  String get ehrPickDocumentError => 'ไม่สามารถเลือกเอกสาร';

  @override
  String get ehrTitleRequiredError => 'กรุณาเพิ่มชื่อ';

  @override
  String ehrAttachmentRequiredError(String category) {
    return 'กรุณาแนบเอกสารหรือรูปภาพสำหรับ $category';
  }

  @override
  String get ehrNewRecordTitle => 'บันทึกสุขภาพใหม่';

  @override
  String get ehrEditRecordTitle => 'แก้ไขบันทึก';

  @override
  String get ehrTitleFieldLabel => 'ชื่อ';

  @override
  String get ehrTitleFieldHint => 'เช่น ตรวจสุขภาพกุมารแพทย์';

  @override
  String get ehrCategoryFieldLabel => 'หมวดหมู่';

  @override
  String get ehrDateFieldLabel => 'วันที่';

  @override
  String get ehrDetailsFieldLabel => 'รายละเอียด';

  @override
  String get ehrDetailsFieldHint => 'หมายเหตุ, ปริมาณยา, ชื่อแพทย์, ฯลฯ';

  @override
  String get ehrAttachmentRequiredLabel => 'ไฟล์แนบ (จำเป็น)';

  @override
  String get ehrAttachmentOptionalLabel => 'ไฟล์แนบ (ไม่บังคับ)';

  @override
  String get ehrAttachedFileFallback => 'ไฟล์ที่แนบ';

  @override
  String get ehrPhotoButton => 'รูปภาพ';

  @override
  String get ehrDocumentButton => 'เอกสาร';

  @override
  String get cryAnalyzerAppBarSubtitle =>
      'บันทึกเสียงร้องและรับข้อมูลเชิงลึกจาก AI ในไม่กี่วินาที';

  @override
  String get cryAnalyzerConsentTitle => 'การวิเคราะห์เสียงร้องด้วย AI';

  @override
  String get cryAnalyzerConsentBody =>
      'เราจะบันทึกคลิปเสียงสั้นๆ และส่งไปยังเซิร์ฟเวอร์ที่ปลอดภัยเพื่อวิเคราะห์โดย OpenAI\n\n• เสียงจะถูกประมวลผลในหน่วยความจำและไม่ถูกบันทึกไว้\n• เฉพาะผลลัพธ์ (เช่น \"หิว\") เท่านั้นที่จะถูกเก็บไว้ในประวัติ\n• คุณสามารถลบประวัติได้ตลอดเวลา';

  @override
  String get cryAnalyzerConsentCancelButton => 'ยกเลิก';

  @override
  String get cryAnalyzerConsentContinueButton => 'ดำเนินการต่อ';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => 'บันทึกการกินแล้ว ✓';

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
      'ให้นมลูก ไม่ว่าจะนมแม่หรือนมขวด ตามที่ลูกกินเป็นประจำ';

  @override
  String get cryStepsHungry2 => 'สังเกตสัญญาณหิว เช่น หันหาเต้านมหรือดูดมือ';

  @override
  String get cryStepsHungry3 => 'ให้ลูกเรอระหว่างและหลังกินนม';

  @override
  String get cryStepsSleepy1 => 'หรี่ไฟและทำให้ห้องเงียบสงบ';

  @override
  String get cryStepsSleepy2 => 'อุ้มลูกไว้ใกล้ตัวแล้วโยกเบา ๆ';

  @override
  String get cryStepsSleepy3 => 'วางลูกนอนหงายตอนที่ง่วงแต่ยังไม่หลับ';

  @override
  String get cryStepsPain1 => 'ตรวจผ้าอ้อม ถ้าเปียกหรือเลอะให้เปลี่ยน';

  @override
  String get cryStepsPain2 => 'อุ้มลูกตัวตรงให้เรอ หรือลูบท้องเบา ๆ';

  @override
  String get cryStepsPain3 => 'ดูว่าลูกไม่ร้อนหรือหนาวเกินไป และเสื้อผ้าไม่คับ';

  @override
  String get cryStepsAttention1 => 'อุ้มลูกขึ้นมากอดไว้ใกล้ตัว';

  @override
  String get cryStepsAttention2 =>
      'พูดหรือร้องเพลงเบา ๆ และสบตาลูกอย่างอ่อนโยน';

  @override
  String get cryStepsAttention3 =>
      'ถ้าที่นั่นวุ่นวายหรือเสียงดัง ให้ย้ายไปห้องที่เงียบกว่า';

  @override
  String get cryStepsUncertain1 => 'อุ้มลูกไว้ใกล้ตัวและปลอบเบา ๆ';

  @override
  String get cryStepsUncertain2 =>
      'ตรวจเรื่องพื้นฐาน: ผ้าอ้อม มื้อนมล่าสุด และอุณหภูมิร่างกาย';

  @override
  String get cryStepsUncertain3 =>
      'ถ้าเสียงร้องฟังดูผิดปกติสำหรับลูก ให้โทรหากุมารแพทย์';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      'ปิดการเข้าถึงไมโครโฟนอยู่ กรุณาเปิดในการตั้งค่าเพื่อบันทึกเสียง';

  @override
  String get cryAnalyzerMicPermissionRequiredError =>
      'จำเป็นต้องได้รับอนุญาตให้ใช้ไมโครโฟน';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      'ไม่สามารถเริ่มบันทึกเสียงได้ กรุณาลองใหม่อีกครั้ง';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      'สั้นเกินไป กรุณาบันทึกเสียงร้องอย่างน้อยสองสามวินาที';

  @override
  String get cryAnalyzerNoCryHeardError =>
      'ไม่ได้ยินเสียงร้อง — ขยับเข้าใกล้ลูกน้อยแล้วลองใหม่อีกครั้ง';

  @override
  String get cryAnalyzerAnalysisFailedError =>
      'เกิดข้อผิดพลาดในการวิเคราะห์เสียงร้อง กรุณาลองใหม่อีกครั้ง';

  @override
  String get cryAnalyzerGenericError => 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง';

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
  String get cryAnalyzerAnalyzingEllipsis => 'กำลังวิเคราะห์...';

  @override
  String get cryAnalyzerTapToRecord => 'แตะเพื่อบันทึก';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed วินาที / $max วินาที';
  }

  @override
  String get cryAnalyzerHelpTagline =>
      'เราพร้อมช่วยให้คุณเข้าใจลูกน้อยได้ดียิ่งขึ้น';

  @override
  String get cryAnalyzerFeaturePrivateTitle => 'เป็นส่วนตัว';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle =>
      'ข้อมูลของคุณปลอดภัยและเป็นความลับ';

  @override
  String get cryAnalyzerFeatureTrustedTitle => 'เชื่อถือได้';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle =>
      'พ่อแม่หลายท่านเลือกใช้และชื่นชอบ';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return 'เหลือการวิเคราะห์อีก $count ครั้งวันนี้';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => 'การวิเคราะห์ล่าสุด';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· มั่นใจ $percent%';
  }

  @override
  String get cryAnalyzerResultHmm => 'อืม...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return 'การคาดเดาที่ดีที่สุด $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return 'ลูกน้อยดูเหมือนจะ $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      'เสียงร้องไม่ชัดเจนพอที่จะสรุปได้ — ให้ใช้สิ่งนี้เป็นจุดเริ่มต้นและเชื่อสัญชาตญาณของคุณ';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return 'อาจเป็นไปได้ว่า: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      'หากเสียงร้องนี้ยังคงอยู่หรือรู้สึกผิดปกติสำหรับลูกน้อยของคุณ ให้เชื่อสัญชาตญาณและติดต่อกุมารแพทย์';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => 'สิ่งที่ควรทำตอนนี้';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => 'บันทึกการกินที่ตามมา';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => 'เริ่มบันทึกการนอน';

  @override
  String get cryAnalyzerFeedbackThanks => 'ขอบคุณสำหรับความคิดเห็น!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => 'ถูกต้องหรือไม่?';

  @override
  String get cryAnalyzerListenAgainButton => 'ฟังอีกครั้ง';

  @override
  String get cryAnalyzerDoneButton => 'เสร็จสิ้น';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return 'นี่เป็นเพียงคำแนะนำ ไม่ใช่การวินิจฉัยทางการแพทย์ · เหลืออีก $count ครั้งวันนี้';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer =>
      'นี่เป็นเพียงคำแนะนำ ไม่ใช่การวินิจฉัยทางการแพทย์';

  @override
  String get cryAnalyzerTryAgainButton => 'ลองใหม่อีกครั้ง';

  @override
  String get cryAnalyzerOpenSettingsButton => 'เปิดการตั้งค่า';

  @override
  String get cryAnalyzerTimeAgoJustNow => 'เมื่อสักครู่';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes นาทีที่แล้ว';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours ชั่วโมงที่แล้ว';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days วันที่แล้ว';
  }

  @override
  String get cryAnalyzerLastFedLabel => 'กินนมล่าสุด:';

  @override
  String get memoriesScreenTitle => 'ความทรงจำ';

  @override
  String get memoriesScreenSubtitle => 'เก็บทุกช่วงเวลาเล็กๆ ⭐';

  @override
  String get memoriesAddMemoryButton => 'เพิ่มความทรงจำ';

  @override
  String get memoriesDeleteConfirmTitle => 'ลบความทรงจำ?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return 'ลบ \"$title\"? การกระทำนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get memoriesCancelButton => 'ยกเลิก';

  @override
  String get memoriesDeleteButton => 'ลบ';

  @override
  String get memoriesDeletedToast => 'ลบความทรงจำแล้ว';

  @override
  String get memoriesDeleteFailedToast => 'ลบความทรงจำล้มเหลว';

  @override
  String get memoriesSavedToast => 'บันทึกความทรงจำเรียบร้อยแล้ว!';

  @override
  String get memoriesSaveFailedToast =>
      'ไม่สามารถบันทึกได้ — ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get memoriesRetryButton => 'ลองใหม่';

  @override
  String get memoriesNoMemoriesYet =>
      'ยังไม่มีความทรงจำ แตะด้านล่างเพื่อเริ่ม!';

  @override
  String get memoriesGalleryPermissionError =>
      'ไม่สามารถเปิดแกลเลอรี — ตรวจสอบสิทธิ์การเข้าถึงรูปภาพ';

  @override
  String get memoriesTakePhoto => 'ถ่ายรูป';

  @override
  String get memoriesChooseFromGallery => 'เลือกจากแกลเลอรี';

  @override
  String get memoriesCameraError =>
      'เปิดกล้องไม่ได้ คุณเลือกรูปจากแกลเลอรีแทนได้';

  @override
  String get memoriesTitleRequiredError => 'กรุณาเพิ่มชื่อสำหรับความทรงจำนี้';

  @override
  String get memoriesAddNewMemoryTitle => 'เพิ่มความทรงจำใหม่';

  @override
  String get memoriesTapToAddPhoto => 'แตะเพื่อเพิ่มรูปภาพ';

  @override
  String get memoriesPhotoPrivacyNotice =>
      'รูปภาพจะถูกจัดเก็บอย่างปลอดภัยในบัญชีของคุณและคุณเห็นได้เพียงคนเดียว หลีกเลี่ยงรูปภาพที่มีข้อมูลละเอียดอ่อน';

  @override
  String get memoriesTitleFieldLabel => 'ชื่อ *';

  @override
  String get memoriesTitleFieldHint => 'เช่น ยิ้มครั้งแรก, ก้าวแรก...';

  @override
  String get memoriesNoteFieldLabel => 'หมายเหตุ (ไม่บังคับ)';

  @override
  String get memoriesNoteFieldHint => 'บรรยายช่วงเวลาพิเศษนี้...';

  @override
  String get memoriesSaveMemoryButton => 'บันทึกความทรงจำ';

  @override
  String get memoriesEmptyTitle => 'เพิ่มความทรงจำแรกของคุณ';

  @override
  String get memoriesEmptyBody =>
      'แตะปุ่ม + ด้านบนเพื่อเพิ่ม\nรูปภาพหรือวิดีโอ';

  @override
  String get memoriesFeaturePrivateTitle => 'ส่วนตัวและปลอดภัย';

  @override
  String get memoriesFeaturePrivateSubtitle =>
      'คุณเท่านั้นที่เห็นความทรงจำของคุณ';

  @override
  String get memoriesFeatureBackupTitle => 'สำรองข้อมูลอัตโนมัติ';

  @override
  String get memoriesFeatureBackupSubtitle => 'ความทรงจำของคุณปลอดภัยกับเรา';

  @override
  String get memoriesFeatureTimelineTitle => 'ไทม์ไลน์ช่วงเวลา';

  @override
  String get memoriesFeatureTimelineSubtitle =>
      'ดูการเติบโตของลูกน้อยวันต่อวัน';

  @override
  String get memoriesSafeFooterTitle => 'ความทรงจำของคุณปลอดภัย';

  @override
  String get memoriesSafeFooterBody =>
      'เราเก็บรักษาความทรงจำของคุณไว้เป็นส่วนตัวและปลอดภัย';

  @override
  String get userProfileUpdatedSuccess => 'อัปเดตโปรไฟล์เรียบร้อยแล้ว!';

  @override
  String get userProfileEditTitle => 'แก้ไขโปรไฟล์';

  @override
  String get userProfileTapToChangePhoto => 'แตะเพื่อเปลี่ยนรูปภาพ';

  @override
  String get userProfileDisplayNameLabel => 'ชื่อที่แสดง';

  @override
  String get userProfileYourNameHint => 'ชื่อของคุณ';

  @override
  String get userProfileEmailLabel => 'อีเมล';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get userProfileEmptyNameError => 'ชื่อที่แสดงไม่สามารถเว้นว่างได้';

  @override
  String get userProfileSaveFailedError =>
      'อัปเดตโปรไฟล์ล้มเหลว กรุณาลองใหม่อีกครั้ง';

  @override
  String get profileSetUpBabyDetailsFirst => 'ตั้งค่าข้อมูลลูกน้อยก่อน';

  @override
  String get profilePhotoUpdated => 'อัปเดตรูปภาพแล้ว';

  @override
  String get profilePhotoUpdateFailed => 'ไม่สามารถอัปเดตรูปภาพได้';

  @override
  String get profileMetricWeight => 'น้ำหนัก';

  @override
  String get profileMetricHeight => 'ส่วนสูง';

  @override
  String get profileMetricHeadCircumference => 'รอบศีรษะ';

  @override
  String get profileWeightHint => 'เช่น 5.2';

  @override
  String get profileHeightHint => 'เช่น 62.0';

  @override
  String get profileHeadHint => 'เช่น 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return 'อัปเดต $metric';
  }

  @override
  String get profileSignOutTitle => 'ออกจากระบบ';

  @override
  String get profileSignOutConfirmBody => 'คุณแน่ใจหรือไม่?';

  @override
  String get profileSignOutButton => 'ออกจากระบบ';

  @override
  String get profileWeightLabel => 'น้ำหนัก';

  @override
  String get profileHeightLabel => 'ส่วนสูง';

  @override
  String get profileHeadCircLabel => 'รอบศีรษะ';

  @override
  String get profileEditBabyDetails => 'แก้ไขข้อมูลลูกน้อย';

  @override
  String get profileEditBabyDetailsSubtitle => 'ชื่อ, วันเกิด, ขนาดร่างกาย';

  @override
  String get profileNotifications => 'การแจ้งเตือน';

  @override
  String get profileNotificationsSubtitle => 'การแจ้งเตือนและเสียง';

  @override
  String get profileLanguage => 'ภาษา';

  @override
  String get profileLanguageSubtitle => 'ภาษาไทย';

  @override
  String get profileSettings => 'การตั้งค่า';

  @override
  String get profileSettingsSubtitle => 'การตั้งค่าทั่วไป';

  @override
  String get addReminderScreenTitle => 'เพิ่มการแจ้งเตือน';

  @override
  String get addReminderScreenSubtitle => 'คุณต้องการเพิ่มอะไร?';

  @override
  String get addReminderCategoryMedicineTitle => 'ยา';

  @override
  String get addReminderCategoryMedicineSubtitle => 'ตั้งเตือนการกินยา';

  @override
  String get addReminderCategoryFeedTitle => 'การกิน';

  @override
  String get addReminderCategoryFeedSubtitle => 'ตั้งเตือนมื้ออาหาร';

  @override
  String get addReminderCategorySleepTitle => 'การนอน';

  @override
  String get addReminderCategorySleepSubtitle => 'ตั้งเตือนเวลานอน';

  @override
  String get addReminderCategoryDoctorTitle => 'นัดพบแพทย์';

  @override
  String get addReminderCategoryDoctorSubtitle => 'ตั้งเตือนนัดพบแพทย์';

  @override
  String get addReminderCategoryCustomTitle => 'กำหนดเอง';

  @override
  String get addReminderCategoryCustomSubtitle => 'สร้างการแจ้งเตือนเอง';

  @override
  String get addReminderCategoryCustomDialogTitle => 'การแจ้งเตือนแบบกำหนดเอง';

  @override
  String get addReminderDialogTitle => 'เพิ่มการแจ้งเตือน';

  @override
  String get addReminderScheduleTitleLabel => 'ชื่อการแจ้งเตือน';

  @override
  String get addReminderTitleRequiredError => 'กรุณาระบุชื่อ';

  @override
  String get addReminderDateLabel => 'วันที่';

  @override
  String get addReminderTimeLabel => 'เวลา';

  @override
  String get addReminderCustomNoteLabel => 'หมายเหตุ (ไม่บังคับ)';

  @override
  String get addReminderCustomNoteHint => 'ให้ยาหลังอาหาร';

  @override
  String get addReminderRepeatLabel => 'ทำซ้ำ';

  @override
  String get addReminderRepeatScheduleLabel => 'กำหนดการทำซ้ำ';

  @override
  String get addReminderRepeatTypeLabel => 'ประเภทการทำซ้ำ';

  @override
  String get addReminderRepeatNever => 'ไม่ทำซ้ำ';

  @override
  String get addReminderRepeatDaily => 'ทุกวัน';

  @override
  String get addReminderRepeatWeekly => 'ทุกสัปดาห์';

  @override
  String get addReminderRepeatMonthly => 'ทุกเดือน';

  @override
  String get addReminderSaveButton => 'บันทึกการแจ้งเตือน';

  @override
  String get addReminderPastTimeError => 'เวลานี้ผ่านไปแล้ว — เลือกเวลาในอนาคต';

  @override
  String get addReminderSavedMessage => 'บันทึกการแจ้งเตือนแล้ว';

  @override
  String get addReminderSaveFailedError =>
      'ไม่สามารถบันทึกการแจ้งเตือนได้ — ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get settingsScreenTitle => 'การตั้งค่า';

  @override
  String get settingsAppBarSubtitle => 'กำหนดค่ารูปแบบ การตั้งค่า และบัญชี';

  @override
  String get settingsSectionAppearance => 'ลักษณะที่ปรากฏ';

  @override
  String get settingsDarkModeLabel => 'โหมดมืด';

  @override
  String get settingsDarkModeSubtitle => 'ลดอาการตาล้าในสภาพแสงน้อย';

  @override
  String get settingsDarkModeOnToast => 'เปิดโหมดมืด';

  @override
  String get settingsDarkModeOffToast => 'ปิดโหมดมืด';

  @override
  String get settingsSectionLanguageRegion => 'ภาษาและภูมิภาค';

  @override
  String get settingsAppLanguageLabel => 'ภาษาของแอป';

  @override
  String get settingsAppLanguageSubtitle => 'เปลี่ยนภาษาและรูปแบบภูมิภาค';

  @override
  String get settingsSectionPreferences => 'การตั้งค่า';

  @override
  String get settingsNotificationsLabel => 'การแจ้งเตือน';

  @override
  String get settingsNotificationsSubtitle =>
      'รับการแจ้งเตือนพัฒนาการและอัปเดต';

  @override
  String get settingsMetricUnitsLabel => 'หน่วยวัด';

  @override
  String get settingsMetricUnitsSubtitle =>
      'แสดงรายละเอียดการติดตามเป็น (กก. / ซม.)';

  @override
  String get settingsSectionAboutApp => 'เกี่ยวกับแอป';

  @override
  String get settingsAppVersionLabel => 'เวอร์ชันแอป';

  @override
  String get settingsAppVersionSubtitle => 'เวอร์ชันปัจจุบัน';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => 'นโยบายความเป็นส่วนตัว';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'วิธีที่เราจัดการข้อมูลลูกน้อยของคุณ';

  @override
  String get settingsTermsOfUseLabel => 'ข้อกำหนดการใช้งาน';

  @override
  String get settingsTermsOfUseSubtitle => 'ข้อตกลงการใช้งาน';

  @override
  String get settingsSectionDangerZone => 'โซนอันตราย';

  @override
  String get settingsLogoutLabel => 'ออกจากระบบ';

  @override
  String get settingsLogoutSubtitle => 'ออกจากระบบจากอุปกรณ์นี้';

  @override
  String get settingsDeleteAccountLabel => 'ลบบัญชี';

  @override
  String get settingsDeleteAccountSubtitle =>
      'ลบรายละเอียดบัญชีและบันทึกที่เกี่ยวข้องอย่างถาวร';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return 'ไม่สามารถเปิด $url';
  }

  @override
  String get settingsLogoutDialogTitle => 'ออกจากระบบ';

  @override
  String get settingsLogoutDialogBody => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?';

  @override
  String get settingsLogoutButton => 'ออกจากระบบ';

  @override
  String get settingsCancelButton => 'ยกเลิก';

  @override
  String get settingsDeleteAccountDialogTitle => 'ลบบัญชี';

  @override
  String get settingsDeleteAccountDialogBody =>
      'การกระทำนี้จะลบบัญชีและข้อมูลทั้งหมดของคุณอย่างถาวร ไม่สามารถย้อนกลับได้';

  @override
  String get settingsDeleteButton => 'ลบ';

  @override
  String get settingsDeleteAccountFailedError =>
      'ไม่สามารถลบบัญชีได้ ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get settingsConfirmPasswordDialogTitle => 'ยืนยันรหัสผ่านของคุณ';

  @override
  String get settingsWrongPasswordError =>
      'รหัสผ่านไม่ถูกต้อง กรุณาลองใหม่อีกครั้ง';

  @override
  String get settingsConfirmPasswordBody =>
      'กรอกรหัสผ่านบัญชีของคุณเพื่อลบบัญชีอย่างถาวร';

  @override
  String get settingsPasswordFieldHint => 'รหัสผ่าน';

  @override
  String get settingsOptionsLabel => 'ตัวเลือก';

  @override
  String get logsScreenTitle => 'ประวัติ';

  @override
  String get logsScreenSubtitle => 'บันทึกกิจกรรมประจำวันของลูกน้อย';

  @override
  String get logsCalendarTab => 'ปฏิทิน';

  @override
  String get logsWeeklyTab => 'รายสัปดาห์';

  @override
  String get logsSummaryFeeding => 'การกิน';

  @override
  String get logsSummaryMore => 'เพิ่มเติม';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/วัน';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hoursชม. $minutesนาที/วัน';
  }

  @override
  String get logsDailyLogsHeading => 'บันทึกประจำวัน';

  @override
  String get logsSevenDaysLabel => '7 วัน';

  @override
  String get logsTodayBadge => 'วันนี้';

  @override
  String get logsAmLabel => 'ก่อนเที่ยง';

  @override
  String get logsPmLabel => 'หลังเที่ยง';

  @override
  String get logsKindDiaperChange => 'เปลี่ยนผ้าอ้อม';

  @override
  String get logsKindFeedingBottle => 'กินนม (ขวด)';

  @override
  String get logsKindSolidFood => 'อาหารเสริม';

  @override
  String get logsKindBreastfeedingLeft => 'นมแม่ (ซ้าย)';

  @override
  String get logsKindBreastfeedingRight => 'นมแม่ (ขวา)';

  @override
  String get logsEditFailedError => 'อัปเดตรายการไม่สำเร็จ กรุณาลองใหม่';

  @override
  String get logsEditSavedMessage => 'อัปเดตเวลาแล้ว';

  @override
  String get logsDeleteConfirmTitle => 'ลบรายการนี้หรือไม่?';

  @override
  String get logsDeleteConfirmBody =>
      'บันทึกนี้จะถูกลบถาวรและไม่สามารถกู้คืนได้';

  @override
  String get logsDeleteConfirmAction => 'ลบ';

  @override
  String get logsDeleteFailedError => 'ลบรายการไม่สำเร็จ กรุณาลองใหม่';

  @override
  String get logsKindGrowth => 'การเจริญเติบโต';

  @override
  String get logsKindGeneric => 'บันทึก';

  @override
  String logsVolumeMl(num ml) {
    return '$ml มล.';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hoursชม. $minutesนาที';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutesนาที';
  }

  @override
  String get logsAddNewLogButton => 'เพิ่มบันทึกใหม่';

  @override
  String get logsEmptyStateForDay => 'ยังไม่มีบันทึกสำหรับวันนี้';

  @override
  String get sleepTrackerTitle => 'บันทึกการนอน';

  @override
  String get sleepTrackerHeaderSubtitle =>
      'บันทึกและติดตามทุกช่วงการนอนของลูกน้อย';

  @override
  String sleepTrackerStartedAt(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String get sleepTrackerSavingEllipsis => 'กำลังบันทึก...';

  @override
  String get sleepTrackerStopTracking => 'หยุดติดตาม';

  @override
  String get sleepTrackerStartLogging => 'เริ่มบันทึกการนอน';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return 'บันทึกการนอน: $minutes นาที';
  }

  @override
  String get sleepTrackerSaveFailed =>
      'ไม่สามารถบันทึกการนอนได้ — ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get sleepTrackerTotalTrackedToday => 'เวลานอนรวมวันนี้';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count บันทึก';
  }

  @override
  String get sleepTrackerTodaysHistory => 'ประวัติการนอนวันนี้';

  @override
  String get sleepTrackerNoEntriesToday => 'ยังไม่มีบันทึกการนอนวันนี้';

  @override
  String get sleepTrackerErrorLoadingData => 'เกิดข้อผิดพลาดในการโหลดข้อมูล';

  @override
  String get sleepAnalysisTitle => 'วิเคราะห์การนอน';

  @override
  String get sleepAnalysisSubtitle => 'ติดตามรูปแบบการนอนของลูกน้อย';

  @override
  String get sleepAnalysisEmptyTitle => 'ยังไม่มีข้อมูลการนอน';

  @override
  String get sleepAnalysisEmptySubtitle => 'บันทึกการนอนเพื่อดูรูปแบบ';

  @override
  String get sleepAnalysisPerDayTitle => 'การนอนต่อวัน';

  @override
  String get sleepAnalysisLast7Days => '7 วันล่าสุด';

  @override
  String get sleepAnalysisDailyBreakdownTitle => 'รายละเอียดรายวัน';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => 'ติดตามรูปแบบการนอนของคุณ';

  @override
  String get sleepAnalysisAvgPerDayLabel => 'เฉลี่ย/วัน';

  @override
  String get sleepAnalysisTotalNapsLabel => 'งีบรวม';

  @override
  String get sleepAnalysisLongestLabel => 'นานที่สุด';

  @override
  String get sleepAnalysisTodayLabel => 'วันนี้';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count งีบ',
      one: '1 งีบ',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => 'ไม่มีการซิงค์การแจ้งเตือน';

  @override
  String get remindersSyncErrorBody =>
      'คุณยังสามารถเพิ่มการแจ้งเตือนได้ — แตะ + เพื่อสร้าง';

  @override
  String get remindersRetryButton => 'ลองใหม่';

  @override
  String get remindersAddReminderButton => 'เพิ่มการแจ้งเตือน';

  @override
  String get remindersNextReminderLabel => 'การแจ้งเตือนถัดไป';

  @override
  String get remindersCouldNotMarkDone => 'ไม่สามารถทำเครื่องหมายว่าเสร็จสิ้น';

  @override
  String get remindersDoneButton => 'เสร็จสิ้น';

  @override
  String get remindersTodaySectionTitle => 'วันนี้';

  @override
  String get remindersEmptyStateTitle => 'ยังไม่มีการแจ้งเตือน';

  @override
  String get remindersEmptyStateBody => 'เพิ่มการกิน การนอน ยา และนัดพบแพทย์';

  @override
  String get remindersAddFirstReminderButton => 'เพิ่มการแจ้งเตือนแรกของคุณ';

  @override
  String get remindersCouldNotUpdate => 'ไม่สามารถอัปเดตการแจ้งเตือน';

  @override
  String get remindersUpcomingScheduleHeading => 'ตารางที่กำลังจะมาถึง';

  @override
  String get remindersCompletedTasksHeading => 'งานที่เสร็จสิ้น';

  @override
  String get remindersDeleteDialogTitle => 'ลบการแจ้งเตือน?';

  @override
  String get remindersDeleteButton => 'ลบ';

  @override
  String reminderTimeTodayAt(String time) {
    return 'วันนี้ • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return 'พรุ่งนี้ • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => 'ตารางอาหาร';

  @override
  String get dietChartAppBarSubtitle => 'มื้ออาหารเพื่อสุขภาพสำหรับทุกช่วงวัย';

  @override
  String get dietChartStage0To4Label => '0–4 เดือน';

  @override
  String get dietChartStage0To4Title => 'นมเท่านั้น';

  @override
  String get dietChartStage0To4Feed1 => 'นมแม่ตามความต้องการ';

  @override
  String get dietChartStage0To4Feed2 => 'นมผงตามความต้องการ';

  @override
  String get dietChartStage0To4Feed3 => 'กิน 8 ถึง 12 ครั้งใน 24 ชั่วโมง';

  @override
  String get dietChartStage0To4Tip =>
      'ทารกแรกเกิดมีกระเพาะเล็ก การกินบ่อยช่วยให้เติบโตและอิ่มท้อง';

  @override
  String get dietChartStage4To6Label => '4–6 เดือน';

  @override
  String get dietChartStage4To6Title => 'สังเกตความพร้อมสำหรับอาหารเสริม';

  @override
  String get dietChartStage4To6Feed1 => 'นมแม่หรือนมผงยังคงเป็นอาหารหลัก';

  @override
  String get dietChartStage4To6Feed2 => 'คุณอาจเริ่มแนะนำอาหารชนิดเดียว';

  @override
  String get dietChartStage4To6Feed3 => 'ให้ปริมาณน้อยๆ 1 ถึง 2 ครั้งต่อวัน';

  @override
  String get dietChartStage4To6AvoidCereals => 'ซีเรียลก่อนถึงวัยที่พร้อม';

  @override
  String get dietChartStage4To6AvoidCowMilk => 'นมวัว';

  @override
  String get dietChartStage4To6Tip =>
      'สังเกตสัญญาณ: คอแข็ง, นั่งได้โดยมีคนช่วย, สนใจอาหาร';

  @override
  String get dietChartStage6To8Label => '6–8 เดือน';

  @override
  String get dietChartStage6To8Title => 'เริ่มอาหารมื้อแรก';

  @override
  String get dietChartStage6To8Feed1 => 'ผลไม้และผักบด';

  @override
  String get dietChartStage6To8Feed2 =>
      'อาหารที่มีธาตุเหล็ก เช่น ถั่วหรือซีเรียล';

  @override
  String get dietChartStage6To8Feed3 => 'ให้นมแม่หรือนมผงต่อไป';

  @override
  String get dietChartStage6To8Tip =>
      'เริ่มอาหารทีละอย่างและรอ 3 วันก่อนเริ่มอย่างถัดไป';

  @override
  String get dietChartStage8To12Label => '8–12 เดือน';

  @override
  String get dietChartStage8To12Title => 'อาหารที่หยิบกินได้';

  @override
  String get dietChartStage8To12Feed1 => 'อาหารที่นิ่มและหยิบกินได้';

  @override
  String get dietChartStage8To12Feed2 => 'ไข่, โยเกิร์ต, ชีส';

  @override
  String get dietChartStage8To12Feed3 => 'อาหารครอบครัวที่ไม่มีรสจัด';

  @override
  String get dietChartStage8To12Tip =>
      'ส่งเสริมให้ลูกกินเองเพื่อพัฒนาทักษะกล้ามเนื้อ';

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
  String get dietChartAvoidWater => 'น้ำ';

  @override
  String get dietChartAvoidJuice => 'น้ำผลไม้';

  @override
  String get dietChartAvoidSolids => 'อาหารแข็ง';

  @override
  String get dietChartAvoidHoney => 'น้ำผึ้ง';

  @override
  String get dietChartAvoidSalt => 'เกลือ';

  @override
  String get dietChartAvoidSugar => 'น้ำตาล';

  @override
  String get dietChartAvoidWholeNuts => 'ถั่วทั้งเมล็ด';

  @override
  String get dietChartAvoidPopcorn => 'ป๊อปคอร์น';

  @override
  String get dietChartAvoidWholeGrapes => 'องุ่นทั้งลูก';

  @override
  String get dietChartAvoidHardFoods => 'อาหารแข็ง';

  @override
  String get dietChartMealPlannerTitle => 'วางแผนมื้ออาหาร';

  @override
  String get dietChartMealPlannerSubtitle => 'วางแผนมื้ออาหารและการกิน';

  @override
  String get dietChartToggleDaily => 'รายวัน';

  @override
  String get dietChartToggleWeekly => 'รายสัปดาห์';

  @override
  String get dietChartColumnTime => 'เวลา';

  @override
  String get dietChartColumnMeal => 'มื้ออาหาร';

  @override
  String get dietChartColumnFood => 'อาหาร';

  @override
  String get dietChartColumnQuantity => 'ปริมาณ';

  @override
  String get dietChartColumnAction => 'การกระทำ';

  @override
  String get dietChartAddMealButton => 'เพิ่มมื้ออาหาร';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => 'มื้อเช้า';

  @override
  String get dietChartMealSnack => 'ของว่าง';

  @override
  String get dietChartMealLunch => 'มื้อเที่ยง';

  @override
  String get dietChartMealDinner => 'มื้อเย็น';

  @override
  String get dietChartFoodBananaPuree => 'กล้วยบด';

  @override
  String get dietChartFoodApplePuree => 'แอปเปิลบด';

  @override
  String get dietChartFoodRiceCereal => 'ซีเรียลข้าว';

  @override
  String get dietChartFoodPearPuree => 'ลูกแพร์บด';

  @override
  String get dietChartFoodMashedVegetables => 'ผักบด';

  @override
  String get dietChartQty2Tbsp => '2 ช้อนโต๊ะ';

  @override
  String get dietChartQty3Tbsp => '3 ช้อนโต๊ะ';

  @override
  String get dietChartAddMealTitle => 'เพิ่มมื้ออาหาร';

  @override
  String get dietChartEditMealTitle => 'แก้ไขมื้ออาหาร';

  @override
  String get dietChartTimeFieldLabel => 'เวลา (เช่น 09:00 น.)';

  @override
  String get dietChartMealFieldLabel => 'มื้ออาหาร (เช่น ของว่าง)';

  @override
  String get dietChartFoodFieldLabel => 'อาหาร';

  @override
  String get dietChartQuantityFieldLabel => 'ปริมาณ';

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
      'แถบสีแสดงช่วงเปอร์เซ็นไทล์ที่ 15 ถึง 85 ตามมาตรฐานการเจริญเติบโตของเด็กขององค์การอนามัยโลก (2006) — ทารกส่วนใหญ่อยู่ในช่วงนี้ นี่เป็นเครื่องมือติดตาม ไม่ใช่การวินิจฉัย — กุมารแพทย์คือผู้ให้คำแนะนำที่ดีที่สุดเรื่องการเจริญเติบโตของลูกคุณ';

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
  String get dietChartDefaultMealName => 'มื้ออาหาร';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return 'ลบ $meal — $food แล้ว';
  }

  @override
  String get dietChartUndoButton => 'ย้อนกลับ';

  @override
  String get dietChartNowBadge => 'ตอนนี้';

  @override
  String get dietChartWhatToFeedLabel => 'สิ่งที่ควรให้กิน';

  @override
  String get dietChartAvoidLabel => 'สิ่งที่ควรหลีกเลี่ยง';

  @override
  String get dietChartUniqueBabyTitle => 'เด็กแต่ละคนไม่เหมือนกัน';

  @override
  String get dietChartUniqueBabyBody => 'สังเกตสัญญาณของลูกและปรึกษากุมารแพทย์';

  @override
  String get soundsAppBarTitle => 'เสียงกล่อม';

  @override
  String get soundsAppBarSubtitle => 'กล่อมลูกน้อยให้สงบอย่างอ่อนโยน';

  @override
  String get soundsTabAllSounds => 'เสียงทั้งหมด';

  @override
  String get soundsTabFavorites => 'รายการโปรด';

  @override
  String get soundsNoFavoritesYet => 'ยังไม่มีรายการโปรด';

  @override
  String soundsCouldNotPlay(String name) {
    return 'ไม่สามารถเล่น $name';
  }

  @override
  String get soundsAmbientAudioLabel => 'เสียงบรรยากาศ';

  @override
  String get soundsSleepTimerLabel => 'ตัวตั้งเวลาปิด';

  @override
  String get soundsSleepChipOff => 'ปิด';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get soundsStopButton => 'หยุด';

  @override
  String get soundNameAbcdSong => 'เพลง ABCD';

  @override
  String get soundNameBaaBaaBlackSheep => 'เพลง Baa Baa Black Sheep';

  @override
  String get soundNameBingo => 'เพลง Bingo';

  @override
  String get soundNameBrahmsLullaby => 'เพลงกล่อม Brahms';

  @override
  String get soundNameCalmingRain => 'เสียงฝนตก';

  @override
  String get soundNameHeadShoulders => 'เพลง Head Shoulders';

  @override
  String get soundNameHeartbeat => 'เสียงหัวใจเต้น';

  @override
  String get soundNameHeyDiddle => 'เพลง Hey Diddle';

  @override
  String get soundNameHickoryDickory => 'เพลง Hickory Dickory';

  @override
  String get soundNameHumming => 'เสียงฮัมเพลง';

  @override
  String get soundNameHushLittleBaby => 'เพลง Hush Little Baby';

  @override
  String get soundNameIAmALittleTeapot => 'เพลง I Am A Little Teapot';

  @override
  String get soundNameIfYoureHappy => 'เพลง If You\'re Happy';

  @override
  String get soundNameIncyWincySpider => 'เพลง Incy Wincy Spider';

  @override
  String get soundNameLowPinkNoise => 'เสียง Pink Noise';

  @override
  String get soundNameLullaby => 'เพลงกล่อม';

  @override
  String get soundNameMaryHadALittleLamb => 'เพลง Mary Had A Little Lamb';

  @override
  String get soundNameOldMacDonald => 'เพลง Old MacDonald';

  @override
  String get soundNameOneTwoBuckleMyShoe => 'เพลง One Two Buckle My Shoe';

  @override
  String get soundNamePatACake => 'เพลง Pat-a-Cake';

  @override
  String get soundNamePeaceRelaxRain => 'เสียงฝนผ่อนคลาย';

  @override
  String get soundNameRockABye => 'เพลง Rock-a-bye Baby';

  @override
  String get soundNameRowRowRowYourBoat => 'เพลง Row Row Row Your Boat';

  @override
  String get soundNameSoftBrownNoise => 'เสียง Brown Noise';

  @override
  String get soundNameSoftLullabySpanish => 'เพลงกล่อม (ภาษาสเปน)';

  @override
  String get soundNameSoothingOceanWaves => 'เสียงคลื่นทะเล';

  @override
  String get soundNameTheForestIsDreaming => 'เสียงป่าในฝัน';

  @override
  String get soundNameTwinkleTwinkle => 'เพลง Twinkle Twinkle';

  @override
  String get soundNameWheelsOnTheBus => 'เพลง Wheels On The Bus';

  @override
  String get soundNameWhiteNoise => 'เสียง White Noise';

  @override
  String get sleepPredictionDiscardedTooShort =>
      'เวลาสั้นเกินไป — ไม่บันทึกการนอน';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return 'บันทึกการนอน · $minutes นาที';
  }

  @override
  String get sleepPredictionPm => 'หลังเที่ยง';

  @override
  String get sleepPredictionAm => 'ก่อนเที่ยง';

  @override
  String sleepPredictionStartedAt(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String get sleepPredictionWindowPassed => 'เลยช่วงเวลาแล้ว — ให้ลูกนอนตอนนี้';

  @override
  String get sleepPredictionSleepingNowLabel => 'กำลังนอน';

  @override
  String get sleepPredictionBedtimeLabel => 'เวลานอน';

  @override
  String get sleepPredictionNextNapLabel => 'งีบถัดไป';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes นาที';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return 'ใน $minutes นาที';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return 'ช่วงเวลาที่ดีที่สุด: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => 'ตารางการนอน';

  @override
  String get sleepPredictionLearningEllipsis => 'กำลังเรียนรู้...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return 'ความมั่นใจ $confidence';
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
      'นี่เป็นคำแนะนำทั่วไป ไม่ใช่คำแนะนำทางการแพทย์ เด็กแต่ละคนแตกต่างกัน — สังเกตสัญญาณของลูกน้อย และปรึกษากุมารแพทย์หากกังวลเรื่องการนอน';

  @override
  String get sleepConfidenceHighBadge => 'ความมั่นใจสูง';

  @override
  String get sleepConfidenceMediumBadge => 'ความมั่นใจปานกลาง';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return 'ช่วงงีบถัดไป: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return 'เวลาเข้านอน: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => 'ใกล้ถึงเวลางีบแล้ว 😴';

  @override
  String get sleepReminderBedtimeTitle => 'ใกล้ถึงเวลาเข้านอนแล้ว 🌙';

  @override
  String sleepReminderBody(String time) {
    return 'ช่วงเวลานอนของลูกน้อยจะเริ่มประมาณ $time — เริ่มผ่อนคลายได้แล้ว';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return 'กำลังนอน $minutes นาที 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window นาที ช่วงเวลาตื่น (ปรับแต่งแล้ว)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window นาที ช่วงเวลาตื่น';
  }

  @override
  String get sleepPredictionLastWakeTitle => 'ตื่นล่าสุด';

  @override
  String get sleepPredictionCompletedLabel => 'เสร็จสิ้น';

  @override
  String get sleepPredictionBedtimeTileTitle => 'เวลานอน';

  @override
  String get sleepPredictionNextNapTileTitle => 'งีบถัดไป';

  @override
  String get sleepPredictionNowLabel => 'ตอนนี้';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return 'ใน $minutes นาที';
  }

  @override
  String get sleepPredictionFollowingNapTitle => 'งีบถัดไป';

  @override
  String get sleepPredictionEstimatedLabel => 'คาดการณ์';

  @override
  String get sleepPredictionAgeNormsTip =>
      'อ้างอิงตามเกณฑ์อายุ — บันทึกการนอน 3–5 วันเพื่อให้ AI ปรับแต่งให้เหมาะกับลูกน้อยของคุณ';

  @override
  String get sleepPredictionWeatherForecastTip =>
      'ให้มองว่าเป็นเหมือนพยากรณ์อากาศ — สังเกตสัญญาณง่วง เช่น ขยี้ตา หาว หรือเหม่อลอย';

  @override
  String get sleepPredictionAwakeTimeTitle => 'เวลาตื่น';

  @override
  String get sleepPredictionAwakeTimerPaused => 'กำลังนอน — หยุดจับเวลาตื่น';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed นาที จาก $window นาที';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      'ลูกน้อยกำลังนอน — แตะหยุดด้านล่างเมื่อลูกตื่น';

  @override
  String get sleepPredictionStatusNoLogYet =>
      'บันทึกการนอนเพื่อเริ่มติดตามเวลาตื่น';

  @override
  String get sleepPredictionStatusOvertired =>
      'เลยช่วงเวลาแล้ว — ลูกอาจเหนื่อยเกินไป';

  @override
  String get sleepPredictionStatusSleepySoon => 'ลูกอาจจะง่วงเร็วๆ นี้';

  @override
  String get sleepPredictionStatusComfortablyAwake => 'ลูกควรจะตื่นอย่างสบาย';

  @override
  String get sleepPredictionTodaysTimelineTitle => 'ไทม์ไลน์วันนี้';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      'ยังไม่มีบันทึกการนอนวันนี้ — เริ่มงีบเพื่อสร้างไทม์ไลน์';

  @override
  String sleepPredictionNapNumber(int number) {
    return 'งีบที่ $number';
  }

  @override
  String get sleepPredictionAwakeLabel => 'ตื่น';

  @override
  String get sleepPredictionNextNapPredictedLabel => 'งีบถัดไป (คาดการณ์)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      'สังเกตอาการหาว ขยี้ตา และงอแง — สัญญาณที่แท้จริงคือตัวลูก ไม่ใช่นาฬิกา';

  @override
  String get sleepPredictionLogMoreNapsTip =>
      'บันทึกการนอนเพิ่มเพื่อความแม่นยำ';

  @override
  String get sleepPredictionLogASleepButton => 'บันทึกการนอน';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return 'นอน $minutes นาที — แตะเพื่อหยุดและบันทึก';
  }

  @override
  String get sleepPredictionStartSleepNow => 'เริ่มนอนตอนนี้';

  @override
  String get sleepPredictionSomethingWentWrong => 'เกิดข้อผิดพลาด';

  @override
  String get bfScreenTitle => 'การให้นมแม่';

  @override
  String get bfSessionInProgress => 'กำลังให้นม...';

  @override
  String get bfTrackNursingSessions => 'ติดตามรอบการให้นม';

  @override
  String get bfLogAndStopButton => 'บันทึกและหยุด';

  @override
  String get bfStartSessionButton => 'เริ่มให้นม';

  @override
  String get bfSelectSideLabel => 'เลือกข้าง';

  @override
  String get bfSideLeft => 'ซ้าย';

  @override
  String get bfSideRight => 'ขวา';

  @override
  String get bfSideBoth => 'ทั้งสองข้าง';

  @override
  String get bfAddNotesHint => 'เพิ่มหมายเหตุ...';

  @override
  String get bfTodaysSessionsHeading => 'รอบการให้นมวันนี้';

  @override
  String bfSideLabel(String side) {
    return 'ข้าง $side';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get bfErrorLoading => 'เกิดข้อผิดพลาดในการโหลด';

  @override
  String get bfSaveError =>
      'ไม่สามารถบันทึกได้ — ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get mythBustersTitle => 'ไขความเชื่อผิดๆ';

  @override
  String get mythBustersSubtitle => 'แตะที่ความเชื่อเพื่อเปิดเผยความจริง';

  @override
  String get mythBustersMythBadge => 'ความเชื่อ';

  @override
  String get mythBustersFactBadge => 'ความจริง';

  @override
  String get mythCategoryFeeding => 'การกิน';

  @override
  String get mythCategoryCrying => 'การร้องไห้';

  @override
  String get mythCategorySleep => 'การนอน';

  @override
  String get mythCategoryHealth => 'สุขภาพ';

  @override
  String get mythCategoryDevelopment => 'พัฒนาการ';

  @override
  String get mythBuster1Myth =>
      'ควรให้น้ำผึ้งแก่ทารกเพื่อแก้โคลิคหรือเพื่อรสชาติ';

  @override
  String get mythBuster1Fact =>
      'ห้ามให้น้ำผึ้งแก่ทารกอายุต่ำกว่า 12 เดือนเด็ดขาด เพราะอาจมีสปอร์ของเชื้อโบทูลินัมที่ทำให้เกิดโรคโบทูลิซึมในทารก ซึ่งเป็นอันตรายถึงชีวิต';

  @override
  String get mythBuster2Myth =>
      'การให้น้ำช่วยให้ทารกชุ่มชื้น โดยเฉพาะในอากาศร้อน';

  @override
  String get mythBuster2Fact =>
      'ทารกอายุต่ำกว่า 6 เดือนได้รับน้ำเพียงพอจากนมแม่หรือนมผงแล้ว การให้น้ำเพิ่มอาจทำให้โซเดียมในเลือดต่ำและลดปริมาณการกินนม';

  @override
  String get mythBuster3Myth => 'ทารกที่กินนมผงนอนนานและดีกว่าทารกที่กินนมแม่';

  @override
  String get mythBuster3Fact =>
      'ทารกที่กินนมแม่ตื่นบ่อยกว่าเพราะนมแม่ย่อยง่าย ซึ่งเป็นเรื่องปกติและช่วยปกป้องทารก';

  @override
  String get mythBuster4Myth =>
      'การปล่อยให้ลูกร้องไห้ตั้งแต่แรกเกิดช่วยสอนให้ลูกเป็นอิสระ';

  @override
  String get mythBuster4Fact =>
      'ทารกแรกเกิดไม่สามารถปลอบตัวเองได้ การตอบสนองต่อเสียงร้องช่วยสร้างความผูกพันที่ปลอดภัย';

  @override
  String get mythBuster5Myth => 'ถ้าลูกร้องไห้ แสดงว่าต้องหิวแน่ๆ';

  @override
  String get mythBuster5Fact =>
      'ความหิวเป็นเพียงเหตุผลหนึ่ง ลูกอาจร้องเพราะเหนื่อย ร้อน หนาว หรือต้องการความสบาย';

  @override
  String get mythBuster6Myth => 'ทารกควรนอนยาวตลอดคืนเมื่ออายุ 3 เดือน';

  @override
  String get mythBuster6Fact =>
      'การตื่นกลางคืนเป็นเรื่องปกติสำหรับทารกในปีแรก และช่วยลดความเสี่ยงต่อการเสียชีวิตเฉียบพลัน (SIDS)';

  @override
  String get mythBuster7Myth => 'การอาบน้ำอุ่นก่อนนอนจะช่วยให้ลูกหลับเสมอ';

  @override
  String get mythBuster7Fact =>
      'การอาบน้ำอาจทำให้ทารกบางคนตื่นตัว ให้สังเกตลูกของคุณ หากอาบน้ำแล้วตื่นตัว ให้เปลี่ยนไปอาบตอนเช้า';

  @override
  String get mythBuster8Myth => 'ฟันขึ้นทำให้มีไข้สูงและท้องเสีย';

  @override
  String get mythBuster8Fact =>
      'ฟันขึ้นอาจทำให้มีน้ำลายไหลหรือเหงือกอักเสบเล็กน้อย แต่ไข้สูงและท้องเสียไม่ใช่ผลจากฟันขึ้น ควรพบแพทย์';

  @override
  String get mythBuster9Myth =>
      'การเขียนขอบตาด้วยคาจัล (Kajal) เป็นประเพณีที่ปลอดภัย';

  @override
  String get mythBuster9Fact =>
      'คาจัลมักมีสารตะกั่วซึ่งเป็นอันตรายต่อระบบประสาทและพัฒนาการของทารก';

  @override
  String get mythBuster10Myth => 'รถหัดเดินช่วยให้ลูกเดินได้เร็วขึ้น';

  @override
  String get mythBuster10Fact =>
      'รถหัดเดินทำให้พัฒนาการการเดินล่าช้าและเป็นสาเหตุของการบาดเจ็บจากการตกบันได';

  @override
  String get mythBuster11Myth => 'การให้ลูกเรียนรู้สองภาษาทำให้สับสนและพูดช้า';

  @override
  String get mythBuster11Fact =>
      'การเรียนรู้สองภาษาไม่ทำให้พัฒนาการล่าช้า ทารกสามารถแยกแยะภาษาได้ตามธรรมชาติ';

  @override
  String get mythBuster12Myth =>
      'การนวดน้ำมันช่วยยืดแขนขาและทำให้ลูกแข็งแรงขึ้น';

  @override
  String get mythBuster12Fact =>
      'การนวดเบาๆ ช่วยสร้างความผูกพัน แต่การดัดแขนขาอาจทำให้กระดูกหักหรือข้อต่อบาดเจ็บได้';

  @override
  String get mythBuster13Myth => 'น้ำนมเหลือง (Colostrum) สกปรกและควรทิ้ง';

  @override
  String get mythBuster13Fact =>
      'น้ำนมเหลืองคือ \"ทองคำเหลว\" ที่เต็มไปด้วยภูมิคุ้มกันและสารอาหารที่สำคัญที่สุดสำหรับทารก';

  @override
  String get mythBuster14Myth =>
      'การให้ลูกกินน้ำตาลหรือน้ำผึ้งเป็นประเพณีที่ดี';

  @override
  String get mythBuster14Fact =>
      'ห้ามให้สิ่งอื่นนอกจากนมแม่หรือนมผงในช่วง 6 เดือนแรก เพราะเพิ่มความเสี่ยงต่อการติดเชื้อ';

  @override
  String get mythBuster15Myth => 'การเริ่มอาหารเสริมเร็วช่วยให้ลูกนอนยาวขึ้น';

  @override
  String get mythBuster15Fact =>
      'การเริ่มอาหารเสริมก่อน 6 เดือนไม่ช่วยให้ลูกนอนยาวขึ้น และเพิ่มความเสี่ยงต่ออาการแพ้และปัญหาทางเดินอาหาร';

  @override
  String get mythBuster16Myth => 'การโกนผมทำให้ผมขึ้นหนาและแข็งแรงขึ้น';

  @override
  String get mythBuster16Fact =>
      'ความหนาของผมขึ้นอยู่กับพันธุกรรม การโกนผมไม่มีผลต่อคุณภาพของผมในอนาคต';

  @override
  String get mythBuster17Myth =>
      'ทารกที่มีไข้ควรห่อตัวให้อุ่นเพื่อ \"ขับเหงื่อ\"';

  @override
  String get mythBuster17Fact =>
      'การห่อตัวทารกที่มีไข้จะกักเก็บความร้อนและทำให้ไข้สูงขึ้น ควรใส่เสื้อผ้าโปร่งและระบายอากาศ';

  @override
  String get mythBuster18Myth => 'แป้งฝุ่นช่วยให้ลูกแห้งและป้องกันผื่น';

  @override
  String get mythBuster18Fact =>
      'แป้งฝุ่นอาจเป็นอันตรายต่อปอดหากสูดดม และไม่ช่วยป้องกันผื่นผ้าอ้อม ควรใช้ครีมทาผื่นแทน';

  @override
  String get mythBuster19Myth => 'การอุ้มลูกบ่อยเกินไปจะทำให้ลูกเสียคน';

  @override
  String get mythBuster19Fact =>
      'คุณไม่สามารถทำให้ลูกเสียคนด้วยการอุ้ม การตอบสนองต่อลูกช่วยสร้างความมั่นคงทางอารมณ์';

  @override
  String get mythBuster20Myth => 'การให้ลูกยืนหรือกระโดดบนตักทำให้ขาโก่ง';

  @override
  String get mythBuster20Fact =>
      'ขาโก่งเล็กน้อยเป็นเรื่องปกติในทารกและจะหายไปเองตามวัย การยืนหรือกระโดดช่วยสร้างกล้ามเนื้อขา';

  @override
  String get historyScreenTitle => 'ประวัติ';

  @override
  String get historyScreenSubtitle => 'กิจกรรมทั้งหมดที่คุณบันทึกไว้';

  @override
  String get historyDateToday => 'วันนี้';

  @override
  String get historyDateYesterday => 'เมื่อวาน';

  @override
  String get historyNoEntriesYet => 'ยังไม่มีบันทึก';

  @override
  String get historyStartTrackingPrompt =>
      'เริ่มบันทึกเพื่อดูประวัติกิจกรรมที่นี่';

  @override
  String historyEntryCount(int count) {
    return '$count รายการ';
  }

  @override
  String get historyFailedToLoad => 'โหลดประวัติล้มเหลว';

  @override
  String get historyRetryButton => 'ลองใหม่';

  @override
  String get historyTypeFeed => 'การกิน';

  @override
  String get historyTypeBreastfeed => 'นมแม่';

  @override
  String get historyTypeBreastLeft => 'นมแม่ (ซ้าย)';

  @override
  String get historyTypeBreastRight => 'นมแม่ (ขวา)';

  @override
  String get historyTypeBottle => 'ขวดนม';

  @override
  String get historyTypeSolidFood => 'อาหารเสริม';

  @override
  String get historyTypePump => 'ปั๊มนม';

  @override
  String get historyTypeDiaper => 'ผ้าอ้อม';

  @override
  String get historyTypeSleep => 'การนอน';

  @override
  String get historyTypeWater => 'น้ำ';

  @override
  String get historyTypeTemperature => 'อุณหภูมิ';

  @override
  String get historyTypeGrowth => 'การเติบโต';

  @override
  String get historyTypeActivity => 'กิจกรรม';

  @override
  String historyMlBottle(String ml) {
    return 'ขวดนม $ml มล.';
  }

  @override
  String get historyDefaultSolidFood => 'อาหารเสริม';

  @override
  String get historyLeftSide => 'ข้างซ้าย';

  @override
  String get historyRightSide => 'ข้างขวา';

  @override
  String historyMlPumped(String ml) {
    return 'ปั๊มนม $ml มล.';
  }

  @override
  String get historyPumped => 'ปั๊มนม';

  @override
  String historySideLabel(String side) {
    return 'ข้าง $side';
  }

  @override
  String get historySleepSession => 'ช่วงการนอน';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hoursชม. $minutesนาที';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutesนาที';
  }

  @override
  String historyMlAmount(String ml) {
    return '$ml มล.';
  }

  @override
  String historyTemperatureCelsius(String celsius) {
    return '$celsius°C';
  }

  @override
  String historyTemperatureWithFever(String celsius) {
    return '$celsius°C — มีไข้';
  }

  @override
  String historyWeightAndHeight(String weight, String height) {
    return '$weight กก. · $height ซม.';
  }

  @override
  String historyWeightKg(String weight) {
    return '$weight กก.';
  }

  @override
  String historyHeightCm(String height) {
    return '$height ซม.';
  }

  @override
  String get helpTipsAppBarTitle => 'เคล็ดลับและคำแนะนำ';

  @override
  String get helpTipsAppBarSubtitle => 'คำแนะนำสำหรับ 12 เดือนแรก';

  @override
  String get helpTipsSearchHint => 'ค้นหาเคล็ดลับ...';

  @override
  String get helpTipsCategoryAll => 'ทั้งหมด';

  @override
  String get helpTipsCategoryFeeding => 'การกิน';

  @override
  String get helpTipsCategorySleep => 'การนอน';

  @override
  String get helpTipsCategoryCrying => 'การร้องไห้';

  @override
  String get helpTipsCategoryGrowth => 'การเติบโต';

  @override
  String get helpTipsCategoryCare => 'การดูแล';

  @override
  String get helpTipsMostPopularSectionTitle => 'ยอดนิยม';

  @override
  String get helpTipsSleepEssentialsSectionTitle => 'พื้นฐานการนอน';

  @override
  String get helpTipsViewAllLink => 'ดูทั้งหมด ›';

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
      'เป็นเพียงคำแนะนำทั่วไป — ปฏิบัติตามคำแนะนำของกุมารแพทย์เสมอ';

  @override
  String get helpTipsCard1Title => 'เวลาอาหารและสิ่งที่ควรให้กิน';

  @override
  String get helpTipsCard1Subtitle => 'การกินตามช่วงวัย 0 ถึง 12 เดือน';

  @override
  String get helpTipsCard1Point1 =>
      '0–6 เดือน: นมแม่หรือนมผงเท่านั้น — ไม่จำเป็นต้องให้น้ำหรืออาหารเสริม';

  @override
  String get helpTipsCard1Point2 =>
      'ทารกแรกเกิดกิน 8–12 ครั้งต่อวัน; กินตามความต้องการ ไม่ใช่ตามเวลา';

  @override
  String get helpTipsCard1Point3 =>
      'ประมาณ 6 เดือน: เริ่มอาหารเสริมเมื่อลูกนั่งได้และสนใจอาหาร';

  @override
  String get helpTipsCard1Point4 =>
      'อาหารแรก: อาหารบดที่มีธาตุเหล็ก เช่น ซีเรียล ถั่ว หรือผักบด';

  @override
  String get helpTipsCard1Point5 =>
      '6–9 เดือน: อาหารเสริม 2–3 มื้อเล็กๆ ควบคู่กับนม';

  @override
  String get helpTipsCard1Point6 =>
      '9–12 เดือน: อาหารที่หยิบกินได้; ให้ลูกฝึกกินเอง';

  @override
  String get helpTipsCard1Point7 =>
      'หลีกเลี่ยงน้ำผึ้งก่อนอายุ 1 ปี และไม่เติมเกลือหรือน้ำตาลในอาหาร';

  @override
  String get helpTipsCard2Title => 'อาการแพ้และอาหารที่ก่อให้เกิดอาการแพ้';

  @override
  String get helpTipsCard2Subtitle => 'การแนะนำถั่ว ไข่ และนมอย่างปลอดภัย';

  @override
  String get helpTipsCard2Point1 =>
      'แนะนำอาหารที่ก่อให้เกิดอาการแพ้ (ถั่ว, ไข่, นม, ข้าวสาลี, ปลา) ทีละอย่างตั้งแต่อายุ 6 เดือน';

  @override
  String get helpTipsCard2Point2 =>
      'การแนะนำเร็วช่วยป้องกันอาการแพ้ — การชะลอไม่ช่วยป้องกัน';

  @override
  String get helpTipsCard2Point3 =>
      'ให้ปริมาณน้อยในตอนเช้าเพื่อสังเกตอาการระหว่างวัน';

  @override
  String get helpTipsCard2Point4 =>
      'รอ 2–3 วันก่อนเริ่มอาหารที่ก่อให้เกิดอาการแพ้ชนิดถัดไป';

  @override
  String get helpTipsCard2Point5 =>
      'อาการแพ้เล็กน้อย: ผื่นรอบปาก, ลมพิษ, อาเจียน — ติดต่อแพทย์';

  @override
  String get helpTipsCard2Point6 =>
      'หายใจลำบาก, หน้าบวม, หรือตัวอ่อนปวกเปียก = ฉุกเฉิน, พบแพทย์ทันที';

  @override
  String get helpTipsCard2Point7 =>
      'ให้อาหารที่ลูกไม่แพ้อย่างสม่ำเสมอเพื่อคงความทนทาน';

  @override
  String get helpTipsCard3Title => 'ความช่วยเหลือเรื่องการให้นมแม่';

  @override
  String get helpTipsCard3Subtitle =>
      'การเข้าเต้า, ปริมาณน้ำนม, การปั๊มนม, การหย่านม';

  @override
  String get helpTipsCard3Point1 =>
      'การเข้าเต้าที่ดี: ปากลูกอ้ากว้าง คางชิดเต้า เห็นลานนมด้านบนมากกว่าด้านล่าง';

  @override
  String get helpTipsCard3Point2 =>
      'การให้นมไม่ควรเจ็บ — หากเจ็บแสดงว่าลูกเข้าเต้าไม่ลึก';

  @override
  String get helpTipsCard3Point3 =>
      'ปริมาณน้ำนมขึ้นอยู่กับความต้องการ: ยิ่งลูกดูด (หรือปั๊ม) ยิ่งผลิตน้ำนมมาก';

  @override
  String get helpTipsCard3Point4 =>
      'ช่วงเย็นลูกอาจกินบ่อย (Cluster feeding) เป็นเรื่องปกติ ไม่ใช่เพราะน้ำนมไม่พอ';

  @override
  String get helpTipsCard3Point5 =>
      'ผ้าอ้อมเปียก (6+ ผืนต่อวัน) คือสัญญาณที่ดีว่าลูกได้รับนมเพียงพอ';

  @override
  String get helpTipsCard3Point6 =>
      'การเก็บน้ำนม: อุณหภูมิห้อง ~4 ชม., ตู้เย็น 4 วัน, ช่องแช่แข็ง 6 เดือน';

  @override
  String get helpTipsCard3Point7 =>
      'หย่านมอย่างค่อยเป็นค่อยไป — ลดมื้อนมลงทีละมื้อเพื่อป้องกันเต้านมอักเสบ';

  @override
  String get helpTipsCard4Title => 'การให้นมผง';

  @override
  String get helpTipsCard4Subtitle => 'การเลือก, การผสม, การเก็บรักษา';

  @override
  String get helpTipsCard4Point1 =>
      'นมผงที่มีธาตุเหล็กที่เหมาะกับลูกก็เพียงพอแล้ว — ราคาแพงไม่จำเป็นต้องดีกว่า';

  @override
  String get helpTipsCard4Point2 =>
      'ปฏิบัติตามอัตราส่วนน้ำต่อผงบนกระป๋องอย่างเคร่งครัด; ห้ามเจือจางหรือเข้มข้นเกินไป';

  @override
  String get helpTipsCard4Point3 =>
      'ใช้น้ำสะอาด; สำหรับทารกเล็กควรต้มและพักให้เย็น';

  @override
  String get helpTipsCard4Point4 =>
      'ทิ้งนมที่เหลือในอุณหภูมิห้องเกิน 1 ชั่วโมงหลังจากเริ่มกิน';

  @override
  String get helpTipsCard4Point5 =>
      'นมที่เตรียมแล้วเก็บในตู้เย็นได้ 24 ชั่วโมง — ห้ามอุ่นซ้ำ';

  @override
  String get helpTipsCard4Point6 =>
      'ลองป้อนนมแบบ Paced bottle: อุ้มลูกตัวตรง ขวดแนวนอน ให้ลูกหยุดพัก';

  @override
  String get helpTipsCard4Point7 =>
      'การเปลี่ยนยี่ห้อนมไม่ค่อยช่วยเรื่องงอแง — ปรึกษาแพทย์ก่อนเปลี่ยน';

  @override
  String get helpTipsCard5Title => 'การนอน – ตารางเวลาและความปลอดภัย';

  @override
  String get helpTipsCard5Subtitle =>
      'ชั่วโมงการนอนตามวัย, การงีบ, การตื่นกลางคืน';

  @override
  String get helpTipsCard5Point1 =>
      'ความปลอดภัย: นอนคนเดียว, นอนหงาย, ในเปล — ทุกครั้งที่นอน';

  @override
  String get helpTipsCard5Point2 =>
      'เตียงนอนควรโล่ง: ไม่มีหมอน ผ้าห่ม หรือของเล่นในปีแรก';

  @override
  String get helpTipsCard5Point3 =>
      'ทารกแรกเกิดนอน 14–17 ชม. ในช่วงสั้นๆ; 6 เดือนขึ้นไปนอนยาวขึ้น';

  @override
  String get helpTipsCard5Point4 =>
      'สังเกตช่วงเวลาตื่น ไม่ใช่นาฬิกา — ลูกที่เหนื่อยเกินไปจะหลับยาก';

  @override
  String get helpTipsCard5Point5 =>
      'กิจวัตรก่อนนอนที่สม่ำเสมอ (อาบน้ำ, กินนม, ร้องเพลง) ช่วยให้ลูกรู้ว่าถึงเวลานอน';

  @override
  String get helpTipsCard5Point6 =>
      'การตื่นกลางคืนเป็นเรื่องปกติในปีแรก — จะค่อยๆ ลดลง';

  @override
  String get helpTipsCard5Point7 =>
      'นอนห้องเดียวกัน (แต่ไม่นอนเตียงเดียวกัน) อย่างน้อย 6 เดือนแรก';

  @override
  String get helpTipsCard6Title => 'การเข้าใจเสียงร้อง';

  @override
  String get helpTipsCard6Subtitle => 'ประเภทของเสียงร้องและวิธีปลอบ';

  @override
  String get helpTipsCard6Point1 =>
      'เสียงร้องหิวจะเป็นจังหวะ; เสียงร้องเจ็บปวดจะฉับพลันและแหลมสูง';

  @override
  String get helpTipsCard6Point2 =>
      'ตรวจสอบ: หิว → ผ้าอ้อม → เหนื่อย → ร้อน/หนาว → ต้องการความสบาย';

  @override
  String get helpTipsCard6Point3 =>
      'วิธีปลอบ 5 S: ห่อตัว (Swaddle), อุ้มตะแคง (Side-hold), เสียงชู่ว (Shush), แกว่ง (Swing), ดูด (Suck)';

  @override
  String get helpTipsCard6Point4 =>
      'ช่วงเย็นที่ลูกงอแง (Witching hour) จะพีคตอน 6 สัปดาห์และดีขึ้นตอน 3–4 เดือน';

  @override
  String get helpTipsCard6Point5 =>
      'โคลิค = ร้องไห้ 3+ ชม., 3+ วันต่อสัปดาห์ ในทารกสุขภาพดี — มันจะผ่านไป ไม่ใช่ความผิดของคุณ';

  @override
  String get helpTipsCard6Point6 =>
      'การวางลูกในที่ปลอดภัยและพักหายใจ 5 นาทีเป็นเรื่องที่ทำได้';

  @override
  String get helpTipsCard6Point7 =>
      'เสียงร้องผิดปกติ อ่อนแรง หรือมีไข้? ติดต่อกุมารแพทย์';

  @override
  String get helpTipsCard7Title => 'พัฒนาการการเติบโต';

  @override
  String get helpTipsCard7Subtitle => 'เป้าหมายน้ำหนัก, ส่วนสูง, รอบศีรษะ';

  @override
  String get helpTipsCard7Point1 =>
      'ทารกส่วนใหญ่กลับมามีน้ำหนักแรกเกิดใน 2 สัปดาห์และเพิ่มเป็นสองเท่าใน ~5 เดือน';

  @override
  String get helpTipsCard7Point2 =>
      'การติดตามกราฟการเติบโตของลูกเองสำคัญกว่าตัวเลขใดๆ';

  @override
  String get helpTipsCard7Point3 =>
      'บันทึกน้ำหนัก ส่วนสูง และรอบศีรษะทุกครั้งที่ตรวจสุขภาพ';

  @override
  String get helpTipsCard7Point4 =>
      'การเติบโตแบบก้าวกระโดด: ~3 สัปดาห์, 6 สัปดาห์, 3 เดือน, 6 เดือน';

  @override
  String get helpTipsCard7Point5 =>
      'ช่วงพัฒนาการกว้างมาก — คลานได้ในช่วง 6–11 เดือนถือเป็นเรื่องปกติ';

  @override
  String get helpTipsCard7Point6 =>
      'บันทึกการวัดใน Tracker เพื่อดูกราฟการเติบโต';

  @override
  String get helpTipsCard7Point7 =>
      'กราฟข้ามเส้นเปอร์เซ็นไทล์ขึ้นหรือลง? ควรปรึกษาแพทย์';

  @override
  String get helpTipsCard8Title => 'ฟันขึ้น';

  @override
  String get helpTipsCard8Subtitle =>
      'สัญญาณ, การปลอบ, และสิ่งที่ไม่ใช่ฟันขึ้น';

  @override
  String get helpTipsCard8Point1 => 'ฟันซี่แรกมักขึ้นระหว่าง 4–10 เดือน';

  @override
  String get helpTipsCard8Point2 =>
      'สัญญาณจริง: น้ำลายไหล, เคี้ยวทุกอย่าง, เหงือกบวม, งอแงเล็กน้อย';

  @override
  String get helpTipsCard8Point3 =>
      'ไม่ใช่ฟันขึ้น: ไข้สูง, ท้องเสีย, ผื่น — พบแพทย์สำหรับอาการเหล่านี้';

  @override
  String get helpTipsCard8Point4 =>
      'ปลอบด้วยยางกัดแช่เย็น (ไม่แช่แข็ง) หรือผ้าสะอาดเย็นๆ';

  @override
  String get helpTipsCard8Point5 =>
      'หลีกเลี่ยงเจลทาเหงือก/สร้อยคอ — มีความเสี่ยงและประโยชน์น้อย';

  @override
  String get helpTipsCard8Point6 =>
      'เริ่มแปรงฟันตั้งแต่ซี่แรกด้วยยาสีฟันผสมฟลูออไรด์ปริมาณเท่าเมล็ดข้าว';

  @override
  String get helpTipsCard9Title => 'การอาบน้ำและการดูแลผิว';

  @override
  String get helpTipsCard9Subtitle => 'ความถี่, การดูแลสะดือ, ผิวแห้ง';

  @override
  String get helpTipsCard9Point1 =>
      'อาบน้ำ 2–3 ครั้งต่อสัปดาห์ก็เพียงพอ — อาบทุกวันทำให้ผิวแห้ง';

  @override
  String get helpTipsCard9Point2 =>
      'เช็ดตัวจนกว่าสะดือจะหลุด (1–3 สัปดาห์); รักษาให้สะดือแห้ง';

  @override
  String get helpTipsCard9Point3 =>
      'อุณหภูมิน้ำ ~37–38°C — ทดสอบด้วยข้อมือหรือข้อศอกก่อนเสมอ';

  @override
  String get helpTipsCard9Point4 =>
      'ห้ามทิ้งลูกไว้ในน้ำตามลำพังแม้แต่วินาทีเดียว';

  @override
  String get helpTipsCard9Point5 =>
      'มอยส์เจอไรเซอร์ที่ไม่มีน้ำหอมช่วยเรื่องผิวแห้งหรือลอก';

  @override
  String get helpTipsCard9Point6 =>
      'สิวทารกและไขมันบนหนังศีรษะเป็นเรื่องปกติและหายเองได้';

  @override
  String get helpTipsCard10Title => 'พื้นฐานการเปลี่ยนผ้าอ้อม';

  @override
  String get helpTipsCard10Subtitle => 'ความถี่, การป้องกันผื่น';

  @override
  String get helpTipsCard10Point1 =>
      'คาดหวังการเปลี่ยนผ้าอ้อม 6–10 ครั้งต่อวันในช่วงแรกเกิด';

  @override
  String get helpTipsCard10Point2 =>
      'เปลี่ยนทันทีหลังอึ; กลางคืนเปลี่ยนตอนกินนมก็เพียงพอ';

  @override
  String get helpTipsCard10Point3 =>
      'ป้องกันผื่น: เปลี่ยนทันที, ซับให้แห้ง, และให้ลูกนอนไม่ใส่ผ้าอ้อมบ้าง';

  @override
  String get helpTipsCard10Point4 =>
      'ครีมทาผื่นที่มีซิงค์ออกไซด์ช่วยได้ดีเมื่อเริ่มเห็นรอยแดง';

  @override
  String get helpTipsCard10Point5 =>
      'ผื่นที่แดงจัด, เป็นตุ่ม, หรือนานกว่า 3 วันควรให้แพทย์ดู';

  @override
  String get helpTipsCard10Point6 => 'เช็ดจากหน้าไปหลัง โดยเฉพาะเด็กหญิง';

  @override
  String get helpTipsCard11Title => 'การฝึกนอนคว่ำและการเล่น';

  @override
  String get helpTipsCard11Subtitle => 'สร้างกล้ามเนื้อคอและสมองที่สดใส';

  @override
  String get helpTipsCard11Point1 =>
      'ฝึกนอนคว่ำตั้งแต่วันแรก: 2–3 นาที, ไม่กี่ครั้งต่อวัน, ต้องมีคนดูเสมอ';

  @override
  String get helpTipsCard11Point2 =>
      'เพิ่มเป็น 15–30 นาทีต่อวันเมื่ออายุ 2–3 เดือน';

  @override
  String get helpTipsCard11Point3 =>
      'ลูกไม่ชอบ? ลองนอนคว่ำบนอกคุณหรือใช้ผ้าขนหนูม้วนรองใต้แขน';

  @override
  String get helpTipsCard11Point4 =>
      'การพูดคุย ร้องเพลง และอ่านหนังสือให้ลูกฟังคือ \"ของเล่น\" สร้างสมองที่ดีที่สุด';

  @override
  String get helpTipsCard11Point5 =>
      'ลวดลายที่มีความตัดกันสูงช่วยกระตุ้นทารก; ของใช้ในบ้านง่ายๆ ดีกว่าของเล่นราคาแพง';

  @override
  String get helpTipsCard11Point6 =>
      'ไม่มีเวลาหน้าจอจนกว่าจะ 18 เดือน (วิดีโอคอลกับครอบครัวทำได้)';

  @override
  String get helpTipsCard12Title => 'เมื่อไหร่ที่ควรพบแพทย์';

  @override
  String get helpTipsCard12Subtitle => 'สัญญาณอันตรายที่พ่อแม่ควรรู้';

  @override
  String get helpTipsCard12Point1 =>
      'อายุต่ำกว่า 3 เดือนมีไข้ ≥ 38°C: พบแพทย์ทันที — ทั้งกลางวันและกลางคืน';

  @override
  String get helpTipsCard12Point2 =>
      'หายใจลำบาก, ริมฝีปากเขียว, หรือมีเสียงครางทุกครั้งที่หายใจ = ฉุกเฉิน';

  @override
  String get helpTipsCard12Point3 =>
      'สัญญาณขาดน้ำ: ผ้าอ้อมเปียกน้อยลง, ไม่มีน้ำตา, กระหม่อมบุ๋ม';

  @override
  String get helpTipsCard12Point4 =>
      'ไม่ยอมกินนมหลายมื้อติดต่อกัน, หรืออาเจียนทุกอย่าง (โดยเฉพาะอาเจียนสีเขียว)';

  @override
  String get helpTipsCard12Point5 =>
      'ตัวอ่อนปวกเปียก, ปลุกยาก, หรือร้องไห้เสียงแหลมสูงไม่หยุด';

  @override
  String get helpTipsCard12Point6 => 'ผื่นที่ไม่จางลงเมื่อกดด้วยแก้ว';

  @override
  String get helpTipsCard12Point7 =>
      'เชื่อสัญชาตญาณของคุณ — คุณรู้จักลูกดีที่สุด; การพบแพทย์ไม่ใช่เรื่องรบกวน';

  @override
  String get helpfulVideosScreenTitle => 'วิดีโอแนะนำ';

  @override
  String get helpfulVideosSubtitle =>
      'หัวข้อ YouTube ที่คัดสรรสำหรับพ่อแม่มือใหม่';

  @override
  String get helpfulVideosWatchOnYoutube => 'ดูบน YouTube';

  @override
  String get helpfulVideosYoutubeNotInstalled =>
      'ไม่สามารถเปิด YouTube ได้ ติดตั้งแล้วหรือยัง?';

  @override
  String get helpfulVideosUnableToConnect => 'ไม่สามารถเชื่อมต่อกับแพลตฟอร์ม';

  @override
  String get helpfulVideosCategoryBreastfeeding => 'การให้นมแม่';

  @override
  String get helpfulVideosGoodLatchTitle => 'วิธีเข้าเต้าให้ดี';

  @override
  String get helpfulVideosGoodLatchDescription =>
      'คู่มือทีละขั้นตอนเพื่อให้ลูกเข้าเต้าลึก ป้องกันอาการเจ็บหัวนมและให้นมได้อย่างมีประสิทธิภาพ';

  @override
  String get helpfulVideosIncreaseSupplyTitle => 'การเพิ่มน้ำนมแม่';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      'เคล็ดลับการเพิ่มน้ำนมรวมถึงความถี่ในการให้นมและท่าทาง';

  @override
  String get helpfulVideosPositionsTitle => 'ท่าให้นมแม่';

  @override
  String get helpfulVideosPositionsDescription =>
      'ท่าอุ้มประคอง, ท่าไขว้, ท่าฟุตบอล, และท่านอน — ค้นหาท่าที่สบายที่สุดสำหรับคุณ';

  @override
  String get helpfulVideosPumpingStoringTitle => 'การปั๊มและเก็บน้ำนมแม่';

  @override
  String get helpfulVideosPumpingStoringDescription =>
      'วิธีใช้เครื่องปั๊มนมอย่างมีประสิทธิภาพและแนวทางการเก็บน้ำนมที่ปลอดภัย';

  @override
  String get helpfulVideosCategoryBabyMassage => 'การนวดทารก';

  @override
  String get helpfulVideosIndianMassageTitle =>
      'การนวดทารกแบบอินเดียด้วยน้ำมัน';

  @override
  String get helpfulVideosIndianMassageDescription =>
      'เทคนิคการนวดแบบดั้งเดิมโดยใช้น้ำมันมะพร้าวหรือน้ำมันงา — ช่วยสร้างความผูกพัน การเติบโต และการนอน';

  @override
  String get helpfulVideosColicMassageTitle =>
      'การนวดทารกเพื่อบรรเทาอาการโคลิค';

  @override
  String get helpfulVideosColicMassageDescription =>
      'การนวดท้องเบาๆ เพื่อช่วยบรรเทาลมในท้องและอาการโคลิค';

  @override
  String get helpfulVideosFullBodyMassageTitle => 'กิจวัตรการนวดตัวทารก';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      'กิจวัตรการนวดตั้งแต่หัวจรดเท้าสำหรับทารกแรกเกิด — ปลอดภัยและผ่อนคลาย';

  @override
  String get helpfulVideosCategorySleepTraining => 'การฝึกนอน';

  @override
  String get helpfulVideosBedtimeRoutineTitle => 'การสร้างกิจวัตรก่อนนอน';

  @override
  String get helpfulVideosBedtimeRoutineDescription =>
      'วิธีสร้างกิจวัตรก่อนนอนที่สม่ำเสมอและผ่อนคลายเพื่อส่งสัญญาณให้ลูกรู้ว่าถึงเวลานอน';

  @override
  String get helpfulVideosSafeSleepTitle =>
      'แนวทางการนอนอย่างปลอดภัย (ป้องกัน SIDS)';

  @override
  String get helpfulVideosSafeSleepDescription =>
      'คำแนะนำการนอนอย่างปลอดภัย — นอนหงาย, พื้นผิวแน่น, นอนห้องเดียวกัน และอื่นๆ';

  @override
  String get helpfulVideosWakeWindowsTitle => 'การเข้าใจช่วงเวลาตื่น';

  @override
  String get helpfulVideosWakeWindowsDescription =>
      'วิธีจัดเวลางีบตามช่วงเวลาตื่นที่เหมาะสมตามวัยเพื่อป้องกันอาการเหนื่อยเกินไป';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle =>
      'วิธีการฝึกนอนอย่างอ่อนโยน';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      'ภาพรวมของวิธี Ferber, วิธี Fading, และวิธีที่ไม่ต้องร้องไห้ — ข้อดี ข้อเสีย และวิธีเลือก';

  @override
  String get helpfulVideosCategorySoothingCrying => 'การปลอบลูกร้องไห้';

  @override
  String get helpfulVideosFiveSTitle => 'วิธี 5 S ของ Harvey Karp';

  @override
  String get helpfulVideosFiveSDescription =>
      'ห่อตัว, อุ้มตะแคง, เสียงชู่ว, แกว่ง, ดูด — วิธีที่พิสูจน์แล้วว่าช่วยปลอบทารกที่งอแงได้เร็ว';

  @override
  String get helpfulVideosSwaddleTitle => 'วิธีห่อตัวทารก';

  @override
  String get helpfulVideosSwaddleDescription =>
      'เทคนิคการห่อตัวที่ถูกต้องเพื่อให้ลูกรู้สึกสบาย ปลอดภัย และหลับนานขึ้น';

  @override
  String get helpfulVideosColicTitle => 'การเข้าใจอาการโคลิค';

  @override
  String get helpfulVideosColicDescription =>
      'โคลิคคืออะไร สาเหตุ และกลยุทธ์ที่ช่วยลดการร้องไห้';

  @override
  String get helpfulVideosBabywearingTitle => 'การอุ้มลูกช่วยปลอบการร้องไห้';

  @override
  String get helpfulVideosBabywearingDescription =>
      'วิธีที่การอุ้มลูกช่วยลดการร้องไห้ สนับสนุนพัฒนาการ และช่วยให้คุณทำกิจกรรมอื่นได้';

  @override
  String get helpfulVideosCategoryFirstFoods => 'อาหารมื้อแรก';

  @override
  String get helpfulVideosStartingSolidsTitle => 'เริ่มอาหารเสริมตอน 6 เดือน';

  @override
  String get helpfulVideosStartingSolidsDescription =>
      'สัญญาณความพร้อมสำหรับอาหารเสริม สิ่งที่ควรให้กินก่อน และวิธีแนะนำรสชาติใหม่ๆ อย่างปลอดภัย';

  @override
  String get helpfulVideosBlwTitle => 'คู่มือการกินอาหารด้วยตัวเอง (BLW)';

  @override
  String get helpfulVideosBlwDescription =>
      'แนะนำ BLW — ให้ลูกหยิบอาหารกินเองตั้งแต่เริ่มแทนการบด และวิธีทำอย่างปลอดภัย';

  @override
  String get helpfulVideosIndianFirstFoodsTitle =>
      'อาหารมื้อแรกแบบอินเดียสำหรับทารก';

  @override
  String get helpfulVideosIndianFirstFoodsDescription =>
      'ข้าวต้ม, น้ำซุปถั่ว, โจ๊กธัญพืช และอาหารอินเดียแบบดั้งเดิมที่เหมาะสำหรับนักกินมือใหม่';

  @override
  String get helpfulVideosAllergensTitle =>
      'การแนะนำอาหารที่ก่อให้เกิดอาการแพ้อย่างปลอดภัย';

  @override
  String get helpfulVideosAllergensDescription =>
      'วิธีและเวลาในการแนะนำอาหารที่ก่อให้เกิดอาการแพ้ (ถั่ว, ไข่, นม, ปลา) เพื่อลดความเสี่ยง';

  @override
  String get reassuranceMsgOverwhelmed =>
      'พ่อแม่ทุกคนรู้สึกเหนื่อยล้าเป็นบางครั้ง';

  @override
  String get reassuranceMsgNotPerfect =>
      'คุณไม่จำเป็นต้องสมบูรณ์แบบ — แค่อยู่ตรงนั้นก็พอ';

  @override
  String get reassuranceMsgAskForHelp =>
      'การขอความช่วยเหลือคือสัญญาณของความเข้มแข็ง';

  @override
  String get reassuranceMsgBabyKnowsLove => 'ลูกน้อยรู้ว่าคุณรักเขา';

  @override
  String get reassuranceMsgPhaseWillPass => 'ช่วงเวลานี้จะผ่านไป';

  @override
  String get reassuranceMsgRestWhenYouCan => 'พักผ่อนเมื่อทำได้';

  @override
  String get reassuranceMsgYouAreEnough => 'คุณดีพอแล้ว';

  @override
  String get reassuranceMsgTrustInstincts => 'เชื่อสัญชาตญาณของคุณ';

  @override
  String get reassuranceMsgOkayToCry => 'การร้องไห้บ้างก็ไม่เป็นไร';

  @override
  String get reassuranceMsgNotAlone => 'คุณไม่ได้อยู่คนเดียว';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      'การที่คุณกังวลหมายความว่าคุณเป็นพ่อแม่ที่ดี';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      'ก้าวหน้าดีกว่าสมบูรณ์แบบ — ในทุกๆ วัน';

  @override
  String get reassuranceHelplineVandrevalaName => 'มูลนิธิ Vandrevala';

  @override
  String get reassuranceHelplineVandrevalaDescription =>
      'สายด่วนสุขภาพจิตฟรี 24/7 — โทรได้ตลอดเวลา';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      'ให้คำปรึกษาทางจิตวิทยาฟรี — จันทร์–เสาร์, 8.00 น. ถึง 22.00 น.';

  @override
  String get reassuranceHelplineSnehiName => 'สายด่วน Snehi';

  @override
  String get reassuranceHelplineSnehiDescription =>
      'สนับสนุนทางอารมณ์และป้องกันการฆ่าตัวตาย — จันทร์–ศุกร์, 8.00 น. ถึง 22.00 น.';

  @override
  String get reassuranceAppBarTitle => 'คุณทำได้ดีมาก';

  @override
  String get reassuranceSupportHelplinesTitle => 'สายด่วนสนับสนุน';

  @override
  String get reassuranceMoreRemindersTitle => 'การแจ้งเตือนเพิ่มเติม';

  @override
  String get reassuranceReminderForYouLabel => 'การแจ้งเตือนสำหรับคุณ';

  @override
  String get reassuranceTapForNextLabel => 'แตะเพื่อดูถัดไป';

  @override
  String get reassuranceBreathingExerciseTitle => 'ฝึกหายใจ';

  @override
  String get reassuranceBoxBreathingSubtitle =>
      'ฝึกหายใจแบบ 4-4-4 เพื่อให้ระบบประสาทสงบ';

  @override
  String get reassuranceReadyLabel => 'พร้อม';

  @override
  String get reassuranceBreathPhaseBreatheIn => 'หายใจเข้า';

  @override
  String get reassuranceBreathPhaseHold => 'กลั้นหายใจ';

  @override
  String get reassuranceBreathPhaseBreatheOut => 'หายใจออก';

  @override
  String get reassuranceBreathPhaseRest => 'พัก';

  @override
  String get reassuranceBreathChipIn => 'เข้า';

  @override
  String get reassuranceBreathChipHold => 'กลั้น';

  @override
  String get reassuranceBreathChipOut => 'ออก';

  @override
  String get reassuranceStopExerciseButton => 'หยุดฝึก';

  @override
  String get reassuranceStartBreathingButton => 'เริ่มฝึกหายใจ';

  @override
  String get reassuranceCallButton => 'โทร';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return 'รอบที่ทำเสร็จ: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return 'ไม่สามารถเปิดแอปโทรศัพท์สำหรับ $number';
  }

  @override
  String get waterTrackerAppBarTitle => 'บันทึกการดื่มน้ำ';

  @override
  String get waterTrackerAppBarSubtitle => 'รักษาความชุ่มชื้นให้ร่างกาย';

  @override
  String get waterTrackerTodaysLogTitle => 'บันทึกวันนี้';

  @override
  String get waterTrackerErrorLoadingData => 'เกิดข้อผิดพลาดในการโหลดข้อมูล';

  @override
  String waterTrackerMlAmount(int ml) {
    return '$ml มล.';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return 'จากเป้าหมาย $goal มล.';
  }

  @override
  String get waterTrackerQuickAddTitle => 'เพิ่มด่วน';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+$ml มล.';
  }

  @override
  String get waterTrackerSaveError =>
      'ไม่สามารถบันทึกได้ — ตรวจสอบการเชื่อมต่อแล้วลองใหม่';

  @override
  String get vaccinationAgeBirth => 'แรกเกิด';

  @override
  String get vaccinationAge6Weeks => '6 สัปดาห์';

  @override
  String get vaccinationAge10Weeks => '10 สัปดาห์';

  @override
  String get vaccinationAge14Weeks => '14 สัปดาห์';

  @override
  String get vaccinationAge6Months => '6 เดือน';

  @override
  String get vaccinationAge9Months => '9 เดือน';

  @override
  String get vaccinationAge12Months => '12 เดือน';

  @override
  String get vaccinationAge15Months => '15 เดือน';

  @override
  String get vaccinationAge18Months => '18 เดือน';

  @override
  String get vaccinationAge2Years => '2 ปี';

  @override
  String get vaccinationAge4To6Years => '4–6 ปี';

  @override
  String get vaccinationScheduleTitle => 'ตารางวัคซีน';

  @override
  String get vaccinationTrackImmunizationSubtitle =>
      'ติดตามพัฒนาการการฉีดวัคซีน';

  @override
  String get vaccinationSetupBabyFirstTitle => 'ตั้งค่าข้อมูลลูกน้อยก่อน';

  @override
  String get vaccinationSetupBabyFirstBody =>
      'เพิ่มวันเกิดของลูกน้อยเพื่อให้เราสร้างตารางวัคซีนส่วนบุคคล';

  @override
  String get vaccinationAppBarTitle => 'วัคซีน';

  @override
  String get vaccinationAppBarSubtitle =>
      'ติดตามวัคซีนของลูกน้อยและรับการป้องกัน';

  @override
  String get vaccinationOnTrackTitle => 'คุณทำตามตาราง';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วัคซีน $count รายการเกินกำหนด',
      one: 'วัคซีน 1 รายการเกินกำหนด',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => 'ไม่มีวัคซีนเกินกำหนดในขณะนี้';

  @override
  String get vaccinationConsultPediatricianBody => 'กรุณาปรึกษากุมารแพทย์';

  @override
  String get vaccinationGivenLabel => 'วัคซีนที่ได้รับ';

  @override
  String get vaccinationCompletedLabel => 'เสร็จสิ้น';

  @override
  String get vaccinationAgeGroupsTitle => 'กลุ่มอายุ';

  @override
  String get vaccinationTrackByAgeSubtitle => 'ติดตามวัคซีนตามอายุ';

  @override
  String get vaccinationSearchHint => 'ค้นหาวัคซีนหรือโรค...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => 'ไม่มีวัคซีนในกลุ่มอายุนี้';

  @override
  String vaccinationNoMatchesFor(String query) {
    return 'ไม่พบผลลัพธ์สำหรับ \"$query\"';
  }

  @override
  String get vaccinationDueOnLabel => 'ครบกำหนดวันที่';

  @override
  String get vaccinationStatusLabel => 'สถานะ';

  @override
  String get vaccinationStatusDone => 'เสร็จสิ้น';

  @override
  String get vaccinationStatusOverdue => 'เกินกำหนด';

  @override
  String get vaccinationStatusUpcoming => 'กำลังจะมาถึง';

  @override
  String get vaccinationNotesLabel => 'หมายเหตุ';

  @override
  String get vaccinationAddNoteLabel => 'เพิ่มหมายเหตุ';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return 'ยกเลิกการทำเครื่องหมาย $title';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return 'ทำเครื่องหมาย $title ว่าเสร็จสิ้น';
  }

  @override
  String get vaccinationUndoButton => 'ย้อนกลับ';

  @override
  String get vaccinationMarkDoneButton => 'ทำเครื่องหมายว่าเสร็จสิ้น';

  @override
  String get vaccinationStatusCompleted => 'เสร็จสิ้น';

  @override
  String get vaccinationStatusDueNow => 'ครบกำหนดตอนนี้';
}
