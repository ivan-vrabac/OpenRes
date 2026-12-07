// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Гекс, срок аренды которого истёк, теряется. Продление возвращает срок до 90 дней.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Руководитель на гексе увеличивает его производство, а обучение повышает эффективность. Каждый уровень кампуса даёт ещё 10 руководителей. Для обучения нужны книги и кредиты, а каждый этап следует за предыдущим.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Руководитель улучшает работу гекса: +25 % даже без обучения и до +200 % со степенью магистра. Нажмите «Назначить», чтобы автоматически отправить лучшего свободного руководителя.';

  @override
  String get above => 'Выше: ';

  @override
  String get account => 'Учётная запись';

  @override
  String get achievements => 'Достижения';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Достижения: $p1 из $p2';
  }

  @override
  String get active => 'АКТИВНО';

  @override
  String get activityLog => 'Журнал действий';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Добавляет ꞓ$p1 стоимости в час';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Добавляет ꞓ$p1 стоимости в час на уровне 1';
  }

  @override
  String get all => 'Все';

  @override
  String get allLevels => 'Все уровни';

  @override
  String get allowLocation => 'Разрешить геолокацию';

  @override
  String get allowPreciseLocation => 'Разрешить точное местоположение';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Вверху значок спутника показывает или скрывает цвета разведки, а шестиугольник показывает или скрывает гексы и кампусы. Справа: возврат к своему местоположению, увеличение и уменьшение масштаба. Масштаб также меняется двумя пальцами.';

  @override
  String get alreadyHere => 'Уже здесь';

  @override
  String get alwaysPresent => 'Всегда показывать';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 в час';
  }

  @override
  String get anotherCompany => 'другая компания';

  @override
  String get appAppearance => 'Внешний вид приложения';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple привязан на iPhone. Здесь войдите через Google.';

  @override
  String get appoint => 'Назначить';

  @override
  String get appointed => 'Назначен';

  @override
  String get atTheBestPrice => 'По лучшей цене';

  @override
  String get back => 'Назад';

  @override
  String get backToHexes => 'Назад к гексам';

  @override
  String get backgroundColour => 'Цвет фона';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Перед строительством вы увидите качество, стоимость в час, цену постройки и аренду на 90 дней. $p1';
  }

  @override
  String get beforeYouPlay => 'Перед игрой';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Лучшая цена $p1$p2: $p3 покупает $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Чёрный: полностью чёрные экраны (экономит заряд на OLED-дисплеях).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 книг · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 книг';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 книг · $p3 · +$p4 % на гексе';
  }

  @override
  String get bottomBar => 'Нижняя панель';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Куплено $qty × $name';
  }

  @override
  String get build => 'Построить';

  @override
  String get buildAPlant => 'Построить завод';

  @override
  String get buildFailed => 'Не удалось построить';

  @override
  String get buildHere => 'Построить здесь';

  @override
  String get buildYourFirstHex => 'Постройте свой первый гекс';

  @override
  String get buildingFailedTheHexIsOut =>
      'Не удалось построить: гекс находится вне зоны действия.';

  @override
  String built(Object p1) {
    return 'Построено: $p1!';
  }

  @override
  String get buyOrder => 'Заявка на покупку';

  @override
  String get byTappingIAgreeYouAccept =>
      'Нажимая «Согласен», вы принимаете Условия использования и Политику конфиденциальности.';

  @override
  String get campus => 'Кампус';

  @override
  String campus2(Object p1) {
    return 'Кампус $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · уровень кампуса $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Кампус $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Уровень $lv';
  }

  @override
  String get campusLevels => 'Уровни Кампуса';

  @override
  String get campusMoveStarted24Hours =>
      'Перемещение кампуса началось: 24 часа';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · кампус перемещается сюда';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Кампус размещён. Добро пожаловать в OpenRes!';

  @override
  String get cancel => 'Отмена';

  @override
  String get cancelFullRefund => 'Отменить, полный возврат';

  @override
  String get cancelLease => 'Отменить аренду?';

  @override
  String get cancelLease2 => 'Отменить аренду';

  @override
  String get cancelMove => 'Отменить перемещение';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Отменено: возвращены $p1 книг и $p2';
  }

  @override
  String get centralStorage => 'Центральный склад';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Центральный склад пуст.\nСтройте гексы на карте, чтобы добывать сырьё.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Уровень Центрального склада $p1';
  }

  @override
  String get changeCompanyName => 'Изменить название компании';

  @override
  String get changeName => 'Изменить название';

  @override
  String get cheatingNotAllowed => 'Читерство запрещено';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Проверьте подключение к интернету и повторите попытку.';

  @override
  String get choosePlace => 'Выбрать место';

  @override
  String get claim => 'Забрать';

  @override
  String get claimOnceADayTheReward2 =>
      'Забирайте награду раз в день. Она увеличивается в дни 7, 14 и 30, с бонусом каждый 7-й и 30-й день. Один пропущенный день прощается, два подряд сбрасывают серию на день 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Забирайте ежедневную награду, чтобы продолжать серию: она растёт, с бонусом каждый 7-й и 30-й день. Один пропуск прощается, два обнуляют серию. Ниже есть 3 задания в день, каждое оплачивается после выполнения; одно всегда быстрое.';

  @override
  String get claimTodaySReward => 'Забрать награду за сегодня';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Значки часов, батареи и уведомлений. Проведите вниз от верхнего края, чтобы увидеть их.';

  @override
  String get close => 'Закрыть';

  @override
  String get colorPalette => 'Цветовая палитра';

  @override
  String get colorsMapPanelsFullScreen => 'Цвета · панели карты · полный экран';

  @override
  String get comeWithin200MOnceA2 =>
      'Раз в неделю подходите к кампусу на расстояние не более 200 м. Каждая пропущенная неделя снижает производство компании на 10 % (но не ниже 30 %).';

  @override
  String get comingSoon => 'Скоро!';

  @override
  String get companies => 'Компании';

  @override
  String get companiesThatBuildWithin30S =>
      'Компании, построившие объекты с разницей не более 30 s, делят один гекс.';

  @override
  String get company => 'Компания';

  @override
  String get companyName => 'Название компании';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Название компании, уровень кампуса и кредиты';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Название компании · привязанные аккаунты · удаление';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get connected => 'Подключено';

  @override
  String get connectedAccounts => 'Привязанные аккаунты';

  @override
  String get connectedTapToUnlink => 'Подключено. Нажмите, чтобы отвязать.';

  @override
  String get copied => 'Скопировано';

  @override
  String get couldNotCancel => 'Не удалось отменить. Попробуйте ещё раз.';

  @override
  String get couldNotClaim => 'Не удалось получить';

  @override
  String get couldNotClaimTheRewardTry =>
      'Не удалось получить награду. Попробуйте снова.';

  @override
  String get couldNotDoThatCheckYour =>
      'Не удалось выполнить действие. Проверьте подключение и попробуйте снова.';

  @override
  String get couldNotGetYourLocation =>
      'Не удалось определить ваше местоположение';

  @override
  String get couldNotLoad => 'Не удалось загрузить';

  @override
  String get couldNotLoadThePrices => 'Не удалось загрузить цены';

  @override
  String get couldNotLoadYourPlants => 'Не удалось загрузить ваши заводы.';

  @override
  String get couldNotMoveItTryAgain =>
      'Не удалось переместить. Попробуйте снова.';

  @override
  String get couldNotPlaceIt => 'Не удалось разместить';

  @override
  String get couldNotReachTheServer => 'Не удалось связаться с сервером.';

  @override
  String get couldNotRenew => 'Не удалось продлить';

  @override
  String get couldNotSell => 'Не удалось продать';

  @override
  String get couldNotSendTheReport => 'Не удалось отправить жалобу';

  @override
  String get couldNotShipTheGoodsTry =>
      'Не удалось отправить товары. Попробуйте снова.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Не удалось снабдить. Попробуйте снова.';

  @override
  String get country => 'Страна';

  @override
  String get create => 'Создать';

  @override
  String get credits => 'Кредиты';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String dLeft(Object p1) {
    return 'Осталось $p1 дн.';
  }

  @override
  String get dailyReward => 'Ежедневная награда';

  @override
  String get darkMatter => 'Тёмная материя';

  @override
  String get darker => 'Темнее';

  @override
  String day(Object p1) {
    return 'День $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'День $p1: добавлено ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String deliver(Object p1, Object p2) {
    return 'Доставить $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Доставлено: $amount';
  }

  @override
  String get deliveryQuests => 'ЗАДАНИЯ НА ДОСТАВКУ';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Задания на доставку открываются на уровне кампуса $p1';
  }

  @override
  String get display => 'Отображение';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Переместите карту так, чтобы прицел оказался на перспективном участке внутри круга вокруг вас. Кнопка активируется, когда гекс будет в зоне действия: нажмите её.';

  @override
  String get dueNow => 'Срок наступил';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Каждый тип можно отключить или ограничить в день (либо выбрать Без ограничений).';

  @override
  String get editMyOrder => 'Изменить мою заявку';

  @override
  String get educationLabel => 'Обучение';

  @override
  String get educationQueue => 'Очередь обучения';

  @override
  String get efficiency => 'Эффективность';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % эффективности';
  }

  @override
  String get empty => 'Пусто';

  @override
  String get enableNotifications => 'Включить уведомления';

  @override
  String get enterCompanyName => 'Введите название компании';

  @override
  String get enterPassword => 'Введите пароль';

  @override
  String errorWith(Object error) {
    return 'Ошибка: $error';
  }

  @override
  String get eventTypes => 'Типы событий';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Каждый уровень кампуса даёт 10 руководителей. Отправьте одного на курс, используя книги: нажмите «Обучить». Более высокие ступени дают больший бонус. Во время обучения руководитель продолжает работать на своём гексе на прежнем уровне и получает новую прибавку после завершения. «Назначить» всегда выбирает лучшего свободного руководителя, поэтому отзовите недавно обученного и назначьте его снова.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Все достигли высшего уровня образования.';

  @override
  String get everyoneQueued =>
      'Все руководители, которым доступно обучение, уже в очереди';

  @override
  String get everythingACompanyMakesInAn =>
      'Всё, что компания производит за час (гексы и предприятия), оценённое по рыночным ценам.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Здесь находится всё, что вы арендуете. Аренда длится 90 дней: продлите вовремя, иначе потеряете гекс. Новые гексы поначалу дешёвые, а полную цену получают на уровне кампуса 10, поэтому стройте побольше заранее.\n\nРуководитель повышает производство гекса на +25 % без обучения и до +200 % со степенью магистра. Нажмите на сахарную свёклу, чтобы назначить руководителя.';

  @override
  String get findAPictureOrAuthor => 'Найти изображение или автора';

  @override
  String get findAnItem => 'Найти предмет';

  @override
  String get findTheBestSpot => 'Найдите лучшее место';

  @override
  String get findingYou => 'Поиск вашего местоположения';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Завершено. Новое задание появится завтра.';

  @override
  String get firstChangeFreeThenCredits =>
      'Первое изменение бесплатно, затем за кредиты';

  @override
  String get firstNameChangeFree => 'Первое изменение названия бесплатно.';

  @override
  String get frameRateGps => 'Частота кадров · GPS';

  @override
  String get freePlace => 'Свободное место';

  @override
  String get freeStartATrainingOnThe =>
      'Свободно: начните обучение на странице кампуса';

  @override
  String get full => 'Полный';

  @override
  String get fullGame => 'Полная версия';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Держите до $full гексов вместо $free и развивайте кампус дальше уровня 5, вплоть до уровня 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Открыть за $price';
  }

  @override
  String get fullGameFreeCode =>
      'Не можете заплатить сейчас? Напишите нам на support@vrabac.eu, и мы пришлём бесплатный код для магазина.';

  @override
  String get fullGamePending =>
      'Оплата ещё не завершена. Игра откроется, как только она пройдёт.';

  @override
  String get fullGameRestore => 'Восстановить покупку';

  @override
  String get fullGameSupport =>
      'Разработка и поддержка игры стоят денег. Поддержите игру и откройте полную версию: эта одна покупка помогает нам работать. Спасибо!';

  @override
  String get fullGameThanks =>
      'У вас полная версия. Спасибо за поддержку OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Магазин сейчас недоступен. Попробуйте позже.';

  @override
  String get fullScreen => 'Полный экран';

  @override
  String get game => 'Игра';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Товары поступают с Центрального склада. Любой подходящий товар заполняет шкалу потребности согласно своей стоимости; лишнее остаётся на складе.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Обнаружен эмулятор GPS или подмена местоположения.\n\nОтключите их, чтобы снова открыть игру.';

  @override
  String get gpsRefreshInterval => 'Интервал обновления GPS';

  @override
  String get grossProfitH => 'Валовая прибыль / ч';

  @override
  String get hexesLeased => 'Арендованные гексы';

  @override
  String hLeft(Object p1) {
    return 'Осталось $p1 ч';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 ч $p2 мин';
  }

  @override
  String get heatmap => 'Тепловая карта';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Здесь вы покупаете нужные товары и продаёте произведённые. Покупки не облагаются налогом; продавцы платят от 5 до 25 % налога с продажи, меньше всего за товары, которые производят немногие компании. Также можно разместить заказы на покупку и позволить другим компаниям продавать вам товары.\n\nРуководители учатся по книгам. Нажмите «Книги», чтобы их купить.';

  @override
  String get hexNotFound => 'Гекс не найден';

  @override
  String get hexes => 'Гексы';

  @override
  String get hexesAndCampuses => 'Гексы и кампусы';

  @override
  String get hexesOnThisSpot => 'Гексы в этом месте';

  @override
  String get hidden => 'Скрыто';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Скрыто: ваши кредиты отображаются посередине кнопок карты';

  @override
  String get hideBalance => 'Скрыть баланс';

  @override
  String get hideNavigationBar => 'Скрыть панель навигации';

  @override
  String get hideStatusBar => 'Скрыть строку состояния';

  @override
  String get hold5SToDelete => 'Удерживайте 5 s для удаления';

  @override
  String get holdToSelect => 'Удерживайте для выбора';

  @override
  String get howOftenThePhoneReadsYour =>
      'Как часто телефон определяет ваше местоположение (GPS, Wi-Fi, вышки сотовой связи и датчики движения вместе, как Google Maps). Интервал 1 с наиболее точен, но сильнее расходует батарею; более длинный экономит заряд, а точка продолжает плавно двигаться между измерениями. В фоне GPS не используется. Для лучшего результата включите точность геолокации Google и сканирование Wi-Fi.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Прозрачность панелей над картой (кнопки разведки, выбор ресурсов, верхняя панель). При 100 % они выглядят точно как нижняя панель навигации.';

  @override
  String get howSupervisorsWork => 'Как работают управляющие';

  @override
  String get iAgree => 'Согласен';

  @override
  String get iconSymbolColour => 'Цвет значков и символов';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Значки, кнопки, ползунки и выделения.';

  @override
  String get idle => 'ПРОСТОЙ';

  @override
  String get imageCredits => 'Авторы изображений';

  @override
  String inH(Object p1) {
    return 'Через $p1 ч';
  }

  @override
  String get inResearch => 'В исследовании';

  @override
  String get inTheAppSSettingsOpen =>
      'В настройках приложения откройте Разрешения, Местоположение, выберите Разрешить только при использовании приложения и включите Точное местоположение.';

  @override
  String get inTraining => 'На обучении';

  @override
  String inTraining2(Object p1) {
    return 'На обучении · $p1';
  }

  @override
  String get interface => 'Интерфейс';

  @override
  String get intlWaters => 'Международные воды';

  @override
  String get isItWorthIt => 'Стоит ли оно того?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item другой компании';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op другой компании';
  }

  @override
  String get keepIt => 'Оставить';

  @override
  String get kwhMakingH => 'кВт⋅ч производится / ч';

  @override
  String get kwhUsingH => 'кВт⋅ч потребляется / ч';

  @override
  String get language => 'Язык';

  @override
  String get languageDevice => 'Язык устройства';

  @override
  String get later => 'Позже';

  @override
  String get laterWithABiggerCampus => 'Позже, с более крупным Кампусом';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Аренда истекает через: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Аренда 90 дней, продлить';

  @override
  String level(Object p1) {
    return 'Уровень $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Уровень $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Ур. $level';
  }

  @override
  String get lighter => 'Светлее';

  @override
  String get linkAppleAccount => 'Привяжите аккаунт Apple на iPhone';

  @override
  String get linkCopied => 'Ссылка скопирована';

  @override
  String get linkGoogleAccount => 'Привяжите аккаунт Google';

  @override
  String get linkedYouCanSignInWith =>
      'Привязано: теперь можно входить через этот аккаунт.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Привязка не удалась. Повторите попытку.';

  @override
  String get location => 'Местоположение';

  @override
  String get logABuyer => 'покупатель';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Куплено $qty $name за $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Куплено $qty $name у $seller за $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Построен гекс $name (качество $quality) за $cost';
  }

  @override
  String get logCampusMove => 'Начато перемещение Кампуса';

  @override
  String get logCampusMoveCancelled => 'Перемещение Кампуса отменено';

  @override
  String get logCampusMoved => 'Кампус перемещён';

  @override
  String get logCampusPlaced => 'Кампус размещён';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Кампус улучшен до уровня $level за $cost';
  }

  @override
  String get logCampusVisit => 'Кампус посещён';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Ежедневная награда, день $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Исследование тёмной материи, уровень $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Супервайзер начал обучение $step ($cost, $books книг)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Освобождён гекс $name (возврат $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Освобождено $n гексов (возврат $refund)';
  }

  @override
  String get logIn => 'Войти';

  @override
  String get logOut => 'Выйти';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Построено $name за $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name улучшено до уровня $level за $cost';
  }

  @override
  String logRename(Object name) {
    return 'Компания переименована в $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Аренда гекса $name продлена за $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Продлено $n договоров аренды за $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Продано $qty$unit $name за $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Продано $qty $name покупателю $buyer за $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Центральный склад улучшен до уровня $level за $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Государственная разведка, $radius m, за $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Гекс переведён на $name (качество $quality) за $cost';
  }

  @override
  String get logToday => 'Сегодня';

  @override
  String get logYesterday => 'Вчера';

  @override
  String get look => 'Внешний вид';

  @override
  String lv(Object p1) {
    return 'Ур. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Произведите товары на предприятиях или купите на Рынке, затем отправьте их с Центрального склада. За доставку платят на 10–50 % больше стоимости товара. На следующий день после выполнения задания появляется новое.';

  @override
  String get makesHour => 'Производство / час';

  @override
  String get mapBehindTheStatusBar => 'Карта под строкой состояния';

  @override
  String get mapPanels => 'Панели карты';

  @override
  String get market => 'Рынок';

  @override
  String get marketAboveAsk => 'Выше цены ASK системы.';

  @override
  String marketAuthorization(Object amount) {
    return 'Авторизация: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Авторизация:';

  @override
  String get marketBackToMarket => 'Вернуться на Рынок';

  @override
  String get marketBelowBid => 'Ниже цены BID системы.';

  @override
  String get marketBuyFromSystem => 'Купить у системы';

  @override
  String get marketBuyOrderPlaced => 'Заявка на покупку создана';

  @override
  String get marketBuyOrderUpdated => 'Заявка на покупку обновлена';

  @override
  String get marketBuyOrders => 'Заявки на покупку';

  @override
  String get marketEditBuyOrder => 'Изменить заявку на покупку';

  @override
  String get marketEscrowNote =>
      'Авторизация резервирует сумму для исполнения рыночной заявки, как залог. Неисполненное количество возвращается при отмене или через 2 дня. Изменение цены ставит заявку после более старых заявок с той же ценой.';

  @override
  String get marketNoBuyOrders => 'Пока нет заявок на покупку от игроков.';

  @override
  String get marketNoneInStorage => 'Нет на складе';

  @override
  String get marketNoneToSell => 'Вам нечего продавать.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Недостаточно кредитов или места на Центральном складе.';

  @override
  String get marketNothingToSell => 'Нечего продавать';

  @override
  String get marketOrderCancelled => 'Заявка отменена, кредиты возвращены';

  @override
  String get marketOrderFailed => 'Заявка не прошла. Повторите попытку.';

  @override
  String get marketPlaceBuyOrder => 'Создать заявку на покупку';

  @override
  String get marketPlayerPays => 'игрок платит';

  @override
  String get marketPricePerUnit => 'Цена за единицу';

  @override
  String marketQuantity(Object qty) {
    return 'Количество: $qty';
  }

  @override
  String get marketSalesTax => 'Налог с продаж';

  @override
  String marketSellUpTo(Object amount) {
    return 'Продать · до $amount';
  }

  @override
  String get marketSellingFills =>
      'Продажи сначала исполняют лучшие заявки, затем продают системе. Налог с продаж платит продавец; покупки не облагаются налогом. При равных ценах более старая заявка имеет приоритет.';

  @override
  String get marketSortAtoZ => 'От А до Я';

  @override
  String get marketSortLowestTax => 'Самый низкий налог';

  @override
  String get marketSortYouOwn => 'У вас есть';

  @override
  String get marketSystemPays => 'система платит';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Продавцы платят налог с продаж от $minPct до $maxPct %, минимальный для товаров, которые производит мало компаний. Покупки не облагаются налогом.';
  }

  @override
  String get marketTaxShort => 'налог';

  @override
  String get marketTheSystem => 'Система';

  @override
  String get marketTutBuyBody =>
      'Система всегда продаёт по этой цене, покупки не облагаются налогом. Нажмите здесь и купите 10 книг, необходимых для первого Курса.';

  @override
  String marketYouHave(Object amount) {
    return 'У вас $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'У вас $owned · место для $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Ваша заявка на покупку: $qty по $price';
  }

  @override
  String get marketYourBuyOrders => 'Ваши заявки на покупку';

  @override
  String get masterOnOffForAllGame =>
      'Главный переключатель всех уведомлений игры';

  @override
  String maximumHelper(Object max) {
    return 'Максимум: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Участник с $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Осталось $p1 мин';
  }

  @override
  String get more => 'Ещё';

  @override
  String get moreOverflow => 'Ещё / переполнение';

  @override
  String moreWaiting(Object p1) {
    return 'Ещё $p1 ожидают';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % больше с $p2';
  }

  @override
  String get mostEverMade => 'Максимальный объём производства за всё время';

  @override
  String get moveHere => 'Переместить сюда';

  @override
  String get moveYourCampus => 'Переместить Кампус';

  @override
  String get moveYourCampusHere => 'Переместить кампус сюда?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Перемещение завершится через $p1. Предприятия пока остановлены.';
  }

  @override
  String get myCountry => 'Моя страна';

  @override
  String get myLocation => 'Моё местоположение';

  @override
  String get nameMustBe20CharactersOr =>
      'Название должно содержать не более 20 символов';

  @override
  String get nameYourCompany => 'Назовите свою компанию';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Нужно $p1 книг, у вас $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Нужно $amount';
  }

  @override
  String get netProfitH => 'Чистая прибыль / ч';

  @override
  String get newCompanyName => 'Новое название компании';

  @override
  String get next => 'Далее';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Следующий бонус в день $p1';
  }

  @override
  String get nextLevel => 'Следующий уровень';

  @override
  String noAtThisSpot(Object p1) {
    return 'В этом месте нет $p1.';
  }

  @override
  String get noCampusYet => 'Кампуса пока нет';

  @override
  String get noFpsLimit => 'Без ограничения FPS';

  @override
  String get noHexesLeftHere => 'Здесь больше нет свободных гексов.';

  @override
  String get noHexesYetSurveyOnThe =>
      'У вас пока нет гексов. Проведите разведку на карте и стройте там, где цвета теплее.';

  @override
  String get noLocationYet => 'Местоположение недоступно';

  @override
  String get noOneHasMadeAnyYet =>
      'Ещё никто не произвёл ни одного. Станьте первым.';

  @override
  String get noPriceData => 'Нет данных о ценах';

  @override
  String get noQuestsRightNow => 'Сейчас нет заданий';

  @override
  String get noSupervisor => 'Нет супервайзера';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Нет закреплённых вкладок: все находятся в разделе «Ещё»';

  @override
  String get notAvailable => 'Н/Д';

  @override
  String get notEnoughCredits => 'Недостаточно кредитов';

  @override
  String get notEnoughCreditsYet => 'Пока недостаточно кредитов';

  @override
  String get notEnoughYet => 'Пока недостаточно';

  @override
  String get notForSaleForDarkMatter =>
      'Не продаётся: для исследования тёмной материи';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get nothingYet => 'Пока ничего';

  @override
  String get notifications => 'Уведомления';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Теперь +$p1 % · у вас $p2 из $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return 'Выполнено $p1 из $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 из $p2 на складе · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 из $p2 звёзд';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 из $p2 единиц ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Раз в месяц, как при размещении гекса: в пределах 100 м от вас. Занимает 24 часа.';

  @override
  String get oneLevel => '1 уровень';

  @override
  String get onePlaceInClass => 'ещё одно место на обучении';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Один руководитель обучается, остальные ждут в очереди; новые места появляются с уровнями кампуса. Перетащите ожидающих, чтобы изменить порядок, и отмените обучение ожидающего, чтобы вернуть все ресурсы. Нажмите здесь, чтобы посмотреть свою очередь.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Один обучается, остальные ждут; с уровнем кампуса мест становится больше. Перетаскивайте для изменения порядка; отмена ожидающего возвращает всё. Начатое обучение отменить нельзя.';

  @override
  String get onlyLettersAllowed =>
      'Разрешены только буквы, цифры, пробелы и . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Непрозрачность';

  @override
  String get opacityPalette => 'Прозрачность · палитра';

  @override
  String get openAppSettings => 'Открыть настройки приложения';

  @override
  String get openLocationSettings => 'Открыть настройки местоположения';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes работает на реальной карте и использует ваше местоположение только при открытом приложении: чтобы показывать карту вокруг вас и проверять расстояния при разведке, строительстве и посещении кампуса.\n\nВаши координаты отправляются игровому серверу только во время этих действий. Они никогда не используются для рекламы и не продаются, а при закрытом приложении не собираются. Другие игроки видят лишь размещённые вами гексы и кампусы, но не ваше местоположение.\n\nПодробнее: Ещё › Политика конфиденциальности.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes работает на реальной карте, поэтому геолокация телефона должна быть включена.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes работает на реальной карте и требует вашего точного положения, пока приложение открыто.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes требует точного местоположения: гексы и разведка зависят от того, где вы на самом деле стоите. Приблизительная геолокация может ошибаться на километры.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Открывается на уровне кампуса $p1';
  }

  @override
  String get openstreetmapContributors => '© участники OpenStreetMap';

  @override
  String get other => 'Другое';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % из +$p2 % эффективности';
  }

  @override
  String get overall => 'Всего';

  @override
  String get password => 'Пароль';

  @override
  String get perDay => 'В день: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 за единицу$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 за единицу с налогом $p2%';
  }

  @override
  String get performance => 'Производительность';

  @override
  String get pinToBar => 'Закрепить на панели';

  @override
  String get pinnedTabsDragToReorder =>
      'Закреплённые вкладки (перетащите для сортировки)';

  @override
  String get placeHere => 'Разместить здесь';

  @override
  String get placeIt => 'Разместить';

  @override
  String get placeOrder => 'Создать заявку';

  @override
  String get placeYourCampus => 'Разместите свой Кампус';

  @override
  String get placeYourCampusHere => 'Разместить кампус здесь?';

  @override
  String get placeYourCampusOnTheMap =>
      'Сначала разместите Кампус на карте: заводы строятся внутри него.';

  @override
  String get plants => 'Предприятия';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Предприятия находятся внутри кампуса и превращают сырьё в более ценные товары, например древесину в пиломатериалы, а затем в мебель. Им нужны материалы и электричество на Складе, поэтому производите энергию на солнечных и ветровых фермах или электростанциях.';

  @override
  String get playGamesFailed =>
      'Не удалось войти через Play Games. Используйте «Войти через Google».';

  @override
  String get player => 'Игрок';

  @override
  String get playersPaidDailyAverageDashed =>
      'Платящие игроки (среднее за день, пунктир)';

  @override
  String get pleaseTryAgain => 'Попробуйте ещё раз.';

  @override
  String get powerSupply => 'Электроснабжение';

  @override
  String get powerSupplyInfo =>
      'Процент показывает, какая часть электроэнергии, нужной вашим работающим заводам, производится сейчас: 0 % нет энергии, 100 % ровно столько, сколько нужно, больше 100 % больше, чем нужно. Красный до 50 %, оранжевый до 75 %, выше зелёный.';

  @override
  String get priceHistory => 'История цен';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get production => 'Производство';

  @override
  String get productionLabel => 'Производство';

  @override
  String get profileSettingsOverflow =>
      'Профиль, настройки и дополнительные функции';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 из $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Купить полную версию';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Вложите Тантал-180m в исследования: каждый уровень навсегда повышает всю продукцию компании на 1 %.';

  @override
  String get quality => 'Качество';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · качество $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Качество низкое. Проверьте разведку: более тёплые цвета лучше.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Качество $quality % · $lease';
  }

  @override
  String get quantity => 'Количество';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Задания дополнительные: каждое оплачивается после завершения, и одно всегда быстрое. Они заканчиваются в полночь (UTC), новые появляются ежедневно. На вашу серию они не влияют.';

  @override
  String get queue => 'Очередь:';

  @override
  String radiusM(Object p1) {
    return 'Радиус: $p1 м';
  }

  @override
  String get rank => 'Ранг';

  @override
  String get rankedByCampusLevel => 'Рейтинг по уровню кампуса.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Достигните уровня кампуса $p1, чтобы увидеть дальнейшие возможности';
  }

  @override
  String get recall => 'Отозвать';

  @override
  String get removeFromBar => 'Убрать с панели';

  @override
  String get removeThisCompanyAndAllIts =>
      'Удалить эту компанию и все её данные';

  @override
  String renew(Object p1) {
    return 'Продлить $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Продлить за ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Продлить: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Продлить все $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Продлить все: аренду можно продлить через день после постройки или последнего продления (следующее через $p1 ч).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Можно продлить через $p1 ч';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Продление возвращает срок аренды к 90 дням. Цена растёт с числом использованных дней и становится полной с дня 30: ближе к концу аренды за ту же цену вы получите больше дней.';

  @override
  String get report => 'Пожаловаться';

  @override
  String get reportThisCompany => 'Пожаловаться на компанию';

  @override
  String get research => 'Исследования';

  @override
  String get resetToDefault => 'Сбросить настройки';

  @override
  String get resetToDefault2 => 'Сбросить настройки';

  @override
  String get resources => 'Ресурсы';

  @override
  String get resourcesLabel => 'Ресурсы';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get retry => 'Повторить';

  @override
  String rewardAmount(Object amount) {
    return 'Награда: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Всего место для $p1 единиц. Электричество учитывается в кВт⋅ч.';
  }

  @override
  String get salesTax => 'налог с продаж';

  @override
  String get save => 'Сохранить';

  @override
  String get score => 'Очки';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Очки: стоимость компании (кредиты, склад и все постройки).';

  @override
  String get seeTheFirstStepsAgain => 'Посмотреть первые шаги снова';

  @override
  String get seeThroughTabBarOnThe => 'Прозрачная панель вкладок на карте';

  @override
  String get sell => 'Продать';

  @override
  String sellItem(Object item) {
    return 'Продать $item';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get ship => 'Отправить';

  @override
  String get showOlder => 'Показать старые';

  @override
  String get signInWithGoogle => 'Войти через Google';

  @override
  String get signInWithPlayGames => 'Войти через Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Войдите через Google, чтобы играть. Впервые здесь? Далее выберите название компании.';

  @override
  String get skipTutorial => 'Пропустить обучение';

  @override
  String get slideToInvest => 'Проведите, чтобы вложить';

  @override
  String get slideToSurveyTheLandAround =>
      'Проведите пальцем, чтобы разведать местность вокруг прицела. Карта заполнится цветами: более тёплые обозначают более качественную сахарную свёклу. Перемещайте карту, чтобы осмотреться.';

  @override
  String get slideToUpgrade => 'Проведите, чтобы улучшить';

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
      'Произошла ошибка. Нажмите, чтобы перезагрузить.';

  @override
  String get sortLease => 'Аренда';

  @override
  String get sortOutput => 'Производство';

  @override
  String get sortQuality => 'Качество';

  @override
  String get staffSupplies => 'Товары для персонала';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Хорошо снабжённые сотрудники увеличивают производство: +$p1 % за каждую удовлетворённую потребность. Полная шкала держится $p2 дней, а весь бонус действует, пока она заполнена хотя бы наполовину. Новые потребности открываются с развитием кампуса.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name на уровне $level';
  }

  @override
  String get standby => 'ОЖИДАНИЕ';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 остаётся на складе';
  }

  @override
  String get storage => 'Склад';

  @override
  String get storageIsFullHexesAndPlants =>
      'Склад заполнен: гексы и предприятия перестают добавлять товары';

  @override
  String get strong => 'Сильный';

  @override
  String get subtle => 'Ненавязчивый';

  @override
  String get sugarBeet => 'Сахарная свёкла';

  @override
  String get supervisor => 'Супервайзер';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Руководитель: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Управляющие';

  @override
  String supervisorsAppointed(Object p1) {
    return 'руководителей / $p1 назначено';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Поставлено: $p1 $p2';
  }

  @override
  String get supplies => 'Запасы';

  @override
  String get supply => 'Снабжение';

  @override
  String supplyQty(Object qty) {
    return 'Снабдить $qty';
  }

  @override
  String get surveyFailed => 'Не удалось провести разведку';

  @override
  String get surveyHeatmap => 'Тепловая карта разведки';

  @override
  String get surveyHere => 'Разведать здесь';

  @override
  String get surveySettings => 'Настройки разведки';

  @override
  String surveyTax(Object p1) {
    return 'Налог на разведку: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Разведку проводит правительство. Оно смотрит на развитие компании и разрешает более масштабные исследования по мере роста; как ни странно, ориентируется на уровень кампуса.';

  @override
  String get switchProduct => 'Сменить продукт';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Сменить продукт (стоит одного продления аренды)';

  @override
  String get switchedOffSwitchItOnTo => 'Выключено. Включите для работы.';

  @override
  String get system => 'Система';

  @override
  String get systemBuysAtBid => 'Система покупает по цене (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Системная цена $p1$p2 (нет более высоких заявок на покупку)';
  }

  @override
  String get systemSellsAtAsk => 'Система продаёт по (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 букв, цифр, пробелов и . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Продолжить';

  @override
  String get tRequired => 'Обязательно';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Кампус';

  @override
  String get tabCompany => 'Компания';

  @override
  String get tabCountries => 'Страны';

  @override
  String get tabHexes => 'Гексы';

  @override
  String get tabLeaderboard => 'Рейтинг';

  @override
  String get tabMap => 'Карта';

  @override
  String get tabMarket => 'Рынок';

  @override
  String get tabProduction => 'Производство';

  @override
  String get tabRewards => 'Награды';

  @override
  String get tabStorage => 'Склад';

  @override
  String get tabTantalum => 'Тантал';

  @override
  String get tantalum => 'Тантал';

  @override
  String get tantalum180m => 'Тантал-180m';

  @override
  String get tantalumRank => 'Рейтинг по танталу';

  @override
  String get tapTheTopBarToOpen =>
      'Нажмите верхнюю панель, чтобы открыть Компанию';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Цвет текста';

  @override
  String get thankYouAModeratorWillLook =>
      'Спасибо. Модератор проверит жалобу.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Изображения кампуса и маленькие значки нарисованы специально для игры. Остальные изображения — фотографии, используемые по указанным ниже лицензиям (обрезаны и масштабированы). Нажмите на фото, чтобы скопировать ссылку на источник.';

  @override
  String get theEducationQueue => 'Очередь на обучение';

  @override
  String get theGesturePillOrTheBack =>
      'Панель жестов или кнопки Назад/Домой. Проведите вверх от нижнего края, чтобы ими воспользоваться.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Гекс удаляется, а место освобождается. Вам возвращается 30 % оставшейся аренды: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Гекс находится в $p1 м: стройте в пределах 100 м.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Гексы освобождаются и там может строить любой игрок. Вам возвращается ꞓ$p1 (30 % оставшейся стоимости аренды).';
  }

  @override
  String get theLast7DaysTapA =>
      'Последние 7 дней. Нажмите на место, чтобы увидеть его на карте.';

  @override
  String get theMapButtons => 'Кнопки карты';

  @override
  String get theMapShowsUnderTheBottom =>
      'Карта отображается под нижними вкладками, другие страницы имеют свой фон';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Во вкладке «Ещё» находятся все остальные страницы и Настройки. В Настройках можно закрепить любимые вкладки внизу. Это руководство можно открыть снова в любое время: Ещё › Настройки › Игра › Обучение.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Компания, которая произвела больше всех. Рейтинг тантала учитывает вклад компаний в исследования.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Сумма общих результатов всех компаний одной страны.';

  @override
  String get theQueueIsFullWaitFor =>
      'Очередь заполнена: дождитесь свободного места';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Самый редкий известный природный изотоп: никто никогда не наблюдал его распад. Изотопная лаборатория производит его из тантала и суперкомпьютеров. Его нельзя продавать: можно лишь производить и вкладывать в исследование тёмной материи в кампусе. Каждый уровень навсегда повышает всё производство на 1 %. Исследование откроется, когда все 500 руководителей получат степень магистра (кампус уровень 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Реальный мир — ваша карта. Вы управляете компанией: ищите хорошую землю, арендуйте гексы и продавайте их продукцию.\n\nЭто руководство всегда можно снова открыть: Ещё › Настройки › Игра › Обучение.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Затем проведите, чтобы построить.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'В этой сборке нет сторонних изображений.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Это изменение стоит ꞓ$p1 (у вас ꞓ$p2). Каждое следующее изменение стоит на ꞓ$p3 больше.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Вот что производят ваши гексы. Сначала это сахарная свёкла: она хорошо растёт почти везде и нужна каждой компании. Позже здесь можно выбрать другие ресурсы и соседние категории.';

  @override
  String get thisNeedsPreciseLocation => 'Требуется точное местоположение';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Для достижения: ꞓ$p1$p2, Центральный склад уровень $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Сегодняшняя награда получена. Приходите завтра.';

  @override
  String get todayYouGet => 'Сегодня вы получите';

  @override
  String get tooFar => 'Слишком далеко';

  @override
  String get topBar => 'Верхняя панель';

  @override
  String topUpdates(Object top) {
    return 'Топ $top · обновление каждые 5 минут';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Топ $p1 · обновление каждые 5 минут';
  }

  @override
  String get train => 'Обучить';

  @override
  String get trainASupervisor => 'Обучить супервайзера';

  @override
  String trainingFor(Object p1) {
    return 'Обучение для $p1';
  }

  @override
  String get trainingSlot => 'Место обучения:';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get turnOnLocation => 'Включить геолокацию';

  @override
  String get turnOnPreciseLocation => 'Включить точное местоположение';

  @override
  String get tutorial => 'Обучение';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Без ограничений';

  @override
  String get unlink => 'Отвязать';

  @override
  String unlink2(Object p1) {
    return 'Отвязать $p1?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 отвязан.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Открыто на уровне кампуса $p1';
  }

  @override
  String get unlockFullGame => 'Открыть полную версию';

  @override
  String get unlocks => 'Открывает';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Открывается при кампусе $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'До +$p1 % при удовлетворении всех потребностей';
  }

  @override
  String get update => 'Обновить';

  @override
  String get updatedTerms => 'Обновлённые условия';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Немедленно обновляет текущую тепловую карту.';

  @override
  String get upgradeFailed => 'Не удалось улучшить';

  @override
  String upgradeToLevel(Object level) {
    return 'Улучшить до уровня $level';
  }

  @override
  String get usePreciseLocation => 'Использовать точное местоположение';

  @override
  String get outputH => 'Производство / h';

  @override
  String get valueH => 'Стоимость / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Стоимость / ч: $value без руководителя';
  }

  @override
  String get view => 'Просмотр';

  @override
  String get visit => 'Посетить';

  @override
  String get visitDone =>
      'Посещение завершено: на этой неделе компания работает на полную мощность';

  @override
  String get visitToGetBackTo100 => 'Посетите, чтобы вернуться к 100 %';

  @override
  String get waiting => 'Ожидание';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Ожидание $p1 на Центральном складе.';
  }

  @override
  String get waitingForLocation => 'Ожидание местоположения…';

  @override
  String waitingReadyIn(Object p1) {
    return 'В очереди · готово через $p1';
  }

  @override
  String get warning => 'ПРЕДУПРЕЖДЕНИЕ';

  @override
  String get weeklyVisit => 'Еженедельное посещение';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'С возвращением! Удаление вашей компании отменено.';

  @override
  String welcomeName(Object name) {
    return 'Добро пожаловать, $name!';
  }

  @override
  String get welcomeToOpenres => 'Добро пожаловать в OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'О чём игра присылает уведомления';

  @override
  String get whenTheStatusBarShowsThe =>
      'Когда строка состояния видна, карта находится за ней, а не под сплошной полосой.';

  @override
  String get whyAreYouReportingItA =>
      'Почему вы жалуетесь на эту компанию? Модератор проверит жалобу, компания не узнает, кто пожаловался.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Работает: берёт материалы с Центрального склада и кладёт туда готовую продукцию.';

  @override
  String worth(Object p1) {
    return 'Стоимость $p1';
  }

  @override
  String get you => 'Вы';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Вы потребляете больше электроэнергии, чем производите';

  @override
  String get youCanLinkItAgainLater =>
      'Вы можете снова привязать её позже. У компании должен остаться другой способ входа.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Снова можно переехать $p1.';
  }

  @override
  String get youGotToday => 'Сегодня получено';

  @override
  String get youHave => 'У вас есть';

  @override
  String youHave2(Object p1, Object p2) {
    return 'У вас есть $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'У вас нет управляющих, подходящих для этого обучения';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Вы пропустили вчерашний день, но серия ещё действует. Заберите награду сегодня, чтобы сохранить её.';

  @override
  String get youWillPay => 'Вы заплатите:';

  @override
  String get youWillReceive => 'Вы получите:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Ваш кампус позволяет до $p1 м: 100 м за каждый уровень кампуса (5 км на уровне 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Ваш кампус имеет 50 уровней. Каждый стоит кредитов и материалов со Склада и открывает новые ресурсы и предприятия. Посещайте его раз в неделю в пределах 200 м: каждая пропущенная неделя снижает производство на 10 %, минимум до 30 %.';

  @override
  String get yourCampusHighest => 'Ваш Кампус достиг максимального уровня';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Ваш кампус — штаб-квартира компании: 7 гексов, которые развиваются от палаточного лагеря до корпоративного комплекса. Откройте карту и разместите его как гекс в пределах 100 м от себя.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Ваш кампус — ваша база на карте. Переместите карту так, чтобы прицел оказался в нужном месте внутри круга вокруг вас, затем проведите здесь, чтобы его разместить.';

  @override
  String get yourCampusMovesToThese72 =>
      'Кампус перемещается на эти 7 гексов. Перенос занимает 24 часа. Предприятия приостанавливаются до окончания, гексы продолжают производить. Вы можете отменить перенос до завершения. Следующий возможен через 30 дней после этого.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Ваш кампус занимает эти 7 гексов. Перемещать его можно раз в месяц.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Ваша компания и все данные (кампус, гексы, предприятия, склад) будут удалены через $p1 дней. Вход в этот период отменяет удаление. Название компании снова станет доступно.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Ваша компания и все данные (кампус, гексы, предприятия, склад) будут удалены сейчас. Отменить это нельзя. Название компании снова станет доступно.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Карточка вашей компании со статистикой';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Удаление вашей компании уже назначено на $p1. Повторный вход отменит его.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Теперь ваша компания называется $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Ваша компания будет удалена $p1. Войдите до этого, чтобы отменить.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Ваши кредиты не показываются на верхней панели или карте';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Ваши гексы круглосуточно заполняют Центральный склад. Нажмите на сахарную свёклу и продайте часть. На складе общая вместимость для всех товаров, а производство останавливается при заполнении, поэтому улучшайте его по мере роста.';

  @override
  String get yourLocation => 'Ваше местоположение';

  @override
  String get yourPassword => 'Ваш пароль';

  @override
  String get yourPlants => 'Ваши заводы';

  @override
  String get yours => 'ваши';

  @override
  String get zoomIn => 'Приблизить';

  @override
  String get zoomOut => 'Уменьшить масштаб';

  @override
  String nextVisitWithin(String duration) {
    return 'Следующее посещение через $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Требуется $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: достижения';
  }

  @override
  String levelsCount(String count) {
    return '$count уровней';
  }

  @override
  String get age => 'Возраст';

  @override
  String daysShort(String n) {
    return '$n дн.';
  }

  @override
  String get overallRank => 'Общий рейтинг';

  @override
  String get hexesRank => 'Рейтинг гексов';

  @override
  String qualityShort(String q) {
    return 'К $q%';
  }

  @override
  String get newUpdateAvailable => 'Доступно обновление';

  @override
  String fastestRefreshRate(String hz) {
    return 'Использовать максимальную частоту обновления экрана$hz. Плавнее, но сильнее расходует заряд.';
  }

  @override
  String newVersionReady(String app) {
    return 'Новая версия $app доступна в Google Play. Обновите игру, чтобы получить последние исправления и функции.';
  }

  @override
  String get best => 'лучший';

  @override
  String get thirtyDayBonus => 'Бонус за 30 дней';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Открывается на уровне кампуса $level';
  }

  @override
  String get sevenDayBonus => 'Бонус за 7 дней';

  @override
  String get notifOrderFilled => 'Заявка на покупку исполнена';

  @override
  String get notifEducationDone => 'Обучение завершено';

  @override
  String get notifLeasesEnding => 'Срок аренды истекает в течение 3 дней';

  @override
  String get notifCampusMoved => 'Кампус перемещён';

  @override
  String get notifStorageFilling => 'Центральный склад заполняется';

  @override
  String get notifStorageFull => 'Центральный склад заполнен';

  @override
  String get bestPriceOnly => 'Только лучшая цена';

  @override
  String upToPercentLess(Object pct) {
    return 'До $pct % меньше';
  }

  @override
  String get googleNotSetUpVersion =>
      'Вход через Google ещё не настроен для этой версии приложения (ошибка 10).';

  @override
  String get noConnectionGoogle =>
      'Нет подключения к Google. Проверьте интернет и попробуйте снова.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Не удалось войти через Google ($code). Попробуйте снова.';
  }

  @override
  String get appleSignInFailed =>
      'Не удалось войти через Apple. Попробуйте снова.';

  @override
  String get signInFailed => 'Не удалось войти';

  @override
  String get couldNotReachServer =>
      'Не удалось связаться с сервером. Проверьте подключение.';

  @override
  String serverError(String code) {
    return 'Ошибка сервера ($code)';
  }

  @override
  String get couldNotDoThat =>
      'Не удалось выполнить действие. Попробуйте снова.';

  @override
  String get downToSystemPrice => 'До системной цены';

  @override
  String get reportReasonInsults =>
      'Оскорбления, разжигание ненависти, ругательства, насмешки, сексуализированные слова или пропаганда';

  @override
  String get gameAlerts => 'Игровые уведомления';

  @override
  String get solarFarm => 'Солнечная электростанция';

  @override
  String get windFarm => 'Ветряная электростанция';

  @override
  String get reasonOffensiveName => 'Оскорбительное название компании';

  @override
  String get reasonCheating => 'Мошенничество';

  @override
  String get reasonCheatingDetail =>
      'Поддельная геолокация, боты или несколько компаний';

  @override
  String get reasonSomethingElse => 'Другое';

  @override
  String get reasonSomethingElseDetail =>
      'Другая проблема, которую должен проверить модератор';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Продлено $countString аренд: по 90 дней',
      one: 'Продлена 1 аренда: по 90 дней',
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
      other: 'Отменить $countString аренд',
      one: 'Отменить 1 аренду',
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
      other: 'Отменено $countString аренд: возвращено $refund',
      one: 'Отменена 1 аренда: возвращено $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Неизвестный автор';

  @override
  String get gpsPrivacyText =>
      'OpenRes работает на реальной карте и использует ваше местоположение только при открытом приложении: чтобы показывать карту вокруг вас и проверять расстояния при разведке, строительстве и посещении кампуса.\n\nВаши координаты отправляются игровому серверу только во время этих действий. Они никогда не используются для рекламы и не продаются, а при закрытом приложении не собираются. Другие игроки видят лишь размещённые вами гексы и кампусы, но не ваше местоположение.\n\nПодробнее: Ещё › Политика конфиденциальности.';

  @override
  String get noSupervisorBase =>
      'Без руководителя: гекс производит базовый объём';

  @override
  String get supervisorAppointed => 'Руководитель назначен';

  @override
  String get supervisorWentBack => 'Руководитель вернулся в кампус';

  @override
  String get startPlaying => 'Начать игру';

  @override
  String get nothingHereYet => 'Здесь пока ничего нет';

  @override
  String get heatmapClassic => 'Классическая';

  @override
  String get heatmapCold => 'Холодная';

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
      'Сложите стоимость строительства и аренды, затем разделите на Стоимость / ч: столько часов нужно для окупаемости. Аренда длится 2160 часов, поэтому стремитесь к меньшему числу, ведь налог с продажи уменьшает доход.';

  @override
  String get catRawOres => 'Сырая руда';

  @override
  String get catForestry => 'Лесное хозяйство';

  @override
  String get catAgriculture => 'Сельское хозяйство';

  @override
  String get catLivestock => 'Животноводство';

  @override
  String get catFish => 'Рыба';

  @override
  String get catPower => 'Энергия';

  @override
  String get groupRawMaterials => 'Сырьё';

  @override
  String get groupProducts => 'Продукция';

  @override
  String get groupSpecial => 'Особые';

  @override
  String get achTitleCampus => 'Кампус';

  @override
  String get achTitleAge => 'Ветеран';

  @override
  String get achTitleBalance => 'Магнат';

  @override
  String get achTitleValue => 'Рекорд';

  @override
  String get achTitleHexes => 'Землевладелец';

  @override
  String get achTitlePlants => 'Промышленник';

  @override
  String get achTitleMasters => 'Академия';

  @override
  String get achTitleTantalum => 'Охотник за изотопами';

  @override
  String get achTitleDarkMatter => 'Тёмная материя';

  @override
  String get achTitleSurveys => 'Геодезист';

  @override
  String get achTitleTrader => 'Торговец';

  @override
  String get achTitleStorage => 'Кладовщик';

  @override
  String get achTitleStreak => 'Верный игрок';

  @override
  String get achDescCampus => 'Достичь уровня кампуса';

  @override
  String get achDescAge => 'Возраст аккаунта';

  @override
  String get achDescBalance => 'Баланс аккаунта';

  @override
  String get achDescValue => 'Стоимость компании';

  @override
  String get achDescHexes => 'Арендованные гексы';

  @override
  String get achDescPlants => 'Суммарные уровни заводов';

  @override
  String get achDescMasters => 'Руководители со степенью магистра';

  @override
  String get achDescTantalum => 'Произведённый тантал-180m';

  @override
  String get achDescDarkMatter => 'Уровень исследования тёмной материи';

  @override
  String get achDescSurveys => 'Государственные исследования';

  @override
  String get achDescTrader => 'Сделки на рынке';

  @override
  String get achDescStorage => 'Уровень Центрального склада';

  @override
  String get achDescStreak => 'Серия ежедневных наград';

  @override
  String get achLabelCampus => 'Уровень кампуса';

  @override
  String get achLabelAge => 'Дни';

  @override
  String get achLabelBalance => 'Кредиты';

  @override
  String get achLabelValue => 'Стоимость';

  @override
  String get achLabelHexes => 'Гексы';

  @override
  String get achLabelPlants => 'Уровни заводов';

  @override
  String get achLabelMasters => 'Степени магистра';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Уровень исследования';

  @override
  String get achLabelSurveys => 'Исследования';

  @override
  String get achLabelTrader => 'Сделки';

  @override
  String get achLabelStorage => 'Уровень склада';

  @override
  String get achLabelStreak => 'Дней подряд';

  @override
  String get achTitleQuests => 'Мастер заданий';

  @override
  String get achDescQuests => 'Выполнено ежедневных заданий';

  @override
  String get achLabelQuests => 'Задания';

  @override
  String get achTitleDeliveries => 'Курьер';

  @override
  String get achDescDeliveries => 'Выполнено доставок';

  @override
  String get achLabelDeliveries => 'Доставки';

  @override
  String get achTitleSupplies => 'Заботливый';

  @override
  String get achDescSupplies => 'Персонал обеспечен, за каждую полную шкалу';

  @override
  String get achLabelSupplies => 'Заполненные шкалы';

  @override
  String get achTitleMoves => 'Кочевник';

  @override
  String get achDescMoves => 'Переезды кампуса';

  @override
  String get achLabelMoves => 'Переезды';

  @override
  String get achTitleBeta => 'Тестер закрытой беты';

  @override
  String get achDescBeta => 'Участие в закрытом тестировании';

  @override
  String get achTitleCredits => 'Титры';

  @override
  String get achDescCredits => 'Просмотрены авторы изображений';

  @override
  String get achTitleLegal => 'Мелкий шрифт';

  @override
  String get achDescLegal =>
      'Прочитаны условия использования и политика конфиденциальности';

  @override
  String get achTitlePolyglot => 'Полиглот';

  @override
  String get achDescPolyglot => 'Игра на каждом языке';

  @override
  String get achHiddenLabel => 'Скрытое достижение';

  @override
  String get achBetaThanks =>
      'Спасибо, что играли в закрытом тесте и помогали создавать OpenRes!';

  @override
  String get highestLevel => ' (максимум)';

  @override
  String get creditGroupFlags => 'Флаги и значки приложения';

  @override
  String get creditGroupMapData => 'Картографические данные';

  @override
  String get publicDomain => 'Общественное достояние';

  @override
  String get durExpired => 'истёк';

  @override
  String durDaysHours(String days, String hours) {
    return '$days дней $hours h';
  }

  @override
  String durDays(String days) {
    return '$days дней';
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
    return '$days дн. $hours ч';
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
  String get leaseRenewed90 => 'Аренда продлена: 90 дней';

  @override
  String buyFromSystemAt(String price) {
    return 'Купить у системы за $price';
  }

  @override
  String get creditGroupItems => 'Предметы';

  @override
  String get creditGroupPlants => 'Заводы';

  @override
  String get creditGroupOperations => 'Предприятия';

  @override
  String get creditGroupLand => 'Земля';

  @override
  String get todaysQuests => 'СЕГОДНЯШНИЕ ЗАДАНИЯ';

  @override
  String deliveredOfCount(String done, String total) {
    return 'Доставлено $done из $total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count руководителей';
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
      other: '$countString мест для обучения',
      one: '1 место для обучения',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Обучить одного для $name';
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
      other: 'Закреплено $countString вкладок',
      one: 'Закреплена 1 вкладка',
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
      other: '$countString секунд',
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
      other: '$countString аренд истекают через $days дней',
      one: '1 аренда истекает через $days дней',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return 'Выбрано: $count';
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
      other: '$countString гексов',
      one: '1 гекс',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount в час';
  }

  @override
  String get iDontAgree => 'Я не согласен';

  @override
  String streakAmount(String amount) {
    return ' · Серия: $amount';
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
      other: 'Арендовать $countString новых гексов',
      one: 'Арендовать 1 новый гекс',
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
      other: 'Провести $countString государственных исследований',
      one: 'Провести 1 государственное исследование',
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
      other: 'Построить или улучшить $countString заводов',
      one: 'Построить или улучшить 1 завод',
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
      other: 'Отправить $countString руководителей на обучение',
      one: 'Отправить 1 руководителя на обучение',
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
      other: 'Совершить $countString сделок на рынке',
      one: 'Совершить 1 сделку на рынке',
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
      other: 'Продлить аренду $countString гексов',
      one: 'Продлить аренду 1 гекса',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Посетить свой Кампус';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Назначить $countString руководителей на гексы',
      one: 'Назначить 1 руководителя на гекс',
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
      other: 'Разместить $countString заявок на покупку на рынке',
      one: 'Разместить заявку на покупку на рынке',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Провести исследование минимум в 1 км от Кампуса';

  @override
  String get questPlaceCampus => 'Разместить свой Кампус';

  @override
  String surveysDist(String dist) {
    return 'Исследования $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Кампус достиг уровня $level!';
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
      other: ' и $countString книг',
      one: ' и 1 книга',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' за $unit';
  }

  @override
  String get restartForLanguage =>
      'Перезапустите приложение, чтобы изменение языка вступило в силу.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
