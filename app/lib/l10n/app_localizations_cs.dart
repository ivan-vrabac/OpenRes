// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Hex, kterému vyprší pronájem, propadne. Obnovení vrátí dobu pronájmu na 90 dní.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Dozor na hexu zvyšuje jeho produkci a vzdělávání ho dále zlepšuje. Každá úroveň Kampusu přidá 10 dalších dozorů. Vzdělávání vyžaduje knihy a kredity a každý stupeň navazuje na předchozí.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Dozor zvyšuje produkci hexu: +25 % i bez vzdělání, až +200 % s magisterským titulem. Klepnutím na Přiřadit automaticky pošlete nejlepšího volného dozora.';

  @override
  String get above => 'Nad: ';

  @override
  String get account => 'Účet';

  @override
  String get achievements => 'Úspěchy';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Úspěchy: $p1 z $p2';
  }

  @override
  String get active => 'AKTIVNÍ';

  @override
  String get activityLog => 'Záznam aktivit';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Přidává hodnotu ꞓ$p1 za hodinu';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Na úrovni 1 přidává hodnotu ꞓ$p1 za hodinu';
  }

  @override
  String get all => 'Vše';

  @override
  String get allLevels => 'Všechny úrovně';

  @override
  String get allowLocation => 'Povolit polohu';

  @override
  String get allowPreciseLocation => 'Povolit přesnou polohu';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Nahoře satelit zobrazuje nebo skrývá barvy průzkumu a šestiúhelník zobrazuje nebo skrývá hexy a Kampusy. Vpravo: návrat k vaší poloze, přiblížení a oddálení. Přibližovat lze i dvěma prsty.';

  @override
  String get alreadyHere => 'Už tady';

  @override
  String get alwaysPresent => 'Vždy viditelné';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 za hodinu';
  }

  @override
  String get anotherCompany => 'jiná společnost';

  @override
  String get appAppearance => 'Vzhled aplikace';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple je propojený na iPhonu. Zde se místo toho přihlaste přes Google.';

  @override
  String get appoint => 'Přiřadit';

  @override
  String get appointed => 'Přiřazen';

  @override
  String get atTheBestPrice => 'Za nejlepší cenu';

  @override
  String get back => 'Zpět';

  @override
  String get backToHexes => 'Zpět na hexy';

  @override
  String get backgroundColour => 'Barva pozadí';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Před stavbou vidíte kvalitu, hodnotu / h, cenu stavby a nájem na 90 dní. $p1';
  }

  @override
  String get beforeYouPlay => 'Než začneš hrát';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Nejlepší cena $p1$p2: $p3 kupuje $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Černá: skutečně černé obrazovky (šetří baterii na OLED displejích).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 knih · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 knih';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 knih · $p3 · +$p4 % na hexu';
  }

  @override
  String get bottomBar => 'Spodní lišta';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Nakoupeno $qty × $name';
  }

  @override
  String get build => 'Postavit';

  @override
  String get buildAPlant => 'Postavit továrnu';

  @override
  String get buildFailed => 'Stavba se nezdařila';

  @override
  String get buildHere => 'Postavit zde';

  @override
  String get buildYourFirstHex => 'Postav svůj první hex';

  @override
  String get buildingFailedTheHexIsOut => 'Stavba selhala: hex je mimo dosah.';

  @override
  String built(Object p1) {
    return 'Postaveno: $p1!';
  }

  @override
  String get buyOrder => 'Nákupní příkaz';

  @override
  String get byTappingIAgreeYouAccept =>
      'Klepnutím na „Souhlasím“ přijímáte Podmínky používání a Zásady ochrany soukromí.';

  @override
  String get campus => 'Kampus';

  @override
  String campus2(Object p1) {
    return 'Kampus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · úroveň Kampusu $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Kampus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Úroveň $lv';
  }

  @override
  String get campusLevels => 'Úrovně Kampusu';

  @override
  String get campusMoveStarted24Hours => 'Stěhování Kampusu zahájeno: 24 hodin';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Kampus se stěhuje sem';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Kampus umístěn. Vítejte v OpenRes!';

  @override
  String get cancel => 'Zrušit';

  @override
  String get cancelFullRefund => 'Zrušit, plná náhrada';

  @override
  String get cancelLease => 'Zrušit pronájem?';

  @override
  String get cancelLease2 => 'Zrušit pronájem';

  @override
  String get cancelMove => 'Zrušit přesun';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Zrušeno: vráceno $p1 knih a $p2';
  }

  @override
  String get centralStorage => 'Centrální sklad';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Centrální sklad je prázdný.\nPostavte hexy na mapě a začněte vyrábět suroviny.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Úroveň Centrálního skladu $p1';
  }

  @override
  String get changeCompanyName => 'Změnit název společnosti';

  @override
  String get changeName => 'Změnit název';

  @override
  String get cheatingNotAllowed => 'Podvádění zakázáno';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Zkontrolujte internetové připojení a zkuste to znovu.';

  @override
  String get choosePlace => 'Vybrat místo';

  @override
  String get claim => 'Vyzvednout';

  @override
  String get claimOnceADayTheReward2 =>
      'Vyzvedněte si odměnu jednou denně. Roste 7., 14. a 30. den, s bonusem každý 7. a 30. den. Jeden vynechaný den se odpouští, dva po sobě vracejí sérii na den 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Vyzvedávejte denní odměnu a udržujte sérii: roste a každý 7. a 30. den dostanete bonus. Jeden vynechaný den se odpouští, dva sérii vynulují. Níže jsou 3 úkoly denně, každý s odměnou po splnění; jeden je vždy rychlý.';

  @override
  String get claimTodaySReward => 'Vyzvednout dnešní odměnu';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Ikony hodin, baterie a oznámení. Přejeďte dolů od horního okraje, abyste je viděli.';

  @override
  String get close => 'Zavřít';

  @override
  String get colorPalette => 'Paleta barev';

  @override
  String get colorsMapPanelsFullScreen =>
      'Barvy · panely mapy · celá obrazovka';

  @override
  String get comeWithin200MOnceA2 =>
      'Jednou týdně se přibližte ke Kampusu na 200 m. Každý vynechaný týden sníží produkci společnosti o 10 % (nikdy pod 30 %).';

  @override
  String get comingSoon => 'Již brzy!';

  @override
  String get companies => 'Společnosti';

  @override
  String get companiesThatBuildWithin30S =>
      'Společnosti, které staví během 30 s od sebe, sdílejí jeden hex.';

  @override
  String get company => 'Společnost';

  @override
  String get companyName => 'Název společnosti';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Název společnosti, úroveň Kampusu a kredity';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Název společnosti · propojené účty · smazání';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get connected => 'Připojeno';

  @override
  String get connectedAccounts => 'Propojené účty';

  @override
  String get connectedTapToUnlink => 'Připojeno. Klepnutím odpojíte.';

  @override
  String get copied => 'Zkopírováno';

  @override
  String get couldNotCancel => 'Zrušení se nezdařilo. Zkuste to znovu.';

  @override
  String get couldNotClaim => 'Nepodařilo se vyzvednout';

  @override
  String get couldNotClaimTheRewardTry =>
      'Odměnu se nepodařilo vyzvednout. Zkuste to znovu.';

  @override
  String get couldNotDoThatCheckYour =>
      'Akce se nezdařila. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get couldNotGetYourLocation => 'Nepodařilo se zjistit vaši polohu';

  @override
  String get couldNotLoad => 'Nelze načíst';

  @override
  String get couldNotLoadThePrices => 'Ceny se nepodařilo načíst';

  @override
  String get couldNotLoadYourPlants => 'Nepodařilo se načíst vaše továrny.';

  @override
  String get couldNotMoveItTryAgain => 'Přesun selhal. Zkuste to znovu.';

  @override
  String get couldNotPlaceIt => 'Umístění se nezdařilo';

  @override
  String get couldNotReachTheServer => 'Nelze se připojit k serveru.';

  @override
  String get couldNotRenew => 'Obnovení se nezdařilo';

  @override
  String get couldNotSell => 'Prodej se nezdařil';

  @override
  String get couldNotSendTheReport => 'Hlášení se nepodařilo odeslat';

  @override
  String get couldNotShipTheGoodsTry =>
      'Zboží se nepodařilo odeslat. Zkuste to znovu.';

  @override
  String get couldNotSupplyThatTryAgain => 'Dodání selhalo. Zkuste to znovu.';

  @override
  String get country => 'Země';

  @override
  String get create => 'Vytvořit';

  @override
  String get credits => 'Kredity';

  @override
  String get currentPassword => 'Současné heslo';

  @override
  String dLeft(Object p1) {
    return 'Zbývá $p1 d';
  }

  @override
  String get dailyReward => 'Denní odměna';

  @override
  String get darkMatter => 'Temná hmota';

  @override
  String get darker => 'Tmavší';

  @override
  String day(Object p1) {
    return 'Den $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Den $p1: přidáno ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Smazat účet';

  @override
  String deliver(Object p1, Object p2) {
    return 'Doručit $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Doručeno: $amount';
  }

  @override
  String get deliveryQuests => 'DORUČOVACÍ ÚKOLY';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Dodávkové úkoly se odemknou na úrovni Kampusu $p1';
  }

  @override
  String get display => 'Zobrazení';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Posuňte mapu tak, aby zaměřovač ležel nad dobrým nalezištěm uvnitř kruhu kolem vás. Tlačítko se rozsvítí, když je hex v dosahu: klepněte na něj.';

  @override
  String get dueNow => 'Termín právě nastal';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Každý druh lze vypnout a denně omezit (nebo nastavit Neomezeně).';

  @override
  String get editMyOrder => 'Upravit můj příkaz';

  @override
  String get educationLabel => 'Vzdělávání';

  @override
  String get educationQueue => 'Fronta vzdělávání';

  @override
  String get efficiency => 'Efektivita';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % efektivity';
  }

  @override
  String get empty => 'Prázdné';

  @override
  String get enableNotifications => 'Povolit oznámení';

  @override
  String get enterCompanyName => 'Zadejte název společnosti';

  @override
  String get enterPassword => 'Zadejte heslo';

  @override
  String errorWith(Object error) {
    return 'Chyba: $error';
  }

  @override
  String get eventTypes => 'Typy událostí';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Každá úroveň Kampusu dává 10 dozorů. Pošlete jednoho na kurz s knihami: klepněte na Vzdělávat. Vyšší stupně dávají větší bonus. Dozor ve výcviku stále pracuje na svém hexu se starým stupněm a nový bonus získá po dokončení. Přiřadit vždy posílá nejlepšího volného dozora, proto nově vzdělaného nejdříve stáhněte a pak znovu přiřaďte.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Všichni dosáhli nejvyššího vzdělání.';

  @override
  String get everyoneQueued =>
      'Všichni dozorci, kteří se mohou vzdělávat, už čekají ve frontě';

  @override
  String get everythingACompanyMakesInAn =>
      'Všechno, co společnost vyrobí za hodinu (hexy a závody), oceněné tržními cenami.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Zde je vše, co máte pronajaté. Nájem trvá 90 dní: obnovte ho včas, jinak hex ztratíte. Nové hexy jsou zpočátku levné a plné ceny dosáhnou na úrovni Kampusu 10, proto stavte brzy.\n\nDozor zvyšuje výrobu hexu o +25 % bez vzdělání až +200 % s magisterským titulem. Klepnutím na cukrovou řepu ho přiřadíte.';

  @override
  String get findAPictureOrAuthor => 'Najít obrázek nebo autora';

  @override
  String get findAnItem => 'Najít položku';

  @override
  String get findTheBestSpot => 'Najdi nejlepší místo';

  @override
  String get findingYou => 'Hledání vaší polohy';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Hotovo. Nový úkol přijde zítra.';

  @override
  String get firstChangeFreeThenCredits =>
      'První změna zdarma, další za kredity';

  @override
  String get firstNameChangeFree => 'První změna názvu je zdarma.';

  @override
  String get frameRateGps => 'Snímková frekvence · GPS';

  @override
  String get freePlace => 'Volné místo';

  @override
  String get freeStartATrainingOnThe =>
      'Volno: začněte vzdělávání na stránce Kampusu';

  @override
  String get full => 'Plné';

  @override
  String get fullGame => 'Plná hra';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Držte až $full hexů místo $free a rozvíjejte kampus za úroveň 5 až na úroveň 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Odemknout za $price';
  }

  @override
  String get fullGameFreeCode =>
      'Nemůžete teď platit? Napište nám na support@vrabac.eu a pošleme vám kód do obchodu zdarma.';

  @override
  String get fullGamePending =>
      'Platba ještě není dokončena. Hra se odemkne, jakmile bude.';

  @override
  String get fullGameRestore => 'Obnovit nákup';

  @override
  String get fullGameSupport =>
      'Vývoj a provoz hry stojí peníze. Podpořte hru a odemkněte plnou hru: tento jediný nákup nás drží v chodu. Děkujeme!';

  @override
  String get fullGameThanks => 'Máte plnou hru. Děkujeme za podporu OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Obchod teď není dostupný. Zkuste to později.';

  @override
  String get fullScreen => 'Celá obrazovka';

  @override
  String get game => 'Hra';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Zboží pochází z Centrálního skladu. Každý vhodný výrobek plní ukazatel potřeby podle své hodnoty; přebytek zůstává ve skladu.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Byl zjištěn emulátor GPS nebo falšování polohy.\n\nVypněte ho, abyste mohli hru znovu otevřít.';

  @override
  String get gpsRefreshInterval => 'Interval aktualizace GPS';

  @override
  String get grossProfitH => 'Hrubý zisk / h';

  @override
  String get hexesLeased => 'Pronajaté hexy';

  @override
  String hLeft(Object p1) {
    return 'Zbývá $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Tepelná mapa';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Zde kupujete, co potřebujete, a prodáváte, co vyrábíte. Nákupy jsou bez daně; prodejci platí daň z prodeje od 5 do 25 %, nejnižší u zboží vyráběného jen několika společnostmi. Můžete také zadat nákupní objednávky a nechat ostatní společnosti prodávat vám.\n\nDozorci se učí z knih. Klepnutím na Knihy si nějaké kupte.';

  @override
  String get hexNotFound => 'Hex nebyl nalezen';

  @override
  String get hexes => 'Hexy';

  @override
  String get hexesAndCampuses => 'Hexy a kampusy';

  @override
  String get hexesOnThisSpot => 'Hexy na tomto místě';

  @override
  String get hidden => 'Skryté';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Skryté: vaše kredity se zobrazují uprostřed tlačítek mapy';

  @override
  String get hideBalance => 'Skrýt zůstatek';

  @override
  String get hideNavigationBar => 'Skrýt navigační lištu';

  @override
  String get hideStatusBar => 'Skrýt stavový řádek';

  @override
  String get hold5SToDelete => 'Podržet 5 s pro smazání';

  @override
  String get holdToSelect => 'Podržet pro výběr';

  @override
  String get howOftenThePhoneReadsYour =>
      'Jak často telefon zjišťuje vaši polohu (GPS, Wi-Fi, mobilní vysílače a pohybová čidla dohromady jako Mapy Google). 1 s je nejpřesnější, ale spotřebuje nejvíce baterie; delší interval šetří energii a tečka se mezi měřeními stále plynule pohybuje. GPS se na pozadí nepoužívá. Pro nejlepší přesnost zapněte přesnost polohy Google a vyhledávání Wi-Fi.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Průhlednost panelů nad mapou (tlačítka průzkumu, výběr surovin, horní lišta). Při 100 % vypadají panely přesně jako dolní navigační lišta.';

  @override
  String get howSupervisorsWork => 'Jak fungují dozorci';

  @override
  String get iAgree => 'Souhlasím';

  @override
  String get iconSymbolColour => 'Barva ikon a symbolů';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Ikony, tlačítka, posuvníky a zvýraznění.';

  @override
  String get idle => 'NEČINNÉ';

  @override
  String get imageCredits => 'Autoři obrázků';

  @override
  String inH(Object p1) {
    return 'Za $p1 h';
  }

  @override
  String get inResearch => 'Ve výzkumu';

  @override
  String get inTheAppSSettingsOpen =>
      'V nastavení aplikace otevřete Oprávnění, Poloha, zvolte Povolit pouze při používání aplikace a zapněte Přesnou polohu.';

  @override
  String get inTraining => 'Ve výcviku';

  @override
  String inTraining2(Object p1) {
    return 'Ve vzdělávání · $p1';
  }

  @override
  String get interface => 'Rozhraní';

  @override
  String get intlWaters => 'Mezinárodní vody';

  @override
  String get isItWorthIt => 'Vyplatí se to?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item jiné společnosti';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op jiné společnosti';
  }

  @override
  String get keepIt => 'Ponechat';

  @override
  String get kwhMakingH => 'Vyrobené kWh / h';

  @override
  String get kwhUsingH => 'Spotřebované kWh / h';

  @override
  String get language => 'Jazyk';

  @override
  String get languageDevice => 'Jazyk zařízení';

  @override
  String get later => 'Později';

  @override
  String get laterWithABiggerCampus => 'Později, s větším Kampusem';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Nájem končí za: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Nájem 90 dní, obnovit';

  @override
  String level(Object p1) {
    return 'Úroveň $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Úroveň $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Úr. $level';
  }

  @override
  String get lighter => 'Světlejší';

  @override
  String get linkAppleAccount => 'Propojte účet Apple na iPhonu';

  @override
  String get linkCopied => 'Odkaz zkopírován';

  @override
  String get linkGoogleAccount => 'Propojte účet Google';

  @override
  String get linkedYouCanSignInWith =>
      'Propojeno: nyní se tímto účtem můžete přihlašovat.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Propojení selhalo. Zkuste to znovu.';

  @override
  String get location => 'Poloha';

  @override
  String get logABuyer => 'kupující';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Zakoupeno $qty $name za $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Zakoupeno $qty $name od $seller za $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Postaven hex $name (kvalita $quality) za $cost';
  }

  @override
  String get logCampusMove => 'Přesun Kampusu zahájen';

  @override
  String get logCampusMoveCancelled => 'Přesun Kampusu zrušen';

  @override
  String get logCampusMoved => 'Kampus přesunut';

  @override
  String get logCampusPlaced => 'Kampus umístěn';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Kampus vylepšen na úroveň $level za $cost';
  }

  @override
  String get logCampusVisit => 'Kampus navštíven';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Denní odměna, den $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Výzkum temné hmoty na úrovni $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Vedoucí zahájil školení $step ($cost, $books knih)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Opuštěn hex $name (vráceno $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Opuštěno $n hexů (vráceno $refund)';
  }

  @override
  String get logIn => 'Přihlásit se';

  @override
  String get logOut => 'Odhlásit se';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Postaveno $name za $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name vylepšeno na úroveň $level za $cost';
  }

  @override
  String logRename(Object name) {
    return 'Společnost přejmenována na $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Obnoven pronájem hexu $name za $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Obnoveno $n pronájmů za $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Prodáno $qty$unit $name za $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Prodáno $qty $name kupujícímu $buyer za $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Centrální sklad vylepšen na úroveň $level za $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Vládní průzkum, $radius m, za $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Hex změněn na $name (kvalita $quality) za $cost';
  }

  @override
  String get logToday => 'Dnes';

  @override
  String get logYesterday => 'Včera';

  @override
  String get look => 'Vzhled';

  @override
  String lv(Object p1) {
    return 'Úr. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Vyrobte zboží ve svých závodech nebo ho kupte na Trhu, pak je odešlete z Centrálního skladu. Dodávka vynáší o 10 až 50 % více než hodnota zboží. Po dokončeném úkolu přijde další den nový.';

  @override
  String get makesHour => 'Produkce / hodinu';

  @override
  String get mapBehindTheStatusBar => 'Mapa za stavovým řádkem';

  @override
  String get mapPanels => 'Panely mapy';

  @override
  String get market => 'Trh';

  @override
  String get marketAboveAsk => 'Nad systémovou cenou ASK.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorizace: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorizace:';

  @override
  String get marketBackToMarket => 'Zpět na Trh';

  @override
  String get marketBelowBid => 'Pod systémovou cenou BID.';

  @override
  String get marketBuyFromSystem => 'Koupit od systému';

  @override
  String get marketBuyOrderPlaced => 'Nákupní příkaz zadán';

  @override
  String get marketBuyOrderUpdated => 'Nákupní příkaz aktualizován';

  @override
  String get marketBuyOrders => 'Nákupní příkazy';

  @override
  String get marketEditBuyOrder => 'Upravit nákupní příkaz';

  @override
  String get marketEscrowNote =>
      'Autorizace rezervuje tuto částku pro splnění tržního příkazu jako úschova. Nevyplněné množství se vrátí při zrušení nebo po 2 dnech. Změna ceny posune příkaz za starší příkazy se stejnou cenou.';

  @override
  String get marketNoBuyOrders => 'Zatím žádné nákupní příkazy od hráčů.';

  @override
  String get marketNoneInStorage => 'Nic na skladě';

  @override
  String get marketNoneToSell => 'Nemáte nic k prodeji.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Nedostatek kreditů nebo místa v Centrálním skladu.';

  @override
  String get marketNothingToSell => 'Nic k prodeji';

  @override
  String get marketOrderCancelled => 'Příkaz zrušen, kredity vráceny';

  @override
  String get marketOrderFailed => 'Příkaz neproběhl. Zkuste to znovu.';

  @override
  String get marketPlaceBuyOrder => 'Zadat nákupní příkaz';

  @override
  String get marketPlayerPays => 'hráč platí';

  @override
  String get marketPricePerUnit => 'Cena za jednotku';

  @override
  String marketQuantity(Object qty) {
    return 'Množství: $qty';
  }

  @override
  String get marketSalesTax => 'Daň z prodeje';

  @override
  String marketSellUpTo(Object amount) {
    return 'Prodat · až $amount';
  }

  @override
  String get marketSellingFills =>
      'Prodej nejprve vyřídí nejlepší příkazy a poté systém. Daň z prodeje platí prodávající; nákupy jsou bez daně. Při stejné ceně má přednost starší příkaz.';

  @override
  String get marketSortAtoZ => 'Od A do Z';

  @override
  String get marketSortLowestTax => 'Nejnižší daň';

  @override
  String get marketSortYouOwn => 'Vlastníte';

  @override
  String get marketSystemPays => 'systém platí';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Prodávající platí daň z prodeje od $minPct do $maxPct %, nejméně za zboží, které vyrábí málo společností. Nákupy jsou bez daně.';
  }

  @override
  String get marketTaxShort => 'daň';

  @override
  String get marketTheSystem => 'Systém';

  @override
  String get marketTutBuyBody =>
      'Systém vždy prodává za tuto cenu a nákupy jsou bez daně. Klepněte sem a kupte 10 knih potřebných pro svůj první Kurz.';

  @override
  String marketYouHave(Object amount) {
    return 'Máte $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Máte $owned · místo pro $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Váš nákupní příkaz: $qty za $price';
  }

  @override
  String get marketYourBuyOrders => 'Vaše nákupní příkazy';

  @override
  String get masterOnOffForAllGame =>
      'Hlavní přepínač všech herních upozornění';

  @override
  String maximumHelper(Object max) {
    return 'Maximum: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Členem od $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Zbývá $p1 min';
  }

  @override
  String get more => 'Více';

  @override
  String get moreOverflow => 'Více / přetečení';

  @override
  String moreWaiting(Object p1) {
    return 'Dalších $p1 čeká';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % více s $p2';
  }

  @override
  String get mostEverMade => 'Nejvyšší dosavadní produkce';

  @override
  String get moveHere => 'Přesunout sem';

  @override
  String get moveYourCampus => 'Přesunout Kampus';

  @override
  String get moveYourCampusHere => 'Přesunout Kampus sem?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Přesun za $p1. Vaše závody do té doby stojí.';
  }

  @override
  String get myCountry => 'Moje země';

  @override
  String get myLocation => 'Moje poloha';

  @override
  String get nameMustBe20CharactersOr => 'Název smí mít nejvýše 20 znaků';

  @override
  String get nameYourCompany => 'Pojmenujte svou společnost';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Potřebujete $p1 knih, máte $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Potřebujete $amount';
  }

  @override
  String get netProfitH => 'Čistý zisk / h';

  @override
  String get newCompanyName => 'Nový název společnosti';

  @override
  String get next => 'Další';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Další bonus v den $p1';
  }

  @override
  String get nextLevel => 'Další úroveň';

  @override
  String noAtThisSpot(Object p1) {
    return 'Na tomto místě není $p1.';
  }

  @override
  String get noCampusYet => 'Zatím žádný Kampus';

  @override
  String get noFpsLimit => 'Bez omezení FPS';

  @override
  String get noHexesLeftHere => 'Zde už nejsou volné hexy.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Zatím nemáte žádné hexy. Proveďte průzkum na mapě a stavte tam, kde jsou barvy teplejší.';

  @override
  String get noLocationYet => 'Poloha zatím není k dispozici';

  @override
  String get noOneHasMadeAnyYet => 'Nikdo ještě žádné nevyrobil. Buďte první.';

  @override
  String get noPriceData => 'Žádné údaje o cenách';

  @override
  String get noQuestsRightNow => 'Momentálně žádné úkoly';

  @override
  String get noSupervisor => 'Bez supervizora';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Žádné připnuté karty: všechny jsou ve Více';

  @override
  String get notAvailable => 'Není k dispozici';

  @override
  String get notEnoughCredits => 'Nedostatek kreditů';

  @override
  String get notEnoughCreditsYet => 'Zatím málo kreditů';

  @override
  String get notEnoughYet => 'Zatím nedostatek';

  @override
  String get notForSaleForDarkMatter =>
      'Není na prodej: pro výzkum temné hmoty';

  @override
  String get notNow => 'Teď ne';

  @override
  String get nothingFound => 'Nic nenalezeno';

  @override
  String get nothingYet => 'Zatím nic';

  @override
  String get notifications => 'Oznámení';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Nyní +$p1 % · máte $p2 z $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return 'Dokončeno $p1 z $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 z $p2 ve skladu · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 z $p2 hvězd';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 z $p2 jednotek ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Jednou měsíčně, stejně jako při stavbě hexu: do 100 m od vás. Trvá 24 hodin.';

  @override
  String get oneLevel => '1 úroveň';

  @override
  String get onePlaceInClass => 'jedno další místo ve třídě';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Jeden dozor se vzdělává, ostatní čekají ve frontě; další místa přibývají s úrovněmi Kampusu. Přetažením změníte pořadí čekajících a zrušením jednoho získáte vše zpět. Klepněte sem pro zobrazení fronty.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Jeden se vzdělává, ostatní čekají; s úrovní Kampusu přibývá míst ve frontě. Přetažením změňte pořadí; zrušení čekajícího vrátí vše. Probíhající vzdělávání nelze zrušit.';

  @override
  String get onlyLettersAllowed =>
      'Povolena jsou jen písmena, číslice, mezery a . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Neprůhlednost';

  @override
  String get opacityPalette => 'Průhlednost · paleta';

  @override
  String get openAppSettings => 'Otevřít nastavení aplikace';

  @override
  String get openLocationSettings => 'Otevřít nastavení polohy';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes se hraje na skutečné mapě, proto používá vaši polohu pouze při otevřené aplikaci: k zobrazení okolí a ověření vzdálenosti při průzkumu, stavbě nebo návštěvě Kampusu.\n\nVaše poloha se odesílá na herní server jen při těchto akcích. Nikdy se nepoužívá k reklamě ani neprodává a při zavřené aplikaci se neshromažďuje. Ostatní hráči vidí jen hexy a Kampusy, které umístíte, ne vaši polohu.\n\nVíce v Další › Zásady ochrany soukromí.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes se hraje na skutečné mapě, proto musí být poloha telefonu zapnutá.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes se hraje na skutečné mapě a při otevřené aplikaci potřebuje vaši přesnou polohu.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes potřebuje vaši přesnou polohu: hexy a průzkumy závisí na místě, kde opravdu stojíte. Přibližná poloha se může lišit o kilometry.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Odemkne se na úrovni Kampusu $p1';
  }

  @override
  String get openstreetmapContributors => '© přispěvatelé OpenStreetMap';

  @override
  String get other => 'Jiné';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % z +$p2 % efektivity';
  }

  @override
  String get overall => 'Celkem';

  @override
  String get password => 'Heslo';

  @override
  String get perDay => 'Za den: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 za jednotku$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 za jednotku včetně $p2% daně';
  }

  @override
  String get performance => 'Výkon';

  @override
  String get pinToBar => 'Připnout na lištu';

  @override
  String get pinnedTabsDragToReorder =>
      'Připnuté záložky (přetažením seřadíte)';

  @override
  String get placeHere => 'Umístit sem';

  @override
  String get placeIt => 'Umístit';

  @override
  String get placeOrder => 'Zadat příkaz';

  @override
  String get placeYourCampus => 'Umísti svůj Kampus';

  @override
  String get placeYourCampusHere => 'Umístit Kampus sem?';

  @override
  String get placeYourCampusOnTheMap =>
      'Nejprve umístěte Kampus na mapu: továrny se staví uvnitř něj.';

  @override
  String get plants => 'Závody';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Závody se staví uvnitř Kampusu a zpracovávají suroviny na hodnotnější zboží, například dřevo na řezivo a nábytek. Potřebují vstupní suroviny a elektřinu ve Skladu, proto vyrábějte proud pomocí solárních a větrných farem nebo elektráren.';

  @override
  String get playGamesFailed =>
      'Přihlášení přes Play Games se nezdařilo. Použijte Přihlásit se přes Google.';

  @override
  String get player => 'Hráč';

  @override
  String get playersPaidDailyAverageDashed =>
      'Platící hráči (denní průměr, přerušovaně)';

  @override
  String get pleaseTryAgain => 'Zkus to znovu.';

  @override
  String get powerSupply => 'Dodávka elektřiny';

  @override
  String get powerSupplyInfo =>
      'Procento ukazuje, kolik elektřiny potřebné pro vaše běžící továrny se právě vyrábí: 0 % žádná elektřina, 100 % přesně dost, přes 100 % víc, než je potřeba. Červená do 50 %, oranžová do 75 %, zelená nad.';

  @override
  String get priceHistory => 'Historie cen';

  @override
  String get privacyPolicy => 'Zásady ochrany soukromí';

  @override
  String get production => 'Výroba';

  @override
  String get productionLabel => 'Výroba';

  @override
  String get profileSettingsOverflow => 'Profil, nastavení a další možnosti';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 z $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Koupit plnou hru';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Vložte Tantal-180m do výzkumu: každá úroveň trvale zvýší veškerou produkci společnosti o 1 %.';

  @override
  String get quality => 'Kvalita';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · kvalita $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Kvalita je nízká. Zkontrolujte průzkum: teplejší barvy jsou lepší.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Kvalita $quality % · $lease';
  }

  @override
  String get quantity => 'Množství';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Úkoly jsou navíc: každý po dokončení vyplácí odměnu a jeden je vždy rychlý. Končí o půlnoci (UTC), každý den přibývají nové. Na vaši sérii nemají vliv.';

  @override
  String get queue => 'Fronta:';

  @override
  String radiusM(Object p1) {
    return 'Poloměr: $p1 m';
  }

  @override
  String get rank => 'Pořadí';

  @override
  String get rankedByCampusLevel => 'Seřazeno podle úrovně Kampusu.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Dosáhněte úrovně Kampusu $p1 a uvidíte, co následuje';
  }

  @override
  String get recall => 'Odvolat';

  @override
  String get removeFromBar => 'Odebrat z lišty';

  @override
  String get removeThisCompanyAndAllIts =>
      'Odstranit tuto společnost a všechna její data';

  @override
  String renew(Object p1) {
    return 'Obnovit $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Obnovit za ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Obnovit: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Obnovit vše $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Obnovit vše: nájem lze obnovit den po stavbě nebo poslední obnově (znovu za $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Lze obnovit za $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Obnova nastaví nájem znovu na 90 dní. Cena roste s využitými dny a od 30. dne je plná: obnova blízko konce poskytne více dní za stejnou cenu.';

  @override
  String get report => 'Nahlásit';

  @override
  String get reportThisCompany => 'Nahlásit tuto společnost';

  @override
  String get research => 'Výzkum';

  @override
  String get resetToDefault => 'Obnovit výchozí';

  @override
  String get resetToDefault2 => 'Obnovit výchozí';

  @override
  String get resources => 'Suroviny';

  @override
  String get resourcesLabel => 'Suroviny';

  @override
  String get restorePurchases => 'Obnovit nákupy';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String rewardAmount(Object amount) {
    return 'Odměna: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Celkem místo na $p1 jednotek. Elektřina se počítá po kWh.';
  }

  @override
  String get salesTax => 'daň z prodeje';

  @override
  String get save => 'Uložit';

  @override
  String get score => 'Skóre';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Skóre: hodnota společnosti (kredity, sklad a vše postavené).';

  @override
  String get seeTheFirstStepsAgain => 'Zobrazit první kroky znovu';

  @override
  String get seeThroughTabBarOnThe => 'Průhledná lišta záložek na mapě';

  @override
  String get sell => 'Prodat';

  @override
  String sellItem(Object item) {
    return 'Prodat $item';
  }

  @override
  String get settings => 'Nastavení';

  @override
  String get ship => 'Odeslat';

  @override
  String get showOlder => 'Zobrazit starší';

  @override
  String get signInWithGoogle => 'Přihlásit se přes Google';

  @override
  String get signInWithPlayGames => 'Přihlásit se přes Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Přihlaste se účtem Google a hrajte. Jste tu noví? Dále si zvolíte název společnosti.';

  @override
  String get skipTutorial => 'Přeskočit návod';

  @override
  String get slideToInvest => 'Přejetím investovat';

  @override
  String get slideToSurveyTheLandAround =>
      'Přesuňte posuvník pro průzkum terénu kolem zaměřovače. Mapa se zbarví: teplejší barvy znamenají kvalitnější cukrovou řepu. Posouvejte mapu a prohlížejte okolí.';

  @override
  String get slideToUpgrade => 'Přejetím vylepšit';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Prodáno za ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Prodáno $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Něco se pokazilo. Klepnutím znovu načtete.';

  @override
  String get sortLease => 'Nájem';

  @override
  String get sortOutput => 'Produkce';

  @override
  String get sortQuality => 'Kvalita';

  @override
  String get staffSupplies => 'Zásoby pro personál';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Dobře zásobovaní zaměstnanci zvyšují celou výrobu: +$p1 % za každou pokrytou potřebu. Plný ukazatel vydrží $p2 dní a celý bonus platí, dokud je alespoň z poloviny plný. Další potřeby se otevírají s růstem Kampusu.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name na úrovni $level';
  }

  @override
  String get standby => 'PŘIPRAVENO';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 zůstává ve skladu';
  }

  @override
  String get storage => 'Sklad';

  @override
  String get storageIsFullHexesAndPlants =>
      'Sklad je plný: hexy a závody přestávají ukládat výrobu';

  @override
  String get strong => 'Silný';

  @override
  String get subtle => 'Jemné';

  @override
  String get sugarBeet => 'Cukrová řepa';

  @override
  String get supervisor => 'Supervizor';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Dozor: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Dozorci';

  @override
  String supervisorsAppointed(Object p1) {
    return 'dozorů / $p1 přiřazeno';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Dodáno: $p1 $p2';
  }

  @override
  String get supplies => 'Zásoby';

  @override
  String get supply => 'Zásobování';

  @override
  String supplyQty(Object qty) {
    return 'Zásobovat $qty';
  }

  @override
  String get surveyFailed => 'Průzkum se nezdařil';

  @override
  String get surveyHeatmap => 'Teplotní mapa průzkumu';

  @override
  String get surveyHere => 'Provést průzkum zde';

  @override
  String get surveySettings => 'Nastavení průzkumu';

  @override
  String surveyTax(Object p1) {
    return 'Průzkumná daň: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Průzkumy provádí vláda. Sleduje rozvoj společnosti a postupně povoluje větší průzkumy; kupodivu se řídí právě vaším Kampusem.';

  @override
  String get switchProduct => 'Změnit produkt';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Změnit produkt (stojí jedno obnovení pronájmu)';

  @override
  String get switchedOffSwitchItOnTo => 'Vypnuto. Zapněte pro provoz.';

  @override
  String get system => 'Systém';

  @override
  String get systemBuysAtBid => 'Systém nakupuje za (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Systémová cena $p1$p2 (žádné vyšší nákupní objednávky)';
  }

  @override
  String get systemSellsAtAsk => 'Systém prodává za (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 písmen, číslic, mezer a . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Pokračovat';

  @override
  String get tRequired => 'Povinné';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Kampus';

  @override
  String get tabCompany => 'Společnost';

  @override
  String get tabCountries => 'Země';

  @override
  String get tabHexes => 'Hexy';

  @override
  String get tabLeaderboard => 'Žebříček';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabMarket => 'Trh';

  @override
  String get tabProduction => 'Produkce';

  @override
  String get tabRewards => 'Odměny';

  @override
  String get tabStorage => 'Sklad';

  @override
  String get tabTantalum => 'Tantal';

  @override
  String get tantalum => 'Tantal';

  @override
  String get tantalum180m => 'Tantal-180m';

  @override
  String get tantalumRank => 'Pořadí tantalu';

  @override
  String get tapTheTopBarToOpen =>
      'Klepněte na horní lištu a otevřete Společnost';

  @override
  String get termsOfUse => 'Podmínky používání';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Barva textu';

  @override
  String get thankYouAModeratorWillLook => 'Děkujeme. Moderátor to prověří.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Obrázky Kampusu a malé ikony byly vytvořeny pro tuto hru. Ostatní obrázky jsou fotografie použité podle níže uvedených licencí (oříznuté a změněné velikosti). Klepnutím na obrázek zkopírujete odkaz na zdroj.';

  @override
  String get theEducationQueue => 'Fronta vzdělávání';

  @override
  String get theGesturePillOrTheBack =>
      'Pruh gest nebo tlačítka Zpět/Domů. Přejetím nahoru od spodního okraje je použijete.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Hex se odstraní a místo se uvolní. Dostanete zpět 30 % zbývajícího nájmu: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Hex je vzdálený $p1 m: stavte do 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Hexy se uvolní a může tam stavět kdokoli. Vrátí se vám ꞓ$p1 (30 % zbývající hodnoty nájmů).';
  }

  @override
  String get theLast7DaysTapA =>
      'Posledních 7 dní. Klepněte na místo a zobrazte ho na mapě.';

  @override
  String get theMapButtons => 'Tlačítka mapy';

  @override
  String get theMapShowsUnderTheBottom =>
      'Mapa se zobrazuje pod spodními kartami; ostatní stránky mají vlastní pozadí';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Záložka Další obsahuje ostatní stránky a Nastavení. V Nastavení si můžete připnout oblíbené záložky na dolní lištu. Tento návod lze kdykoli otevřít znovu: Další › Nastavení › Hra › Návod.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Společnost, která vyrobila nejvíce. Žebříček tantalu hodnotí, kolik společnosti vložily do výzkumu.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Součet celkových skóre všech společností z dané země.';

  @override
  String get theQueueIsFullWaitFor => 'Fronta je plná: počkej na volné místo';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Nejvzácnější známý přírodní izotop: nikdo nikdy nepozoroval jeho rozpad. Izotopová laboratoř ho vyrábí z tantalu a superpočítačů. Nelze ho prodat, jen vyrobit a investovat do výzkumu temné hmoty v Kampusu: každá úroveň trvale zvyšuje celou produkci o 1 %. Výzkum se odemkne, až všech 500 dozorů dosáhne magisterského vzdělání (Kampus úroveň 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Skutečný svět je vaše mapa. Vedete společnost: najděte dobré pozemky, pronajměte si hexy a prodávejte jejich výrobky.\n\nNávod si můžete kdykoli znovu zobrazit v Další › Nastavení › Hra › Návod.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Potom přejeďte pro stavbu.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Tato verze neobsahuje žádné obrázky třetích stran.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Tato změna stojí ꞓ$p1 (máte ꞓ$p2). Každá další změna stojí o ꞓ$p3 více.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Toto vaše hexy produkují. Zpočátku jde o cukrovou řepu: dobře roste téměř všude a každá společnost ji využije. Později zde vyberete další suroviny a vedle další kategorie.';

  @override
  String get thisNeedsPreciseLocation => 'Vyžaduje přesnou polohu';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'K dosažení je třeba: ꞓ$p1$p2, Centrální sklad úroveň $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Dnešní odměna je vaše. Vraťte se zítra.';

  @override
  String get todayYouGet => 'Dnes získáš';

  @override
  String get tooFar => 'Příliš daleko';

  @override
  String get topBar => 'Horní lišta';

  @override
  String topUpdates(Object top) {
    return 'Top $top · aktualizace každých 5 minut';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · aktualizace každých 5 minut';
  }

  @override
  String get train => 'Vzdělávat';

  @override
  String get trainASupervisor => 'Vyškol supervizora';

  @override
  String trainingFor(Object p1) {
    return 'Vzdělávání pro $p1';
  }

  @override
  String get trainingSlot => 'Místo pro výcvik:';

  @override
  String get tryAgain => 'Zkusit znovu';

  @override
  String get turnOnLocation => 'Zapnout polohu';

  @override
  String get turnOnPreciseLocation => 'Zapnout přesnou polohu';

  @override
  String get tutorial => 'Návod';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Neomezeně';

  @override
  String get unlink => 'Odpojit';

  @override
  String unlink2(Object p1) {
    return 'Odpojit $p1?';
  }

  @override
  String unlinked(Object p1) {
    return 'Odpojeno $p1.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Odemkne se na úrovni Kampusu $p1';
  }

  @override
  String get unlockFullGame => 'Odemknout plnou hru';

  @override
  String get unlocks => 'Odemkne';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Odemkne se při Kampusu $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Až +$p1 % při pokrytí všech potřeb';
  }

  @override
  String get update => 'Aktualizovat';

  @override
  String get updatedTerms => 'Aktualizované podmínky';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Okamžitě aktualizuje aktuální teplotní mapu.';

  @override
  String get upgradeFailed => 'Vylepšení se nezdařilo';

  @override
  String upgradeToLevel(Object level) {
    return 'Vylepšit na úroveň $level';
  }

  @override
  String get usePreciseLocation => 'Použít přesnou polohu';

  @override
  String get outputH => 'Produkce / h';

  @override
  String get valueH => 'Hodnota / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Hodnota / h: $value bez dozora';
  }

  @override
  String get view => 'Zobrazit';

  @override
  String get visit => 'Navštívit';

  @override
  String get visitDone =>
      'Návštěva hotova: společnost tento týden pracuje naplno';

  @override
  String get visitToGetBackTo100 => 'Navštiv pro návrat na 100 %';

  @override
  String get waiting => 'Čekání';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Čeká na $p1 v Centrálním skladu.';
  }

  @override
  String get waitingForLocation => 'Čekání na vaši polohu…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Čeká · připraveno za $p1';
  }

  @override
  String get warning => 'VAROVÁNÍ';

  @override
  String get weeklyVisit => 'Týdenní návštěva';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Vítejte zpět! Smazání vaší společnosti bylo zrušeno.';

  @override
  String welcomeName(Object name) {
    return 'Vítejte, $name!';
  }

  @override
  String get welcomeToOpenres => 'Vítej v OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'O čem vás hra informuje';

  @override
  String get whenTheStatusBarShowsThe =>
      'Když je zobrazen stavový řádek, mapa běží za ním místo pod jednobarevným pruhem.';

  @override
  String get whyAreYouReportingItA =>
      'Proč tuto společnost nahlašujete? Moderátor hlášení prověří a společnost se nedozví, kdo ji nahlásil.';

  @override
  String get workingItTakesItsInputsFrom =>
      'V provozu: bere suroviny z Centrálního skladu a ukládá tam výrobky.';

  @override
  String worth(Object p1) {
    return 'Hodnota $p1';
  }

  @override
  String get you => 'Vy';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Spotřebováváte více elektřiny, než vyrábíte';

  @override
  String get youCanLinkItAgainLater =>
      'Můžete ji propojit později. Společnost musí mít další způsob přihlášení.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Znovu můžete stěhovat dne $p1.';
  }

  @override
  String get youGotToday => 'Dnes získáno';

  @override
  String get youHave => 'Máš';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Máte $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Nemáte žádné dozorce vhodné pro tento výcvik';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Včera jste vynechali den, ale vaše série pokračuje. Vyzvedněte dnes odměnu a udržte ji.';

  @override
  String get youWillPay => 'Zaplatíš:';

  @override
  String get youWillReceive => 'Získáš:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Váš Kampus umožňuje až $p1 m: 100 m na každou úroveň Kampusu (5 km na úrovni 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Váš Kampus má 50 úrovní. Každá stojí kredity a materiály ze Skladu a odemyká nové suroviny a závody. Jednou týdně ho navštivte do vzdálenosti 200 m: každý vynechaný týden sníží produkci o 10 %, minimálně na 30 %.';

  @override
  String get yourCampusHighest => 'Váš Kampus dosáhl nejvyšší úrovně';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Váš Kampus je sídlem společnosti: 7 hexů, které rostou od stanového tábora až po firemní areál. Otevřete mapu a umístěte ho stejně jako hex do 100 m od vás.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Váš Kampus je domovem vaší společnosti na mapě. Posuňte mapu tak, aby zaměřovač byl na zvoleném místě uvnitř kruhu kolem vás, a pak přejetím zde Kampus postavte.';

  @override
  String get yourCampusMovesToThese72 =>
      'Kampus se stěhuje na těchto 7 hexů. Přesun trvá 24 hodin. Závody do té doby stojí, hexy produkují dál a před dokončením můžete přesun kdykoli zrušit. Další stěhování je možné 30 dní po skončení tohoto.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Váš Kampus zabírá těchto 7 hexů. Přemístit ho můžete jednou měsíčně.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Vaše společnost a všechna data (Kampus, hexy, závody, sklad) budou za $p1 dní smazána. Přihlášení během této lhůty smazání zruší. Název společnosti se znovu uvolní.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Vaše společnost a všechna data (Kampus, hexy, závody, sklad) budou nyní smazána. Tuto akci nelze vrátit zpět. Název společnosti se znovu uvolní.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Karta vaší společnosti se statistikami';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Smazání vaší společnosti je již naplánováno na $p1. Opětovné přihlášení ho zruší.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Vaše společnost se nyní jmenuje $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Vaše společnost bude smazána dne $p1. Přihlaste se předtím, chcete-li to zrušit.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Vaše kredity se nezobrazují na horní liště ani na mapě';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Vaše hexy nepřetržitě plní Centrální sklad. Klepněte na cukrovou řepu a něco prodejte. Sklad má jednu společnou kapacitu pro veškeré zboží a produkce se při zaplnění zastaví, proto ho postupně vylepšujte.';

  @override
  String get yourLocation => 'Vaše poloha';

  @override
  String get yourPassword => 'Vaše heslo';

  @override
  String get yourPlants => 'Tvoje továrny';

  @override
  String get yours => 'tvoje';

  @override
  String get zoomIn => 'Přiblížit';

  @override
  String get zoomOut => 'Oddálit';

  @override
  String nextVisitWithin(String duration) {
    return 'Další návštěva za $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Vyžadováno: $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: úspěchy';
  }

  @override
  String levelsCount(String count) {
    return '$count úrovní';
  }

  @override
  String get age => 'Věk';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Celkové pořadí';

  @override
  String get hexesRank => 'Pořadí podle hexů';

  @override
  String qualityShort(String q) {
    return 'K $q%';
  }

  @override
  String get newUpdateAvailable => 'K dispozici je nová aktualizace';

  @override
  String fastestRefreshRate(String hz) {
    return 'Použít nejvyšší obnovovací frekvenci obrazovky$hz. Plynulejší, ale více vybíjí baterii.';
  }

  @override
  String newVersionReady(String app) {
    return 'Na Google Play je dostupná nová verze $app. Aktualizujte pro nejnovější opravy a funkce.';
  }

  @override
  String get best => 'nejlepší';

  @override
  String get thirtyDayBonus => 'Bonus za 30 dní';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Odemkne se na úrovni Kampusu $level';
  }

  @override
  String get sevenDayBonus => 'Bonus za 7 dní';

  @override
  String get notifOrderFilled => 'Nákupní objednávka vyřízena';

  @override
  String get notifEducationDone => 'Vzdělávání dokončeno';

  @override
  String get notifLeasesEnding => 'Pronájmy končí do 3 dnů';

  @override
  String get notifCampusMoved => 'Kampus přesunut';

  @override
  String get notifStorageFilling => 'Centrální sklad se zaplňuje';

  @override
  String get notifStorageFull => 'Centrální sklad je plný';

  @override
  String get bestPriceOnly => 'Pouze nejlepší cena';

  @override
  String upToPercentLess(Object pct) {
    return 'Až o $pct % méně';
  }

  @override
  String get googleNotSetUpVersion =>
      'Přihlášení Google pro tuto verzi aplikace ještě není nastaveno (chyba 10).';

  @override
  String get noConnectionGoogle =>
      'Není spojení s Googlem. Zkontrolujte internet a zkuste to znovu.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Přihlášení Google se nezdařilo ($code). Zkuste to znovu.';
  }

  @override
  String get appleSignInFailed =>
      'Přihlášení přes Apple se nezdařilo. Zkuste to znovu.';

  @override
  String get signInFailed => 'Přihlášení se nezdařilo';

  @override
  String get couldNotReachServer =>
      'Server není dostupný. Zkontrolujte připojení.';

  @override
  String serverError(String code) {
    return 'Chyba serveru ($code)';
  }

  @override
  String get couldNotDoThat => 'Akce se nezdařila. Zkuste to znovu.';

  @override
  String get downToSystemPrice => 'Až k systémové ceně';

  @override
  String get reportReasonInsults =>
      'Urážky, nenávistné projevy, nadávky, zesměšňování, sexualizovaná slova nebo propaganda';

  @override
  String get gameAlerts => 'Herní upozornění';

  @override
  String get solarFarm => 'Solární farma';

  @override
  String get windFarm => 'Větrná farma';

  @override
  String get reasonOffensiveName => 'Urážlivý název společnosti';

  @override
  String get reasonCheating => 'Podvádění';

  @override
  String get reasonCheatingDetail =>
      'Falšovaná poloha, boti nebo více společností';

  @override
  String get reasonSomethingElse => 'Něco jiného';

  @override
  String get reasonSomethingElseDetail =>
      'Cokoli dalšího, co by měl moderátor prověřit';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obnoveno $countString nájmů: každý na 90 dní',
      one: 'Obnoven 1 nájem: každý na 90 dní',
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
      other: 'Zrušit $countString nájmů',
      one: 'Zrušit 1 nájem',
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
      other: 'Zrušeno $countString nájmů: vráceno $refund',
      one: 'Zrušen 1 nájem: vráceno $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Neznámý autor';

  @override
  String get gpsPrivacyText =>
      'OpenRes se hraje na skutečné mapě, proto používá vaši polohu pouze při otevřené aplikaci: k zobrazení okolí a ověření vzdálenosti při průzkumu, stavbě nebo návštěvě Kampusu.\n\nVaše poloha se odesílá na herní server jen při těchto akcích. Nikdy se nepoužívá k reklamě ani neprodává a při zavřené aplikaci se neshromažďuje. Ostatní hráči vidí jen hexy a Kampusy, které umístíte, ne vaši polohu.\n\nVíce v Další › Zásady ochrany soukromí.';

  @override
  String get noSupervisorBase =>
      'Bez supervizora: tento hex produkuje základní množství';

  @override
  String get supervisorAppointed => 'Supervisor přiřazen';

  @override
  String get supervisorWentBack => 'Supervisor se vrátil do kampusu';

  @override
  String get startPlaying => 'Začít hrát';

  @override
  String get nothingHereYet => 'Zatím tu nic není';

  @override
  String get heatmapClassic => 'Klasické';

  @override
  String get heatmapCold => 'Studené';

  @override
  String get heatmapContrast => 'Kontrastní';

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
      'Sečtěte cenu stavby a nájmu a vydělte hodnotou / h: tolik hodin trvá návratnost. Nájem trvá 2 160 hodin, takže miřte výrazně níže, protože daň z prodeje část výdělku ubere.';

  @override
  String get catRawOres => 'Surové rudy';

  @override
  String get catForestry => 'Lesnictví';

  @override
  String get catAgriculture => 'Zemědělství';

  @override
  String get catLivestock => 'Chov zvířat';

  @override
  String get catFish => 'Ryby';

  @override
  String get catPower => 'Energie';

  @override
  String get groupRawMaterials => 'Suroviny';

  @override
  String get groupProducts => 'Výrobky';

  @override
  String get groupSpecial => 'Speciální';

  @override
  String get achTitleCampus => 'Kampus';

  @override
  String get achTitleAge => 'Veterán';

  @override
  String get achTitleBalance => 'Magnát';

  @override
  String get achTitleValue => 'Rekordní skóre';

  @override
  String get achTitleHexes => 'Vlastník pozemků';

  @override
  String get achTitlePlants => 'Průmyslník';

  @override
  String get achTitleMasters => 'Akademie';

  @override
  String get achTitleTantalum => 'Lovec izotopů';

  @override
  String get achTitleDarkMatter => 'Temná hmota';

  @override
  String get achTitleSurveys => 'Průzkumník';

  @override
  String get achTitleTrader => 'Obchodník';

  @override
  String get achTitleStorage => 'Skladník';

  @override
  String get achTitleStreak => 'Věrný hráč';

  @override
  String get achDescCampus => 'Dosáhnout úrovně kampusu';

  @override
  String get achDescAge => 'Stáří účtu';

  @override
  String get achDescBalance => 'Zůstatek účtu';

  @override
  String get achDescValue => 'Hodnota společnosti';

  @override
  String get achDescHexes => 'Pronajaté hexy';

  @override
  String get achDescPlants => 'Celkový počet úrovní továren';

  @override
  String get achDescMasters => 'Vedoucí s magisterským vzděláním';

  @override
  String get achDescTantalum => 'Vyrobené tantalum-180m';

  @override
  String get achDescDarkMatter => 'Úroveň výzkumu temné hmoty';

  @override
  String get achDescSurveys => 'Vládní průzkumy';

  @override
  String get achDescTrader => 'Obchody na trhu';

  @override
  String get achDescStorage => 'Úroveň centrálního skladu';

  @override
  String get achDescStreak => 'Série denních odměn';

  @override
  String get achLabelCampus => 'Úroveň kampusu';

  @override
  String get achLabelAge => 'Dny';

  @override
  String get achLabelBalance => 'Kredity';

  @override
  String get achLabelValue => 'Hodnota';

  @override
  String get achLabelHexes => 'Hexy';

  @override
  String get achLabelPlants => 'Úrovně továren';

  @override
  String get achLabelMasters => 'Magisterské vzdělání';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Úroveň výzkumu';

  @override
  String get achLabelSurveys => 'Průzkumy';

  @override
  String get achLabelTrader => 'Obchody';

  @override
  String get achLabelStorage => 'Úroveň skladu';

  @override
  String get achLabelStreak => 'Dny série';

  @override
  String get achTitleQuests => 'Plnitel úkolů';

  @override
  String get achDescQuests => 'Splněné denní úkoly';

  @override
  String get achLabelQuests => 'Úkoly';

  @override
  String get achTitleDeliveries => 'Kurýr';

  @override
  String get achDescDeliveries => 'Provedené dodávky';

  @override
  String get achLabelDeliveries => 'Dodávky';

  @override
  String get achTitleSupplies => 'Pečovatel';

  @override
  String get achDescSupplies => 'Zásobování personálu, každý plný ukazatel';

  @override
  String get achLabelSupplies => 'Naplněné ukazatele';

  @override
  String get achTitleMoves => 'Nomád';

  @override
  String get achDescMoves => 'Přesuny kampusu';

  @override
  String get achLabelMoves => 'Přesuny';

  @override
  String get achTitleBeta => 'Tester uzavřené bety';

  @override
  String get achDescBeta => 'Účast v uzavřeném testování';

  @override
  String get achTitleCredits => 'Závěrečné titulky';

  @override
  String get achDescCredits => 'Prohlédnutí autorů obrázků';

  @override
  String get achTitleLegal => 'Drobný tisk';

  @override
  String get achDescLegal =>
      'Přečtení podmínek použití a zásad ochrany soukromí';

  @override
  String get achTitlePolyglot => 'Polyglot';

  @override
  String get achDescPolyglot => 'Hra vyzkoušena v každém jazyce';

  @override
  String get achHiddenLabel => 'Skrytý úspěch';

  @override
  String get achBetaThanks =>
      'Děkujeme, že jsi hrál v uzavřeném testování a pomáhal budovat OpenRes!';

  @override
  String get highestLevel => ' (nejvyšší)';

  @override
  String get creditGroupFlags => 'Vlajky a ikony aplikace';

  @override
  String get creditGroupMapData => 'Mapová data';

  @override
  String get publicDomain => 'Volné dílo';

  @override
  String get durExpired => 'vypršelo';

  @override
  String durDaysHours(String days, String hours) {
    return '$days dní $hours h';
  }

  @override
  String durDays(String days) {
    return '$days dní';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min min $sec s';
  }

  @override
  String durSec(String sec) {
    return '$sec s';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days d $hours h';
  }

  @override
  String leaseH(String hours) {
    return '$hours h';
  }

  @override
  String durMin(String min) {
    return '$min min';
  }

  @override
  String durHours(String hours) {
    return '$hours h';
  }

  @override
  String get leaseRenewed90 => 'Pronájem obnoven: 90 dní';

  @override
  String buyFromSystemAt(String price) {
    return 'Koupit od systému za $price';
  }

  @override
  String get creditGroupItems => 'Položky';

  @override
  String get creditGroupPlants => 'Závody';

  @override
  String get creditGroupOperations => 'Provozy';

  @override
  String get creditGroupLand => 'Pozemky';

  @override
  String get todaysQuests => 'DNEŠNÍ ÚKOLY';

  @override
  String deliveredOfCount(String done, String total) {
    return 'Doručeno $done z $total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count vedoucích';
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
      other: '$countString míst ve výcviku',
      one: '1 místo ve výcviku',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Vyškolit jednoho pro $name';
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
      other: 'Připnuto $countString karet',
      one: 'Připnuta 1 karta',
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
      other: '$countString sekund',
      one: '$countString sekunda',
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
      other: '$countString pronájmů skončí za $days dní',
      one: '1 pronájem skončí za $days dní',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return 'Vybráno $count';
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
      other: '$countString hexů',
      one: '1 hex',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount za hodinu';
  }

  @override
  String get iDontAgree => 'Nesouhlasím';

  @override
  String streakAmount(String amount) {
    return ' · Série: $amount';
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
      other: 'Pronajmi si $countString nových hexů',
      one: 'Pronajmi si 1 nový hex',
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
      other: 'Proveď $countString vládních průzkumů',
      one: 'Proveď 1 vládní průzkum',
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
      other: 'Postav nebo vylepši $countString závodů',
      one: 'Postav nebo vylepši 1 závod',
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
      other: 'Pošli $countString vedoucích na školení',
      one: 'Pošli 1 vedoucího na školení',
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
      other: 'Proveď $countString obchodů na trhu',
      one: 'Proveď 1 obchod na trhu',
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
      other: 'Obnov pronájem $countString hexů',
      one: 'Obnov pronájem 1 hexu',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Navštiv svůj Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přiřaď $countString vedoucích k hexům',
      one: 'Přiřaď 1 vedoucího k hexu',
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
      other: 'Zadej $countString nákupních objednávek na trhu',
      one: 'Zadej nákupní objednávku na trhu',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Proveď průzkum alespoň 1 km od svého Campusu';

  @override
  String get questPlaceCampus => 'Umísti svůj Campus';

  @override
  String surveysDist(String dist) {
    return 'Průzkumy $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus dosáhl úrovně $level!';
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
      other: ' a $countString knih',
      one: ' a 1 kniha',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' za $unit';
  }

  @override
  String get restartForLanguage =>
      'Aby se změna jazyka projevila, restartujte aplikaci.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
