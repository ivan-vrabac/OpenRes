// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Ein Hexfeld, dessen Pacht abläuft, geht verloren. Eine Verlängerung setzt sie auf 90 Tage zurück.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Ein Aufseher steigert die Produktion eines Hexfelds, und durch Ausbildung wird er besser. Jede Campus-Stufe bringt 10 weitere Aufseher. Für Ausbildung werden Bücher und Credits benötigt; jede Stufe baut auf der vorherigen auf.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Ein Aufseher verbessert ein Hexfeld und erhöht dessen Produktion: +25 % schon ohne Ausbildung, bis zu +200 % mit Masterabschluss. Tippe auf Zuweisen: Der beste verfügbare Aufseher wird automatisch eingesetzt.';

  @override
  String get above => 'Darüber: ';

  @override
  String get account => 'Konto';

  @override
  String get achievements => 'Erfolge';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Erfolge: $p1 von $p2';
  }

  @override
  String get active => 'AKTIV';

  @override
  String get activityLog => 'Aktivitätsprotokoll';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Erhöht den Wert pro Stunde um ꞓ$p1';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Erhöht den Wert pro Stunde auf Stufe 1 um ꞓ$p1';
  }

  @override
  String get all => 'Alle';

  @override
  String get allLevels => 'Alle Stufen';

  @override
  String get allowLocation => 'Standort erlauben';

  @override
  String get allowPreciseLocation => 'Genauen Standort erlauben';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Oben blendet das Satellitensymbol die Farben der Erkundung ein oder aus. Das Sechseck zeigt oder verbirgt Hexfelder und Campusgelände. Rechts: zu deinem Standort zurückkehren, hinein- oder herauszoomen. Zoomen funktioniert auch mit zwei Fingern.';

  @override
  String get alreadyHere => 'Bereits hier';

  @override
  String get alwaysPresent => 'Immer sichtbar';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 pro Stunde';
  }

  @override
  String get anotherCompany => 'ein anderes Unternehmen';

  @override
  String get appAppearance => 'App-Darstellung';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple ist auf einem iPhone verknüpft. Melde dich hier stattdessen mit Google an.';

  @override
  String get appoint => 'Zuweisen';

  @override
  String get appointed => 'Zugewiesen';

  @override
  String get atTheBestPrice => 'Zum besten Preis';

  @override
  String get back => 'Zurück';

  @override
  String get backToHexes => 'Zurück zu Hexfeldern';

  @override
  String get backgroundColour => 'Hintergrundfarbe';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Vor dem Bau siehst du Qualität, Wert / h, Baupreis und die Pacht über 90 Tage. $p1';
  }

  @override
  String get beforeYouPlay => 'Bevor du spielst';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Bester Preis $p1$p2: $p3 kauft $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Schwarz: tiefschwarze Bildschirme (spart Akku bei OLED-Displays).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 Bücher · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 Bücher';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 Bücher · $p3 · +$p4 % auf einem Hexfeld';
  }

  @override
  String get bottomBar => 'Untere Leiste';

  @override
  String boughtQtyName(Object name, Object qty) {
    return '$qty × $name gekauft';
  }

  @override
  String get build => 'Bauen';

  @override
  String get buildAPlant => 'Produktionsanlage bauen';

  @override
  String get buildFailed => 'Bau fehlgeschlagen';

  @override
  String get buildHere => 'Hier bauen';

  @override
  String get buildYourFirstHex => 'Baue dein erstes Hexfeld';

  @override
  String get buildingFailedTheHexIsOut =>
      'Bau fehlgeschlagen: Das Hexfeld liegt außerhalb der Reichweite.';

  @override
  String built(Object p1) {
    return '$p1 gebaut!';
  }

  @override
  String get buyOrder => 'Kaufauftrag';

  @override
  String get byTappingIAgreeYouAccept =>
      'Wenn du auf „Ich stimme zu“ tippst, akzeptierst du die Nutzungsbedingungen und die Datenschutzerklärung.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · Campus-Stufe $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Stufe $lv';
  }

  @override
  String get campusLevels => 'Campus-Stufen';

  @override
  String get campusMoveStarted24Hours => 'Campus-Umzug begonnen: 24 Stunden';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus zieht hierher';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus platziert. Willkommen bei OpenRes!';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get cancelFullRefund => 'Abbrechen, volle Erstattung';

  @override
  String get cancelLease => 'Pacht kündigen?';

  @override
  String get cancelLease2 => 'Pacht kündigen';

  @override
  String get cancelMove => 'Umzug abbrechen';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Abgebrochen: $p1 Bücher und $p2 zurückerstattet';
  }

  @override
  String get centralStorage => 'Zentrallager';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Das Zentrallager ist leer.\nErrichte Hexfelder auf der Karte, um Rohstoffe zu produzieren.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Zentrallager-Stufe $p1';
  }

  @override
  String get changeCompanyName => 'Firmennamen ändern';

  @override
  String get changeName => 'Namen ändern';

  @override
  String get cheatingNotAllowed => 'Cheaten verboten';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Prüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get choosePlace => 'Ort wählen';

  @override
  String get claim => 'Abholen';

  @override
  String get claimOnceADayTheReward2 =>
      'Hole die Belohnung einmal täglich ab. Sie steigt an den Tagen 7, 14 und 30; an jedem 7. und 30. Tag gibt es einen Bonus. Ein verpasster Tag wird verziehen, zwei hintereinander setzen die Serie auf Tag 1 zurück.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Hole täglich deine Belohnung für eine Serie ab: Sie wird größer, mit einem Bonus an jedem 7. und 30. Tag. Ein verpasster Tag wird verziehen, zwei beenden die Serie. Darunter findest du täglich 3 Quests; jede wird nach Abschluss vergütet, eine davon geht immer schnell.';

  @override
  String get claimTodaySReward => 'Heutige Belohnung abholen';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Uhrzeit, Akku- und Benachrichtigungssymbole. Wische vom oberen Rand nach unten, um sie zu sehen.';

  @override
  String get close => 'Schließen';

  @override
  String get colorPalette => 'Farbpalette';

  @override
  String get colorsMapPanelsFullScreen => 'Farben · Kartenflächen · Vollbild';

  @override
  String get comeWithin200MOnceA2 =>
      'Komm einmal pro Woche bis auf 200 m an deinen Campus heran. Jede versäumte Woche verringert die gesamte Produktion um 10 % (nie unter 30 %).';

  @override
  String get comingSoon => 'Demnächst!';

  @override
  String get companies => 'Unternehmen';

  @override
  String get companiesThatBuildWithin30S =>
      'Firmen, die innerhalb von 30 s voneinander bauen, teilen sich ein Hexfeld.';

  @override
  String get company => 'Firma';

  @override
  String get companyName => 'Firmenname';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Firmenname, Campus-Stufe und Credits';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Firmenname · verknüpfte Konten · löschen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get connected => 'Verbunden';

  @override
  String get connectedAccounts => 'Verknüpfte Konten';

  @override
  String get connectedTapToUnlink => 'Verbunden. Zum Trennen tippen.';

  @override
  String get copied => 'Kopiert';

  @override
  String get couldNotCancel =>
      'Abbrechen fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get couldNotClaim => 'Konnte nicht abgeholt werden';

  @override
  String get couldNotClaimTheRewardTry =>
      'Belohnung konnte nicht abgeholt werden. Bitte erneut versuchen.';

  @override
  String get couldNotDoThatCheckYour =>
      'Aktion fehlgeschlagen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get couldNotGetYourLocation =>
      'Standort konnte nicht ermittelt werden';

  @override
  String get couldNotLoad => 'Laden fehlgeschlagen';

  @override
  String get couldNotLoadThePrices => 'Preise konnten nicht geladen werden';

  @override
  String get couldNotLoadYourPlants =>
      'Deine Fabriken konnten nicht geladen werden.';

  @override
  String get couldNotMoveItTryAgain =>
      'Verschieben fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get couldNotPlaceIt => 'Platzieren fehlgeschlagen';

  @override
  String get couldNotReachTheServer => 'Server nicht erreichbar.';

  @override
  String get couldNotRenew => 'Verlängerung fehlgeschlagen';

  @override
  String get couldNotSell => 'Verkauf fehlgeschlagen';

  @override
  String get couldNotSendTheReport => 'Meldung konnte nicht gesendet werden';

  @override
  String get couldNotShipTheGoodsTry =>
      'Warenversand fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Versorgung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get country => 'Land';

  @override
  String get create => 'Erstellen';

  @override
  String get credits => 'Kredite';

  @override
  String get currentPassword => 'Aktuelles Passwort';

  @override
  String dLeft(Object p1) {
    return 'Noch $p1 d';
  }

  @override
  String get dailyReward => 'Tägliche Belohnung';

  @override
  String get darkMatter => 'Dunkle Materie';

  @override
  String get darker => 'Dunkler';

  @override
  String day(Object p1) {
    return 'Tag $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Tag $p1: ꞓ$p2 hinzugefügt';
  }

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String deliver(Object p1, Object p2) {
    return '$p1 $p2 liefern';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Geliefert: $amount';
  }

  @override
  String get deliveryQuests => 'LIEFERAUFTRÄGE';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Lieferquests werden auf Campus-Stufe $p1 freigeschaltet';
  }

  @override
  String get display => 'Anzeige';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Verschiebe die Karte, bis das Fadenkreuz auf einer ertragreichen Stelle innerhalb des Kreises um dich liegt. Sobald das Hexfeld in Reichweite ist, wird diese Schaltfläche aktiv: tippe darauf.';

  @override
  String get dueNow => 'Jetzt fällig';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Jede Art kann deaktiviert und pro Tag begrenzt werden (oder Unbegrenzt).';

  @override
  String get editMyOrder => 'Meinen Auftrag bearbeiten';

  @override
  String get educationLabel => 'Ausbildung';

  @override
  String get educationQueue => 'Ausbildungswarteschlange';

  @override
  String get efficiency => 'Effizienz';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % Effizienz';
  }

  @override
  String get empty => 'Leer';

  @override
  String get enableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get enterCompanyName => 'Gib deinen Firmennamen ein';

  @override
  String get enterPassword => 'Gib ein Passwort ein';

  @override
  String errorWith(Object error) {
    return 'Fehler: $error';
  }

  @override
  String get eventTypes => 'Ereignistypen';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Jede Campus-Stufe bringt 10 Aufseher. Schicke einen mit deinen Büchern zu einem Kurs: Tippe auf Ausbilden. Höhere Ausbildungsstufen bringen größere Boni. Ein Aufseher in Ausbildung arbeitet weiter auf seinem Hexfeld mit dem bisherigen Bonus und erhält den neuen erst nach Abschluss. Zuweisen wählt immer den besten freien Aufseher; rufe ihn daher zurück und weise einen neu ausgebildeten erneut zu.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Alle haben die höchste Ausbildung.';

  @override
  String get everyoneQueued =>
      'Alle ausbildungsberechtigten Aufseher stehen bereits in der Warteschlange';

  @override
  String get everythingACompanyMakesInAn =>
      'Alles, was ein Unternehmen pro Stunde produziert (Hexfelder und Anlagen), bewertet zu Marktpreisen.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Hier siehst du alles, was du gepachtet hast. Ein Pachtvertrag läuft 90 Tage: Verlängere rechtzeitig, sonst verlierst du das Hexfeld. Neue Hexfelder sind anfangs günstig und erreichen ihren vollen Preis ab Campus-Stufe 10. Baue deshalb früh viele.\n\nEin Aufseher verbessert die Produktion um +25 % ohne Ausbildung bis +200 % mit Masterabschluss. Tippe auf deine Zuckerrüben, um einen zuzuweisen.';

  @override
  String get findAPictureOrAuthor => 'Bild oder Urheber suchen';

  @override
  String get findAnItem => 'Gegenstand suchen';

  @override
  String get findTheBestSpot => 'Finde den besten Ort';

  @override
  String get findingYou => 'Standort wird ermittelt';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Abgeschlossen. Morgen erscheint eine neue Quest.';

  @override
  String get firstChangeFreeThenCredits =>
      'Erste Änderung kostenlos, danach Credits';

  @override
  String get firstNameChangeFree => 'Deine erste Namensänderung ist kostenlos.';

  @override
  String get frameRateGps => 'Bildrate · GPS';

  @override
  String get freePlace => 'Freier Platz';

  @override
  String get freeStartATrainingOnThe =>
      'Frei: Beginne eine Ausbildung auf der Campus-Seite';

  @override
  String get full => 'Voll';

  @override
  String get fullGame => 'Vollversion';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Halte bis zu $full Hexfelder statt $free und baue deinen Campus über Stufe 5 hinaus bis Stufe 50 aus.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Freischalten für $price';
  }

  @override
  String get fullGameFreeCode =>
      'Kannst du gerade nicht zahlen? Schreib uns an support@vrabac.eu und wir schicken dir einen kostenlosen Store-Code.';

  @override
  String get fullGamePending =>
      'Die Zahlung ist noch nicht abgeschlossen. Das Spiel wird freigeschaltet, sobald sie es ist.';

  @override
  String get fullGameRestore => 'Kauf wiederherstellen';

  @override
  String get fullGameSupport =>
      'Entwicklung und Betrieb des Spiels kosten Geld. Unterstütze das Spiel und schalte die Vollversion frei: Dieser eine Kauf hält uns am Laufen. Danke!';

  @override
  String get fullGameThanks =>
      'Du hast die Vollversion. Danke, dass du OpenRes unterstützt!';

  @override
  String get fullGameUnavailable =>
      'Der Store ist gerade nicht erreichbar. Versuche es später erneut.';

  @override
  String get fullScreen => 'Vollbild';

  @override
  String get game => 'Spiel';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Die Waren kommen aus dem Zentrallager. Jede geeignete Ware füllt den Bedarfsbalken entsprechend ihrem Wert; was nicht hineinpasst, bleibt im Lager.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Ein GPS-Emulator oder eine Standortfälschung wurde erkannt.\n\nDeaktiviere dies, um das Spiel wieder zu öffnen.';

  @override
  String get gpsRefreshInterval => 'GPS-Aktualisierungsintervall';

  @override
  String get grossProfitH => 'Bruttogewinn / h';

  @override
  String get hexesLeased => 'Gepachtete Hexfelder';

  @override
  String hLeft(Object p1) {
    return 'Noch $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 Std. $p2 Min.';
  }

  @override
  String get heatmap => 'Heatmap';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Hier kaufst du, was du brauchst, und verkaufst, was du herstellst. Käufe sind steuerfrei; Verkäufer zahlen 5 bis 25 % Umsatzsteuer, am wenigsten für Waren, die wenige Unternehmen produzieren. Du kannst auch Kaufaufträge erstellen und andere Unternehmen an dich verkaufen lassen.\n\nAufseher lernen mit Büchern. Tippe auf Bücher, um welche zu kaufen.';

  @override
  String get hexNotFound => 'Hexfeld nicht gefunden';

  @override
  String get hexes => 'Hexfelder';

  @override
  String get hexesAndCampuses => 'Hexfelder und Campus';

  @override
  String get hexesOnThisSpot => 'Hexfelder an dieser Stelle';

  @override
  String get hidden => 'Ausgeblendet';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Verborgen: Deine Credits erscheinen in der Mitte der Kartenschaltflächen';

  @override
  String get hideBalance => 'Guthaben ausblenden';

  @override
  String get hideNavigationBar => 'Navigationsleiste ausblenden';

  @override
  String get hideStatusBar => 'Statusleiste ausblenden';

  @override
  String get hold5SToDelete => 'Zum Löschen 5 s gedrückt halten';

  @override
  String get holdToSelect => 'Zum Auswählen gedrückt halten';

  @override
  String get howOftenThePhoneReadsYour =>
      'Wie oft das Telefon deinen Standort ermittelt (GPS, WLAN, Mobilfunkmasten und Bewegungssensoren zusammen, wie Google Maps). 1 s ist am genauesten, verbraucht aber am meisten Akku. Längere Intervalle sparen Energie; der Punkt bewegt sich dazwischen weiterhin fließend. Im Hintergrund wird GPS nicht genutzt. Für die beste Genauigkeit aktiviere Google-Standortgenauigkeit und WLAN-Suche.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Wie transparent die Bedienflächen über der Karte sind (Erkundungsschaltflächen, Rohstoffauswahl, obere Leiste). Bei 100 % sehen sie genauso aus wie die untere Navigationsleiste.';

  @override
  String get howSupervisorsWork => 'So funktionieren Aufseher';

  @override
  String get iAgree => 'Ich stimme zu';

  @override
  String get iconSymbolColour => 'Symbol- und Iconfarbe';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Symbole, Schaltflächen, Regler und Hervorhebungen.';

  @override
  String get idle => 'LEERLAUF';

  @override
  String get imageCredits => 'Bildnachweise';

  @override
  String inH(Object p1) {
    return 'In $p1 Std.';
  }

  @override
  String get inResearch => 'In Forschung';

  @override
  String get inTheAppSSettingsOpen =>
      'Öffne in den App-Einstellungen Berechtigungen und Standort, wähle Nur während der App-Nutzung zulassen und aktiviere Genauen Standort verwenden.';

  @override
  String get inTraining => 'In Ausbildung';

  @override
  String inTraining2(Object p1) {
    return 'In Ausbildung · $p1';
  }

  @override
  String get interface => 'Oberfläche';

  @override
  String get intlWaters => 'Internationale Gewässer';

  @override
  String get isItWorthIt => 'Lohnt es sich?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item eines anderen Unternehmens';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op eines anderen Unternehmens';
  }

  @override
  String get keepIt => 'Behalten';

  @override
  String get kwhMakingH => 'kWh Produktion / h';

  @override
  String get kwhUsingH => 'kWh Verbrauch / h';

  @override
  String get language => 'Sprache';

  @override
  String get languageDevice => 'Gerätesprache';

  @override
  String get later => 'Später';

  @override
  String get laterWithABiggerCampus => 'Später, mit einem größeren Campus';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Pacht läuft ab in: $p1';
  }

  @override
  String get leaseNinetyRenew => '90 Tage Pacht, verlängern';

  @override
  String level(Object p1) {
    return 'Stufe $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Stufe $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'St. $level';
  }

  @override
  String get lighter => 'Heller';

  @override
  String get linkAppleAccount => 'Apple-Account auf einem iPhone verknüpfen';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String get linkGoogleAccount => 'Google-Konto verknüpfen';

  @override
  String get linkedYouCanSignInWith =>
      'Verknüpft: Du kannst dich jetzt mit diesem Konto anmelden.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Verknüpfung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get location => 'Standort';

  @override
  String get logABuyer => 'ein Käufer';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return '$qty $name für $cost gekauft';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return '$qty $name für $cost von $seller gekauft';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Ein $name-Hex (Qualität $quality) für $cost gebaut';
  }

  @override
  String get logCampusMove => 'Campus-Verlegung gestartet';

  @override
  String get logCampusMoveCancelled => 'Campus-Verlegung abgebrochen';

  @override
  String get logCampusMoved => 'Campus verlegt';

  @override
  String get logCampusPlaced => 'Campus platziert';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus auf Stufe $level für $cost verbessert';
  }

  @override
  String get logCampusVisit => 'Campus besucht';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Tägliche Belohnung, Tag $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Dunkle-Materie-Forschung auf Stufe $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Ein Supervisor hat mit $step begonnen ($cost, $books Bücher)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Ein $name-Hex aufgegeben ($refund zurück)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return '$n Hexe aufgegeben ($refund zurück)';
  }

  @override
  String get logIn => 'Anmelden';

  @override
  String get logOut => 'Abmelden';

  @override
  String logPlantFirst(Object cost, Object name) {
    return '$name für $cost gebaut';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name auf Stufe $level für $cost verbessert';
  }

  @override
  String logRename(Object name) {
    return 'Unternehmen in $name umbenannt';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Pacht eines $name-Hexes für $cost verlängert';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '$n Pachtverträge für $cost verlängert';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return '$qty$unit $name für $credits verkauft';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return '$qty $name an $buyer für $earned verkauft';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Zentrallager auf Stufe $level für $cost verbessert';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Staatliche Erkundung, $radius m, für $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Hex auf $name umgestellt (Qualität $quality) für $cost';
  }

  @override
  String get logToday => 'Heute';

  @override
  String get logYesterday => 'Gestern';

  @override
  String get look => 'Aussehen';

  @override
  String lv(Object p1) {
    return 'St. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Stelle Waren in deinen Anlagen her oder kaufe sie auf dem Markt. Versende sie anschließend aus dem Zentrallager. Eine Lieferung zahlt 10 bis 50 % mehr als der Warenwert. Auf eine abgeschlossene Quest folgt am nächsten Tag eine neue.';

  @override
  String get makesHour => 'Produktion / Stunde';

  @override
  String get mapBehindTheStatusBar => 'Karte hinter der Statusleiste';

  @override
  String get mapPanels => 'Kartenflächen';

  @override
  String get market => 'Markt';

  @override
  String get marketAboveAsk => 'Über dem ASK-Preis des Systems.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorisierung: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorisierung:';

  @override
  String get marketBackToMarket => 'Zurück zum Markt';

  @override
  String get marketBelowBid => 'Unter dem BID-Preis des Systems.';

  @override
  String get marketBuyFromSystem => 'Vom System kaufen';

  @override
  String get marketBuyOrderPlaced => 'Kaufauftrag erstellt';

  @override
  String get marketBuyOrderUpdated => 'Kaufauftrag aktualisiert';

  @override
  String get marketBuyOrders => 'Kaufaufträge';

  @override
  String get marketEditBuyOrder => 'Kaufauftrag bearbeiten';

  @override
  String get marketEscrowNote =>
      'Die Autorisierung reserviert diesen Betrag zum Ausführen des Marktauftrags, ähnlich einem Treuhandkonto. Nicht ausgeführte Mengen werden bei Stornierung oder nach 2 Tagen erstattet. Eine Preisänderung reiht den Auftrag hinter ältere Aufträge zum gleichen Preis ein.';

  @override
  String get marketNoBuyOrders => 'Noch keine Kaufaufträge von Spielern.';

  @override
  String get marketNoneInStorage => 'Nichts im Lager';

  @override
  String get marketNoneToSell => 'Du hast nichts zu verkaufen.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Nicht genug Credits oder Platz im Zentrallager.';

  @override
  String get marketNothingToSell => 'Nichts zu verkaufen';

  @override
  String get marketOrderCancelled => 'Auftrag storniert, Credits zurückgegeben';

  @override
  String get marketOrderFailed =>
      'Auftrag fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get marketPlaceBuyOrder => 'Kaufauftrag erstellen';

  @override
  String get marketPlayerPays => 'ein Spieler zahlt';

  @override
  String get marketPricePerUnit => 'Preis pro Einheit';

  @override
  String marketQuantity(Object qty) {
    return 'Menge: $qty';
  }

  @override
  String get marketSalesTax => 'Verkaufssteuer';

  @override
  String marketSellUpTo(Object amount) {
    return 'Verkaufen · bis zu $amount';
  }

  @override
  String get marketSellingFills =>
      'Verkäufe bedienen zuerst die besten Aufträge, dann das System. Der Verkäufer zahlt die Verkaufssteuer; Käufe sind steuerfrei. Bei gleichem Preis wird der ältere Auftrag zuerst bedient.';

  @override
  String get marketSortAtoZ => 'A bis Z';

  @override
  String get marketSortLowestTax => 'Niedrigste Steuer';

  @override
  String get marketSortYouOwn => 'In deinem Besitz';

  @override
  String get marketSystemPays => 'das System zahlt';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Verkäufer zahlen $minPct bis $maxPct % Verkaufssteuer, am wenigsten für Waren, die nur wenige Firmen herstellen. Käufe sind steuerfrei.';
  }

  @override
  String get marketTaxShort => 'Steuer';

  @override
  String get marketTheSystem => 'Das System';

  @override
  String get marketTutBuyBody =>
      'Das System verkauft immer zu diesem Preis, und Käufe sind steuerfrei. Tippe hier und kaufe die 10 Bücher, die dein erster Kurs benötigt.';

  @override
  String marketYouHave(Object amount) {
    return 'Du hast $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Du hast $owned · Platz für $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Dein Kaufauftrag: $qty zu $price';
  }

  @override
  String get marketYourBuyOrders => 'Deine Kaufaufträge';

  @override
  String get masterOnOffForAllGame =>
      'Hauptschalter für alle Spielbenachrichtigungen';

  @override
  String maximumHelper(Object max) {
    return 'Maximum: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Mitglied seit $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Noch $p1 min';
  }

  @override
  String get more => 'Mehr';

  @override
  String get moreOverflow => 'Mehr / Überlauf';

  @override
  String moreWaiting(Object p1) {
    return '$p1 weitere warten';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % mehr mit $p2';
  }

  @override
  String get mostEverMade => 'Höchste bisherige Produktion';

  @override
  String get moveHere => 'Hierhin bewegen';

  @override
  String get moveYourCampus => 'Campus verlegen';

  @override
  String get moveYourCampusHere => 'Campus hierher verlegen?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Umzug in $p1 abgeschlossen. Bis dahin ruhen deine Anlagen.';
  }

  @override
  String get myCountry => 'Mein Land';

  @override
  String get myLocation => 'Mein Standort';

  @override
  String get nameMustBe20CharactersOr =>
      'Der Name darf höchstens 20 Zeichen lang sein';

  @override
  String get nameYourCompany => 'Benenne deine Firma';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Benötigt $p1 Bücher, vorhanden: $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Benötigt $amount';
  }

  @override
  String get netProfitH => 'Nettogewinn / h';

  @override
  String get newCompanyName => 'Neuer Firmenname';

  @override
  String get next => 'Weiter';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Nächster Bonus an Tag $p1';
  }

  @override
  String get nextLevel => 'Nächste Stufe';

  @override
  String noAtThisSpot(Object p1) {
    return 'Kein $p1 an dieser Stelle.';
  }

  @override
  String get noCampusYet => 'Noch kein Campus';

  @override
  String get noFpsLimit => 'Keine FPS-Begrenzung';

  @override
  String get noHexesLeftHere => 'Hier sind keine Hexfelder mehr frei.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Noch keine Hexfelder. Führe auf der Karte eine Erkundung durch und baue dort, wo die Farben heiß sind.';

  @override
  String get noLocationYet => 'Noch kein Standort';

  @override
  String get noOneHasMadeAnyYet =>
      'Noch niemand hat welche hergestellt. Sei der Erste.';

  @override
  String get noPriceData => 'Keine Preisdaten';

  @override
  String get noQuestsRightNow => 'Derzeit keine Aufträge';

  @override
  String get noSupervisor => 'Kein Supervisor';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Keine angehefteten Tabs: alle erscheinen unter Mehr';

  @override
  String get notAvailable => 'N/V';

  @override
  String get notEnoughCredits => 'Nicht genug Credits';

  @override
  String get notEnoughCreditsYet => 'Noch nicht genug Credits';

  @override
  String get notEnoughYet => 'Noch nicht genug';

  @override
  String get notForSaleForDarkMatter =>
      'Nicht verkäuflich: für Dunkle-Materie-Forschung';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get nothingFound => 'Nichts gefunden';

  @override
  String get nothingYet => 'Noch nichts';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Jetzt +$p1 % · du hast $p2 von $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 von $p2 erledigt';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 von $p2 im Lager · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 von $p2 Sternen';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 von $p2 Einheiten ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Einmal pro Monat, wie beim Platzieren eines Hexfelds: innerhalb von 100 m um dich. Dauert 24 Stunden.';

  @override
  String get oneLevel => '1 Stufe';

  @override
  String get onePlaceInClass => 'ein weiterer Ausbildungsplatz';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Ein Aufseher wird ausgebildet, die übrigen warten in der Warteschlange; mit höheren Campus-Stufen gibt es mehr Plätze. Ziehe Wartende, um ihre Reihenfolge zu ändern, und brich die Ausbildung eines Wartenden ab, um alles zurückzubekommen. Tippe hier, um deine Liste zu sehen.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Einer wird ausgebildet, die anderen warten; mit der Campus-Stufe kommen weitere Warteplätze hinzu. Ziehen ändert die Reihenfolge; beim Abbruch eines Wartenden wird alles erstattet. Eine laufende Ausbildung kann nicht abgebrochen werden.';

  @override
  String get onlyLettersAllowed =>
      'Nur Buchstaben, Ziffern, Leerzeichen und . , [ ] ( ) - erlaubt';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Deckkraft';

  @override
  String get opacityPalette => 'Deckkraft · Farbpalette';

  @override
  String get openAppSettings => 'App-Einstellungen öffnen';

  @override
  String get openLocationSettings => 'Standorteinstellungen öffnen';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes spielt auf einer echten Karte und nutzt deinen Standort nur, während die App geöffnet ist: um deine Umgebung auf der Karte anzuzeigen und Entfernungen bei Erkundungen, Bauvorhaben und Campus-Besuchen zu prüfen.\n\nDein Standort wird nur bei diesen Aktionen an den Spielserver gesendet. Er wird niemals für Werbung verwendet oder verkauft und nicht erfasst, wenn die App geschlossen ist. Andere Spieler sehen nur deine platzierten Hexfelder und Campusgelände, nicht deinen Standort.\n\nMehr unter Mehr › Datenschutzrichtlinie.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes wird auf der echten Karte gespielt; daher muss der Standort des Telefons aktiviert sein.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes wird auf der echten Karte gespielt und benötigt deinen genauen Standort, solange die App geöffnet ist.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes benötigt deinen genauen Standort: Hexfelder und Erkundungen hängen davon ab, wo du tatsächlich stehst. Ein ungefährer Standort kann mehrere Kilometer abweichen.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Wird auf Campus-Stufe $p1 verfügbar';
  }

  @override
  String get openstreetmapContributors => '© OpenStreetMap-Mitwirkende';

  @override
  String get other => 'Sonstiges';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % von +$p2 % Effizienz';
  }

  @override
  String get overall => 'Gesamt';

  @override
  String get password => 'Passwort';

  @override
  String get perDay => 'Pro Tag: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 pro Einheit$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 pro Einheit inkl. $p2% Steuer';
  }

  @override
  String get performance => 'Leistung';

  @override
  String get pinToBar => 'An Leiste anheften';

  @override
  String get pinnedTabsDragToReorder =>
      'Angeheftete Tabs (zum Sortieren ziehen)';

  @override
  String get placeHere => 'Hier platzieren';

  @override
  String get placeIt => 'Platzieren';

  @override
  String get placeOrder => 'Auftrag erstellen';

  @override
  String get placeYourCampus => 'Platziere deinen Campus';

  @override
  String get placeYourCampusHere => 'Campus hier platzieren?';

  @override
  String get placeYourCampusOnTheMap =>
      'Platziere zuerst deinen Campus auf der Karte: Fabriken werden darin errichtet.';

  @override
  String get plants => 'Betriebe';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Anlagen stehen innerhalb deines Campus und verarbeiten Rohstoffe zu wertvolleren Waren, etwa Holz zu Bauholz und dann zu Möbeln. Sie benötigen Rohstoffe und Strom im Lager; erzeuge Strom mit Solarfeldern, Windparks oder Kraftwerken.';

  @override
  String get playGamesFailed =>
      'Play-Games-Anmeldung fehlgeschlagen. Verwende stattdessen Mit Google anmelden.';

  @override
  String get player => 'Spieler';

  @override
  String get playersPaidDailyAverageDashed =>
      'Bezahlte Spieler (Tagesdurchschnitt, gestrichelt)';

  @override
  String get pleaseTryAgain => 'Bitte versuche es erneut.';

  @override
  String get powerSupply => 'Stromversorgung';

  @override
  String get powerSupplyInfo =>
      'Der Prozentwert zeigt, wie viel des Stroms, den deine laufenden Anlagen brauchen, gerade erzeugt wird: 0 % kein Strom, 100 % genau genug, über 100 % mehr als nötig. Rot bis 50 %, orange bis 75 %, darüber grün.';

  @override
  String get priceHistory => 'Preisverlauf';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get production => 'Produktion';

  @override
  String get productionLabel => 'Produktion';

  @override
  String get profileSettingsOverflow =>
      'Profil, Einstellungen und weitere Optionen';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 von $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Vollversion kaufen';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Setze Tantal-180m für Forschung ein: Jede Stufe erhöht dauerhaft die gesamte Produktion deiner Firma um 1 %.';

  @override
  String get quality => 'Qualität';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · Qualität $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Qualität ist niedrig. Prüfe die Erkundung: heißere Farben sind besser.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Qualität $quality % · $lease';
  }

  @override
  String get quantity => 'Menge';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Quests sind Zusatzaufgaben: Jede zahlt bei Abschluss eine Belohnung und eine geht immer schnell. Sie enden um Mitternacht (UTC); jeden Tag erscheinen neue. Sie beeinflussen deine Serie nicht.';

  @override
  String get queue => 'Warteschlange:';

  @override
  String radiusM(Object p1) {
    return 'Radius: $p1 m';
  }

  @override
  String get rank => 'Rang';

  @override
  String get rankedByCampusLevel => 'Nach Campus-Stufe sortiert.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Erreiche Campus-Stufe $p1, um zu sehen, was als Nächstes kommt';
  }

  @override
  String get recall => 'Zurückrufen';

  @override
  String get removeFromBar => 'Aus Leiste entfernen';

  @override
  String get removeThisCompanyAndAllIts =>
      'Diese Firma und alle ihre Daten löschen';

  @override
  String renew(Object p1) {
    return 'Verlängern $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Für ꞓ$p1 verlängern';
  }

  @override
  String renew3(Object p1) {
    return 'Verlängern: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Alle verlängern $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Alle verlängern: Ein Pachtvertrag lässt sich einen Tag nach dem Bau oder der letzten Verlängerung verlängern (wieder in $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Verlängerbar in $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Eine Verlängerung setzt die Laufzeit auf 90 Tage zurück. Der Preis steigt mit den genutzten Tagen und ist ab Tag 30 voll: Gegen Laufzeitende erhältst du für denselben Preis mehr Tage.';

  @override
  String get report => 'Melden';

  @override
  String get reportThisCompany => 'Diese Firma melden';

  @override
  String get research => 'Forschung';

  @override
  String get resetToDefault => 'Auf Standard zurücksetzen';

  @override
  String get resetToDefault2 => 'Auf Standard zurücksetzen';

  @override
  String get resources => 'Ressourcen';

  @override
  String get resourcesLabel => 'Ressourcen';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String rewardAmount(Object amount) {
    return 'Belohnung: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Insgesamt Platz für $p1 Einheiten. Strom zählt pro kWh.';
  }

  @override
  String get salesTax => 'Verkaufssteuer';

  @override
  String get save => 'Speichern';

  @override
  String get score => 'Punktzahl';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Punktzahl: Unternehmenswert (Credits, Lager und alle Gebäude).';

  @override
  String get seeTheFirstStepsAgain => 'Erste Schritte erneut ansehen';

  @override
  String get seeThroughTabBarOnThe => 'Transparente Tableiste auf der Karte';

  @override
  String get sell => 'Verkaufen';

  @override
  String sellItem(Object item) {
    return '$item verkaufen';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get ship => 'Versenden';

  @override
  String get showOlder => 'Ältere anzeigen';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get signInWithPlayGames => 'Mit Play Games anmelden';

  @override
  String get signInWithYourGoogleAccount =>
      'Melde dich mit deinem Google-Konto an, um zu spielen. Neu hier? Als Nächstes wählst du einen Firmennamen.';

  @override
  String get skipTutorial => 'Tutorial überspringen';

  @override
  String get slideToInvest => 'Zum Investieren schieben';

  @override
  String get slideToSurveyTheLandAround =>
      'Schiebe den Regler, um das Land um das Fadenkreuz zu erkunden. Die Karte erhält Farben: Wärmere Farben bedeuten bessere Zuckerrüben. Ziehe die Karte, um dich umzusehen.';

  @override
  String get slideToUpgrade => 'Zum Verbessern schieben';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Für ꞓ$p1$p2 verkauft';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return '$qty × $name verkauft';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Hier ist ein Fehler aufgetreten. Zum Neuladen tippen.';

  @override
  String get sortLease => 'Pacht';

  @override
  String get sortOutput => 'Produktion';

  @override
  String get sortQuality => 'Qualität';

  @override
  String get staffSupplies => 'Mitarbeiterversorgung';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Gut versorgte Mitarbeiter steigern die gesamte Produktion: +$p1 % für jeden gedeckten Bedarf. Ein voller Balken hält $p2 Tage; der gesamte Bonus gilt, solange er mindestens halb voll ist. Neue Bedürfnisse werden mit dem Ausbau des Campus freigeschaltet.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name auf Stufe $level';
  }

  @override
  String get standby => 'BEREITSCHAFT';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 bleibt im Lager';
  }

  @override
  String get storage => 'Lager';

  @override
  String get storageIsFullHexesAndPlants =>
      'Lager voll: Hexfelder und Anlagen lagern nichts mehr ein';

  @override
  String get strong => 'Stark';

  @override
  String get subtle => 'Dezent';

  @override
  String get sugarBeet => 'Zuckerrübe';

  @override
  String get supervisor => 'Aufseher';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Aufseher: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Aufseher';

  @override
  String supervisorsAppointed(Object p1) {
    return 'Aufseher / $p1 zugewiesen';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Geliefert: $p1 $p2';
  }

  @override
  String get supplies => 'Vorräte';

  @override
  String get supply => 'Versorgung';

  @override
  String supplyQty(Object qty) {
    return '$qty versorgen';
  }

  @override
  String get surveyFailed => 'Erkundung fehlgeschlagen';

  @override
  String get surveyHeatmap => 'Erkundungs-Heatmap';

  @override
  String get surveyHere => 'Hier erkunden';

  @override
  String get surveySettings => 'Erkundungseinstellungen';

  @override
  String surveyTax(Object p1) {
    return 'Erkundungssteuer: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Erkundungen werden von der Regierung durchgeführt. Sie prüft, wie fortgeschritten dein Unternehmen ist, und erlaubt mit dem Wachstum größere Erkundungen. Merkwürdigerweise zählt dafür dein Campus.';

  @override
  String get switchProduct => 'Produkt wechseln';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Produkt wechseln (kostet eine Pachtverlängerung)';

  @override
  String get switchedOffSwitchItOnTo =>
      'Ausgeschaltet. Schalte es ein, damit es arbeitet.';

  @override
  String get system => 'System';

  @override
  String get systemBuysAtBid => 'System kauft zu (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Systempreis $p1$p2 (keine höheren Kaufaufträge)';
  }

  @override
  String get systemSellsAtAsk => 'System verkauft zum (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 Buchstaben, Ziffern, Leerzeichen und . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Weiter';

  @override
  String get tRequired => 'Erforderlich';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Campus';

  @override
  String get tabCompany => 'Unternehmen';

  @override
  String get tabCountries => 'Länder';

  @override
  String get tabHexes => 'Hexfelder';

  @override
  String get tabLeaderboard => 'Bestenliste';

  @override
  String get tabMap => 'Karte';

  @override
  String get tabMarket => 'Markt';

  @override
  String get tabProduction => 'Produktion';

  @override
  String get tabRewards => 'Belohnungen';

  @override
  String get tabStorage => 'Lager';

  @override
  String get tabTantalum => 'Tantal';

  @override
  String get tantalum => 'Tantal';

  @override
  String get tantalum180m => 'Tantal-180m';

  @override
  String get tantalumRank => 'Tantal-Rang';

  @override
  String get tapTheTopBarToOpen =>
      'Tippe auf die obere Leiste, um Firma zu öffnen';

  @override
  String get termsOfUse => 'Nutzungsbedingungen';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Textfarbe';

  @override
  String get thankYouAModeratorWillLook =>
      'Danke. Ein Moderator wird sich das ansehen.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Die Campus-Bilder und kleinen Symbole wurden für dieses Spiel gezeichnet. Die anderen Bilder sind Fotos, die gemäß den untenstehenden Lizenzen verwendet werden (zugeschnitten und skaliert). Tippe auf ein Bild, um den Quellenlink zu kopieren.';

  @override
  String get theEducationQueue => 'Ausbildungswarteschlange';

  @override
  String get theGesturePillOrTheBack =>
      'Die Gestenleiste oder Zurück-/Home-Tasten. Wische vom unteren Rand nach oben, um sie zu verwenden.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'Das Hexfeld wird entfernt und der Platz frei. Du erhältst 30 % des verbleibenden Pachtwerts zurück: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'Das Hexfeld ist $p1 m entfernt: Baue innerhalb von 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Die Hexfelder werden freigegeben und jeder kann dort bauen. Du erhältst ꞓ$p1 zurück (30 % der restlichen Pachtwerte).';
  }

  @override
  String get theLast7DaysTapA =>
      'Die letzten 7 Tage. Tippe auf einen Ort, um ihn auf der Karte zu sehen.';

  @override
  String get theMapButtons => 'Kartenschaltflächen';

  @override
  String get theMapShowsUnderTheBottom =>
      'Die Karte erscheint unter den unteren Tabs; andere Seiten haben ihren eigenen Hintergrund';

  @override
  String get theMoreTabHoldsEveryOther =>
      'Unter Mehr findest du alle weiteren Seiten und die Einstellungen. In den Einstellungen kannst du deine Lieblingstabs unten anheften. Dieses Tutorial ist jederzeit wieder verfügbar: Mehr › Einstellungen › Spiel › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'Die Firma mit der höchsten Produktion. Die Tantal-Bestenliste bewertet die Mengen, die Firmen in Forschung investiert haben.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Die Gesamtpunktzahlen aller Unternehmen eines Landes addiert.';

  @override
  String get theQueueIsFullWaitFor =>
      'Warteschlange voll: Warte auf einen freien Platz';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'Das seltenste bekannte natürliche Isotop: Niemand hat je seinen Zerfall beobachtet. Dein Isotopenlabor stellt es aus Tantal und Supercomputern her. Es kann nicht verkauft werden, sondern nur produziert und in die Dunkle-Materie-Forschung auf dem Campus investiert werden. Jede Stufe erhöht dauerhaft die gesamte Produktion um 1 %. Die Forschung wird freigeschaltet, wenn alle 500 Aufseher einen Masterabschluss haben (Campus-Stufe 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Die echte Welt ist deine Karte. Du führst ein Unternehmen: Finde gutes Land, pachte Hexfelder darauf und verkaufe ihre Erzeugnisse.\n\nDieses Tutorial findest du jederzeit unter Mehr › Einstellungen › Spiel › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Schiebe dann zum Bauen.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Diese Version enthält keine Bilder von Dritten.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Diese Änderung kostet ꞓ$p1 (du hast ꞓ$p2). Jede weitere Änderung kostet ꞓ$p3 mehr.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Das produzieren deine Hexfelder. Am Anfang sind es Zuckerrüben: Sie wachsen fast überall gut und jedes Unternehmen kann sie verwenden. Später wählst du hier andere Rohstoffe und daneben weitere Kategorien.';

  @override
  String get thisNeedsPreciseLocation =>
      'Dafür ist ein genauer Standort erforderlich';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Um dies zu erreichen: ꞓ$p1$p2, Zentrallager-Stufe $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Die heutige Belohnung gehört dir. Komm morgen wieder.';

  @override
  String get todayYouGet => 'Heute erhältst du';

  @override
  String get tooFar => 'Zu weit entfernt';

  @override
  String get topBar => 'Obere Leiste';

  @override
  String topUpdates(Object top) {
    return 'Top $top · Aktualisierung alle 5 Minuten';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · Aktualisierung alle 5 Minuten';
  }

  @override
  String get train => 'Ausbilden';

  @override
  String get trainASupervisor => 'Supervisor ausbilden';

  @override
  String trainingFor(Object p1) {
    return 'Ausbildung für $p1';
  }

  @override
  String get trainingSlot => 'Ausbildungsplatz:';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get turnOnLocation => 'Standort einschalten';

  @override
  String get turnOnPreciseLocation => 'Genauen Standort einschalten';

  @override
  String get tutorial => 'Anleitung';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String get unlink => 'Verknüpfung aufheben';

  @override
  String unlink2(Object p1) {
    return 'Verknüpfung mit $p1 trennen?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 getrennt.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Freigeschaltet auf Campus-Stufe $p1';
  }

  @override
  String get unlockFullGame => 'Vollversion freischalten';

  @override
  String get unlocks => 'Schaltet frei';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Wird bei Campus $p1 freigeschaltet';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Bis zu +$p1 % bei vollständig gedecktem Bedarf';
  }

  @override
  String get update => 'Aktualisieren';

  @override
  String get updatedTerms => 'Aktualisierte Bedingungen';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Aktualisiert die aktuelle Heatmap sofort.';

  @override
  String get upgradeFailed => 'Upgrade fehlgeschlagen';

  @override
  String upgradeToLevel(Object level) {
    return 'Auf Stufe $level verbessern';
  }

  @override
  String get usePreciseLocation => 'Genauen Standort verwenden';

  @override
  String get outputH => 'Produktion / h';

  @override
  String get valueH => 'Wert / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Wert / h: $value ohne Aufseher';
  }

  @override
  String get view => 'Ansehen';

  @override
  String get visit => 'Besuchen';

  @override
  String get visitDone =>
      'Besuch abgeschlossen: Dein Unternehmen produziert diese Woche mit voller Leistung';

  @override
  String get visitToGetBackTo100 =>
      'Besuche den Ort, um wieder 100 % zu erreichen';

  @override
  String get waiting => 'Wartend';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Warte auf $p1 im Zentrallager.';
  }

  @override
  String get waitingForLocation => 'Warten auf deinen Standort…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Wartet · bereit in $p1';
  }

  @override
  String get warning => 'WARNUNG';

  @override
  String get weeklyVisit => 'Wöchentlicher Besuch';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Willkommen zurück! Die Löschung deiner Firma wurde abgebrochen.';

  @override
  String welcomeName(Object name) {
    return 'Willkommen, $name!';
  }

  @override
  String get welcomeToOpenres => 'Willkommen bei OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'Worüber dich das Spiel informiert';

  @override
  String get whenTheStatusBarShowsThe =>
      'Wenn die Statusleiste sichtbar ist, läuft die Karte dahinter statt unter einem einfarbigen Streifen.';

  @override
  String get whyAreYouReportingItA =>
      'Warum meldest du sie? Ein Moderator prüft die Meldung; der Firma wird nicht mitgeteilt, wer sie gemeldet hat.';

  @override
  String get workingItTakesItsInputsFrom =>
      'In Betrieb: Verarbeitet Rohstoffe aus dem Zentrallager und lagert die Produkte dort wieder ein.';

  @override
  String worth(Object p1) {
    return 'Wert $p1';
  }

  @override
  String get you => 'Du';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Du verbrauchst mehr Strom, als du produzierst';

  @override
  String get youCanLinkItAgainLater =>
      'Du kannst es später erneut verknüpfen. Die Firma muss eine weitere Anmeldemöglichkeit behalten.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Du kannst am $p1 wieder umziehen.';
  }

  @override
  String get youGotToday => 'Heute erhalten';

  @override
  String get youHave => 'Du hast';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Du hast $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Du hast keine geeigneten Aufseher für diese Ausbildung';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Du hast gestern verpasst, aber deine Serie läuft noch. Hole die heutige Belohnung ab, um sie zu halten.';

  @override
  String get youWillPay => 'Du zahlst:';

  @override
  String get youWillReceive => 'Du erhältst:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Dein Campus erlaubt bis zu $p1 m: 100 m pro Campus-Stufe (5 km bei Campus 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Dein Campus hat 50 Stufen. Jede kostet Credits und Materialien aus dem Lager und schaltet neue Rohstoffe und Anlagen frei. Besuche ihn einmal pro Woche innerhalb von 200 m. Jede versäumte Woche senkt deine Produktion um 10 %, bis auf mindestens 30 %.';

  @override
  String get yourCampusHighest => 'Dein Campus hat die höchste Stufe erreicht';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Dein Campus ist der Stammsitz deines Unternehmens: 7 Hexfelder, die sich vom Zeltlager zum Firmenkomplex entwickeln. Öffne die Karte und platziere ihn wie ein Hexfeld innerhalb von 100 m um dich.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Dein Campus ist dein Zuhause auf der Karte. Verschiebe die Karte, bis das Fadenkreuz an der gewünschten Stelle innerhalb des Kreises um dich liegt. Schiebe dann hier, um ihn zu platzieren.';

  @override
  String get yourCampusMovesToThese72 =>
      'Dein Campus zieht auf diese 7 Hexfelder. Der Umzug dauert 24 Stunden. Anlagen pausieren bis zum Abschluss, Hexfelder produzieren weiter. Vorher kannst du den Umzug jederzeit abbrechen. Der nächste Umzug ist 30 Tage nach Abschluss möglich.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Dein Campus belegt diese 7 Hexfelder. Du kannst ihn einmal im Monat umziehen.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Dein Unternehmen und alle Daten (Campus, Hexfelder, Anlagen, Lager) werden in $p1 Tagen gelöscht. Eine Anmeldung in diesem Zeitraum bricht die Löschung ab. Der Firmenname wird wieder frei.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Dein Unternehmen und alle Daten (Campus, Hexfelder, Anlagen, Lager) werden jetzt gelöscht. Dies kann nicht rückgängig gemacht werden. Der Firmenname wird wieder frei.';

  @override
  String get yourCompanyCardWithItsStats => 'Deine Firmenkarte mit Statistiken';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Dein Unternehmen ist bereits zur Löschung am $p1 vorgemerkt. Eine erneute Anmeldung bricht die Löschung ab.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Dein Unternehmen heißt jetzt $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Dein Unternehmen wird am $p1 gelöscht. Melde dich vorher an, um dies abzubrechen.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Deine Credits werden weder in der oberen Leiste noch auf der Karte angezeigt';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Deine Hexfelder füllen rund um die Uhr das Zentrallager. Tippe auf deine Zuckerrüben und verkaufe einige. Das Lager hat eine gemeinsame Kapazität für alle Waren; bei vollem Lager stoppt die Produktion. Baue es deshalb beim Wachsen aus.';

  @override
  String get yourLocation => 'Dein Standort';

  @override
  String get yourPassword => 'Dein Passwort';

  @override
  String get yourPlants => 'Deine Anlagen';

  @override
  String get yours => 'deine';

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Herauszoomen';

  @override
  String nextVisitWithin(String duration) {
    return 'Nächster Besuch innerhalb von $duration';
  }

  @override
  String requiredAmount(String amount) {
    return '$amount erforderlich';
  }

  @override
  String achievementsOf(String name) {
    return '$name: Erfolge';
  }

  @override
  String levelsCount(String count) {
    return '$count Stufen';
  }

  @override
  String get age => 'Alter';

  @override
  String daysShort(String n) {
    return '$n T.';
  }

  @override
  String get overallRank => 'Gesamtrang';

  @override
  String get hexesRank => 'Hexfeld-Rang';

  @override
  String qualityShort(String q) {
    return 'Q $q%';
  }

  @override
  String get newUpdateAvailable => 'Neues Update verfügbar';

  @override
  String fastestRefreshRate(String hz) {
    return 'Die höchste Bildwiederholrate des Displays verwenden$hz. Flüssiger, aber höherer Akkuverbrauch.';
  }

  @override
  String newVersionReady(String app) {
    return 'Eine neue Version von $app ist bei Google Play verfügbar. Aktualisiere jetzt für die neuesten Korrekturen und Funktionen.';
  }

  @override
  String get best => 'beste';

  @override
  String get thirtyDayBonus => '30-Tage-Bonus';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Wird auf Campus-Stufe $level freigeschaltet';
  }

  @override
  String get sevenDayBonus => '7-Tage-Bonus';

  @override
  String get notifOrderFilled => 'Kaufauftrag erfüllt';

  @override
  String get notifEducationDone => 'Ausbildung abgeschlossen';

  @override
  String get notifLeasesEnding => 'Pachtverträge enden in 3 Tagen';

  @override
  String get notifCampusMoved => 'Campus verlegt';

  @override
  String get notifStorageFilling => 'Zentrallager füllt sich';

  @override
  String get notifStorageFull => 'Zentrallager voll';

  @override
  String get bestPriceOnly => 'Nur bester Preis';

  @override
  String upToPercentLess(Object pct) {
    return 'Bis zu $pct % weniger';
  }

  @override
  String get googleNotSetUpVersion =>
      'Google-Anmeldung ist für diese App-Version noch nicht eingerichtet (Fehler 10).';

  @override
  String get noConnectionGoogle =>
      'Keine Verbindung zu Google. Prüfe dein Internet und versuche es erneut.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Google-Anmeldung fehlgeschlagen ($code). Bitte erneut versuchen.';
  }

  @override
  String get appleSignInFailed =>
      'Anmeldung mit Apple fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get signInFailed => 'Anmeldung fehlgeschlagen';

  @override
  String get couldNotReachServer =>
      'Server nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String serverError(String code) {
    return 'Serverfehler ($code)';
  }

  @override
  String get couldNotDoThat => 'Aktion fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get downToSystemPrice => 'Bis zum Systempreis';

  @override
  String get reportReasonInsults =>
      'Beleidigungen, Hassrede, Schimpfwörter, Verspottung anderer, sexualisierte Ausdrücke oder Propaganda';

  @override
  String get gameAlerts => 'Spielbenachrichtigungen';

  @override
  String get solarFarm => 'Solarpark';

  @override
  String get windFarm => 'Windpark';

  @override
  String get reasonOffensiveName => 'Beleidigender Firmenname';

  @override
  String get reasonCheating => 'Betrug';

  @override
  String get reasonCheatingDetail =>
      'Gefälschter Standort, Bots oder mehrere Unternehmen';

  @override
  String get reasonSomethingElse => 'Etwas anderes';

  @override
  String get reasonSomethingElseDetail =>
      'Etwas anderes, das ein Moderator prüfen sollte';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Pachtverträge verlängert: jeweils 90 Tage',
      one: '1 Pachtvertrag verlängert: jeweils 90 Tage',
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
      other: '$countString Pachtverträge kündigen',
      one: '1 Pachtvertrag kündigen',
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
      other: '$countString Pachtverträge gekündigt: $refund zurückerstattet',
      one: '1 Pachtvertrag gekündigt: $refund zurückerstattet',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Unbekannter Urheber';

  @override
  String get gpsPrivacyText =>
      'OpenRes spielt auf einer echten Karte und nutzt deinen Standort nur, während die App geöffnet ist: um deine Umgebung auf der Karte anzuzeigen und Entfernungen bei Erkundungen, Bauvorhaben und Campus-Besuchen zu prüfen.\n\nDein Standort wird nur bei diesen Aktionen an den Spielserver gesendet. Er wird niemals für Werbung verwendet oder verkauft und nicht erfasst, wenn die App geschlossen ist. Andere Spieler sehen nur deine platzierten Hexfelder und Campusgelände, nicht deinen Standort.\n\nMehr unter Mehr › Datenschutzrichtlinie.';

  @override
  String get noSupervisorBase =>
      'Kein Supervisor: Dieses Hexfeld produziert die Grundmenge';

  @override
  String get supervisorAppointed => 'Supervisor zugewiesen';

  @override
  String get supervisorWentBack => 'Supervisor ist zum Campus zurückgekehrt';

  @override
  String get startPlaying => 'Spiel starten';

  @override
  String get nothingHereYet => 'Hier ist noch nichts';

  @override
  String get heatmapClassic => 'Klassisch';

  @override
  String get heatmapCold => 'Kalt';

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
      'Addiere Baupreis und Pacht und teile durch Wert / h: So viele Stunden dauert es, die Kosten wieder einzuspielen. Eine Pacht läuft 2.160 Stunden, also solltest du deutlich darunter bleiben, da beim Verkauf Steuern anfallen.';

  @override
  String get catRawOres => 'Roherze';

  @override
  String get catForestry => 'Forstwirtschaft';

  @override
  String get catAgriculture => 'Landwirtschaft';

  @override
  String get catLivestock => 'Viehzucht';

  @override
  String get catFish => 'Fisch';

  @override
  String get catPower => 'Energie';

  @override
  String get groupRawMaterials => 'Rohstoffe';

  @override
  String get groupProducts => 'Produkte';

  @override
  String get groupSpecial => 'Spezial';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veteran';

  @override
  String get achTitleBalance => 'Wirtschaftsmagnat';

  @override
  String get achTitleValue => 'Highscore';

  @override
  String get achTitleHexes => 'Grundbesitzer';

  @override
  String get achTitlePlants => 'Industrieller';

  @override
  String get achTitleMasters => 'Akademie';

  @override
  String get achTitleTantalum => 'Isotopenjäger';

  @override
  String get achTitleDarkMatter => 'Dunkle Materie';

  @override
  String get achTitleSurveys => 'Landvermesser';

  @override
  String get achTitleTrader => 'Händler';

  @override
  String get achTitleStorage => 'Lagerverwalter';

  @override
  String get achTitleStreak => 'Treuer Spieler';

  @override
  String get achDescCampus => 'Campus-Stufe erreichen';

  @override
  String get achDescAge => 'Kontoalter';

  @override
  String get achDescBalance => 'Kontostand';

  @override
  String get achDescValue => 'Unternehmenswert';

  @override
  String get achDescHexes => 'Gepachtete Hexfelder';

  @override
  String get achDescPlants => 'Gesamte Fabrikstufen';

  @override
  String get achDescMasters => 'Aufseher mit Masterabschluss';

  @override
  String get achDescTantalum => 'Hergestelltes Tantal-180m';

  @override
  String get achDescDarkMatter => 'Stufe der Dunkle-Materie-Forschung';

  @override
  String get achDescSurveys => 'Staatliche Erkundungen';

  @override
  String get achDescTrader => 'Markthandel';

  @override
  String get achDescStorage => 'Stufe des Zentrallagers';

  @override
  String get achDescStreak => 'Serie täglicher Belohnungen';

  @override
  String get achLabelCampus => 'Campus-Stufe';

  @override
  String get achLabelAge => 'Tage';

  @override
  String get achLabelBalance => 'Kredite';

  @override
  String get achLabelValue => 'Wert';

  @override
  String get achLabelHexes => 'Hexfelder';

  @override
  String get achLabelPlants => 'Fabrikstufen';

  @override
  String get achLabelMasters => 'Masterabschlüsse';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Forschungsstufe';

  @override
  String get achLabelSurveys => 'Erkundungen';

  @override
  String get achLabelTrader => 'Handelsgeschäfte';

  @override
  String get achLabelStorage => 'Lagerstufe';

  @override
  String get achLabelStreak => 'Serientage';

  @override
  String get achTitleQuests => 'Aufgabenprofi';

  @override
  String get achDescQuests => 'Abgeschlossene Tagesaufgaben';

  @override
  String get achLabelQuests => 'Aufgaben';

  @override
  String get achTitleDeliveries => 'Kurier';

  @override
  String get achDescDeliveries => 'Ausgeführte Lieferungen';

  @override
  String get achLabelDeliveries => 'Lieferungen';

  @override
  String get achTitleSupplies => 'Fürsorger';

  @override
  String get achDescSupplies => 'Personal versorgt, jede volle Anzeige';

  @override
  String get achLabelSupplies => 'Gefüllte Anzeigen';

  @override
  String get achTitleMoves => 'Nomade';

  @override
  String get achDescMoves => 'Campus-Umzüge';

  @override
  String get achLabelMoves => 'Umzüge';

  @override
  String get achTitleBeta => 'Closed-Beta-Tester';

  @override
  String get achDescBeta => 'Im geschlossenen Test mitgespielt';

  @override
  String get achTitleCredits => 'Abspann';

  @override
  String get achDescCredits => 'Bildnachweise angesehen';

  @override
  String get achTitleLegal => 'Das Kleingedruckte';

  @override
  String get achDescLegal =>
      'Nutzungsbedingungen und Datenschutzerklärung gelesen';

  @override
  String get achTitlePolyglot => 'Polyglott';

  @override
  String get achDescPolyglot => 'Das Spiel in jeder Sprache gespielt';

  @override
  String get achHiddenLabel => 'Versteckter Erfolg';

  @override
  String get achBetaThanks =>
      'Danke, dass du im geschlossenen Test gespielt und beim Aufbau von OpenRes geholfen hast!';

  @override
  String get highestLevel => ' (höchste)';

  @override
  String get creditGroupFlags => 'Flaggen und App-Symbole';

  @override
  String get creditGroupMapData => 'Kartendaten';

  @override
  String get publicDomain => 'Gemeinfrei';

  @override
  String get durExpired => 'abgelaufen';

  @override
  String durDaysHours(String days, String hours) {
    return '$days Tage $hours h';
  }

  @override
  String durDays(String days) {
    return '$days Tage';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min Min. $sec Sek.';
  }

  @override
  String durSec(String sec) {
    return '$sec Sek.';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days T. $hours Std.';
  }

  @override
  String leaseH(String hours) {
    return '$hours Std.';
  }

  @override
  String durMin(String min) {
    return '$min Min.';
  }

  @override
  String durHours(String hours) {
    return '$hours Std.';
  }

  @override
  String get leaseRenewed90 => 'Pacht verlängert: 90 Tage';

  @override
  String buyFromSystemAt(String price) {
    return 'Vom System für $price kaufen';
  }

  @override
  String get creditGroupItems => 'Gegenstände';

  @override
  String get creditGroupPlants => 'Fabriken';

  @override
  String get creditGroupOperations => 'Betriebe';

  @override
  String get creditGroupLand => 'Land';

  @override
  String get todaysQuests => 'HEUTIGE QUESTS';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done von $total geliefert';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count Aufseher';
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
      other: '$countString Ausbildungsplätze',
      one: '1 Ausbildungsplatz',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Einen für $name ausbilden';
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
      other: '$countString Tabs angeheftet',
      one: '1 Tab angeheftet',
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
      other: '$countString Sekunden',
      one: '$countString Sekunde',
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
      other: '$countString Pachtverträge laufen in $days Tagen ab',
      one: '1 Pachtvertrag läuft in $days Tagen ab',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count ausgewählt';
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
      other: '$countString Hexfelder',
      one: '1 Hexfeld',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount pro Stunde';
  }

  @override
  String get iDontAgree => 'Ich stimme nicht zu';

  @override
  String streakAmount(String amount) {
    return ' · Serie: $amount';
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
      other: '$countString neue Hexes pachten',
      one: '1 neues Hex pachten',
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
      other: '$countString staatliche Erkundungen durchführen',
      one: '1 staatliche Erkundung durchführen',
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
      other: '$countString Produktionsanlagen bauen oder verbessern',
      one: '1 Produktionsanlage bauen oder verbessern',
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
      other: '$countString Aufseher zur Ausbildung schicken',
      one: '1 Aufseher zur Ausbildung schicken',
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
      other: '$countString Handelsgeschäfte am Markt abschließen',
      one: '1 Handel am Markt abschließen',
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
      other: '$countString Hex-Pachten verlängern',
      one: '1 Hex-Pacht verlängern',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Deinen Campus besuchen';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Aufseher Hexes zuweisen',
      one: '1 Aufseher einem Hex zuweisen',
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
      other: '$countString Kaufaufträge am Markt aufgeben',
      one: 'Einen Kaufauftrag am Markt aufgeben',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Mindestens 1 km von deinem Campus entfernt erkunden';

  @override
  String get questPlaceCampus => 'Deinen Campus platzieren';

  @override
  String surveysDist(String dist) {
    return 'Erkundungen $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus-Stufe $level erreicht!';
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
      other: ' und $countString Bücher',
      one: ' und 1 Buch',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' pro $unit';
  }

  @override
  String get restartForLanguage =>
      'Bitte starte die App neu, damit die Sprachänderung wirksam wird.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
