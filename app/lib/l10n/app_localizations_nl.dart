// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Een hex waarvan de lease afloopt, gaat verloren. Verlengen zet de looptijd terug op 90 dagen.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Een supervisor op een hex verhoogt de productie, en opleiding maakt hem beter. Elk Campusniveau levert 10 extra supervisors op. Voor opleiding zijn boeken en credits nodig; elke stap bouwt voort op de vorige.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Een supervisor laat een hex meer produceren: +25 % zelfs zonder opleiding, tot +200 % met een master. Tik op Toewijzen om automatisch je beste beschikbare supervisor te sturen.';

  @override
  String get above => 'Boven: ';

  @override
  String get account => 'Account';

  @override
  String get achievements => 'Prestaties';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Prestaties: $p1 van $p2';
  }

  @override
  String get active => 'ACTIEF';

  @override
  String get activityLog => 'Activiteitenlog';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Voegt ꞓ$p1 waarde per uur toe';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Voegt op niveau 1 ꞓ$p1 waarde per uur toe';
  }

  @override
  String get all => 'Alles';

  @override
  String get allLevels => 'Alle niveaus';

  @override
  String get allowLocation => 'Locatie toestaan';

  @override
  String get allowPreciseLocation => 'Precieze locatie toestaan';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Bovenaan toont of verbergt de satelliet de onderzoekskleuren, en de zeshoek toont of verbergt hexen en Campussen. Rechts: terug naar je locatie, inzoomen en uitzoomen. Met twee vingers zoomen kan ook.';

  @override
  String get alreadyHere => 'Al hier';

  @override
  String get alwaysPresent => 'Altijd zichtbaar';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 per uur';
  }

  @override
  String get anotherCompany => 'een ander bedrijf';

  @override
  String get appAppearance => 'App-weergave';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple is gekoppeld op een iPhone. Log hier in plaats daarvan in met Google.';

  @override
  String get appoint => 'Toewijzen';

  @override
  String get appointed => 'Toegewezen';

  @override
  String get atTheBestPrice => 'Tegen de beste prijs';

  @override
  String get back => 'Terug';

  @override
  String get backToHexes => 'Terug naar hexen';

  @override
  String get backgroundColour => 'Achtergrondkleur';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Voordat je bouwt zie je de kwaliteit, Waarde / h, bouwprijs en pacht van 90 dagen. $p1';
  }

  @override
  String get beforeYouPlay => 'Voordat je speelt';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Beste prijs $p1$p2: $p3 koopt $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Zwart: volledig zwarte schermen (bespaart batterij op OLED-schermen).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 boeken · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 boeken';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 boeken · $p3 · +$p4 % op een hex';
  }

  @override
  String get bottomBar => 'Onderste balk';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '$qty × $name gekocht';
  }

  @override
  String get build => 'Bouwen';

  @override
  String get buildAPlant => 'Fabriek bouwen';

  @override
  String get buildFailed => 'Bouwen mislukt';

  @override
  String get buildHere => 'Hier bouwen';

  @override
  String get buildYourFirstHex => 'Bouw je eerste hex';

  @override
  String get buildingFailedTheHexIsOut =>
      'Bouwen mislukt: de hex ligt buiten bereik.';

  @override
  String built(Object p1) {
    return '$p1 gebouwd!';
  }

  @override
  String get buyOrder => 'Kooporder';

  @override
  String get byTappingIAgreeYouAccept =>
      'Door op \'Ik ga akkoord\' te tikken, accepteer je de Gebruiksvoorwaarden en het Privacybeleid.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · Campusniveau $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Niveau $lv';
  }

  @override
  String get campusLevels => 'Campusniveaus';

  @override
  String get campusMoveStarted24Hours => 'Campusverhuizing gestart: 24 uur';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus verhuist hierheen';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus geplaatst. Welkom bij OpenRes!';

  @override
  String get cancel => 'Annuleren';

  @override
  String get cancelFullRefund => 'Annuleren, volledige terugbetaling';

  @override
  String get cancelLease => 'Lease opzeggen?';

  @override
  String get cancelLease2 => 'Lease opzeggen';

  @override
  String get cancelMove => 'Verplaatsing annuleren';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Geannuleerd: $p1 boeken en $p2 teruggekregen';
  }

  @override
  String get centralStorage => 'Centraal magazijn';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'De Centrale opslag is leeg.\nBouw hexen op de kaart om grondstoffen te produceren.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Centrale opslag niveau $p1';
  }

  @override
  String get changeCompanyName => 'Bedrijfsnaam wijzigen';

  @override
  String get changeName => 'Naam wijzigen';

  @override
  String get cheatingNotAllowed => 'Valsspelen verboden';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Controleer je internetverbinding en probeer het opnieuw.';

  @override
  String get choosePlace => 'Locatie kiezen';

  @override
  String get claim => 'Ophalen';

  @override
  String get claimOnceADayTheReward2 =>
      'Claim één keer per dag. De beloning stijgt op dag 7, 14 en 30, met een bonus op elke 7e en 30e dag. Eén gemiste dag wordt vergeven; twee achter elkaar beginnen de reeks opnieuw op dag 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Claim elke dag je beloning om je reeks voort te zetten: deze groeit, met een bonus op elke 7e en 30e dag. Eén gemiste dag mag, twee zetten de reeks terug. Daaronder staan dagelijks 3 opdrachten; elk levert na voltooiing iets op en één is altijd snel.';

  @override
  String get claimTodaySReward => 'Beloning van vandaag ophalen';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Klok-, batterij- en meldingspictogrammen. Veeg vanaf de bovenrand omlaag om ze te zien.';

  @override
  String get close => 'Sluiten';

  @override
  String get colorPalette => 'Kleurenpalet';

  @override
  String get colorsMapPanelsFullScreen =>
      'Kleuren · kaartpanelen · volledig scherm';

  @override
  String get comeWithin200MOnceA2 =>
      'Kom één keer per week binnen 200 m van je Campus. Elke gemiste week verlaagt de totale productie met 10 % (nooit minder dan 30 %).';

  @override
  String get comingSoon => 'Binnenkort beschikbaar!';

  @override
  String get companies => 'Bedrijven';

  @override
  String get companiesThatBuildWithin30S =>
      'Bedrijven die binnen 30 s van elkaar bouwen, delen een hex.';

  @override
  String get company => 'Bedrijf';

  @override
  String get companyName => 'Bedrijfsnaam';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Bedrijfsnaam, Campusniveau en credits';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Bedrijfsnaam · gekoppelde accounts · verwijderen';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get connected => 'Verbonden';

  @override
  String get connectedAccounts => 'Gekoppelde accounts';

  @override
  String get connectedTapToUnlink => 'Verbonden. Tik om te ontkoppelen.';

  @override
  String get copied => 'Gekopieerd';

  @override
  String get couldNotCancel => 'Annuleren mislukt. Probeer opnieuw.';

  @override
  String get couldNotClaim => 'Kon niet claimen';

  @override
  String get couldNotClaimTheRewardTry =>
      'Beloning claimen mislukt. Probeer opnieuw.';

  @override
  String get couldNotDoThatCheckYour =>
      'Actie mislukt. Controleer je verbinding en probeer opnieuw.';

  @override
  String get couldNotGetYourLocation => 'Je locatie kon niet worden bepaald';

  @override
  String get couldNotLoad => 'Laden mislukt';

  @override
  String get couldNotLoadThePrices => 'Prijzen konden niet worden geladen';

  @override
  String get couldNotLoadYourPlants =>
      'Je fabrieken konden niet worden geladen.';

  @override
  String get couldNotMoveItTryAgain => 'Verplaatsen mislukt. Probeer opnieuw.';

  @override
  String get couldNotPlaceIt => 'Plaatsen mislukt';

  @override
  String get couldNotReachTheServer => 'Server niet bereikbaar.';

  @override
  String get couldNotRenew => 'Verlengen mislukt';

  @override
  String get couldNotSell => 'Verkopen mislukt';

  @override
  String get couldNotSendTheReport => 'Melding kon niet worden verzonden';

  @override
  String get couldNotShipTheGoodsTry =>
      'Goederen verzenden mislukt. Probeer opnieuw.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Bevoorraden mislukt. Probeer opnieuw.';

  @override
  String get country => 'Land';

  @override
  String get create => 'Aanmaken';

  @override
  String get credits => 'Credits';

  @override
  String get currentPassword => 'Huidig wachtwoord';

  @override
  String dLeft(Object p1) {
    return 'Nog $p1 d';
  }

  @override
  String get dailyReward => 'Dagelijkse beloning';

  @override
  String get darkMatter => 'Donkere materie';

  @override
  String get darker => 'Donkerder';

  @override
  String day(Object p1) {
    return 'Dag $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Dag $p1: ꞓ$p2 toegevoegd';
  }

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String deliver(Object p1, Object p2) {
    return 'Lever $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Geleverd: $amount';
  }

  @override
  String get deliveryQuests => 'BEZORGOPDRACHTEN';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Leveringsopdrachten openen op Campusniveau $p1';
  }

  @override
  String get display => 'Weergave';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Sleep de kaart totdat het dradenkruis op een goede plek binnen de cirkel om je heen staat. Deze knop wordt actief zodra de hex binnen bereik ligt: tik erop.';

  @override
  String get dueNow => 'Nu verschuldigd';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Elk type kan worden uitgeschakeld en per dag worden beperkt (of Onbeperkt).';

  @override
  String get editMyOrder => 'Mijn order bewerken';

  @override
  String get educationLabel => 'Opleiding';

  @override
  String get educationQueue => 'Opleidingswachtrij';

  @override
  String get efficiency => 'Efficiëntie';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % efficiëntie';
  }

  @override
  String get empty => 'Leeg';

  @override
  String get enableNotifications => 'Meldingen inschakelen';

  @override
  String get enterCompanyName => 'Voer je bedrijfsnaam in';

  @override
  String get enterPassword => 'Voer een wachtwoord in';

  @override
  String errorWith(Object error) {
    return 'Fout: $error';
  }

  @override
  String get eventTypes => 'Gebeurtenistypen';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Elk Campusniveau levert 10 supervisors op. Stuur er één met je boeken naar een cursus: tik op Opleiden. Hogere stappen geven een grotere bonus. Een supervisor in opleiding blijft op zijn hex werken met het oude niveau en krijgt na afloop de nieuwe bonus. Toewijzen kiest altijd de beste beschikbare supervisor; haal hem daarom terug en wijs een pas opgeleide opnieuw toe.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Iedereen heeft de hoogste opleiding.';

  @override
  String get everyoneQueued =>
      'Iedereen die opgeleid kan worden staat al in de wachtrij';

  @override
  String get everythingACompanyMakesInAn =>
      'Alles wat een bedrijf in één uur produceert (hexen en fabrieken), gewaardeerd tegen marktprijzen.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Hier staat alles wat je pacht. Een pacht duurt 90 dagen: verleng op tijd, anders verlies je de hex. Nieuwe hexen zijn aanvankelijk goedkoop en bereiken de volledige prijs op Campusniveau 10, dus bouw er vroeg veel.\n\nEen supervisor verhoogt de productie: +25 % zonder opleiding tot +200 % met een master. Tik op je suikerbieten om er één toe te wijzen.';

  @override
  String get findAPictureOrAuthor => 'Afbeelding of maker zoeken';

  @override
  String get findAnItem => 'Item zoeken';

  @override
  String get findTheBestSpot => 'Vind de beste plek';

  @override
  String get findingYou => 'Je locatie wordt gezocht';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Voltooid. Morgen verschijnt een nieuwe opdracht.';

  @override
  String get firstChangeFreeThenCredits =>
      'Eerste wijziging gratis, daarna credits';

  @override
  String get firstNameChangeFree => 'Je eerste naamswijziging is gratis.';

  @override
  String get frameRateGps => 'Framesnelheid · GPS';

  @override
  String get freePlace => 'Vrije plek';

  @override
  String get freeStartATrainingOnThe =>
      'Vrij: begin een opleiding op de Campuspagina';

  @override
  String get full => 'Vol';

  @override
  String get fullGame => 'Volledige game';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Houd tot $full hexen in plaats van $free en laat je campus voorbij niveau 5 groeien tot niveau 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Ontgrendelen voor $price';
  }

  @override
  String get fullGameFreeCode =>
      'Kun je nu niet betalen? Schrijf ons op support@vrabac.eu en we sturen je een gratis code voor de winkel.';

  @override
  String get fullGamePending =>
      'De betaling is nog niet klaar. De game ontgrendelt zodra die klaar is.';

  @override
  String get fullGameRestore => 'Aankoop herstellen';

  @override
  String get fullGameSupport =>
      'Ontwikkeling en onderhoud van de game kosten geld. Steun de game en ontgrendel de volledige game: deze ene aankoop houdt ons draaiende. Bedankt!';

  @override
  String get fullGameThanks =>
      'Je hebt de volledige game. Bedankt dat je OpenRes steunt!';

  @override
  String get fullGameUnavailable =>
      'De winkel is nu niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get fullScreen => 'Volledig scherm';

  @override
  String get game => 'Spel';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Goederen komen uit de Centrale opslag. Geschikte goederen vullen de behoeftenbalk op basis van hun waarde; wat niet past blijft in de opslag.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Er is een GPS-emulator of locatievervalser gedetecteerd.\n\nSchakel deze uit om het spel opnieuw te openen.';

  @override
  String get gpsRefreshInterval => 'GPS-verversingsinterval';

  @override
  String get grossProfitH => 'Brutowinst / h';

  @override
  String get hexesLeased => 'Gehuurde hexen';

  @override
  String hLeft(Object p1) {
    return 'Nog $p1 u';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 u $p2 min';
  }

  @override
  String get heatmap => 'Heatmap';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Hier koop je wat je nodig hebt en verkoop je wat je maakt. Kopen is belastingvrij; verkopers betalen 5 tot 25 % verkoopbelasting, het minst voor goederen die weinig bedrijven produceren. Je kunt ook kooporders plaatsen, zodat andere bedrijven aan jou verkopen.\n\nSupervisors leren met boeken. Tik op Boeken om er te kopen.';

  @override
  String get hexNotFound => 'Hex niet gevonden';

  @override
  String get hexes => 'Hexen';

  @override
  String get hexesAndCampuses => 'Hexen en campussen';

  @override
  String get hexesOnThisSpot => 'Hexen op deze plek';

  @override
  String get hidden => 'Verborgen';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Verborgen: je credits staan midden tussen de kaartknoppen';

  @override
  String get hideBalance => 'Saldo verbergen';

  @override
  String get hideNavigationBar => 'Navigatiebalk verbergen';

  @override
  String get hideStatusBar => 'Statusbalk verbergen';

  @override
  String get hold5SToDelete => 'Houd 5 s ingedrukt om te verwijderen';

  @override
  String get holdToSelect => 'Ingedrukt houden om te selecteren';

  @override
  String get howOftenThePhoneReadsYour =>
      'Hoe vaak je telefoon je locatie bepaalt (GPS, wifi, zendmasten en bewegingssensoren samen, zoals Google Maps). 1 s is het nauwkeurigst en kost de meeste batterij; langere intervallen besparen energie, terwijl de stip tussendoor soepel blijft bewegen. Er wordt geen GPS gebruikt als de app op de achtergrond draait. Schakel Google-locatienauwkeurigheid en wifi-scannen in voor het beste resultaat.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Hoe transparant de panelen boven de kaart zijn (onderzoeksknoppen, grondstofkiezer, bovenbalk). Bij 100 % zien de panelen er precies zo uit als de onderste navigatiebalk.';

  @override
  String get howSupervisorsWork => 'Hoe supervisors werken';

  @override
  String get iAgree => 'Ik ga akkoord';

  @override
  String get iconSymbolColour => 'Kleur van pictogrammen en symbolen';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Pictogrammen, knoppen, schuifregelaars en markeringen.';

  @override
  String get idle => 'INACTIEF';

  @override
  String get imageCredits => 'Afbeeldingscredits';

  @override
  String inH(Object p1) {
    return 'Over $p1 u';
  }

  @override
  String get inResearch => 'In onderzoek';

  @override
  String get inTheAppSSettingsOpen =>
      'Open in de appinstellingen Machtigingen, Locatie, kies Alleen toestaan tijdens gebruik en schakel Nauwkeurige locatie gebruiken in.';

  @override
  String get inTraining => 'In opleiding';

  @override
  String inTraining2(Object p1) {
    return 'In opleiding · $p1';
  }

  @override
  String get interface => 'Interface';

  @override
  String get intlWaters => 'Internationale wateren';

  @override
  String get isItWorthIt => 'Is het de moeite waard?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item van een ander bedrijf';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op van een ander bedrijf';
  }

  @override
  String get keepIt => 'Behouden';

  @override
  String get kwhMakingH => 'kWh opgewekt / h';

  @override
  String get kwhUsingH => 'kWh verbruikt / h';

  @override
  String get language => 'Taal';

  @override
  String get languageDevice => 'Apparaattaal';

  @override
  String get later => 'Later';

  @override
  String get laterWithABiggerCampus => 'Later, met een grotere Campus';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Pacht verloopt over: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Pacht 90 dagen, verlengen';

  @override
  String level(Object p1) {
    return 'Niveau $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Niveau $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Niv. $level';
  }

  @override
  String get lighter => 'Lichter';

  @override
  String get linkAppleAccount => 'Koppel je Apple-account op een iPhone';

  @override
  String get linkCopied => 'Link gekopieerd';

  @override
  String get linkGoogleAccount => 'Koppel je Google-account';

  @override
  String get linkedYouCanSignInWith =>
      'Gekoppeld: je kunt nu met dit account inloggen.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Koppelen mislukt. Probeer het opnieuw.';

  @override
  String get location => 'Locatie';

  @override
  String get logABuyer => 'een koper';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '$qty $name gekocht voor $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '$qty $name gekocht van $seller voor $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Een $name-hex gebouwd (kwaliteit $quality) voor $cost';
  }

  @override
  String get logCampusMove => 'Verplaatsing van Campus gestart';

  @override
  String get logCampusMoveCancelled => 'Verplaatsing van Campus geannuleerd';

  @override
  String get logCampusMoved => 'Campus verplaatst';

  @override
  String get logCampusPlaced => 'Campus geplaatst';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus naar niveau $level verbeterd voor $cost';
  }

  @override
  String get logCampusVisit => 'Campus bezocht';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Dagelijkse beloning, dag $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Donkere-materieonderzoek niveau $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Een supervisor is begonnen aan $step ($cost, $books boeken)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Een $name-hex opgegeven ($refund terug)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '$n hexes opgegeven ($refund terug)';
  }

  @override
  String get logIn => 'Inloggen';

  @override
  String get logOut => 'Uitloggen';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '$name gebouwd voor $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name naar niveau $level verbeterd voor $cost';
  }

  @override
  String logRename(Object name) {
    return 'Bedrijf hernoemd naar $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Huur van een $name-hex verlengd voor $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '$n huurcontracten verlengd voor $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '$qty$unit $name verkocht voor $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '$qty $name verkocht aan $buyer voor $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Centrale opslag naar niveau $level verbeterd voor $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Overheidsverkenning, $radius m, voor $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Hex veranderd naar $name (kwaliteit $quality) voor $cost';
  }

  @override
  String get logToday => 'Vandaag';

  @override
  String get logYesterday => 'Gisteren';

  @override
  String get look => 'Uiterlijk';

  @override
  String lv(Object p1) {
    return 'Niv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Maak goederen in je fabrieken of koop ze op de Markt en verstuur ze vanuit de Centrale opslag. Een levering betaalt 10 tot 50 % meer dan de goederen waard zijn. Na een afgeronde opdracht verschijnt de volgende dag een nieuwe.';

  @override
  String get makesHour => 'Productie / uur';

  @override
  String get mapBehindTheStatusBar => 'Kaart achter de statusbalk';

  @override
  String get mapPanels => 'Kaartpanelen';

  @override
  String get market => 'Markt';

  @override
  String get marketAboveAsk => 'Boven de ASK-prijs van het systeem.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorisatie: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorisatie:';

  @override
  String get marketBackToMarket => 'Terug naar de Markt';

  @override
  String get marketBelowBid => 'Onder de BID-prijs van het systeem.';

  @override
  String get marketBuyFromSystem => 'Kopen van het systeem';

  @override
  String get marketBuyOrderPlaced => 'Kooporder geplaatst';

  @override
  String get marketBuyOrderUpdated => 'Kooporder bijgewerkt';

  @override
  String get marketBuyOrders => 'Kooporders';

  @override
  String get marketEditBuyOrder => 'Kooporder bewerken';

  @override
  String get marketEscrowNote =>
      'De autorisatie reserveert dit bedrag om de marktorder uit te voeren, net als een waarborgsom. Niet uitgevoerde hoeveelheden worden bij annulering of na 2 dagen terugbetaald. Een prijswijziging zet de order achter oudere orders met dezelfde prijs.';

  @override
  String get marketNoBuyOrders => 'Nog geen kooporders van spelers.';

  @override
  String get marketNoneInStorage => 'Niets op voorraad';

  @override
  String get marketNoneToSell => 'Je hebt niets om te verkopen.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Niet genoeg credits of ruimte in het Centrale magazijn.';

  @override
  String get marketNothingToSell => 'Niets te verkopen';

  @override
  String get marketOrderCancelled => 'Order geannuleerd, credits teruggestort';

  @override
  String get marketOrderFailed => 'De order is mislukt. Probeer het opnieuw.';

  @override
  String get marketPlaceBuyOrder => 'Kooporder plaatsen';

  @override
  String get marketPlayerPays => 'een speler betaalt';

  @override
  String get marketPricePerUnit => 'Prijs per eenheid';

  @override
  String marketQuantity(Object qty) {
    return 'Hoeveelheid: $qty';
  }

  @override
  String get marketSalesTax => 'Verkoopbelasting';

  @override
  String marketSellUpTo(Object amount) {
    return 'Verkopen · tot $amount';
  }

  @override
  String get marketSellingFills =>
      'Verkopen vult eerst de beste orders, daarna het systeem. De verkoper betaalt verkoopbelasting; kopen is belastingvrij. Bij gelijke prijzen gaat de oudste order voor.';

  @override
  String get marketSortAtoZ => 'A tot Z';

  @override
  String get marketSortLowestTax => 'Laagste belasting';

  @override
  String get marketSortYouOwn => 'In bezit';

  @override
  String get marketSystemPays => 'het systeem betaalt';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Verkopers betalen $minPct tot $maxPct % verkoopbelasting, het minst voor items die weinig bedrijven maken. Kopen is belastingvrij.';
  }

  @override
  String get marketTaxShort => 'belasting';

  @override
  String get marketTheSystem => 'Het systeem';

  @override
  String get marketTutBuyBody =>
      'Het systeem verkoopt altijd voor deze prijs en kopen is belastingvrij. Tik hier en koop de 10 boeken die je eerste Cursus nodig heeft.';

  @override
  String marketYouHave(Object amount) {
    return 'Je hebt $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Je hebt $owned · ruimte voor $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Je kooporder: $qty tegen $price';
  }

  @override
  String get marketYourBuyOrders => 'Je kooporders';

  @override
  String get masterOnOffForAllGame => 'Hoofdschakelaar voor alle spelmeldingen';

  @override
  String maximumHelper(Object max) {
    return 'Maximum: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Lid sinds $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Nog $p1 min';
  }

  @override
  String get more => 'Meer';

  @override
  String get moreOverflow => 'Meer / overloop';

  @override
  String moreWaiting(Object p1) {
    return 'Nog $p1 in de wachtrij';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % meer met $p2';
  }

  @override
  String get mostEverMade => 'Hoogste productie ooit';

  @override
  String get moveHere => 'Hierheen verplaatsen';

  @override
  String get moveYourCampus => 'Je Campus verplaatsen';

  @override
  String get moveYourCampusHere => 'Campus hierheen verplaatsen?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Verplaatst over $p1. Tot die tijd staan je fabrieken stil.';
  }

  @override
  String get myCountry => 'Mijn land';

  @override
  String get myLocation => 'Mijn locatie';

  @override
  String get nameMustBe20CharactersOr =>
      'De naam mag maximaal 20 tekens bevatten';

  @override
  String get nameYourCompany => 'Geef je bedrijf een naam';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Vereist $p1 boeken, je hebt er $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Vereist $amount';
  }

  @override
  String get netProfitH => 'Nettowinst / h';

  @override
  String get newCompanyName => 'Nieuwe bedrijfsnaam';

  @override
  String get next => 'Volgende';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Volgende bonus op dag $p1';
  }

  @override
  String get nextLevel => 'Volgend niveau';

  @override
  String noAtThisSpot(Object p1) {
    return 'Geen $p1 op deze plek.';
  }

  @override
  String get noCampusYet => 'Nog geen Campus';

  @override
  String get noFpsLimit => 'Geen FPS-limiet';

  @override
  String get noHexesLeftHere => 'Hier zijn geen vrije hexen meer.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Nog geen hexen. Voer een verkenning uit op de kaart en bouw waar de kleuren warmer zijn.';

  @override
  String get noLocationYet => 'Nog geen locatie';

  @override
  String get noOneHasMadeAnyYet =>
      'Niemand heeft er nog een gemaakt. Wees de eerste.';

  @override
  String get noPriceData => 'Geen prijsgegevens';

  @override
  String get noQuestsRightNow => 'Nu geen opdrachten';

  @override
  String get noSupervisor => 'Geen supervisor';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Geen vastgezette tabbladen: alles staat onder Meer';

  @override
  String get notAvailable => 'N.v.t.';

  @override
  String get notEnoughCredits => 'Niet genoeg credits';

  @override
  String get notEnoughCreditsYet => 'Nog niet genoeg credits';

  @override
  String get notEnoughYet => 'Nog niet genoeg';

  @override
  String get notForSaleForDarkMatter =>
      'Niet te koop: voor onderzoek naar donkere materie';

  @override
  String get notNow => 'Nu niet';

  @override
  String get nothingFound => 'Niets gevonden';

  @override
  String get nothingYet => 'Nog niets';

  @override
  String get notifications => 'Meldingen';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Nu +$p1 % · je hebt $p2 van $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 van $p2 voltooid';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 van $p2 in opslag · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 van $p2 sterren';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 van $p2 eenheden ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Eenmaal per maand, net als het plaatsen van een hex: binnen 100 m van je locatie. Duurt 24 uur.';

  @override
  String get oneLevel => '1 niveau';

  @override
  String get onePlaceInClass => 'één extra opleidingsplek';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Eén supervisor volgt opleiding, de anderen wachten; op hogere Campusniveaus komen meer plekken vrij. Sleep wachtenden om de volgorde te wijzigen en annuleer er één om alles terug te krijgen. Tik hier om jouw lijst te bekijken.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Eén supervisor wordt opgeleid, de anderen wachten; hogere Campusniveaus geven extra plekken. Sleep om te sorteren; annuleren van een wachtende geeft alles terug. Een lopende opleiding kan niet worden geannuleerd.';

  @override
  String get onlyLettersAllowed =>
      'Alleen letters, cijfers, spaties en . , [ ] ( ) - toegestaan';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Dekking';

  @override
  String get opacityPalette => 'Dekking · palet';

  @override
  String get openAppSettings => 'App-instellingen openen';

  @override
  String get openLocationSettings => 'Locatie-instellingen openen';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes speelt zich af op een echte kaart en gebruikt je locatie zolang de app open is: om je omgeving te tonen en afstanden te controleren bij onderzoek, bouwen of het bezoeken van je Campus.\n\nJe positie wordt alleen bij die acties naar de spelserver gestuurd. Ze wordt nooit gebruikt voor advertenties of verkocht en wordt niet verzameld wanneer de app gesloten is. Andere spelers zien alleen de hexen en Campussen die je plaatst, niet waar je bent.\n\nMeer in Meer › Privacybeleid.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes wordt op de echte kaart gespeeld, dus de locatie van je telefoon moet aanstaan.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes gebruikt de echte kaart en heeft je exacte locatie nodig zolang de app open is.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes heeft je exacte locatie nodig: hexen en onderzoeken hangen af van waar je echt staat. Een geschatte locatie kan kilometers afwijken.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Beschikbaar op Campusniveau $p1';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap-bijdragers';

  @override
  String get other => 'Overig';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % van +$p2 % efficiëntie';
  }

  @override
  String get overall => 'Totaal';

  @override
  String get password => 'Wachtwoord';

  @override
  String get perDay => 'Per dag: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 per eenheid$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 per eenheid incl. $p2% belasting';
  }

  @override
  String get performance => 'Prestaties';

  @override
  String get pinToBar => 'Vastmaken aan balk';

  @override
  String get pinnedTabsDragToReorder =>
      'Vastgemaakte tabbladen (sleep om te ordenen)';

  @override
  String get placeHere => 'Hier plaatsen';

  @override
  String get placeIt => 'Plaatsen';

  @override
  String get placeOrder => 'Order plaatsen';

  @override
  String get placeYourCampus => 'Plaats je Campus';

  @override
  String get placeYourCampusHere => 'Je Campus hier plaatsen?';

  @override
  String get placeYourCampusOnTheMap =>
      'Plaats eerst je Campus op de kaart: de fabrieken worden erin gebouwd.';

  @override
  String get plants => 'Fabrieken';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Fabrieken staan binnen je Campus en zetten grondstoffen om in waardevollere goederen, zoals hout in planken en daarna meubels. Ze hebben grondstoffen en elektriciteit in Opslag nodig. Wek stroom op met zonnevelden, windparken of centrales.';

  @override
  String get playGamesFailed =>
      'Inloggen via Play Games is mislukt. Gebruik Inloggen met Google.';

  @override
  String get player => 'Speler';

  @override
  String get playersPaidDailyAverageDashed =>
      'Betalende spelers (daggemiddelde, stippellijn)';

  @override
  String get pleaseTryAgain => 'Probeer het opnieuw.';

  @override
  String get powerSupply => 'Stroomvoorziening';

  @override
  String get powerSupplyInfo =>
      'Het percentage laat zien hoeveel van de stroom die je draaiende fabrieken nodig hebben nu wordt gemaakt: 0 % geen stroom, 100 % precies genoeg, meer dan 100 % meer dan nodig. Rood tot 50 %, oranje tot 75 %, daarboven groen.';

  @override
  String get priceHistory => 'Prijsgeschiedenis';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get production => 'Productie';

  @override
  String get productionLabel => 'Productie';

  @override
  String get profileSettingsOverflow => 'Profiel, instellingen en meer opties';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 van $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Volledige game kopen';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Gebruik Tantaal-180m voor onderzoek: elk niveau verhoogt alle productie van je bedrijf permanent met 1 %.';

  @override
  String get quality => 'Kwaliteit';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · kwaliteit $p2 %';
  }

  @override
  String get qualityIsLow =>
      'De kwaliteit is laag. Controleer de verkenning: warmere kleuren zijn beter.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Kwaliteit $quality % · $lease';
  }

  @override
  String get quantity => 'Hoeveelheid';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Opdrachten zijn extra: elk betaalt na afronding en er is altijd één snelle. Ze eindigen om middernacht (UTC) en dagelijks verschijnen nieuwe. Ze hebben geen invloed op je reeks.';

  @override
  String get queue => 'Wachtrij:';

  @override
  String radiusM(Object p1) {
    return 'Straal: $p1 m';
  }

  @override
  String get rank => 'Rang';

  @override
  String get rankedByCampusLevel => 'Gesorteerd op Campusniveau.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Bereik Campusniveau $p1 om te zien wat volgt';
  }

  @override
  String get recall => 'Terugroepen';

  @override
  String get removeFromBar => 'Losmaken van balk';

  @override
  String get removeThisCompanyAndAllIts =>
      'Verwijder dit bedrijf en alle gegevens';

  @override
  String renew(Object p1) {
    return 'Verleng $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Verleng voor ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Verleng: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Alles verlengen $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Alles verlengen: een pacht kan worden verlengd vanaf één dag na aanleg of vorige verlenging (opnieuw over $p1 u).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Verlengbaar over $p1 u';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Verlengen zet de looptijd terug op 90 dagen. De prijs stijgt met gebruikte dagen en is maximaal vanaf dag 30: vlak voor afloop levert dezelfde prijs meer dagen op.';

  @override
  String get report => 'Melden';

  @override
  String get reportThisCompany => 'Dit bedrijf melden';

  @override
  String get research => 'Onderzoek';

  @override
  String get resetToDefault => 'Standaardinstellingen herstellen';

  @override
  String get resetToDefault2 => 'Standaardinstellingen herstellen';

  @override
  String get resources => 'Grondstoffen';

  @override
  String get resourcesLabel => 'Grondstoffen';

  @override
  String get restorePurchases => 'Aankopen herstellen';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String rewardAmount(Object amount) {
    return 'Beloning: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Totale ruimte voor $p1 eenheden. Elektriciteit telt per kWh.';
  }

  @override
  String get salesTax => 'verkoopbelasting';

  @override
  String get save => 'Opslaan';

  @override
  String get score => 'Score';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Score: waarde van je bedrijf (credits, opslag en alles wat gebouwd is).';

  @override
  String get seeTheFirstStepsAgain => 'Eerste stappen opnieuw bekijken';

  @override
  String get seeThroughTabBarOnThe => 'Doorzichtige tabbalk op de kaart';

  @override
  String get sell => 'Verkopen';

  @override
  String sellItem(Object item) {
    return 'Verkoop $item';
  }

  @override
  String get settings => 'Instellingen';

  @override
  String get ship => 'Verzenden';

  @override
  String get showOlder => 'Oudere tonen';

  @override
  String get signInWithGoogle => 'Inloggen met Google';

  @override
  String get signInWithPlayGames => 'Inloggen met Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Log in met je Google-account om te spelen. Nieuw hier? Daarna kies je een bedrijfsnaam.';

  @override
  String get skipTutorial => 'Tutorial overslaan';

  @override
  String get slideToInvest => 'Schuif om te investeren';

  @override
  String get slideToSurveyTheLandAround =>
      'Schuif om het terrein rond het dradenkruis te onderzoeken. De kaart kleurt in: warmere kleuren betekenen betere suikerbieten. Sleep de kaart om rond te kijken.';

  @override
  String get slideToUpgrade => 'Schuif om te upgraden';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Verkocht voor ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '$qty × $name verkocht';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Er is iets misgegaan. Tik om opnieuw te laden.';

  @override
  String get sortLease => 'Pacht';

  @override
  String get sortOutput => 'Productie';

  @override
  String get sortQuality => 'Kwaliteit';

  @override
  String get staffSupplies => 'Personeelsbenodigdheden';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Goed verzorgde medewerkers zorgen voor meer productie: +$p1 % voor elke behoefte waarin je voorziet. Een volle balk gaat $p2 dagen mee en de volledige bonus geldt zolang hij minstens halfvol is. Nieuwe behoeften komen vrij als je Campus groeit.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name op niveau $level';
  }

  @override
  String get standby => 'STAND-BY';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 blijft in opslag';
  }

  @override
  String get storage => 'Opslag';

  @override
  String get storageIsFullHexesAndPlants =>
      'Opslag vol: hexen en fabrieken voegen niets meer toe';

  @override
  String get strong => 'Sterk';

  @override
  String get subtle => 'Subtiel';

  @override
  String get sugarBeet => 'Suikerbiet';

  @override
  String get supervisor => 'Supervisor';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Supervisor: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Supervisors';

  @override
  String supervisorsAppointed(Object p1) {
    return 'supervisors / $p1 toegewezen';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Bevoorraad: $p1 $p2';
  }

  @override
  String get supplies => 'Voorraden';

  @override
  String get supply => 'Bevoorrading';

  @override
  String supplyQty(Object qty) {
    return 'Bevoorraad $qty';
  }

  @override
  String get surveyFailed => 'Onderzoek mislukt';

  @override
  String get surveyHeatmap => 'Verkenningsheatmap';

  @override
  String get surveyHere => 'Hier verkennen';

  @override
  String get surveySettings => 'Verkenningsinstellingen';

  @override
  String surveyTax(Object p1) {
    return 'Onderzoeksbelasting: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Onderzoeken worden uitgevoerd door de overheid. Die kijkt hoe ver je bedrijf is en staat grotere onderzoeken toe naarmate je groeit; vreemd genoeg kijkt ze daarvoor naar je Campus.';

  @override
  String get switchProduct => 'Product wisselen';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Product wisselen (kost één leaseverlenging)';

  @override
  String get switchedOffSwitchItOnTo => 'Uitgeschakeld. Zet aan om te werken.';

  @override
  String get system => 'Systeem';

  @override
  String get systemBuysAtBid => 'Systeem koopt tegen (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Systeemprijs $p1$p2 (geen hogere kooporders)';
  }

  @override
  String get systemSellsAtAsk => 'Het systeem verkoopt tegen (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 letters, cijfers, spaties en . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Doorgaan';

  @override
  String get tRequired => 'Verplicht';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Campus';

  @override
  String get tabCompany => 'Bedrijf';

  @override
  String get tabCountries => 'Landen';

  @override
  String get tabHexes => 'Hexen';

  @override
  String get tabLeaderboard => 'Ranglijst';

  @override
  String get tabMap => 'Kaart';

  @override
  String get tabMarket => 'Markt';

  @override
  String get tabProduction => 'Productie';

  @override
  String get tabRewards => 'Beloningen';

  @override
  String get tabStorage => 'Opslag';

  @override
  String get tabTantalum => 'Tantaal';

  @override
  String get tantalum => 'Tantaal';

  @override
  String get tantalum180m => 'Tantaal-180m';

  @override
  String get tantalumRank => 'Tantaalrang';

  @override
  String get tapTheTopBarToOpen => 'Tik op de bovenbalk om Bedrijf te openen';

  @override
  String get termsOfUse => 'Gebruiksvoorwaarden';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Tekstkleur';

  @override
  String get thankYouAModeratorWillLook =>
      'Bedankt. Een moderator zal dit bekijken.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'De Campusafbeeldingen en kleine pictogrammen zijn voor dit spel getekend. De overige afbeeldingen zijn foto\'s onder de onderstaande licenties (bijgesneden en verkleind). Tik op een afbeelding om de bronlink te kopiëren.';

  @override
  String get theEducationQueue => 'Opleidingswachtrij';

  @override
  String get theGesturePillOrTheBack =>
      'De gebarenbalk of de terug-/homeknoppen. Veeg vanaf de onderrand omhoog om ze te gebruiken.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'De hex wordt verwijderd en de plek komt vrij. Je krijgt 30 % van de resterende pacht terug: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'De hex ligt $p1 m verderop: bouw binnen 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'De hexen komen vrij en iedereen kan er bouwen. Je krijgt ꞓ$p1 terug (30 % van de resterende pachtwaarde).';
  }

  @override
  String get theLast7DaysTapA =>
      'De afgelopen 7 dagen. Tik op een plek om deze op de kaart te zien.';

  @override
  String get theMapButtons => 'Kaartknoppen';

  @override
  String get theMapShowsUnderTheBottom =>
      'De kaart loopt door achter de onderste tabbladen; andere pagina\'s hebben hun eigen achtergrond';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Op het tabblad Meer staan alle andere pagina\'s en Instellingen. In Instellingen kun je favoriete tabbladen aan de onderbalk vastmaken. Je kunt deze uitleg altijd opnieuw bekijken via Meer › Instellingen › Spel › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Het bedrijf dat het meest heeft gemaakt. De tantaalranglijst vergelijkt wat bedrijven in onderzoek hebben gestoken.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'De totale scores van alle bedrijven in één land bij elkaar opgeteld.';

  @override
  String get theQueueIsFullWaitFor => 'De wachtrij is vol: wacht op een plek';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'De zeldzaamste natuurlijke isotoop die we kennen: niemand heeft hem ooit zien vervallen. Je isotopenlaboratorium maakt hem van tantaal en supercomputers. Hij is niet te verkopen, alleen te maken en te investeren in onderzoek naar donkere materie op de Campus. Elk niveau verhoogt de totale productie blijvend met 1 %. Het onderzoek opent wanneer alle 500 supervisors een master hebben (Campusniveau 50).';

  @override
  String get theRealWorldIsYourMap =>
      'De echte wereld is je kaart. Je leidt een bedrijf: vind goede grond, pacht hexen en verkoop hun producten.\n\nJe kunt deze uitleg altijd opnieuw bekijken via Meer › Instellingen › Spel › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Schuif daarna om te bouwen.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Deze versie bevat geen afbeeldingen van derden.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Deze wijziging kost ꞓ$p1 (je hebt ꞓ$p2). Elke volgende wijziging kost ꞓ$p3 extra.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Dit produceren je hexen. In het begin zijn het suikerbieten: die groeien bijna overal goed en elk bedrijf kan ze gebruiken. Later kies je hier andere grondstoffen en daarnaast andere categorieën.';

  @override
  String get thisNeedsPreciseLocation =>
      'Hiervoor is een nauwkeurige locatie nodig';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Om dit te bereiken: ꞓ$p1$p2, Centrale opslag niveau $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'De beloning van vandaag is binnen. Kom morgen terug.';

  @override
  String get todayYouGet => 'Vandaag krijg je';

  @override
  String get tooFar => 'Te ver weg';

  @override
  String get topBar => 'Bovenbalk';

  @override
  String topUpdates(Object top) {
    return 'Top $top · elke 5 minuten bijgewerkt';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · elke 5 minuten bijgewerkt';
  }

  @override
  String get train => 'Opleiden';

  @override
  String get trainASupervisor => 'Supervisor opleiden';

  @override
  String trainingFor(Object p1) {
    return 'Opleiding voor $p1';
  }

  @override
  String get trainingSlot => 'Opleidingsplaats:';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get turnOnLocation => 'Locatie inschakelen';

  @override
  String get turnOnPreciseLocation => 'Precieze locatie inschakelen';

  @override
  String get tutorial => 'Handleiding';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Onbeperkt';

  @override
  String get unlink => 'Ontkoppelen';

  @override
  String unlink2(Object p1) {
    return '$p1 ontkoppelen?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 ontkoppeld.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Ontgrendeld op Campusniveau $p1';
  }

  @override
  String get unlockFullGame => 'Volledige game ontgrendelen';

  @override
  String get unlocks => 'Ontgrendelt';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Ontgrendeld bij Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Tot +$p1 % als alle behoeften zijn gedekt';
  }

  @override
  String get update => 'Bijwerken';

  @override
  String get updatedTerms => 'Bijgewerkte voorwaarden';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Werkt de huidige heatmap direct bij.';

  @override
  String get upgradeFailed => 'Upgraden mislukt';

  @override
  String upgradeToLevel(Object level) {
    return 'Verbeteren naar niveau $level';
  }

  @override
  String get usePreciseLocation => 'Nauwkeurige locatie gebruiken';

  @override
  String get outputH => 'Productie / h';

  @override
  String get valueH => 'Waarde / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Waarde / h: $value zonder supervisor';
  }

  @override
  String get view => 'Bekijken';

  @override
  String get visit => 'Bezoeken';

  @override
  String get visitDone =>
      'Bezoek voltooid: je bedrijf draait deze week op volle kracht';

  @override
  String get visitToGetBackTo100 => 'Bezoek om terug te keren naar 100 %';

  @override
  String get waiting => 'Wachtend';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Wacht op $p1 in de Centrale opslag.';
  }

  @override
  String get waitingForLocation => 'Wachten op je locatie…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Wachtend · klaar over $p1';
  }

  @override
  String get warning => 'WAARSCHUWING';

  @override
  String get weeklyVisit => 'Wekelijks bezoek';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Welkom terug! Het verwijderen van je bedrijf is geannuleerd.';

  @override
  String welcomeName(Object name) {
    return 'Welkom, $name!';
  }

  @override
  String get welcomeToOpenres => 'Welkom bij OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'Waarover het spel je informeert';

  @override
  String get whenTheStatusBarShowsThe =>
      'Wanneer de statusbalk zichtbaar is, loopt de kaart erachter in plaats van achter een effen strook.';

  @override
  String get whyAreYouReportingItA =>
      'Waarom meld je dit bedrijf? Een moderator bekijkt de melding; het bedrijf hoort niet wie de melding deed.';

  @override
  String get workingItTakesItsInputsFrom =>
      'In bedrijf: haalt grondstoffen uit de Centrale opslag en legt producten daar terug.';

  @override
  String worth(Object p1) {
    return 'Waarde $p1';
  }

  @override
  String get you => 'Jij';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Je verbruikt meer elektriciteit dan je produceert';

  @override
  String get youCanLinkItAgainLater =>
      'Je kunt het later opnieuw koppelen. Het bedrijf moet een andere inlogmethode behouden.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Je kunt op $p1 weer verhuizen.';
  }

  @override
  String get youGotToday => 'Vandaag ontvangen';

  @override
  String get youHave => 'Je hebt';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Je hebt $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Je hebt geen supervisors die in aanmerking komen voor deze opleiding';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Je hebt gisteren overgeslagen, maar je reeks loopt nog. Haal vandaag je beloning op om die te behouden.';

  @override
  String get youWillPay => 'Je betaalt:';

  @override
  String get youWillReceive => 'Je ontvangt:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Je Campus staat tot $p1 m toe: 100 m per Campusniveau (5 km op niveau 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Je Campus heeft 50 niveaus. Elk kost credits en materialen uit Opslag en ontgrendelt nieuwe grondstoffen en fabrieken. Bezoek hem wekelijks binnen 200 m: elke gemiste week vermindert je productie met 10 %, tot minimaal 30 %.';

  @override
  String get yourCampusHighest => 'Je Campus heeft het hoogste niveau bereikt';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Je Campus is het hoofdkantoor van je bedrijf: 7 hexen die uitgroeien van tentenkamp tot bedrijvencomplex. Open de kaart en plaats hem als een hex binnen 100 m van je locatie.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Je Campus is je basis op de kaart. Schuif de kaart tot het dradenkruis op de gewenste plek binnen je cirkel staat en schuif vervolgens hier om hem te plaatsen.';

  @override
  String get yourCampusMovesToThese72 =>
      'Je Campus verhuist naar deze 7 hexen. De verhuizing duurt 24 uur. Fabrieken pauzeren tot het einde, hexen blijven produceren. Je kunt vóór voltooiing annuleren. De volgende verhuizing kan 30 dagen na deze verhuizing.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Je Campus bezet deze 7 hexen. Je kunt hem eenmaal per maand verhuizen.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Je bedrijf en alle gegevens (Campus, hexen, fabrieken, opslag) worden over $p1 dagen verwijderd. Opnieuw inloggen in deze periode annuleert de verwijdering. De bedrijfsnaam komt weer vrij.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Je bedrijf en alle gegevens (Campus, hexen, fabrieken, opslag) worden nu verwijderd. Dit kan niet ongedaan worden gemaakt. De bedrijfsnaam komt weer vrij.';

  @override
  String get yourCompanyCardWithItsStats => 'Je bedrijfskaart met statistieken';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Je bedrijf staat al gepland voor verwijdering op $p1. Opnieuw inloggen annuleert dit.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Je bedrijf heet nu $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Je bedrijf wordt op $p1 verwijderd. Log eerder in om dit te annuleren.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Je credits staan niet op de bovenbalk of de kaart';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Je hexen vullen dag en nacht de Centrale opslag. Tik op je suikerbieten en verkoop er een paar. Opslag heeft één gezamenlijke capaciteit voor alle items en productie stopt als die vol is, dus breid uit terwijl je groeit.';

  @override
  String get yourLocation => 'Je locatie';

  @override
  String get yourPassword => 'Je wachtwoord';

  @override
  String get yourPlants => 'Je fabrieken';

  @override
  String get yours => 'van jou';

  @override
  String get zoomIn => 'Inzoomen';

  @override
  String get zoomOut => 'Uitzoomen';

  @override
  String nextVisitWithin(String duration) {
    return 'Volgend bezoek binnen $duration';
  }

  @override
  String requiredAmount(String amount) {
    return '$amount vereist';
  }

  @override
  String achievementsOf(String name) {
    return '$name: prestaties';
  }

  @override
  String levelsCount(String count) {
    return '$count niveaus';
  }

  @override
  String get age => 'Leeftijd';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Algemene rang';

  @override
  String get hexesRank => 'Hex-ranglijst';

  @override
  String qualityShort(String q) {
    return 'K $q%';
  }

  @override
  String get newUpdateAvailable => 'Nieuwe update beschikbaar';

  @override
  String fastestRefreshRate(String hz) {
    return 'Gebruik de hoogste verversingssnelheid van het scherm$hz. Vloeiender, maar gebruikt meer batterij.';
  }

  @override
  String newVersionReady(String app) {
    return 'Er staat een nieuwe versie van $app klaar in Google Play. Werk bij voor de nieuwste verbeteringen en functies.';
  }

  @override
  String get best => 'beste';

  @override
  String get thirtyDayBonus => 'Bonus na 30 dagen';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Ontgrendeld op Campusniveau $level';
  }

  @override
  String get sevenDayBonus => 'Bonus na 7 dagen';

  @override
  String get notifOrderFilled => 'Kooporder uitgevoerd';

  @override
  String get notifEducationDone => 'Opleiding voltooid';

  @override
  String get notifLeasesEnding => 'Pacht verloopt binnen 3 dagen';

  @override
  String get notifCampusMoved => 'Campus verplaatst';

  @override
  String get notifStorageFilling => 'Centrale opslag raakt vol';

  @override
  String get notifStorageFull => 'Centrale opslag vol';

  @override
  String get bestPriceOnly => 'Alleen beste prijs';

  @override
  String upToPercentLess(Object pct) {
    return 'Tot $pct % minder';
  }

  @override
  String get googleNotSetUpVersion =>
      'Google-inloggen is nog niet ingesteld voor deze appversie (fout 10).';

  @override
  String get noConnectionGoogle =>
      'Geen verbinding met Google. Controleer je internet en probeer opnieuw.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google-inloggen mislukt ($code). Probeer opnieuw.';
  }

  @override
  String get appleSignInFailed =>
      'Inloggen met Apple mislukt. Probeer opnieuw.';

  @override
  String get signInFailed => 'Inloggen mislukt';

  @override
  String get couldNotReachServer =>
      'Server niet bereikbaar. Controleer je verbinding.';

  @override
  String serverError(String code) {
    return 'Serverfout ($code)';
  }

  @override
  String get couldNotDoThat => 'Actie mislukt. Probeer opnieuw.';

  @override
  String get downToSystemPrice => 'Tot de systeemprijs';

  @override
  String get reportReasonInsults =>
      'Beledigingen, haatzaaien, scheldwoorden, anderen bespotten, seksuele termen of propaganda';

  @override
  String get gameAlerts => 'Spelmeldingen';

  @override
  String get solarFarm => 'Zonnepark';

  @override
  String get windFarm => 'Windpark';

  @override
  String get reasonOffensiveName => 'Beledigende bedrijfsnaam';

  @override
  String get reasonCheating => 'Valsspelen';

  @override
  String get reasonCheatingDetail =>
      'Vervalsde locatie, bots of meerdere bedrijven';

  @override
  String get reasonSomethingElse => 'Iets anders';

  @override
  String get reasonSomethingElseDetail =>
      'Iets anders waar een moderator naar moet kijken';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pachtcontracten verlengd: elk 90 dagen',
      one: '1 pachtcontract verlengd: elk 90 dagen',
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
      other: '$countString pachtcontracten opzeggen',
      one: '1 pachtcontract opzeggen',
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
      other: '$countString pachtcontracten opgezegd: $refund terug',
      one: '1 pachtcontract opgezegd: $refund terug',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Onbekende auteur';

  @override
  String get gpsPrivacyText =>
      'OpenRes speelt zich af op een echte kaart en gebruikt je locatie zolang de app open is: om je omgeving te tonen en afstanden te controleren bij onderzoek, bouwen of het bezoeken van je Campus.\n\nJe positie wordt alleen bij die acties naar de spelserver gestuurd. Ze wordt nooit gebruikt voor advertenties of verkocht en wordt niet verzameld wanneer de app gesloten is. Andere spelers zien alleen de hexen en Campussen die je plaatst, niet waar je bent.\n\nMeer in Meer › Privacybeleid.';

  @override
  String get noSupervisorBase =>
      'Geen supervisor: deze hex produceert de basishoeveelheid';

  @override
  String get supervisorAppointed => 'Supervisor toegewezen';

  @override
  String get supervisorWentBack => 'Supervisor is teruggekeerd naar de campus';

  @override
  String get startPlaying => 'Begin met spelen';

  @override
  String get nothingHereYet => 'Hier is nog niets';

  @override
  String get heatmapClassic => 'Klassiek';

  @override
  String get heatmapCold => 'Koud';

  @override
  String get heatmapContrast => 'Contrast';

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
      'Tel de bouwprijs en de pacht op en deel door Waarde / h: zoveel uur kost het om de investering terug te verdienen. Een pacht duurt 2.160 uur, dus mik op veel minder omdat verkoopbelasting een deel van je opbrengst afneemt.';

  @override
  String get catRawOres => 'Ruwe ertsen';

  @override
  String get catForestry => 'Bosbouw';

  @override
  String get catAgriculture => 'Landbouw';

  @override
  String get catLivestock => 'Veeteelt';

  @override
  String get catFish => 'Vis';

  @override
  String get catPower => 'Energie';

  @override
  String get groupRawMaterials => 'Grondstoffen';

  @override
  String get groupProducts => 'Producten';

  @override
  String get groupSpecial => 'Speciaal';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veteraan';

  @override
  String get achTitleBalance => 'Tycoon';

  @override
  String get achTitleValue => 'Hoogste score';

  @override
  String get achTitleHexes => 'Grondeigenaar';

  @override
  String get achTitlePlants => 'Industrieel';

  @override
  String get achTitleMasters => 'Academie';

  @override
  String get achTitleTantalum => 'Isotopenjager';

  @override
  String get achTitleDarkMatter => 'Donkere materie';

  @override
  String get achTitleSurveys => 'Landmeter';

  @override
  String get achTitleTrader => 'Handelaar';

  @override
  String get achTitleStorage => 'Magazijnbeheerder';

  @override
  String get achTitleStreak => 'Trouwe speler';

  @override
  String get achDescCampus => 'Campusniveau bereiken';

  @override
  String get achDescAge => 'Leeftijd van account';

  @override
  String get achDescBalance => 'Accountsaldo';

  @override
  String get achDescValue => 'Bedrijfswaarde';

  @override
  String get achDescHexes => 'Gepachte hexen';

  @override
  String get achDescPlants => 'Totaal aantal fabrieksniveaus';

  @override
  String get achDescMasters => 'Supervisors met masterdiploma';

  @override
  String get achDescTantalum => 'Geproduceerd tantaal-180m';

  @override
  String get achDescDarkMatter => 'Onderzoeksniveau donkere materie';

  @override
  String get achDescSurveys => 'Overheidsonderzoeken';

  @override
  String get achDescTrader => 'Markttransacties';

  @override
  String get achDescStorage => 'Niveau van Centrale Opslag';

  @override
  String get achDescStreak => 'Reeks dagelijkse beloningen';

  @override
  String get achLabelCampus => 'Campusniveau';

  @override
  String get achLabelAge => 'Dagen';

  @override
  String get achLabelBalance => 'Credits';

  @override
  String get achLabelValue => 'Waarde';

  @override
  String get achLabelHexes => 'Hexen';

  @override
  String get achLabelPlants => 'Fabrieksniveaus';

  @override
  String get achLabelMasters => 'Masterdiploma’s';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Onderzoeksniveau';

  @override
  String get achLabelSurveys => 'Onderzoeken';

  @override
  String get achLabelTrader => 'Transacties';

  @override
  String get achLabelStorage => 'Opslagniveau';

  @override
  String get achLabelStreak => 'Dagen op rij';

  @override
  String get achTitleQuests => 'Taakmeester';

  @override
  String get achDescQuests => 'Voltooide dagelijkse opdrachten';

  @override
  String get achLabelQuests => 'Opdrachten';

  @override
  String get achTitleDeliveries => 'Koerier';

  @override
  String get achDescDeliveries => 'Uitgevoerde leveringen';

  @override
  String get achLabelDeliveries => 'Leveringen';

  @override
  String get achTitleSupplies => 'Verzorger';

  @override
  String get achDescSupplies => 'Personeel bevoorraad, per volle balk';

  @override
  String get achLabelSupplies => 'Gevulde balken';

  @override
  String get achTitleMoves => 'Nomade';

  @override
  String get achDescMoves => 'Campusverhuizingen';

  @override
  String get achLabelMoves => 'Verhuizingen';

  @override
  String get achTitleBeta => 'Closed-betatester';

  @override
  String get achDescBeta => 'Meegespeeld in de gesloten test';

  @override
  String get achTitleCredits => 'Aftiteling';

  @override
  String get achDescCredits => 'De afbeeldingscredits bekeken';

  @override
  String get achTitleLegal => 'Kleine lettertjes';

  @override
  String get achDescLegal =>
      'De gebruiksvoorwaarden en het privacybeleid gelezen';

  @override
  String get achTitlePolyglot => 'Polyglot';

  @override
  String get achDescPolyglot => 'Het spel in elke taal gespeeld';

  @override
  String get achHiddenLabel => 'Verborgen prestatie';

  @override
  String get achBetaThanks =>
      'Bedankt voor het meespelen in de gesloten test en het helpen bouwen aan OpenRes!';

  @override
  String get highestLevel => ' (hoogste)';

  @override
  String get creditGroupFlags => 'Vlaggen en app-pictogrammen';

  @override
  String get creditGroupMapData => 'Kaartgegevens';

  @override
  String get publicDomain => 'Publiek domein';

  @override
  String get durExpired => 'verlopen';

  @override
  String durDaysHours(String days, String hours) {
    return '$days dagen $hours h';
  }

  @override
  String durDays(String days) {
    return '$days dagen';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min min $sec sec';
  }

  @override
  String durSec(String sec) {
    return '$sec sec';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days d $hours u';
  }

  @override
  String leaseH(String hours) {
    return '$hours u';
  }

  @override
  String durMin(String min) {
    return '$min min';
  }

  @override
  String durHours(String hours) {
    return '$hours u';
  }

  @override
  String get leaseRenewed90 => 'Pacht verlengd: 90 dagen';

  @override
  String buyFromSystemAt(String price) {
    return 'Koop van het systeem voor $price';
  }

  @override
  String get creditGroupItems => 'Goederen';

  @override
  String get creditGroupPlants => 'Fabrieken';

  @override
  String get creditGroupOperations => 'Bedrijven';

  @override
  String get creditGroupLand => 'Grond';

  @override
  String get todaysQuests => 'OPDRACHTEN VAN VANDAAG';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done van $total geleverd';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count supervisors';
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
      other: '$countString opleidingsplekken',
      one: '1 opleidingsplek',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Train er één voor $name';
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
      other: '$countString tabbladen vastgezet',
      one: '1 tabblad vastgezet',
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
      other: '$countString seconden',
      one: '$countString seconde',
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
      other: '$countString pachtcontracten verlopen binnen $days dagen',
      one: '1 pachtcontract verloopt binnen $days dagen',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count geselecteerd';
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
      other: '$countString zeshoeken',
      one: '1 zeshoek',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount per uur';
  }

  @override
  String get iDontAgree => 'Ik ga niet akkoord';

  @override
  String streakAmount(String amount) {
    return ' · Reeks: $amount';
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
      other: 'Huur $countString nieuwe hexen',
      one: 'Huur 1 nieuwe hex',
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
      other: 'Voer $countString overheidsonderzoeken uit',
      one: 'Voer 1 overheidsonderzoek uit',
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
      other: 'Bouw of verbeter $countString fabrieken',
      one: 'Bouw of verbeter 1 fabriek',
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
      other: 'Stuur $countString supervisors naar een opleiding',
      one: 'Stuur 1 supervisor naar een opleiding',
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
      other: 'Voer $countString markttransacties uit',
      one: 'Voer 1 markttransactie uit',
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
      other: 'Verleng de huur van $countString hexen',
      one: 'Verleng de huur van 1 hex',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Bezoek je Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wijs $countString supervisors toe aan hexen',
      one: 'Wijs 1 supervisor toe aan een hex',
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
      other: 'Plaats $countString kooporders op de markt',
      one: 'Plaats een kooporder op de markt',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Voer een onderzoek uit op minstens 1 km van je Campus';

  @override
  String get questPlaceCampus => 'Plaats je Campus';

  @override
  String surveysDist(String dist) {
    return 'Onderzoeken $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campusniveau $level bereikt!';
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
      other: ' en $countString boeken',
      one: ' en 1 boek',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' per $unit';
  }

  @override
  String get restartForLanguage =>
      'Start de app opnieuw om de taalwijziging toe te passen.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
