// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Хекс којем истекне закуп губи се. Обнова враћа трајање закупа на 90 дана.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Надзорник на хексу повећава његову производњу, а образовањем постаје учинковитији. Свака разина Кампуса доноси још 10 надзорника. За образовање су потребне књиге и кредити, а сваки корак захтијева претходни.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Надзорник побољшава производњу хекса: +25 % чак и без образовања, до +200 % с магистеријем. Додирните Додели како бисте аутоматски послали најбољег слободног надзорника.';

  @override
  String get above => 'Изнад: ';

  @override
  String get account => 'Налог';

  @override
  String get achievements => 'Постигнућа';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Постигнућа: $p1 од $p2';
  }

  @override
  String get active => 'АКТИВНО';

  @override
  String get activityLog => 'Дневник активности';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Додаје вредност од ꞓ$p1 на сат';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Додаје вредност од ꞓ$p1 на сат на разини 1';
  }

  @override
  String get all => 'Све';

  @override
  String get allLevels => 'Сви нивои';

  @override
  String get allowLocation => 'Дозволи локацију';

  @override
  String get allowPreciseLocation => 'Дозволи прецизну локацију';

  @override
  String get alongTheTopTheSatelliteHides =>
      'На врху: икона сателита приказује или скрива боје истраживања, а шестерокут приказује или скрива хексове и Кампусе. Десно: повратак на вашу локацију те повећавање и смањивање приказа. Зумирати можете и двама прстима.';

  @override
  String get alreadyHere => 'Већ овде';

  @override
  String get alwaysPresent => 'Увијек присутно';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 на сат';
  }

  @override
  String get anotherCompany => 'друга компанија';

  @override
  String get appAppearance => 'Изглед апликације';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple је повезан на iPhone уређају. Овде се уместо тога пријави преко Google налога.';

  @override
  String get appoint => 'Додели';

  @override
  String get appointed => 'Додељен';

  @override
  String get atTheBestPrice => 'По најбољој цени';

  @override
  String get back => 'Натраг';

  @override
  String get backToHexes => 'Назад на хексове';

  @override
  String get backgroundColour => 'Боја позадине';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Прије градње видите квалитету, вредност по сату, цијену градње и закуп од 90 дана. $p1';
  }

  @override
  String get beforeYouPlay => 'Пре играња';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Најбоља цијена $p1$p2: $p3 купује $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Црна: потпуно црни екрани (штеди батерију на OLED екранима).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 књига · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 књига';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 књига · $p3 · +$p4 % на хексу';
  }

  @override
  String get bottomBar => 'Доња трака';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Купљено $qty × $name';
  }

  @override
  String get build => 'Изгради';

  @override
  String get buildAPlant => 'Изгради фабрику';

  @override
  String get buildFailed => 'Изградња није успела';

  @override
  String get buildHere => 'Изгради овде';

  @override
  String get buildYourFirstHex => 'Изгради свој први хекс';

  @override
  String get buildingFailedTheHexIsOut =>
      'Градња није успјела: хекс је изван домета.';

  @override
  String built(Object p1) {
    return 'Изграђено: $p1!';
  }

  @override
  String get buyOrder => 'Налог за куповину';

  @override
  String get byTappingIAgreeYouAccept =>
      'Додиром на „Слажем се” прихваташ Услове коришћења и Правила приватности.';

  @override
  String get campus => 'Кампус';

  @override
  String campus2(Object p1) {
    return 'Кампус $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · разина Кампуса $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Кампус $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Разина $lv';
  }

  @override
  String get campusLevels => 'Нивои Кампуса';

  @override
  String get campusMoveStarted24Hours =>
      'Премјештање Кампуса започело је: 24 сата';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Кампус се премешта овамо';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Кампус је постављен. Добро дошли у OpenRes!';

  @override
  String get cancel => 'Одустани';

  @override
  String get cancelFullRefund => 'Одустани, пуни поврат';

  @override
  String get cancelLease => 'Отказати закуп?';

  @override
  String get cancelLease2 => 'Откажи закуп';

  @override
  String get cancelMove => 'Откажи премештање';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Отказано: враћено $p1 књига и $p2';
  }

  @override
  String get centralStorage => 'Централно складиште';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Централно складиште је празно.\nИзградите хексове на карти како бисте производили сировине.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Разина Централног складишта $p1';
  }

  @override
  String get changeCompanyName => 'Промени назив компаније';

  @override
  String get changeName => 'Промени назив';

  @override
  String get cheatingNotAllowed => 'Варање је забрањено';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Провери интернет везу и покушај поново.';

  @override
  String get choosePlace => 'Изабери место';

  @override
  String get claim => 'Преузми';

  @override
  String get claimOnceADayTheReward2 =>
      'Преузмите награду једном дневно. Награда расте 7., 14. и 30. дана, уз бонус сваког 7. и 30. дана. Један пропуштени дан се опрашта, а два узастопна враћају низ на 1. дан.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Преузимајте дневну награду за низ: она расте, уз бонус сваког 7. и 30. дана. Један пропуштени дан се опрашта, а два прекидају низ. Испод су 3 дневна задатка, сваки с наградом по завршетку; један је увек брз.';

  @override
  String get claimTodaySReward => 'Преузми данашњу награду';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Иконе сата, батерије и обавештења. Превуци надоле од горње ивице да их видиш.';

  @override
  String get close => 'Затвори';

  @override
  String get colorPalette => 'Палета боја';

  @override
  String get colorsMapPanelsFullScreen => 'Боје · плоче карте · цијели заслон';

  @override
  String get comeWithin200MOnceA2 =>
      'Једном недељно приближите се Кампусу на 200 м. Сваки пропуштени недељу смањује производњу компаније за 10 % (никада испод 30 %).';

  @override
  String get comingSoon => 'Ускоро!';

  @override
  String get companies => 'Компаније';

  @override
  String get companiesThatBuildWithin30S =>
      'Компаније које граде у размаку до 30 s деле хекс.';

  @override
  String get company => 'Компанија';

  @override
  String get companyName => 'Назив компаније';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Назив компаније, разина Кампуса и кредити';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Назив компаније · повезани налоги · брисање';

  @override
  String get confirm => 'Потврди';

  @override
  String get connected => 'Повезано';

  @override
  String get connectedAccounts => 'Повезани налози';

  @override
  String get connectedTapToUnlink => 'Повезано. Додирните за прекид везе.';

  @override
  String get copied => 'Копирано';

  @override
  String get couldNotCancel => 'Отказивање није успело. Покушајте поново.';

  @override
  String get couldNotClaim => 'Није могуће преузети';

  @override
  String get couldNotClaimTheRewardTry =>
      'Није могуће преузети награду. Покушајте поновно.';

  @override
  String get couldNotDoThatCheckYour =>
      'Радња није успјела. Провјерите везу и покушајте поновно.';

  @override
  String get couldNotGetYourLocation => 'Није могуће утврдити вашу локацију';

  @override
  String get couldNotLoad => 'Учитавање није успело';

  @override
  String get couldNotLoadThePrices => 'Није могуће учитати цијене';

  @override
  String get couldNotLoadYourPlants => 'Није могуће учитати твоје фабрике.';

  @override
  String get couldNotMoveItTryAgain =>
      'Премјештање није успјело. Покушајте поновно.';

  @override
  String get couldNotPlaceIt => 'Постављање није успјело';

  @override
  String get couldNotReachTheServer => 'Није могуће повезати се са сервером.';

  @override
  String get couldNotRenew => 'Продужење није успјела';

  @override
  String get couldNotSell => 'Продаја није успјела';

  @override
  String get couldNotSendTheReport => 'Пријаву није могуће послати';

  @override
  String get couldNotShipTheGoodsTry =>
      'Робу није могуће отпремити. Покушајте поновно.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Опскрба није успјела. Покушајте поновно.';

  @override
  String get country => 'Држава';

  @override
  String get create => 'Изради';

  @override
  String get credits => 'Кредити';

  @override
  String get currentPassword => 'Тренутачна лозинка';

  @override
  String dLeft(Object p1) {
    return 'Преостало $p1 д';
  }

  @override
  String get dailyReward => 'Дневна награда';

  @override
  String get darkMatter => 'Тамна материја';

  @override
  String get darker => 'Тамније';

  @override
  String day(Object p1) {
    return 'Дан $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Дан $p1: додано ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Избриши налог';

  @override
  String deliver(Object p1, Object p2) {
    return 'Испоручи $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Испоручено: $amount';
  }

  @override
  String get deliveryQuests => 'ЗАДАЦИ ДОСТАВЕ';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Задаци испоруке откључавају се на разини Кампуса $p1';
  }

  @override
  String get display => 'Приказ';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Помичите карту док се нишан не нађе на добром налазишту унутар круга око вас. Гумб ће се активирати када хекс буде у домету: додирните га.';

  @override
  String get dueNow => 'Рок је сада';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Сваку врсту можеш искључити и ограничити по дану (или поставити Неограничено).';

  @override
  String get editMyOrder => 'Измени мој налог';

  @override
  String get educationLabel => 'Образовање';

  @override
  String get educationQueue => 'Ред за образовање';

  @override
  String get efficiency => 'Ефикасност';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % учинковитости';
  }

  @override
  String get empty => 'Празно';

  @override
  String get enableNotifications => 'Омогући обавештења';

  @override
  String get enterCompanyName => 'Унесите назив компаније';

  @override
  String get enterPassword => 'Унесите лозинку';

  @override
  String errorWith(Object error) {
    return 'Грешка: $error';
  }

  @override
  String get eventTypes => 'Врсте догађаја';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Свака разина Кампуса доноси 10 надзорника. Пошаљите једног на течај уз књиге: додирните Образуј. Виши ступњеви доносе већи бонус. Надзорник на образовању наставља радити на свом хексу на старом ступњу, а нови бонус добива по завршетку. Додели увек шаље најбољег слободног надзорника, па повуците па поновно доделите новог образованог надзорника на хекс.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Сви су достигли највиши степен образовања.';

  @override
  String get everyoneQueued =>
      'Сви надзорници који могу на образовање већ су у реду';

  @override
  String get everythingACompanyMakesInAn =>
      'Све што компанија произведе у сату (хексови и погони), вредновано по тржишним цијенама.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Овдје се налази све што унајмљујете. Закуп траје 90 дана: продужите га на вријеме или губите хекс. Нови хексови у почетку су јефтини, а пуну цијену досежу на разини Кампуса 10, зато градите рано.\n\nНадзорник повећава производњу хекса: +25 % без образовања, до +200 % с магистеријем. Додирните шећерну репу како бисте доделили надзорника.';

  @override
  String get findAPictureOrAuthor => 'Пронађи слику или аутора';

  @override
  String get findAnItem => 'Пронађи предмет';

  @override
  String get findTheBestSpot => 'Пронађи најбоље место';

  @override
  String get findingYou => 'Проналажење ваше локације';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Завршено. Нови задатак стиже сутра.';

  @override
  String get firstChangeFreeThenCredits =>
      'Прва промена је бесплатна, после се плаћа кредитима';

  @override
  String get firstNameChangeFree => 'Прва промена назива је бесплатна.';

  @override
  String get frameRateGps => 'Број сличица · GPS';

  @override
  String get freePlace => 'Слободно место';

  @override
  String get freeStartATrainingOnThe =>
      'Слободно: започните образовање на страници Кампуса';

  @override
  String get full => 'Пуно';

  @override
  String get fullGame => 'Пуна игра';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Држи до $full хексова уместо $free и развијај Кампус даље од нивоа 5 све до нивоа 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Откључај за $price';
  }

  @override
  String get fullGameFreeCode =>
      'Не можеш сада да платиш? Пиши нам на support@vrabac.eu и послаћемо ти бесплатан код за продавницу.';

  @override
  String get fullGamePending =>
      'Плаћање још није завршено. Игра се откључава чим буде.';

  @override
  String get fullGameRestore => 'Врати куповину';

  @override
  String get fullGameSupport =>
      'Развој и одржавање игре коштају. Подржи игру и откључај пуну игру: ова једна куповина нас одржава. Хвала!';

  @override
  String get fullGameThanks => 'Имаш пуну игру. Хвала што подржаваш OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Продавница тренутно није доступна. Покушај поново касније.';

  @override
  String get fullScreen => 'Цео екран';

  @override
  String get game => 'Игра';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Роба долази из Централног складишта. Било која роба за одређену потребу пуни њезину траку према вредности; вишак остаје у складишту.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Откривен је GPS емулатор или апликација за лажирање локације.\n\nИскључите га како бисте поновно отворили игру.';

  @override
  String get gpsRefreshInterval => 'Интервал освежавања GPS-а';

  @override
  String get grossProfitH => 'Бруто добит / х';

  @override
  String get hexesLeased => 'Закупљени хексови';

  @override
  String hLeft(Object p1) {
    return 'Преостало $p1 х';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 ч $p2 мин';
  }

  @override
  String get heatmap => 'Топлотна мапа';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Овдје купујете оно што вам треба и продајете оно што произведете. Купња је без пореза; продаватељи плаћају 5 до 25 % пореза на продају, најмање за робу коју производи мало компанији. Можете поставити и налоге за купњу па допустити другим компанијама да вам продају.\n\nНадзорници се образују помоћу књига. Додирните Књиге како бисте их купили.';

  @override
  String get hexNotFound => 'Хекс није пронађен';

  @override
  String get hexes => 'Хексови';

  @override
  String get hexesAndCampuses => 'Хексови и кампуси';

  @override
  String get hexesOnThisSpot => 'Хексови на овом месту';

  @override
  String get hidden => 'Скривено';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Скривено: ваши кредити приказују се усред гумба карте';

  @override
  String get hideBalance => 'Сакриј стање';

  @override
  String get hideNavigationBar => 'Сакриј навигацијску траку';

  @override
  String get hideStatusBar => 'Сакриј статусну траку';

  @override
  String get hold5SToDelete => 'Држи 5 s за брисање';

  @override
  String get holdToSelect => 'Држи за избор';

  @override
  String get howOftenThePhoneReadsYour =>
      'Колико често телефон очитава вашу локацију (GPS, Wi-Fi, мобилне антене и сензори кретања заједно, као Google карте). 1 с даје највећу прецизност и троши највише батерије; дуљи интервал штеди батерију, а точка се између очитања и даље глатко помиче. GPS се уопће не користи док је апликација у позадини. За најбољи резултат оставите укључене Googleову прецизност локације и Wi-Fi скенирање.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Колико су прозирне плоче изнад карте (гумби истраживања, одабир ресурса, горња трака). При 100 % плоче изгледају једнако као доња навигацијска трака.';

  @override
  String get howSupervisorsWork => 'Како раде надзорници';

  @override
  String get iAgree => 'Слажем се';

  @override
  String get iconSymbolColour => 'Боја икона и симбола';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Иконе, гумби, клизачи и истакнути елементи.';

  @override
  String get idle => 'НЕАКТИВНО';

  @override
  String get imageCredits => 'Заслуге за слике';

  @override
  String inH(Object p1) {
    return 'За $p1 х';
  }

  @override
  String get inResearch => 'У истраживању';

  @override
  String get inTheAppSSettingsOpen =>
      'У поставкама апликације отворите Допуштења, Локација, одаберите Допусти само тијеком упорабе апликације и укључите Прецизна локација.';

  @override
  String get inTraining => 'На обуци';

  @override
  String inTraining2(Object p1) {
    return 'На образовању · $p1';
  }

  @override
  String get interface => 'Интерфејс';

  @override
  String get intlWaters => 'Међународне воде';

  @override
  String get isItWorthIt => 'Исплати ли се?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item друге компаније';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op друге компаније';
  }

  @override
  String get keepIt => 'Задржи';

  @override
  String get kwhMakingH => 'Производња kWh / х';

  @override
  String get kwhUsingH => 'Потрошња kWh / х';

  @override
  String get language => 'Језик';

  @override
  String get languageDevice => 'Језик уређаја';

  @override
  String get later => 'Касније';

  @override
  String get laterWithABiggerCampus => 'Касније, са већим Кампусом';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Закуп истјече за: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Закуп 90 дана, продужи';

  @override
  String level(Object p1) {
    return 'Ниво $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Разина $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Нив. $level';
  }

  @override
  String get lighter => 'Светлије';

  @override
  String get linkAppleAccount => 'Повежите Apple налог на iPhone-у';

  @override
  String get linkCopied => 'Повезница копирана';

  @override
  String get linkGoogleAccount => 'Повежите Google налог';

  @override
  String get linkedYouCanSignInWith =>
      'Повезано: сада се можете пријавити овим налогом.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Повезивање није успело. Покушај поново.';

  @override
  String get location => 'Локација';

  @override
  String get logABuyer => 'купац';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Купљено $qty $name за $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Купљено $qty $name од $seller за $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Изграђен хекс $name (квалитет $quality) за $cost';
  }

  @override
  String get logCampusMove => 'Започето премештање Кампуса';

  @override
  String get logCampusMoveCancelled => 'Премештање Кампуса отказано';

  @override
  String get logCampusMoved => 'Кампус премештен';

  @override
  String get logCampusPlaced => 'Кампус постављен';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Кампус унапређен на ниво $level за $cost';
  }

  @override
  String get logCampusVisit => 'Кампус посећен';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Дневна награда, дан $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Истраживање тамне материје, ниво $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Надзорник је започео обуку $step ($cost, $books књига)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Напуштен хекс $name (враћено $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Напуштено $n хексова (враћено $refund)';
  }

  @override
  String get logIn => 'Пријава';

  @override
  String get logOut => 'Одјава';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Изграђено $name за $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name унапређено на ниво $level за $cost';
  }

  @override
  String logRename(Object name) {
    return 'Компанија преименована у $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Обновљен закуп хекса $name за $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Обновљено $n закупа за $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Продато $qty$unit $name за $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Продато $qty $name купцу $buyer за $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Централно складиште унапређено на ниво $level за $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Државно истраживање терена, $radius m, за $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Хекс промењен у $name (квалитет $quality) за $cost';
  }

  @override
  String get logToday => 'Данас';

  @override
  String get logYesterday => 'Јуче';

  @override
  String get look => 'Изглед';

  @override
  String lv(Object p1) {
    return 'Раз. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Произведите робу у својим погонима или је купите на Тржишту, затим је отпремите из Централног складишта. Испорука доноси 10 до 50 % више од вредности робе. Након довршеног задатка сутрадан долази нови.';

  @override
  String get makesHour => 'Производња / сат';

  @override
  String get mapBehindTheStatusBar => 'Мапа иза статусне траке';

  @override
  String get mapPanels => 'Плоче карте';

  @override
  String get market => 'Тржиште';

  @override
  String get marketAboveAsk => 'Изнад системске ASK цене.';

  @override
  String marketAuthorization(Object amount) {
    return 'Ауторизација: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Ауторизација:';

  @override
  String get marketBackToMarket => 'Натраг на Тржиште';

  @override
  String get marketBelowBid => 'Испод системске BID цене.';

  @override
  String get marketBuyFromSystem => 'Купи од система';

  @override
  String get marketBuyOrderPlaced => 'Налог за купњу постављен';

  @override
  String get marketBuyOrderUpdated => 'Налог за купњу ажуриран';

  @override
  String get marketBuyOrders => 'Налози за купњу';

  @override
  String get marketEditBuyOrder => 'Уреди налог за купњу';

  @override
  String get marketEscrowNote =>
      'Ауторизација резервише тај износ за извршење тржишног налога, попут депозита. Неизвршена количина се враћа при отказивању или након 2 дана. Промена цене ставља налог иза старијих налога по истој цени.';

  @override
  String get marketNoBuyOrders => 'Још нема налога за купњу других играча.';

  @override
  String get marketNoneInStorage => 'Нема у складишту';

  @override
  String get marketNoneToSell => 'Немаш ништа за продају.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Нема довољно кредита или места у Средишњем складишту.';

  @override
  String get marketNothingToSell => 'Нема ничега за продају';

  @override
  String get marketOrderCancelled => 'Налог отказан, кредити враћени';

  @override
  String get marketOrderFailed => 'Налог није извршен. Покушај поново.';

  @override
  String get marketPlaceBuyOrder => 'Постави налог за купњу';

  @override
  String get marketPlayerPays => 'играч плаћа';

  @override
  String get marketPricePerUnit => 'Цена по јединици';

  @override
  String marketQuantity(Object qty) {
    return 'Количина: $qty';
  }

  @override
  String get marketSalesTax => 'Порез на продају';

  @override
  String marketSellUpTo(Object amount) {
    return 'Продај · до $amount';
  }

  @override
  String get marketSellingFills =>
      'Продаја најпре испуњава најбоље налоге, а затим продаје систему. Продавац плаћа порез на продају; куповина је без пореза. При истој цени предност има старији налог.';

  @override
  String get marketSortAtoZ => 'Од А до Ж';

  @override
  String get marketSortLowestTax => 'Најнижи порез';

  @override
  String get marketSortYouOwn => 'Посједујеш';

  @override
  String get marketSystemPays => 'систем плаћа';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Продавци плаћају порез на продају од $minPct до $maxPct %, најмањи за робу коју производи мало компанија. Куповина је без пореза.';
  }

  @override
  String get marketTaxShort => 'порез';

  @override
  String get marketTheSystem => 'Систем';

  @override
  String get marketTutBuyBody =>
      'Систем увек продаје по овој цени, а куповина је без пореза. Додирни овде и купи 10 књига потребних за први Течај.';

  @override
  String marketYouHave(Object amount) {
    return 'Имаш $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Имаш $owned · места за $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Твој налог за купњу: $qty по $price';
  }

  @override
  String get marketYourBuyOrders => 'Твоји налози за купњу';

  @override
  String get masterOnOffForAllGame => 'Главни прекидач свих упозорења у игри';

  @override
  String maximumHelper(Object max) {
    return 'Максимално: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Члан од $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Преостало $p1 мин';
  }

  @override
  String get more => 'Више';

  @override
  String get moreOverflow => 'Више / додатно';

  @override
  String moreWaiting(Object p1) {
    return 'Још $p1 на чекању';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % више уз $p2';
  }

  @override
  String get mostEverMade => 'Највећа досадашња производња';

  @override
  String get moveHere => 'Премести овде';

  @override
  String get moveYourCampus => 'Премести Кампус';

  @override
  String get moveYourCampusHere => 'Премјестити Кампус овамо?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Премјештено за $p1. Погони до тада мирују.';
  }

  @override
  String get myCountry => 'Моја држава';

  @override
  String get myLocation => 'Моја локација';

  @override
  String get nameMustBe20CharactersOr => 'Назив може имати највише 20 знакова';

  @override
  String get nameYourCompany => 'Назови своју компанију';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Потребно $p1 књига, имате $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Потребно $amount';
  }

  @override
  String get netProfitH => 'Нето добит / х';

  @override
  String get newCompanyName => 'Нови назив компаније';

  @override
  String get next => 'Даље';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Сљедећи бонус $p1. дана';
  }

  @override
  String get nextLevel => 'Следећи ниво';

  @override
  String noAtThisSpot(Object p1) {
    return 'Нема $p1 на овом мјесту.';
  }

  @override
  String get noCampusYet => 'Још нема Кампуса';

  @override
  String get noFpsLimit => 'Без ограничења FPS-а';

  @override
  String get noHexesLeftHere => 'Овде нема слободних хексова.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Још немаш хексова. Истражи мапу, па гради гдје су боје топлије.';

  @override
  String get noLocationYet => 'Локација још није доступна';

  @override
  String get noOneHasMadeAnyYet => 'Још нитко није ништа произвео. Буди први.';

  @override
  String get noPriceData => 'Нема података о ценама';

  @override
  String get noQuestsRightNow => 'Тренутачно нема задатака';

  @override
  String get noSupervisor => 'Нема супервизора';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Нема приквачених мапица: све су под Више';

  @override
  String get notAvailable => 'Н/П';

  @override
  String get notEnoughCredits => 'Недовољно кредита';

  @override
  String get notEnoughCreditsYet => 'Још нема довољно кредита';

  @override
  String get notEnoughYet => 'Још увек недовољно';

  @override
  String get notForSaleForDarkMatter =>
      'Није за продају: за истраживање тамне твари';

  @override
  String get notNow => 'Не сада';

  @override
  String get nothingFound => 'Ништа није пронађено';

  @override
  String get nothingYet => 'Још ништа';

  @override
  String get notifications => 'Обавештења';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Сада +$p1 % · имате $p2 од $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return 'Довршено $p1 од $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 у складишту · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 од $p2 звјездица';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 јединица ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Једном мјесечно, као при постављању хекса: унутар 100 м од вас. Траје 24 сата.';

  @override
  String get oneLevel => '1 ниво';

  @override
  String get onePlaceInClass => 'још једно мјесто за образовање';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Један надзорник образује се на мјесту за образовање, а остали чекају у реду; додатна мјеста откључавају се с разинама Кампуса. Повуците оне на чекању како бисте променили редослијед, а отказивањем се све враћа. Додирните овде како бисте видјели своје.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Један се образује на мјесту за образовање, остали чекају у реду; број мјеста расте с разином Кампуса. Повуците за промјену редослиједа; отказивањем онога на чекању све се враћа. Образовање које је у тијеку не може се отказати.';

  @override
  String get onlyLettersAllowed =>
      'Допуштена су само слова, знаменке, размаци и . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Непрозирност';

  @override
  String get opacityPalette => 'Прозирност · палета';

  @override
  String get openAppSettings => 'Отвори подешавања апликације';

  @override
  String get openLocationSettings => 'Отвори подешавања локације';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes се игра на стварној карти, па користи вашу локацију док је апликација отворена: како би приказао карту око вас и провјерио удаљеност при истраживању, градњи или посјету Кампусу.\n\nВаш се положај шаље серверу игре само при тим радњама. Никада се не користи за огласе нити продаје, а не прикупља се када је апликација затворена. Други играчи виде само хексове и Кампусе које поставите, не и ваш положај.\n\nВише у Више › Правила приватности.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes се игра на стварној карти, зато локација телефона мора бити укључена.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes се игра на стварној карти па му је потребан ваш точан положај док је апликација отворена.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes треба ваш точан положај: хексови и истраживања овисе о мјесту на којем стварно стојите. Приближна локација може одступати километрима.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Откључава се на разини Кампуса $p1';
  }

  @override
  String get openstreetmapContributors => '© сарадници OpenStreetMap';

  @override
  String get other => 'Остало';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % од +$p2 % учинковитости';
  }

  @override
  String get overall => 'Укупно';

  @override
  String get password => 'Лозинка';

  @override
  String get perDay => 'По дану: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 по јединици$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 по јединици укључујући $p2% пореза';
  }

  @override
  String get performance => 'Перформансе';

  @override
  String get pinToBar => 'Приквачи на траку';

  @override
  String get pinnedTabsDragToReorder =>
      'Приквачене картице (повуците за промјену редослиједа)';

  @override
  String get placeHere => 'Постави овде';

  @override
  String get placeIt => 'Постави';

  @override
  String get placeOrder => 'Постави налог';

  @override
  String get placeYourCampus => 'Постави свој Кампус';

  @override
  String get placeYourCampusHere => 'Поставити Кампус овде?';

  @override
  String get placeYourCampusOnTheMap =>
      'Најпре постави Кампус на мапу: фабрике се граде унутар њега.';

  @override
  String get plants => 'Постројења';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Погони се налазе унутар Кампуса и претварају сировине у вреднију робу, примјерице дрво у грађу па у намјештај. За рад требају улазне сировине и електричну енергију у Складишту, зато производите струју соларним електранама, вјетроелектранама или електраном.';

  @override
  String get playGamesFailed =>
      'Пријава путем Play Gamesа није успјела. Употријебите Пријаву путем Googleа.';

  @override
  String get player => 'Играч';

  @override
  String get playersPaidDailyAverageDashed =>
      'Играчи који плаћају (дневни просек, испрекидано)';

  @override
  String get pleaseTryAgain => 'Покушај поново.';

  @override
  String get powerSupply => 'Снабдевање струјом';

  @override
  String get powerSupplyInfo =>
      'Проценат показује колико струје коју требају твоја постројења у раду се тренутно производи: 0 % нема струје, 100 % тачно довољно, више од 100 % више него што треба. Црвено до 50 %, наранџасто до 75 %, зелено изнад.';

  @override
  String get priceHistory => 'Историја цена';

  @override
  String get privacyPolicy => 'Правила приватности';

  @override
  String get production => 'Производња';

  @override
  String get productionLabel => 'Производња';

  @override
  String get profileSettingsOverflow =>
      'Профил, подешавања и додатне могућности';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Купи пуну игру';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Уложи Тантал-180м у истраживање: сваки ниво трајно повећава сву производњу твоје компаније за 1 %.';

  @override
  String get quality => 'Квалитет';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · квалитета $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Квалитет је ниска. Провјери истраживање: топлије боје су боље.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Квалитета $quality % · $lease';
  }

  @override
  String get quantity => 'Количина';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Задаци су додатни: сваки доноси награду када га завршите, а један је увек брз. Истјечу у поноћ (UTC), а нови стижу свакога дана. Не утјечу на ваш низ.';

  @override
  String get queue => 'Ред чекања:';

  @override
  String radiusM(Object p1) {
    return 'Полумјер: $p1 м';
  }

  @override
  String get rank => 'Поредак';

  @override
  String get rankedByCampusLevel => 'Поредано према разини Кампуса.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Досегните разину Кампуса $p1 како бисте видјели што слиједи';
  }

  @override
  String get recall => 'Повучи';

  @override
  String get removeFromBar => 'Уклони с траке';

  @override
  String get removeThisCompanyAndAllIts =>
      'Уклони ову компанију и све њезине податке';

  @override
  String renew(Object p1) {
    return 'Обнови $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Обнови ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Обнови: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Обнови све $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Обнови све: закуп се може продужити дан након градње или претходне обнове (следећа продужење за $p1 х).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Могућа продужење за $p1 х';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Продужење враћа трајање закупа на 90 дана. Цијена расте с бројем искориштених дана, а пуна је од 30. дана: продужење при крају доноси више дана за исту цијену.';

  @override
  String get report => 'Пријави';

  @override
  String get reportThisCompany => 'Пријави ову компанију';

  @override
  String get research => 'Истраживање';

  @override
  String get resetToDefault => 'Врати на задано';

  @override
  String get resetToDefault2 => 'Врати на задано';

  @override
  String get resources => 'Ресурси';

  @override
  String get resourcesLabel => 'Ресурси';

  @override
  String get restorePurchases => 'Врати куповине';

  @override
  String get retry => 'Покушај поново';

  @override
  String rewardAmount(Object amount) {
    return 'Награда: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Укупно мјеста за $p1 јединица. Електрична енергија налога се по kWh.';
  }

  @override
  String get salesTax => 'порез на продају';

  @override
  String get save => 'Сачувај';

  @override
  String get score => 'Резултат';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Резултат: вредност ваше компаније (кредити, складиште и све изграђено).';

  @override
  String get seeTheFirstStepsAgain => 'Поново погледај прве кораке';

  @override
  String get seeThroughTabBarOnThe => 'Прозирна трака мапица на мапи';

  @override
  String get sell => 'Продај';

  @override
  String sellItem(Object item) {
    return 'Продај $item';
  }

  @override
  String get settings => 'Подешавања';

  @override
  String get ship => 'Пошаљи';

  @override
  String get showOlder => 'Прикажи старије';

  @override
  String get signInWithGoogle => 'Пријави се преко Google налога';

  @override
  String get signInWithPlayGames => 'Пријави се преко Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Пријави се преко Google налога да би играо. Нови си? Затим бираш назив компаније.';

  @override
  String get skipTutorial => 'Прескочи водич';

  @override
  String get slideToInvest => 'Превуци за улагање';

  @override
  String get slideToSurveyTheLandAround =>
      'Повуците клизач како бисте истражили подручје око нишана. Карта ће се обојити: топлије боје значе квалитетнију шећерну репу. Помичите карту како бисте истражили околицу.';

  @override
  String get slideToUpgrade => 'Превуци за надоградњу';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Продано за ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Продано $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Дошло је до погрешке. Додирните за поновно учитавање.';

  @override
  String get sortLease => 'Закуп';

  @override
  String get sortOutput => 'Производња';

  @override
  String get sortQuality => 'Квалитет';

  @override
  String get staffSupplies => 'Потрепштине особља';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Добро опскрбљени запосленици повећавају укупну производњу: +$p1 % за сваку потребу коју задовољавате. Пуна трака траје $p2 дана, а цијели бонус вриједи док је барем напола пуна. Нове потребе откључавају се с развојем Кампуса.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name на разини $level';
  }

  @override
  String get standby => 'ПРИПРАВНОСТ';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 остаје у складишту';
  }

  @override
  String get storage => 'Складиште';

  @override
  String get storageIsFullHexesAndPlants =>
      'Складиште је пуно: хексови и погони престају га пунити';

  @override
  String get strong => 'Снажно';

  @override
  String get subtle => 'Суптилно';

  @override
  String get sugarBeet => 'Шећерна репа';

  @override
  String get supervisor => 'Надзорник';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Надзорник: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Надзорници';

  @override
  String supervisorsAppointed(Object p1) {
    return 'надзорника / $p1 додељено';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Опскрбљено: $p1 $p2';
  }

  @override
  String get supplies => 'Залихе';

  @override
  String get supply => 'Опскрба';

  @override
  String supplyQty(Object qty) {
    return 'Опскрби $qty';
  }

  @override
  String get surveyFailed => 'Истраживање терена није успело';

  @override
  String get surveyHeatmap => 'Топлинска мапа истраживања';

  @override
  String get surveyHere => 'Истражи овде';

  @override
  String get surveySettings => 'Подешавања истраживања';

  @override
  String surveyTax(Object p1) {
    return 'Порез на истраживање: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Истраживања проводи држава. Прати развој ваше компаније и с растом омогућује истраживања већег подручја; занимљиво, притом гледа разину вашег Кампуса.';

  @override
  String get switchProduct => 'Промени производ';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Промени производ (кошта једну обнову закупа)';

  @override
  String get switchedOffSwitchItOnTo => 'Искључено. Укључите како би радило.';

  @override
  String get system => 'Систем';

  @override
  String get systemBuysAtBid => 'Систем купује по цени (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Системна цијена $p1$p2 (нема куповних налога изнад ње)';
  }

  @override
  String get systemSellsAtAsk => 'Систем продаје по (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 слова, знаменки, размака и . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Настави';

  @override
  String get tRequired => 'Обавезно';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Кампус';

  @override
  String get tabCompany => 'Компанија';

  @override
  String get tabCountries => 'Државе';

  @override
  String get tabHexes => 'Хексови';

  @override
  String get tabLeaderboard => 'Ранг-листа';

  @override
  String get tabMap => 'Мапа';

  @override
  String get tabMarket => 'Тржиште';

  @override
  String get tabProduction => 'Производња';

  @override
  String get tabRewards => 'Награде';

  @override
  String get tabStorage => 'Складиште';

  @override
  String get tabTantalum => 'Тантал';

  @override
  String get tantalum => 'Тантал';

  @override
  String get tantalum180m => 'Тантал-180м';

  @override
  String get tantalumRank => 'Поредак за тантал';

  @override
  String get tapTheTopBarToOpen => 'Додирни горњу траку за отварање Компаније';

  @override
  String get termsOfUse => 'Услови коришћења';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Боја текста';

  @override
  String get thankYouAModeratorWillLook =>
      'Хвала. Модератор ће прегледати пријаву.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Слике Кампуса и мале иконе нацртане су за ову игру. Остале слике су фотографије кориштене према ниже наведеним лиценцама (обрезане и промењене величине). Додирните слику за копирање линка на извор.';

  @override
  String get theEducationQueue => 'Ред за образовање';

  @override
  String get theGesturePillOrTheBack =>
      'Трака за гесте или типке Натраг/Почетна. Повуци од доњег руба према горе за кориштење.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Хекс се уклања, а локација постаје слободна. Добивате натраг 30 % преосталог закупа: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Хекс је удаљен $p1 м: градите унутар 100 м.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Хексови се ослобађају и ондје сви могу градити. Враћа вам се ꞓ$p1 (30 % преостале вредности закупа).';
  }

  @override
  String get theLast7DaysTapA =>
      'Последњјих 7 дана. Додирни место да га видиш на мапи.';

  @override
  String get theMapButtons => 'Гумби карте';

  @override
  String get theMapShowsUnderTheBottom =>
      'Мапа се приказује испод доњих мапица; остале странице имају властиту позадину';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Картица Више садржи све остале странице и Поставке. У Поставкама можете приквачити омиљене картице на доњу траку. Овај водич можете поновно отворити у било којем тренутку: Више › Поставке › Игра › Водич.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Компанија која је произвела највише. Љествица тантала рангира колико су компаније уложиле у истраживање.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Зброј укупних резултата свих компанији из поједине земље.';

  @override
  String get theQueueIsFullWaitFor =>
      'Ред чекања је пун: сачекај слободно место';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Најрјеђи познати природни изотоп: нитко никада није опажао његово распадање. Ваш изотопни лабораториј производи га од тантала и суперналогала. Не може се продати, само произвести и уложити у истраживање тамне твари у Кампусу: свака разина трајно повећава укупну производњу за 1 %. Истраживање се откључава када свих 500 надзорника заврши магистериј (Кампус разина 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Стварни свијет ваша је карта. Водите компанију: пронађите квалитетно земљиште, закупите хексове и продајте њихову производњу.\n\nВодич можете поновно погледати у било којем тренутку под Више › Поставке › Игра › Водич.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Затим повуците за градњу.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Ова верзија нема слике трећих страна.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Ова промјена кошта ꞓ$p1 (имате ꞓ$p2). Свака следећа промјена кошта ꞓ$p3 више.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Ово је производња ваших хексова. На почетку је то шећерна репа: добро расте готово свуда и свака је компанија може користити. Касније овде бирате друге ресурсе, а покрај њих друге категорије.';

  @override
  String get thisNeedsPreciseLocation => 'За ово је потребна прецизна локација';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Да бисте дошли до тога: ꞓ$p1$p2, разина Централног складишта $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Данашња је награда ваша. Вратите се сутра.';

  @override
  String get todayYouGet => 'Данас добијаш';

  @override
  String get tooFar => 'Предалеко';

  @override
  String get topBar => 'Горња трака';

  @override
  String topUpdates(Object top) {
    return 'Првих $top · освјежава се сваких 5 минута';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Првих $p1 · освјежава се сваких 5 минута';
  }

  @override
  String get train => 'Образуј';

  @override
  String get trainASupervisor => 'Обучи надзорника';

  @override
  String trainingFor(Object p1) {
    return 'Образовање за $p1';
  }

  @override
  String get trainingSlot => 'Место за обуку:';

  @override
  String get tryAgain => 'Покушај поново';

  @override
  String get turnOnLocation => 'Укључи локацију';

  @override
  String get turnOnPreciseLocation => 'Укључи прецизну локацију';

  @override
  String get tutorial => 'Упутство';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Неограничено';

  @override
  String get unlink => 'Прекини повезивање';

  @override
  String unlink2(Object p1) {
    return 'Прекинути везу с $p1?';
  }

  @override
  String unlinked(Object p1) {
    return 'Прекинута веза с $p1.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Откључава се на разини Кампуса $p1';
  }

  @override
  String get unlockFullGame => 'Откључај пуну игру';

  @override
  String get unlocks => 'Откључава';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Откључава се на Кампусу $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'До +$p1 % када су све потребе задовољене';
  }

  @override
  String get update => 'Ажурирај';

  @override
  String get updatedTerms => 'Ажурирани услови';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Одмах ажурира тренутачну топлинску мапу.';

  @override
  String get upgradeFailed => 'Надоградња није успела';

  @override
  String upgradeToLevel(Object level) {
    return 'Надогради на разину $level';
  }

  @override
  String get usePreciseLocation => 'Користи прецизну локацију';

  @override
  String get outputH => 'Производња / h';

  @override
  String get valueH => 'Вредност / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Вриједност / х: $value без надзорника';
  }

  @override
  String get view => 'Прикажи';

  @override
  String get visit => 'Посети';

  @override
  String get visitDone =>
      'Посјет довршен: ваша компанија ове недеље ради пуном брзином';

  @override
  String get visitToGetBackTo100 => 'Посети да се вратиш на 100 %';

  @override
  String get waiting => 'На чекању';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Чека се $p1 у Централном складишту.';
  }

  @override
  String get waitingForLocation => 'Чекање ваше локације…';

  @override
  String waitingReadyIn(Object p1) {
    return 'На чекању · спремно за $p1';
  }

  @override
  String get warning => 'УПОЗОРЕЊЕ';

  @override
  String get weeklyVisit => 'Недељни посјет';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Добро дошао натраг! Брисање твоје компаније је отказано.';

  @override
  String welcomeName(Object name) {
    return 'Добро дошли, $name!';
  }

  @override
  String get welcomeToOpenres => 'Добро дошао у OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'О чему вас игра обавјештава';

  @override
  String get whenTheStatusBarShowsThe =>
      'Кад је статусна трака видљива, мапа се приказује иза ње уместо испод пуне траке.';

  @override
  String get whyAreYouReportingItA =>
      'Зашто пријављујеш ову компанију? Модератор ће провјерити пријаву, а компанији неће бити откривено тко ју је пријавио.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Ради: узима улазне ресурсе из Централног складишта и ондје похрањује производе.';

  @override
  String worth(Object p1) {
    return 'Вриједност $p1';
  }

  @override
  String get you => 'Ти';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Трошиш више електричне енергије него што производиш';

  @override
  String get youCanLinkItAgainLater =>
      'Можеш је поново повезати касније. Компанија мора имати још један начин пријаве.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Поновно премештање могуће је $p1.';
  }

  @override
  String get youGotToday => 'Данас примљено';

  @override
  String get youHave => 'Имаш';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Имате $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Немаш надзорника који испуњавају услове за ову обуку';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Јучер си прескочио дан, али твој низ још траје. Преузми данашњу награду да га задржиш.';

  @override
  String get youWillPay => 'Платићеш:';

  @override
  String get youWillReceive => 'Примићеш:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Ваш Кампус омогућује до $p1 м: 100 м за сваку разину Кампуса (5 км на разини Кампуса 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Ваш Кампус има 50 разина. Свака кошта кредите и материјале из Складишта те откључава нове ресурсе и погоне. Посјетите га једном недељно и приђите на 200 м: сваки пропуштени недељу смањује производњу за 10 %, до најмање 30 %.';

  @override
  String get yourCampusHighest => 'Твој Кампус досегнуо је највиши ниво';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Ваш Кампус сједиште је ваше компаније: 7 хексова који се развијају од шаторског насеља до пословног кампуса. Отворите карту и поставите га као хекс, унутар 100 м од себе.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Ваш Кампус ваш је дом на карти. Помичите карту док нишан није на жељеном мјесту унутар круга око вас, затим овде повуците клизач како бисте га поставили.';

  @override
  String get yourCampusMovesToThese72 =>
      'Ваш Кампус премешта се на ових 7 хексова. Премјештање траје 24 сата. Погони мирују до завршетка, хексови и даље производе, а премештање можете отказати прије завршетка. Сљедеће премештање могуће је 30 дана након завршетка овога.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Ваш Кампус заузима ових 7 хексова. Можете га премјестити једном мјесечно.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Ваша компанија и сви њезини подаци (Кампус, хексови, погони, складиште) бит ће обрисани за $p1 дана. Пријава тијеком тог раздобља отказује брисање. Назив компаније поновно постаје доступан.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Ваша компанија и сви њезини подаци (Кампус, хексови, погони, складиште) бит ће одмах обрисани. То се не може поништити. Назив компаније поновно постаје доступан.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Картица твоје компаније са статистикама';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Брисање ваше компаније већ је заказано за $p1. Поновна пријава отказује брисање.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Ваша компанија сада се зове $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Ваша компанија бит ће обрисана $p1. Пријавите се прије тога како бисте отказали брисање.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Твоји кредити нису приказани на горњој траци ни мапи';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Ваши хексови непрестано пуне Централно складиште. Додирните шећерну репу и продајте нешто. Складиште има заједнички капацитет за све предмете, а производња престаје када се напуни, зато га надограђујте како напредујете.';

  @override
  String get yourLocation => 'Твоја локација';

  @override
  String get yourPassword => 'Твоја лозинка';

  @override
  String get yourPlants => 'Твоје фабрике';

  @override
  String get yours => 'твоје';

  @override
  String get zoomIn => 'Увећај приказ';

  @override
  String get zoomOut => 'Умањи приказ';

  @override
  String nextVisitWithin(String duration) {
    return 'Сљедећи посјет за $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Потребно $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: достигнућа';
  }

  @override
  String levelsCount(String count) {
    return '$count разина';
  }

  @override
  String get age => 'Старост';

  @override
  String daysShort(String n) {
    return '$n д';
  }

  @override
  String get overallRank => 'Укупни ранг';

  @override
  String get hexesRank => 'Ранг по хексовима';

  @override
  String qualityShort(String q) {
    return 'К $q%';
  }

  @override
  String get newUpdateAvailable => 'Доступно је ново ажурирање';

  @override
  String fastestRefreshRate(String hz) {
    return 'Користи највишу фреквенцију освјежавања заслона$hz. Углађеније, али троши више батерије.';
  }

  @override
  String newVersionReady(String app) {
    return 'Нова верзија апликације $app доступна је на Google Плаyу. Ажурирајте је за најновије поправке и значајке.';
  }

  @override
  String get best => 'најбољи';

  @override
  String get thirtyDayBonus => 'Бонус за 30 дана';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Откључава се на разини Кампуса $level';
  }

  @override
  String get sevenDayBonus => 'Бонус за 7 дана';

  @override
  String get notifOrderFilled => 'Налог за куповину је испуњен';

  @override
  String get notifEducationDone => 'Обука завршена';

  @override
  String get notifLeasesEnding => 'Закупи истичу за 3 дана';

  @override
  String get notifCampusMoved => 'Кампус премештен';

  @override
  String get notifStorageFilling => 'Централно складиште се пуни';

  @override
  String get notifStorageFull => 'Централно складиште је пуно';

  @override
  String get bestPriceOnly => 'Само најбоља цена';

  @override
  String upToPercentLess(Object pct) {
    return 'До $pct % мање';
  }

  @override
  String get googleNotSetUpVersion =>
      'Google пријава још није постављена за ову верзију апликације (погрешка 10).';

  @override
  String get noConnectionGoogle =>
      'Нема везе с Googleом. Провјерите интернет и покушајте поновно.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google пријава није успјела ($code). Покушајте поновно.';
  }

  @override
  String get appleSignInFailed =>
      'Пријава преко Apple-а није успела. Покушајте поново.';

  @override
  String get signInFailed => 'Пријава није успела';

  @override
  String get couldNotReachServer =>
      'Није могуће приступити серверу. Провјерите везу.';

  @override
  String serverError(String code) {
    return 'Погрешка сервера ($code)';
  }

  @override
  String get couldNotDoThat => 'Радња није успјела. Покушајте поновно.';

  @override
  String get downToSystemPrice => 'До системске цијене';

  @override
  String get reportReasonInsults =>
      'Увреде, говор мржње, псовке, исмијавање других, сексуализирани изрази или пропаганда';

  @override
  String get gameAlerts => 'Обавештења из игре';

  @override
  String get solarFarm => 'Соларна електрана';

  @override
  String get windFarm => 'Ветропарк';

  @override
  String get reasonOffensiveName => 'Увредљиво име компаније';

  @override
  String get reasonCheating => 'Варање';

  @override
  String get reasonCheatingDetail =>
      'Лажирана локација, ботови или више компанији';

  @override
  String get reasonSomethingElse => 'Нешто друго';

  @override
  String get reasonSomethingElseDetail =>
      'Још нешто што модератор треба провјерити';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продужено $countString закупа: сваки траје 90 дана',
      one: 'Продужен 1 закуп: сваки траје 90 дана',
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
      other: 'Откажи $countString закупа',
      one: 'Откажи 1 закуп',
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
      other: 'Отказано $countString закупа: враћено $refund',
      one: 'Отказан 1 закуп: враћено $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Непознат аутор';

  @override
  String get gpsPrivacyText =>
      'OpenRes се игра на стварној карти, па користи вашу локацију док је апликација отворена: како би приказао карту око вас и провјерио удаљеност при истраживању, градњи или посјету Кампусу.\n\nВаш се положај шаље серверу игре само при тим радњама. Никада се не користи за огласе нити продаје, а не прикупља се када је апликација затворена. Други играчи виде само хексове и Кампусе које поставите, не и ваш положај.\n\nВише у Више › Правила приватности.';

  @override
  String get noSupervisorBase =>
      'Без надзорника: овај хекс производи основну количину';

  @override
  String get supervisorAppointed => 'Надзорник је додељен';

  @override
  String get supervisorWentBack => 'Надзорник се вратио у кампус';

  @override
  String get startPlaying => 'Започни игру';

  @override
  String get nothingHereYet => 'Овдје још нема ничега';

  @override
  String get heatmapClassic => 'Класично';

  @override
  String get heatmapCold => 'Хладно';

  @override
  String get heatmapContrast => 'Контраст';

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
      'Збројите цијену градње и закупа па поделите с вриједношћу по сату: толико је сати потребно за поврат улагања. Закуп траје 2.160 сати, па циљајте знатно мање јер порез на продају узима дио прихода.';

  @override
  String get catRawOres => 'Сирове руде';

  @override
  String get catForestry => 'Шумарство';

  @override
  String get catAgriculture => 'Пољопривреда';

  @override
  String get catLivestock => 'Сточарство';

  @override
  String get catFish => 'Риба';

  @override
  String get catPower => 'Енергија';

  @override
  String get groupRawMaterials => 'Сировине';

  @override
  String get groupProducts => 'Производи';

  @override
  String get groupSpecial => 'Посебно';

  @override
  String get achTitleCampus => 'Кампус';

  @override
  String get achTitleAge => 'Ветеран';

  @override
  String get achTitleBalance => 'Тајкун';

  @override
  String get achTitleValue => 'Најбољи резултат';

  @override
  String get achTitleHexes => 'Земљопоседник';

  @override
  String get achTitlePlants => 'Индустријалац';

  @override
  String get achTitleMasters => 'Академија';

  @override
  String get achTitleTantalum => 'Ловац на изотопе';

  @override
  String get achTitleDarkMatter => 'Тамна материја';

  @override
  String get achTitleSurveys => 'Геодета';

  @override
  String get achTitleTrader => 'Трговац';

  @override
  String get achTitleStorage => 'Магационер';

  @override
  String get achTitleStreak => 'Веран играч';

  @override
  String get achDescCampus => 'Достигни ниво Кампуса';

  @override
  String get achDescAge => 'Старост налога';

  @override
  String get achDescBalance => 'Стање налога';

  @override
  String get achDescValue => 'Вредност компаније';

  @override
  String get achDescHexes => 'Изнајмљени хексови';

  @override
  String get achDescPlants => 'Укупни нивои погона';

  @override
  String get achDescMasters => 'Надзорници са мастер дипломом';

  @override
  String get achDescTantalum => 'Произведени тантал-180m';

  @override
  String get achDescDarkMatter => 'Ниво истраживања тамне материје';

  @override
  String get achDescSurveys => 'Државна истраживања';

  @override
  String get achDescTrader => 'Трговине на тржишту';

  @override
  String get achDescStorage => 'Ниво Централног складишта';

  @override
  String get achDescStreak => 'Низ дневних награда';

  @override
  String get achLabelCampus => 'Ниво Кампуса';

  @override
  String get achLabelAge => 'Дани';

  @override
  String get achLabelBalance => 'Кредити';

  @override
  String get achLabelValue => 'Вредност';

  @override
  String get achLabelHexes => 'Хексови';

  @override
  String get achLabelPlants => 'Нивои погона';

  @override
  String get achLabelMasters => 'Мастер дипломе';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Ниво истраживања';

  @override
  String get achLabelSurveys => 'Истраживања';

  @override
  String get achLabelTrader => 'Трговине';

  @override
  String get achLabelStorage => 'Ниво складишта';

  @override
  String get achLabelStreak => 'Дани у низу';

  @override
  String get achTitleQuests => 'Мајстор задатака';

  @override
  String get achDescQuests => 'Завршени дневни задаци';

  @override
  String get achLabelQuests => 'Задаци';

  @override
  String get achTitleDeliveries => 'Курир';

  @override
  String get achDescDeliveries => 'Обављене испоруке';

  @override
  String get achLabelDeliveries => 'Испоруке';

  @override
  String get achTitleSupplies => 'Старалац';

  @override
  String get achDescSupplies => 'Особље снабдевено, свака пуна трака';

  @override
  String get achLabelSupplies => 'Напуњене траке';

  @override
  String get achTitleMoves => 'Номад';

  @override
  String get achDescMoves => 'Пресељења Кампуса';

  @override
  String get achLabelMoves => 'Пресељења';

  @override
  String get achTitleBeta => 'Тестер затворене бете';

  @override
  String get achDescBeta => 'Учешће у затвореном тестирању';

  @override
  String get achTitleCredits => 'Шпица';

  @override
  String get achDescCredits => 'Погледани аутори слика';

  @override
  String get achTitleLegal => 'Ситна слова';

  @override
  String get achDescLegal =>
      'Прочитани услови коришћења и политика приватности';

  @override
  String get achTitlePolyglot => 'Полиглота';

  @override
  String get achDescPolyglot => 'Игра на сваком језику';

  @override
  String get achHiddenLabel => 'Скривено достигнуће';

  @override
  String get achBetaThanks =>
      'Хвала што си играо у затвореном тестирању и помогао у изградњи OpenRes!';

  @override
  String get highestLevel => ' (највиши)';

  @override
  String get creditGroupFlags => 'Заставе и иконе апликације';

  @override
  String get creditGroupMapData => 'Подаци карте';

  @override
  String get publicDomain => 'Јавно власништво';

  @override
  String get durExpired => 'истекло';

  @override
  String durDaysHours(String days, String hours) {
    return '$days дана $hours h';
  }

  @override
  String durDays(String days) {
    return '$days дана';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min мин $sec с';
  }

  @override
  String durSec(String sec) {
    return '$sec с';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days д $hours ч';
  }

  @override
  String leaseH(String hours) {
    return '$hours ч';
  }

  @override
  String durMin(String min) {
    return '$min мин';
  }

  @override
  String durHours(String hours) {
    return '$hours ч';
  }

  @override
  String get leaseRenewed90 => 'Закуп обновљен: 90 дана';

  @override
  String buyFromSystemAt(String price) {
    return 'Купи од система за $price';
  }

  @override
  String get creditGroupItems => 'Предмети';

  @override
  String get creditGroupPlants => 'Погони';

  @override
  String get creditGroupOperations => 'Делатности';

  @override
  String get creditGroupLand => 'Земљиште';

  @override
  String get todaysQuests => 'ДАНАШЊИ ЗАДАЦИ';

  @override
  String deliveredOfCount(String done, String total) {
    return 'Испоручено $done од $total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count надзорника';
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
      other: '$countString места за обуку',
      one: '1 место за обуку',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Обучи једног за $name';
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
      other: '$countString закачених картица',
      one: '1 закачена картица',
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
      other: '$countString секунди',
      one: '$countString секунда',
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
      other: '$countString закупа истиче за $days дана',
      one: '1 закуп истиче за $days дана',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return 'Одабрано: $count';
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
      other: '$countString хексова',
      one: '1 хекс',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount на сат';
  }

  @override
  String get iDontAgree => 'Не слажем се';

  @override
  String streakAmount(String amount) {
    return ' · Низ: $amount';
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
      other: 'Закупи $countString нових хексова',
      one: 'Закупи 1 нови хекс',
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
      other: 'Спроведи $countString државних истраживања',
      one: 'Спроведи 1 државно истраживање',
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
      other: 'Изгради или унапреди $countString погона',
      one: 'Изгради или унапреди 1 погон',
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
      other: 'Пошаљи $countString надзорника на обуку',
      one: 'Пошаљи 1 надзорника на обуку',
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
      other: 'Обави $countString трговина на тржишту',
      one: 'Обави 1 трговину на тржишту',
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
      other: 'Обнови закуп $countString хексова',
      one: 'Обнови закуп 1 хекса',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Посети свој Кампус';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додели $countString надзорника хексовима',
      one: 'Додели 1 надзорника хексу',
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
      other: 'Постави $countString налога за куповину на тржишту',
      one: 'Постави налог за куповину на тржишту',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Спроведи истраживање најмање 1 km од Кампуса';

  @override
  String get questPlaceCampus => 'Постави свој Кампус';

  @override
  String surveysDist(String dist) {
    return 'Истраживања $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Кампус је достигао ниво $level!';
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
      other: ' и $countString књига',
      one: ' и 1 књига',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' по $unit';
  }

  @override
  String get restartForLanguage =>
      'Поново покрените апликацију да би се применила промена језика.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}

/// The translations for Serbian, using the Cyrillic script (`sr_Cyrl`).
class AppLocalizationsSrCyrl extends AppLocalizationsSr {
  AppLocalizationsSrCyrl() : super('sr_Cyrl');

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Хекс којем истекне закуп губи се. Обнова враћа трајање закупа на 90 дана.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Надзорник на хексу повећава његову производњу, а образовањем постаје учинковитији. Свака разина Кампуса доноси још 10 надзорника. За образовање су потребне књиге и кредити, а сваки корак захтијева претходни.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Надзорник побољшава производњу хекса: +25 % чак и без образовања, до +200 % с магистеријем. Додирните Додели како бисте аутоматски послали најбољег слободног надзорника.';

  @override
  String get above => 'Изнад: ';

  @override
  String get account => 'Налог';

  @override
  String get achievements => 'Постигнућа';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Постигнућа: $p1 од $p2';
  }

  @override
  String get active => 'АКТИВНО';

  @override
  String get activityLog => 'Дневник активности';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Додаје вредност од ꞓ$p1 на сат';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Додаје вредност од ꞓ$p1 на сат на разини 1';
  }

  @override
  String get all => 'Све';

  @override
  String get allLevels => 'Сви нивои';

  @override
  String get allowLocation => 'Дозволи локацију';

  @override
  String get allowPreciseLocation => 'Дозволи прецизну локацију';

  @override
  String get alongTheTopTheSatelliteHides =>
      'На врху: икона сателита приказује или скрива боје истраживања, а шестерокут приказује или скрива хексове и Кампусе. Десно: повратак на вашу локацију те повећавање и смањивање приказа. Зумирати можете и двама прстима.';

  @override
  String get alreadyHere => 'Већ овде';

  @override
  String get alwaysPresent => 'Увијек присутно';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 на сат';
  }

  @override
  String get anotherCompany => 'друга компанија';

  @override
  String get appAppearance => 'Изглед апликације';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple је повезан на iPhone уређају. Овде се уместо тога пријави преко Google налога.';

  @override
  String get appoint => 'Додели';

  @override
  String get appointed => 'Додељен';

  @override
  String get atTheBestPrice => 'По најбољој цени';

  @override
  String get back => 'Натраг';

  @override
  String get backToHexes => 'Назад на хексове';

  @override
  String get backgroundColour => 'Боја позадине';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Прије градње видите квалитету, вредност по сату, цијену градње и закуп од 90 дана. $p1';
  }

  @override
  String get beforeYouPlay => 'Пре играња';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Најбоља цијена $p1$p2: $p3 купује $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Црна: потпуно црни екрани (штеди батерију на OLED екранима).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 књига · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 књига';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 књига · $p3 · +$p4 % на хексу';
  }

  @override
  String get bottomBar => 'Доња трака';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Купљено $qty × $name';
  }

  @override
  String get build => 'Изгради';

  @override
  String get buildAPlant => 'Изгради фабрику';

  @override
  String get buildFailed => 'Изградња није успела';

  @override
  String get buildHere => 'Изгради овде';

  @override
  String get buildYourFirstHex => 'Изгради свој први хекс';

  @override
  String get buildingFailedTheHexIsOut =>
      'Градња није успјела: хекс је изван домета.';

  @override
  String built(Object p1) {
    return 'Изграђено: $p1!';
  }

  @override
  String get buyOrder => 'Налог за куповину';

  @override
  String get byTappingIAgreeYouAccept =>
      'Додиром на „Слажем се” прихваташ Услове коришћења и Правила приватности.';

  @override
  String get campus => 'Кампус';

  @override
  String campus2(Object p1) {
    return 'Кампус $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · разина Кампуса $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Кампус $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Разина $lv';
  }

  @override
  String get campusLevels => 'Нивои Кампуса';

  @override
  String get campusMoveStarted24Hours =>
      'Премјештање Кампуса започело је: 24 сата';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Кампус се премешта овамо';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Кампус је постављен. Добро дошли у OpenRes!';

  @override
  String get cancel => 'Одустани';

  @override
  String get cancelFullRefund => 'Одустани, пуни поврат';

  @override
  String get cancelLease => 'Отказати закуп?';

  @override
  String get cancelLease2 => 'Откажи закуп';

  @override
  String get cancelMove => 'Откажи премештање';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Отказано: враћено $p1 књига и $p2';
  }

  @override
  String get centralStorage => 'Централно складиште';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Централно складиште је празно.\nИзградите хексове на карти како бисте производили сировине.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Разина Централног складишта $p1';
  }

  @override
  String get changeCompanyName => 'Промени назив компаније';

  @override
  String get changeName => 'Промени назив';

  @override
  String get cheatingNotAllowed => 'Варање је забрањено';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Провери интернет везу и покушај поново.';

  @override
  String get choosePlace => 'Изабери место';

  @override
  String get claim => 'Преузми';

  @override
  String get claimOnceADayTheReward2 =>
      'Преузмите награду једном дневно. Награда расте 7., 14. и 30. дана, уз бонус сваког 7. и 30. дана. Један пропуштени дан се опрашта, а два узастопна враћају низ на 1. дан.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Преузимајте дневну награду за низ: она расте, уз бонус сваког 7. и 30. дана. Један пропуштени дан се опрашта, а два прекидају низ. Испод су 3 дневна задатка, сваки с наградом по завршетку; један је увек брз.';

  @override
  String get claimTodaySReward => 'Преузми данашњу награду';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Иконе сата, батерије и обавештења. Превуци надоле од горње ивице да их видиш.';

  @override
  String get close => 'Затвори';

  @override
  String get colorPalette => 'Палета боја';

  @override
  String get colorsMapPanelsFullScreen => 'Боје · плоче карте · цијели заслон';

  @override
  String get comeWithin200MOnceA2 =>
      'Једном недељно приближите се Кампусу на 200 м. Сваки пропуштени недељу смањује производњу компаније за 10 % (никада испод 30 %).';

  @override
  String get comingSoon => 'Ускоро!';

  @override
  String get companies => 'Компаније';

  @override
  String get companiesThatBuildWithin30S =>
      'Компаније које граде у размаку до 30 s деле хекс.';

  @override
  String get company => 'Компанија';

  @override
  String get companyName => 'Назив компаније';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Назив компаније, разина Кампуса и кредити';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Назив компаније · повезани налоги · брисање';

  @override
  String get confirm => 'Потврди';

  @override
  String get connected => 'Повезано';

  @override
  String get connectedAccounts => 'Повезани налози';

  @override
  String get connectedTapToUnlink => 'Повезано. Додирните за прекид везе.';

  @override
  String get copied => 'Копирано';

  @override
  String get couldNotCancel => 'Отказивање није успело. Покушајте поново.';

  @override
  String get couldNotClaim => 'Није могуће преузети';

  @override
  String get couldNotClaimTheRewardTry =>
      'Није могуће преузети награду. Покушајте поновно.';

  @override
  String get couldNotDoThatCheckYour =>
      'Радња није успјела. Провјерите везу и покушајте поновно.';

  @override
  String get couldNotGetYourLocation => 'Није могуће утврдити вашу локацију';

  @override
  String get couldNotLoad => 'Учитавање није успело';

  @override
  String get couldNotLoadThePrices => 'Није могуће учитати цијене';

  @override
  String get couldNotLoadYourPlants => 'Није могуће учитати твоје фабрике.';

  @override
  String get couldNotMoveItTryAgain =>
      'Премјештање није успјело. Покушајте поновно.';

  @override
  String get couldNotPlaceIt => 'Постављање није успјело';

  @override
  String get couldNotReachTheServer => 'Није могуће повезати се са сервером.';

  @override
  String get couldNotRenew => 'Продужење није успјела';

  @override
  String get couldNotSell => 'Продаја није успјела';

  @override
  String get couldNotSendTheReport => 'Пријаву није могуће послати';

  @override
  String get couldNotShipTheGoodsTry =>
      'Робу није могуће отпремити. Покушајте поновно.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Опскрба није успјела. Покушајте поновно.';

  @override
  String get country => 'Држава';

  @override
  String get create => 'Изради';

  @override
  String get credits => 'Кредити';

  @override
  String get currentPassword => 'Тренутачна лозинка';

  @override
  String dLeft(Object p1) {
    return 'Преостало $p1 д';
  }

  @override
  String get dailyReward => 'Дневна награда';

  @override
  String get darkMatter => 'Тамна материја';

  @override
  String get darker => 'Тамније';

  @override
  String day(Object p1) {
    return 'Дан $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Дан $p1: додано ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Избриши налог';

  @override
  String deliver(Object p1, Object p2) {
    return 'Испоручи $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Испоручено: $amount';
  }

  @override
  String get deliveryQuests => 'ЗАДАЦИ ДОСТАВЕ';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Задаци испоруке откључавају се на разини Кампуса $p1';
  }

  @override
  String get display => 'Приказ';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Помичите карту док се нишан не нађе на добром налазишту унутар круга око вас. Гумб ће се активирати када хекс буде у домету: додирните га.';

  @override
  String get dueNow => 'Рок је сада';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Сваку врсту можеш искључити и ограничити по дану (или поставити Неограничено).';

  @override
  String get editMyOrder => 'Измени мој налог';

  @override
  String get educationLabel => 'Образовање';

  @override
  String get educationQueue => 'Ред за образовање';

  @override
  String get efficiency => 'Ефикасност';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % учинковитости';
  }

  @override
  String get empty => 'Празно';

  @override
  String get enableNotifications => 'Омогући обавештења';

  @override
  String get enterCompanyName => 'Унесите назив компаније';

  @override
  String get enterPassword => 'Унесите лозинку';

  @override
  String errorWith(Object error) {
    return 'Грешка: $error';
  }

  @override
  String get eventTypes => 'Врсте догађаја';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Свака разина Кампуса доноси 10 надзорника. Пошаљите једног на течај уз књиге: додирните Образуј. Виши ступњеви доносе већи бонус. Надзорник на образовању наставља радити на свом хексу на старом ступњу, а нови бонус добива по завршетку. Додели увек шаље најбољег слободног надзорника, па повуците па поновно доделите новог образованог надзорника на хекс.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Сви су достигли највиши степен образовања.';

  @override
  String get everyoneQueued =>
      'Сви надзорници који могу на образовање већ су у реду';

  @override
  String get everythingACompanyMakesInAn =>
      'Све што компанија произведе у сату (хексови и погони), вредновано по тржишним цијенама.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Овдје се налази све што унајмљујете. Закуп траје 90 дана: продужите га на вријеме или губите хекс. Нови хексови у почетку су јефтини, а пуну цијену досежу на разини Кампуса 10, зато градите рано.\n\nНадзорник повећава производњу хекса: +25 % без образовања, до +200 % с магистеријем. Додирните шећерну репу како бисте доделили надзорника.';

  @override
  String get findAPictureOrAuthor => 'Пронађи слику или аутора';

  @override
  String get findAnItem => 'Пронађи предмет';

  @override
  String get findTheBestSpot => 'Пронађи најбоље место';

  @override
  String get findingYou => 'Проналажење ваше локације';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Завршено. Нови задатак стиже сутра.';

  @override
  String get firstChangeFreeThenCredits =>
      'Прва промена је бесплатна, после се плаћа кредитима';

  @override
  String get firstNameChangeFree => 'Прва промена назива је бесплатна.';

  @override
  String get frameRateGps => 'Број сличица · GPS';

  @override
  String get freePlace => 'Слободно место';

  @override
  String get freeStartATrainingOnThe =>
      'Слободно: започните образовање на страници Кампуса';

  @override
  String get full => 'Пуно';

  @override
  String get fullGame => 'Пуна игра';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Држи до $full хексова уместо $free и развијај Кампус даље од нивоа 5 све до нивоа 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Откључај за $price';
  }

  @override
  String get fullGameFreeCode =>
      'Не можеш сада да платиш? Пиши нам на support@vrabac.eu и послаћемо ти бесплатан код за продавницу.';

  @override
  String get fullGamePending =>
      'Плаћање још није завршено. Игра се откључава чим буде.';

  @override
  String get fullGameRestore => 'Врати куповину';

  @override
  String get fullGameSupport =>
      'Развој и одржавање игре коштају. Подржи игру и откључај пуну игру: ова једна куповина нас одржава. Хвала!';

  @override
  String get fullGameThanks => 'Имаш пуну игру. Хвала што подржаваш OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Продавница тренутно није доступна. Покушај поново касније.';

  @override
  String get fullScreen => 'Цео екран';

  @override
  String get game => 'Игра';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Роба долази из Централног складишта. Било која роба за одређену потребу пуни њезину траку према вредности; вишак остаје у складишту.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Откривен је GPS емулатор или апликација за лажирање локације.\n\nИскључите га како бисте поновно отворили игру.';

  @override
  String get gpsRefreshInterval => 'Интервал освежавања GPS-а';

  @override
  String get grossProfitH => 'Бруто добит / х';

  @override
  String get hexesLeased => 'Закупљени хексови';

  @override
  String hLeft(Object p1) {
    return 'Преостало $p1 х';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 ч $p2 мин';
  }

  @override
  String get heatmap => 'Топлотна мапа';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Овдје купујете оно што вам треба и продајете оно што произведете. Купња је без пореза; продаватељи плаћају 5 до 25 % пореза на продају, најмање за робу коју производи мало компанији. Можете поставити и налоге за купњу па допустити другим компанијама да вам продају.\n\nНадзорници се образују помоћу књига. Додирните Књиге како бисте их купили.';

  @override
  String get hexNotFound => 'Хекс није пронађен';

  @override
  String get hexes => 'Хексови';

  @override
  String get hexesAndCampuses => 'Хексови и кампуси';

  @override
  String get hexesOnThisSpot => 'Хексови на овом месту';

  @override
  String get hidden => 'Скривено';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Скривено: ваши кредити приказују се усред гумба карте';

  @override
  String get hideBalance => 'Сакриј стање';

  @override
  String get hideNavigationBar => 'Сакриј навигацијску траку';

  @override
  String get hideStatusBar => 'Сакриј статусну траку';

  @override
  String get hold5SToDelete => 'Држи 5 s за брисање';

  @override
  String get holdToSelect => 'Држи за избор';

  @override
  String get howOftenThePhoneReadsYour =>
      'Колико често телефон очитава вашу локацију (GPS, Wi-Fi, мобилне антене и сензори кретања заједно, као Google карте). 1 с даје највећу прецизност и троши највише батерије; дуљи интервал штеди батерију, а точка се између очитања и даље глатко помиче. GPS се уопће не користи док је апликација у позадини. За најбољи резултат оставите укључене Googleову прецизност локације и Wi-Fi скенирање.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Колико су прозирне плоче изнад карте (гумби истраживања, одабир ресурса, горња трака). При 100 % плоче изгледају једнако као доња навигацијска трака.';

  @override
  String get howSupervisorsWork => 'Како раде надзорници';

  @override
  String get iAgree => 'Слажем се';

  @override
  String get iconSymbolColour => 'Боја икона и симбола';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Иконе, гумби, клизачи и истакнути елементи.';

  @override
  String get idle => 'НЕАКТИВНО';

  @override
  String get imageCredits => 'Заслуге за слике';

  @override
  String inH(Object p1) {
    return 'За $p1 х';
  }

  @override
  String get inResearch => 'У истраживању';

  @override
  String get inTheAppSSettingsOpen =>
      'У поставкама апликације отворите Допуштења, Локација, одаберите Допусти само тијеком упорабе апликације и укључите Прецизна локација.';

  @override
  String get inTraining => 'На обуци';

  @override
  String inTraining2(Object p1) {
    return 'На образовању · $p1';
  }

  @override
  String get interface => 'Интерфејс';

  @override
  String get intlWaters => 'Међународне воде';

  @override
  String get isItWorthIt => 'Исплати ли се?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item друге компаније';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op друге компаније';
  }

  @override
  String get keepIt => 'Задржи';

  @override
  String get kwhMakingH => 'Производња kWh / х';

  @override
  String get kwhUsingH => 'Потрошња kWh / х';

  @override
  String get language => 'Језик';

  @override
  String get languageDevice => 'Језик уређаја';

  @override
  String get later => 'Касније';

  @override
  String get laterWithABiggerCampus => 'Касније, са већим Кампусом';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Закуп истјече за: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Закуп 90 дана, продужи';

  @override
  String level(Object p1) {
    return 'Ниво $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Разина $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Нив. $level';
  }

  @override
  String get lighter => 'Светлије';

  @override
  String get linkAppleAccount => 'Повежите Apple налог на iPhone-у';

  @override
  String get linkCopied => 'Повезница копирана';

  @override
  String get linkGoogleAccount => 'Повежите Google налог';

  @override
  String get linkedYouCanSignInWith =>
      'Повезано: сада се можете пријавити овим налогом.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Повезивање није успело. Покушај поново.';

  @override
  String get location => 'Локација';

  @override
  String get logABuyer => 'купац';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Купљено $qty $name за $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Купљено $qty $name од $seller за $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Изграђен хекс $name (квалитет $quality) за $cost';
  }

  @override
  String get logCampusMove => 'Започето премештање Кампуса';

  @override
  String get logCampusMoveCancelled => 'Премештање Кампуса отказано';

  @override
  String get logCampusMoved => 'Кампус премештен';

  @override
  String get logCampusPlaced => 'Кампус постављен';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Кампус унапређен на ниво $level за $cost';
  }

  @override
  String get logCampusVisit => 'Кампус посећен';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Дневна награда, дан $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Истраживање тамне материје, ниво $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Надзорник је започео обуку $step ($cost, $books књига)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Напуштен хекс $name (враћено $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Напуштено $n хексова (враћено $refund)';
  }

  @override
  String get logIn => 'Пријава';

  @override
  String get logOut => 'Одјава';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Изграђено $name за $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name унапређено на ниво $level за $cost';
  }

  @override
  String logRename(Object name) {
    return 'Компанија преименована у $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Обновљен закуп хекса $name за $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Обновљено $n закупа за $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Продато $qty$unit $name за $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Продато $qty $name купцу $buyer за $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Централно складиште унапређено на ниво $level за $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Државно истраживање терена, $radius m, за $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Хекс промењен у $name (квалитет $quality) за $cost';
  }

  @override
  String get logToday => 'Данас';

  @override
  String get logYesterday => 'Јуче';

  @override
  String get look => 'Изглед';

  @override
  String lv(Object p1) {
    return 'Раз. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Произведите робу у својим погонима или је купите на Тржишту, затим је отпремите из Централног складишта. Испорука доноси 10 до 50 % више од вредности робе. Након довршеног задатка сутрадан долази нови.';

  @override
  String get makesHour => 'Производња / сат';

  @override
  String get mapBehindTheStatusBar => 'Мапа иза статусне траке';

  @override
  String get mapPanels => 'Плоче карте';

  @override
  String get market => 'Тржиште';

  @override
  String get marketAboveAsk => 'Изнад системске ASK цене.';

  @override
  String marketAuthorization(Object amount) {
    return 'Ауторизација: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Ауторизација:';

  @override
  String get marketBackToMarket => 'Натраг на Тржиште';

  @override
  String get marketBelowBid => 'Испод системске BID цене.';

  @override
  String get marketBuyFromSystem => 'Купи од система';

  @override
  String get marketBuyOrderPlaced => 'Налог за купњу постављен';

  @override
  String get marketBuyOrderUpdated => 'Налог за купњу ажуриран';

  @override
  String get marketBuyOrders => 'Налози за купњу';

  @override
  String get marketEditBuyOrder => 'Уреди налог за купњу';

  @override
  String get marketEscrowNote =>
      'Ауторизација резервише тај износ за извршење тржишног налога, попут депозита. Неизвршена количина се враћа при отказивању или након 2 дана. Промена цене ставља налог иза старијих налога по истој цени.';

  @override
  String get marketNoBuyOrders => 'Још нема налога за купњу других играча.';

  @override
  String get marketNoneInStorage => 'Нема у складишту';

  @override
  String get marketNoneToSell => 'Немаш ништа за продају.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Нема довољно кредита или места у Средишњем складишту.';

  @override
  String get marketNothingToSell => 'Нема ничега за продају';

  @override
  String get marketOrderCancelled => 'Налог отказан, кредити враћени';

  @override
  String get marketOrderFailed => 'Налог није извршен. Покушај поново.';

  @override
  String get marketPlaceBuyOrder => 'Постави налог за купњу';

  @override
  String get marketPlayerPays => 'играч плаћа';

  @override
  String get marketPricePerUnit => 'Цена по јединици';

  @override
  String marketQuantity(Object qty) {
    return 'Количина: $qty';
  }

  @override
  String get marketSalesTax => 'Порез на продају';

  @override
  String marketSellUpTo(Object amount) {
    return 'Продај · до $amount';
  }

  @override
  String get marketSellingFills =>
      'Продаја најпре испуњава најбоље налоге, а затим продаје систему. Продавац плаћа порез на продају; куповина је без пореза. При истој цени предност има старији налог.';

  @override
  String get marketSortAtoZ => 'Од А до Ж';

  @override
  String get marketSortLowestTax => 'Најнижи порез';

  @override
  String get marketSortYouOwn => 'Посједујеш';

  @override
  String get marketSystemPays => 'систем плаћа';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Продавци плаћају порез на продају од $minPct до $maxPct %, најмањи за робу коју производи мало компанија. Куповина је без пореза.';
  }

  @override
  String get marketTaxShort => 'порез';

  @override
  String get marketTheSystem => 'Систем';

  @override
  String get marketTutBuyBody =>
      'Систем увек продаје по овој цени, а куповина је без пореза. Додирни овде и купи 10 књига потребних за први Течај.';

  @override
  String marketYouHave(Object amount) {
    return 'Имаш $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Имаш $owned · места за $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Твој налог за купњу: $qty по $price';
  }

  @override
  String get marketYourBuyOrders => 'Твоји налози за купњу';

  @override
  String get masterOnOffForAllGame => 'Главни прекидач свих упозорења у игри';

  @override
  String maximumHelper(Object max) {
    return 'Максимално: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Члан од $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Преостало $p1 мин';
  }

  @override
  String get more => 'Више';

  @override
  String get moreOverflow => 'Више / додатно';

  @override
  String moreWaiting(Object p1) {
    return 'Још $p1 на чекању';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % више уз $p2';
  }

  @override
  String get mostEverMade => 'Највећа досадашња производња';

  @override
  String get moveHere => 'Премести овде';

  @override
  String get moveYourCampus => 'Премести Кампус';

  @override
  String get moveYourCampusHere => 'Премјестити Кампус овамо?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Премјештено за $p1. Погони до тада мирују.';
  }

  @override
  String get myCountry => 'Моја држава';

  @override
  String get myLocation => 'Моја локација';

  @override
  String get nameMustBe20CharactersOr => 'Назив може имати највише 20 знакова';

  @override
  String get nameYourCompany => 'Назови своју компанију';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Потребно $p1 књига, имате $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Потребно $amount';
  }

  @override
  String get netProfitH => 'Нето добит / х';

  @override
  String get newCompanyName => 'Нови назив компаније';

  @override
  String get next => 'Даље';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Сљедећи бонус $p1. дана';
  }

  @override
  String get nextLevel => 'Следећи ниво';

  @override
  String noAtThisSpot(Object p1) {
    return 'Нема $p1 на овом мјесту.';
  }

  @override
  String get noCampusYet => 'Још нема Кампуса';

  @override
  String get noFpsLimit => 'Без ограничења FPS-а';

  @override
  String get noHexesLeftHere => 'Овде нема слободних хексова.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Још немаш хексова. Истражи мапу, па гради гдје су боје топлије.';

  @override
  String get noLocationYet => 'Локација још није доступна';

  @override
  String get noOneHasMadeAnyYet => 'Још нитко није ништа произвео. Буди први.';

  @override
  String get noPriceData => 'Нема података о ценама';

  @override
  String get noQuestsRightNow => 'Тренутачно нема задатака';

  @override
  String get noSupervisor => 'Нема супервизора';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Нема приквачених мапица: све су под Више';

  @override
  String get notAvailable => 'Н/П';

  @override
  String get notEnoughCredits => 'Недовољно кредита';

  @override
  String get notEnoughCreditsYet => 'Још нема довољно кредита';

  @override
  String get notEnoughYet => 'Још увек недовољно';

  @override
  String get notForSaleForDarkMatter =>
      'Није за продају: за истраживање тамне твари';

  @override
  String get notNow => 'Не сада';

  @override
  String get nothingFound => 'Ништа није пронађено';

  @override
  String get nothingYet => 'Још ништа';

  @override
  String get notifications => 'Обавештења';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Сада +$p1 % · имате $p2 од $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return 'Довршено $p1 од $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 у складишту · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 од $p2 звјездица';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 јединица ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Једном мјесечно, као при постављању хекса: унутар 100 м од вас. Траје 24 сата.';

  @override
  String get oneLevel => '1 ниво';

  @override
  String get onePlaceInClass => 'још једно мјесто за образовање';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Један надзорник образује се на мјесту за образовање, а остали чекају у реду; додатна мјеста откључавају се с разинама Кампуса. Повуците оне на чекању како бисте променили редослијед, а отказивањем се све враћа. Додирните овде како бисте видјели своје.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Један се образује на мјесту за образовање, остали чекају у реду; број мјеста расте с разином Кампуса. Повуците за промјену редослиједа; отказивањем онога на чекању све се враћа. Образовање које је у тијеку не може се отказати.';

  @override
  String get onlyLettersAllowed =>
      'Допуштена су само слова, знаменке, размаци и . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Непрозирност';

  @override
  String get opacityPalette => 'Прозирност · палета';

  @override
  String get openAppSettings => 'Отвори подешавања апликације';

  @override
  String get openLocationSettings => 'Отвори подешавања локације';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes се игра на стварној карти, па користи вашу локацију док је апликација отворена: како би приказао карту око вас и провјерио удаљеност при истраживању, градњи или посјету Кампусу.\n\nВаш се положај шаље серверу игре само при тим радњама. Никада се не користи за огласе нити продаје, а не прикупља се када је апликација затворена. Други играчи виде само хексове и Кампусе које поставите, не и ваш положај.\n\nВише у Више › Правила приватности.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes се игра на стварној карти, зато локација телефона мора бити укључена.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes се игра на стварној карти па му је потребан ваш точан положај док је апликација отворена.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes треба ваш точан положај: хексови и истраживања овисе о мјесту на којем стварно стојите. Приближна локација може одступати километрима.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Откључава се на разини Кампуса $p1';
  }

  @override
  String get openstreetmapContributors => '© сарадници OpenStreetMap';

  @override
  String get other => 'Остало';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % од +$p2 % учинковитости';
  }

  @override
  String get overall => 'Укупно';

  @override
  String get password => 'Лозинка';

  @override
  String get perDay => 'По дану: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 по јединици$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 по јединици укључујући $p2% пореза';
  }

  @override
  String get performance => 'Перформансе';

  @override
  String get pinToBar => 'Приквачи на траку';

  @override
  String get pinnedTabsDragToReorder =>
      'Приквачене картице (повуците за промјену редослиједа)';

  @override
  String get placeHere => 'Постави овде';

  @override
  String get placeIt => 'Постави';

  @override
  String get placeOrder => 'Постави налог';

  @override
  String get placeYourCampus => 'Постави свој Кампус';

  @override
  String get placeYourCampusHere => 'Поставити Кампус овде?';

  @override
  String get placeYourCampusOnTheMap =>
      'Најпре постави Кампус на мапу: фабрике се граде унутар њега.';

  @override
  String get plants => 'Постројења';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Погони се налазе унутар Кампуса и претварају сировине у вреднију робу, примјерице дрво у грађу па у намјештај. За рад требају улазне сировине и електричну енергију у Складишту, зато производите струју соларним електранама, вјетроелектранама или електраном.';

  @override
  String get playGamesFailed =>
      'Пријава путем Play Gamesа није успјела. Употријебите Пријаву путем Googleа.';

  @override
  String get player => 'Играч';

  @override
  String get playersPaidDailyAverageDashed =>
      'Играчи који плаћају (дневни просек, испрекидано)';

  @override
  String get pleaseTryAgain => 'Покушај поново.';

  @override
  String get powerSupply => 'Снабдевање струјом';

  @override
  String get powerSupplyInfo =>
      'Проценат показује колико струје коју требају твоја постројења у раду се тренутно производи: 0 % нема струје, 100 % тачно довољно, више од 100 % више него што треба. Црвено до 50 %, наранџасто до 75 %, зелено изнад.';

  @override
  String get priceHistory => 'Историја цена';

  @override
  String get privacyPolicy => 'Правила приватности';

  @override
  String get production => 'Производња';

  @override
  String get productionLabel => 'Производња';

  @override
  String get profileSettingsOverflow =>
      'Профил, подешавања и додатне могућности';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 од $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Купи пуну игру';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Уложи Тантал-180м у истраживање: сваки ниво трајно повећава сву производњу твоје компаније за 1 %.';

  @override
  String get quality => 'Квалитет';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · квалитета $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Квалитет је ниска. Провјери истраживање: топлије боје су боље.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Квалитета $quality % · $lease';
  }

  @override
  String get quantity => 'Количина';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Задаци су додатни: сваки доноси награду када га завршите, а један је увек брз. Истјечу у поноћ (UTC), а нови стижу свакога дана. Не утјечу на ваш низ.';

  @override
  String get queue => 'Ред чекања:';

  @override
  String radiusM(Object p1) {
    return 'Полумјер: $p1 м';
  }

  @override
  String get rank => 'Поредак';

  @override
  String get rankedByCampusLevel => 'Поредано према разини Кампуса.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Досегните разину Кампуса $p1 како бисте видјели што слиједи';
  }

  @override
  String get recall => 'Повучи';

  @override
  String get removeFromBar => 'Уклони с траке';

  @override
  String get removeThisCompanyAndAllIts =>
      'Уклони ову компанију и све њезине податке';

  @override
  String renew(Object p1) {
    return 'Обнови $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Обнови ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Обнови: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Обнови све $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Обнови све: закуп се може продужити дан након градње или претходне обнове (следећа продужење за $p1 х).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Могућа продужење за $p1 х';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Продужење враћа трајање закупа на 90 дана. Цијена расте с бројем искориштених дана, а пуна је од 30. дана: продужење при крају доноси више дана за исту цијену.';

  @override
  String get report => 'Пријави';

  @override
  String get reportThisCompany => 'Пријави ову компанију';

  @override
  String get research => 'Истраживање';

  @override
  String get resetToDefault => 'Врати на задано';

  @override
  String get resetToDefault2 => 'Врати на задано';

  @override
  String get resources => 'Ресурси';

  @override
  String get resourcesLabel => 'Ресурси';

  @override
  String get restorePurchases => 'Врати куповине';

  @override
  String get retry => 'Покушај поново';

  @override
  String rewardAmount(Object amount) {
    return 'Награда: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Укупно мјеста за $p1 јединица. Електрична енергија налога се по kWh.';
  }

  @override
  String get salesTax => 'порез на продају';

  @override
  String get save => 'Сачувај';

  @override
  String get score => 'Резултат';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Резултат: вредност ваше компаније (кредити, складиште и све изграђено).';

  @override
  String get seeTheFirstStepsAgain => 'Поново погледај прве кораке';

  @override
  String get seeThroughTabBarOnThe => 'Прозирна трака мапица на мапи';

  @override
  String get sell => 'Продај';

  @override
  String sellItem(Object item) {
    return 'Продај $item';
  }

  @override
  String get settings => 'Подешавања';

  @override
  String get ship => 'Пошаљи';

  @override
  String get showOlder => 'Прикажи старије';

  @override
  String get signInWithGoogle => 'Пријави се преко Google налога';

  @override
  String get signInWithPlayGames => 'Пријави се преко Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Пријави се преко Google налога да би играо. Нови си? Затим бираш назив компаније.';

  @override
  String get skipTutorial => 'Прескочи водич';

  @override
  String get slideToInvest => 'Превуци за улагање';

  @override
  String get slideToSurveyTheLandAround =>
      'Повуците клизач како бисте истражили подручје око нишана. Карта ће се обојити: топлије боје значе квалитетнију шећерну репу. Помичите карту како бисте истражили околицу.';

  @override
  String get slideToUpgrade => 'Превуци за надоградњу';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Продано за ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Продано $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Дошло је до погрешке. Додирните за поновно учитавање.';

  @override
  String get sortLease => 'Закуп';

  @override
  String get sortOutput => 'Производња';

  @override
  String get sortQuality => 'Квалитет';

  @override
  String get staffSupplies => 'Потрепштине особља';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Добро опскрбљени запосленици повећавају укупну производњу: +$p1 % за сваку потребу коју задовољавате. Пуна трака траје $p2 дана, а цијели бонус вриједи док је барем напола пуна. Нове потребе откључавају се с развојем Кампуса.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name на разини $level';
  }

  @override
  String get standby => 'ПРИПРАВНОСТ';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 остаје у складишту';
  }

  @override
  String get storage => 'Складиште';

  @override
  String get storageIsFullHexesAndPlants =>
      'Складиште је пуно: хексови и погони престају га пунити';

  @override
  String get strong => 'Снажно';

  @override
  String get subtle => 'Суптилно';

  @override
  String get sugarBeet => 'Шећерна репа';

  @override
  String get supervisor => 'Надзорник';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Надзорник: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Надзорници';

  @override
  String supervisorsAppointed(Object p1) {
    return 'надзорника / $p1 додељено';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Опскрбљено: $p1 $p2';
  }

  @override
  String get supplies => 'Залихе';

  @override
  String get supply => 'Опскрба';

  @override
  String supplyQty(Object qty) {
    return 'Опскрби $qty';
  }

  @override
  String get surveyFailed => 'Истраживање терена није успело';

  @override
  String get surveyHeatmap => 'Топлинска мапа истраживања';

  @override
  String get surveyHere => 'Истражи овде';

  @override
  String get surveySettings => 'Подешавања истраживања';

  @override
  String surveyTax(Object p1) {
    return 'Порез на истраживање: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Истраживања проводи држава. Прати развој ваше компаније и с растом омогућује истраживања већег подручја; занимљиво, притом гледа разину вашег Кампуса.';

  @override
  String get switchProduct => 'Промени производ';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Промени производ (кошта једну обнову закупа)';

  @override
  String get switchedOffSwitchItOnTo => 'Искључено. Укључите како би радило.';

  @override
  String get system => 'Систем';

  @override
  String get systemBuysAtBid => 'Систем купује по цени (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Системна цијена $p1$p2 (нема куповних налога изнад ње)';
  }

  @override
  String get systemSellsAtAsk => 'Систем продаје по (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 слова, знаменки, размака и . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Настави';

  @override
  String get tRequired => 'Обавезно';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Кампус';

  @override
  String get tabCompany => 'Компанија';

  @override
  String get tabCountries => 'Државе';

  @override
  String get tabHexes => 'Хексови';

  @override
  String get tabLeaderboard => 'Ранг-листа';

  @override
  String get tabMap => 'Мапа';

  @override
  String get tabMarket => 'Тржиште';

  @override
  String get tabProduction => 'Производња';

  @override
  String get tabRewards => 'Награде';

  @override
  String get tabStorage => 'Складиште';

  @override
  String get tabTantalum => 'Тантал';

  @override
  String get tantalum => 'Тантал';

  @override
  String get tantalum180m => 'Тантал-180м';

  @override
  String get tantalumRank => 'Поредак за тантал';

  @override
  String get tapTheTopBarToOpen => 'Додирни горњу траку за отварање Компаније';

  @override
  String get termsOfUse => 'Услови коришћења';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Боја текста';

  @override
  String get thankYouAModeratorWillLook =>
      'Хвала. Модератор ће прегледати пријаву.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Слике Кампуса и мале иконе нацртане су за ову игру. Остале слике су фотографије кориштене према ниже наведеним лиценцама (обрезане и промењене величине). Додирните слику за копирање линка на извор.';

  @override
  String get theEducationQueue => 'Ред за образовање';

  @override
  String get theGesturePillOrTheBack =>
      'Трака за гесте или типке Натраг/Почетна. Повуци од доњег руба према горе за кориштење.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Хекс се уклања, а локација постаје слободна. Добивате натраг 30 % преосталог закупа: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Хекс је удаљен $p1 м: градите унутар 100 м.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Хексови се ослобађају и ондје сви могу градити. Враћа вам се ꞓ$p1 (30 % преостале вредности закупа).';
  }

  @override
  String get theLast7DaysTapA =>
      'Последњјих 7 дана. Додирни место да га видиш на мапи.';

  @override
  String get theMapButtons => 'Гумби карте';

  @override
  String get theMapShowsUnderTheBottom =>
      'Мапа се приказује испод доњих мапица; остале странице имају властиту позадину';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Картица Више садржи све остале странице и Поставке. У Поставкама можете приквачити омиљене картице на доњу траку. Овај водич можете поновно отворити у било којем тренутку: Више › Поставке › Игра › Водич.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Компанија која је произвела највише. Љествица тантала рангира колико су компаније уложиле у истраживање.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Зброј укупних резултата свих компанији из поједине земље.';

  @override
  String get theQueueIsFullWaitFor =>
      'Ред чекања је пун: сачекај слободно место';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Најрјеђи познати природни изотоп: нитко никада није опажао његово распадање. Ваш изотопни лабораториј производи га од тантала и суперналогала. Не може се продати, само произвести и уложити у истраживање тамне твари у Кампусу: свака разина трајно повећава укупну производњу за 1 %. Истраживање се откључава када свих 500 надзорника заврши магистериј (Кампус разина 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Стварни свијет ваша је карта. Водите компанију: пронађите квалитетно земљиште, закупите хексове и продајте њихову производњу.\n\nВодич можете поновно погледати у било којем тренутку под Више › Поставке › Игра › Водич.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Затим повуците за градњу.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Ова верзија нема слике трећих страна.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Ова промјена кошта ꞓ$p1 (имате ꞓ$p2). Свака следећа промјена кошта ꞓ$p3 више.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Ово је производња ваших хексова. На почетку је то шећерна репа: добро расте готово свуда и свака је компанија може користити. Касније овде бирате друге ресурсе, а покрај њих друге категорије.';

  @override
  String get thisNeedsPreciseLocation => 'За ово је потребна прецизна локација';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Да бисте дошли до тога: ꞓ$p1$p2, разина Централног складишта $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Данашња је награда ваша. Вратите се сутра.';

  @override
  String get todayYouGet => 'Данас добијаш';

  @override
  String get tooFar => 'Предалеко';

  @override
  String get topBar => 'Горња трака';

  @override
  String topUpdates(Object top) {
    return 'Првих $top · освјежава се сваких 5 минута';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Првих $p1 · освјежава се сваких 5 минута';
  }

  @override
  String get train => 'Образуј';

  @override
  String get trainASupervisor => 'Обучи надзорника';

  @override
  String trainingFor(Object p1) {
    return 'Образовање за $p1';
  }

  @override
  String get trainingSlot => 'Место за обуку:';

  @override
  String get tryAgain => 'Покушај поново';

  @override
  String get turnOnLocation => 'Укључи локацију';

  @override
  String get turnOnPreciseLocation => 'Укључи прецизну локацију';

  @override
  String get tutorial => 'Упутство';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Неограничено';

  @override
  String get unlink => 'Прекини повезивање';

  @override
  String unlink2(Object p1) {
    return 'Прекинути везу с $p1?';
  }

  @override
  String unlinked(Object p1) {
    return 'Прекинута веза с $p1.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Откључава се на разини Кампуса $p1';
  }

  @override
  String get unlockFullGame => 'Откључај пуну игру';

  @override
  String get unlocks => 'Откључава';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Откључава се на Кампусу $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'До +$p1 % када су све потребе задовољене';
  }

  @override
  String get update => 'Ажурирај';

  @override
  String get updatedTerms => 'Ажурирани услови';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Одмах ажурира тренутачну топлинску мапу.';

  @override
  String get upgradeFailed => 'Надоградња није успела';

  @override
  String upgradeToLevel(Object level) {
    return 'Надогради на разину $level';
  }

  @override
  String get usePreciseLocation => 'Користи прецизну локацију';

  @override
  String get outputH => 'Производња / h';

  @override
  String get valueH => 'Вредност / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Вриједност / х: $value без надзорника';
  }

  @override
  String get view => 'Прикажи';

  @override
  String get visit => 'Посети';

  @override
  String get visitDone =>
      'Посјет довршен: ваша компанија ове недеље ради пуном брзином';

  @override
  String get visitToGetBackTo100 => 'Посети да се вратиш на 100 %';

  @override
  String get waiting => 'На чекању';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Чека се $p1 у Централном складишту.';
  }

  @override
  String get waitingForLocation => 'Чекање ваше локације…';

  @override
  String waitingReadyIn(Object p1) {
    return 'На чекању · спремно за $p1';
  }

  @override
  String get warning => 'УПОЗОРЕЊЕ';

  @override
  String get weeklyVisit => 'Недељни посјет';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Добро дошао натраг! Брисање твоје компаније је отказано.';

  @override
  String welcomeName(Object name) {
    return 'Добро дошли, $name!';
  }

  @override
  String get welcomeToOpenres => 'Добро дошао у OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'О чему вас игра обавјештава';

  @override
  String get whenTheStatusBarShowsThe =>
      'Кад је статусна трака видљива, мапа се приказује иза ње уместо испод пуне траке.';

  @override
  String get whyAreYouReportingItA =>
      'Зашто пријављујеш ову компанију? Модератор ће провјерити пријаву, а компанији неће бити откривено тко ју је пријавио.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Ради: узима улазне ресурсе из Централног складишта и ондје похрањује производе.';

  @override
  String worth(Object p1) {
    return 'Вриједност $p1';
  }

  @override
  String get you => 'Ти';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Трошиш више електричне енергије него што производиш';

  @override
  String get youCanLinkItAgainLater =>
      'Можеш је поново повезати касније. Компанија мора имати још један начин пријаве.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Поновно премештање могуће је $p1.';
  }

  @override
  String get youGotToday => 'Данас примљено';

  @override
  String get youHave => 'Имаш';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Имате $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Немаш надзорника који испуњавају услове за ову обуку';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Јучер си прескочио дан, али твој низ још траје. Преузми данашњу награду да га задржиш.';

  @override
  String get youWillPay => 'Платићеш:';

  @override
  String get youWillReceive => 'Примићеш:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Ваш Кампус омогућује до $p1 м: 100 м за сваку разину Кампуса (5 км на разини Кампуса 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Ваш Кампус има 50 разина. Свака кошта кредите и материјале из Складишта те откључава нове ресурсе и погоне. Посјетите га једном недељно и приђите на 200 м: сваки пропуштени недељу смањује производњу за 10 %, до најмање 30 %.';

  @override
  String get yourCampusHighest => 'Твој Кампус досегнуо је највиши ниво';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Ваш Кампус сједиште је ваше компаније: 7 хексова који се развијају од шаторског насеља до пословног кампуса. Отворите карту и поставите га као хекс, унутар 100 м од себе.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Ваш Кампус ваш је дом на карти. Помичите карту док нишан није на жељеном мјесту унутар круга око вас, затим овде повуците клизач како бисте га поставили.';

  @override
  String get yourCampusMovesToThese72 =>
      'Ваш Кампус премешта се на ових 7 хексова. Премјештање траје 24 сата. Погони мирују до завршетка, хексови и даље производе, а премештање можете отказати прије завршетка. Сљедеће премештање могуће је 30 дана након завршетка овога.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Ваш Кампус заузима ових 7 хексова. Можете га премјестити једном мјесечно.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Ваша компанија и сви њезини подаци (Кампус, хексови, погони, складиште) бит ће обрисани за $p1 дана. Пријава тијеком тог раздобља отказује брисање. Назив компаније поновно постаје доступан.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Ваша компанија и сви њезини подаци (Кампус, хексови, погони, складиште) бит ће одмах обрисани. То се не може поништити. Назив компаније поновно постаје доступан.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Картица твоје компаније са статистикама';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Брисање ваше компаније већ је заказано за $p1. Поновна пријава отказује брисање.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Ваша компанија сада се зове $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Ваша компанија бит ће обрисана $p1. Пријавите се прије тога како бисте отказали брисање.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Твоји кредити нису приказани на горњој траци ни мапи';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Ваши хексови непрестано пуне Централно складиште. Додирните шећерну репу и продајте нешто. Складиште има заједнички капацитет за све предмете, а производња престаје када се напуни, зато га надограђујте како напредујете.';

  @override
  String get yourLocation => 'Твоја локација';

  @override
  String get yourPassword => 'Твоја лозинка';

  @override
  String get yourPlants => 'Твоје фабрике';

  @override
  String get yours => 'твоје';

  @override
  String get zoomIn => 'Увећај приказ';

  @override
  String get zoomOut => 'Умањи приказ';

  @override
  String nextVisitWithin(String duration) {
    return 'Сљедећи посјет за $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Потребно $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: достигнућа';
  }

  @override
  String levelsCount(String count) {
    return '$count разина';
  }

  @override
  String get age => 'Старост';

  @override
  String daysShort(String n) {
    return '$n д';
  }

  @override
  String get overallRank => 'Укупни ранг';

  @override
  String get hexesRank => 'Ранг по хексовима';

  @override
  String qualityShort(String q) {
    return 'К $q%';
  }

  @override
  String get newUpdateAvailable => 'Доступно је ново ажурирање';

  @override
  String fastestRefreshRate(String hz) {
    return 'Користи највишу фреквенцију освјежавања заслона$hz. Углађеније, али троши више батерије.';
  }

  @override
  String newVersionReady(String app) {
    return 'Нова верзија апликације $app доступна је на Google Плаyу. Ажурирајте је за најновије поправке и значајке.';
  }

  @override
  String get best => 'најбољи';

  @override
  String get thirtyDayBonus => 'Бонус за 30 дана';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Откључава се на разини Кампуса $level';
  }

  @override
  String get sevenDayBonus => 'Бонус за 7 дана';

  @override
  String get notifOrderFilled => 'Налог за куповину је испуњен';

  @override
  String get notifEducationDone => 'Обука завршена';

  @override
  String get notifLeasesEnding => 'Закупи истичу за 3 дана';

  @override
  String get notifCampusMoved => 'Кампус премештен';

  @override
  String get notifStorageFilling => 'Централно складиште се пуни';

  @override
  String get notifStorageFull => 'Централно складиште је пуно';

  @override
  String get bestPriceOnly => 'Само најбоља цена';

  @override
  String upToPercentLess(Object pct) {
    return 'До $pct % мање';
  }

  @override
  String get googleNotSetUpVersion =>
      'Google пријава још није постављена за ову верзију апликације (погрешка 10).';

  @override
  String get noConnectionGoogle =>
      'Нема везе с Googleом. Провјерите интернет и покушајте поновно.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google пријава није успјела ($code). Покушајте поновно.';
  }

  @override
  String get appleSignInFailed =>
      'Пријава преко Apple-а није успела. Покушајте поново.';

  @override
  String get signInFailed => 'Пријава није успела';

  @override
  String get couldNotReachServer =>
      'Није могуће приступити серверу. Провјерите везу.';

  @override
  String serverError(String code) {
    return 'Погрешка сервера ($code)';
  }

  @override
  String get couldNotDoThat => 'Радња није успјела. Покушајте поновно.';

  @override
  String get downToSystemPrice => 'До системске цијене';

  @override
  String get reportReasonInsults =>
      'Увреде, говор мржње, псовке, исмијавање других, сексуализирани изрази или пропаганда';

  @override
  String get gameAlerts => 'Обавештења из игре';

  @override
  String get solarFarm => 'Соларна електрана';

  @override
  String get windFarm => 'Ветропарк';

  @override
  String get reasonOffensiveName => 'Увредљиво име компаније';

  @override
  String get reasonCheating => 'Варање';

  @override
  String get reasonCheatingDetail =>
      'Лажирана локација, ботови или више компанији';

  @override
  String get reasonSomethingElse => 'Нешто друго';

  @override
  String get reasonSomethingElseDetail =>
      'Још нешто што модератор треба провјерити';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продужено $countString закупа: сваки траје 90 дана',
      one: 'Продужен 1 закуп: сваки траје 90 дана',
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
      other: 'Откажи $countString закупа',
      one: 'Откажи 1 закуп',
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
      other: 'Отказано $countString закупа: враћено $refund',
      one: 'Отказан 1 закуп: враћено $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Непознат аутор';

  @override
  String get gpsPrivacyText =>
      'OpenRes се игра на стварној карти, па користи вашу локацију док је апликација отворена: како би приказао карту око вас и провјерио удаљеност при истраживању, градњи или посјету Кампусу.\n\nВаш се положај шаље серверу игре само при тим радњама. Никада се не користи за огласе нити продаје, а не прикупља се када је апликација затворена. Други играчи виде само хексове и Кампусе које поставите, не и ваш положај.\n\nВише у Више › Правила приватности.';

  @override
  String get noSupervisorBase =>
      'Без надзорника: овај хекс производи основну количину';

  @override
  String get supervisorAppointed => 'Надзорник је додељен';

  @override
  String get supervisorWentBack => 'Надзорник се вратио у кампус';

  @override
  String get startPlaying => 'Започни игру';

  @override
  String get nothingHereYet => 'Овдје још нема ничега';

  @override
  String get heatmapClassic => 'Класично';

  @override
  String get heatmapCold => 'Хладно';

  @override
  String get heatmapContrast => 'Контраст';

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
      'Збројите цијену градње и закупа па поделите с вриједношћу по сату: толико је сати потребно за поврат улагања. Закуп траје 2.160 сати, па циљајте знатно мање јер порез на продају узима дио прихода.';

  @override
  String get catRawOres => 'Сирове руде';

  @override
  String get catForestry => 'Шумарство';

  @override
  String get catAgriculture => 'Пољопривреда';

  @override
  String get catLivestock => 'Сточарство';

  @override
  String get catFish => 'Риба';

  @override
  String get catPower => 'Енергија';

  @override
  String get groupRawMaterials => 'Сировине';

  @override
  String get groupProducts => 'Производи';

  @override
  String get groupSpecial => 'Посебно';

  @override
  String get achTitleCampus => 'Кампус';

  @override
  String get achTitleAge => 'Ветеран';

  @override
  String get achTitleBalance => 'Тајкун';

  @override
  String get achTitleValue => 'Најбољи резултат';

  @override
  String get achTitleHexes => 'Земљопоседник';

  @override
  String get achTitlePlants => 'Индустријалац';

  @override
  String get achTitleMasters => 'Академија';

  @override
  String get achTitleTantalum => 'Ловац на изотопе';

  @override
  String get achTitleDarkMatter => 'Тамна материја';

  @override
  String get achTitleSurveys => 'Геодета';

  @override
  String get achTitleTrader => 'Трговац';

  @override
  String get achTitleStorage => 'Магационер';

  @override
  String get achTitleStreak => 'Веран играч';

  @override
  String get achDescCampus => 'Достигни ниво Кампуса';

  @override
  String get achDescAge => 'Старост налога';

  @override
  String get achDescBalance => 'Стање налога';

  @override
  String get achDescValue => 'Вредност компаније';

  @override
  String get achDescHexes => 'Изнајмљени хексови';

  @override
  String get achDescPlants => 'Укупни нивои погона';

  @override
  String get achDescMasters => 'Надзорници са мастер дипломом';

  @override
  String get achDescTantalum => 'Произведени тантал-180m';

  @override
  String get achDescDarkMatter => 'Ниво истраживања тамне материје';

  @override
  String get achDescSurveys => 'Државна истраживања';

  @override
  String get achDescTrader => 'Трговине на тржишту';

  @override
  String get achDescStorage => 'Ниво Централног складишта';

  @override
  String get achDescStreak => 'Низ дневних награда';

  @override
  String get achLabelCampus => 'Ниво Кампуса';

  @override
  String get achLabelAge => 'Дани';

  @override
  String get achLabelBalance => 'Кредити';

  @override
  String get achLabelValue => 'Вредност';

  @override
  String get achLabelHexes => 'Хексови';

  @override
  String get achLabelPlants => 'Нивои погона';

  @override
  String get achLabelMasters => 'Мастер дипломе';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Ниво истраживања';

  @override
  String get achLabelSurveys => 'Истраживања';

  @override
  String get achLabelTrader => 'Трговине';

  @override
  String get achLabelStorage => 'Ниво складишта';

  @override
  String get achLabelStreak => 'Дани у низу';

  @override
  String get achTitleQuests => 'Мајстор задатака';

  @override
  String get achDescQuests => 'Завршени дневни задаци';

  @override
  String get achLabelQuests => 'Задаци';

  @override
  String get achTitleDeliveries => 'Курир';

  @override
  String get achDescDeliveries => 'Обављене испоруке';

  @override
  String get achLabelDeliveries => 'Испоруке';

  @override
  String get achTitleSupplies => 'Старалац';

  @override
  String get achDescSupplies => 'Особље снабдевено, свака пуна трака';

  @override
  String get achLabelSupplies => 'Напуњене траке';

  @override
  String get achTitleMoves => 'Номад';

  @override
  String get achDescMoves => 'Пресељења Кампуса';

  @override
  String get achLabelMoves => 'Пресељења';

  @override
  String get achTitleBeta => 'Тестер затворене бете';

  @override
  String get achDescBeta => 'Учешће у затвореном тестирању';

  @override
  String get achTitleCredits => 'Шпица';

  @override
  String get achDescCredits => 'Погледани аутори слика';

  @override
  String get achTitleLegal => 'Ситна слова';

  @override
  String get achDescLegal =>
      'Прочитани услови коришћења и политика приватности';

  @override
  String get achTitlePolyglot => 'Полиглота';

  @override
  String get achDescPolyglot => 'Игра на сваком језику';

  @override
  String get achHiddenLabel => 'Скривено достигнуће';

  @override
  String get achBetaThanks =>
      'Хвала што си играо у затвореном тестирању и помогао у изградњи OpenRes!';

  @override
  String get highestLevel => ' (највиши)';

  @override
  String get creditGroupFlags => 'Заставе и иконе апликације';

  @override
  String get creditGroupMapData => 'Подаци карте';

  @override
  String get publicDomain => 'Јавно власништво';

  @override
  String get durExpired => 'истекло';

  @override
  String durDaysHours(String days, String hours) {
    return '$days дана $hours h';
  }

  @override
  String durDays(String days) {
    return '$days дана';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min мин $sec с';
  }

  @override
  String durSec(String sec) {
    return '$sec с';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days д $hours ч';
  }

  @override
  String leaseH(String hours) {
    return '$hours ч';
  }

  @override
  String durMin(String min) {
    return '$min мин';
  }

  @override
  String durHours(String hours) {
    return '$hours ч';
  }

  @override
  String get leaseRenewed90 => 'Закуп обновљен: 90 дана';

  @override
  String buyFromSystemAt(String price) {
    return 'Купи од система за $price';
  }

  @override
  String get creditGroupItems => 'Предмети';

  @override
  String get creditGroupPlants => 'Погони';

  @override
  String get creditGroupOperations => 'Делатности';

  @override
  String get creditGroupLand => 'Земљиште';

  @override
  String get todaysQuests => 'ДАНАШЊИ ЗАДАЦИ';

  @override
  String deliveredOfCount(String done, String total) {
    return 'Испоручено $done од $total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count надзорника';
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
      other: '$countString места за обуку',
      one: '1 место за обуку',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Обучи једног за $name';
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
      other: '$countString закачених картица',
      one: '1 закачена картица',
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
      other: '$countString секунди',
      one: '$countString секунда',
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
      other: '$countString закупа истиче за $days дана',
      one: '1 закуп истиче за $days дана',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return 'Одабрано: $count';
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
      other: '$countString хексова',
      one: '1 хекс',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount на сат';
  }

  @override
  String get iDontAgree => 'Не слажем се';

  @override
  String streakAmount(String amount) {
    return ' · Низ: $amount';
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
      other: 'Закупи $countString нових хексова',
      one: 'Закупи 1 нови хекс',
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
      other: 'Спроведи $countString државних истраживања',
      one: 'Спроведи 1 државно истраживање',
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
      other: 'Изгради или унапреди $countString погона',
      one: 'Изгради или унапреди 1 погон',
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
      other: 'Пошаљи $countString надзорника на обуку',
      one: 'Пошаљи 1 надзорника на обуку',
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
      other: 'Обави $countString трговина на тржишту',
      one: 'Обави 1 трговину на тржишту',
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
      other: 'Обнови закуп $countString хексова',
      one: 'Обнови закуп 1 хекса',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Посети свој Кампус';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додели $countString надзорника хексовима',
      one: 'Додели 1 надзорника хексу',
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
      other: 'Постави $countString налога за куповину на тржишту',
      one: 'Постави налог за куповину на тржишту',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Спроведи истраживање најмање 1 km од Кампуса';

  @override
  String get questPlaceCampus => 'Постави свој Кампус';

  @override
  String surveysDist(String dist) {
    return 'Истраживања $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Кампус је достигао ниво $level!';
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
      other: ' и $countString књига',
      one: ' и 1 књига',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' по $unit';
  }

  @override
  String get restartForLanguage =>
      'Поново покрените апликацију да би се применила промена језика.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
