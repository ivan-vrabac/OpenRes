// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Heks kojem istekne zakup gubi se. Obnova vraća trajanje zakupa na 90 dana.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Nadzornik na heksu povećava njegovu proizvodnju, a obrazovanjem postaje učinkovitiji. Svaka razina Kampusa donosi još 10 nadzornika. Za obrazovanje su potrebne knjige i krediti, a svaki korak zahtijeva prethodni.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Nadzornik poboljšava proizvodnju heksa: +25 % čak i bez obrazovanja, do +200 % s magisterijem. Dodirnite Dodijeli kako biste automatski poslali najboljeg slobodnog nadzornika.';

  @override
  String get above => 'Iznad: ';

  @override
  String get account => 'Račun';

  @override
  String get achievements => 'Postignuća';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Postignuća: $p1 od $p2';
  }

  @override
  String get active => 'AKTIVNO';

  @override
  String get activityLog => 'Dnevnik aktivnosti';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Dodaje vrijednost od ꞓ$p1 na sat';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Dodaje vrijednost od ꞓ$p1 na sat na razini 1';
  }

  @override
  String get all => 'Sve';

  @override
  String get allLevels => 'Sve razine';

  @override
  String get allowLocation => 'Dopusti lokaciju';

  @override
  String get allowPreciseLocation => 'Dopusti preciznu lokaciju';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Na vrhu: ikona satelita prikazuje ili skriva boje istraživanja, a šesterokut prikazuje ili skriva heksove i Kampuse. Desno: povratak na vašu lokaciju te povećavanje i smanjivanje prikaza. Zumirati možete i dvama prstima.';

  @override
  String get alreadyHere => 'Već ovdje';

  @override
  String get alwaysPresent => 'Uvijek prisutno';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 na sat';
  }

  @override
  String get anotherCompany => 'druga tvrtka';

  @override
  String get appAppearance => 'Izgled aplikacije';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple je povezan na iPhoneu. Ovdje se umjesto toga prijavi Googleom.';

  @override
  String get appoint => 'Dodijeli';

  @override
  String get appointed => 'Dodijeljen';

  @override
  String get atTheBestPrice => 'Po najboljoj cijeni';

  @override
  String get back => 'Natrag';

  @override
  String get backToHexes => 'Natrag na heksagone';

  @override
  String get backgroundColour => 'Boja pozadine';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Prije gradnje vidite kvalitetu, vrijednost po satu, cijenu gradnje i zakup od 90 dana. $p1';
  }

  @override
  String get beforeYouPlay => 'Prije igranja';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Najbolja cijena $p1$p2: $p3 kupuje $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Crna: potpuno crni zasloni (štedi bateriju na OLED zaslonima).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 knjiga · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 knjiga';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 knjiga · $p3 · +$p4 % na heksu';
  }

  @override
  String get bottomBar => 'Donja traka';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Kupljeno $qty × $name';
  }

  @override
  String get build => 'Izgradi';

  @override
  String get buildAPlant => 'Izgradi tvornicu';

  @override
  String get buildFailed => 'Gradnja nije uspjela';

  @override
  String get buildHere => 'Izgradi ovdje';

  @override
  String get buildYourFirstHex => 'Izgradi svoj prvi heksagon';

  @override
  String get buildingFailedTheHexIsOut =>
      'Gradnja nije uspjela: heks je izvan dometa.';

  @override
  String built(Object p1) {
    return 'Izgrađeno: $p1!';
  }

  @override
  String get buyOrder => 'Nalog za kupnju';

  @override
  String get byTappingIAgreeYouAccept =>
      'Dodirom na „Slažem se” prihvaćaš Uvjete korištenja i Pravila privatnosti.';

  @override
  String get campus => 'Kampus';

  @override
  String campus2(Object p1) {
    return 'Kampus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · razina Kampusa $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Kampus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Razina $lv';
  }

  @override
  String get campusLevels => 'Razine Kampusa';

  @override
  String get campusMoveStarted24Hours =>
      'Premještanje Kampusa započelo je: 24 sata';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Kampus se premješta ovamo';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Kampus je postavljen. Dobro došli u OpenRes!';

  @override
  String get cancel => 'Odustani';

  @override
  String get cancelFullRefund => 'Odustani, puni povrat';

  @override
  String get cancelLease => 'Otkazati zakup?';

  @override
  String get cancelLease2 => 'Otkaži zakup';

  @override
  String get cancelMove => 'Otkaži premještanje';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Otkazano: vraćeno $p1 knjiga i $p2';
  }

  @override
  String get centralStorage => 'Središnje skladište';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Središnje skladište je prazno.\nIzgradite heksove na karti kako biste proizvodili sirovine.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Razina Središnjeg skladišta $p1';
  }

  @override
  String get changeCompanyName => 'Promijeni naziv tvrtke';

  @override
  String get changeName => 'Promijeni naziv';

  @override
  String get cheatingNotAllowed => 'Varanje je zabranjeno';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Provjeri internetsku vezu i pokušaj ponovno.';

  @override
  String get choosePlace => 'Odaberi mjesto';

  @override
  String get claim => 'Preuzmi';

  @override
  String get claimOnceADayTheReward2 =>
      'Preuzmite nagradu jednom dnevno. Nagrada raste 7., 14. i 30. dana, uz bonus svakog 7. i 30. dana. Jedan propušteni dan se oprašta, a dva uzastopna vraćaju niz na 1. dan.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Preuzimajte dnevnu nagradu za niz: ona raste, uz bonus svakog 7. i 30. dana. Jedan propušteni dan se oprašta, a dva prekidaju niz. Ispod su 3 dnevna zadatka, svaki s nagradom po završetku; jedan je uvijek brz.';

  @override
  String get claimTodaySReward => 'Preuzmi današnju nagradu';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Ikone sata, baterije i obavijesti. Povuci prema dolje od gornjeg ruba da ih vidiš.';

  @override
  String get close => 'Zatvori';

  @override
  String get colorPalette => 'Paleta boja';

  @override
  String get colorsMapPanelsFullScreen => 'Boje · ploče karte · cijeli zaslon';

  @override
  String get comeWithin200MOnceA2 =>
      'Jednom tjedno približite se Kampusu na 200 m. Svaki propušteni tjedan smanjuje proizvodnju tvrtke za 10 % (nikada ispod 30 %).';

  @override
  String get comingSoon => 'Uskoro!';

  @override
  String get companies => 'Tvrtke';

  @override
  String get companiesThatBuildWithin30S =>
      'Tvrtke koje grade unutar 30 s jedna od druge dijele heks.';

  @override
  String get company => 'Tvrtka';

  @override
  String get companyName => 'Naziv tvrtke';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Naziv tvrtke, razina Kampusa i krediti';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Naziv tvrtke · povezani računi · brisanje';

  @override
  String get confirm => 'Potvrdi';

  @override
  String get connected => 'Povezano';

  @override
  String get connectedAccounts => 'Povezani računi';

  @override
  String get connectedTapToUnlink => 'Povezano. Dodirnite za prekid veze.';

  @override
  String get copied => 'Kopirano';

  @override
  String get couldNotCancel => 'Otkazivanje nije uspjelo. Pokušajte ponovno.';

  @override
  String get couldNotClaim => 'Nije moguće preuzeti';

  @override
  String get couldNotClaimTheRewardTry =>
      'Nije moguće preuzeti nagradu. Pokušajte ponovno.';

  @override
  String get couldNotDoThatCheckYour =>
      'Radnja nije uspjela. Provjerite vezu i pokušajte ponovno.';

  @override
  String get couldNotGetYourLocation => 'Nije moguće utvrditi vašu lokaciju';

  @override
  String get couldNotLoad => 'Učitavanje nije uspjelo';

  @override
  String get couldNotLoadThePrices => 'Nije moguće učitati cijene';

  @override
  String get couldNotLoadYourPlants => 'Nije moguće učitati tvoje tvornice.';

  @override
  String get couldNotMoveItTryAgain =>
      'Premještanje nije uspjelo. Pokušajte ponovno.';

  @override
  String get couldNotPlaceIt => 'Postavljanje nije uspjelo';

  @override
  String get couldNotReachTheServer =>
      'Nije moguće povezati se s poslužiteljem.';

  @override
  String get couldNotRenew => 'Obnova nije uspjela';

  @override
  String get couldNotSell => 'Prodaja nije uspjela';

  @override
  String get couldNotSendTheReport => 'Prijavu nije moguće poslati';

  @override
  String get couldNotShipTheGoodsTry =>
      'Robu nije moguće otpremiti. Pokušajte ponovno.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Opskrba nije uspjela. Pokušajte ponovno.';

  @override
  String get country => 'Država';

  @override
  String get create => 'Izradi';

  @override
  String get credits => 'Krediti';

  @override
  String get currentPassword => 'Trenutačna lozinka';

  @override
  String dLeft(Object p1) {
    return 'Preostalo $p1 d';
  }

  @override
  String get dailyReward => 'Dnevna nagrada';

  @override
  String get darkMatter => 'Tamna tvar';

  @override
  String get darker => 'Tamnije';

  @override
  String day(Object p1) {
    return 'Dan $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Dan $p1: dodano ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Izbriši račun';

  @override
  String deliver(Object p1, Object p2) {
    return 'Isporuči $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Isporučeno: $amount';
  }

  @override
  String get deliveryQuests => 'ZADACI DOSTAVE';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Zadaci isporuke otključavaju se na razini Kampusa $p1';
  }

  @override
  String get display => 'Prikaz';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Pomičite kartu dok se nišan ne nađe na dobrom nalazištu unutar kruga oko vas. Gumb će se aktivirati kada heks bude u dometu: dodirnite ga.';

  @override
  String get dueNow => 'Rok je sada';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Svaku vrstu možeš isključiti i ograničiti po danu (ili postaviti Neograničeno).';

  @override
  String get editMyOrder => 'Uredi moj nalog';

  @override
  String get educationLabel => 'Obrazovanje';

  @override
  String get educationQueue => 'Red za obrazovanje';

  @override
  String get efficiency => 'Učinkovitost';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % učinkovitosti';
  }

  @override
  String get empty => 'Prazno';

  @override
  String get enableNotifications => 'Omogući obavijesti';

  @override
  String get enterCompanyName => 'Unesite naziv tvrtke';

  @override
  String get enterPassword => 'Unesite lozinku';

  @override
  String errorWith(Object error) {
    return 'Pogreška: $error';
  }

  @override
  String get eventTypes => 'Vrste događaja';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Svaka razina Kampusa donosi 10 nadzornika. Pošaljite jednog na tečaj uz knjige: dodirnite Obrazuj. Viši stupnjevi donose veći bonus. Nadzornik na obrazovanju nastavlja raditi na svom heksu na starom stupnju, a novi bonus dobiva po završetku. Dodijeli uvijek šalje najboljeg slobodnog nadzornika, pa povucite pa ponovno dodijelite novog obrazovanog nadzornika na heks.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Svi imaju najviši stupanj obrazovanja.';

  @override
  String get everyoneQueued =>
      'Svi nadzornici koji mogu na obrazovanje već su u redu';

  @override
  String get everythingACompanyMakesInAn =>
      'Sve što tvrtka proizvede u satu (heksovi i pogoni), vrednovano po tržišnim cijenama.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Ovdje se nalazi sve što unajmljujete. Zakup traje 90 dana: obnovite ga na vrijeme ili gubite heks. Novi heksovi u početku su jeftini, a punu cijenu dosežu na razini Kampusa 10, zato gradite rano.\n\nNadzornik povećava proizvodnju heksa: +25 % bez obrazovanja, do +200 % s magisterijem. Dodirnite šećernu repu kako biste dodijelili nadzornika.';

  @override
  String get findAPictureOrAuthor => 'Pronađi sliku ili autora';

  @override
  String get findAnItem => 'Pronađi predmet';

  @override
  String get findTheBestSpot => 'Pronađi najbolje mjesto';

  @override
  String get findingYou => 'Traženje vaše lokacije';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Završeno. Novi zadatak stiže sutra.';

  @override
  String get firstChangeFreeThenCredits =>
      'Prva promjena besplatna, zatim se plaća kreditima';

  @override
  String get firstNameChangeFree => 'Prva promjena naziva je besplatna.';

  @override
  String get frameRateGps => 'Broj sličica · GPS';

  @override
  String get freePlace => 'Slobodno mjesto';

  @override
  String get freeStartATrainingOnThe =>
      'Slobodno: započnite obrazovanje na stranici Kampusa';

  @override
  String get full => 'Puno';

  @override
  String get fullGame => 'Puna igra';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Drži do $full heksova umjesto $free i razvijaj Campus dalje od razine 5 sve do razine 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Otključaj za $price';
  }

  @override
  String get fullGameFreeCode =>
      'Ne možeš sada platiti? Piši nam na support@vrabac.eu i poslat ćemo ti besplatan kod za trgovinu.';

  @override
  String get fullGamePending =>
      'Plaćanje još nije završeno. Igra se otključava čim bude.';

  @override
  String get fullGameRestore => 'Vrati kupnju';

  @override
  String get fullGameSupport =>
      'Razvoj i održavanje igre koštaju. Podrži igru i otključaj punu igru: ova jedna kupnja nas održava. Hvala!';

  @override
  String get fullGameThanks => 'Imaš punu igru. Hvala što podržavaš OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Trgovina trenutno nije dostupna. Pokušaj ponovno kasnije.';

  @override
  String get fullScreen => 'Cijeli zaslon';

  @override
  String get game => 'Igra';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Roba dolazi iz Središnjeg skladišta. Bilo koja roba za određenu potrebu puni njezinu traku prema vrijednosti; višak ostaje u skladištu.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Otkriven je GPS emulator ili aplikacija za lažiranje lokacije.\n\nIsključite ga kako biste ponovno otvorili igru.';

  @override
  String get gpsRefreshInterval => 'Interval osvježavanja GPS-a';

  @override
  String get grossProfitH => 'Bruto dobit / h';

  @override
  String get hexesLeased => 'Zakupljeni heksovi';

  @override
  String hLeft(Object p1) {
    return 'Preostalo $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Toplinska karta';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Ovdje kupujete ono što vam treba i prodajete ono što proizvedete. Kupnja je bez poreza; prodavatelji plaćaju 5 do 25 % poreza na prodaju, najmanje za robu koju proizvodi malo tvrtki. Možete postaviti i naloge za kupnju pa dopustiti drugim tvrtkama da vam prodaju.\n\nNadzornici se obrazuju pomoću knjiga. Dodirnite Knjige kako biste ih kupili.';

  @override
  String get hexNotFound => 'Heks nije pronađen';

  @override
  String get hexes => 'Heksovi';

  @override
  String get hexesAndCampuses => 'Heksovi i kampusi';

  @override
  String get hexesOnThisSpot => 'Heksovi na ovom mjestu';

  @override
  String get hidden => 'Skriveno';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Skriveno: vaši krediti prikazuju se usred gumba karte';

  @override
  String get hideBalance => 'Sakrij stanje';

  @override
  String get hideNavigationBar => 'Sakrij navigacijsku traku';

  @override
  String get hideStatusBar => 'Sakrij statusnu traku';

  @override
  String get hold5SToDelete => 'Drži 5 s za brisanje';

  @override
  String get holdToSelect => 'Drži za odabir';

  @override
  String get howOftenThePhoneReadsYour =>
      'Koliko često telefon očitava vašu lokaciju (GPS, Wi-Fi, mobilne antene i senzori kretanja zajedno, kao Google karte). 1 s daje najveću preciznost i troši najviše baterije; dulji interval štedi bateriju, a točka se između očitanja i dalje glatko pomiče. GPS se uopće ne koristi dok je aplikacija u pozadini. Za najbolji rezultat ostavite uključene Googleovu preciznost lokacije i Wi-Fi skeniranje.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Koliko su prozirne ploče iznad karte (gumbi istraživanja, odabir resursa, gornja traka). Pri 100 % ploče izgledaju jednako kao donja navigacijska traka.';

  @override
  String get howSupervisorsWork => 'Kako rade nadzornici';

  @override
  String get iAgree => 'Slažem se';

  @override
  String get iconSymbolColour => 'Boja ikona i simbola';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Ikone, gumbi, klizači i istaknuti elementi.';

  @override
  String get idle => 'NEAKTIVNO';

  @override
  String get imageCredits => 'Zasluge za slike';

  @override
  String inH(Object p1) {
    return 'Za $p1 h';
  }

  @override
  String get inResearch => 'U istraživanju';

  @override
  String get inTheAppSSettingsOpen =>
      'U postavkama aplikacije otvorite Dopuštenja, Lokacija, odaberite Dopusti samo tijekom uporabe aplikacije i uključite Precizna lokacija.';

  @override
  String get inTraining => 'Na obuci';

  @override
  String inTraining2(Object p1) {
    return 'Na obrazovanju · $p1';
  }

  @override
  String get interface => 'Sučelje';

  @override
  String get intlWaters => 'Međunarodne vode';

  @override
  String get isItWorthIt => 'Isplati li se?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item druge tvrtke';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op druge tvrtke';
  }

  @override
  String get keepIt => 'Zadrži';

  @override
  String get kwhMakingH => 'Proizvodnja kWh / h';

  @override
  String get kwhUsingH => 'Potrošnja kWh / h';

  @override
  String get language => 'Jezik';

  @override
  String get languageDevice => 'Jezik uređaja';

  @override
  String get later => 'Kasnije';

  @override
  String get laterWithABiggerCampus => 'Kasnije, s većim Kampusom';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Zakup istječe za: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Zakup 90 dana, obnovi';

  @override
  String level(Object p1) {
    return 'Razina $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Razina $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Raz. $level';
  }

  @override
  String get lighter => 'Svjetlije';

  @override
  String get linkAppleAccount => 'Povežite Apple račun na iPhoneu';

  @override
  String get linkCopied => 'Poveznica kopirana';

  @override
  String get linkGoogleAccount => 'Povežite Google račun';

  @override
  String get linkedYouCanSignInWith =>
      'Povezano: sada se možete prijaviti ovim računom.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Povezivanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get location => 'Lokacija';

  @override
  String get logABuyer => 'kupac';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Kupljeno $qty $name za $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Kupljeno $qty $name od $seller za $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Izgrađen heks $name (kvaliteta $quality) za $cost';
  }

  @override
  String get logCampusMove => 'Pokrenuto premještanje Kampusa';

  @override
  String get logCampusMoveCancelled => 'Premještanje Kampusa otkazano';

  @override
  String get logCampusMoved => 'Kampus premješten';

  @override
  String get logCampusPlaced => 'Kampus postavljen';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Kampus nadograđen na razinu $level za $cost';
  }

  @override
  String get logCampusVisit => 'Kampus posjećen';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Dnevna nagrada, dan $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Istraživanje tamne tvari, razina $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Nadzornik je započeo obrazovanje $step ($cost, $books knjiga)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Napušten heks $name (vraćeno $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Napušteno $n heksova (vraćeno $refund)';
  }

  @override
  String get logIn => 'Prijava';

  @override
  String get logOut => 'Odjava';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Izgrađeno $name za $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name nadograđeno na razinu $level za $cost';
  }

  @override
  String logRename(Object name) {
    return 'Tvrtka preimenovana u $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Obnovljen zakup heksa $name za $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Obnovljeno $n zakupa za $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Prodano $qty$unit $name za $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Prodano $qty $name kupcu $buyer za $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Središnje skladište nadograđeno na razinu $level za $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Državno istraživanje terena, $radius m, za $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Heks promijenjen u $name (kvaliteta $quality) za $cost';
  }

  @override
  String get logToday => 'Danas';

  @override
  String get logYesterday => 'Jučer';

  @override
  String get look => 'Izgled';

  @override
  String lv(Object p1) {
    return 'Raz. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Proizvedite robu u svojim pogonima ili je kupite na Tržištu, zatim je otpremite iz Središnjeg skladišta. Isporuka donosi 10 do 50 % više od vrijednosti robe. Nakon dovršenog zadatka sutradan dolazi novi.';

  @override
  String get makesHour => 'Proizvodnja / sat';

  @override
  String get mapBehindTheStatusBar => 'Karta iza statusne trake';

  @override
  String get mapPanels => 'Ploče karte';

  @override
  String get market => 'Tržnica';

  @override
  String get marketAboveAsk => 'Iznad sustavske ASK cijene.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorizacija: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorizacija:';

  @override
  String get marketBackToMarket => 'Natrag na Tržnicu';

  @override
  String get marketBelowBid => 'Ispod sustavske BID cijene.';

  @override
  String get marketBuyFromSystem => 'Kupi od sustava';

  @override
  String get marketBuyOrderPlaced => 'Nalog za kupnju postavljen';

  @override
  String get marketBuyOrderUpdated => 'Nalog za kupnju ažuriran';

  @override
  String get marketBuyOrders => 'Nalozi za kupnju';

  @override
  String get marketEditBuyOrder => 'Uredi nalog za kupnju';

  @override
  String get marketEscrowNote =>
      'Autorizacija rezervira taj iznos za izvršenje tržišnog naloga, poput pologa. Neizvršena količina vraća se pri otkazivanju ili nakon 2 dana. Promjena cijene stavlja nalog iza starijih naloga po istoj cijeni.';

  @override
  String get marketNoBuyOrders => 'Još nema naloga za kupnju drugih igrača.';

  @override
  String get marketNoneInStorage => 'Nema u skladištu';

  @override
  String get marketNoneToSell => 'Nemaš ništa za prodaju.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Nema dovoljno kredita ili mjesta u Središnjem skladištu.';

  @override
  String get marketNothingToSell => 'Nema ničega za prodaju';

  @override
  String get marketOrderCancelled => 'Nalog otkazan, krediti vraćeni';

  @override
  String get marketOrderFailed => 'Nalog nije izvršen. Pokušaj ponovno.';

  @override
  String get marketPlaceBuyOrder => 'Postavi nalog za kupnju';

  @override
  String get marketPlayerPays => 'igrač plaća';

  @override
  String get marketPricePerUnit => 'Cijena po jedinici';

  @override
  String marketQuantity(Object qty) {
    return 'Količina: $qty';
  }

  @override
  String get marketSalesTax => 'Porez na prodaju';

  @override
  String marketSellUpTo(Object amount) {
    return 'Prodaj · do $amount';
  }

  @override
  String get marketSellingFills =>
      'Prodaja prvo ispunjava najbolje naloge, a zatim prodaje sustavu. Prodavatelj plaća porez na prodaju; kupnja se ne oporezuje. Pri istoj cijeni prednost ima stariji nalog.';

  @override
  String get marketSortAtoZ => 'Od A do Ž';

  @override
  String get marketSortLowestTax => 'Najniži porez';

  @override
  String get marketSortYouOwn => 'Posjeduješ';

  @override
  String get marketSystemPays => 'sustav plaća';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Prodavatelji plaćaju porez na prodaju od $minPct do $maxPct %, najmanji za robu koju proizvodi malo tvrtki. Kupnja se ne oporezuje.';
  }

  @override
  String get marketTaxShort => 'porez';

  @override
  String get marketTheSystem => 'Sustav';

  @override
  String get marketTutBuyBody =>
      'Sustav uvijek prodaje po ovoj cijeni, a kupnja se ne oporezuje. Dodirni ovdje i kupi 10 knjiga potrebnih za prvi Tečaj.';

  @override
  String marketYouHave(Object amount) {
    return 'Imaš $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Imaš $owned · mjesta za $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Tvoj nalog za kupnju: $qty po $price';
  }

  @override
  String get marketYourBuyOrders => 'Tvoji nalozi za kupnju';

  @override
  String get masterOnOffForAllGame => 'Glavni prekidač svih upozorenja u igri';

  @override
  String maximumHelper(Object max) {
    return 'Maksimalno: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Član od $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Preostalo $p1 min';
  }

  @override
  String get more => 'Više';

  @override
  String get moreOverflow => 'Više / dodatne stavke';

  @override
  String moreWaiting(Object p1) {
    return 'Još $p1 na čekanju';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % više uz $p2';
  }

  @override
  String get mostEverMade => 'Najveća dosadašnja proizvodnja';

  @override
  String get moveHere => 'Premjesti ovdje';

  @override
  String get moveYourCampus => 'Premjesti Kampus';

  @override
  String get moveYourCampusHere => 'Premjestiti Kampus ovamo?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Premješteno za $p1. Pogoni do tada miruju.';
  }

  @override
  String get myCountry => 'Moja država';

  @override
  String get myLocation => 'Moja lokacija';

  @override
  String get nameMustBe20CharactersOr => 'Naziv smije imati najviše 20 znakova';

  @override
  String get nameYourCompany => 'Nazovi svoju tvrtku';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Potrebno $p1 knjiga, imate $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Potrebno $amount';
  }

  @override
  String get netProfitH => 'Neto dobit / h';

  @override
  String get newCompanyName => 'Novi naziv tvrtke';

  @override
  String get next => 'Dalje';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Sljedeći bonus $p1. dana';
  }

  @override
  String get nextLevel => 'Sljedeća razina';

  @override
  String noAtThisSpot(Object p1) {
    return 'Nema $p1 na ovom mjestu.';
  }

  @override
  String get noCampusYet => 'Još nema Kampusa';

  @override
  String get noFpsLimit => 'Bez ograničenja FPS-a';

  @override
  String get noHexesLeftHere => 'Ovdje nema slobodnih heksova.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Još nemaš heksova. Istraži kartu, pa gradi gdje su boje toplije.';

  @override
  String get noLocationYet => 'Lokacija još nije dostupna';

  @override
  String get noOneHasMadeAnyYet => 'Još nitko nije ništa proizveo. Budi prvi.';

  @override
  String get noPriceData => 'Nema podataka o cijenama';

  @override
  String get noQuestsRightNow => 'Trenutačno nema zadataka';

  @override
  String get noSupervisor => 'Nema nadzornika';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Nema prikvačenih kartica: sve su pod Više';

  @override
  String get notAvailable => 'N/P';

  @override
  String get notEnoughCredits => 'Nedovoljno kredita';

  @override
  String get notEnoughCreditsYet => 'Još nema dovoljno kredita';

  @override
  String get notEnoughYet => 'Još uvijek nedovoljno';

  @override
  String get notForSaleForDarkMatter =>
      'Nije za prodaju: za istraživanje tamne tvari';

  @override
  String get notNow => 'Ne sada';

  @override
  String get nothingFound => 'Ništa nije pronađeno';

  @override
  String get nothingYet => 'Još ništa';

  @override
  String get notifications => 'Obavijesti';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Sada +$p1 % · imate $p2 od $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return 'Dovršeno $p1 od $p2';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 od $p2 u skladištu · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 od $p2 zvjezdica';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 od $p2 jedinica ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Jednom mjesečno, kao pri postavljanju heksa: unutar 100 m od vas. Traje 24 sata.';

  @override
  String get oneLevel => '1 razina';

  @override
  String get onePlaceInClass => 'još jedno mjesto za obrazovanje';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Jedan nadzornik obrazuje se na mjestu za obrazovanje, a ostali čekaju u redu; dodatna mjesta otključavaju se s razinama Kampusa. Povucite one na čekanju kako biste promijenili redoslijed, a otkazivanjem se sve vraća. Dodirnite ovdje kako biste vidjeli svoje.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Jedan se obrazuje na mjestu za obrazovanje, ostali čekaju u redu; broj mjesta raste s razinom Kampusa. Povucite za promjenu redoslijeda; otkazivanjem onoga na čekanju sve se vraća. Obrazovanje koje je u tijeku ne može se otkazati.';

  @override
  String get onlyLettersAllowed =>
      'Dopuštena su samo slova, znamenke, razmaci i . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Neprozirnost';

  @override
  String get opacityPalette => 'Prozirnost · paleta';

  @override
  String get openAppSettings => 'Otvori postavke aplikacije';

  @override
  String get openLocationSettings => 'Otvori postavke lokacije';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes se igra na stvarnoj karti, pa koristi vašu lokaciju dok je aplikacija otvorena: kako bi prikazao kartu oko vas i provjerio udaljenost pri istraživanju, gradnji ili posjetu Kampusu.\n\nVaš se položaj šalje poslužitelju igre samo pri tim radnjama. Nikada se ne koristi za oglase niti prodaje, a ne prikuplja se kada je aplikacija zatvorena. Drugi igrači vide samo heksove i Kampuse koje postavite, ne i vaš položaj.\n\nViše u Više › Pravila privatnosti.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes se igra na stvarnoj karti, zato lokacija telefona mora biti uključena.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes se igra na stvarnoj karti pa mu je potreban vaš točan položaj dok je aplikacija otvorena.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes treba vaš točan položaj: heksovi i istraživanja ovise o mjestu na kojem stvarno stojite. Približna lokacija može odstupati kilometrima.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Otključava se na razini Kampusa $p1';
  }

  @override
  String get openstreetmapContributors => '© suradnici OpenStreetMapa';

  @override
  String get other => 'Ostalo';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % od +$p2 % učinkovitosti';
  }

  @override
  String get overall => 'Ukupno';

  @override
  String get password => 'Lozinka';

  @override
  String get perDay => 'Po danu: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 po jedinici$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 po jedinici uključujući $p2% poreza';
  }

  @override
  String get performance => 'Performanse';

  @override
  String get pinToBar => 'Prikvači na traku';

  @override
  String get pinnedTabsDragToReorder =>
      'Prikvačene kartice (povucite za promjenu redoslijeda)';

  @override
  String get placeHere => 'Postavi ovdje';

  @override
  String get placeIt => 'Postavi';

  @override
  String get placeOrder => 'Postavi nalog';

  @override
  String get placeYourCampus => 'Postavi svoj Kampus';

  @override
  String get placeYourCampusHere => 'Postaviti Kampus ovdje?';

  @override
  String get placeYourCampusOnTheMap =>
      'Najprije postavi Kampus na kartu: tvornice se grade unutar njega.';

  @override
  String get plants => 'Postrojenja';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Pogoni se nalaze unutar Kampusa i pretvaraju sirovine u vredniju robu, primjerice drvo u građu pa u namještaj. Za rad trebaju ulazne sirovine i električnu energiju u Skladištu, zato proizvodite struju solarnim elektranama, vjetroelektranama ili elektranom.';

  @override
  String get playGamesFailed =>
      'Prijava putem Play Gamesa nije uspjela. Upotrijebite Prijavu putem Googlea.';

  @override
  String get player => 'Igrač';

  @override
  String get playersPaidDailyAverageDashed =>
      'Igrači koji plaćaju (dnevni prosjek, isprekidano)';

  @override
  String get pleaseTryAgain => 'Pokušaj ponovno.';

  @override
  String get powerSupply => 'Opskrba strujom';

  @override
  String get powerSupplyInfo =>
      'Postotak pokazuje koliko struje koju trebaju tvoja postrojenja u radu se trenutno proizvodi: 0 % nema struje, 100 % točno dovoljno, više od 100 % više nego što treba. Crveno do 50 %, narančasto do 75 %, zeleno iznad.';

  @override
  String get priceHistory => 'Povijest cijena';

  @override
  String get privacyPolicy => 'Pravila privatnosti';

  @override
  String get production => 'Proizvodnja';

  @override
  String get productionLabel => 'Proizvodnja';

  @override
  String get profileSettingsOverflow => 'Profil, postavke i dodatne mogućnosti';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 od $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Kupi punu igru';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Uloži Tantal-180m u istraživanje: svaka razina trajno povećava svu proizvodnju tvoje tvrtke za 1 %.';

  @override
  String get quality => 'Kvaliteta';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · kvaliteta $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Kvaliteta je niska. Provjeri istraživanje: toplije boje su bolje.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Kvaliteta $quality % · $lease';
  }

  @override
  String get quantity => 'Količina';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Zadaci su dodatni: svaki donosi nagradu kada ga završite, a jedan je uvijek brz. Istječu u ponoć (UTC), a novi stižu svakoga dana. Ne utječu na vaš niz.';

  @override
  String get queue => 'Red čekanja:';

  @override
  String radiusM(Object p1) {
    return 'Polumjer: $p1 m';
  }

  @override
  String get rank => 'Poredak';

  @override
  String get rankedByCampusLevel => 'Poredano prema razini Kampusa.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Dosegnite razinu Kampusa $p1 kako biste vidjeli što slijedi';
  }

  @override
  String get recall => 'Povuci';

  @override
  String get removeFromBar => 'Ukloni s trake';

  @override
  String get removeThisCompanyAndAllIts =>
      'Ukloni ovu tvrtku i sve njezine podatke';

  @override
  String renew(Object p1) {
    return 'Obnovi $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Obnovi ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Obnovi: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Obnovi sve $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Obnovi sve: zakup se može obnoviti dan nakon gradnje ili prethodne obnove (sljedeća obnova za $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Moguća obnova za $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Obnova vraća trajanje zakupa na 90 dana. Cijena raste s brojem iskorištenih dana, a puna je od 30. dana: obnova pri kraju donosi više dana za istu cijenu.';

  @override
  String get report => 'Prijavi';

  @override
  String get reportThisCompany => 'Prijavi ovu tvrtku';

  @override
  String get research => 'Istraživanje';

  @override
  String get resetToDefault => 'Vrati na zadano';

  @override
  String get resetToDefault2 => 'Vrati na zadano';

  @override
  String get resources => 'Resursi';

  @override
  String get resourcesLabel => 'Resursi';

  @override
  String get restorePurchases => 'Vrati kupnje';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String rewardAmount(Object amount) {
    return 'Nagrada: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Ukupno mjesta za $p1 jedinica. Električna energija računa se po kWh.';
  }

  @override
  String get salesTax => 'porez na prodaju';

  @override
  String get save => 'Spremi';

  @override
  String get score => 'Rezultat';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Rezultat: vrijednost vaše tvrtke (krediti, skladište i sve izgrađeno).';

  @override
  String get seeTheFirstStepsAgain => 'Ponovno pogledaj prve korake';

  @override
  String get seeThroughTabBarOnThe => 'Prozirna traka kartica na karti';

  @override
  String get sell => 'Prodaj';

  @override
  String sellItem(Object item) {
    return 'Prodaj $item';
  }

  @override
  String get settings => 'Postavke';

  @override
  String get ship => 'Pošalji';

  @override
  String get showOlder => 'Prikaži starije';

  @override
  String get signInWithGoogle => 'Prijavi se Googleom';

  @override
  String get signInWithPlayGames => 'Prijavi se putem Play Gamesa';

  @override
  String get signInWithYourGoogleAccount =>
      'Prijavi se Google računom za igranje. Novi si? Zatim biraš naziv tvrtke.';

  @override
  String get skipTutorial => 'Preskoči vodič';

  @override
  String get slideToInvest => 'Povuci za ulaganje';

  @override
  String get slideToSurveyTheLandAround =>
      'Povucite klizač kako biste istražili područje oko nišana. Karta će se obojiti: toplije boje znače kvalitetniju šećernu repu. Pomičite kartu kako biste istražili okolicu.';

  @override
  String get slideToUpgrade => 'Povuci za nadogradnju';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Prodano za ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Prodano $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Došlo je do pogreške. Dodirnite za ponovno učitavanje.';

  @override
  String get sortLease => 'Zakup';

  @override
  String get sortOutput => 'Proizvodnja';

  @override
  String get sortQuality => 'Kvaliteta';

  @override
  String get staffSupplies => 'Potrepštine osoblja';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Dobro opskrbljeni zaposlenici povećavaju ukupnu proizvodnju: +$p1 % za svaku potrebu koju zadovoljavate. Puna traka traje $p2 dana, a cijeli bonus vrijedi dok je barem napola puna. Nove potrebe otključavaju se s razvojem Kampusa.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name na razini $level';
  }

  @override
  String get standby => 'PRIPRAVNOST';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 ostaje u skladištu';
  }

  @override
  String get storage => 'Skladište';

  @override
  String get storageIsFullHexesAndPlants =>
      'Skladište je puno: heksovi i pogoni prestaju ga puniti';

  @override
  String get strong => 'Snažno';

  @override
  String get subtle => 'Suptilno';

  @override
  String get sugarBeet => 'Šećerna repa';

  @override
  String get supervisor => 'Nadzornik';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Nadzornik: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Nadzornici';

  @override
  String supervisorsAppointed(Object p1) {
    return 'nadzornika / $p1 dodijeljeno';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Opskrbljeno: $p1 $p2';
  }

  @override
  String get supplies => 'Zalihe';

  @override
  String get supply => 'Opskrba';

  @override
  String supplyQty(Object qty) {
    return 'Opskrbi $qty';
  }

  @override
  String get surveyFailed => 'Istraživanje terena nije uspjelo';

  @override
  String get surveyHeatmap => 'Toplinska karta istraživanja';

  @override
  String get surveyHere => 'Istraži ovdje';

  @override
  String get surveySettings => 'Postavke istraživanja';

  @override
  String surveyTax(Object p1) {
    return 'Porez na istraživanje: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Istraživanja provodi država. Prati razvoj vaše tvrtke i s rastom omogućuje istraživanja većeg područja; zanimljivo, pritom gleda razinu vašeg Kampusa.';

  @override
  String get switchProduct => 'Promijeni proizvod';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Promijeni proizvod (košta jednu obnovu zakupa)';

  @override
  String get switchedOffSwitchItOnTo => 'Isključeno. Uključite kako bi radilo.';

  @override
  String get system => 'Sustav';

  @override
  String get systemBuysAtBid => 'Sustav kupuje po cijeni (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Sustavna cijena $p1$p2 (nema kupovnih naloga iznad nje)';
  }

  @override
  String get systemSellsAtAsk => 'Sustav prodaje po (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 slova, znamenki, razmaka i . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Nastavi';

  @override
  String get tRequired => 'Obavezno';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Kampus';

  @override
  String get tabCompany => 'Tvrtka';

  @override
  String get tabCountries => 'Države';

  @override
  String get tabHexes => 'Heksagoni';

  @override
  String get tabLeaderboard => 'Ljestvica';

  @override
  String get tabMap => 'Karta';

  @override
  String get tabMarket => 'Tržište';

  @override
  String get tabProduction => 'Proizvodnja';

  @override
  String get tabRewards => 'Nagrade';

  @override
  String get tabStorage => 'Skladište';

  @override
  String get tabTantalum => 'Tantal';

  @override
  String get tantalum => 'Tantal';

  @override
  String get tantalum180m => 'Tantal-180m';

  @override
  String get tantalumRank => 'Poredak za tantal';

  @override
  String get tapTheTopBarToOpen => 'Dodirni gornju traku za otvaranje Tvrtke';

  @override
  String get termsOfUse => 'Uvjeti korištenja';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Boja teksta';

  @override
  String get thankYouAModeratorWillLook =>
      'Hvala. Moderator će pregledati prijavu.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Slike Kampusa i male ikone nacrtane su za ovu igru. Ostale slike su fotografije korištene prema niže navedenim licencama (obrezane i promijenjene veličine). Dodirnite sliku za kopiranje poveznice na izvor.';

  @override
  String get theEducationQueue => 'Red za obrazovanje';

  @override
  String get theGesturePillOrTheBack =>
      'Traka za geste ili tipke Natrag/Početna. Povuci od donjeg ruba prema gore za korištenje.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Heks se uklanja, a lokacija postaje slobodna. Dobivate natrag 30 % preostalog zakupa: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Heks je udaljen $p1 m: gradite unutar 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Heksovi se oslobađaju i ondje svi mogu graditi. Vraća vam se ꞓ$p1 (30 % preostale vrijednosti zakupa).';
  }

  @override
  String get theLast7DaysTapA =>
      'Posljednjih 7 dana. Dodirni mjesto da ga vidiš na karti.';

  @override
  String get theMapButtons => 'Gumbi karte';

  @override
  String get theMapShowsUnderTheBottom =>
      'Karta se prikazuje ispod donjih kartica; ostale stranice imaju vlastitu pozadinu';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Kartica Više sadrži sve ostale stranice i Postavke. U Postavkama možete prikvačiti omiljene kartice na donju traku. Ovaj vodič možete ponovno otvoriti u bilo kojem trenutku: Više › Postavke › Igra › Vodič.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Tvrtka koja je proizvela najviše. Ljestvica tantala rangira koliko su tvrtke uložile u istraživanje.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Zbroj ukupnih rezultata svih tvrtki iz pojedine zemlje.';

  @override
  String get theQueueIsFullWaitFor =>
      'Red čekanja je pun: pričekaj slobodno mjesto';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Najrjeđi poznati prirodni izotop: nitko nikada nije opažao njegovo raspadanje. Vaš izotopni laboratorij proizvodi ga od tantala i superračunala. Ne može se prodati, samo proizvesti i uložiti u istraživanje tamne tvari u Kampusu: svaka razina trajno povećava ukupnu proizvodnju za 1 %. Istraživanje se otključava kada svih 500 nadzornika završi magisterij (Kampus razina 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Stvarni svijet vaša je karta. Vodite tvrtku: pronađite kvalitetno zemljište, zakupite heksove i prodajte njihovu proizvodnju.\n\nVodič možete ponovno pogledati u bilo kojem trenutku pod Više › Postavke › Igra › Vodič.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Zatim povucite za gradnju.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Ova verzija nema slike trećih strana.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Ova promjena košta ꞓ$p1 (imate ꞓ$p2). Svaka sljedeća promjena košta ꞓ$p3 više.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Ovo je proizvodnja vaših heksova. Na početku je to šećerna repa: dobro raste gotovo svugdje i svaka je tvrtka može koristiti. Kasnije ovdje birate druge resurse, a pokraj njih druge kategorije.';

  @override
  String get thisNeedsPreciseLocation => 'Za ovo je potrebna precizna lokacija';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Da biste došli do toga: ꞓ$p1$p2, razina Središnjeg skladišta $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Današnja je nagrada vaša. Vratite se sutra.';

  @override
  String get todayYouGet => 'Danas dobivaš';

  @override
  String get tooFar => 'Predaleko';

  @override
  String get topBar => 'Gornja traka';

  @override
  String topUpdates(Object top) {
    return 'Prvih $top · osvježava se svakih 5 minuta';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Prvih $p1 · osvježava se svakih 5 minuta';
  }

  @override
  String get train => 'Obrazuj';

  @override
  String get trainASupervisor => 'Obuči nadzornika';

  @override
  String trainingFor(Object p1) {
    return 'Obrazovanje za $p1';
  }

  @override
  String get trainingSlot => 'Mjesto za obuku:';

  @override
  String get tryAgain => 'Pokušaj ponovno';

  @override
  String get turnOnLocation => 'Uključi lokaciju';

  @override
  String get turnOnPreciseLocation => 'Uključi preciznu lokaciju';

  @override
  String get tutorial => 'Vodič';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Neograničeno';

  @override
  String get unlink => 'Prekini povezivanje';

  @override
  String unlink2(Object p1) {
    return 'Prekinuti vezu s $p1?';
  }

  @override
  String unlinked(Object p1) {
    return 'Prekinuta veza s $p1.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Otključava se na razini Kampusa $p1';
  }

  @override
  String get unlockFullGame => 'Otključaj punu igru';

  @override
  String get unlocks => 'Otključava';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Otključava se na Kampusu $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Do +$p1 % kada su sve potrebe zadovoljene';
  }

  @override
  String get update => 'Ažuriraj';

  @override
  String get updatedTerms => 'Ažurirani uvjeti';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Odmah ažurira trenutačnu toplinsku kartu.';

  @override
  String get upgradeFailed => 'Nadogradnja nije uspjela';

  @override
  String upgradeToLevel(Object level) {
    return 'Nadogradi na razinu $level';
  }

  @override
  String get usePreciseLocation => 'Koristi preciznu lokaciju';

  @override
  String get outputH => 'Proizvodnja / h';

  @override
  String get valueH => 'Vrijednost / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Vrijednost / h: $value bez nadzornika';
  }

  @override
  String get view => 'Prikaži';

  @override
  String get visit => 'Posjeti';

  @override
  String get visitDone =>
      'Posjet dovršen: vaša tvrtka ovaj tjedan radi punom brzinom';

  @override
  String get visitToGetBackTo100 => 'Posjeti kako bi se vratio na 100 %';

  @override
  String get waiting => 'Na čekanju';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Čeka se $p1 u Središnjem skladištu.';
  }

  @override
  String get waitingForLocation => 'Čekanje vaše lokacije…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Na čekanju · spremno za $p1';
  }

  @override
  String get warning => 'UPOZORENJE';

  @override
  String get weeklyVisit => 'Tjedni posjet';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Dobro došao natrag! Brisanje tvoje tvrtke je otkazano.';

  @override
  String welcomeName(Object name) {
    return 'Dobro došli, $name!';
  }

  @override
  String get welcomeToOpenres => 'Dobro došao u OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'O čemu vas igra obavještava';

  @override
  String get whenTheStatusBarShowsThe =>
      'Kad je statusna traka vidljiva, karta se prikazuje iza nje umjesto ispod pune trake.';

  @override
  String get whyAreYouReportingItA =>
      'Zašto prijavljuješ ovu tvrtku? Moderator će provjeriti prijavu, a tvrtki neće biti otkriveno tko ju je prijavio.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Radi: uzima ulazne resurse iz Središnjeg skladišta i ondje pohranjuje proizvode.';

  @override
  String worth(Object p1) {
    return 'Vrijednost $p1';
  }

  @override
  String get you => 'Ti';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Trošiš više električne energije nego što proizvodiš';

  @override
  String get youCanLinkItAgainLater =>
      'Možeš je ponovno povezati kasnije. Tvrtka mora imati još jedan način prijave.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Ponovno premještanje moguće je $p1.';
  }

  @override
  String get youGotToday => 'Danas primljeno';

  @override
  String get youHave => 'Imaš';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Imate $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Nemaš nadzornika koji ispunjavaju uvjete za ovu obuku';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Jučer si preskočio dan, ali tvoj niz još traje. Preuzmi današnju nagradu da ga zadržiš.';

  @override
  String get youWillPay => 'Platit ćeš:';

  @override
  String get youWillReceive => 'Primit ćeš:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Vaš Kampus omogućuje do $p1 m: 100 m za svaku razinu Kampusa (5 km na razini Kampusa 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Vaš Kampus ima 50 razina. Svaka košta kredite i materijale iz Skladišta te otključava nove resurse i pogone. Posjetite ga jednom tjedno i priđite na 200 m: svaki propušteni tjedan smanjuje proizvodnju za 10 %, do najmanje 30 %.';

  @override
  String get yourCampusHighest => 'Tvoj Kampus dosegnuo je najvišu razinu';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Vaš Kampus sjedište je vaše tvrtke: 7 heksova koji se razvijaju od šatorskog naselja do poslovnog kampusa. Otvorite kartu i postavite ga kao heks, unutar 100 m od sebe.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Vaš Kampus vaš je dom na karti. Pomičite kartu dok nišan nije na željenom mjestu unutar kruga oko vas, zatim ovdje povucite klizač kako biste ga postavili.';

  @override
  String get yourCampusMovesToThese72 =>
      'Vaš Kampus premješta se na ovih 7 heksova. Premještanje traje 24 sata. Pogoni miruju do završetka, heksovi i dalje proizvode, a premještanje možete otkazati prije završetka. Sljedeće premještanje moguće je 30 dana nakon završetka ovoga.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Vaš Kampus zauzima ovih 7 heksova. Možete ga premjestiti jednom mjesečno.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Vaša tvrtka i svi njezini podaci (Kampus, heksovi, pogoni, skladište) bit će obrisani za $p1 dana. Prijava tijekom tog razdoblja otkazuje brisanje. Naziv tvrtke ponovno postaje dostupan.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Vaša tvrtka i svi njezini podaci (Kampus, heksovi, pogoni, skladište) bit će odmah obrisani. To se ne može poništiti. Naziv tvrtke ponovno postaje dostupan.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Kartica tvoje tvrtke sa statistikama';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Brisanje vaše tvrtke već je zakazano za $p1. Ponovna prijava otkazuje brisanje.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Vaša tvrtka sada se zove $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Vaša tvrtka bit će obrisana $p1. Prijavite se prije toga kako biste otkazali brisanje.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Tvoji krediti nisu prikazani na gornjoj traci ni karti';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Vaši heksovi neprestano pune Središnje skladište. Dodirnite šećernu repu i prodajte nešto. Skladište ima zajednički kapacitet za sve predmete, a proizvodnja prestaje kada se napuni, zato ga nadograđujte kako napredujete.';

  @override
  String get yourLocation => 'Tvoja lokacija';

  @override
  String get yourPassword => 'Tvoja lozinka';

  @override
  String get yourPlants => 'Tvoje tvornice';

  @override
  String get yours => 'tvoje';

  @override
  String get zoomIn => 'Povećaj prikaz';

  @override
  String get zoomOut => 'Umanji prikaz';

  @override
  String nextVisitWithin(String duration) {
    return 'Sljedeći posjet za $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Potrebno $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: postignuća';
  }

  @override
  String levelsCount(String count) {
    return '$count razina';
  }

  @override
  String get age => 'Starost';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Ukupni poredak';

  @override
  String get hexesRank => 'Poredak po heksovima';

  @override
  String qualityShort(String q) {
    return 'K $q%';
  }

  @override
  String get newUpdateAvailable => 'Dostupno je novo ažuriranje';

  @override
  String fastestRefreshRate(String hz) {
    return 'Koristi najvišu frekvenciju osvježavanja zaslona$hz. Uglađenije, ali troši više baterije.';
  }

  @override
  String newVersionReady(String app) {
    return 'Nova verzija aplikacije $app dostupna je na Google Playu. Ažurirajte je za najnovije popravke i značajke.';
  }

  @override
  String get best => 'najbolji';

  @override
  String get thirtyDayBonus => 'Bonus za 30 dana';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Otključava se na razini Kampusa $level';
  }

  @override
  String get sevenDayBonus => 'Bonus za 7 dana';

  @override
  String get notifOrderFilled => 'Narudžba za kupnju ispunjena';

  @override
  String get notifEducationDone => 'Obrazovanje završeno';

  @override
  String get notifLeasesEnding => 'Zakupi istječu unutar 3 dana';

  @override
  String get notifCampusMoved => 'Kampus premješten';

  @override
  String get notifStorageFilling => 'Središnje skladište se puni';

  @override
  String get notifStorageFull => 'Središnje skladište je puno';

  @override
  String get bestPriceOnly => 'Samo najbolja cijena';

  @override
  String upToPercentLess(Object pct) {
    return 'Do $pct % manje';
  }

  @override
  String get googleNotSetUpVersion =>
      'Google prijava još nije postavljena za ovu verziju aplikacije (pogreška 10).';

  @override
  String get noConnectionGoogle =>
      'Nema veze s Googleom. Provjerite internet i pokušajte ponovno.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google prijava nije uspjela ($code). Pokušajte ponovno.';
  }

  @override
  String get appleSignInFailed =>
      'Prijava putem Applea nije uspjela. Pokušajte ponovno.';

  @override
  String get signInFailed => 'Prijava nije uspjela';

  @override
  String get couldNotReachServer =>
      'Nije moguće pristupiti poslužitelju. Provjerite vezu.';

  @override
  String serverError(String code) {
    return 'Pogreška poslužitelja ($code)';
  }

  @override
  String get couldNotDoThat => 'Radnja nije uspjela. Pokušajte ponovno.';

  @override
  String get downToSystemPrice => 'Do sustavne cijene';

  @override
  String get reportReasonInsults =>
      'Uvrede, govor mržnje, psovke, ismijavanje drugih, seksualizirani izrazi ili propaganda';

  @override
  String get gameAlerts => 'Obavijesti igre';

  @override
  String get solarFarm => 'Solarna elektrana';

  @override
  String get windFarm => 'Vjetroelektrana';

  @override
  String get reasonOffensiveName => 'Uvredljiv naziv tvrtke';

  @override
  String get reasonCheating => 'Varanje';

  @override
  String get reasonCheatingDetail =>
      'Lažirana lokacija, botovi ili više tvrtki';

  @override
  String get reasonSomethingElse => 'Nešto drugo';

  @override
  String get reasonSomethingElseDetail =>
      'Još nešto što moderator treba provjeriti';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obnovljeno $countString zakupa: svaki traje 90 dana',
      one: 'Obnovljen 1 zakup: svaki traje 90 dana',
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
      other: 'Otkaži $countString zakupa',
      one: 'Otkaži 1 zakup',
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
      other: 'Otkazano $countString zakupa: vraćeno $refund',
      one: 'Otkazan 1 zakup: vraćeno $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Nepoznati autor';

  @override
  String get gpsPrivacyText =>
      'OpenRes se igra na stvarnoj karti, pa koristi vašu lokaciju dok je aplikacija otvorena: kako bi prikazao kartu oko vas i provjerio udaljenost pri istraživanju, gradnji ili posjetu Kampusu.\n\nVaš se položaj šalje poslužitelju igre samo pri tim radnjama. Nikada se ne koristi za oglase niti prodaje, a ne prikuplja se kada je aplikacija zatvorena. Drugi igrači vide samo heksove i Kampuse koje postavite, ne i vaš položaj.\n\nViše u Više › Pravila privatnosti.';

  @override
  String get noSupervisorBase =>
      'Bez nadzornika: ovaj heks proizvodi osnovnu količinu';

  @override
  String get supervisorAppointed => 'Nadzornik dodijeljen';

  @override
  String get supervisorWentBack => 'Nadzornik se vratio u kampus';

  @override
  String get startPlaying => 'Započni igru';

  @override
  String get nothingHereYet => 'Ovdje još nema ničega';

  @override
  String get heatmapClassic => 'Klasično';

  @override
  String get heatmapCold => 'Hladno';

  @override
  String get heatmapContrast => 'Kontrast';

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
      'Zbrojite cijenu gradnje i zakupa pa podijelite s vrijednošću po satu: toliko je sati potrebno za povrat ulaganja. Zakup traje 2.160 sati, pa ciljajte znatno manje jer porez na prodaju uzima dio prihoda.';

  @override
  String get catRawOres => 'Sirove rude';

  @override
  String get catForestry => 'Šumarstvo';

  @override
  String get catAgriculture => 'Poljoprivreda';

  @override
  String get catLivestock => 'Stočarstvo';

  @override
  String get catFish => 'Riba';

  @override
  String get catPower => 'Energija';

  @override
  String get groupRawMaterials => 'Sirovine';

  @override
  String get groupProducts => 'Proizvodi';

  @override
  String get groupSpecial => 'Posebno';

  @override
  String get achTitleCampus => 'Kampus';

  @override
  String get achTitleAge => 'Veteran';

  @override
  String get achTitleBalance => 'Tajkun';

  @override
  String get achTitleValue => 'Najbolji rezultat';

  @override
  String get achTitleHexes => 'Zemljoposjednik';

  @override
  String get achTitlePlants => 'Industrijalac';

  @override
  String get achTitleMasters => 'Akademija';

  @override
  String get achTitleTantalum => 'Lovac na izotope';

  @override
  String get achTitleDarkMatter => 'Tamna tvar';

  @override
  String get achTitleSurveys => 'Geodet';

  @override
  String get achTitleTrader => 'Trgovac';

  @override
  String get achTitleStorage => 'Skladištar';

  @override
  String get achTitleStreak => 'Vjeran igrač';

  @override
  String get achDescCampus => 'Dosegni razinu Kampusa';

  @override
  String get achDescAge => 'Starost računa';

  @override
  String get achDescBalance => 'Stanje računa';

  @override
  String get achDescValue => 'Vrijednost tvrtke';

  @override
  String get achDescHexes => 'Unajmljeni heksovi';

  @override
  String get achDescPlants => 'Ukupne razine pogona';

  @override
  String get achDescMasters => 'Nadzornici s magisterijem';

  @override
  String get achDescTantalum => 'Proizvedeni tantal-180m';

  @override
  String get achDescDarkMatter => 'Razina istraživanja tamne tvari';

  @override
  String get achDescSurveys => 'Državna istraživanja';

  @override
  String get achDescTrader => 'Trgovanja na tržištu';

  @override
  String get achDescStorage => 'Razina Središnjeg skladišta';

  @override
  String get achDescStreak => 'Niz dnevnih nagrada';

  @override
  String get achLabelCampus => 'Razina Kampusa';

  @override
  String get achLabelAge => 'Dani';

  @override
  String get achLabelBalance => 'Krediti';

  @override
  String get achLabelValue => 'Vrijednost';

  @override
  String get achLabelHexes => 'Heksovi';

  @override
  String get achLabelPlants => 'Razine pogona';

  @override
  String get achLabelMasters => 'Magisteriji';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Razina istraživanja';

  @override
  String get achLabelSurveys => 'Istraživanja';

  @override
  String get achLabelTrader => 'Trgovanja';

  @override
  String get achLabelStorage => 'Razina skladišta';

  @override
  String get achLabelStreak => 'Dani u nizu';

  @override
  String get achTitleQuests => 'Majstor zadataka';

  @override
  String get achDescQuests => 'Dovršeni dnevni zadaci';

  @override
  String get achLabelQuests => 'Zadaci';

  @override
  String get achTitleDeliveries => 'Kurir';

  @override
  String get achDescDeliveries => 'Obavljene dostave';

  @override
  String get achLabelDeliveries => 'Dostave';

  @override
  String get achTitleSupplies => 'Skrbnik';

  @override
  String get achDescSupplies => 'Osoblje opskrbljeno, svaka puna traka';

  @override
  String get achLabelSupplies => 'Napunjene trake';

  @override
  String get achTitleMoves => 'Nomad';

  @override
  String get achDescMoves => 'Preseljenja Kampusa';

  @override
  String get achLabelMoves => 'Preseljenja';

  @override
  String get achTitleBeta => 'Tester zatvorene bete';

  @override
  String get achDescBeta => 'Sudjelovanje u zatvorenom testiranju';

  @override
  String get achTitleCredits => 'Odjavna špica';

  @override
  String get achDescCredits => 'Pregledan popis autora slika';

  @override
  String get achTitleLegal => 'Sitni tisak';

  @override
  String get achDescLegal =>
      'Pročitani uvjeti korištenja i pravila privatnosti';

  @override
  String get achTitlePolyglot => 'Poliglot';

  @override
  String get achDescPolyglot => 'Igra odigrana na svakom jeziku';

  @override
  String get achHiddenLabel => 'Skriveno postignuće';

  @override
  String get achBetaThanks =>
      'Hvala što si igrao u zatvorenom testiranju i pomogao u izgradnji OpenRes!';

  @override
  String get highestLevel => ' (najviša)';

  @override
  String get creditGroupFlags => 'Zastave i ikone aplikacije';

  @override
  String get creditGroupMapData => 'Kartografski podaci';

  @override
  String get publicDomain => 'Javno dobro';

  @override
  String get durExpired => 'isteklo';

  @override
  String durDaysHours(String days, String hours) {
    return '$days dana $hours h';
  }

  @override
  String durDays(String days) {
    return '$days dana';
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
  String get leaseRenewed90 => 'Najam obnovljen: 90 dana';

  @override
  String buyFromSystemAt(String price) {
    return 'Kupi od sustava za $price';
  }

  @override
  String get creditGroupItems => 'Predmeti';

  @override
  String get creditGroupPlants => 'Pogoni';

  @override
  String get creditGroupOperations => 'Djelatnosti';

  @override
  String get creditGroupLand => 'Zemljišta';

  @override
  String get todaysQuests => 'DANAŠNJI ZADACI';

  @override
  String deliveredOfCount(String done, String total) {
    return 'Isporučeno $done od $total';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count nadzornika';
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
      other: '$countString mjesta za obrazovanje',
      one: '1 mjesto za obrazovanje',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Obrazuj jednog za $name';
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
      other: '$countString prikvačenih kartica',
      one: '1 prikvačena kartica',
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
      other: '$countString sekundi',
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
      other: '$countString zakupa istječe za $days dana',
      one: '1 zakup istječe za $days dana',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return 'Odabrano: $count';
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
      other: '$countString heksova',
      one: '1 heks',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount na sat';
  }

  @override
  String get iDontAgree => 'Ne slažem se';

  @override
  String streakAmount(String amount) {
    return ' · Niz: $amount';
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
      other: 'Unajmi $countString novih heksova',
      one: 'Unajmi 1 novi heks',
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
      other: 'Provedi $countString državnih istraživanja',
      one: 'Provedi 1 državno istraživanje',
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
      other: 'Izgradi ili unaprijedi $countString pogona',
      one: 'Izgradi ili unaprijedi 1 pogon',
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
      other: 'Pošalji $countString nadzornika na obrazovanje',
      one: 'Pošalji 1 nadzornika na obrazovanje',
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
      other: 'Obavi $countString trgovina na tržištu',
      one: 'Obavi 1 trgovinu na tržištu',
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
      other: 'Obnovi najam $countString heksova',
      one: 'Obnovi najam 1 heksa',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Posjeti svoj Kampus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodijeli $countString nadzornika heksovima',
      one: 'Dodijeli 1 nadzornika heksu',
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
      other: 'Postavi $countString naloga za kupnju na tržištu',
      one: 'Postavi nalog za kupnju na tržištu',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Provedi istraživanje najmanje 1 km od Kampusa';

  @override
  String get questPlaceCampus => 'Postavi svoj Kampus';

  @override
  String surveysDist(String dist) {
    return 'Istraživanja $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Kampus je dosegnuo razinu $level!';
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
      other: ' i $countString knjiga',
      one: ' i 1 knjiga',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' po $unit';
  }

  @override
  String get restartForLanguage =>
      'Ponovno pokrenite aplikaciju kako bi se primijenila promjena jezika.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
