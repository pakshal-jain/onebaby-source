// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'One Baby';

  @override
  String get shellExitAppTitle => '앱을 종료할까요?';

  @override
  String get shellExitAppBody => 'OneBaby를 정말 종료하시겠습니까?';

  @override
  String get shellCancelButton => '취소';

  @override
  String get shellExitButton => '종료';

  @override
  String get shellNavHome => '홈';

  @override
  String get shellNavCry => '울음 분석';

  @override
  String get shellNavSleep => '수면';

  @override
  String get shellNavRemind => '알림';

  @override
  String get shellNavProfile => '프로필';

  @override
  String get splashWordmarkOne => 'One ';

  @override
  String get splashWordmarkBaby => 'Baby';

  @override
  String get splashTagline => 'AI 기반 스마트 육아 도우미';

  @override
  String get splashLoading => '불러오는 중...';

  @override
  String get toolCryAnalyzerTitle => '울음 분석기';

  @override
  String get toolCryAnalyzerDescription => 'AI로 아기 울음소리의 의미를 파악하세요.';

  @override
  String get toolSleepPredictionTitle => '수면 예측';

  @override
  String get toolSleepPredictionDescription => 'AI가 다음 수면 시간을 예측합니다.';

  @override
  String get toolTrackerTitle => '육아 기록';

  @override
  String get toolTrackerDescription => '수유, 수면, 기저귀, 성장 기록 및 요약.';

  @override
  String get toolVaccinationTitle => '예방접종 기록';

  @override
  String get toolVaccinationDescription => '접종 일정 관리 및 완료 확인.';

  @override
  String get toolDietChartTitle => '이유식 식단표';

  @override
  String get toolDietChartDescription => '월령별 적절한 이유식 도입 및 식단 계획.';

  @override
  String get toolUsefulTipsTitle => '육아 꿀팁';

  @override
  String get toolUsefulTipsDescription => '월령별 근거 기반 육아 정보.';

  @override
  String get toolMythbustersTitle => '육아 상식 바로잡기';

  @override
  String get toolMythbustersDescription => '잘못된 육아 상식을 바로잡아 드립니다.';

  @override
  String get toolHealthRecordsTitle => '건강 기록';

  @override
  String get toolHealthRecordsDescription => '아기의 전자 건강 기록 관리.';

  @override
  String get toolRemindersTitle => '알림 설정';

  @override
  String get toolRemindersDescription => '육아 관련 일정 및 알림 관리.';

  @override
  String get toolSoundsTitle => '수면 음악';

  @override
  String get toolSoundsDescription => '아기를 위한 백색 소음과 자장가.';

  @override
  String get toolCommunityChatTitle => '커뮤니티';

  @override
  String get toolCommunityChatDescription => '다른 부모들과 소통하고 정보를 공유하세요.';

  @override
  String get toolMemoriesTitle => '추억 기록';

  @override
  String get toolMemoriesDescription => '아기의 소중한 순간과 성장 과정을 기록하세요.';

  @override
  String get toolMilestonesTitle => '성장 발달';

  @override
  String get toolMilestonesDescription => '아기의 작은 변화(첫 미소, 뒤집기 등)를 축하하세요.';

  @override
  String get allToolsAvailableFeaturesTitle => '사용 가능한 기능';

  @override
  String allToolsCustomModulesCount(int count) {
    return '$count개의 맞춤 모듈';
  }

  @override
  String allToolsNoModulesMatched(String query) {
    return '\"$query\"와 일치하는 모듈이 없습니다.';
  }

  @override
  String get allToolsScreenTitle => '전체 도구';

  @override
  String get allToolsScreenSubtitle => '다양한 육아 도구와\n맞춤 기능을 확인하세요.';

  @override
  String get allToolsSearchHint => '도구 검색...';

  @override
  String get allToolsUtilityTag => '유틸리티';

  @override
  String get milestonesScreenTitle => '성장 발달';

  @override
  String get milestonesScreenSubtitle => '아기의 모든 작은 성장을 축하해요 ❤';

  @override
  String get milestoneProgressHeading => '성장 진행 상황';

  @override
  String get milestonesHeroTitle => '아기의 특별한 순간을 기록하세요';

  @override
  String milestonesCountOfTotal(int doneCount, int total) {
    return '$doneCount / $total';
  }

  @override
  String get milestonesAchievedLabel => '달성한 발달 단계';

  @override
  String get milestonesNoNeedToTypeTitle => '입력할 필요 없어요!';

  @override
  String get milestonesNoNeedToTypeBody => '발생한 순간에 탭만 하세요. 날짜를 자동으로 기록해 드립니다.';

  @override
  String milestoneAgeDaysOnly(int days) {
    return '$days일';
  }

  @override
  String milestoneAgeMonthsDays(int months, int days) {
    return '$months개월 $days일';
  }

  @override
  String babyAgeDisplayDays(int days) {
    return '생후 $days일';
  }

  @override
  String babyAgeDisplayWeeks(int weeks) {
    return '생후 $weeks주';
  }

  @override
  String babyAgeDisplayMonths(int months) {
    return '생후 $months개월';
  }

  @override
  String babyAgeDisplayYears(int years) {
    return '$years세';
  }

  @override
  String babyAgeDisplayYearsMonths(int years, int months) {
    return '$years세 $months개월';
  }

  @override
  String get milestoneNotYetLabel => '아직';

  @override
  String get milestoneMarkAsDoneButton => '달성 완료';

  @override
  String get milestoneFirstSmileTitle => '첫 미소';

  @override
  String get milestoneFirstSmileSubtitle => '처음으로 방긋 웃는 모습';

  @override
  String get milestoneFirstLaughTitle => '첫 웃음소리';

  @override
  String get milestoneFirstLaughSubtitle => '소리 내어 웃는 모습';

  @override
  String get milestoneRollsOverTitle => '뒤집기';

  @override
  String get milestoneRollsOverSubtitle => '배에서 등으로 뒤집기';

  @override
  String get milestoneFirstSitTitle => '첫 앉기';

  @override
  String get milestoneFirstSitSubtitle => '도움 없이 앉기';

  @override
  String get milestoneFirstCrawlTitle => '첫 기기';

  @override
  String get milestoneFirstCrawlSubtitle => '손과 무릎으로 기기';

  @override
  String get milestoneFirstStandTitle => '첫 서기';

  @override
  String get milestoneFirstStandSubtitle => '도움받아 서기';

  @override
  String get milestoneWaveByeTitle => '안녕 손 흔들기';

  @override
  String get milestoneWaveByeSubtitle => '손을 흔들어 인사하기';

  @override
  String get milestoneFirstClapTitle => '첫 박수';

  @override
  String get milestoneFirstClapSubtitle => '손뼉 치기';

  @override
  String get milestoneFirstWordTitle => '첫 단어';

  @override
  String get milestoneFirstWordSubtitle => '처음으로 말하기';

  @override
  String get milestoneFirstStepsTitle => '첫 걸음';

  @override
  String get milestoneFirstStepsSubtitle => '도움 없이 걷기';

  @override
  String get trackerAppBarTitle => '육아 기록';

  @override
  String get trackerAppBarSubtitle => '기록 · 케어 · 성장';

  @override
  String get trackerLogsButton => '기록 보기';

  @override
  String get trackerUndoButton => '실행 취소';

  @override
  String get trackerSectionFeed => '수유';

  @override
  String trackerCountToday(int count) {
    return '오늘 $count회';
  }

  @override
  String get trackerBreastfeedingHeading => '모유 수유';

  @override
  String get trackerBottleSolidHeading => '젖병 및 이유식';

  @override
  String get updateRequiredTitle => 'One Baby 업데이트';

  @override
  String get updateRequiredBody =>
      '이 버전은 오래되었습니다. One Baby를 계속 사용하려면 업데이트해 주세요. 잠깐이면 됩니다.';

  @override
  String get updateRequiredButton => '지금 업데이트';

  @override
  String get updateRequiredStoreError =>
      '스토어를 열 수 없습니다. Google Play에서 One Baby를 검색해 주세요.';

  @override
  String get trackerBreastfeedingLeft => '왼쪽\n수유';

  @override
  String get trackerBreastfeedingRight => '오른쪽\n수유';

  @override
  String get trackerTapToStop => '탭하여 종료';

  @override
  String get trackerTapToStart => '탭하여 시작';

  @override
  String get trackerTapToLog => '탭하여 기록';

  @override
  String get trackerLabelBottle => '젖병';

  @override
  String get trackerLabelSolidFood => '이유식';

  @override
  String get trackerLabelSolid => '이유식';

  @override
  String get trackerLabelDiaper => '기저귀';

  @override
  String get trackerLabelSleep => '수면';

  @override
  String get trackerLabelPump => '유축';

  @override
  String get trackerLabelTemperature => '체온';

  @override
  String get trackerPumpUppercase => '유축';

  @override
  String get trackerPumpingInProgress => '유축 중...';

  @override
  String get trackerDiaperUppercase => '기저귀';

  @override
  String get trackerSleepUppercase => '수면';

  @override
  String get trackerAwake => '깨어있음';

  @override
  String get trackerSleepingEllipsis => '수면 중...';

  @override
  String get trackerBabyIsSleepingNow => '아기가 자고 있어요';

  @override
  String get trackerBabyIsCurrentlyAwake => '아기가 깨어있어요';

  @override
  String get trackerStartSleepButton => '수면 시작';

  @override
  String get trackerStopSleepButton => '수면 종료';

  @override
  String get trackerGrowthUppercase => '성장';

  @override
  String get trackerGrowthMetricWeight => '몸무게';

  @override
  String get trackerGrowthMetricHeight => '키';

  @override
  String get trackerGrowthMetricHead => '머리둘레';

  @override
  String get trackerHeadCircumference => '머리둘레';

  @override
  String get trackerLatestEntry => '최근 기록';

  @override
  String get trackerTemperatureUppercase => '체온';

  @override
  String get trackerTempStatusLow => '낮음';

  @override
  String get trackerTempStatusHigh => '높음';

  @override
  String get trackerTempStatusNormal => '정상';

  @override
  String get trackerDiaperWet => '소변';

  @override
  String get trackerDiaperDirty => '대변';

  @override
  String get trackerDiaperMixed => '혼합';

  @override
  String trackerLabelWithNote(String label, String note) {
    return '$label · $note';
  }

  @override
  String trackerLabelLogged(String label) {
    return '$label 기록됨';
  }

  @override
  String get trackerSleepDiscardedTooShort => '시간이 너무 짧아 기록되지 않았습니다.';

  @override
  String get trackerLogSyncFailedError =>
      '이 기기에만 저장되었습니다 — 연결을 확인하고 다시 동기화해 보세요.';

  @override
  String get trackerSleepStarted => '수면 시작됨';

  @override
  String get trackerPumpStarted => '유축 시작됨';

  @override
  String trackerBreastSideStarted(String side) {
    return '가슴 $side 시작됨';
  }

  @override
  String trackerBreastSideLabel(String side) {
    return '$side 수유';
  }

  @override
  String get trackerPumpSessionLabel => '유축 세션';

  @override
  String get trackerSleepStreamLabel => '수면 기록';

  @override
  String get trackerStopButton => '중지';

  @override
  String get trackerLogAFeedTitle => '수유 기록';

  @override
  String get trackerPickLoggingCategory => '기록 카테고리 선택';

  @override
  String get trackerStartLeft => '왼쪽 시작';

  @override
  String get trackerStartRight => '오른쪽 시작';

  @override
  String get trackerEnterVolume => '용량 입력';

  @override
  String get trackerFoodName => '음식 이름';

  @override
  String get trackerBottleFeedTitle => '젖병 수유';

  @override
  String get trackerHowMuchDidBabyDrink => '얼마나 먹었나요?';

  @override
  String get trackerCancelButton => '취소';

  @override
  String get trackerManualFeedTitle => '수유 추가';

  @override
  String get trackerManualFeedSubtitle => '이미 끝난 수유 기록';

  @override
  String get trackerStartOrManualSubtitle => '어떻게 기록할까요?';

  @override
  String get trackerStartTimerLabel => '타이머 시작';

  @override
  String get trackerStartTimerHint => '지금부터 실시간 기록';

  @override
  String get trackerEnterManuallyLabel => '직접 입력';

  @override
  String get trackerEnterManuallyHint => '이미 끝남 — 시간 선택';

  @override
  String get trackerManualPumpTitle => '유축 추가';

  @override
  String get trackerManualPumpSubtitle => '이미 끝난 유축 기록';

  @override
  String get trackerManualSleepTitle => '수면 추가';

  @override
  String get trackerManualSleepSubtitle => '이미 끝난 수면 기록';

  @override
  String trackerManualStartedAt(String time) {
    return '$time 시작';
  }

  @override
  String get trackerManualToday => '오늘';

  @override
  String get trackerManualMinutesSuffix => '분';

  @override
  String get trackerManualLogButton => '기록';

  @override
  String get trackerManualDurationError => '1~1440분 사이로 입력하세요';

  @override
  String get trackerSaveDataButton => '저장';

  @override
  String get trackerEnterVolumeRangeError => '1에서 500ml 사이의 값을 입력하세요.';

  @override
  String get trackerSolidFoodTitle => '이유식';

  @override
  String get trackerWhatDidBabyEat => '무엇을 먹었나요?';

  @override
  String get trackerSolidFoodHint => '예: 바나나 매시, 죽';

  @override
  String get trackerSaveLogButton => '기록 저장';

  @override
  String get trackerDiaperChangeTitle => '기저귀 교체';

  @override
  String get trackerWhatKindWasIt => '어떤 상태였나요?';

  @override
  String get trackerPumpingSessionCompleteTitle => '유축 완료';

  @override
  String trackerHowMuchDidYouPump(String duration) {
    return '얼마나 유축했나요? · $duration';
  }

  @override
  String get trackerSkipVolumeButton => '용량 건너뛰기';

  @override
  String get trackerConfirmSaveButton => '저장 확인';

  @override
  String get trackerLogGrowthTitle => '성장 기록';

  @override
  String get trackerWhichMeasurementAreYouAdding => '어떤 항목을 추가하시겠습니까?';

  @override
  String get trackerSaveButton => '저장';

  @override
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit) {
    return '$metric 값을 $lo에서 $hi $unit 사이로 입력하세요.';
  }

  @override
  String get trackerLogTemperatureTitle => '체온 기록';

  @override
  String get trackerWhatsBabysTemperature => '아기 체온이 몇 도인가요?';

  @override
  String get trackerLogTemperatureButton => '체온 기록';

  @override
  String trackerTemperatureRangeError(double lo, double hi, String unit) {
    return '$lo에서 $hi °$unit 사이의 체온을 입력하세요.';
  }

  @override
  String get homeSlideCryAnalyzerTitle => '울음 분석기';

  @override
  String get homeSlideCryAnalyzerSubtitle => 'AI로 아기 울음의 의미를 파악하세요';

  @override
  String get homeSlideCryAnalyzerButton => '지금 분석하기';

  @override
  String get homeSlideHealthRecordTitle => '건강 기록';

  @override
  String get homeSlideTrackerTitle => '육아 기록';

  @override
  String get homeQuickToolDietChart => '이유식 식단';

  @override
  String get homeQuickToolSounds => '수면 음악';

  @override
  String get homeQuickToolVaccination => '예방접종';

  @override
  String get homeQuickToolCommunity => '커뮤니티';

  @override
  String get homeQuickToolMilestones => '성장 발달';

  @override
  String get homeQuickToolMemories => '추억 기록';

  @override
  String get homeGreetingHello => '안녕하세요,';

  @override
  String get homeDefaultBabyName => '우리 아기';

  @override
  String get homeWelcomeGreeting => '환영합니다 👋';

  @override
  String get homeSleepPredictionTitle => '수면 예측';

  @override
  String get homeSleepPredictionPromptDefault => '아기의 다음 수면 시간을 정확하게 예측하세요.';

  @override
  String get homeViewSleepPredictionButton => '수면 예측 보기';

  @override
  String get homeSmartToolsSectionTitle => '스마트 도구';

  @override
  String get homeSectionViewAll => '전체 보기';

  @override
  String get homeTodaysRhythmTitle => '오늘의 리듬';

  @override
  String get homeTimeAxis12Am => '오전 12시';

  @override
  String get homeTimeAxis6Am => '오전 6시';

  @override
  String get homeTimeAxis12Pm => '오후 12시';

  @override
  String get homeTimeAxis6Pm => '오후 6시';

  @override
  String get homeQuickLogSectionTitle => '빠른 기록';

  @override
  String get homeQuickLogFeedTitle => '수유';

  @override
  String get homeQuickLogSleepTitle => '수면';

  @override
  String get homeQuickLogPumpTitle => '유축';

  @override
  String get homeQuickLogDiaperTitle => '기저귀';

  @override
  String homeQuickLogTimesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
      one: '1회',
    );
    return '$_temp0';
  }

  @override
  String homeQuickLogNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번',
      one: '1번',
    );
    return '$_temp0';
  }

  @override
  String get homeTipOfTheDayTitle => '오늘의 팁';

  @override
  String get homeOpenFullTrackerButton => '전체 기록 보기 →';

  @override
  String get homeLogAFeedSheetTitle => '수유 기록';

  @override
  String get homeFeedOptionBreastLeft => '모유 수유 — 왼쪽';

  @override
  String get homeFeedLabelBreastLeft => '왼쪽 수유';

  @override
  String get homeFeedOptionBreastRight => '모유 수유 — 오른쪽';

  @override
  String get homeFeedLabelBreastRight => '오른쪽 수유';

  @override
  String get homeFeedOptionBottle => '젖병 — 용량 입력';

  @override
  String get homeBottleFeedSheetTitle => '젖병 수유';

  @override
  String get homeFeedLabelBottle => '젖병';

  @override
  String get homeFeedOptionSolid => '이유식 — 이름 입력';

  @override
  String get homeSolidFoodSheetTitle => '이유식';

  @override
  String get homeSolidFoodHint => '예: 바나나 매시';

  @override
  String get homeFeedLabelSolid => '이유식';

  @override
  String get homeLogPumpingSheetTitle => '유축 기록';

  @override
  String get homePumpLabel => '유축';

  @override
  String get homeLogDiaperSheetTitle => '기저귀 기록';

  @override
  String get homeDiaperKindWet => '소변';

  @override
  String get homeDiaperKindDirty => '대변';

  @override
  String get homeDiaperKindMixed => '혼합';

  @override
  String get homeDiaperLabel => '기저귀';

  @override
  String get homeAmountVolumeError => '1에서 500ml 사이의 값을 입력하세요.';

  @override
  String get homeGenericSaveButton => '저장';

  @override
  String homeEntryLoggedWithNote(String label, String note) {
    return '$label · $note 기록됨';
  }

  @override
  String homeEntryLogged(String label) {
    return '$label 기록됨';
  }

  @override
  String get homeTipDailyRoutine => '취침 루틴을 만들어 아기가 더 빨리 잠들 수 있게 도와주세요.';

  @override
  String get homeTipTummyTime => '깨어있을 때 터미타임을 하면 목과 어깨 근육이 튼튼해집니다.';

  @override
  String get homeTipHungerCues => '울기 전 입을 벌리거나 손을 빠는 등 배고픔 신호에 반응해 주세요.';

  @override
  String get homeTipDimRoom => '밤에는 조용하고 어두운 방이 낮과 밤을 구분하는 데 도움이 됩니다.';

  @override
  String get homeTipTalkSing => '아기에게 자주 말을 걸고 노래를 불러주세요. 언어 발달에 좋습니다.';

  @override
  String get homeTipBurping => '수유 중간과 후에 트림을 시켜 가스를 배출해 주세요.';

  @override
  String get homeTipWakeWindows => '깨어있는 시간을 확인하세요. 너무 피곤하면 잠들기 더 힘들어합니다.';

  @override
  String get homeTipSkinToSkin => '스킨십은 아기를 진정시키고 체온 조절을 돕습니다.';

  @override
  String get homeTipSterilise => '수유 전 젖병을 소독하고 손을 깨끗이 씻으세요.';

  @override
  String get homeTipWetDiapers =>
      '기저귀 젖은 횟수를 확인하세요. 하루 6회 이상이면 잘 먹고 있다는 신호입니다.';

  @override
  String get homeTipCereal => '소아과 의사의 권고 없이 젖병에 시리얼을 넣지 마세요.';

  @override
  String get homeTipReadDaily => '매일 책을 읽어주세요. 신생아도 부모의 목소리 리듬을 좋아합니다.';

  @override
  String get homeTipOneFoodAtATime => '새로운 음식은 한 번에 하나씩 도입하고 3일간 반응을 살피세요.';

  @override
  String get homeTipBareCrib => '안전한 수면을 위해 침대에는 베개, 담요, 인형을 두지 마세요.';

  @override
  String get bottomNavHome => '홈';

  @override
  String get bottomNavCry => '울음';

  @override
  String get bottomNavQuickLog => '빠른 기록';

  @override
  String get bottomNavReminders => '알림';

  @override
  String get bottomNavProfile => '프로필';

  @override
  String get phoneOtpInvalidNumber => '유효한 10자리 휴대폰 번호를 입력하세요.';

  @override
  String phoneOtpCodeSentTo(String phone) {
    return '+91 $phone 번호로 코드가 전송되었습니다.';
  }

  @override
  String get phoneOtpEnterCodeTitle => '코드 입력';

  @override
  String get phoneOtpLoginTitle => '휴대폰 번호로 로그인';

  @override
  String phoneOtpSentCodeSubtitle(String phone) {
    return '+91 $phone 번호로 6자리 코드를 보냈습니다.';
  }

  @override
  String get phoneOtpLoginSubtitle => '번호 인증을 위해 6자리 코드를 문자로 보내드립니다.';

  @override
  String get phoneOtpMobileNumberHint => '휴대폰 번호';

  @override
  String get phoneOtpSendCodeButton => '코드 전송';

  @override
  String get phoneOtpVerifyContinueButton => '인증 및 계속';

  @override
  String phoneOtpResendCodeInSeconds(int seconds) {
    return '$seconds초 후 재전송';
  }

  @override
  String get phoneOtpResendCodeButton => '코드 재전송';

  @override
  String get phoneOtpChangeNumberButton => '번호 변경';

  @override
  String get authEnterEmailFirst => '이메일을 입력한 후 \'비밀번호 찾기\'를 탭하세요.';

  @override
  String get authResetLinkSentIfExists => '해당 이메일로 계정이 존재하면 재설정 링크가 전송됩니다.';

  @override
  String get authResetEmailFailed => '재설정 이메일을 보낼 수 없습니다. 다시 시도하세요.';

  @override
  String get authYourNameLabel => '이름';

  @override
  String get authYourNameHint => '예: 홍길동';

  @override
  String get authNameRequiredError => '이름은 필수 항목입니다.';

  @override
  String get authEmailAddressLabel => '이메일 주소';

  @override
  String get authEmailAddressHint => 'you@example.com';

  @override
  String get authEmailRequiredError => '이메일은 필수 항목입니다.';

  @override
  String get authEmailInvalidError => '유효한 이메일을 입력하세요.';

  @override
  String get authPasswordLabel => '비밀번호';

  @override
  String get authPasswordHint => '최소 6자 이상';

  @override
  String get authPasswordRequiredError => '비밀번호는 필수 항목입니다.';

  @override
  String get authPasswordTooShortError => '비밀번호는 최소 8자 이상이어야 합니다.';

  @override
  String get authPasswordComplexityError => '비밀번호에는 문자와 숫자가 포함되어야 합니다.';

  @override
  String get authForgotPasswordLink => '비밀번호를 잊으셨나요?';

  @override
  String get authSignInButton => '로그인';

  @override
  String get authSignUpButton => '회원가입';

  @override
  String get authOrContinueWith => '또는 다음으로 계속:';

  @override
  String get authSocialGoogle => 'Google';

  @override
  String get authSocialPhone => '휴대폰';

  @override
  String get authSocialApple => 'Apple';

  @override
  String get authNoAccountPrompt => '계정이 없으신가요? ';

  @override
  String get authHaveAccountPrompt => '이미 계정이 있으신가요? ';

  @override
  String get authContinueAsDemo => '체험하기';

  @override
  String get authGoogleSignInUnavailable => 'Google 로그인을 사용할 수 없습니다.';

  @override
  String get authGoogleSignInFailed => 'Google 로그인 실패. 다시 시도하세요.';

  @override
  String get authAppleSignInFailed => 'Apple 로그인 실패. 다시 시도하세요.';

  @override
  String get babyDetailsPhotoPickerError => '사진 선택기를 열 수 없습니다.';

  @override
  String get babyDetailsSelectDobError => '아기의 생년월일을 선택하세요.';

  @override
  String get babyDetailsSelectGenderError => '아기의 성별을 선택하세요.';

  @override
  String get babyDetailsDefaultBabyName => '우리 아기';

  @override
  String get babyDetailsSaveError => '저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get babyDetailsAppBarTitle => '아기 정보 입력';

  @override
  String get babyDetailsAppBarSubtitle => '아기의 성장 여정을 맞춤 설정하세요';

  @override
  String get babyDetailsNameLabel => '아기 이름 (선택)';

  @override
  String get babyDetailsNameHint => '예: 밀라';

  @override
  String get babyDetailsBirthDateLabel => '생년월일';

  @override
  String get babyDetailsSelectDatePlaceholder => '날짜 선택';

  @override
  String get babyDetailsGenderLabel => '성별';

  @override
  String get babyDetailsGenderBoy => '남아';

  @override
  String get babyDetailsGenderGirl => '여아';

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
  String get babyDetailsDimensionsLabel => '신체 정보';

  @override
  String get babyDetailsOptionalTag => '(선택)';

  @override
  String get babyDetailsHeightLabel => '키';

  @override
  String get babyDetailsWeightLabel => '몸무게';

  @override
  String get babyDetailsHeadCircumferenceLabel => '머리둘레';

  @override
  String get babyDetailsUnitCm => 'cm';

  @override
  String get babyDetailsUnitKg => 'kg';

  @override
  String get babyDetailsUnitLbs => 'lbs';

  @override
  String get babyDetailsDimensionPlaceholder => '--';

  @override
  String get babyDetailsSaveButton => '정보 저장';

  @override
  String get babyDetailsSkipButton => '나중에 하기';

  @override
  String get languageChooseYourLanguageTitle => '언어 선택';

  @override
  String get languageChangeAnytimeInSettings => '설정에서 언제든 변경할 수 있습니다.';

  @override
  String get languageSearchHint => '언어 검색';

  @override
  String get languageNoLanguagesFound => '언어를 찾을 수 없습니다.';

  @override
  String get languageTrySearchingDifferentKeywords => '다른 키워드로 검색해 보세요.';

  @override
  String get languageRecommendedSectionTitle => '추천';

  @override
  String get languageIndianLanguagesSectionTitle => '인도 언어';

  @override
  String languageCountLanguages(int count) {
    return '$count개 언어';
  }

  @override
  String get languageCountryLanguagesSectionTitle => '국가별 언어';

  @override
  String languageCountCountries(int count) {
    return '$count개 국가';
  }

  @override
  String get languageShowLess => '간략히 보기';

  @override
  String languageMoreLanguagesCount(int count) {
    return '+$count개 언어 더 보기';
  }

  @override
  String get languageIndianLanguagesLabel => '인도 언어';

  @override
  String languageMoreCountriesCount(int count) {
    return '+$count개 국가 더 보기';
  }

  @override
  String get languageCountryLanguagesLabel => '국가별 언어';

  @override
  String get languageContinueButton => '계속';

  @override
  String get languageMoreIndianLanguagesDialogTitle => '더 많은 인도 언어';

  @override
  String get languageMoreIndianLanguagesDialogBody => '추가 언어는 곧 지원될 예정입니다!';

  @override
  String get languageMoreCountriesDialogTitle => '더 많은 국가';

  @override
  String get languageMoreCountriesDialogBody => '추가 국가 지원은 곧 업데이트될 예정입니다!';

  @override
  String get languageOkButton => '확인';

  @override
  String get adminTabDashboard => '대시보드';

  @override
  String get adminTabUsers => '사용자';

  @override
  String get adminTabMessages => '메시지';

  @override
  String get adminTabPrompts => '프롬프트';

  @override
  String get adminTabSamples => '샘플';

  @override
  String get adminTabTools => '도구';

  @override
  String get adminPanelTitle => '관리자 패널';

  @override
  String get adminNoAccessTitle => '접근 권한 없음';

  @override
  String get adminAccessRequiredBody => '관리자 권한이 필요합니다.';

  @override
  String get adminStatTotalUsers => '총 사용자';

  @override
  String get adminStatActiveUsers => '활성 사용자';

  @override
  String get adminStatMessages => '메시지';

  @override
  String get adminStatCryAnalyses => '울음 분석';

  @override
  String get adminStatPrompts => '프롬프트';

  @override
  String get adminStatCrySamples => '울음 샘플';

  @override
  String get adminDashboardHeading => '관리자 대시보드';

  @override
  String get adminPlatformOverviewSubtitle => 'One Baby 플랫폼 개요';

  @override
  String get adminPlatformStatsHeading => '플랫폼 통계';

  @override
  String get adminSearchUsersHint => '사용자 검색...';

  @override
  String get adminFilterAll => '전체';

  @override
  String get adminFilterAdmins => '관리자';

  @override
  String get adminFilterUsers => '사용자';

  @override
  String get adminFilterBanned => '차단됨';

  @override
  String get adminNoUsersFound => '사용자를 찾을 수 없습니다.';

  @override
  String adminErrorWithMessage(String message) {
    return '오류: $message';
  }

  @override
  String get adminDeleteUserTitle => '사용자 삭제';

  @override
  String adminDeleteUserBody(String name) {
    return '$name님을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get adminCancelButton => '취소';

  @override
  String get adminDeleteButton => '삭제';

  @override
  String get adminUnknownLabel => '알 수 없음';

  @override
  String get adminBadgeAdmin => '관리자';

  @override
  String get adminBadgeBanned => '차단됨';

  @override
  String get adminMakeAdminAction => '관리자 지정';

  @override
  String get adminRemoveAdminAction => '관리자 해제';

  @override
  String get adminUnbanUserAction => '차단 해제';

  @override
  String get adminBanUserAction => '사용자 차단';

  @override
  String adminSelectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String adminMessagesCount(int count) {
    return '$count개의 메시지';
  }

  @override
  String get adminSelectAction => '선택';

  @override
  String get adminNoMessages => '메시지 없음';

  @override
  String get adminDeleteMessageTitle => '메시지 삭제';

  @override
  String get adminDeleteMessageBody => '이 메시지를 삭제하시겠습니까? 되돌릴 수 없습니다.';

  @override
  String get adminDeleteMessagesTitle => '메시지 삭제';

  @override
  String adminDeleteMessagesBody(int count) {
    return '$count개의 메시지를 삭제하시겠습니까?';
  }

  @override
  String get adminBadgeAi => 'AI';

  @override
  String get adminBadgeUser => '사용자';

  @override
  String adminPromptsCount(int count) {
    return '$count개의 프롬프트';
  }

  @override
  String get adminNewButton => '새로 만들기';

  @override
  String get adminNoPrompts => '프롬프트 없음';

  @override
  String get adminEditPromptTitle => '프롬프트 수정';

  @override
  String get adminNewPromptTitle => '새 프롬프트';

  @override
  String get adminNameFieldLabel => '이름';

  @override
  String get adminContentFieldLabel => '내용';

  @override
  String get adminSaveButton => '저장';

  @override
  String get adminDeletePromptTitle => '프롬프트 삭제';

  @override
  String adminDeletePromptBody(String name) {
    return '\"$name\"을(를) 삭제하시겠습니까?';
  }

  @override
  String get adminThisPromptFallback => '이 프롬프트';

  @override
  String get adminUntitledLabel => '제목 없음';

  @override
  String get adminBadgeActive => '활성';

  @override
  String adminSamplesCount(int count) {
    return '$count개의 샘플';
  }

  @override
  String get adminNoCrySamples => '울음 샘플 없음';

  @override
  String get adminEditSampleTitle => '샘플 수정';

  @override
  String get adminNewCrySampleTitle => '새 울음 샘플';

  @override
  String get adminLabelFieldHint => '라벨 (예: 배고픔)';

  @override
  String get adminAudioUrlFieldLabel => '오디오 URL';

  @override
  String get adminNotesFieldLabel => '메모';

  @override
  String get adminDeleteSampleTitle => '샘플 삭제';

  @override
  String adminDeleteSampleBody(String label) {
    return '\"$label\"을(를) 삭제하시겠습니까?';
  }

  @override
  String get adminThisSampleFallback => '이 샘플';

  @override
  String get adminToggleToolVisibilityBody => '모든 사용자에 대한 도구 표시 여부 전환';

  @override
  String get adminHiddenToolsSaved => '숨겨진 도구 설정이 저장되었습니다.';

  @override
  String adminSaveHiddenToolsFailed(String message) {
    return '설정 저장 실패: $message';
  }

  @override
  String get adminDefaultToolCryAnalyzer => '울음 분석기';

  @override
  String get adminDefaultToolSleepTracker => '수면 기록';

  @override
  String get adminDefaultToolDailyTracker => '일일 기록';

  @override
  String get adminDefaultToolVaccination => '예방접종';

  @override
  String get adminDefaultToolReminders => '알림';

  @override
  String get adminDefaultToolMemories => '추억 기록';

  @override
  String get adminDefaultToolCommunity => '커뮤니티';

  @override
  String get adminDefaultToolSoothingSounds => '수면 음악';

  @override
  String get adminDefaultToolTipsAdvice => '육아 팁';

  @override
  String get adminDefaultToolWaterTracker => '수분 섭취 기록';

  @override
  String get notificationsScreenTitle => '알림';

  @override
  String get notificationsTimeJustNow => '방금';

  @override
  String notificationsTimeMinutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String notificationsTimeHoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String get notificationsTimeYesterday => '어제';

  @override
  String notificationsTimeDaysAgo(int days) {
    return '$days일 전';
  }

  @override
  String notificationsTimeWeeksAgo(int weeks) {
    return '$weeks주 전';
  }

  @override
  String get notificationsEmptyTitle => '알림이 없습니다.';

  @override
  String get notificationsEmptyBody =>
      '모두 확인하셨습니다! 알림, 성장 발달, 유용한 팁이 있으면 알려드릴게요.';

  @override
  String get notificationsSetReminderButton => '알림 설정';

  @override
  String get notificationsErrorTitle => '알림을 불러올 수 없습니다.';

  @override
  String get notificationsErrorBody => '연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get notificationsTryAgainButton => '다시 시도';

  @override
  String get communityScreenTitle => '커뮤니티';

  @override
  String get communityCategoryZeroToThreeMonths => '0–3개월';

  @override
  String get communityCategoryThreeToSixMonths => '3–6개월';

  @override
  String get communityCategorySixToTwelveMonths => '6–12개월';

  @override
  String get communityCategorySleep => '수면';

  @override
  String get communityLoadError => '커뮤니티를 불러올 수 없습니다.';

  @override
  String get communityComposerHint => '내용을 입력하세요...';

  @override
  String get communityPostFailed => '게시 실패 — 다시 시도하세요.';

  @override
  String get communityHideReplies => '답글 숨기기';

  @override
  String communityViewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '답글 $count개 더 보기',
      one: '답글 1개 더 보기',
    );
    return '$_temp0';
  }

  @override
  String get communityAnonymousName => '부모';

  @override
  String get communityMenuDelete => '게시물 삭제';

  @override
  String get communityMenuReport => '게시물 신고';

  @override
  String get communityMenuBlock => '이 사용자 차단';

  @override
  String get communityDeleteConfirmTitle => '이 게시물을 삭제할까요?';

  @override
  String get communityReportedToast => '신고해 주셔서 감사합니다. 이 게시물을 검토하겠습니다.';

  @override
  String get communityBlockedToast => '이제 이 사용자의 게시물이 표시되지 않습니다.';

  @override
  String get communityRulesTitle => '커뮤니티 규칙';

  @override
  String get communityRulesBody =>
      '이곳은 부모님들을 위한 따뜻하고 서로 돕는 공간입니다. 게시물을 올리면 모욕적, 혐오적, 성적이거나 괴롭히는 내용 또는 스팸을 공유하지 않는 데 동의하는 것입니다. 규칙을 어긴 게시물은 삭제되며, 규칙을 어긴 사람을 신고하거나 차단할 수 있습니다.';

  @override
  String get communityRulesAgree => '동의합니다';

  @override
  String get communityPostRejected =>
      '게시물에 이곳에서 허용되지 않는 표현이 포함되어 있습니다. 수정한 후 다시 시도해 주세요.';

  @override
  String get communityRetryButton => '다시 시도';

  @override
  String get communityEmptyState => '아직 게시물이 없습니다. 먼저 인사해 보세요!';

  @override
  String get searchScreenHint => '도구, 팁, 화면 검색...';

  @override
  String get searchEmptyStateTitle => '무엇을 찾으시나요?';

  @override
  String get searchEmptyStateSubtitle => '도구, 화면, 유용한 육아 팁을 한곳에서 검색하세요.';

  @override
  String get searchSuggestionSleep => '수면';

  @override
  String get searchSuggestionFeed => '수유';

  @override
  String get searchSuggestionCry => '울음';

  @override
  String get searchSuggestionVaccine => '예방접종';

  @override
  String get searchSuggestionSounds => '음악';

  @override
  String get searchSuggestionTips => '팁';

  @override
  String searchNoResultsForQuery(String query) {
    return '\"$query\"에 대한 결과가 없습니다.';
  }

  @override
  String get searchNoResultsHint => '다른 키워드로 검색하거나 전체 도구를 둘러보세요.';

  @override
  String get searchBrowseAllToolsButton => '전체 도구 보기';

  @override
  String get searchItemCryAnalyzerTitle => '울음 분석기';

  @override
  String get searchItemCryAnalyzerSubtitle => '아기 울음의 의미 파악';

  @override
  String get searchItemSleepTrackerTitle => '수면 기록';

  @override
  String get searchItemSleepTrackerSubtitle => '수면 세션 기록 및 모니터링';

  @override
  String get searchItemSleepAnalysisTitle => '수면 분석';

  @override
  String get searchItemSleepAnalysisSubtitle => '수면 데이터 차트 및 통찰';

  @override
  String get searchItemSleepPredictionTitle => '수면 예측';

  @override
  String get searchItemSleepPredictionSubtitle => 'AI 기반 다음 수면 시간 예측';

  @override
  String get searchItemFeedTrackerTitle => '수유 기록';

  @override
  String get searchItemFeedTrackerSubtitle => '젖병, 이유식, 수분 섭취 기록';

  @override
  String get searchItemBreastfeedingTitle => '모유 수유';

  @override
  String get searchItemBreastfeedingSubtitle => '수유 시간 및 기록';

  @override
  String get searchItemWaterTrackerTitle => '수분 섭취 기록';

  @override
  String get searchItemWaterTrackerSubtitle => '일일 수분 섭취 모니터링';

  @override
  String get searchItemVaccinationTitle => '예방접종';

  @override
  String get searchItemVaccinationSubtitle => '접종 일정 및 기록';

  @override
  String get searchItemDietChartTitle => '이유식 식단표';

  @override
  String get searchItemDietChartSubtitle => '월령별 이유식 도입';

  @override
  String get searchItemMemoriesTitle => '추억 기록';

  @override
  String get searchItemMemoriesSubtitle => '소중한 순간 포착';

  @override
  String get searchItemSoundsTitle => '수면 음악';

  @override
  String get searchItemSoundsSubtitle => '아기를 위한 백색 소음과 자장가';

  @override
  String get searchItemTipsHelpTitle => '육아 팁';

  @override
  String get searchItemTipsHelpSubtitle => '월령별 근거 기반 육아 정보';

  @override
  String get searchItemMythBustersTitle => '육아 상식 바로잡기';

  @override
  String get searchItemMythBustersSubtitle => '잘못된 육아 상식 바로잡기';

  @override
  String get searchItemHelpfulVideosTitle => '유용한 영상';

  @override
  String get searchItemHelpfulVideosSubtitle => '수유, 수면 등 관련 영상';

  @override
  String get searchItemReassuranceTitle => '부모님 응원';

  @override
  String get searchItemReassuranceSubtitle => '초보 부모를 위한 격려';

  @override
  String get searchItemCommunityTitle => '커뮤니티';

  @override
  String get searchItemCommunitySubtitle => '다른 부모들과 소통';

  @override
  String get searchItemRemindersTitle => '알림 설정';

  @override
  String get searchItemRemindersSubtitle => '수유 및 약 복용 알림';

  @override
  String get searchItemHealthRecordsTitle => '건강 기록';

  @override
  String get searchItemHealthRecordsSubtitle => '아기 건강 기록 관리';

  @override
  String get searchItemMilestonesTitle => '성장 발달';

  @override
  String get searchItemMilestonesSubtitle => '아기의 작은 성장 축하';

  @override
  String get searchItemProfileTitle => '프로필';

  @override
  String get searchItemProfileSubtitle => '계정 설정 확인 및 수정';

  @override
  String get searchItemNotificationsTitle => '알림';

  @override
  String get searchItemNotificationsSubtitle => '최근 앱 알림 확인';

  @override
  String get ehrCategoryAll => '전체';

  @override
  String get ehrCategoryDoctorVisit => '병원 방문';

  @override
  String get ehrCategoryPrescription => '처방전';

  @override
  String get ehrCategoryAllergy => '알레르기';

  @override
  String get ehrCategoryLabResults => '검사 결과';

  @override
  String get ehrScreenTitle => '건강 기록';

  @override
  String get ehrScreenSubtitle => '건강 정보를 안전하게 관리하세요';

  @override
  String get ehrAddButton => '추가';

  @override
  String get ehrDataProtectedBanner => '데이터는 안전하게 암호화됩니다.';

  @override
  String get ehrPrivacyFooterTitle => '개인정보 보호가 최우선입니다';

  @override
  String get ehrPrivacyFooterBody => '업계 표준 암호화를 사용하여 건강 정보를 안전하게 보호합니다.';

  @override
  String get ehrDeleteRecordTitle => '기록을 삭제할까요?';

  @override
  String ehrDeleteRecordBody(String title) {
    return '\"$title\"을(를) 삭제하시겠습니까? 되돌릴 수 없습니다.';
  }

  @override
  String get ehrDeleteButton => '삭제';

  @override
  String get ehrAttachmentFallback => '첨부 파일';

  @override
  String get ehrDownloadDialogTitle => 'Save attachment';

  @override
  String get ehrDownloadSuccess => 'Attachment saved';

  @override
  String get ehrDownloadFailed =>
      'Could not save the attachment. Please try again.';

  @override
  String get ehrNoMatchingRecordsTitle => '일치하는 기록 없음';

  @override
  String get ehrNoRecordsYetTitle => '건강 기록 없음';

  @override
  String get ehrTryDifferentFilterBody => '다른 카테고리 필터를 선택해 보세요.';

  @override
  String get ehrEmptyStateBody => '병원 방문, 처방전, 알레르기, 검사 결과를 추가하여 진료 시 활용하세요.';

  @override
  String get ehrAddFirstRecordButton => '첫 기록 추가';

  @override
  String get ehrGalleryPermissionError => '갤러리를 열 수 없습니다 — 권한을 확인하세요.';

  @override
  String get ehrFileTooLargeError => '파일이 너무 큽니다 — 최대 5MB';

  @override
  String get ehrPickDocumentError => '문서를 선택할 수 없습니다.';

  @override
  String get ehrTitleRequiredError => '제목을 추가하세요.';

  @override
  String ehrAttachmentRequiredError(String category) {
    return '$category에 대한 문서나 사진을 첨부하세요.';
  }

  @override
  String get ehrNewRecordTitle => '새 건강 기록';

  @override
  String get ehrEditRecordTitle => '기록 수정';

  @override
  String get ehrTitleFieldLabel => '제목';

  @override
  String get ehrTitleFieldHint => '예: 소아과 검진';

  @override
  String get ehrCategoryFieldLabel => '카테고리';

  @override
  String get ehrDateFieldLabel => '날짜';

  @override
  String get ehrDetailsFieldLabel => '상세 내용';

  @override
  String get ehrDetailsFieldHint => '메모, 용량, 의사 이름 등';

  @override
  String get ehrAttachmentRequiredLabel => '첨부 파일 (필수)';

  @override
  String get ehrAttachmentOptionalLabel => '첨부 파일 (선택)';

  @override
  String get ehrAttachedFileFallback => '첨부된 파일';

  @override
  String get ehrPhotoButton => '사진';

  @override
  String get ehrDocumentButton => '문서';

  @override
  String get cryAnalyzerAppBarSubtitle => '울음소리를 녹음하고 AI 분석을 받으세요.';

  @override
  String get cryAnalyzerConsentTitle => 'AI 울음 분석';

  @override
  String get cryAnalyzerConsentBody =>
      '짧은 오디오 클립을 녹음하여 보안 서버로 전송하고, OpenAI를 통해 분석합니다.\n\n• 오디오는 메모리에서 처리되며 저장되지 않습니다.\n• 결과(예: \"배고픔\")만 기록에 남습니다.\n• 기록은 언제든 삭제할 수 있습니다.';

  @override
  String get cryAnalyzerConsentCancelButton => '취소';

  @override
  String get cryAnalyzerConsentContinueButton => '계속';

  @override
  String get cryAnalyzerFeedLoggedConfirmation => '수유 기록됨 ✓';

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
  String get cryStepsHungry1 => '평소처럼 모유나 분유를 먹여 주세요.';

  @override
  String get cryStepsHungry2 => '입으로 젖을 찾거나 손을 빠는 등 배고픔 신호를 살펴보세요.';

  @override
  String get cryStepsHungry3 => '수유 중간과 끝에 트림을 시켜 주세요.';

  @override
  String get cryStepsSleepy1 => '조명을 어둡게 하고 방을 조용하고 편안하게 해 주세요.';

  @override
  String get cryStepsSleepy2 => '아기를 꼭 안고 부드럽게 흔들어 주세요.';

  @override
  String get cryStepsSleepy3 => '아기가 졸려 하지만 아직 깨어 있을 때 똑바로 눕혀 주세요.';

  @override
  String get cryStepsPain1 => '기저귀를 확인하고 젖었거나 더러우면 갈아 주세요.';

  @override
  String get cryStepsPain2 => '아기를 세워 안아 트림을 시키거나 배를 부드럽게 문질러 주세요.';

  @override
  String get cryStepsPain3 => '너무 덥거나 춥지 않은지, 옷이 꽉 끼지 않는지 확인하세요.';

  @override
  String get cryStepsAttention1 => '아기를 안아 올려 가까이 안아 주세요.';

  @override
  String get cryStepsAttention2 => '부드럽게 말을 걸거나 노래하며 다정하게 눈을 맞춰 주세요.';

  @override
  String get cryStepsAttention3 => '주변이 복잡하거나 시끄러우면 더 조용한 방으로 옮겨 주세요.';

  @override
  String get cryStepsUncertain1 => '아기를 가까이 안고 부드럽게 달래 주세요.';

  @override
  String get cryStepsUncertain2 => '기저귀, 마지막 수유, 체온 등 기본적인 것을 확인하세요.';

  @override
  String get cryStepsUncertain3 => '울음이 평소와 달리 들리면 소아과 의사에게 전화하세요.';

  @override
  String get cryAnalyzerClipTooLargeError =>
      'That recording was too large to upload. Please try a shorter clip.';

  @override
  String get cryAnalyzerServiceUnavailableError =>
      'The analysis service is unavailable right now. Please try again shortly.';

  @override
  String get cryAnalyzerMicPermissionOffError =>
      '마이크 권한이 꺼져 있습니다. 설정에서 활성화하세요.';

  @override
  String get cryAnalyzerMicPermissionRequiredError => '마이크 권한이 필요합니다.';

  @override
  String get cryAnalyzerCouldNotStartRecordingError =>
      '녹음을 시작할 수 없습니다. 다시 시도하세요.';

  @override
  String get cryAnalyzerRecordingTooShortError =>
      '녹음 시간이 너무 짧습니다. 몇 초 이상 녹음하세요.';

  @override
  String get cryAnalyzerNoCryHeardError =>
      '울음소리가 들리지 않습니다. 아기에게 더 가까이 대고 다시 시도하세요.';

  @override
  String get cryAnalyzerAnalysisFailedError => '분석 중 오류가 발생했습니다. 다시 시도하세요.';

  @override
  String get cryAnalyzerGenericError => '오류가 발생했습니다. 다시 시도하세요.';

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
  String get cryAnalyzerAnalyzingEllipsis => '분석 중...';

  @override
  String get cryAnalyzerTapToRecord => '탭하여 녹음';

  @override
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max) {
    return '$elapsed초 / $max초';
  }

  @override
  String get cryAnalyzerHelpTagline => '아기를 더 잘 이해하도록 도와드립니다.';

  @override
  String get cryAnalyzerFeaturePrivateTitle => '개인정보 보호';

  @override
  String get cryAnalyzerFeaturePrivateSubtitle => '데이터는 안전하게 보호됩니다';

  @override
  String get cryAnalyzerFeatureTrustedTitle => '신뢰할 수 있는';

  @override
  String get cryAnalyzerFeatureTrustedSubtitle => '많은 부모님이 사용 중';

  @override
  String cryAnalyzerAnalysesLeftToday(int count) {
    return '오늘 남은 분석 횟수: $count회';
  }

  @override
  String get cryAnalyzerRecentAnalysesHeading => '최근 분석';

  @override
  String cryAnalyzerConfidenceSurePercent(int percent) {
    return '· $percent% 확신';
  }

  @override
  String get cryAnalyzerResultHmm => '음...';

  @override
  String cryAnalyzerResultBestGuess(String confidenceSuffix) {
    return '예상 결과 $confidenceSuffix';
  }

  @override
  String cryAnalyzerResultBabySeems(String confidenceSuffix) {
    return '아기 상태 $confidenceSuffix';
  }

  @override
  String get cryAnalyzerBestGuessDisclaimer =>
      '분석이 불확실할 수 있습니다. 참고용으로 활용하고 부모님의 직관을 믿으세요.';

  @override
  String cryAnalyzerCouldAlsoBe(String secondLabel) {
    return '다음일 수도 있습니다: $secondLabel';
  }

  @override
  String get cryAnalyzerRedFlagWarning =>
      '울음이 계속되거나 평소와 다르다면 즉시 소아과 의사와 상담하세요.';

  @override
  String get cryAnalyzerRedFlagCallButton => 'Call for help';

  @override
  String get cryAnalyzerCouldNotOpenDialerError =>
      'Couldn\'t open the phone dialer.';

  @override
  String get cryAnalyzerWhatToDoNowHeading => '다음 단계';

  @override
  String get cryAnalyzerLogFeedThatFollowsButton => '수유 기록하기';

  @override
  String get cryAnalyzerStartSleepInTrackerButton => '수면 기록 시작';

  @override
  String get cryAnalyzerFeedbackThanks => '피드백 감사합니다!';

  @override
  String get cryAnalyzerFeedbackWasThisRight => '결과가 정확했나요?';

  @override
  String get cryAnalyzerListenAgainButton => '다시 듣기';

  @override
  String get cryAnalyzerDoneButton => '완료';

  @override
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count) {
    return '참고용이며 의학적 진단이 아닙니다.  ·  오늘 남은 횟수: $count';
  }

  @override
  String get cryAnalyzerGuidanceDisclaimer => '참고용이며 의학적 진단이 아닙니다.';

  @override
  String get cryAnalyzerTryAgainButton => '다시 시도';

  @override
  String get cryAnalyzerOpenSettingsButton => '설정 열기';

  @override
  String get cryAnalyzerTimeAgoJustNow => '방금';

  @override
  String cryAnalyzerTimeAgoMinutes(int minutes) {
    return '$minutes분 전';
  }

  @override
  String cryAnalyzerTimeAgoHours(int hours) {
    return '$hours시간 전';
  }

  @override
  String cryAnalyzerTimeAgoDays(int days) {
    return '$days일 전';
  }

  @override
  String get cryAnalyzerLastFedLabel => '마지막 수유:';

  @override
  String get memoriesScreenTitle => '추억 기록';

  @override
  String get memoriesScreenSubtitle => '모든 작은 순간을 소중히 ⭐';

  @override
  String get memoriesAddMemoryButton => '추억 추가';

  @override
  String get memoriesDeleteConfirmTitle => '추억을 삭제할까요?';

  @override
  String memoriesDeleteConfirmBody(String title) {
    return '\"$title\"을(를) 삭제하시겠습니까? 되돌릴 수 없습니다.';
  }

  @override
  String get memoriesCancelButton => '취소';

  @override
  String get memoriesDeleteButton => '삭제';

  @override
  String get memoriesDeletedToast => '추억이 삭제되었습니다.';

  @override
  String get memoriesDeleteFailedToast => '삭제 실패';

  @override
  String get memoriesSavedToast => '추억이 저장되었습니다!';

  @override
  String get memoriesSaveFailedToast => '저장 실패 — 연결 상태를 확인하세요.';

  @override
  String get memoriesRetryButton => '재시도';

  @override
  String get memoriesNoMemoriesYet => '기록된 추억이 없습니다. 아래를 탭하여 시작하세요!';

  @override
  String get memoriesGalleryPermissionError => '갤러리를 열 수 없습니다 — 권한을 확인하세요.';

  @override
  String get memoriesTakePhoto => '사진 찍기';

  @override
  String get memoriesChooseFromGallery => '갤러리에서 선택';

  @override
  String get memoriesCameraError => '카메라를 열 수 없습니다. 대신 갤러리에서 사진을 선택할 수 있어요.';

  @override
  String get memoriesTitleRequiredError => '제목을 입력하세요.';

  @override
  String get memoriesAddNewMemoryTitle => '새 추억 추가';

  @override
  String get memoriesTapToAddPhoto => '탭하여 사진 추가';

  @override
  String get memoriesPhotoPrivacyNotice => '사진은 계정에 안전하게 저장되며 본인만 볼 수 있습니다.';

  @override
  String get memoriesTitleFieldLabel => '제목 *';

  @override
  String get memoriesTitleFieldHint => '예: 첫 미소, 첫 걸음...';

  @override
  String get memoriesNoteFieldLabel => '메모 (선택)';

  @override
  String get memoriesNoteFieldHint => '특별한 순간을 설명해 주세요...';

  @override
  String get memoriesSaveMemoryButton => '추억 저장';

  @override
  String get memoriesEmptyTitle => '첫 추억을 추가하세요';

  @override
  String get memoriesEmptyBody => '위의 + 버튼을 탭하여\n사진이나 영상을 추가하세요.';

  @override
  String get memoriesFeaturePrivateTitle => '개인정보 보호';

  @override
  String get memoriesFeaturePrivateSubtitle => '본인만 볼 수 있습니다.';

  @override
  String get memoriesFeatureBackupTitle => '자동 백업';

  @override
  String get memoriesFeatureBackupSubtitle => '안전하게 보관됩니다.';

  @override
  String get memoriesFeatureTimelineTitle => '타임라인';

  @override
  String get memoriesFeatureTimelineSubtitle => '아기의 성장을 확인하세요.';

  @override
  String get memoriesSafeFooterTitle => '추억은 안전합니다';

  @override
  String get memoriesSafeFooterBody => '개인정보를 안전하게 보호합니다.';

  @override
  String get userProfileUpdatedSuccess => '프로필이 업데이트되었습니다!';

  @override
  String get userProfileEditTitle => '프로필 수정';

  @override
  String get userProfileTapToChangePhoto => '탭하여 사진 변경';

  @override
  String get userProfileDisplayNameLabel => '이름';

  @override
  String get userProfileYourNameHint => '이름';

  @override
  String get userProfileEmailLabel => '이메일';

  @override
  String get userProfilePhoneLabel => 'Mobile number';

  @override
  String get userProfileSaveChangesButton => '변경 사항 저장';

  @override
  String get userProfileEmptyNameError => '이름을 입력하세요.';

  @override
  String get userProfileSaveFailedError => '저장 실패. 다시 시도하세요.';

  @override
  String get profileSetUpBabyDetailsFirst => '아기 정보를 먼저 설정하세요.';

  @override
  String get profilePhotoUpdated => '사진 업데이트됨';

  @override
  String get profilePhotoUpdateFailed => '사진 업데이트 실패';

  @override
  String get profileMetricWeight => '몸무게';

  @override
  String get profileMetricHeight => '키';

  @override
  String get profileMetricHeadCircumference => '머리둘레';

  @override
  String get profileWeightHint => '예: 5.2';

  @override
  String get profileHeightHint => '예: 62.0';

  @override
  String get profileHeadHint => '예: 40.0';

  @override
  String profileUpdateMetricTitle(String metric) {
    return '$metric 업데이트';
  }

  @override
  String get profileSignOutTitle => '로그아웃';

  @override
  String get profileSignOutConfirmBody => '정말 로그아웃하시겠습니까?';

  @override
  String get profileSignOutButton => '로그아웃';

  @override
  String get profileWeightLabel => '몸무게';

  @override
  String get profileHeightLabel => '키';

  @override
  String get profileHeadCircLabel => '머리둘레';

  @override
  String get profileEditBabyDetails => '아기 정보 수정';

  @override
  String get profileEditBabyDetailsSubtitle => '이름, 생일, 신체 정보';

  @override
  String get profileNotifications => '알림';

  @override
  String get profileNotificationsSubtitle => '알림 및 소리 설정';

  @override
  String get profileLanguage => '언어';

  @override
  String get profileLanguageSubtitle => '한국어';

  @override
  String get profileSettings => '설정';

  @override
  String get profileSettingsSubtitle => '일반 환경 설정';

  @override
  String get addReminderScreenTitle => '알림 추가';

  @override
  String get addReminderScreenSubtitle => '어떤 알림을 추가할까요?';

  @override
  String get addReminderCategoryMedicineTitle => '약 복용';

  @override
  String get addReminderCategoryMedicineSubtitle => '약 복용 알림 설정';

  @override
  String get addReminderCategoryFeedTitle => '수유';

  @override
  String get addReminderCategoryFeedSubtitle => '수유 알림 설정';

  @override
  String get addReminderCategorySleepTitle => '수면';

  @override
  String get addReminderCategorySleepSubtitle => '수면 시간 알림 설정';

  @override
  String get addReminderCategoryDoctorTitle => '병원 방문';

  @override
  String get addReminderCategoryDoctorSubtitle => '병원 방문 알림 설정';

  @override
  String get addReminderCategoryCustomTitle => '기타';

  @override
  String get addReminderCategoryCustomSubtitle => '맞춤 알림 생성';

  @override
  String get addReminderCategoryCustomDialogTitle => '맞춤 알림';

  @override
  String get addReminderDialogTitle => '알림 추가';

  @override
  String get addReminderScheduleTitleLabel => '알림 제목';

  @override
  String get addReminderTitleRequiredError => '제목은 필수입니다.';

  @override
  String get addReminderDateLabel => '날짜';

  @override
  String get addReminderTimeLabel => '시간';

  @override
  String get addReminderCustomNoteLabel => '메모 (선택)';

  @override
  String get addReminderCustomNoteHint => '예: 식후에 약 먹이기';

  @override
  String get addReminderRepeatLabel => '반복';

  @override
  String get addReminderRepeatScheduleLabel => '반복 일정';

  @override
  String get addReminderRepeatTypeLabel => '반복 유형';

  @override
  String get addReminderRepeatNever => '안 함';

  @override
  String get addReminderRepeatDaily => '매일';

  @override
  String get addReminderRepeatWeekly => '매주';

  @override
  String get addReminderRepeatMonthly => '매월';

  @override
  String get addReminderSaveButton => '알림 저장';

  @override
  String get addReminderPastTimeError => '지난 시간입니다. 미래의 시간을 선택하세요.';

  @override
  String get addReminderSavedMessage => '알림이 저장되었습니다.';

  @override
  String get addReminderSaveFailedError => '저장 실패 — 연결 상태를 확인하세요.';

  @override
  String get settingsScreenTitle => '설정';

  @override
  String get settingsAppBarSubtitle => '레이아웃, 환경 설정 및 계정 관리.';

  @override
  String get settingsSectionAppearance => '테마';

  @override
  String get settingsDarkModeLabel => '다크 모드';

  @override
  String get settingsDarkModeSubtitle => '어두운 환경에서 눈의 피로를 줄입니다.';

  @override
  String get settingsDarkModeOnToast => '다크 모드 켜짐';

  @override
  String get settingsDarkModeOffToast => '다크 모드 꺼짐';

  @override
  String get settingsSectionLanguageRegion => '언어 및 지역';

  @override
  String get settingsAppLanguageLabel => '앱 언어';

  @override
  String get settingsAppLanguageSubtitle => '언어 및 지역 형식을 변경합니다.';

  @override
  String get settingsSectionPreferences => '환경 설정';

  @override
  String get settingsNotificationsLabel => '알림';

  @override
  String get settingsNotificationsSubtitle => '성장 발달 및 업데이트 알림.';

  @override
  String get settingsMetricUnitsLabel => '단위 설정';

  @override
  String get settingsMetricUnitsSubtitle => '단위를 (kg / cm)로 표시합니다.';

  @override
  String get settingsSectionAboutApp => '앱 정보';

  @override
  String get settingsAppVersionLabel => '앱 버전';

  @override
  String get settingsAppVersionSubtitle => '현재 빌드 버전.';

  @override
  String get settingsAppVersionFallback => 'v1.0.0';

  @override
  String get settingsPrivacyPolicyLabel => '개인정보 처리방침';

  @override
  String get settingsPrivacyPolicySubtitle => '데이터 처리 방식 안내.';

  @override
  String get settingsTermsOfUseLabel => '이용 약관';

  @override
  String get settingsTermsOfUseSubtitle => '서비스 이용 동의.';

  @override
  String get settingsSectionDangerZone => '위험 구역';

  @override
  String get settingsLogoutLabel => '로그아웃';

  @override
  String get settingsLogoutSubtitle => '이 기기에서 로그아웃합니다.';

  @override
  String get settingsDeleteAccountLabel => '계정 삭제';

  @override
  String get settingsDeleteAccountSubtitle => '계정 및 모든 기록을 영구 삭제합니다.';

  @override
  String settingsCouldNotOpenUrl(String url) {
    return '$url을(를) 열 수 없습니다.';
  }

  @override
  String get settingsLogoutDialogTitle => '로그아웃';

  @override
  String get settingsLogoutDialogBody => '정말 로그아웃하시겠습니까?';

  @override
  String get settingsLogoutButton => '로그아웃';

  @override
  String get settingsCancelButton => '취소';

  @override
  String get settingsDeleteAccountDialogTitle => '계정 삭제';

  @override
  String get settingsDeleteAccountDialogBody =>
      '계정과 모든 데이터가 영구 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get settingsDeleteButton => '삭제';

  @override
  String get settingsDeleteAccountFailedError => '삭제 실패. 다시 시도하세요.';

  @override
  String get settingsConfirmPasswordDialogTitle => '비밀번호 확인';

  @override
  String get settingsWrongPasswordError => '비밀번호가 틀렸습니다.';

  @override
  String get settingsConfirmPasswordBody => '계정을 삭제하려면 비밀번호를 입력하세요.';

  @override
  String get settingsPasswordFieldHint => '비밀번호';

  @override
  String get settingsOptionsLabel => '옵션';

  @override
  String get logsScreenTitle => '기록';

  @override
  String get logsScreenSubtitle => '아기의 모든 일일 기록';

  @override
  String get logsCalendarTab => '달력';

  @override
  String get logsWeeklyTab => '주간';

  @override
  String get logsSummaryFeeding => '수유';

  @override
  String get logsSummaryMore => '기타';

  @override
  String logsPerDaySuffix(String value) {
    return '$value/일';
  }

  @override
  String logsPerDayDurationSuffix(String hours, String minutes) {
    return '$hours시간 $minutes분/일';
  }

  @override
  String get logsDailyLogsHeading => '일일 기록';

  @override
  String get logsSevenDaysLabel => '7일';

  @override
  String get logsTodayBadge => '오늘';

  @override
  String get logsAmLabel => '오전';

  @override
  String get logsPmLabel => '오후';

  @override
  String get logsKindDiaperChange => '기저귀 교체';

  @override
  String get logsKindFeedingBottle => '수유 (젖병)';

  @override
  String get logsKindSolidFood => '이유식';

  @override
  String get logsKindBreastfeedingLeft => '모유 수유 (L)';

  @override
  String get logsKindBreastfeedingRight => '모유 수유 (R)';

  @override
  String get logsEditFailedError => '기록을 업데이트하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get logsEditSavedMessage => '시간이 업데이트되었습니다';

  @override
  String get logsDeleteConfirmTitle => '이 기록을 삭제할까요?';

  @override
  String get logsDeleteConfirmBody => '이 기록은 영구히 삭제되며 되돌릴 수 없습니다.';

  @override
  String get logsDeleteConfirmAction => '삭제';

  @override
  String get logsDeleteFailedError => '기록을 삭제하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get logsKindGrowth => '성장';

  @override
  String get logsKindGeneric => '기록';

  @override
  String logsVolumeMl(num ml) {
    return '$ml ml';
  }

  @override
  String logsDurationHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String logsDurationMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get logsAddNewLogButton => '새 기록 추가';

  @override
  String get logsEmptyStateForDay => '이 날의 기록이 없습니다.';

  @override
  String get sleepTrackerTitle => '수면 기록';

  @override
  String get sleepTrackerHeaderSubtitle => '아기의 수면 시간을\n기록하고 모니터링하세요.';

  @override
  String sleepTrackerStartedAt(String time) {
    return '$time에 시작됨';
  }

  @override
  String get sleepTrackerSavingEllipsis => '저장 중...';

  @override
  String get sleepTrackerStopTracking => '기록 중지';

  @override
  String get sleepTrackerStartLogging => '수면 기록 시작';

  @override
  String sleepTrackerLoggedMinutes(int minutes) {
    return '수면 기록: $minutes분';
  }

  @override
  String get sleepTrackerSaveFailed => '저장 실패 — 연결 상태를 확인하세요.';

  @override
  String get sleepTrackerTotalTrackedToday => '오늘 총 수면 시간';

  @override
  String sleepTrackerLogsCount(int count) {
    return '$count개의 기록';
  }

  @override
  String get sleepTrackerTodaysHistory => '오늘의 수면 기록';

  @override
  String get sleepTrackerNoEntriesToday => '오늘 기록된 수면이 없습니다.';

  @override
  String get sleepTrackerErrorLoadingData => '데이터 로드 오류';

  @override
  String get sleepAnalysisTitle => '수면 분석';

  @override
  String get sleepAnalysisSubtitle => '아기의 수면 패턴 추적';

  @override
  String get sleepAnalysisEmptyTitle => '수면 데이터 없음';

  @override
  String get sleepAnalysisEmptySubtitle => '수면 기록을 남겨 패턴을 확인하세요.';

  @override
  String get sleepAnalysisPerDayTitle => '일일 수면';

  @override
  String get sleepAnalysisLast7Days => '최근 7일';

  @override
  String get sleepAnalysisDailyBreakdownTitle => '일일 상세';

  @override
  String get sleepAnalysisTrackPatternsSubtitle => '수면 패턴 추적';

  @override
  String get sleepAnalysisAvgPerDayLabel => '평균/일';

  @override
  String get sleepAnalysisTotalNapsLabel => '총 낮잠 횟수';

  @override
  String get sleepAnalysisLongestLabel => '최장 수면';

  @override
  String get sleepAnalysisTodayLabel => '오늘';

  @override
  String sleepAnalysisNapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '낮잠 $count번',
      one: '낮잠 1번',
    );
    return '$_temp0';
  }

  @override
  String get remindersSyncErrorTitle => '동기화된 알림 없음';

  @override
  String get remindersSyncErrorBody => '+를 탭하여 알림을 추가하세요.';

  @override
  String get remindersRetryButton => '재시도';

  @override
  String get remindersAddReminderButton => '알림 추가';

  @override
  String get remindersNextReminderLabel => '다음 알림';

  @override
  String get remindersCouldNotMarkDone => '완료 표시 실패';

  @override
  String get remindersDoneButton => '완료';

  @override
  String get remindersTodaySectionTitle => '오늘';

  @override
  String get remindersEmptyStateTitle => '알림 없음';

  @override
  String get remindersEmptyStateBody => '수유, 수면, 약, 병원 방문 알림을 추가하세요.';

  @override
  String get remindersAddFirstReminderButton => '첫 알림 추가';

  @override
  String get remindersCouldNotUpdate => '업데이트 실패';

  @override
  String get remindersUpcomingScheduleHeading => '예정된 일정';

  @override
  String get remindersCompletedTasksHeading => '완료된 작업';

  @override
  String get remindersDeleteDialogTitle => '알림을 삭제할까요?';

  @override
  String get remindersDeleteButton => '삭제';

  @override
  String reminderTimeTodayAt(String time) {
    return '오늘 • $time';
  }

  @override
  String reminderTimeTomorrowAt(String time) {
    return '내일 • $time';
  }

  @override
  String reminderTimeDateAt(String date, String time) {
    return '$date • $time';
  }

  @override
  String get dietChartAppBarTitle => '이유식 식단표';

  @override
  String get dietChartAppBarSubtitle => '월령별 건강한 식단';

  @override
  String get dietChartStage0To4Label => '0–4개월';

  @override
  String get dietChartStage0To4Title => '모유/분유만';

  @override
  String get dietChartStage0To4Feed1 => '모유 수유 (요청 시)';

  @override
  String get dietChartStage0To4Feed2 => '분유 수유 (요청 시)';

  @override
  String get dietChartStage0To4Feed3 => '24시간 동안 8~12회 수유';

  @override
  String get dietChartStage0To4Tip => '신생아는 위가 작습니다. 자주 수유하는 것이 성장에 좋습니다.';

  @override
  String get dietChartStage4To6Label => '4–6개월';

  @override
  String get dietChartStage4To6Title => '이유식 준비';

  @override
  String get dietChartStage4To6Feed1 => '모유나 분유가 주식';

  @override
  String get dietChartStage4To6Feed2 => '단일 재료 이유식 시작';

  @override
  String get dietChartStage4To6Feed3 => '하루 1~2회 소량 제공';

  @override
  String get dietChartStage4To6AvoidCereals => '준비 전 시리얼';

  @override
  String get dietChartStage4To6AvoidCowMilk => '우유';

  @override
  String get dietChartStage4To6Tip => '목 가누기, 도움받아 앉기, 음식에 관심 보이기 등 신호를 확인하세요.';

  @override
  String get dietChartStage6To8Label => '6–8개월';

  @override
  String get dietChartStage6To8Title => '첫 이유식';

  @override
  String get dietChartStage6To8Feed1 => '으깬 과일과 채소';

  @override
  String get dietChartStage6To8Feed2 => '철분이 풍부한 죽이나 시리얼';

  @override
  String get dietChartStage6To8Feed3 => '모유나 분유 병행';

  @override
  String get dietChartStage6To8Tip => '한 번에 한 가지 음식만 도입하고 3일간 반응을 살피세요.';

  @override
  String get dietChartStage8To12Label => '8–12개월';

  @override
  String get dietChartStage8To12Title => '핑거 푸드';

  @override
  String get dietChartStage8To12Feed1 => '부드러운 핑거 푸드';

  @override
  String get dietChartStage8To12Feed2 => '계란, 요거트, 치즈';

  @override
  String get dietChartStage8To12Feed3 => '간을 하지 않은 가족 식사';

  @override
  String get dietChartStage8To12Tip => '스스로 먹는 연습을 통해 운동 능력을 키워주세요.';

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
  String get dietChartAvoidWater => '물';

  @override
  String get dietChartAvoidJuice => '주스';

  @override
  String get dietChartAvoidSolids => '고형식';

  @override
  String get dietChartAvoidHoney => '꿀';

  @override
  String get dietChartAvoidSalt => '소금';

  @override
  String get dietChartAvoidSugar => '설탕';

  @override
  String get dietChartAvoidWholeNuts => '통견과류';

  @override
  String get dietChartAvoidPopcorn => '팝콘';

  @override
  String get dietChartAvoidWholeGrapes => '통포도';

  @override
  String get dietChartAvoidHardFoods => '딱딱한 음식';

  @override
  String get dietChartMealPlannerTitle => '식단 계획';

  @override
  String get dietChartMealPlannerSubtitle => '식사 및 수유 계획';

  @override
  String get dietChartToggleDaily => '일간';

  @override
  String get dietChartToggleWeekly => '주간';

  @override
  String get dietChartColumnTime => '시간';

  @override
  String get dietChartColumnMeal => '식사';

  @override
  String get dietChartColumnFood => '음식';

  @override
  String get dietChartColumnQuantity => '양';

  @override
  String get dietChartColumnAction => '작업';

  @override
  String get dietChartAddMealButton => '식사 추가';

  @override
  String get dietChartViewFullPlanner => 'View full planner';

  @override
  String get dietChartMealBreakfast => '아침';

  @override
  String get dietChartMealSnack => '간식';

  @override
  String get dietChartMealLunch => '점심';

  @override
  String get dietChartMealDinner => '저녁';

  @override
  String get dietChartFoodBananaPuree => '바나나 퓨레';

  @override
  String get dietChartFoodApplePuree => '사과 퓨레';

  @override
  String get dietChartFoodRiceCereal => '쌀 시리얼';

  @override
  String get dietChartFoodPearPuree => '배 퓨레';

  @override
  String get dietChartFoodMashedVegetables => '으깬 채소';

  @override
  String get dietChartQty2Tbsp => '2큰술';

  @override
  String get dietChartQty3Tbsp => '3큰술';

  @override
  String get dietChartAddMealTitle => '식사 추가';

  @override
  String get dietChartEditMealTitle => '식사 수정';

  @override
  String get dietChartTimeFieldLabel => '시간 (예: 09:00 AM)';

  @override
  String get dietChartMealFieldLabel => '식사 (예: 간식)';

  @override
  String get dietChartFoodFieldLabel => '음식';

  @override
  String get dietChartQuantityFieldLabel => '양';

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
      '색칠된 띠는 WHO 아동 성장 기준(2006)의 15~85백분위수를 보여 줍니다. 대부분의 아기는 이 범위 안에 있습니다. 이 도구는 기록용이며 진단이 아닙니다. 아기의 성장에 대해서는 소아과 의사와 상담하세요.';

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
  String get dietChartDefaultMealName => '식사';

  @override
  String dietChartMealRemovedMessage(String meal, String food) {
    return '$meal 삭제됨 — $food';
  }

  @override
  String get dietChartUndoButton => '실행 취소';

  @override
  String get dietChartNowBadge => '지금';

  @override
  String get dietChartWhatToFeedLabel => '권장 음식';

  @override
  String get dietChartAvoidLabel => '피해야 할 음식';

  @override
  String get dietChartUniqueBabyTitle => '모든 아기는 다릅니다';

  @override
  String get dietChartUniqueBabyBody => '아기의 신호를 따르고 소아과 의사와 상담하세요.';

  @override
  String get soundsAppBarTitle => '수면 음악';

  @override
  String get soundsAppBarSubtitle => '아기를 부드럽게 진정시키세요.';

  @override
  String get soundsTabAllSounds => '전체';

  @override
  String get soundsTabFavorites => '즐겨찾기';

  @override
  String get soundsNoFavoritesYet => '즐겨찾기가 없습니다.';

  @override
  String soundsCouldNotPlay(String name) {
    return '$name을(를) 재생할 수 없습니다.';
  }

  @override
  String get soundsAmbientAudioLabel => '주변 소리';

  @override
  String get soundsSleepTimerLabel => '수면 타이머';

  @override
  String get soundsSleepChipOff => '꺼짐';

  @override
  String soundsSleepChipMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get soundsStopButton => '중지';

  @override
  String get soundNameAbcdSong => 'ABCD 노래';

  @override
  String get soundNameBaaBaaBlackSheep => '바바 블랙쉽';

  @override
  String get soundNameBingo => '빙고';

  @override
  String get soundNameBrahmsLullaby => '브람스 자장가';

  @override
  String get soundNameCalmingRain => '빗소리';

  @override
  String get soundNameHeadShoulders => '머리 어깨 무릎 발';

  @override
  String get soundNameHeartbeat => '심장 박동 소리';

  @override
  String get soundNameHeyDiddle => '헤이 디들';

  @override
  String get soundNameHickoryDickory => '히코리 디코리';

  @override
  String get soundNameHumming => '허밍';

  @override
  String get soundNameHushLittleBaby => '허쉬 리틀 베이비';

  @override
  String get soundNameIAmALittleTeapot => '나는 꼬마 주전자';

  @override
  String get soundNameIfYoureHappy => '우리 모두 다같이 손뼉을';

  @override
  String get soundNameIncyWincySpider => '거미가 줄을 타고 올라갑니다';

  @override
  String get soundNameLowPinkNoise => '낮은 핑크 노이즈';

  @override
  String get soundNameLullaby => '자장가';

  @override
  String get soundNameMaryHadALittleLamb => '메리는 작은 양을 가졌네';

  @override
  String get soundNameOldMacDonald => '올드 맥도날드';

  @override
  String get soundNameOneTwoBuckleMyShoe => '하나 둘 신발 끈을 묶어라';

  @override
  String get soundNamePatACake => '케이크를 구워요';

  @override
  String get soundNamePeaceRelaxRain => '평온한 빗소리';

  @override
  String get soundNameRockABye => '잘 자라 우리 아가';

  @override
  String get soundNameRowRowRowYourBoat => '배를 저어라';

  @override
  String get soundNameSoftBrownNoise => '부드러운 브라운 노이즈';

  @override
  String get soundNameSoftLullabySpanish => '부드러운 자장가 (스페인어)';

  @override
  String get soundNameSoothingOceanWaves => '파도 소리';

  @override
  String get soundNameTheForestIsDreaming => '숲의 꿈';

  @override
  String get soundNameTwinkleTwinkle => '반짝반짝 작은 별';

  @override
  String get soundNameWheelsOnTheBus => '버스 바퀴가 빙글빙글';

  @override
  String get soundNameWhiteNoise => '백색 소음';

  @override
  String get sleepPredictionDiscardedTooShort => '시간이 너무 짧아 기록되지 않았습니다.';

  @override
  String sleepPredictionLoggedMinutes(int minutes) {
    return '수면 기록 · $minutes분';
  }

  @override
  String get sleepPredictionPm => '오후';

  @override
  String get sleepPredictionAm => '오전';

  @override
  String sleepPredictionStartedAt(String time) {
    return '$time에 시작됨';
  }

  @override
  String get sleepPredictionWindowPassed => '시간이 지났습니다 — 지금 재우세요.';

  @override
  String get sleepPredictionSleepingNowLabel => '수면 중';

  @override
  String get sleepPredictionBedtimeLabel => '취침 시간';

  @override
  String get sleepPredictionNextNapLabel => '다음 낮잠';

  @override
  String sleepPredictionMinutesShort(int minutes) {
    return '$minutes분';
  }

  @override
  String sleepPredictionInMinutes(int minutes) {
    return '$minutes분 후';
  }

  @override
  String sleepPredictionBestWindow(String window) {
    return '최적 시간: $window';
  }

  @override
  String get sleepPredictionScheduleTitle => '수면 일정';

  @override
  String get sleepPredictionLearningEllipsis => '학습 중...';

  @override
  String sleepPredictionConfidenceLabel(String confidence) {
    return '$confidence 확신';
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
      '의학적 조언이 아닌 참고 정보입니다. 아기마다 다르므로 아기의 신호를 따르고, 수면에 대한 걱정이 있다면 소아과 의사와 상담하세요.';

  @override
  String get sleepConfidenceHighBadge => '높은 신뢰도';

  @override
  String get sleepConfidenceMediumBadge => '보통 신뢰도';

  @override
  String sleepBannerNapWindow(String start, String end) {
    return '다음 낮잠 시간: $start – $end';
  }

  @override
  String sleepBannerBedtimeWindow(String start, String end) {
    return '취침 시간: $start – $end';
  }

  @override
  String get sleepReminderNapTitle => '곧 낮잠 시간이에요 😴';

  @override
  String get sleepReminderBedtimeTitle => '곧 취침 시간이에요 🌙';

  @override
  String sleepReminderBody(String time) {
    return '아기의 수면 시간이 $time쯤 시작돼요 — 이제 차분하게 준비해 주세요.';
  }

  @override
  String sleepPredictionSleepingEmoji(int minutes) {
    return '수면 중 $minutes분 😴';
  }

  @override
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window) {
    return '$elapsed / $window분 깨어있는 시간 (맞춤)';
  }

  @override
  String sleepPredictionWakeWindow(int elapsed, int window) {
    return '$elapsed / $window분 깨어있는 시간';
  }

  @override
  String get sleepPredictionLastWakeTitle => '마지막 기상';

  @override
  String get sleepPredictionCompletedLabel => '완료';

  @override
  String get sleepPredictionBedtimeTileTitle => '취침 시간';

  @override
  String get sleepPredictionNextNapTileTitle => '다음 낮잠';

  @override
  String get sleepPredictionNowLabel => '지금';

  @override
  String sleepPredictionInMinutesShort(int minutes) {
    return '$minutes분 후';
  }

  @override
  String get sleepPredictionFollowingNapTitle => '다음 낮잠';

  @override
  String get sleepPredictionEstimatedLabel => '예상';

  @override
  String get sleepPredictionAgeNormsTip =>
      '월령별 표준 기준입니다. 3~5일간 기록하면 아기에게 맞춤화됩니다.';

  @override
  String get sleepPredictionWeatherForecastTip =>
      '일기예보처럼 참고하세요. 눈 비비기, 하품 등 졸음 신호를 확인하세요.';

  @override
  String get sleepPredictionAwakeTimeTitle => '깨어있는 시간';

  @override
  String get sleepPredictionAwakeTimerPaused => '수면 중 — 타이머 일시 정지';

  @override
  String sleepPredictionMinOfMin(int elapsed, int window) {
    return '$elapsed분 / $window분';
  }

  @override
  String get sleepPredictionStatusSleepingNow =>
      '아기가 자고 있습니다 — 깨면 아래 중지를 탭하세요.';

  @override
  String get sleepPredictionStatusNoLogYet => '수면을 기록하여 깨어있는 시간 추적을 시작하세요.';

  @override
  String get sleepPredictionStatusOvertired => '시간이 지났습니다 — 아기가 너무 피곤할 수 있습니다.';

  @override
  String get sleepPredictionStatusSleepySoon => '곧 졸려 할 수 있습니다.';

  @override
  String get sleepPredictionStatusComfortablyAwake => '아기가 편안하게 깨어있습니다.';

  @override
  String get sleepPredictionTodaysTimelineTitle => '오늘의 타임라인';

  @override
  String get sleepPredictionNoSleepLoggedToday =>
      '오늘 기록된 수면이 없습니다 — 낮잠을 시작하여 타임라인을 만드세요.';

  @override
  String sleepPredictionNapNumber(int number) {
    return '낮잠 $number';
  }

  @override
  String get sleepPredictionAwakeLabel => '깨어있음';

  @override
  String get sleepPredictionNextNapPredictedLabel => '다음 낮잠 (예상)';

  @override
  String get sleepPredictionWatchForCuesTip =>
      '하품, 눈 비비기, 칭얼거림을 확인하세요. 시계보다 아기의 신호가 중요합니다.';

  @override
  String get sleepPredictionLogMoreNapsTip => '더 많은 낮잠을 기록하여 정확도를 높이세요.';

  @override
  String get sleepPredictionLogASleepButton => '수면 기록';

  @override
  String sleepPredictionTapToStopAndLog(int minutes) {
    return '수면 중 $minutes분 — 탭하여 중지 및 기록';
  }

  @override
  String get sleepPredictionStartSleepNow => '지금 수면 시작';

  @override
  String get sleepPredictionSomethingWentWrong => '오류가 발생했습니다.';

  @override
  String get bfScreenTitle => '모유 수유';

  @override
  String get bfSessionInProgress => '수유 중...';

  @override
  String get bfTrackNursingSessions => '수유 세션 추적.';

  @override
  String get bfLogAndStopButton => '기록 및 중지';

  @override
  String get bfStartSessionButton => '수유 시작';

  @override
  String get bfSelectSideLabel => '방향 선택';

  @override
  String get bfSideLeft => '왼쪽';

  @override
  String get bfSideRight => '오른쪽';

  @override
  String get bfSideBoth => '양쪽';

  @override
  String get bfAddNotesHint => '메모 추가...';

  @override
  String get bfTodaysSessionsHeading => '오늘의 수유';

  @override
  String bfSideLabel(String side) {
    return '$side 쪽';
  }

  @override
  String bfMinutesShort(int minutes) {
    return '$minutes분';
  }

  @override
  String get bfErrorLoading => '로드 오류';

  @override
  String get bfSaveError => '저장 실패 — 연결 상태를 확인하세요.';

  @override
  String get mythBustersTitle => '육아 상식 바로잡기';

  @override
  String get mythBustersSubtitle => '탭하여 진실을 확인하세요.';

  @override
  String get mythBustersMythBadge => '오해';

  @override
  String get mythBustersFactBadge => '진실';

  @override
  String get mythCategoryFeeding => '수유';

  @override
  String get mythCategoryCrying => '울음';

  @override
  String get mythCategorySleep => '수면';

  @override
  String get mythCategoryHealth => '건강';

  @override
  String get mythCategoryDevelopment => '발달';

  @override
  String get mythBuster1Myth => '아기에게 꿀을 먹이면 배앓이에 좋거나 맛이 좋다.';

  @override
  String get mythBuster1Fact =>
      '12개월 미만 아기에게 꿀은 절대 금물입니다. 치명적인 보툴리누스균이 포함될 수 있습니다.';

  @override
  String get mythBuster2Myth => '더운 날씨에는 아기에게 물을 먹여야 한다.';

  @override
  String get mythBuster2Fact =>
      '6개월 미만 아기는 모유나 분유만으로 충분합니다. 물을 먹이면 혈중 나트륨 농도가 낮아질 수 있습니다.';

  @override
  String get mythBuster3Myth => '분유 먹는 아기가 모유 먹는 아기보다 더 잘 잔다.';

  @override
  String get mythBuster3Fact =>
      '분유가 조금 더 오래 포만감을 줄 수 있지만, 전반적인 수면의 질이 더 좋은 것은 아닙니다.';

  @override
  String get mythBuster4Myth => '아기를 울려 재우면 독립심이 생긴다.';

  @override
  String get mythBuster4Fact =>
      '신생아는 스스로 진정할 능력이 없습니다. 울음에 반응해 주는 것이 애착 형성에 중요합니다.';

  @override
  String get mythBuster5Myth => '아기가 울면 무조건 배가 고픈 것이다.';

  @override
  String get mythBuster5Fact => '배고픔 외에도 피곤함, 기저귀, 온도, 통증 등 다양한 이유가 있습니다.';

  @override
  String get mythBuster6Myth => '아기는 3개월이면 통잠을 자야 한다.';

  @override
  String get mythBuster6Fact => '밤에 깨는 것은 생물학적으로 정상입니다. 1년 이상 지속될 수 있습니다.';

  @override
  String get mythBuster7Myth => '자기 전 따뜻한 목욕은 항상 숙면을 돕는다.';

  @override
  String get mythBuster7Fact => '어떤 아기에게는 진정이 되지만, 어떤 아기에게는 오히려 자극이 될 수 있습니다.';

  @override
  String get mythBuster8Myth => '이앓이는 고열과 설사를 유발한다.';

  @override
  String get mythBuster8Fact => '이앓이는 약간의 미열만 유발합니다. 고열과 설사는 감염의 신호일 수 있습니다.';

  @override
  String get mythBuster9Myth => '아기 눈에 카잘(kohl)을 바르는 것은 안전한 전통이다.';

  @override
  String get mythBuster9Fact => '카잘에는 납이 포함되어 있어 신경 손상을 유발할 수 있습니다. 절대 금물입니다.';

  @override
  String get mythBuster10Myth => '보행기는 아기가 빨리 걷게 돕는다.';

  @override
  String get mythBuster10Fact => '보행기는 오히려 걷기 발달을 지연시킵니다. 안전 사고의 위험도 큽니다.';

  @override
  String get mythBuster11Myth => '두 언어를 동시에 노출하면 언어 발달이 늦어진다.';

  @override
  String get mythBuster11Fact => '연구에 따르면 이중 언어 노출은 언어 발달을 지연시키지 않습니다.';

  @override
  String get mythBuster12Myth => '오일 마사지로 팔다리를 늘리면 더 튼튼해진다.';

  @override
  String get mythBuster12Fact => '부드러운 마사지는 좋지만, 강제로 팔다리를 늘리는 행위는 골절 위험이 있습니다.';

  @override
  String get mythBuster13Myth => '초유는 더러우니 버려야 한다.';

  @override
  String get mythBuster13Fact => '초유는 \'액체 금\'이라 불리는 최고의 영양제입니다. 절대 버리지 마세요.';

  @override
  String get mythBuster14Myth => '신생아에게 설탕물이나 꿀물을 먹이는 것은 건강한 전통이다.';

  @override
  String get mythBuster14Fact => '6개월 전에는 모유나 분유 외에 아무것도 먹이지 마세요.';

  @override
  String get mythBuster15Myth => '이유식을 일찍 시작하면 통잠을 잔다.';

  @override
  String get mythBuster15Fact => '6개월 전 이유식은 수면 개선에 도움이 되지 않으며 알레르기 위험만 높입니다.';

  @override
  String get mythBuster16Myth => '머리를 밀면 머리카락이 더 굵고 튼튼하게 자란다.';

  @override
  String get mythBuster16Fact => '머리카락 굵기는 유전입니다. 삭발은 아무런 효과가 없습니다.';

  @override
  String get mythBuster17Myth => '열이 나면 꽁꽁 싸매서 땀을 내야 한다.';

  @override
  String get mythBuster17Fact => '열이 날 때 싸매면 체온이 더 올라 위험합니다. 가벼운 옷을 입히세요.';

  @override
  String get mythBuster18Myth => '베이비 파우더는 발진을 예방한다.';

  @override
  String get mythBuster18Fact => '파우더 가루는 아기 폐에 해롭습니다. 발진에는 연고를 사용하세요.';

  @override
  String get mythBuster19Myth => '아기를 너무 많이 안아주면 버릇이 나빠진다.';

  @override
  String get mythBuster19Fact => '아기를 많이 안아주는 것은 애착 형성과 정서 발달에 필수적입니다.';

  @override
  String get mythBuster20Myth => '아기를 세우거나 뛰게 하면 다리가 휜다.';

  @override
  String get mythBuster20Fact => '아기 다리가 약간 휜 것은 정상이며 2~3세가 되면 자연스럽게 펴집니다.';

  @override
  String get historyScreenTitle => '기록';

  @override
  String get historyScreenSubtitle => '아기의 모든 활동 기록';

  @override
  String get historyDateToday => '오늘';

  @override
  String get historyDateYesterday => '어제';

  @override
  String get historyNoEntriesYet => '기록 없음';

  @override
  String get historyStartTrackingPrompt => '기록을 시작하세요';

  @override
  String historyEntryCount(int count) {
    return '$count개';
  }

  @override
  String get historyFailedToLoad => '로드 실패';

  @override
  String get historyRetryButton => '재시도';

  @override
  String get historyTypeFeed => '수유';

  @override
  String get historyTypeBreastfeed => '모유 수유';

  @override
  String get historyTypeBreastLeft => '모유 (L)';

  @override
  String get historyTypeBreastRight => '모유 (R)';

  @override
  String get historyTypeBottle => '젖병';

  @override
  String get historyTypeSolidFood => '이유식';

  @override
  String get historyTypePump => '유축';

  @override
  String get historyTypeDiaper => '기저귀';

  @override
  String get historyTypeSleep => '수면';

  @override
  String get historyTypeWater => '물';

  @override
  String get historyTypeTemperature => '체온';

  @override
  String get historyTypeGrowth => '성장';

  @override
  String get historyTypeActivity => '활동';

  @override
  String historyMlBottle(String ml) {
    return '${ml}ml 젖병';
  }

  @override
  String get historyDefaultSolidFood => '이유식';

  @override
  String get historyLeftSide => '왼쪽';

  @override
  String get historyRightSide => '오른쪽';

  @override
  String historyMlPumped(String ml) {
    return '${ml}ml 유축';
  }

  @override
  String get historyPumped => '유축';

  @override
  String historySideLabel(String side) {
    return '$side 쪽';
  }

  @override
  String get historySleepSession => '수면 세션';

  @override
  String historyDurationHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String historyDurationMinutes(int minutes) {
    return '$minutes분';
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
    return '$celsius°C — 열 있음';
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
  String get helpTipsAppBarTitle => '육아 팁';

  @override
  String get helpTipsAppBarSubtitle => '첫 12개월을 위한\n부드러운 가이드.';

  @override
  String get helpTipsSearchHint => '팁 검색...';

  @override
  String get helpTipsCategoryAll => '전체';

  @override
  String get helpTipsCategoryFeeding => '수유';

  @override
  String get helpTipsCategorySleep => '수면';

  @override
  String get helpTipsCategoryCrying => '울음';

  @override
  String get helpTipsCategoryGrowth => '성장';

  @override
  String get helpTipsCategoryCare => '케어';

  @override
  String get helpTipsMostPopularSectionTitle => '가장 인기 있는 팁';

  @override
  String get helpTipsSleepEssentialsSectionTitle => '수면 필수 정보';

  @override
  String get helpTipsViewAllLink => '전체 보기 ›';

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
  String get helpTipsGeneralGuidanceDisclaimer => '참고용이며 소아과 의사의 조언을 따르세요.';

  @override
  String get helpTipsCard1Title => '수유 시간 및 권장 음식';

  @override
  String get helpTipsCard1Subtitle => '0~12개월 월령별 수유 가이드.';

  @override
  String get helpTipsCard1Point1 => '0~6개월: 모유나 분유만 — 물, 주스, 이유식은 필요 없습니다.';

  @override
  String get helpTipsCard1Point2 => '신생아는 하루 8~12회 수유합니다. 시계가 아닌 아기의 요구에 맞추세요.';

  @override
  String get helpTipsCard1Point3 => '6개월경: 도움받아 앉고 음식에 관심을 보이면 이유식을 시작하세요.';

  @override
  String get helpTipsCard1Point4 => '첫 이유식: 철분이 풍부한 죽, 으깬 채소 등.';

  @override
  String get helpTipsCard1Point5 => '6~9개월: 모유/분유와 함께 하루 2~3회 이유식.';

  @override
  String get helpTipsCard1Point6 => '9~12개월: 부드러운 핑거 푸드; 스스로 먹는 연습.';

  @override
  String get helpTipsCard1Point7 => '1세 전 꿀 금지, 이유식에 소금/설탕 첨가 금지.';

  @override
  String get helpTipsCard2Title => '알레르기 및 주의 음식';

  @override
  String get helpTipsCard2Subtitle => '땅콩, 계란, 유제품 안전하게 도입하기.';

  @override
  String get helpTipsCard2Point1 => '6개월경부터 알레르기 유발 음식(땅콩, 계란 등)을 하나씩 도입하세요.';

  @override
  String get helpTipsCard2Point2 => '조기 도입이 알레르기 예방에 도움이 됩니다.';

  @override
  String get helpTipsCard2Point3 => '오전에 소량 제공하여 반응을 살피세요.';

  @override
  String get helpTipsCard2Point4 => '새로운 음식은 2~3일 간격으로 도입하세요.';

  @override
  String get helpTipsCard2Point5 => '가벼운 반응(발진, 두드러기 등) 시 의사와 상담하세요.';

  @override
  String get helpTipsCard2Point6 => '호흡 곤란, 얼굴 부종 등은 응급 상황입니다.';

  @override
  String get helpTipsCard2Point7 => '알레르기 반응이 없으면 정기적으로 제공하세요.';

  @override
  String get helpTipsCard3Title => '모유 수유 도움말';

  @override
  String get helpTipsCard3Subtitle => '젖 물리기, 유축, 단유.';

  @override
  String get helpTipsCard3Point1 => '올바른 젖 물리기: 입을 크게 벌리고 유륜이 많이 보이게.';

  @override
  String get helpTipsCard3Point2 => '수유는 고통스럽지 않아야 합니다.';

  @override
  String get helpTipsCard3Point3 => '수요와 공급: 자주 물릴수록 모유가 더 많이 나옵니다.';

  @override
  String get helpTipsCard3Point4 => '성장 급등기에는 자주 찾을 수 있습니다. 정상입니다.';

  @override
  String get helpTipsCard3Point5 => '하루 6회 이상 기저귀가 젖으면 충분히 먹고 있다는 신호입니다.';

  @override
  String get helpTipsCard3Point6 => '유축 모유 보관: 실온 4시간, 냉장 4일, 냉동 6개월.';

  @override
  String get helpTipsCard3Point7 => '단유는 서서히 진행하세요.';

  @override
  String get helpTipsCard4Title => '분유 수유';

  @override
  String get helpTipsCard4Subtitle => '선택, 혼합, 보관, 젖병 수유.';

  @override
  String get helpTipsCard4Point1 => '철분 강화 분유면 충분합니다. 비싼 것이 더 좋은 것은 아닙니다.';

  @override
  String get helpTipsCard4Point2 => '정확한 비율을 지키세요. 농도를 임의로 조절하지 마세요.';

  @override
  String get helpTipsCard4Point3 => '안전한 물을 사용하세요.';

  @override
  String get helpTipsCard4Point4 => '수유 시작 후 1시간이 지난 분유는 버리세요.';

  @override
  String get helpTipsCard4Point5 => '냉장 보관한 분유는 24시간 내에 먹이세요.';

  @override
  String get helpTipsCard4Point6 => '젖병 수유 시 아기를 세우고 젖병을 수평으로 유지하세요.';

  @override
  String get helpTipsCard4Point7 => '분유 브랜드 변경 전 의사와 상담하세요.';

  @override
  String get helpTipsCard5Title => '수면 – 일정 및 안전';

  @override
  String get helpTipsCard5Subtitle => '월령별 수면 시간, 낮잠, 안전 수칙.';

  @override
  String get helpTipsCard5Point1 => '안전 수면 ABC: 혼자, 등을 대고, 침대에서.';

  @override
  String get helpTipsCard5Point2 => '침대에는 베개, 담요, 인형을 두지 마세요.';

  @override
  String get helpTipsCard5Point3 => '신생아는 14~17시간 잡니다. 6개월부터 밤잠이 길어집니다.';

  @override
  String get helpTipsCard5Point4 => '시계보다 깨어있는 시간을 확인하세요.';

  @override
  String get helpTipsCard5Point5 => '일관된 취침 루틴(목욕, 수유, 노래)을 만드세요.';

  @override
  String get helpTipsCard5Point6 => '밤에 깨는 것은 정상입니다.';

  @override
  String get helpTipsCard5Point7 => '최소 6개월은 같은 방에서 자되, 침대는 따로 쓰세요.';

  @override
  String get helpTipsCard6Title => '울음 이해하기';

  @override
  String get helpTipsCard6Subtitle => '울음 유형 및 달래기.';

  @override
  String get helpTipsCard6Point1 => '배고픔은 리듬감이 있고, 통증은 갑작스럽고 날카롭습니다.';

  @override
  String get helpTipsCard6Point2 => '체크리스트: 배고픔 → 기저귀 → 피곤 → 온도 → 안아주기.';

  @override
  String get helpTipsCard6Point3 => '5S 달래기: 속싸개, 옆으로 눕히기, 쉬 소리, 흔들기, 빨기.';

  @override
  String get helpTipsCard6Point4 => '저녁 칭얼거림은 6주경 최고조에 달합니다.';

  @override
  String get helpTipsCard6Point5 => '영아 산통은 정상입니다. 부모님의 잘못이 아닙니다.';

  @override
  String get helpTipsCard6Point6 => '아기를 안전한 곳에 두고 5분간 휴식을 취해도 됩니다.';

  @override
  String get helpTipsCard6Point7 => '울음이 평소와 다르거나 열이 나면 의사와 상담하세요.';

  @override
  String get helpTipsCard7Title => '성장 발달';

  @override
  String get helpTipsCard7Subtitle => '몸무게, 키, 머리둘레 목표.';

  @override
  String get helpTipsCard7Point1 => '대부분 2주 내에 출생 체중을 회복하고 5개월경 2배가 됩니다.';

  @override
  String get helpTipsCard7Point2 => '자신만의 성장 곡선을 따르는 것이 중요합니다.';

  @override
  String get helpTipsCard7Point3 => '검진 시마다 기록하세요.';

  @override
  String get helpTipsCard7Point4 => '성장 급등기: 3주, 6주, 3개월, 6개월.';

  @override
  String get helpTipsCard7Point5 => '발달 범위는 넓습니다. 6~11개월 사이 기기 시작하면 정상입니다.';

  @override
  String get helpTipsCard7Point6 => '기록을 통해 성장 곡선을 확인하세요.';

  @override
  String get helpTipsCard7Point7 => '백분위수가 급격히 변하면 의사와 상담하세요.';

  @override
  String get helpTipsCard8Title => '이앓이';

  @override
  String get helpTipsCard8Subtitle => '증상, 달래기, 이앓이가 아닌 것.';

  @override
  String get helpTipsCard8Point1 => '첫 치아는 4~10개월 사이에 납니다.';

  @override
  String get helpTipsCard8Point2 => '진짜 증상: 침 흘림, 씹기, 잇몸 부음, 칭얼거림.';

  @override
  String get helpTipsCard8Point3 => '이앓이가 아닌 것: 고열, 설사, 발진.';

  @override
  String get helpTipsCard8Point4 => '차가운 치발기나 깨끗한 젖은 수건으로 달래주세요.';

  @override
  String get helpTipsCard8Point5 => '이앓이 젤/목걸이는 위험할 수 있습니다.';

  @override
  String get helpTipsCard8Point6 => '첫 치아부터 불소 치약을 쌀알만큼 사용하여 닦아주세요.';

  @override
  String get helpTipsCard9Title => '목욕 및 피부 관리';

  @override
  String get helpTipsCard9Subtitle => '목욕 빈도, 배꼽 관리, 건조한 피부.';

  @override
  String get helpTipsCard9Point1 => '주 2~3회 목욕이 충분합니다. 매일 하면 피부가 건조해집니다.';

  @override
  String get helpTipsCard9Point2 => '배꼽이 떨어질 때까지는 스펀지 목욕을 하세요.';

  @override
  String get helpTipsCard9Point3 => '물 온도 37~38°C — 손목으로 먼저 확인하세요.';

  @override
  String get helpTipsCard9Point4 => '잠시라도 아기를 혼자 두지 마세요.';

  @override
  String get helpTipsCard9Point5 => '목욕 후 무향 보습제를 바르세요.';

  @override
  String get helpTipsCard9Point6 => '신생아 여드름과 지루성 피부염은 자연스럽게 사라집니다.';

  @override
  String get helpTipsCard10Title => '기저귀 기본';

  @override
  String get helpTipsCard10Subtitle => '교체 빈도, 발진 예방.';

  @override
  String get helpTipsCard10Point1 => '신생아는 하루 6~10회 기저귀를 교체합니다.';

  @override
  String get helpTipsCard10Point2 => '대변은 즉시 교체하세요.';

  @override
  String get helpTipsCard10Point3 => '발진 예방: 즉시 교체, 잘 말리기, 기저귀 없이 두기.';

  @override
  String get helpTipsCard10Point4 => '발진 시 징크옥사이드 크림을 바르세요.';

  @override
  String get helpTipsCard10Point5 => '심한 발진은 의사의 진료가 필요합니다.';

  @override
  String get helpTipsCard10Point6 => '앞에서 뒤로 닦아주세요.';

  @override
  String get helpTipsCard11Title => '터미타임 및 놀이';

  @override
  String get helpTipsCard11Subtitle => '튼튼한 목과 행복한 두뇌.';

  @override
  String get helpTipsCard11Point1 => '첫날부터 터미타임 시작: 2~3분, 하루 몇 번, 항상 지켜보세요.';

  @override
  String get helpTipsCard11Point2 => '2~3개월까지 하루 총 15~30분으로 늘리세요.';

  @override
  String get helpTipsCard11Point3 => '싫어하면 가슴 위에 눕히거나 수건을 활용하세요.';

  @override
  String get helpTipsCard11Point4 => '말 걸기, 노래, 책 읽기가 최고의 두뇌 놀이입니다.';

  @override
  String get helpTipsCard11Point5 => '고대비 패턴을 좋아합니다. 간단한 생활용품도 훌륭한 장난감입니다.';

  @override
  String get helpTipsCard11Point6 => '18개월 전까지 스크린 타임은 피하세요.';

  @override
  String get helpTipsCard12Title => '병원에 가야 할 때';

  @override
  String get helpTipsCard12Subtitle => '부모가 알아야 할 위험 신호.';

  @override
  String get helpTipsCard12Point1 => '3개월 미만 아기가 38°C 이상 열이 나면 즉시 병원에 가세요.';

  @override
  String get helpTipsCard12Point2 => '호흡 곤란, 입술 파래짐은 응급 상황입니다.';

  @override
  String get helpTipsCard12Point3 => '탈수 신호: 기저귀 횟수 감소, 눈물 없음, 숨구멍 함몰.';

  @override
  String get helpTipsCard12Point4 => '연속 수유 거부나 모든 것을 구토할 때.';

  @override
  String get helpTipsCard12Point5 => '축 처지거나 깨우기 힘들 때, 달래지지 않는 울음.';

  @override
  String get helpTipsCard12Point6 => '눌러도 사라지지 않는 발진.';

  @override
  String get helpTipsCard12Point7 => '직관을 믿으세요. 의사에게 문의하는 것은 절대 번거로운 일이 아닙니다.';

  @override
  String get helpfulVideosScreenTitle => '유용한 영상';

  @override
  String get helpfulVideosSubtitle => '초보 부모를 위한 YouTube 영상';

  @override
  String get helpfulVideosWatchOnYoutube => 'YouTube에서 보기';

  @override
  String get helpfulVideosYoutubeNotInstalled => 'YouTube를 열 수 없습니다. 설치되어 있나요?';

  @override
  String get helpfulVideosUnableToConnect => '플랫폼 연결 오류.';

  @override
  String get helpfulVideosCategoryBreastfeeding => '모유 수유';

  @override
  String get helpfulVideosGoodLatchTitle => '올바른 젖 물리기';

  @override
  String get helpfulVideosGoodLatchDescription => '통증 없는 수유를 위한 깊은 젖 물리기 가이드.';

  @override
  String get helpfulVideosIncreaseSupplyTitle => '모유량 늘리기';

  @override
  String get helpfulVideosIncreaseSupplyDescription =>
      '모유 생산을 돕는 수유 빈도 및 자세 팁.';

  @override
  String get helpfulVideosPositionsTitle => '수유 자세';

  @override
  String get helpfulVideosPositionsDescription => '요람식, 풋볼식 등 편안한 수유 자세 찾기.';

  @override
  String get helpfulVideosPumpingStoringTitle => '유축 및 모유 보관';

  @override
  String get helpfulVideosPumpingStoringDescription => '유축기 사용법 및 모유 보관 가이드.';

  @override
  String get helpfulVideosCategoryBabyMassage => '아기 마사지';

  @override
  String get helpfulVideosIndianMassageTitle => '전통 오일 마사지';

  @override
  String get helpfulVideosIndianMassageDescription => '성장과 애착을 돕는 전통 마사지 기법.';

  @override
  String get helpfulVideosColicMassageTitle => '배앓이 완화 마사지';

  @override
  String get helpfulVideosColicMassageDescription => '가스 배출을 돕는 부드러운 배 마사지.';

  @override
  String get helpfulVideosFullBodyMassageTitle => '전신 마사지 루틴';

  @override
  String get helpfulVideosFullBodyMassageDescription =>
      '신생아를 위한 안전하고 진정되는 전신 마사지.';

  @override
  String get helpfulVideosCategorySleepTraining => '수면 교육';

  @override
  String get helpfulVideosBedtimeRoutineTitle => '취침 루틴 만들기';

  @override
  String get helpfulVideosBedtimeRoutineDescription => '아기에게 수면 신호를 주는 일관된 루틴.';

  @override
  String get helpfulVideosSafeSleepTitle => '안전 수면 가이드';

  @override
  String get helpfulVideosSafeSleepDescription => '영아 돌연사 증후군 예방을 위한 안전 수면 수칙.';

  @override
  String get helpfulVideosWakeWindowsTitle => '깨어있는 시간 이해하기';

  @override
  String get helpfulVideosWakeWindowsDescription => '피로를 예방하는 월령별 깨어있는 시간 관리.';

  @override
  String get helpfulVideosSleepTrainingMethodsTitle => '수면 교육 방법';

  @override
  String get helpfulVideosSleepTrainingMethodsDescription =>
      '다양한 수면 교육 방법의 장단점.';

  @override
  String get helpfulVideosCategorySoothingCrying => '울음 달래기';

  @override
  String get helpfulVideosFiveSTitle => '5S 달래기 기법';

  @override
  String get helpfulVideosFiveSDescription => '신생아를 빠르게 진정시키는 검증된 방법.';

  @override
  String get helpfulVideosSwaddleTitle => '속싸개 싸는 법';

  @override
  String get helpfulVideosSwaddleDescription => '아기가 편안하고 안전하게 잘 수 있는 속싸개 기법.';

  @override
  String get helpfulVideosColicTitle => '영아 산통 이해하기';

  @override
  String get helpfulVideosColicDescription => '산통의 원인과 완화 전략.';

  @override
  String get helpfulVideosBabywearingTitle => '아기띠 사용하기';

  @override
  String get helpfulVideosBabywearingDescription => '울음을 줄이고 발달을 돕는 아기띠 활용법.';

  @override
  String get helpfulVideosCategoryFirstFoods => '첫 이유식';

  @override
  String get helpfulVideosStartingSolidsTitle => '6개월 이유식 시작';

  @override
  String get helpfulVideosStartingSolidsDescription => '이유식 준비 신호와 첫 음식 도입.';

  @override
  String get helpfulVideosBlwTitle => '자기 주도 이유식(BLW)';

  @override
  String get helpfulVideosBlwDescription => '핑거 푸드로 시작하는 자기 주도 이유식 가이드.';

  @override
  String get helpfulVideosIndianFirstFoodsTitle => '전통 이유식';

  @override
  String get helpfulVideosIndianFirstFoodsDescription => '죽, 달물 등 전통 이유식 레시피.';

  @override
  String get helpfulVideosAllergensTitle => '알레르기 음식 도입';

  @override
  String get helpfulVideosAllergensDescription => '알레르기 위험을 줄이는 안전한 도입 방법.';

  @override
  String get reassuranceMsgOverwhelmed => '부모라면 누구나 가끔 압도감을 느낍니다.';

  @override
  String get reassuranceMsgNotPerfect => '완벽할 필요는 없습니다. 곁에 있어 주는 것만으로 충분합니다.';

  @override
  String get reassuranceMsgAskForHelp => '도움을 요청하는 것은 강함의 표시입니다.';

  @override
  String get reassuranceMsgBabyKnowsLove => '아기는 당신의 사랑을 알고 있습니다.';

  @override
  String get reassuranceMsgPhaseWillPass => '이 시기 또한 지나갈 것입니다.';

  @override
  String get reassuranceMsgRestWhenYouCan => '할 수 있을 때 쉬세요.';

  @override
  String get reassuranceMsgYouAreEnough => '당신은 충분히 잘하고 있습니다.';

  @override
  String get reassuranceMsgTrustInstincts => '당신의 직관을 믿으세요.';

  @override
  String get reassuranceMsgOkayToCry => '당신도 울어도 괜찮습니다.';

  @override
  String get reassuranceMsgNotAlone => '당신은 혼자가 아닙니다.';

  @override
  String get reassuranceMsgWorriedMeansGoodParent =>
      '걱정한다는 것은 당신이 좋은 부모라는 증거입니다.';

  @override
  String get reassuranceMsgProgressOverPerfection =>
      '완벽보다는 매일 조금씩 나아가는 것이 중요합니다.';

  @override
  String get reassuranceHelplineVandrevalaName => 'Vandrevala 재단';

  @override
  String get reassuranceHelplineVandrevalaDescription => '24/7 무료 정신 건강 상담.';

  @override
  String get reassuranceHelplineICallName => 'iCall (TISS)';

  @override
  String get reassuranceHelplineICallDescription =>
      '무료 심리 상담 — 월~토, 오전 8시~오후 10시.';

  @override
  String get reassuranceHelplineSnehiName => 'Snehi 헬프라인';

  @override
  String get reassuranceHelplineSnehiDescription =>
      '정서 지원 및 자살 예방 — 월~금, 오전 8시~오후 10시.';

  @override
  String get reassuranceAppBarTitle => '잘하고 있어요';

  @override
  String get reassuranceSupportHelplinesTitle => '상담 헬프라인';

  @override
  String get reassuranceMoreRemindersTitle => '더 많은 알림';

  @override
  String get reassuranceReminderForYouLabel => '당신을 위한 알림';

  @override
  String get reassuranceTapForNextLabel => '다음 템플릿을 보려면 탭하세요.';

  @override
  String get reassuranceBreathingExerciseTitle => '호흡 운동';

  @override
  String get reassuranceBoxBreathingSubtitle => '신경계를 진정시키는 4-4-4 호흡법';

  @override
  String get reassuranceReadyLabel => '준비';

  @override
  String get reassuranceBreathPhaseBreatheIn => '숨 들이마시기';

  @override
  String get reassuranceBreathPhaseHold => '참기';

  @override
  String get reassuranceBreathPhaseBreatheOut => '숨 내뱉기';

  @override
  String get reassuranceBreathPhaseRest => '휴식';

  @override
  String get reassuranceBreathChipIn => '들이마시기';

  @override
  String get reassuranceBreathChipHold => '참기';

  @override
  String get reassuranceBreathChipOut => '내뱉기';

  @override
  String get reassuranceStopExerciseButton => '운동 중지';

  @override
  String get reassuranceStartBreathingButton => '호흡 시작';

  @override
  String get reassuranceCallButton => '전화';

  @override
  String reassuranceCyclesCompleted(int cycles) {
    return '완료된 사이클: $cycles';
  }

  @override
  String reassuranceCouldNotOpenDialer(String number) {
    return '$number로 전화를 걸 수 없습니다.';
  }

  @override
  String get waterTrackerAppBarTitle => '수분 섭취 기록';

  @override
  String get waterTrackerAppBarSubtitle => '수분을 충분히 섭취하세요.';

  @override
  String get waterTrackerTodaysLogTitle => '오늘의 기록';

  @override
  String get waterTrackerErrorLoadingData => '데이터 로드 오류';

  @override
  String waterTrackerMlAmount(int ml) {
    return '${ml}ml';
  }

  @override
  String waterTrackerOfMlGoal(int goal) {
    return '목표 ${goal}ml 중';
  }

  @override
  String get waterTrackerQuickAddTitle => '빠른 추가';

  @override
  String waterTrackerAddMlButton(int ml) {
    return '+${ml}ml';
  }

  @override
  String get waterTrackerSaveError => '저장 실패 — 연결 상태를 확인하세요.';

  @override
  String get vaccinationAgeBirth => '출생 시';

  @override
  String get vaccinationAge6Weeks => '6주';

  @override
  String get vaccinationAge10Weeks => '10주';

  @override
  String get vaccinationAge14Weeks => '14주';

  @override
  String get vaccinationAge6Months => '6개월';

  @override
  String get vaccinationAge9Months => '9개월';

  @override
  String get vaccinationAge12Months => '12개월';

  @override
  String get vaccinationAge15Months => '15개월';

  @override
  String get vaccinationAge18Months => '18개월';

  @override
  String get vaccinationAge2Years => '2세';

  @override
  String get vaccinationAge4To6Years => '4~6세';

  @override
  String get vaccinationScheduleTitle => '예방접종 일정';

  @override
  String get vaccinationTrackImmunizationSubtitle => '접종 기록 추적.';

  @override
  String get vaccinationSetupBabyFirstTitle => '아기 정보를 먼저 설정하세요.';

  @override
  String get vaccinationSetupBabyFirstBody => '생년월일을 입력하면 맞춤 접종 일정을 만들어 드립니다.';

  @override
  String get vaccinationAppBarTitle => '예방접종';

  @override
  String get vaccinationAppBarSubtitle => '아기의 접종 일정을 관리하세요.';

  @override
  String get vaccinationOnTrackTitle => '일정대로 진행 중';

  @override
  String vaccinationOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '접종 $count건이 지연되었습니다.',
      one: '접종 1건이 지연되었습니다.',
    );
    return '$_temp0';
  }

  @override
  String get vaccinationNoneOverdueBody => '지연된 접종이 없습니다.';

  @override
  String get vaccinationConsultPediatricianBody => '소아과 의사와 상담하세요.';

  @override
  String get vaccinationGivenLabel => '접종 완료';

  @override
  String get vaccinationCompletedLabel => '완료';

  @override
  String get vaccinationAgeGroupsTitle => '연령 그룹';

  @override
  String get vaccinationTrackByAgeSubtitle => '연령별 접종 추적';

  @override
  String get vaccinationSearchHint => '백신이나 질병 검색...';

  @override
  String get vaccinationDueDateUnknown => '—';

  @override
  String get vaccinationNoVaccinesInGroup => '해당 연령 그룹의 접종이 없습니다.';

  @override
  String vaccinationNoMatchesFor(String query) {
    return '\"$query\"에 대한 결과가 없습니다.';
  }

  @override
  String get vaccinationDueOnLabel => '예정일';

  @override
  String get vaccinationStatusLabel => '상태';

  @override
  String get vaccinationStatusDone => '완료';

  @override
  String get vaccinationStatusOverdue => '지연';

  @override
  String get vaccinationStatusUpcoming => '예정';

  @override
  String get vaccinationNotesLabel => '메모';

  @override
  String get vaccinationAddNoteLabel => '메모 추가';

  @override
  String vaccinationUnmarkedSnackbar(String title) {
    return '$title 완료 취소됨';
  }

  @override
  String vaccinationMarkedDoneSnackbar(String title) {
    return '$title 완료됨';
  }

  @override
  String get vaccinationUndoButton => '실행 취소';

  @override
  String get vaccinationMarkDoneButton => '완료 표시';

  @override
  String get vaccinationStatusCompleted => '완료';

  @override
  String get vaccinationStatusDueNow => '지금 접종';
}
