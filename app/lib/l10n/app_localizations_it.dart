// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Un esagono il cui affitto scade viene perso. Il rinnovo lo riporta a 90 giorni.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Un supervisore aumenta la produzione di un esagono e la formazione lo rende più efficiente. Ogni livello del Campus ne aggiunge altri 10. La formazione richiede libri e crediti e ogni fase parte dalla precedente.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Un supervisore migliora la produzione di un esagono: +25 % anche senza formazione, fino a +200 % con un master. Tocca Assegna per inviare automaticamente il tuo miglior supervisore disponibile.';

  @override
  String get above => 'Sopra: ';

  @override
  String get account => 'Account';

  @override
  String get achievements => 'Obiettivi';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Obiettivi: $p1 su $p2';
  }

  @override
  String get active => 'ATTIVO';

  @override
  String get activityLog => 'Registro attività';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Aggiunge un valore di ꞓ$p1 all\'ora';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Aggiunge un valore di ꞓ$p1 all\'ora al livello 1';
  }

  @override
  String get all => 'Tutti';

  @override
  String get allLevels => 'Tutti i livelli';

  @override
  String get allowLocation => 'Consenti posizione';

  @override
  String get allowPreciseLocation => 'Consenti posizione precisa';

  @override
  String get alongTheTopTheSatelliteHides =>
      'In alto il satellite mostra o nasconde i colori della prospezione e l\'esagono mostra o nasconde esagoni e Campus. A destra: torna alla tua posizione, aumenta o diminuisci lo zoom. Puoi anche ingrandire con due dita.';

  @override
  String get alreadyHere => 'Già qui';

  @override
  String get alwaysPresent => 'Sempre visibile';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 all\'ora';
  }

  @override
  String get anotherCompany => 'un\'altra azienda';

  @override
  String get appAppearance => 'Aspetto dell\'app';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple è collegato su un iPhone. Accedi qui con Google.';

  @override
  String get appoint => 'Assegna';

  @override
  String get appointed => 'Assegnato';

  @override
  String get atTheBestPrice => 'Al prezzo migliore';

  @override
  String get back => 'Indietro';

  @override
  String get backToHexes => 'Torna agli esagoni';

  @override
  String get backgroundColour => 'Colore sfondo';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Prima di costruire vedi la qualità, il Valore / h, il costo di costruzione e l\'affitto di 90 giorni. $p1';
  }

  @override
  String get beforeYouPlay => 'Prima di giocare';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Prezzo migliore $p1$p2: $p3 acquista $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Nero: schermate completamente nere (risparmia batteria sugli schermi OLED).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 libri · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 libri';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 libri · $p3 · +$p4 % su un esagono';
  }

  @override
  String get bottomBar => 'Barra inferiore';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Acquistati $qty × $name';
  }

  @override
  String get build => 'Costruisci';

  @override
  String get buildAPlant => 'Costruisci un impianto';

  @override
  String get buildFailed => 'Costruzione non riuscita';

  @override
  String get buildHere => 'Costruisci qui';

  @override
  String get buildYourFirstHex => 'Costruisci il tuo primo esagono';

  @override
  String get buildingFailedTheHexIsOut =>
      'Costruzione non riuscita: l\'esagono è fuori portata.';

  @override
  String built(Object p1) {
    return '$p1 costruito!';
  }

  @override
  String get buyOrder => 'Ordine di acquisto';

  @override
  String get byTappingIAgreeYouAccept =>
      'Toccando «Accetto» accetti i Termini di utilizzo e l\'Informativa sulla privacy.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · livello Campus $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Livello $lv';
  }

  @override
  String get campusLevels => 'Livelli del Campus';

  @override
  String get campusMoveStarted24Hours =>
      'Trasferimento del Campus avviato: 24 ore';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus in trasferimento qui';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus posizionato. Benvenuto in OpenRes!';

  @override
  String get cancel => 'Annulla';

  @override
  String get cancelFullRefund => 'Annulla, rimborso completo';

  @override
  String get cancelLease => 'Annullare l\'affitto?';

  @override
  String get cancelLease2 => 'Annulla l\'affitto';

  @override
  String get cancelMove => 'Annulla trasferimento';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Annullato: restituiti $p1 libri e $p2';
  }

  @override
  String get centralStorage => 'Magazzino centrale';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Il Magazzino centrale è vuoto.\nCostruisci esagoni sulla mappa per produrre materie prime.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Livello Magazzino centrale $p1';
  }

  @override
  String get changeCompanyName => 'Cambia nome dell\'azienda';

  @override
  String get changeName => 'Cambia nome';

  @override
  String get cheatingNotAllowed => 'Vietato barare';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Controlla la connessione Internet e riprova.';

  @override
  String get choosePlace => 'Scegli luogo';

  @override
  String get claim => 'Riscatta';

  @override
  String get claimOnceADayTheReward2 =>
      'Riscatta la ricompensa una volta al giorno. Cresce nei giorni 7, 14 e 30, con un bonus ogni 7° e 30° giorno. Un giorno saltato viene perdonato; due consecutivi fanno ripartire la serie dal giorno 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Riscatta ogni giorno la ricompensa per mantenere la serie: aumenta e offre un bonus ogni 7° e 30° giorno. Un giorno saltato viene perdonato; due azzerano la serie. Sotto trovi 3 missioni al giorno, ciascuna ricompensata al completamento; una è sempre veloce.';

  @override
  String get claimTodaySReward => 'Riscatta la ricompensa di oggi';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Icone di orologio, batteria e notifiche. Scorri verso il basso dal bordo superiore per vederle.';

  @override
  String get close => 'Chiudi';

  @override
  String get colorPalette => 'Tavolozza colori';

  @override
  String get colorsMapPanelsFullScreen =>
      'Colori · pannelli della mappa · schermo intero';

  @override
  String get comeWithin200MOnceA2 =>
      'Avvicinati entro 200 m dal tuo Campus una volta alla settimana. Ogni settimana mancata riduce la produzione aziendale del 10 % (mai sotto il 30 %).';

  @override
  String get comingSoon => 'Prossimamente!';

  @override
  String get companies => 'Aziende';

  @override
  String get companiesThatBuildWithin30S =>
      'Le aziende che costruiscono a meno di 30 s l\'una dall\'altra condividono un esagono.';

  @override
  String get company => 'Azienda';

  @override
  String get companyName => 'Nome azienda';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Nome azienda, livello Campus e crediti';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Nome azienda · account collegati · elimina';

  @override
  String get confirm => 'Conferma';

  @override
  String get connected => 'Collegato';

  @override
  String get connectedAccounts => 'Account collegati';

  @override
  String get connectedTapToUnlink => 'Collegato. Tocca per scollegare.';

  @override
  String get copied => 'Copiato';

  @override
  String get couldNotCancel => 'Impossibile annullare. Riprova.';

  @override
  String get couldNotClaim => 'Impossibile riscuotere';

  @override
  String get couldNotClaimTheRewardTry =>
      'Impossibile riscattare la ricompensa. Riprova.';

  @override
  String get couldNotDoThatCheckYour =>
      'Operazione non riuscita. Controlla la connessione e riprova.';

  @override
  String get couldNotGetYourLocation => 'Impossibile ottenere la tua posizione';

  @override
  String get couldNotLoad => 'Impossibile caricare';

  @override
  String get couldNotLoadThePrices => 'Impossibile caricare i prezzi';

  @override
  String get couldNotLoadYourPlants => 'Impossibile caricare i tuoi impianti.';

  @override
  String get couldNotMoveItTryAgain => 'Impossibile spostarlo. Riprova.';

  @override
  String get couldNotPlaceIt => 'Impossibile posizionarlo';

  @override
  String get couldNotReachTheServer => 'Impossibile raggiungere il server.';

  @override
  String get couldNotRenew => 'Rinnovo non riuscito';

  @override
  String get couldNotSell => 'Vendita non riuscita';

  @override
  String get couldNotSendTheReport => 'Impossibile inviare la segnalazione';

  @override
  String get couldNotShipTheGoodsTry =>
      'Impossibile spedire le merci. Riprova.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Impossibile effettuare il rifornimento. Riprova.';

  @override
  String get country => 'Paese';

  @override
  String get create => 'Crea';

  @override
  String get credits => 'Crediti';

  @override
  String get currentPassword => 'Password attuale';

  @override
  String dLeft(Object p1) {
    return 'Restano $p1 g';
  }

  @override
  String get dailyReward => 'Ricompensa giornaliera';

  @override
  String get darkMatter => 'Materia oscura';

  @override
  String get darker => 'Più scuro';

  @override
  String day(Object p1) {
    return 'Giorno $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Giorno $p1: aggiunti ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String deliver(Object p1, Object p2) {
    return 'Consegna $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Consegnato: $amount';
  }

  @override
  String get deliveryQuests => 'MISSIONI DI CONSEGNA';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Le missioni di consegna si sbloccano al livello Campus $p1';
  }

  @override
  String get display => 'Schermo';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Sposta la mappa finché il mirino non è su un punto promettente dentro il cerchio intorno a te. Il pulsante si attiva quando l\'esagono è a portata: toccalo.';

  @override
  String get dueNow => 'Da fare ora';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Ogni tipo può essere disattivato e limitato al giorno (oppure Illimitato).';

  @override
  String get editMyOrder => 'Modifica il mio ordine';

  @override
  String get educationLabel => 'Formazione';

  @override
  String get educationQueue => 'Coda di formazione';

  @override
  String get efficiency => 'Efficienza';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % efficienza';
  }

  @override
  String get empty => 'Vuoto';

  @override
  String get enableNotifications => 'Attiva notifiche';

  @override
  String get enterCompanyName => 'Inserisci il nome dell\'azienda';

  @override
  String get enterPassword => 'Inserisci una password';

  @override
  String errorWith(Object error) {
    return 'Errore: $error';
  }

  @override
  String get eventTypes => 'Tipi di eventi';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Ogni livello Campus fornisce 10 supervisori. Mandane uno a un corso con i tuoi libri: tocca Forma. I livelli superiori offrono bonus maggiori. Un supervisore in formazione continua a lavorare sul proprio esagono con il vecchio livello e riceve il nuovo bonus al termine. Assegna invia sempre il migliore libero, quindi richiama e riassegna un supervisore appena formato.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Tutti hanno raggiunto il livello massimo di formazione.';

  @override
  String get everyoneQueued =>
      'Tutti i supervisori idonei alla formazione sono già in coda';

  @override
  String get everythingACompanyMakesInAn =>
      'Tutto ciò che un\'azienda produce in un\'ora (esagoni e impianti), valutato ai prezzi di mercato.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Qui trovi tutto ciò che hai in affitto. Un contratto dura 90 giorni: rinnovalo in tempo o perderai l\'esagono. I nuovi esagoni costano poco all\'inizio e raggiungono il prezzo pieno al livello Campus 10: costruiscine molti presto.\n\nUn supervisore aumenta la produzione di un esagono: +25 % senza formazione, fino a +200 % con un master. Tocca le barbabietole da zucchero per assegnarne uno.';

  @override
  String get findAPictureOrAuthor => 'Trova immagine o autore';

  @override
  String get findAnItem => 'Trova oggetto';

  @override
  String get findTheBestSpot => 'Trova il posto migliore';

  @override
  String get findingYou => 'Ricerca della tua posizione';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Completato. Una nuova missione arriverà domani.';

  @override
  String get firstChangeFreeThenCredits =>
      'Prima modifica gratuita, poi costa crediti';

  @override
  String get firstNameChangeFree => 'Il primo cambio di nome è gratuito.';

  @override
  String get frameRateGps => 'Frequenza fotogrammi · GPS';

  @override
  String get freePlace => 'Posto libero';

  @override
  String get freeStartATrainingOnThe =>
      'Libero: avvia una formazione dalla pagina Campus';

  @override
  String get full => 'Pieno';

  @override
  String get fullGame => 'Gioco completo';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Tieni fino a $full esagoni invece di $free e fai crescere il campus oltre il livello 5 fino al livello 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Sblocca per $price';
  }

  @override
  String get fullGameFreeCode =>
      'Non puoi pagare ora? Scrivici a support@vrabac.eu e ti invieremo un codice gratuito per lo store.';

  @override
  String get fullGamePending =>
      'Il pagamento non è ancora concluso. Il gioco si sblocca appena lo è.';

  @override
  String get fullGameRestore => 'Ripristina l\'acquisto';

  @override
  String get fullGameSupport =>
      'Sviluppare e mantenere il gioco costa. Sostieni il gioco e sblocca il gioco completo: questo unico acquisto ci fa andare avanti. Grazie!';

  @override
  String get fullGameThanks =>
      'Hai il gioco completo. Grazie per sostenere OpenRes!';

  @override
  String get fullGameUnavailable =>
      'Lo store non è disponibile ora. Riprova più tardi.';

  @override
  String get fullScreen => 'Schermo intero';

  @override
  String get game => 'Gioco';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Le merci arrivano dal Magazzino centrale. Qualsiasi prodotto adatto a un\'esigenza ne riempie la barra in base al valore; ciò che non entra resta in magazzino.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'È stato rilevato un emulatore GPS o uno strumento di falsificazione della posizione.\n\nDisattivalo per riaprire il gioco.';

  @override
  String get gpsRefreshInterval => 'Intervallo di aggiornamento GPS';

  @override
  String get grossProfitH => 'Profitto lordo / h';

  @override
  String get hexesLeased => 'Esagoni in affitto';

  @override
  String hLeft(Object p1) {
    return 'Restano $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Mappa di calore';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Qui compri ciò che ti serve e vendi ciò che produci. Gli acquisti sono esenti da tasse; i venditori pagano dal 5 al 25 % di imposta sulle vendite, più bassa per i prodotti realizzati da poche aziende. Puoi anche piazzare ordini di acquisto e lasciare che altre aziende vendano a te.\n\nI supervisori imparano con i libri. Tocca Libri per comprarne.';

  @override
  String get hexNotFound => 'Esagono non trovato';

  @override
  String get hexes => 'Esagoni';

  @override
  String get hexesAndCampuses => 'Esagoni e campus';

  @override
  String get hexesOnThisSpot => 'Esagoni in questo punto';

  @override
  String get hidden => 'Nascosto';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Nascosto: i tuoi crediti appaiono al centro dei pulsanti della mappa';

  @override
  String get hideBalance => 'Nascondi saldo';

  @override
  String get hideNavigationBar => 'Nascondi barra di navigazione';

  @override
  String get hideStatusBar => 'Nascondi barra di stato';

  @override
  String get hold5SToDelete => 'Tieni premuto 5 s per eliminare';

  @override
  String get holdToSelect => 'Tieni premuto per selezionare';

  @override
  String get howOftenThePhoneReadsYour =>
      'Quanto spesso il telefono rileva la tua posizione (GPS, Wi-Fi, celle telefoniche e sensori di movimento combinati, come Google Maps). 1 s è il più preciso ma consuma più batteria; intervalli lunghi risparmiano energia e il punto continua a muoversi tra i rilevamenti. Nessun GPS quando l\'app è in background. Per la massima precisione, tieni attiva la precisione della posizione Google e la scansione Wi-Fi.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Trasparenza dei pannelli sopra la mappa (pulsanti di prospezione, selettore risorse, barra superiore). Al 100 % i pannelli corrispondono esattamente alla barra di navigazione inferiore.';

  @override
  String get howSupervisorsWork => 'Come funzionano i supervisori';

  @override
  String get iAgree => 'Accetto';

  @override
  String get iconSymbolColour => 'Colore icone e simboli';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Icone, pulsanti, cursori ed evidenziazioni.';

  @override
  String get idle => 'INATTIVO';

  @override
  String get imageCredits => 'Crediti delle immagini';

  @override
  String inH(Object p1) {
    return 'Tra $p1 h';
  }

  @override
  String get inResearch => 'In ricerca';

  @override
  String get inTheAppSSettingsOpen =>
      'Nelle impostazioni dell\'app, apri Autorizzazioni, Posizione, scegli Consenti solo durante l\'uso e attiva Usa posizione precisa.';

  @override
  String get inTraining => 'In formazione';

  @override
  String inTraining2(Object p1) {
    return 'In formazione · $p1';
  }

  @override
  String get interface => 'Interfaccia';

  @override
  String get intlWaters => 'Acque internazionali';

  @override
  String get isItWorthIt => 'Ne vale la pena?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item di un\'altra azienda';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op di un\'altra azienda';
  }

  @override
  String get keepIt => 'Mantieni';

  @override
  String get kwhMakingH => 'kWh prodotti / h';

  @override
  String get kwhUsingH => 'kWh consumati / h';

  @override
  String get language => 'Lingua';

  @override
  String get languageDevice => 'Lingua del dispositivo';

  @override
  String get later => 'Più tardi';

  @override
  String get laterWithABiggerCampus => 'Più avanti, con un Campus più grande';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Affitto in scadenza tra: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Affitto 90 giorni, rinnova';

  @override
  String level(Object p1) {
    return 'Livello $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Livello $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Liv. $level';
  }

  @override
  String get lighter => 'Più chiaro';

  @override
  String get linkAppleAccount => 'Collega il tuo account Apple su iPhone';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get linkGoogleAccount => 'Collega il tuo account Google';

  @override
  String get linkedYouCanSignInWith =>
      'Collegato: ora puoi accedere con questo account.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Collegamento non riuscito. Riprova.';

  @override
  String get location => 'Posizione';

  @override
  String get logABuyer => 'un acquirente';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Acquistati $qty $name per $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Acquistati $qty $name da $seller per $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Costruito un esagono di $name (qualità $quality) per $cost';
  }

  @override
  String get logCampusMove => 'Spostamento del Campus avviato';

  @override
  String get logCampusMoveCancelled => 'Spostamento del Campus annullato';

  @override
  String get logCampusMoved => 'Campus spostato';

  @override
  String get logCampusPlaced => 'Campus posizionato';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus potenziato al livello $level per $cost';
  }

  @override
  String get logCampusVisit => 'Campus visitato';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Ricompensa giornaliera, giorno $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Ricerca sulla materia oscura al livello $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Un supervisore ha iniziato $step ($cost, $books libri)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Abbandonato un esagono di $name ($refund rimborsati)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Abbandonati $n esagoni ($refund rimborsati)';
  }

  @override
  String get logIn => 'Accedi';

  @override
  String get logOut => 'Esci';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Costruito $name per $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name potenziato al livello $level per $cost';
  }

  @override
  String logRename(Object name) {
    return 'Azienda rinominata $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Rinnovato l’affitto di un esagono di $name per $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Rinnovati $n affitti per $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Venduti $qty$unit di $name per $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Venduti $qty di $name a $buyer per $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Magazzino centrale potenziato al livello $level per $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Rilevamento governativo, $radius m, per $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Esagono convertito in $name (qualità $quality) per $cost';
  }

  @override
  String get logToday => 'Oggi';

  @override
  String get logYesterday => 'Ieri';

  @override
  String get look => 'Aspetto';

  @override
  String lv(Object p1) {
    return 'Liv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Produci le merci nei tuoi impianti o acquistale al Mercato, poi spediscile dal Magazzino centrale. Una consegna paga dal 10 al 50 % in più del valore delle merci. Il giorno dopo una missione completata ne arriva un\'altra.';

  @override
  String get makesHour => 'Produzione / ora';

  @override
  String get mapBehindTheStatusBar => 'Mappa dietro la barra di stato';

  @override
  String get mapPanels => 'Pannelli mappa';

  @override
  String get market => 'Mercato';

  @override
  String get marketAboveAsk => 'Sopra il prezzo ASK del sistema.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorizzazione: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorizzazione:';

  @override
  String get marketBackToMarket => 'Torna al Mercato';

  @override
  String get marketBelowBid => 'Sotto il prezzo BID del sistema.';

  @override
  String get marketBuyFromSystem => 'Acquista dal sistema';

  @override
  String get marketBuyOrderPlaced => 'Ordine di acquisto inserito';

  @override
  String get marketBuyOrderUpdated => 'Ordine di acquisto aggiornato';

  @override
  String get marketBuyOrders => 'Ordini di acquisto';

  @override
  String get marketEditBuyOrder => 'Modifica ordine di acquisto';

  @override
  String get marketEscrowNote =>
      'L\'autorizzazione riserva tale importo per eseguire l\'ordine di mercato, come un deposito a garanzia. La quantità non eseguita viene rimborsata all\'annullamento o dopo 2 giorni. Modificare il prezzo mette l\'ordine dietro a quelli più vecchi allo stesso prezzo.';

  @override
  String get marketNoBuyOrders =>
      'Nessun ordine di acquisto dei giocatori per ora.';

  @override
  String get marketNoneInStorage => 'Niente in magazzino';

  @override
  String get marketNoneToSell => 'Non hai nulla da vendere.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Crediti o spazio insufficienti nel Magazzino centrale.';

  @override
  String get marketNothingToSell => 'Niente da vendere';

  @override
  String get marketOrderCancelled => 'Ordine annullato, crediti restituiti';

  @override
  String get marketOrderFailed => 'L\'ordine non è riuscito. Riprova.';

  @override
  String get marketPlaceBuyOrder => 'Inserisci ordine di acquisto';

  @override
  String get marketPlayerPays => 'un giocatore paga';

  @override
  String get marketPricePerUnit => 'Prezzo per unità';

  @override
  String marketQuantity(Object qty) {
    return 'Quantità: $qty';
  }

  @override
  String get marketSalesTax => 'Imposta sulle vendite';

  @override
  String marketSellUpTo(Object amount) {
    return 'Vendi · fino a $amount';
  }

  @override
  String get marketSellingFills =>
      'La vendita soddisfa prima gli ordini migliori, poi il sistema. Il venditore paga l\'imposta sulle vendite; gli acquisti sono esenti. A parità di prezzo viene servito prima l\'ordine più vecchio.';

  @override
  String get marketSortAtoZ => 'Dalla A alla Z';

  @override
  String get marketSortLowestTax => 'Imposta più bassa';

  @override
  String get marketSortYouOwn => 'Possiedi';

  @override
  String get marketSystemPays => 'il sistema paga';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'I venditori pagano un\'imposta sulle vendite dal $minPct al $maxPct %, minima sugli articoli prodotti da poche aziende. Gli acquisti sono esenti.';
  }

  @override
  String get marketTaxShort => 'imposta';

  @override
  String get marketTheSystem => 'Il sistema';

  @override
  String get marketTutBuyBody =>
      'Il sistema vende sempre a questo prezzo e gli acquisti sono esenti. Tocca qui e compra i 10 libri necessari per il tuo primo Corso.';

  @override
  String marketYouHave(Object amount) {
    return 'Hai $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Hai $owned · spazio per $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Il tuo ordine di acquisto: $qty a $price';
  }

  @override
  String get marketYourBuyOrders => 'I tuoi ordini di acquisto';

  @override
  String get masterOnOffForAllGame =>
      'Interruttore generale di tutti gli avvisi del gioco';

  @override
  String maximumHelper(Object max) {
    return 'Massimo: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Membro dal $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Restano $p1 min';
  }

  @override
  String get more => 'Altro';

  @override
  String get moreOverflow => 'Altro / overflow';

  @override
  String moreWaiting(Object p1) {
    return 'Altri $p1 in attesa';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % in più con $p2';
  }

  @override
  String get mostEverMade => 'Produzione massima di sempre';

  @override
  String get moveHere => 'Sposta qui';

  @override
  String get moveYourCampus => 'Sposta il tuo Campus';

  @override
  String get moveYourCampusHere => 'Spostare il Campus qui?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Trasferimento in $p1. Gli impianti restano fermi fino ad allora.';
  }

  @override
  String get myCountry => 'Il mio paese';

  @override
  String get myLocation => 'La mia posizione';

  @override
  String get nameMustBe20CharactersOr =>
      'Il nome deve contenere al massimo 20 caratteri';

  @override
  String get nameYourCompany => 'Dai un nome alla tua azienda';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Servono $p1 libri, ne hai $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Servono $amount';
  }

  @override
  String get netProfitH => 'Profitto netto / h';

  @override
  String get newCompanyName => 'Nuovo nome azienda';

  @override
  String get next => 'Avanti';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Prossimo bonus al giorno $p1';
  }

  @override
  String get nextLevel => 'Livello successivo';

  @override
  String noAtThisSpot(Object p1) {
    return 'Nessun $p1 in questo punto.';
  }

  @override
  String get noCampusYet => 'Nessun Campus per ora';

  @override
  String get noFpsLimit => 'Nessun limite FPS';

  @override
  String get noHexesLeftHere => 'Non ci sono più esagoni liberi qui.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Non hai ancora esagoni. Effettua un rilevamento sulla mappa, poi costruisci dove i colori sono più caldi.';

  @override
  String get noLocationYet => 'Nessuna posizione';

  @override
  String get noOneHasMadeAnyYet =>
      'Nessuno ne ha ancora prodotti. Sii il primo.';

  @override
  String get noPriceData => 'Nessun dato sui prezzi';

  @override
  String get noQuestsRightNow => 'Nessuna missione per ora';

  @override
  String get noSupervisor => 'Nessun supervisore';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Nessuna scheda fissata: sono tutte in Altro';

  @override
  String get notAvailable => 'N/D';

  @override
  String get notEnoughCredits => 'Crediti insufficienti';

  @override
  String get notEnoughCreditsYet => 'Crediti ancora insufficienti';

  @override
  String get notEnoughYet => 'Non ancora sufficienti';

  @override
  String get notForSaleForDarkMatter =>
      'Non in vendita: destinato alla ricerca sulla materia oscura';

  @override
  String get notNow => 'Non ora';

  @override
  String get nothingFound => 'Nessun risultato';

  @override
  String get nothingYet => 'Ancora niente';

  @override
  String get notifications => 'Notifiche';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Ora +$p1 % · hai $p2 di $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 di $p2 completati';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 di $p2 in magazzino · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 di $p2 stelle';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 di $p2 unità ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Una volta al mese, come quando posizioni un esagono: entro 100 m da te. Richiede 24 ore.';

  @override
  String get oneLevel => '1 livello';

  @override
  String get onePlaceInClass => 'un altro posto in classe';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Un supervisore si forma nello spazio di formazione, gli altri aspettano in coda; altri posti si sbloccano con i livelli Campus. Trascina quelli in attesa per riordinarli e annullane uno per riavere tutto. Tocca qui per vedere i tuoi.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Uno è in formazione, gli altri aspettano; nuovi posti si sbloccano con il livello Campus. Trascina per riordinare; annullando chi attende riottieni tutto. La formazione già iniziata non può essere annullata.';

  @override
  String get onlyLettersAllowed =>
      'Sono consentiti solo lettere, numeri, spazi e . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Opacità';

  @override
  String get opacityPalette => 'Opacità · tavolozza';

  @override
  String get openAppSettings => 'Apri impostazioni app';

  @override
  String get openLocationSettings => 'Apri impostazioni posizione';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes si gioca su una mappa reale e usa la tua posizione mentre l\'app è aperta: per mostrarti la mappa intorno e verificare le distanze quando esegui prospezioni, costruisci o visiti il Campus.\n\nLa tua posizione viene inviata al server di gioco solo per queste azioni. Non viene mai usata per pubblicità o venduta e non viene raccolta quando l\'app è chiusa. Gli altri giocatori vedono solo gli esagoni e i Campus che collochi, non dove ti trovi.\n\nAltre informazioni in Altro › Informativa sulla privacy.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes si gioca su una mappa reale, quindi la posizione del telefono deve essere attiva.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes si gioca su una mappa reale e richiede la tua posizione esatta mentre l\'app è aperta.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes richiede la posizione esatta: esagoni e prospezioni dipendono da dove ti trovi davvero. La posizione approssimativa può differire di chilometri.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Si sblocca al livello Campus $p1';
  }

  @override
  String get openstreetmapContributors => '© collaboratori di OpenStreetMap';

  @override
  String get other => 'Altro';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % su +$p2 % di efficienza';
  }

  @override
  String get overall => 'Complessivo';

  @override
  String get password => 'Password';

  @override
  String get perDay => 'Al giorno: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 per unità$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 per unità, incl. $p2% di imposta';
  }

  @override
  String get performance => 'Prestazioni';

  @override
  String get pinToBar => 'Fissa alla barra';

  @override
  String get pinnedTabsDragToReorder =>
      'Schede fissate (trascina per riordinare)';

  @override
  String get placeHere => 'Posiziona qui';

  @override
  String get placeIt => 'Posiziona';

  @override
  String get placeOrder => 'Inserisci ordine';

  @override
  String get placeYourCampus => 'Posiziona il tuo Campus';

  @override
  String get placeYourCampusHere => 'Posizionare il Campus qui?';

  @override
  String get placeYourCampusOnTheMap =>
      'Posiziona prima il tuo Campus sulla mappa: gli impianti vengono costruiti al suo interno.';

  @override
  String get plants => 'Impianti';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Gli impianti sono dentro il Campus e trasformano le materie prime in merci più preziose, per esempio il legno in tavole e poi in mobili. Hanno bisogno di materie prime ed elettricità in magazzino: produci energia con impianti solari, eolici o centrali elettriche.';

  @override
  String get playGamesFailed =>
      'Accesso a Play Games non riuscito. Usa Accedi con Google.';

  @override
  String get player => 'Giocatore';

  @override
  String get playersPaidDailyAverageDashed =>
      'Giocatori pagati (media giornaliera, tratteggiata)';

  @override
  String get pleaseTryAgain => 'Riprova.';

  @override
  String get powerSupply => 'Fornitura elettrica';

  @override
  String get powerSupplyInfo =>
      'La percentuale mostra quanta dell\'elettricità che serve ai tuoi impianti attivi viene prodotta ora: 0 % nessuna energia, 100 % esattamente abbastanza, oltre 100 % più del necessario. Rosso fino al 50 %, arancione fino al 75 %, verde oltre.';

  @override
  String get priceHistory => 'Storico prezzi';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get production => 'Produzione';

  @override
  String get productionLabel => 'Produzione';

  @override
  String get profileSettingsOverflow => 'Profilo, impostazioni e altre opzioni';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 di $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Acquista il gioco completo';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Destina Tantalio-180m alla ricerca: ogni livello aumenta permanentemente dell\'1 % tutta la produzione della tua azienda.';

  @override
  String get quality => 'Qualità';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · qualità $p2 %';
  }

  @override
  String get qualityIsLow =>
      'Qualità bassa. Controlla il rilevamento: i colori più caldi sono migliori.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Qualità $quality % · $lease';
  }

  @override
  String get quantity => 'Quantità';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Le missioni sono extra: ciascuna paga una ricompensa al completamento e una è sempre veloce. Scadono a mezzanotte (UTC) e ne arrivano di nuove ogni giorno. Non influiscono sulla serie.';

  @override
  String get queue => 'Coda:';

  @override
  String radiusM(Object p1) {
    return 'Raggio: $p1 m';
  }

  @override
  String get rank => 'Posizione';

  @override
  String get rankedByCampusLevel => 'Classifica per livello Campus.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Raggiungi il livello Campus $p1 per vedere cosa viene dopo';
  }

  @override
  String get recall => 'Richiama';

  @override
  String get removeFromBar => 'Rimuovi dalla barra';

  @override
  String get removeThisCompanyAndAllIts =>
      'Elimina questa azienda e tutti i suoi dati';

  @override
  String renew(Object p1) {
    return 'Rinnova $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Rinnova per ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Rinnova: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Rinnova tutti $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Rinnova tutti: un affitto può essere rinnovato un giorno dopo la costruzione o l\'ultimo rinnovo (tra $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Rinnovabile tra $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Rinnovando si torna a 90 giorni. Il prezzo cresce con i giorni utilizzati, fino al massimo dal giorno 30: rinnovare verso la scadenza concede più giorni allo stesso costo.';

  @override
  String get report => 'Segnala';

  @override
  String get reportThisCompany => 'Segnala questa azienda';

  @override
  String get research => 'Ricerca';

  @override
  String get resetToDefault => 'Ripristina predefiniti';

  @override
  String get resetToDefault2 => 'Ripristina predefiniti';

  @override
  String get resources => 'Risorse';

  @override
  String get resourcesLabel => 'Risorse';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get retry => 'Riprova';

  @override
  String rewardAmount(Object amount) {
    return 'Ricompensa: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Spazio totale per $p1 unità. L\'elettricità conta per kWh.';
  }

  @override
  String get salesTax => 'imposta sulle vendite';

  @override
  String get save => 'Salva';

  @override
  String get score => 'Punteggio';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Punteggio: valore dell\'azienda (crediti, magazzino e tutte le costruzioni).';

  @override
  String get seeTheFirstStepsAgain => 'Rivedi i primi passi';

  @override
  String get seeThroughTabBarOnThe =>
      'Barra delle schede trasparente sulla mappa';

  @override
  String get sell => 'Vendi';

  @override
  String sellItem(Object item) {
    return 'Vendi $item';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get ship => 'Spedisci';

  @override
  String get showOlder => 'Mostra precedenti';

  @override
  String get signInWithGoogle => 'Accedi con Google';

  @override
  String get signInWithPlayGames => 'Accedi con Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Accedi con il tuo account Google per giocare. Sei nuovo? Poi sceglierai il nome dell\'azienda.';

  @override
  String get skipTutorial => 'Salta tutorial';

  @override
  String get slideToInvest => 'Scorri per investire';

  @override
  String get slideToSurveyTheLandAround =>
      'Scorri per esplorare il terreno attorno al mirino. La mappa si colora: colori più caldi indicano barbabietole da zucchero migliori. Trascina la mappa per esplorare.';

  @override
  String get slideToUpgrade => 'Scorri per migliorare';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Venduto per ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Venduti $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Qualcosa è andato storto. Tocca per ricaricare.';

  @override
  String get sortLease => 'Affitto';

  @override
  String get sortOutput => 'Produzione';

  @override
  String get sortQuality => 'Qualità';

  @override
  String get staffSupplies => 'Forniture per il personale';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Il personale ben rifornito produce di più: +$p1 % per ogni necessità soddisfatta. Una barra piena dura $p2 giorni e il bonus completo resta finché è almeno a metà. Nuove esigenze si sbloccano con la crescita del Campus.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name al livello $level';
  }

  @override
  String get standby => 'IN ATTESA';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 rimane in magazzino';
  }

  @override
  String get storage => 'Magazzino';

  @override
  String get storageIsFullHexesAndPlants =>
      'Magazzino pieno: esagoni e impianti smettono di aggiungere prodotti';

  @override
  String get strong => 'Forte';

  @override
  String get subtle => 'Tenue';

  @override
  String get sugarBeet => 'Barbabietola da zucchero';

  @override
  String get supervisor => 'Supervisore';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Supervisore: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Supervisori';

  @override
  String supervisorsAppointed(Object p1) {
    return 'supervisori / $p1 assegnati';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Rifornito: $p1 $p2';
  }

  @override
  String get supplies => 'Scorte';

  @override
  String get supply => 'Rifornimento';

  @override
  String supplyQty(Object qty) {
    return 'Rifornisci $qty';
  }

  @override
  String get surveyFailed => 'Rilevamento non riuscito';

  @override
  String get surveyHeatmap => 'Mappa termica dei rilevamenti';

  @override
  String get surveyHere => 'Effettua rilevamento qui';

  @override
  String get surveySettings => 'Impostazioni rilevamenti';

  @override
  String surveyTax(Object p1) {
    return 'Tassa sulla prospezione: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Le prospezioni sono condotte dal Governo. Valuta il livello di sviluppo dell\'azienda e permette indagini più ampie man mano che cresce; curiosamente, guarda proprio il tuo Campus.';

  @override
  String get switchProduct => 'Cambia prodotto';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Cambia prodotto (costa un rinnovo dell\'affitto)';

  @override
  String get switchedOffSwitchItOnTo =>
      'Spento. Accendilo per farlo funzionare.';

  @override
  String get system => 'Sistema';

  @override
  String get systemBuysAtBid => 'Il sistema compra a (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Prezzo del sistema $p1$p2 (nessun ordine di acquisto superiore)';
  }

  @override
  String get systemSellsAtAsk => 'Il sistema vende a (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 lettere, cifre, spazi e . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Continua';

  @override
  String get tRequired => 'Obbligatorio';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Campus';

  @override
  String get tabCompany => 'Azienda';

  @override
  String get tabCountries => 'Paesi';

  @override
  String get tabHexes => 'Esagoni';

  @override
  String get tabLeaderboard => 'Classifica';

  @override
  String get tabMap => 'Mappa';

  @override
  String get tabMarket => 'Mercato';

  @override
  String get tabProduction => 'Produzione';

  @override
  String get tabRewards => 'Ricompense';

  @override
  String get tabStorage => 'Magazzino';

  @override
  String get tabTantalum => 'Tantalio';

  @override
  String get tantalum => 'Tantalio';

  @override
  String get tantalum180m => 'Tantalio-180m';

  @override
  String get tantalumRank => 'Classifica tantalio';

  @override
  String get tapTheTopBarToOpen =>
      'Tocca la barra superiore per aprire Azienda';

  @override
  String get termsOfUse => 'Termini di utilizzo';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Colore del testo';

  @override
  String get thankYouAModeratorWillLook =>
      'Grazie. Un moderatore esaminerà la segnalazione.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Le immagini del Campus e le piccole icone sono state disegnate per questo gioco. Le altre immagini sono foto usate secondo le licenze indicate qui sotto (ritagliate e ridimensionate). Tocca per copiare il collegamento alla fonte.';

  @override
  String get theEducationQueue => 'Coda di formazione';

  @override
  String get theGesturePillOrTheBack =>
      'La barra dei gesti o i pulsanti Indietro/Home. Scorri verso l\'alto dal bordo inferiore per usarli.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'L\'esagono viene distrutto e lo spazio torna libero. Ricevi il 30 % dell\'affitto residuo: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'L\'esagono dista $p1 m: costruisci entro 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Gli esagoni tornano disponibili e chiunque può costruirvi. Ricevi ꞓ$p1 indietro (30 % del valore residuo degli affitti).';
  }

  @override
  String get theLast7DaysTapA =>
      'Gli ultimi 7 giorni. Tocca un luogo per vederlo sulla mappa.';

  @override
  String get theMapButtons => 'Pulsanti della mappa';

  @override
  String get theMapShowsUnderTheBottom =>
      'La mappa appare sotto le schede inferiori; le altre pagine hanno il proprio sfondo';

  @override
  String get theMoreTabHoldsEveryOther =>
      'La scheda Altro contiene tutte le altre pagine e Impostazioni. Nelle Impostazioni puoi fissare le schede preferite alla barra inferiore. Puoi rivedere il tutorial in qualsiasi momento: Altro › Impostazioni › Gioco › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'L\'azienda che ha prodotto di più. La classifica del tantalio ordina quanto le aziende hanno destinato alla ricerca.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Somma dei punteggi complessivi di tutte le aziende di un paese.';

  @override
  String get theQueueIsFullWaitFor => 'Coda piena: attendi un posto libero';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'L\'isotopo naturale più raro che conosciamo: nessuno ne ha mai osservato il decadimento. Il tuo laboratorio isotopico lo produce da tantalio e supercomputer. Non si può vendere, soltanto creare e investire nella ricerca sulla materia oscura nel Campus: ogni livello aumenta per sempre dell\'1 % tutta la produzione. La ricerca si sblocca quando tutti i 500 supervisori raggiungono il master (Campus livello 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Il mondo reale è la tua mappa. Gestisci un\'azienda: trova terreni di qualità, affitta esagoni e vendi ciò che producono.\n\nPuoi rivedere il tutorial in qualsiasi momento in Altro › Impostazioni › Gioco › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Poi scorri per costruire.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Questa versione non contiene immagini di terzi.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Questa modifica costa ꞓ$p1 (hai ꞓ$p2). Ogni modifica successiva costa ꞓ$p3 in più.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Questo è ciò che producono i tuoi esagoni. All\'inizio sono barbabietole da zucchero: crescono bene quasi ovunque e ogni azienda può usarle. In seguito puoi scegliere qui altre risorse e altre categorie accanto.';

  @override
  String get thisNeedsPreciseLocation => 'Serve la posizione precisa';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Per raggiungerlo: ꞓ$p1$p2, Magazzino centrale livello $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'La ricompensa di oggi è tua. Torna domani.';

  @override
  String get todayYouGet => 'Oggi ricevi';

  @override
  String get tooFar => 'Troppo lontano';

  @override
  String get topBar => 'Barra superiore';

  @override
  String topUpdates(Object top) {
    return 'Primi $top · aggiornamento ogni 5 minuti';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Primi $p1 · aggiornamento ogni 5 minuti';
  }

  @override
  String get train => 'Forma';

  @override
  String get trainASupervisor => 'Forma un supervisore';

  @override
  String trainingFor(Object p1) {
    return 'Formazione per $p1';
  }

  @override
  String get trainingSlot => 'Posto di formazione:';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get turnOnLocation => 'Attiva posizione';

  @override
  String get turnOnPreciseLocation => 'Attiva posizione precisa';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Illimitato';

  @override
  String get unlink => 'Scollega';

  @override
  String unlink2(Object p1) {
    return 'Scollegare $p1?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 scollegato.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Sbloccato al livello Campus $p1';
  }

  @override
  String get unlockFullGame => 'Sblocca il gioco completo';

  @override
  String get unlocks => 'Sblocca';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Si sblocca al Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Fino a +$p1 % soddisfacendo tutte le necessità';
  }

  @override
  String get update => 'Aggiorna';

  @override
  String get updatedTerms => 'Termini aggiornati';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Aggiorna subito la mappa termica attuale.';

  @override
  String get upgradeFailed => 'Potenziamento non riuscito';

  @override
  String upgradeToLevel(Object level) {
    return 'Migliora al livello $level';
  }

  @override
  String get usePreciseLocation => 'Usa posizione precisa';

  @override
  String get outputH => 'Produzione / h';

  @override
  String get valueH => 'Valore / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Valore / h: $value senza supervisore';
  }

  @override
  String get view => 'Visualizza';

  @override
  String get visit => 'Visita';

  @override
  String get visitDone =>
      'Visita completata: questa settimana l\'azienda lavora a pieno ritmo';

  @override
  String get visitToGetBackTo100 => 'Visita per tornare al 100 %';

  @override
  String get waiting => 'In attesa';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'In attesa di $p1 nel Magazzino centrale.';
  }

  @override
  String get waitingForLocation => 'In attesa della tua posizione…';

  @override
  String waitingReadyIn(Object p1) {
    return 'In attesa · pronto tra $p1';
  }

  @override
  String get warning => 'ATTENZIONE';

  @override
  String get weeklyVisit => 'Visita settimanale';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Bentornato! L\'eliminazione della tua azienda è stata annullata.';

  @override
  String welcomeName(Object name) {
    return 'Benvenuto, $name!';
  }

  @override
  String get welcomeToOpenres => 'Benvenuto in OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'Di cosa ti informa il gioco';

  @override
  String get whenTheStatusBarShowsThe =>
      'Quando la barra di stato è visibile, la mappa appare dietro invece di una fascia piena.';

  @override
  String get whyAreYouReportingItA =>
      'Perché segnali questa azienda? Un moderatore controllerà, e l\'azienda non saprà chi ha inviato la segnalazione.';

  @override
  String get workingItTakesItsInputsFrom =>
      'In funzione: prende le materie prime dal Magazzino centrale e vi deposita i prodotti.';

  @override
  String worth(Object p1) {
    return 'Valore $p1';
  }

  @override
  String get you => 'Tu';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Stai consumando più elettricità di quanta ne produci';

  @override
  String get youCanLinkItAgainLater =>
      'Puoi ricollegarlo in seguito. L\'azienda deve mantenere un altro metodo di accesso.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Puoi trasferirti di nuovo il $p1.';
  }

  @override
  String get youGotToday => 'Ricevuto oggi';

  @override
  String get youHave => 'Hai';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Hai $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Non hai supervisori idonei a questa formazione';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Hai saltato ieri, ma la tua serie è ancora attiva. Riscatta oggi per mantenerla.';

  @override
  String get youWillPay => 'Pagherai:';

  @override
  String get youWillReceive => 'Riceverai:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Il tuo Campus consente fino a $p1 m: 100 m per ogni livello Campus (5 km al livello 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Il tuo Campus ha 50 livelli. Ognuno costa crediti e materiali dal magazzino e sblocca nuove risorse e impianti. Visitalo una volta a settimana entro 200 m: ogni settimana mancata riduce la produzione del 10 %, fino al 30 %.';

  @override
  String get yourCampusHighest => 'Il tuo Campus è al livello massimo';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Il tuo Campus è la sede aziendale: 7 esagoni che si sviluppano da un campo di tende a un complesso societario. Apri la mappa e posizionalo come un esagono entro 100 m da te.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Il tuo Campus è la tua base sulla mappa. Sposta la mappa finché il mirino non è nel punto desiderato all\'interno del cerchio intorno a te, quindi scorri qui per posizionarlo.';

  @override
  String get yourCampusMovesToThese72 =>
      'Il tuo Campus si trasferisce su questi 7 esagoni. Il trasferimento richiede 24 ore. Gli impianti si fermano fino al termine, mentre gli esagoni continuano a produrre. Puoi annullare prima della conclusione. Il prossimo trasferimento sarà possibile 30 giorni dopo la fine di questo.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Il tuo Campus occupa questi 7 esagoni. Puoi spostarlo una volta al mese.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'La tua azienda e tutti i suoi dati (Campus, esagoni, impianti, magazzino) saranno eliminati tra $p1 giorni. Accedere in questo periodo annulla l\'eliminazione. Il nome aziendale tornerà disponibile.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'La tua azienda e tutti i suoi dati (Campus, esagoni, impianti, magazzino) saranno eliminati adesso. L\'azione è irreversibile. Il nome aziendale tornerà disponibile.';

  @override
  String get yourCompanyCardWithItsStats =>
      'La scheda della tua azienda con le sue statistiche';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'L\'eliminazione dell\'azienda è già programmata per il $p1. Un nuovo accesso la annulla.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'La tua azienda ora si chiama $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'La tua azienda sarà eliminata il $p1. Accedi prima per annullare.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'I tuoi crediti non vengono mostrati nella barra superiore o sulla mappa';

  @override
  String get yourHexesFillCentralStorageAround =>
      'I tuoi esagoni riempiono il Magazzino centrale senza sosta. Tocca le barbabietole da zucchero e vendine un po\'. Il magazzino ha una capacità condivisa per tutti gli oggetti e la produzione si ferma quando è pieno, quindi miglioralo man mano che cresci.';

  @override
  String get yourLocation => 'La tua posizione';

  @override
  String get yourPassword => 'La tua password';

  @override
  String get yourPlants => 'I tuoi impianti';

  @override
  String get yours => 'tuoi';

  @override
  String get zoomIn => 'Ingrandisci';

  @override
  String get zoomOut => 'Riduci zoom';

  @override
  String nextVisitWithin(String duration) {
    return 'Prossima visita entro $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Richiesto: $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: obiettivi';
  }

  @override
  String levelsCount(String count) {
    return '$count livelli';
  }

  @override
  String get age => 'Età';

  @override
  String daysShort(String n) {
    return '$n g';
  }

  @override
  String get overallRank => 'Classifica generale';

  @override
  String get hexesRank => 'Classifica esagoni';

  @override
  String qualityShort(String q) {
    return 'Q $q%';
  }

  @override
  String get newUpdateAvailable => 'Nuovo aggiornamento disponibile';

  @override
  String fastestRefreshRate(String hz) {
    return 'Usa la frequenza di aggiornamento più alta dello schermo$hz. Più fluido, ma consuma più batteria.';
  }

  @override
  String newVersionReady(String app) {
    return 'Una nuova versione di $app è disponibile su Google Play. Aggiorna ora per le ultime correzioni e funzionalità.';
  }

  @override
  String get best => 'migliore';

  @override
  String get thirtyDayBonus => 'Bonus di 30 giorni';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Si sblocca al livello Campus $level';
  }

  @override
  String get sevenDayBonus => 'Bonus di 7 giorni';

  @override
  String get notifOrderFilled => 'Ordine di acquisto evaso';

  @override
  String get notifEducationDone => 'Formazione completata';

  @override
  String get notifLeasesEnding => 'Affitti in scadenza entro 3 giorni';

  @override
  String get notifCampusMoved => 'Campus spostato';

  @override
  String get notifStorageFilling => 'Il magazzino centrale si sta riempiendo';

  @override
  String get notifStorageFull => 'Magazzino centrale pieno';

  @override
  String get bestPriceOnly => 'Solo prezzo migliore';

  @override
  String upToPercentLess(Object pct) {
    return 'Fino al $pct % in meno';
  }

  @override
  String get googleNotSetUpVersion =>
      'L\'accesso con Google non è ancora configurato per questa versione dell\'app (errore 10).';

  @override
  String get noConnectionGoogle =>
      'Nessuna connessione a Google. Controlla Internet e riprova.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Accesso con Google non riuscito ($code). Riprova.';
  }

  @override
  String get appleSignInFailed => 'Accesso con Apple non riuscito. Riprova.';

  @override
  String get signInFailed => 'Accesso non riuscito';

  @override
  String get couldNotReachServer =>
      'Server irraggiungibile. Controlla la connessione.';

  @override
  String serverError(String code) {
    return 'Errore del server ($code)';
  }

  @override
  String get couldNotDoThat => 'Operazione non riuscita. Riprova.';

  @override
  String get downToSystemPrice => 'Fino al prezzo del sistema';

  @override
  String get reportReasonInsults =>
      'Insulti, discorsi d\'odio, parolacce, derisioni, parole sessualizzate o propaganda';

  @override
  String get gameAlerts => 'Avvisi di gioco';

  @override
  String get solarFarm => 'Parco solare';

  @override
  String get windFarm => 'Parco eolico';

  @override
  String get reasonOffensiveName => 'Nome aziendale offensivo';

  @override
  String get reasonCheating => 'Imbrogli';

  @override
  String get reasonCheatingDetail => 'Posizione falsificata, bot o più aziende';

  @override
  String get reasonSomethingElse => 'Altro';

  @override
  String get reasonSomethingElseDetail =>
      'Qualcos\'altro che un moderatore dovrebbe controllare';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString affitti rinnovati: 90 giorni ciascuno',
      one: '1 affitto rinnovato: 90 giorni ciascuno',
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
      other: 'Annulla $countString contratti di affitto',
      one: 'Annulla 1 contratto di affitto',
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
      other: '$countString contratti annullati: rimborso $refund',
      one: '1 contratto annullato: rimborso $refund',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Autore sconosciuto';

  @override
  String get gpsPrivacyText =>
      'OpenRes si gioca su una mappa reale e usa la tua posizione mentre l\'app è aperta: per mostrarti la mappa intorno e verificare le distanze quando esegui prospezioni, costruisci o visiti il Campus.\n\nLa tua posizione viene inviata al server di gioco solo per queste azioni. Non viene mai usata per pubblicità o venduta e non viene raccolta quando l\'app è chiusa. Gli altri giocatori vedono solo gli esagoni e i Campus che collochi, non dove ti trovi.\n\nAltre informazioni in Altro › Informativa sulla privacy.';

  @override
  String get noSupervisorBase =>
      'Senza supervisore: questo esagono produce la quantità base';

  @override
  String get supervisorAppointed => 'Supervisore assegnato';

  @override
  String get supervisorWentBack => 'Il supervisore è tornato al Campus';

  @override
  String get startPlaying => 'Inizia a giocare';

  @override
  String get nothingHereYet => 'Qui non c\'è ancora nulla';

  @override
  String get heatmapClassic => 'Classico';

  @override
  String get heatmapCold => 'Freddo';

  @override
  String get heatmapContrast => 'Contrasto';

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
      'Somma il costo di costruzione e l\'affitto, poi dividi per Valore / h: sono le ore necessarie per recuperare l\'investimento. Un affitto dura 2.160 ore, quindi punta a molto meno, perché la tassa sulle vendite riduce il guadagno.';

  @override
  String get catRawOres => 'Minerali grezzi';

  @override
  String get catForestry => 'Silvicoltura';

  @override
  String get catAgriculture => 'Agricoltura';

  @override
  String get catLivestock => 'Allevamento';

  @override
  String get catFish => 'Pesce';

  @override
  String get catPower => 'Energia';

  @override
  String get groupRawMaterials => 'Materie prime';

  @override
  String get groupProducts => 'Prodotti';

  @override
  String get groupSpecial => 'Speciale';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veterano';

  @override
  String get achTitleBalance => 'Magnate';

  @override
  String get achTitleValue => 'Punteggio record';

  @override
  String get achTitleHexes => 'Proprietario terriero';

  @override
  String get achTitlePlants => 'Industriale';

  @override
  String get achTitleMasters => 'Accademia';

  @override
  String get achTitleTantalum => 'Cacciatore di isotopi';

  @override
  String get achTitleDarkMatter => 'Materia oscura';

  @override
  String get achTitleSurveys => 'Rilevatore';

  @override
  String get achTitleTrader => 'Commerciante';

  @override
  String get achTitleStorage => 'Magazziniere';

  @override
  String get achTitleStreak => 'Fedele';

  @override
  String get achDescCampus => 'Raggiungi livello del Campus';

  @override
  String get achDescAge => 'Anzianità dell’account';

  @override
  String get achDescBalance => 'Saldo dell’account';

  @override
  String get achDescValue => 'Valore dell’azienda';

  @override
  String get achDescHexes => 'Esagoni in affitto';

  @override
  String get achDescPlants => 'Livelli totali degli impianti';

  @override
  String get achDescMasters => 'Supervisori con master';

  @override
  String get achDescTantalum => 'Tantalio-180m prodotto';

  @override
  String get achDescDarkMatter => 'Livello di ricerca sulla materia oscura';

  @override
  String get achDescSurveys => 'Rilevamenti governativi';

  @override
  String get achDescTrader => 'Scambi di mercato';

  @override
  String get achDescStorage => 'Livello del Magazzino centrale';

  @override
  String get achDescStreak => 'Serie di ricompense giornaliere';

  @override
  String get achLabelCampus => 'Livello Campus';

  @override
  String get achLabelAge => 'Giorni';

  @override
  String get achLabelBalance => 'Crediti';

  @override
  String get achLabelValue => 'Valore';

  @override
  String get achLabelHexes => 'Esagoni';

  @override
  String get achLabelPlants => 'Livelli impianti';

  @override
  String get achLabelMasters => 'Master';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Livello ricerca';

  @override
  String get achLabelSurveys => 'Rilevamenti';

  @override
  String get achLabelTrader => 'Scambi';

  @override
  String get achLabelStorage => 'Livello magazzino';

  @override
  String get achLabelStreak => 'Giorni consecutivi';

  @override
  String get achTitleQuests => 'Capo missioni';

  @override
  String get achDescQuests => 'Missioni giornaliere completate';

  @override
  String get achLabelQuests => 'Missioni';

  @override
  String get achTitleDeliveries => 'Corriere';

  @override
  String get achDescDeliveries => 'Consegne effettuate';

  @override
  String get achLabelDeliveries => 'Consegne';

  @override
  String get achTitleSupplies => 'Custode';

  @override
  String get achDescSupplies => 'Personale rifornito, ogni barra piena';

  @override
  String get achLabelSupplies => 'Barre riempite';

  @override
  String get achTitleMoves => 'Nomade';

  @override
  String get achDescMoves => 'Trasferimenti del Campus';

  @override
  String get achLabelMoves => 'Trasferimenti';

  @override
  String get achTitleBeta => 'Tester della beta chiusa';

  @override
  String get achDescBeta => 'Ha giocato nel test chiuso';

  @override
  String get achTitleCredits => 'Titoli di coda';

  @override
  String get achDescCredits => 'Ha visto i crediti delle immagini';

  @override
  String get achTitleLegal => 'Scritte in piccolo';

  @override
  String get achDescLegal =>
      'Ha letto i termini d\'uso e l\'informativa sulla privacy';

  @override
  String get achTitlePolyglot => 'Poliglotta';

  @override
  String get achDescPolyglot => 'Ha giocato in ogni lingua del gioco';

  @override
  String get achHiddenLabel => 'Obiettivo nascosto';

  @override
  String get achBetaThanks =>
      'Grazie per aver giocato nel test chiuso e per aver aiutato a costruire OpenRes!';

  @override
  String get highestLevel => ' (massimo)';

  @override
  String get creditGroupFlags => 'Bandiere e icone dell’app';

  @override
  String get creditGroupMapData => 'Dati della mappa';

  @override
  String get publicDomain => 'Pubblico dominio';

  @override
  String get durExpired => 'scaduto';

  @override
  String durDaysHours(String days, String hours) {
    return '$days giorni $hours h';
  }

  @override
  String durDays(String days) {
    return '$days giorni';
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
    return '$days g $hours h';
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
  String get leaseRenewed90 => 'Affitto rinnovato: 90 giorni';

  @override
  String buyFromSystemAt(String price) {
    return 'Acquista dal sistema a $price';
  }

  @override
  String get creditGroupItems => 'Articoli';

  @override
  String get creditGroupPlants => 'Impianti';

  @override
  String get creditGroupOperations => 'Attività';

  @override
  String get creditGroupLand => 'Terreni';

  @override
  String get todaysQuests => 'MISSIONI DI OGGI';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done su $total consegnati';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count supervisori';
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
      other: '$countString posti per la formazione',
      one: '1 posto per la formazione',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Forma un supervisore per $name';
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
      other: '$countString schede fissate',
      one: '1 scheda fissata',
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
      other: '$countString secondi',
      one: '$countString secondo',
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
      other: '$countString contratti scadono tra $days giorni',
      one: '1 contratto scade tra $days giorni',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count selezionati';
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
      other: '$countString esagoni',
      one: '1 esagono',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount all’ora';
  }

  @override
  String get iDontAgree => 'Non accetto';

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
      other: 'Affitta $countString nuovi esagoni',
      one: 'Affitta 1 nuovo esagono',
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
      other: 'Effettua $countString rilevamenti governativi',
      one: 'Effettua 1 rilevamento governativo',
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
      other: 'Costruisci o potenzia $countString impianti',
      one: 'Costruisci o potenzia 1 impianto',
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
      other: 'Invia $countString supervisori alla formazione',
      one: 'Invia 1 supervisore alla formazione',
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
      other: 'Effettua $countString scambi al Mercato',
      one: 'Effettua 1 scambio al Mercato',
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
      other: 'Rinnova gli affitti di $countString esagoni',
      one: 'Rinnova l’affitto di 1 esagono',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Visita il tuo Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Assegna $countString supervisori agli esagoni',
      one: 'Assegna 1 supervisore a un esagono',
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
      other: 'Inserisci $countString ordini di acquisto al Mercato',
      one: 'Inserisci un ordine di acquisto al Mercato',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Effettua un rilevamento ad almeno 1 km dal tuo Campus';

  @override
  String get questPlaceCampus => 'Posiziona il tuo Campus';

  @override
  String surveysDist(String dist) {
    return 'Rilevamenti $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus livello $level raggiunto!';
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
      other: ' e $countString libri',
      one: ' e 1 libro',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' per $unit';
  }

  @override
  String get restartForLanguage =>
      'Riavvia l’app affinché la modifica della lingua abbia effetto.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
