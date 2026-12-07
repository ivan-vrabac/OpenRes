// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      '임대 기간이 끝난 헥스는 잃게 됩니다. 갱신하면 기간이 다시 90일이 됩니다.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      '헥스에 감독관을 배치하면 생산량이 늘고, 교육을 통해 능력이 향상됩니다. 캠퍼스 레벨이 오를 때마다 감독관 10명이 추가됩니다. 교육에는 책과 크레딧이 필요하며 각 단계는 이전 단계를 마쳐야 시작할 수 있습니다.';

  @override
  String get aSupervisorRunsAHexBetter =>
      '감독관은 헥스 생산량을 높입니다. 교육 전에도 +25 %, 석사 학위까지 마치면 최대 +200 %입니다. \'배치\'를 누르면 가장 우수한 대기 감독관이 자동으로 배치됩니다.';

  @override
  String get above => '초과: ';

  @override
  String get account => '계정';

  @override
  String get achievements => '업적';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return '업적: $p1 / $p2';
  }

  @override
  String get active => '작동 중';

  @override
  String get activityLog => '활동 기록';

  @override
  String addsOfValuePerHour(Object p1) {
    return '시간당 가치 ꞓ$p1 증가';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return '레벨 1에서 시간당 가치 ꞓ$p1 증가';
  }

  @override
  String get all => '전체';

  @override
  String get allLevels => '모든 레벨';

  @override
  String get allowLocation => '위치 허용';

  @override
  String get allowPreciseLocation => '정확한 위치 허용';

  @override
  String get alongTheTopTheSatelliteHides =>
      '상단의 위성 아이콘은 탐사 색상을, 육각형 아이콘은 헥스와 캠퍼스를 표시하거나 숨깁니다. 오른쪽에는 현재 위치로 돌아가기, 확대, 축소 버튼이 있습니다. 두 손가락으로도 확대·축소할 수 있습니다.';

  @override
  String get alreadyHere => '이미 여기에 있음';

  @override
  String get alwaysPresent => '항상 표시';

  @override
  String anHour(Object p1) {
    return '시간당 ꞓ$p1';
  }

  @override
  String get anotherCompany => '다른 회사';

  @override
  String get appAppearance => '앱 모양';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple은 iPhone에 연결되어 있습니다. 여기서는 Google로 로그인하세요.';

  @override
  String get appoint => '배치';

  @override
  String get appointed => '배치됨';

  @override
  String get atTheBestPrice => '최적 가격으로';

  @override
  String get back => '뒤로';

  @override
  String get backToHexes => '육각형으로 돌아가기';

  @override
  String get backgroundColour => '배경색';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return '건설 전 품질, 시간당 가치, 건설 비용, 90일 임대 기간을 확인할 수 있습니다. $p1';
  }

  @override
  String get beforeYouPlay => '플레이하기 전에';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return '최고 가격 $p1$p2: $p3이(가) $p4 구매';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      '검정: 완전한 검정 화면(OLED 디스플레이에서 배터리 절약).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · 책 $p2권 · $p3';
  }

  @override
  String books2(Object p1) {
    return '책 +$p1권';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · 책 $p2권 · $p3 · 헥스에서 +$p4 %';
  }

  @override
  String get bottomBar => '하단 바';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '$qty × $name 구매 완료';
  }

  @override
  String get build => '건설';

  @override
  String get buildAPlant => '공장 건설';

  @override
  String get buildFailed => '건설 실패';

  @override
  String get buildHere => '여기에 건설';

  @override
  String get buildYourFirstHex => '첫 육각형 건설하기';

  @override
  String get buildingFailedTheHexIsOut => '건설 실패: 헥스가 범위를 벗어났습니다.';

  @override
  String built(Object p1) {
    return '$p1 건설 완료!';
  }

  @override
  String get buyOrder => '구매 주문';

  @override
  String get byTappingIAgreeYouAccept =>
      '\'동의합니다\'를 누르면 이용약관과 개인정보 처리방침에 동의하게 됩니다.';

  @override
  String get campus => '캠퍼스';

  @override
  String campus2(Object p1) {
    return '캠퍼스 $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · 캠퍼스 레벨 $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return '캠퍼스 $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return '레벨 $lv';
  }

  @override
  String get campusLevels => '캠퍼스 레벨';

  @override
  String get campusMoveStarted24Hours => '캠퍼스 이전 시작: 24시간';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · 캠퍼스가 이곳으로 이전 중';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      '캠퍼스를 배치했습니다. OpenRes에 오신 것을 환영합니다!';

  @override
  String get cancel => '취소';

  @override
  String get cancelFullRefund => '취소 및 전액 환불';

  @override
  String get cancelLease => '임대를 취소할까요?';

  @override
  String get cancelLease2 => '임대 취소';

  @override
  String get cancelMove => '이전 취소';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return '취소 완료: 책 $p1권 및 $p2 반환';
  }

  @override
  String get centralStorage => '중앙 창고';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      '중앙 창고가 비어 있습니다.\n지도에 헥스를 건설해 원자재를 생산하세요.';

  @override
  String centralStorageLevel(Object p1) {
    return '중앙 창고 레벨 $p1';
  }

  @override
  String get changeCompanyName => '회사 이름 변경';

  @override
  String get changeName => '이름 변경';

  @override
  String get cheatingNotAllowed => '부정행위 금지';

  @override
  String get checkYourInternetConnectionAndTry => '인터넷 연결을 확인하고 다시 시도하세요.';

  @override
  String get choosePlace => '장소 선택';

  @override
  String get claim => '수령';

  @override
  String get claimOnceADayTheReward2 =>
      '보상은 하루에 한 번 받을 수 있습니다. 7일, 14일, 30일째에 보상이 늘어나며 매 7일째와 30일째에는 추가 보너스가 있습니다. 하루를 놓쳐도 연속 기록이 유지되지만, 이틀 연속 놓치면 1일째부터 다시 시작합니다.';

  @override
  String get claimTheDailyRewardEveryDay =>
      '매일 보상을 받아 연속 기록을 유지하세요. 7일마다, 30일마다 보너스를 받습니다. 하루를 놓쳐도 괜찮지만 이틀을 놓치면 기록이 초기화됩니다. 아래에는 하루에 3개의 퀘스트가 있으며 각각 완료 시 보상을 받습니다. 그중 하나는 항상 빠르게 끝납니다.';

  @override
  String get claimTodaySReward => '오늘의 보상 받기';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      '시계, 배터리, 알림 아이콘입니다. 화면 위쪽에서 아래로 밀면 볼 수 있습니다.';

  @override
  String get close => '닫기';

  @override
  String get colorPalette => '색상 팔레트';

  @override
  String get colorsMapPanelsFullScreen => '색상 · 지도 패널 · 전체 화면';

  @override
  String get comeWithin200MOnceA2 =>
      '매주 한 번 캠퍼스에서 200 m 이내로 접근하세요. 방문하지 않은 주마다 회사 전체 생산량이 10 % 감소합니다(최소 30 %).';

  @override
  String get comingSoon => '곧 출시됩니다!';

  @override
  String get companies => '회사';

  @override
  String get companiesThatBuildWithin30S => '30 s 이내의 간격으로 건설한 회사들은 헥스를 공유합니다.';

  @override
  String get company => '회사';

  @override
  String get companyName => '회사 이름';

  @override
  String get companyNameCampusLevelAndCredits => '회사 이름, 캠퍼스 레벨, 크레딧';

  @override
  String get companyNameConnectedAccountsDelete => '회사 이름 · 연결된 계정 · 삭제';

  @override
  String get confirm => '확인';

  @override
  String get connected => '연결됨';

  @override
  String get connectedAccounts => '연결된 계정';

  @override
  String get connectedTapToUnlink => '연결됨. 탭하여 연결 해제.';

  @override
  String get copied => '복사됨';

  @override
  String get couldNotCancel => '취소하지 못했습니다. 다시 시도하세요.';

  @override
  String get couldNotClaim => '수령하지 못함';

  @override
  String get couldNotClaimTheRewardTry => '보상을 받을 수 없습니다. 다시 시도하세요.';

  @override
  String get couldNotDoThatCheckYour => '작업에 실패했습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get couldNotGetYourLocation => '위치를 가져올 수 없습니다';

  @override
  String get couldNotLoad => '불러오기 실패';

  @override
  String get couldNotLoadThePrices => '가격을 불러올 수 없습니다';

  @override
  String get couldNotLoadYourPlants => '공장을 불러오지 못했습니다.';

  @override
  String get couldNotMoveItTryAgain => '이동에 실패했습니다. 다시 시도하세요.';

  @override
  String get couldNotPlaceIt => '배치 실패';

  @override
  String get couldNotReachTheServer => '서버에 연결할 수 없습니다.';

  @override
  String get couldNotRenew => '갱신 실패';

  @override
  String get couldNotSell => '판매 실패';

  @override
  String get couldNotSendTheReport => '신고를 보낼 수 없습니다';

  @override
  String get couldNotShipTheGoodsTry => '상품을 배송할 수 없습니다. 다시 시도하세요.';

  @override
  String get couldNotSupplyThatTryAgain => '공급에 실패했습니다. 다시 시도하세요.';

  @override
  String get country => '국가';

  @override
  String get create => '생성';

  @override
  String get credits => '크레딧';

  @override
  String get currentPassword => '현재 비밀번호';

  @override
  String dLeft(Object p1) {
    return '$p1일 남음';
  }

  @override
  String get dailyReward => '일일 보상';

  @override
  String get darkMatter => '암흑 물질';

  @override
  String get darker => '더 어둡게';

  @override
  String day(Object p1) {
    return '$p1일째';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return '$p1일째: ꞓ$p2 추가';
  }

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String deliver(Object p1, Object p2) {
    return '$p1 $p2 배송';
  }

  @override
  String deliveredAmount(Object amount) {
    return '배송 완료: $amount';
  }

  @override
  String get deliveryQuests => '배송 퀘스트';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return '배송 퀘스트는 캠퍼스 레벨 $p1에 열립니다';
  }

  @override
  String get display => '표시';

  @override
  String get dragTheMapUntilTheCrosshair =>
      '내 주변 원 안의 품질 좋은 지점에 십자 표시가 놓일 때까지 지도를 움직이세요. 헥스가 범위에 들어오면 버튼이 활성화됩니다. 탭하세요.';

  @override
  String get dueNow => '지금 기한';

  @override
  String get eachKindCanBeSwitchedOff => '각 유형을 끄거나 하루 한도를 정할 수 있습니다(무제한 가능).';

  @override
  String get editMyOrder => '내 주문 수정';

  @override
  String get educationLabel => '교육';

  @override
  String get educationQueue => '교육 대기열';

  @override
  String get efficiency => '효율';

  @override
  String efficiency2(Object p1) {
    return '효율 +$p1 %';
  }

  @override
  String get empty => '비어 있음';

  @override
  String get enableNotifications => '알림 켜기';

  @override
  String get enterCompanyName => '회사 이름 입력';

  @override
  String get enterPassword => '비밀번호 입력';

  @override
  String errorWith(Object error) {
    return '오류: $error';
  }

  @override
  String get eventTypes => '이벤트 유형';

  @override
  String get everyCampusLevelGives10Supervisors =>
      '캠퍼스 레벨이 오를 때마다 감독관 10명을 얻습니다. 책을 이용해 감독관 한 명을 과정에 보내려면 \'훈련\'을 탭하세요. 상위 교육 과정일수록 보너스가 큽니다. 교육 중인 감독관도 기존 레벨로 헥스에서 일하고, 완료 후 새 보너스를 받습니다. \'배치\'는 가장 우수한 대기 감독관을 선택하므로 새로 교육한 감독관을 배치하려면 먼저 복귀시킨 뒤 다시 배치하세요.';

  @override
  String get everyoneHasTheHighestEducation => '모두 최고 교육 단계에 도달했습니다.';

  @override
  String get everyoneQueued => '교육받을 수 있는 감독관이 모두 대기열에 있습니다';

  @override
  String get everythingACompanyMakesInAn =>
      '회사가 한 시간 동안 생산한 모든 것(헥스와 공장)을 시장 가격으로 평가한 값입니다.';

  @override
  String get everythingYouLeaseIsHereA =>
      '임대한 모든 헥스가 여기에 있습니다. 임대 기간은 90일입니다. 기한 내 갱신하지 않으면 헥스를 잃습니다. 새로운 헥스는 초반에 저렴하고 캠퍼스 레벨 10에서 정가가 되니 일찍 많이 건설하세요.\n\n감독관은 헥스 생산량을 교육 전 +25 %, 석사 학위 후 최대 +200 % 높입니다. 사탕무를 탭해 감독관을 배치하세요.';

  @override
  String get findAPictureOrAuthor => '이미지 또는 작성자 찾기';

  @override
  String get findAnItem => '아이템 찾기';

  @override
  String get findTheBestSpot => '최적의 장소 찾기';

  @override
  String get findingYou => '현재 위치 찾는 중';

  @override
  String get finishedANewQuestComesTomorrow => '완료. 새 퀘스트는 내일 나옵니다.';

  @override
  String get firstChangeFreeThenCredits => '첫 변경은 무료, 이후에는 크레딧 소모';

  @override
  String get firstNameChangeFree => '첫 이름 변경은 무료입니다.';

  @override
  String get frameRateGps => '프레임 속도 · GPS';

  @override
  String get freePlace => '빈자리';

  @override
  String get freeStartATrainingOnThe => '빈자리: 캠퍼스 화면에서 교육 시작';

  @override
  String get full => '가득 참';

  @override
  String get fullGame => '정식 게임';

  @override
  String fullGameBenefit(Object free, Object full) {
    return '$free개 대신 최대 $full개의 헥스를 보유하고, 캠퍼스를 레벨 5 이후 레벨 50까지 키우세요.';
  }

  @override
  String fullGameBuy(Object price) {
    return '$price에 해제';
  }

  @override
  String get fullGameFreeCode =>
      '지금 결제할 수 없나요? support@vrabac.eu로 연락 주시면 스토어 무료 코드를 보내 드립니다.';

  @override
  String get fullGamePending => '결제가 아직 완료되지 않았습니다. 완료되는 즉시 해제됩니다.';

  @override
  String get fullGameRestore => '구매 복원';

  @override
  String get fullGameSupport =>
      '게임 개발과 운영에는 비용이 듭니다. 게임을 응원하고 정식 게임을 해제하세요. 이 한 번의 구매가 저희를 지탱합니다. 감사합니다!';

  @override
  String get fullGameThanks => '정식 게임을 보유하고 있습니다. OpenRes를 응원해 주셔서 감사합니다!';

  @override
  String get fullGameUnavailable => '지금은 스토어를 사용할 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get fullScreen => '전체 화면';

  @override
  String get game => '게임';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      '상품은 중앙 창고에서 가져옵니다. 필요 조건에 맞는 모든 상품이 가치에 따라 게이지를 채우고, 들어가지 않는 상품은 창고에 남습니다.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'GPS 에뮬레이터 또는 위치 조작 도구가 감지되었습니다.\n\n도구를 꺼야 게임을 다시 열 수 있습니다.';

  @override
  String get gpsRefreshInterval => 'GPS 갱신 간격';

  @override
  String get grossProfitH => '총이익 / h';

  @override
  String get hexesLeased => '임대한 헥스';

  @override
  String hLeft(Object p1) {
    return '$p1시간 남음';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1시간 $p2분';
  }

  @override
  String get heatmap => '히트맵';

  @override
  String get hereYouBuyWhatYouNeed =>
      '여기에서 필요한 상품을 구매하고 생산한 상품을 판매하세요. 구매에는 세금이 없고 판매자는 5~25 %의 판매세를 내며, 생산하는 회사가 적은 상품일수록 세율이 낮습니다. 구매 주문을 내서 다른 회사가 나에게 판매하게 할 수도 있습니다.\n\n감독관은 책으로 공부합니다. \'책\'을 탭해 구입하세요.';

  @override
  String get hexNotFound => '헥스를 찾을 수 없습니다';

  @override
  String get hexes => '헥스';

  @override
  String get hexesAndCampuses => '헥스와 캠퍼스';

  @override
  String get hexesOnThisSpot => '이 위치의 헥스';

  @override
  String get hidden => '숨김';

  @override
  String get hiddenYourCreditsShowInThe => '숨김: 크레딧이 지도 버튼 가운데에 표시됩니다';

  @override
  String get hideBalance => '잔액 숨기기';

  @override
  String get hideNavigationBar => '탐색 모음 숨기기';

  @override
  String get hideStatusBar => '상태 표시줄 숨기기';

  @override
  String get hold5SToDelete => '삭제하려면 5 s 길게 누르기';

  @override
  String get holdToSelect => '길게 눌러 선택';

  @override
  String get howOftenThePhoneReadsYour =>
      '휴대전화가 위치를 읽는 간격입니다(GPS, Wi-Fi, 기지국, 동작 센서를 Google 지도처럼 함께 사용). 1 s가 가장 정확하지만 배터리 소모도 가장 큽니다. 간격을 늘리면 배터리를 절약하면서도 측정 사이에 점이 부드럽게 움직입니다. 앱이 백그라운드에 있을 때는 GPS를 전혀 사용하지 않습니다. 최고 정확도를 위해 Google 위치 정확도와 Wi-Fi 검색을 켜 두세요.';

  @override
  String get howSeeThroughThePanelsOver =>
      '지도 위 패널(탐사 버튼, 자원 선택기, 상단 바)의 투명도입니다. 100 %에서는 패널이 하단 탐색 바와 동일하게 보입니다.';

  @override
  String get howSupervisorsWork => '감독관의 역할';

  @override
  String get iAgree => '동의합니다';

  @override
  String get iconSymbolColour => '아이콘 및 기호 색상';

  @override
  String get iconsButtonsSlidersAndHighlights => '아이콘, 버튼, 슬라이더 및 강조 표시.';

  @override
  String get idle => '유휴';

  @override
  String get imageCredits => '이미지 출처';

  @override
  String inH(Object p1) {
    return '$p1시간 후';
  }

  @override
  String get inResearch => '연구 중';

  @override
  String get inTheAppSSettingsOpen =>
      '앱 설정에서 권한 › 위치를 열고 \'앱 사용 중에만 허용\'을 선택한 뒤 \'정확한 위치 사용\'을 켜세요.';

  @override
  String get inTraining => '훈련 중';

  @override
  String inTraining2(Object p1) {
    return '교육 중 · $p1';
  }

  @override
  String get interface => '인터페이스';

  @override
  String get intlWaters => '국제 수역';

  @override
  String get isItWorthIt => '할 만한 가치가 있나요?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '다른 회사의 $item';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · 다른 회사의 $op';
  }

  @override
  String get keepIt => '유지';

  @override
  String get kwhMakingH => '시간당 생산 kWh';

  @override
  String get kwhUsingH => '시간당 사용 kWh';

  @override
  String get language => '언어';

  @override
  String get languageDevice => '기기 언어';

  @override
  String get later => '나중에';

  @override
  String get laterWithABiggerCampus => '나중에 캠퍼스가 더 커지면';

  @override
  String leaseExpiresIn(Object p1) {
    return '임대 만료까지: $p1';
  }

  @override
  String get leaseNinetyRenew => '90일 임대, 갱신';

  @override
  String level(Object p1) {
    return '레벨 $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return '레벨 $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return '레벨 $level';
  }

  @override
  String get lighter => '더 밝게';

  @override
  String get linkAppleAccount => 'iPhone에서 Apple 계정 연결';

  @override
  String get linkCopied => '링크 복사됨';

  @override
  String get linkGoogleAccount => 'Google 계정 연결';

  @override
  String get linkedYouCanSignInWith => '연결됨: 이제 이 계정으로 로그인할 수 있습니다.';

  @override
  String get linkingDidNotWorkPleaseTry => '연결에 실패했습니다. 다시 시도하세요.';

  @override
  String get location => '위치';

  @override
  String get logABuyer => '구매자';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '$qty $name을(를) $cost에 구매함';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '$seller에게서 $qty $name을(를) $cost에 구매함';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return '$name 헥스(품질 $quality)를 $cost에 건설함';
  }

  @override
  String get logCampusMove => '캠퍼스 이전 시작';

  @override
  String get logCampusMoveCancelled => '캠퍼스 이전 취소';

  @override
  String get logCampusMoved => '캠퍼스 이전 완료';

  @override
  String get logCampusPlaced => '캠퍼스 배치 완료';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return '캠퍼스를 $cost에 레벨 $level(으)로 업그레이드함';
  }

  @override
  String get logCampusVisit => '캠퍼스 방문 완료';

  @override
  String logDailyReward(Object credits, Object day) {
    return '일일 보상, $day일 차: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return '암흑 물질 연구 레벨 $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return '감독관이 $step 교육 시작 ($cost, 책 $books권)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return '$name 헥스 포기 ($refund 환급)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '헥스 $n개 포기 ($refund 환급)';
  }

  @override
  String get logIn => '로그인';

  @override
  String get logOut => '로그아웃';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '$name을(를) $cost에 건설함';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name을(를) $cost에 레벨 $level(으)로 업그레이드함';
  }

  @override
  String logRename(Object name) {
    return '회사 이름을 $name(으)로 변경함';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return '$name 헥스 임대권을 $cost에 갱신함';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '임대권 $n개를 $cost에 갱신함';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '$qty$unit $name을(를) $credits에 판매함';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '$buyer에게 $qty $name을(를) $earned에 판매함';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return '중앙 창고를 $cost에 레벨 $level(으)로 업그레이드함';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return '정부 탐사, $radius m, 비용 $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return '헥스를 $name(으)로 변경 (품질 $quality, 비용 $cost)';
  }

  @override
  String get logToday => '오늘';

  @override
  String get logYesterday => '어제';

  @override
  String get look => '외형';

  @override
  String lv(Object p1) {
    return '레벨 $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      '공장에서 상품을 생산하거나 시장에서 구매한 뒤 중앙 창고에서 배송하세요. 배송 보상은 상품 가치보다 10~50 % 높습니다. 완료한 퀘스트 다음 날 새로운 퀘스트가 나옵니다.';

  @override
  String get makesHour => '시간당 생산량';

  @override
  String get mapBehindTheStatusBar => '상태 표시줄 뒤에 지도 표시';

  @override
  String get mapPanels => '지도 패널';

  @override
  String get market => '시장';

  @override
  String get marketAboveAsk => '시스템 ASK 가격보다 높습니다.';

  @override
  String marketAuthorization(Object amount) {
    return '승인 금액: $amount';
  }

  @override
  String get marketAuthorizationLabel => '승인 금액:';

  @override
  String get marketBackToMarket => '시장으로 돌아가기';

  @override
  String get marketBelowBid => '시스템 BID 가격보다 낮습니다.';

  @override
  String get marketBuyFromSystem => '시스템에서 구매';

  @override
  String get marketBuyOrderPlaced => '매수 주문 등록됨';

  @override
  String get marketBuyOrderUpdated => '매수 주문 업데이트됨';

  @override
  String get marketBuyOrders => '매수 주문';

  @override
  String get marketEditBuyOrder => '매수 주문 수정';

  @override
  String get marketEscrowNote =>
      '승인된 금액은 에스크로처럼 시장 주문의 체결을 위해 예약됩니다. 미체결 수량은 주문 취소 시 또는 2일 후 환불됩니다. 가격을 수정하면 같은 가격의 오래된 주문 뒤로 이동합니다.';

  @override
  String get marketNoBuyOrders => '아직 플레이어 매수 주문이 없습니다.';

  @override
  String get marketNoneInStorage => '창고에 없음';

  @override
  String get marketNoneToSell => '판매할 물품이 없습니다.';

  @override
  String get marketNotEnoughCreditsOrRoom => '크레딧 또는 중앙 창고 공간이 부족합니다.';

  @override
  String get marketNothingToSell => '판매할 물품 없음';

  @override
  String get marketOrderCancelled => '주문 취소됨, 크레딧 반환됨';

  @override
  String get marketOrderFailed => '주문을 처리하지 못했습니다. 다시 시도하세요.';

  @override
  String get marketPlaceBuyOrder => '매수 주문 등록';

  @override
  String get marketPlayerPays => '플레이어가 지불';

  @override
  String get marketPricePerUnit => '개당 가격';

  @override
  String marketQuantity(Object qty) {
    return '수량: $qty';
  }

  @override
  String get marketSalesTax => '판매세';

  @override
  String marketSellUpTo(Object amount) {
    return '판매 · 최대 $amount';
  }

  @override
  String get marketSellingFills =>
      '판매할 때는 가장 좋은 주문부터 체결한 뒤 시스템에 판매합니다. 판매세는 판매자가 내며 구매는 면세입니다. 가격이 같으면 오래된 주문이 우선합니다.';

  @override
  String get marketSortAtoZ => 'A부터 Z까지';

  @override
  String get marketSortLowestTax => '가장 낮은 세금';

  @override
  String get marketSortYouOwn => '보유 중';

  @override
  String get marketSystemPays => '시스템이 지불';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return '판매자는 $minPct~$maxPct %의 판매세를 냅니다. 생산하는 회사가 적은 상품일수록 세율이 낮습니다. 구매는 면세입니다.';
  }

  @override
  String get marketTaxShort => '세금';

  @override
  String get marketTheSystem => '시스템';

  @override
  String get marketTutBuyBody =>
      '시스템은 항상 이 가격에 판매하며 구매는 면세입니다. 여기를 눌러 첫 번째 교육 과정에 필요한 책 10권을 구매하세요.';

  @override
  String marketYouHave(Object amount) {
    return '보유: $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return '보유 $owned · 여유 공간 $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return '내 매수 주문: $qty, 가격 $price';
  }

  @override
  String get marketYourBuyOrders => '내 매수 주문';

  @override
  String get masterOnOffForAllGame => '모든 게임 알림을 켜고 끄는 기본 설정';

  @override
  String maximumHelper(Object max) {
    return '최대: $max';
  }

  @override
  String memberSince(Object p1) {
    return '가입일: $p1';
  }

  @override
  String minLeft(Object p1) {
    return '$p1분 남음';
  }

  @override
  String get more => '더 보기';

  @override
  String get moreOverflow => '더 보기 / 넘침';

  @override
  String moreWaiting(Object p1) {
    return '$p1명 더 대기 중';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '$p2로 +$p1 % 추가';
  }

  @override
  String get mostEverMade => '역대 최고 생산량';

  @override
  String get moveHere => '여기로 이동';

  @override
  String get moveYourCampus => '캠퍼스 이전';

  @override
  String get moveYourCampusHere => '캠퍼스를 여기로 옮기겠습니까?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return '$p1 후 이동 완료. 공장은 그때까지 멈춥니다.';
  }

  @override
  String get myCountry => '내 국가';

  @override
  String get myLocation => '내 위치';

  @override
  String get nameMustBe20CharactersOr => '이름은 20자 이하여야 합니다';

  @override
  String get nameYourCompany => '회사 이름 정하기';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return '책 $p1권 필요, 보유 $p2권';
  }

  @override
  String needsCredits(Object amount) {
    return '$amount 필요';
  }

  @override
  String get netProfitH => '순이익 / h';

  @override
  String get newCompanyName => '새 회사 이름';

  @override
  String get next => '다음';

  @override
  String nextBonusOnDay(Object p1) {
    return '다음 보너스: $p1일째';
  }

  @override
  String get nextLevel => '다음 레벨';

  @override
  String noAtThisSpot(Object p1) {
    return '이곳에는 $p1이(가) 없습니다.';
  }

  @override
  String get noCampusYet => '아직 캠퍼스가 없습니다';

  @override
  String get noFpsLimit => 'FPS 제한 없음';

  @override
  String get noHexesLeftHere => '이곳에는 남은 헥스가 없습니다.';

  @override
  String get noHexesYetSurveyOnThe =>
      '아직 헥스가 없습니다. 지도에서 탐사한 다음 색이 더 뜨거운 곳에 건설하세요.';

  @override
  String get noLocationYet => '아직 위치 없음';

  @override
  String get noOneHasMadeAnyYet => '아직 아무도 생산하지 않았습니다. 첫 번째가 되어 보세요.';

  @override
  String get noPriceData => '가격 데이터 없음';

  @override
  String get noQuestsRightNow => '현재 퀘스트 없음';

  @override
  String get noSupervisor => '감독관 없음';

  @override
  String get noTabsPinnedAllAppearIn => '고정된 탭 없음: 모두 더 보기에 표시됩니다';

  @override
  String get notAvailable => '해당 없음';

  @override
  String get notEnoughCredits => '크레딧 부족';

  @override
  String get notEnoughCreditsYet => '아직 크레딧 부족';

  @override
  String get notEnoughYet => '아직 부족함';

  @override
  String get notForSaleForDarkMatter => '판매 불가: 암흑 물질 연구용';

  @override
  String get notNow => '지금은 안 함';

  @override
  String get nothingFound => '검색 결과 없음';

  @override
  String get nothingYet => '아직 없음';

  @override
  String get notifications => '알림';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return '현재 +$p1 % · $p3 중 $p2 보유';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p2 중 $p1 완료';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '창고에 $p1 / $p2 · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '별 $p1 / $p2';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 / $p2개 ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      '한 달에 한 번, 헥스 배치와 마찬가지로 현재 위치에서 100 m 이내에서 진행합니다. 24시간이 걸립니다.';

  @override
  String get oneLevel => '1레벨';

  @override
  String get onePlaceInClass => '교육 자리 1개 추가';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      '한 번에 감독관 한 명이 교육받고 나머지는 대기열에서 기다립니다. 캠퍼스 레벨이 오르면 대기 자리가 늘어납니다. 대기 중인 감독관을 드래그해 순서를 바꾸고 취소하면 모든 자원을 돌려받습니다. 여기를 탭하면 목록을 볼 수 있습니다.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      '한 명이 교육 중이며 나머지는 대기합니다. 캠퍼스 레벨이 오르면 대기 자리가 늘어납니다. 드래그해 순서를 바꿀 수 있고 대기 중인 교육을 취소하면 전액 돌려받습니다. 시작한 교육은 취소할 수 없습니다.';

  @override
  String get onlyLettersAllowed => '문자, 숫자, 공백 및 . , [ ] ( ) - 만 사용할 수 있습니다';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => '불투명도';

  @override
  String get opacityPalette => '불투명도 · 팔레트';

  @override
  String get openAppSettings => '앱 설정 열기';

  @override
  String get openLocationSettings => '위치 설정 열기';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes는 실제 지도를 이용하는 게임이므로 앱이 열려 있는 동안에만 위치를 사용합니다. 주변 지도 표시와 탐사, 건설, 캠퍼스 방문 시 거리 확인을 위한 것입니다.\n\n위치는 해당 작업을 할 때만 게임 서버로 전송됩니다. 광고에 사용하거나 판매하지 않으며 앱이 닫혀 있을 때는 수집하지 않습니다. 다른 플레이어에게는 배치한 헥스와 캠퍼스만 보이고 실제 위치는 보이지 않습니다.\n\n자세한 내용은 더보기 › 개인정보 처리방침에서 확인하세요.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes는 실제 지도를 사용하므로 휴대전화의 위치 기능을 켜야 합니다.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes는 실제 지도를 사용하므로 앱을 여는 동안 정확한 위치가 필요합니다.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes에는 정확한 위치가 필요합니다. 헥스와 탐사는 실제로 서 있는 위치에 따라 결정됩니다. 대략적인 위치는 수 km 차이 날 수 있습니다.';

  @override
  String opensAtCampusLevel(Object p1) {
    return '캠퍼스 레벨 $p1에서 열림';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap 기여자';

  @override
  String get other => '기타';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '최대 효율 +$p2 % 중 +$p1 %';
  }

  @override
  String get overall => '전체';

  @override
  String get password => '비밀번호';

  @override
  String get perDay => '하루당: ';

  @override
  String perUnit(String p1, String p2) {
    return '단위당 $p1$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '단위당 $p1(세금 $p2% 포함)';
  }

  @override
  String get performance => '성능';

  @override
  String get pinToBar => '막대에 고정';

  @override
  String get pinnedTabsDragToReorder => '고정된 탭(드래그해 순서 변경)';

  @override
  String get placeHere => '여기에 배치';

  @override
  String get placeIt => '배치';

  @override
  String get placeOrder => '주문 등록';

  @override
  String get placeYourCampus => '캠퍼스 배치';

  @override
  String get placeYourCampusHere => '여기에 캠퍼스를 배치하겠습니까?';

  @override
  String get placeYourCampusOnTheMap => '먼저 지도에 캠퍼스를 배치하세요. 공장은 그 안에 건설됩니다.';

  @override
  String get plants => '공장';

  @override
  String get plantsSitInsideYourCampusAnd =>
      '공장은 캠퍼스 안에 지어지며 원자재를 더 가치 있는 상품으로 가공합니다. 예를 들어 목재를 판재로 만들고 다시 가구로 만듭니다. 중앙 창고의 원료와 전기가 필요하므로 태양광·풍력 발전 단지 또는 발전소로 전기를 생산하세요.';

  @override
  String get playGamesFailed => 'Play Games 로그인 실패. Google로 로그인을 사용하세요.';

  @override
  String get player => '플레이어';

  @override
  String get playersPaidDailyAverageDashed => '유료 플레이어(일일 평균, 점선)';

  @override
  String get pleaseTryAgain => '다시 시도하세요.';

  @override
  String get powerSupply => '전력 공급';

  @override
  String get powerSupplyInfo =>
      '가동 중인 공장에 필요한 전기 중 지금 생산되는 비율입니다. 0 % 전력 없음, 100 % 딱 충분, 100 % 초과는 필요보다 많음. 50 %까지 빨강, 75 %까지 주황, 그 이상은 초록.';

  @override
  String get priceHistory => '가격 기록';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get production => '생산';

  @override
  String get productionLabel => '생산';

  @override
  String get profileSettingsOverflow => '프로필, 설정 및 기타 옵션';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 / $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => '정식 게임 구매';

  @override
  String get putTantalum180mIntoResearchEvery =>
      '탄탈럼-180m을 연구에 투입하세요. 레벨마다 회사의 모든 생산량이 영구적으로 1 % 증가합니다.';

  @override
  String get quality => '품질';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · 품질 $p2 %';
  }

  @override
  String get qualityIsLow => '품질이 낮습니다. 탐사 결과를 확인하세요. 색이 뜨거울수록 좋습니다.';

  @override
  String qualityLease(Object lease, Object quality) {
    return '품질 $quality % · $lease';
  }

  @override
  String get quantity => '수량';

  @override
  String get questsAreExtraEachOnePays2 =>
      '퀘스트는 추가 과제입니다. 완료하면 각각 보상을 받고 그중 하나는 항상 빠르게 끝납니다. 자정(UTC)에 종료되며 매일 새 퀘스트가 나옵니다. 연속 기록에는 영향을 주지 않습니다.';

  @override
  String get queue => '대기열:';

  @override
  String radiusM(Object p1) {
    return '반경: $p1 m';
  }

  @override
  String get rank => '순위';

  @override
  String get rankedByCampusLevel => '캠퍼스 레벨 기준 순위입니다.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return '캠퍼스 레벨 $p1에 도달하면 다음 단계를 볼 수 있습니다';
  }

  @override
  String get recall => '회수';

  @override
  String get removeFromBar => '막대에서 제거';

  @override
  String get removeThisCompanyAndAllIts => '이 회사와 모든 데이터 삭제';

  @override
  String renew(Object p1) {
    return '갱신 $p1';
  }

  @override
  String renew2(Object p1) {
    return 'ꞓ$p1에 갱신';
  }

  @override
  String renew3(Object p1) {
    return '갱신: $p1';
  }

  @override
  String renewAll(Object p1) {
    return '모두 갱신 $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return '모두 갱신: 건설하거나 마지막 갱신한 뒤 하루가 지나야 갱신할 수 있습니다(다음 가능까지 $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return '$p1시간 후 갱신 가능';
  }

  @override
  String get renewingSetsItBackTo902 =>
      '갱신하면 임대 기간이 90일로 돌아갑니다. 지난 날짜가 많을수록 가격이 올라 30일째부터 최대가 됩니다. 만료 직전에 갱신하면 같은 비용으로 더 긴 기간을 확보할 수 있습니다.';

  @override
  String get report => '신고';

  @override
  String get reportThisCompany => '이 회사 신고';

  @override
  String get research => '연구';

  @override
  String get resetToDefault => '기본값으로 초기화';

  @override
  String get resetToDefault2 => '기본값으로 초기화';

  @override
  String get resources => '자원';

  @override
  String get resourcesLabel => '자원';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get retry => '다시 시도';

  @override
  String rewardAmount(Object amount) {
    return '보상: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return '총 $p1단위의 공간이 있습니다. 전기는 kWh 단위로 계산합니다.';
  }

  @override
  String get salesTax => '판매세';

  @override
  String get save => '저장';

  @override
  String get score => '점수';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      '점수: 회사의 총가치(크레딧, 창고, 모든 건물).';

  @override
  String get seeTheFirstStepsAgain => '첫 단계 다시 보기';

  @override
  String get seeThroughTabBarOnThe => '지도 위 투명 탭 표시줄';

  @override
  String get sell => '판매';

  @override
  String sellItem(Object item) {
    return '$item 판매';
  }

  @override
  String get settings => '설정';

  @override
  String get ship => '출하';

  @override
  String get showOlder => '이전 항목 보기';

  @override
  String get signInWithGoogle => 'Google로 로그인';

  @override
  String get signInWithPlayGames => 'Play Games로 로그인';

  @override
  String get signInWithYourGoogleAccount =>
      '플레이하려면 Google 계정으로 로그인하세요. 처음이신가요? 다음으로 회사 이름을 정합니다.';

  @override
  String get skipTutorial => '튜토리얼 건너뛰기';

  @override
  String get slideToInvest => '밀어서 투자';

  @override
  String get slideToSurveyTheLandAround =>
      '슬라이드해 십자 표시 주변 토지를 조사하세요. 지도에 색이 표시되며 따뜻한 색일수록 사탕무 품질이 좋습니다. 지도를 드래그해 주변을 살펴보세요.';

  @override
  String get slideToUpgrade => '밀어서 업그레이드';

  @override
  String soldFor(Object p1, Object p2) {
    return 'ꞓ$p1$p2에 판매';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '$qty × $name 판매 완료';
  }

  @override
  String get somethingWentWrongHereTapTo => '문제가 발생했습니다. 탭하여 다시 불러오세요.';

  @override
  String get sortLease => '임대';

  @override
  String get sortOutput => '생산량';

  @override
  String get sortQuality => '품질';

  @override
  String get staffSupplies => '직원 물품';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return '충분히 공급받는 직원은 전체 생산량을 높입니다. 충족한 필요 조건마다 +$p1 %가 적용됩니다. 게이지가 가득 차면 $p2일 동안 유지되며 절반 이상일 때 모든 보너스가 적용됩니다. 캠퍼스를 성장시키면 새로운 필요 조건이 열립니다.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name 레벨 $level';
  }

  @override
  String get standby => '대기';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2은(는) 창고에 남습니다';
  }

  @override
  String get storage => '창고';

  @override
  String get storageIsFullHexesAndPlants => '창고가 가득 찼습니다: 헥스와 공장의 상품 추가가 중단됩니다';

  @override
  String get strong => '강함';

  @override
  String get subtle => '은은함';

  @override
  String get sugarBeet => '사탕무';

  @override
  String get supervisor => '감독관';

  @override
  String supervisor2(Object p1, Object p2) {
    return '감독관: $p1(+$p2 %)';
  }

  @override
  String get supervisors => '감독관';

  @override
  String supervisorsAppointed(Object p1) {
    return '감독관 / $p1명 배치됨';
  }

  @override
  String supplied(Object p1, Object p2) {
    return '공급 완료: $p1 $p2';
  }

  @override
  String get supplies => '보급품';

  @override
  String get supply => '공급';

  @override
  String supplyQty(Object qty) {
    return '$qty 공급';
  }

  @override
  String get surveyFailed => '조사 실패';

  @override
  String get surveyHeatmap => '탐사 히트맵';

  @override
  String get surveyHere => '여기서 탐사';

  @override
  String get surveySettings => '탐사 설정';

  @override
  String surveyTax(Object p1) {
    return '탐사세: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      '탐사는 정부가 수행합니다. 회사가 발전할수록 더 넓은 지역의 탐사를 허용하며, 흥미롭게도 그 기준은 캠퍼스 레벨입니다.';

  @override
  String get switchProduct => '생산품 변경';

  @override
  String get switchProductCostsOneLeaseRenewal => '생산품 변경(임대 갱신 1회 비용)';

  @override
  String get switchedOffSwitchItOnTo => '꺼짐. 작동하려면 켜세요.';

  @override
  String get system => '시스템';

  @override
  String get systemBuysAtBid => '시스템 매입가(BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return '시스템 가격 $p1$p2(그보다 높은 구매 주문 없음)';
  }

  @override
  String get systemSellsAtAsk => '시스템 판매 가격(ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd => '3–25개의 글자, 숫자, 공백 및 . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => '계속';

  @override
  String get tRequired => '필수';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => '캠퍼스';

  @override
  String get tabCompany => '회사';

  @override
  String get tabCountries => '국가';

  @override
  String get tabHexes => '육각형';

  @override
  String get tabLeaderboard => '순위표';

  @override
  String get tabMap => '지도';

  @override
  String get tabMarket => '시장';

  @override
  String get tabProduction => '생산';

  @override
  String get tabRewards => '보상';

  @override
  String get tabStorage => '창고';

  @override
  String get tabTantalum => '탄탈럼';

  @override
  String get tantalum => '탄탈럼';

  @override
  String get tantalum180m => '탄탈럼-180m';

  @override
  String get tantalumRank => '탄탈럼 순위';

  @override
  String get tapTheTopBarToOpen => '상단 막대를 눌러 회사 열기';

  @override
  String get termsOfUse => '이용약관';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => '텍스트 색상';

  @override
  String get thankYouAModeratorWillLook => '감사합니다. 운영자가 검토할 것입니다.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      '캠퍼스 그림과 작은 아이콘은 이 게임을 위해 제작되었습니다. 다른 이미지는 아래 라이선스에 따라 사용된 사진이며 자르기 및 크기 조정이 적용되었습니다. 사진을 탭하면 출처 링크를 복사할 수 있습니다.';

  @override
  String get theEducationQueue => '교육 대기열';

  @override
  String get theGesturePillOrTheBack =>
      '제스처 막대 또는 뒤로/홈 버튼입니다. 화면 아래에서 위로 밀어 사용하세요.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return '헥스가 제거되고 장소가 비워집니다. 남은 임대 가치의 30 %를 돌려받습니다: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return '헥스가 $p1 m 떨어져 있습니다. 100 m 이내에서 건설하세요.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return '헥스가 해제되어 누구나 그곳에 건설할 수 있습니다. 남은 임대 가치의 30 %인 ꞓ$p1을 돌려받습니다.';
  }

  @override
  String get theLast7DaysTapA => '최근 7일. 장소를 누르면 지도에서 볼 수 있습니다.';

  @override
  String get theMapButtons => '지도 버튼';

  @override
  String get theMapShowsUnderTheBottom =>
      '지도는 아래쪽 탭 뒤로 표시되며 다른 화면에는 각자의 배경이 있습니다';

  @override
  String get theMoreTabHoldsEveryOther =>
      '\'더보기\' 탭에는 다른 모든 페이지와 설정이 있습니다. 설정에서 자주 사용하는 탭을 하단 바에 고정할 수 있습니다. 이 튜토리얼은 언제든 더보기 › 설정 › 게임 › 튜토리얼에서 다시 볼 수 있습니다.';

  @override
  String get theOneCompanyThatMadeThe =>
      '가장 많이 생산한 회사입니다. 탄탈럼 순위표는 회사들이 연구에 투입한 양으로 순위를 매깁니다.';

  @override
  String get theOverallScoresOfEveryCompany => '한 국가에 속한 모든 회사의 총점 합계입니다.';

  @override
  String get theQueueIsFullWaitFor => '대기열이 가득 찼습니다: 빈자리를 기다리세요';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      '알려진 가장 희귀한 자연 동위원소입니다. 붕괴가 관측된 적이 없습니다. 동위원소 연구소에서 탄탈럼과 슈퍼컴퓨터로 생산합니다. 판매할 수 없으며 캠퍼스의 암흑 물질 연구에 투입할 수만 있습니다. 연구 레벨마다 전체 생산량이 영구적으로 1 % 증가합니다. 감독관 500명 모두 석사 학위를 얻으면 연구가 열립니다(캠퍼스 레벨 50).';

  @override
  String get theRealWorldIsYourMap =>
      '현실 세계가 곧 당신의 지도입니다. 회사를 운영하며 좋은 땅을 찾고, 헥스를 임대하고 생산물을 판매하세요.\n\n이 튜토리얼은 언제든 더보기 › 설정 › 게임 › 튜토리얼에서 다시 볼 수 있습니다.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 이어서 슬라이드하여 건설하세요.';
  }

  @override
  String get thisBuildHasNoThirdParty => '이 빌드에는 타사 이미지가 없습니다.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return '이 변경에는 ꞓ$p1이(가) 듭니다(보유: ꞓ$p2). 이후 변경할 때마다 추가로 ꞓ$p3이(가) 더 듭니다.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      '이것이 헥스의 생산물입니다. 처음에는 사탕무를 생산합니다. 거의 어디서나 잘 자라고 모든 회사에서 사용할 수 있습니다. 이후 여기에서 다른 자원을 선택하고 옆에서 다른 분류로 전환할 수 있습니다.';

  @override
  String get thisNeedsPreciseLocation => '정확한 위치가 필요합니다';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return '달성 조건: ꞓ$p1$p2, 중앙 창고 레벨 $p3';
  }

  @override
  String get todaySRewardIsYoursCome => '오늘의 보상을 받았습니다. 내일 다시 오세요.';

  @override
  String get todayYouGet => '오늘 받는 보상';

  @override
  String get tooFar => '너무 멀어요';

  @override
  String get topBar => '상단 막대';

  @override
  String topUpdates(Object top) {
    return '상위 $top명 · 5분마다 갱신';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return '상위 $p1명 · 5분마다 갱신';
  }

  @override
  String get train => '훈련';

  @override
  String get trainASupervisor => '감독관 교육';

  @override
  String trainingFor(Object p1) {
    return '$p1 훈련';
  }

  @override
  String get trainingSlot => '교육 슬롯:';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get turnOnLocation => '위치 켜기';

  @override
  String get turnOnPreciseLocation => '정확한 위치 켜기';

  @override
  String get tutorial => '튜토리얼';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => '무제한';

  @override
  String get unlink => '연결 해제';

  @override
  String unlink2(Object p1) {
    return '$p1 연결을 해제하시겠습니까?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 연결이 해제되었습니다.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return '캠퍼스 레벨 $p1에서 해제';
  }

  @override
  String get unlockFullGame => '정식 게임 해제';

  @override
  String get unlocks => '잠금 해제';

  @override
  String unlocksAtCampus(Object p1) {
    return '캠퍼스 $p1에서 해제';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return '모든 필요 조건 충족 시 최대 +$p1 %';
  }

  @override
  String get update => '업데이트';

  @override
  String get updatedTerms => '업데이트된 약관';

  @override
  String get updatesTheCurrentHeatmapImmediately => '현재 히트맵을 즉시 업데이트합니다.';

  @override
  String get upgradeFailed => '업그레이드 실패';

  @override
  String upgradeToLevel(Object level) {
    return '레벨 $level(으)로 업그레이드';
  }

  @override
  String get usePreciseLocation => '정확한 위치 사용';

  @override
  String get outputH => '생산량 / h';

  @override
  String get valueH => '가치 / h';

  @override
  String valuePerHourWithout(Object value) {
    return '시간당 가치: 감독관 없이 $value';
  }

  @override
  String get view => '보기';

  @override
  String get visit => '방문';

  @override
  String get visitDone => '방문 완료: 이번 주 회사가 최대 속도로 운영됩니다';

  @override
  String get visitToGetBackTo100 => '방문하여 100 %로 복구';

  @override
  String get waiting => '대기 중';

  @override
  String waitingForInCentralStorage(Object p1) {
    return '중앙 창고의 $p1을(를) 기다리는 중.';
  }

  @override
  String get waitingForLocation => '위치 정보 대기 중…';

  @override
  String waitingReadyIn(Object p1) {
    return '대기 중 · $p1 후 준비 완료';
  }

  @override
  String get warning => '경고';

  @override
  String get weeklyVisit => '주간 방문';

  @override
  String get welcomeBackTheDeletionOfYour => '돌아오신 것을 환영합니다! 회사 삭제가 취소되었습니다.';

  @override
  String welcomeName(Object name) {
    return '환영합니다, $name!';
  }

  @override
  String get welcomeToOpenres => 'OpenRes에 오신 것을 환영합니다';

  @override
  String get whatTheGameTellsYouAbout => '게임 알림 내용';

  @override
  String get whenTheStatusBarShowsThe => '상태 표시줄이 보일 때 지도는 단색 띠 대신 그 뒤에 표시됩니다.';

  @override
  String get whyAreYouReportingItA =>
      '이 회사를 신고하는 이유는 무엇인가요? 관리자가 검토하며 신고자 신원은 회사에 알려지지 않습니다.';

  @override
  String get workingItTakesItsInputsFrom =>
      '작동 중: 중앙 창고에서 원료를 가져오고 완제품을 다시 창고에 넣습니다.';

  @override
  String worth(Object p1) {
    return '가치 $p1';
  }

  @override
  String get you => '나';

  @override
  String get youAreUsingMoreElectricityThan => '전기 생산량보다 소비량이 많습니다';

  @override
  String get youCanLinkItAgainLater =>
      '나중에 다시 연결할 수 있습니다. 회사에는 다른 로그인 방법이 남아 있어야 합니다.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return '$p1에 다시 이전할 수 있습니다.';
  }

  @override
  String get youGotToday => '오늘 받은 보상';

  @override
  String get youHave => '보유량';

  @override
  String youHave2(Object p1, Object p2) {
    return '보유: $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor => '이 훈련을 받을 수 있는 감독관이 없습니다';

  @override
  String get youMissedYesterdayYourStreakIs =>
      '어제 놓쳤지만 연속 기록은 유지되고 있습니다. 오늘 보상을 받아 이어 가세요.';

  @override
  String get youWillPay => '지불할 금액:';

  @override
  String get youWillReceive => '받을 금액:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return '캠퍼스의 최대 허용 거리는 $p1 m입니다. 캠퍼스 레벨마다 100 m 증가합니다(레벨 50에서는 5 km).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      '캠퍼스는 50레벨까지 있습니다. 레벨을 올리려면 크레딧과 창고의 재료가 필요하며 새로운 자원과 공장이 해제됩니다. 매주 한 번 200 m 이내에서 방문하세요. 방문하지 않은 주마다 생산량이 10 % 감소하며 최소 30 %까지 내려갑니다.';

  @override
  String get yourCampusHighest => '캠퍼스가 최고 레벨입니다';

  @override
  String get yourCampusIsYourCompanyS2 =>
      '캠퍼스는 회사의 본거지입니다. 7개의 헥스로 이루어져 있으며 텐트촌에서 기업 단지로 발전합니다. 지도를 열고 현재 위치에서 100 m 이내에 헥스처럼 설치하세요.';

  @override
  String get yourCampusIsYourHomeOn =>
      '캠퍼스는 지도상의 본거지입니다. 주변 원 안의 원하는 위치에 십자 표시가 오도록 지도를 옮긴 뒤 여기서 슬라이드해 배치하세요.';

  @override
  String get yourCampusMovesToThese72 =>
      '캠퍼스가 이 7개 헥스로 이전합니다. 24시간이 걸립니다. 완료 전까지 공장은 멈추지만 헥스는 계속 생산합니다. 완료 전에 언제든 취소할 수 있습니다. 다음 이전은 완료 30일 후 가능합니다.';

  @override
  String get yourCampusTakesThese7Hexes =>
      '캠퍼스는 이 7개 헥스를 차지합니다. 한 달에 한 번 옮길 수 있습니다.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return '회사와 모든 데이터(캠퍼스, 헥스, 공장, 창고)는 $p1일 후 삭제됩니다. 그동안 로그인하면 삭제가 취소됩니다. 회사 이름은 다시 사용할 수 있게 됩니다.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      '회사와 모든 데이터(캠퍼스, 헥스, 공장, 창고)가 지금 삭제됩니다. 되돌릴 수 없습니다. 회사 이름은 다시 사용할 수 있게 됩니다.';

  @override
  String get yourCompanyCardWithItsStats => '통계가 포함된 내 회사 카드';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return '회사가 $p1에 삭제되도록 예약되어 있습니다. 다시 로그인하면 취소됩니다.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return '회사 이름이 $p1(으)로 변경되었습니다';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return '회사가 $p1에 삭제됩니다. 취소하려면 그전에 로그인하세요.';
  }

  @override
  String get yourCreditsAreNotShownOn => '크레딧이 상단 막대나 지도에 표시되지 않습니다';

  @override
  String get yourHexesFillCentralStorageAround =>
      '헥스는 24시간 내내 중앙 창고에 자원을 공급합니다. 사탕무를 탭해 일부를 판매하세요. 창고는 모든 상품이 하나의 전체 용량을 공유하며 가득 차면 생산이 중단되므로, 성장에 맞춰 업그레이드하세요.';

  @override
  String get yourLocation => '내 위치';

  @override
  String get yourPassword => '내 비밀번호';

  @override
  String get yourPlants => '내 공장';

  @override
  String get yours => '내 것';

  @override
  String get zoomIn => '확대';

  @override
  String get zoomOut => '축소';

  @override
  String nextVisitWithin(String duration) {
    return '다음 방문 기한: $duration';
  }

  @override
  String requiredAmount(String amount) {
    return '필요: $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: 업적';
  }

  @override
  String levelsCount(String count) {
    return '$count개 레벨';
  }

  @override
  String get age => '나이';

  @override
  String daysShort(String n) {
    return '$n일';
  }

  @override
  String get overallRank => '전체 순위';

  @override
  String get hexesRank => '헥스 순위';

  @override
  String qualityShort(String q) {
    return '품 $q%';
  }

  @override
  String get newUpdateAvailable => '새 업데이트가 있습니다';

  @override
  String fastestRefreshRate(String hz) {
    return '화면의 최고 주사율로 실행$hz. 더 부드럽지만 배터리를 더 사용합니다.';
  }

  @override
  String newVersionReady(String app) {
    return 'Google Play에 새 버전의 $app이(가) 나왔습니다. 최신 수정 사항과 기능을 이용하려면 업데이트하세요.';
  }

  @override
  String get best => '최고';

  @override
  String get thirtyDayBonus => '30일 보너스';

  @override
  String unlocksAtCampusLevel(String level) {
    return '캠퍼스 레벨 $level에서 해제';
  }

  @override
  String get sevenDayBonus => '7일 보너스';

  @override
  String get notifOrderFilled => '구매 주문 체결';

  @override
  String get notifEducationDone => '교육 완료';

  @override
  String get notifLeasesEnding => '3일 이내 만료되는 임대 계약';

  @override
  String get notifCampusMoved => '캠퍼스 이전 완료';

  @override
  String get notifStorageFilling => '중앙 창고가 차고 있습니다';

  @override
  String get notifStorageFull => '중앙 창고가 가득 찼습니다';

  @override
  String get bestPriceOnly => '최고 가격만';

  @override
  String upToPercentLess(Object pct) {
    return '최대 $pct % 감소';
  }

  @override
  String get googleNotSetUpVersion =>
      '이 앱 버전에는 아직 Google 로그인이 설정되지 않았습니다(오류 10).';

  @override
  String get noConnectionGoogle => 'Google에 연결할 수 없습니다. 인터넷을 확인하고 다시 시도하세요.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google 로그인 실패($code). 다시 시도하세요.';
  }

  @override
  String get appleSignInFailed => 'Apple 로그인에 실패했습니다. 다시 시도하세요.';

  @override
  String get signInFailed => '로그인 실패';

  @override
  String get couldNotReachServer => '서버에 연결할 수 없습니다. 네트워크를 확인하세요.';

  @override
  String serverError(String code) {
    return '서버 오류($code)';
  }

  @override
  String get couldNotDoThat => '작업에 실패했습니다. 다시 시도하세요.';

  @override
  String get downToSystemPrice => '시스템 가격까지';

  @override
  String get reportReasonInsults => '모욕, 혐오 발언, 욕설, 타인 조롱, 성적인 표현 또는 선전';

  @override
  String get gameAlerts => '게임 알림';

  @override
  String get solarFarm => '태양광 발전소';

  @override
  String get windFarm => '풍력 발전소';

  @override
  String get reasonOffensiveName => '모욕적인 회사 이름';

  @override
  String get reasonCheating => '부정행위';

  @override
  String get reasonCheatingDetail => '위치 조작, 봇 또는 여러 회사 운영';

  @override
  String get reasonSomethingElse => '기타';

  @override
  String get reasonSomethingElseDetail => '관리자가 확인해야 할 다른 문제';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '임대 $countString건 갱신: 각 90일',
      one: '임대 1건 갱신: 각 90일',
    );
    return '$_temp0';
  }

  @override
  String cancelLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '임대 $countString건 취소',
      one: '임대 1건 취소',
    );
    return '$_temp0';
  }

  @override
  String cancelledLeases(int count, String refund) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '임대 $countString건 취소: $refund 환급',
      one: '임대 1건 취소: $refund 환급',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => '알 수 없는 작성자';

  @override
  String get gpsPrivacyText =>
      'OpenRes는 실제 지도를 이용하는 게임이므로 앱이 열려 있는 동안에만 위치를 사용합니다. 주변 지도 표시와 탐사, 건설, 캠퍼스 방문 시 거리 확인을 위한 것입니다.\n\n위치는 해당 작업을 할 때만 게임 서버로 전송됩니다. 광고에 사용하거나 판매하지 않으며 앱이 닫혀 있을 때는 수집하지 않습니다. 다른 플레이어에게는 배치한 헥스와 캠퍼스만 보이고 실제 위치는 보이지 않습니다.\n\n자세한 내용은 더보기 › 개인정보 처리방침에서 확인하세요.';

  @override
  String get noSupervisorBase => '감독관 없음: 기본 생산량만 생산합니다';

  @override
  String get supervisorAppointed => '감독관 배치 완료';

  @override
  String get supervisorWentBack => '감독관이 캠퍼스로 돌아갔습니다';

  @override
  String get startPlaying => '게임 시작';

  @override
  String get nothingHereYet => '아직 아무것도 없습니다';

  @override
  String get heatmapClassic => '클래식';

  @override
  String get heatmapCold => '차가운 색';

  @override
  String get heatmapContrast => '대비';

  @override
  String get suffixDc => 'Dc';

  @override
  String get suffixNo => 'No';

  @override
  String get suffixOc => 'Oc';

  @override
  String get suffixSp => 'Sp';

  @override
  String get suffixSx => 'Sx';

  @override
  String get suffixQi => 'Qi';

  @override
  String get suffixQ => 'Q';

  @override
  String get suffixT => 'T';

  @override
  String get suffixB => 'B';

  @override
  String get suffixM => 'M';

  @override
  String get suffixK => 'K';

  @override
  String get worthHelp =>
      '건설 비용과 임대료를 더한 뒤 시간당 가치로 나누면 투자금을 회수하는 데 필요한 시간이 나옵니다. 임대 기간은 2,160시간이므로 판매세를 고려해 훨씬 짧은 회수 시간을 목표로 하세요.';

  @override
  String get catRawOres => '원광석';

  @override
  String get catForestry => '임업';

  @override
  String get catAgriculture => '농업';

  @override
  String get catLivestock => '축산';

  @override
  String get catFish => '생선';

  @override
  String get catPower => '전력';

  @override
  String get groupRawMaterials => '원자재';

  @override
  String get groupProducts => '제품';

  @override
  String get groupSpecial => '특수';

  @override
  String get achTitleCampus => '캠퍼스';

  @override
  String get achTitleAge => '베테랑';

  @override
  String get achTitleBalance => '거물';

  @override
  String get achTitleValue => '최고 점수';

  @override
  String get achTitleHexes => '토지 소유자';

  @override
  String get achTitlePlants => '산업가';

  @override
  String get achTitleMasters => '아카데미';

  @override
  String get achTitleTantalum => '동위원소 사냥꾼';

  @override
  String get achTitleDarkMatter => '암흑 물질';

  @override
  String get achTitleSurveys => '측량사';

  @override
  String get achTitleTrader => '상인';

  @override
  String get achTitleStorage => '창고 관리자';

  @override
  String get achTitleStreak => '충성 플레이어';

  @override
  String get achDescCampus => '캠퍼스 레벨 달성';

  @override
  String get achDescAge => '계정 사용 기간';

  @override
  String get achDescBalance => '계정 잔액';

  @override
  String get achDescValue => '회사 가치';

  @override
  String get achDescHexes => '임대한 헥스';

  @override
  String get achDescPlants => '공장 레벨 총합';

  @override
  String get achDescMasters => '석사 학위 감독관';

  @override
  String get achDescTantalum => '생산한 탄탈럼-180m';

  @override
  String get achDescDarkMatter => '암흑 물질 연구 레벨';

  @override
  String get achDescSurveys => '정부 조사 횟수';

  @override
  String get achDescTrader => '시장 거래 횟수';

  @override
  String get achDescStorage => '중앙 창고 레벨';

  @override
  String get achDescStreak => '일일 보상 연속 기록';

  @override
  String get achLabelCampus => '캠퍼스 레벨';

  @override
  String get achLabelAge => '일';

  @override
  String get achLabelBalance => '크레딧';

  @override
  String get achLabelValue => '가치';

  @override
  String get achLabelHexes => '헥스';

  @override
  String get achLabelPlants => '공장 레벨';

  @override
  String get achLabelMasters => '석사 학위';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => '연구 레벨';

  @override
  String get achLabelSurveys => '조사';

  @override
  String get achLabelTrader => '거래';

  @override
  String get achLabelStorage => '창고 레벨';

  @override
  String get achLabelStreak => '연속 일수';

  @override
  String get achTitleQuests => '임무 달인';

  @override
  String get achDescQuests => '완료한 일일 퀘스트';

  @override
  String get achLabelQuests => '퀘스트';

  @override
  String get achTitleDeliveries => '배달원';

  @override
  String get achDescDeliveries => '완료한 배달';

  @override
  String get achLabelDeliveries => '배달';

  @override
  String get achTitleSupplies => '돌보미';

  @override
  String get achDescSupplies => '직원 보급, 게이지가 가득 찰 때마다';

  @override
  String get achLabelSupplies => '가득 채운 게이지';

  @override
  String get achTitleMoves => '유목민';

  @override
  String get achDescMoves => '캠퍼스 이전';

  @override
  String get achLabelMoves => '이전';

  @override
  String get achTitleBeta => '비공개 베타 테스터';

  @override
  String get achDescBeta => '비공개 테스트에 참여함';

  @override
  String get achTitleCredits => '엔딩 크레딧';

  @override
  String get achDescCredits => '이미지 출처를 확인함';

  @override
  String get achTitleLegal => '작은 글씨';

  @override
  String get achDescLegal => '이용약관과 개인정보 처리방침을 읽음';

  @override
  String get achTitlePolyglot => '다국어 달인';

  @override
  String get achDescPolyglot => '게임을 모든 언어로 플레이함';

  @override
  String get achHiddenLabel => '숨겨진 업적';

  @override
  String get achBetaThanks => '비공개 테스트에 참여해 OpenRes를 함께 만들어 주셔서 감사합니다!';

  @override
  String get highestLevel => ' (최고)';

  @override
  String get creditGroupFlags => '국기 및 앱 아이콘';

  @override
  String get creditGroupMapData => '지도 데이터';

  @override
  String get publicDomain => '퍼블릭 도메인';

  @override
  String get durExpired => '만료됨';

  @override
  String durDaysHours(String days, String hours) {
    return '$days 일 $hours h';
  }

  @override
  String durDays(String days) {
    return '$days 일';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min분 $sec초';
  }

  @override
  String durSec(String sec) {
    return '$sec초';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days일 $hours시간';
  }

  @override
  String leaseH(String hours) {
    return '$hours시간';
  }

  @override
  String durMin(String min) {
    return '$min분';
  }

  @override
  String durHours(String hours) {
    return '$hours시간';
  }

  @override
  String get leaseRenewed90 => '임대 갱신: 90일';

  @override
  String buyFromSystemAt(String price) {
    return '시스템에서 $price에 구매';
  }

  @override
  String get creditGroupItems => '아이템';

  @override
  String get creditGroupPlants => '공장';

  @override
  String get creditGroupOperations => '사업';

  @override
  String get creditGroupLand => '토지';

  @override
  String get todaysQuests => '오늘의 퀘스트';

  @override
  String deliveredOfCount(String done, String total) {
    return '$total개 중 $done개 배송 완료';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '감독관 $count명';
  }

  @override
  String educationSlots(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '교육 자리 $countString개',
      one: '교육 자리 1개',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return '$name을 위해 1명 교육';
  }

  @override
  String tabsPinned(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '탭 $countString개 고정됨',
      one: '탭 1개 고정됨',
    );
    return '$_temp0';
  }

  @override
  String gpsSeconds(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString초',
      one: '$countString초',
    );
    return '$_temp0';
  }

  @override
  String leasesEndWithin(int count, int days) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '임대 $countString건이 $days일 이내 만료',
      one: '임대 1건이 $days일 이내 만료',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count개 선택됨';
  }

  @override
  String hexesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '헥스 $countString개',
      one: '헥스 1개',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '시간당 $amount';
  }

  @override
  String get iDontAgree => '동의하지 않음';

  @override
  String streakAmount(String amount) {
    return ' · 연속 기록: $amount';
  }

  @override
  String questBuildHexes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 육각형 구역 $countString개 임대하기',
      one: '새 육각형 구역 1개 임대하기',
    );
    return '$_temp0';
  }

  @override
  String questSurvey(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정부 조사 $countString회 실시하기',
      one: '정부 조사 1회 실시하기',
    );
    return '$_temp0';
  }

  @override
  String questPlant(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '공장 $countString개 건설 또는 업그레이드하기',
      one: '공장 1개 건설 또는 업그레이드하기',
    );
    return '$_temp0';
  }

  @override
  String questEducate(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '감독관 $countString명 교육 보내기',
      one: '감독관 1명 교육 보내기',
    );
    return '$_temp0';
  }

  @override
  String questTrade(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '시장에서 거래 $countString회 하기',
      one: '시장에서 거래 1회 하기',
    );
    return '$_temp0';
  }

  @override
  String questRenew(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '육각형 구역 $countString개의 임대 갱신하기',
      one: '육각형 구역 1개의 임대 갱신하기',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => '캠퍼스 방문하기';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '육각형 구역에 감독관 $countString명 배치하기',
      one: '육각형 구역에 감독관 1명 배치하기',
    );
    return '$_temp0';
  }

  @override
  String questBuyOrder(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '시장에 구매 주문 $countString건 등록하기',
      one: '시장에 구매 주문 1건 등록하기',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => '캠퍼스에서 최소 1km 떨어진 곳 조사하기';

  @override
  String get questPlaceCampus => '캠퍼스 배치하기';

  @override
  String surveysDist(String dist) {
    return '조사 $dist';
  }

  @override
  String campusLevelReached(String level) {
    return '캠퍼스 레벨 $level 달성!';
  }

  @override
  String rewardBooksSuffix(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' 및 책 $countString권',
      one: ' 및 책 1권',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' / $unit';
  }

  @override
  String get restartForLanguage => '언어 변경 사항을 적용하려면 앱을 다시 시작해 주세요.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
