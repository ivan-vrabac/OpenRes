// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Un hexagone dont le bail expire est perdu. Le renouvellement le ramène à 90 jours.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Un superviseur augmente la production d\'un hexagone, et sa formation le rend plus efficace. Chaque niveau du Campus en apporte 10 de plus. La formation nécessite des livres et des crédits, et chaque étape exige la précédente.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Un superviseur améliore un hexagone et augmente sa production : +25 % même sans formation, jusqu\'à +200 % avec un master. Touchez Affecter pour envoyer automatiquement votre meilleur superviseur disponible.';

  @override
  String get above => 'Au-dessus : ';

  @override
  String get account => 'Compte';

  @override
  String get achievements => 'Succès';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Succès : $p1 sur $p2';
  }

  @override
  String get active => 'ACTIF';

  @override
  String get activityLog => 'Journal d\'activité';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Ajoute ꞓ$p1 de valeur par heure';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Ajoute ꞓ$p1 de valeur par heure au niveau 1';
  }

  @override
  String get all => 'Tout';

  @override
  String get allLevels => 'Tous les niveaux';

  @override
  String get allowLocation => 'Autoriser la localisation';

  @override
  String get allowPreciseLocation => 'Autoriser la position précise';

  @override
  String get alongTheTopTheSatelliteHides =>
      'En haut, le satellite affiche ou masque les couleurs de prospection, et l\'hexagone affiche ou masque les hexagones et les Campus. À droite : revenir à votre position, zoomer et dézoomer. Vous pouvez aussi zoomer avec deux doigts.';

  @override
  String get alreadyHere => 'Déjà ici';

  @override
  String get alwaysPresent => 'Toujours visible';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 par heure';
  }

  @override
  String get anotherCompany => 'une autre entreprise';

  @override
  String get appAppearance => 'Apparence de l\'application';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple est lié sur un iPhone. Connectez-vous plutôt avec Google ici.';

  @override
  String get appoint => 'Affecter';

  @override
  String get appointed => 'Affecté';

  @override
  String get atTheBestPrice => 'Au meilleur prix';

  @override
  String get back => 'Retour';

  @override
  String get backToHexes => 'Retour aux hexagones';

  @override
  String get backgroundColour => 'Couleur de fond';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Avant de construire, vous voyez la qualité, la valeur / h, le coût de construction et le bail de 90 jours. $p1';
  }

  @override
  String get beforeYouPlay => 'Avant de jouer';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Meilleur prix $p1$p2 : $p3 achète $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Noir : écrans entièrement noirs (économise la batterie sur les écrans OLED).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 livres · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 livres';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 livres · $p3 · +$p4 % sur un hexagone';
  }

  @override
  String get bottomBar => 'Barre inférieure';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Achat de $qty × $name';
  }

  @override
  String get build => 'Construire';

  @override
  String get buildAPlant => 'Construire une usine';

  @override
  String get buildFailed => 'Construction échouée';

  @override
  String get buildHere => 'Construire ici';

  @override
  String get buildYourFirstHex => 'Construisez votre premier hexagone';

  @override
  String get buildingFailedTheHexIsOut =>
      'Construction impossible : l\'hexagone est hors de portée.';

  @override
  String built(Object p1) {
    return '$p1 construit !';
  }

  @override
  String get buyOrder => 'Ordre d\'achat';

  @override
  String get byTappingIAgreeYouAccept =>
      'En touchant « J\'accepte », vous acceptez les Conditions d\'utilisation et la Politique de confidentialité.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · niveau de Campus $p2';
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
  String get campusLevels => 'Niveaux du Campus';

  @override
  String get campusMoveStarted24Hours =>
      'Déplacement du Campus commencé : 24 heures';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus en cours de déplacement ici';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus installé. Bienvenue dans OpenRes !';

  @override
  String get cancel => 'Annuler';

  @override
  String get cancelFullRefund => 'Annuler, remboursement intégral';

  @override
  String get cancelLease => 'Résilier le bail ?';

  @override
  String get cancelLease2 => 'Résilier le bail';

  @override
  String get cancelMove => 'Annuler le déplacement';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Annulé : $p1 livres et $p2 remboursés';
  }

  @override
  String get centralStorage => 'Stockage central';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'Le stockage central est vide.\nConstruisez des hexagones sur la carte pour produire des matières premières.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Niveau de stockage central $p1';
  }

  @override
  String get changeCompanyName => 'Changer le nom de l\'entreprise';

  @override
  String get changeName => 'Changer de nom';

  @override
  String get cheatingNotAllowed => 'Triche interdite';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Vérifiez votre connexion Internet et réessayez.';

  @override
  String get choosePlace => 'Choisir un lieu';

  @override
  String get claim => 'Récupérer';

  @override
  String get claimOnceADayTheReward2 =>
      'Récupérez la récompense une fois par jour. Elle augmente aux jours 7, 14 et 30, avec un bonus tous les 7e et 30e jours. Un jour manqué est pardonné ; deux jours consécutifs ramènent la série au jour 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Récupérez chaque jour la récompense pour entretenir votre série : elle augmente, avec un bonus tous les 7e et 30e jours. Un jour manqué est pardonné ; deux réinitialisent la série. En dessous figurent 3 quêtes quotidiennes, chacune payée à la fin ; l\'une est toujours rapide.';

  @override
  String get claimTodaySReward => 'Récupérer la récompense du jour';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Icônes d\'horloge, de batterie et de notifications. Balayez vers le bas depuis le bord supérieur pour les voir.';

  @override
  String get close => 'Fermer';

  @override
  String get colorPalette => 'Palette de couleurs';

  @override
  String get colorsMapPanelsFullScreen =>
      'Couleurs · panneaux de carte · plein écran';

  @override
  String get comeWithin200MOnceA2 =>
      'Approchez-vous à moins de 200 m de votre Campus une fois par semaine. Chaque semaine manquée réduit la production de votre entreprise de 10 % (jamais sous 30 %).';

  @override
  String get comingSoon => 'Bientôt disponible !';

  @override
  String get companies => 'Entreprises';

  @override
  String get companiesThatBuildWithin30S =>
      'Les entreprises qui construisent à moins de 30 s d\'intervalle partagent un hexagone.';

  @override
  String get company => 'Entreprise';

  @override
  String get companyName => 'Nom de l\'entreprise';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Nom de l\'entreprise, niveau du Campus et crédits';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Nom de l\'entreprise · comptes liés · suppression';

  @override
  String get confirm => 'Confirmer';

  @override
  String get connected => 'Connecté';

  @override
  String get connectedAccounts => 'Comptes liés';

  @override
  String get connectedTapToUnlink => 'Connecté. Touchez pour dissocier.';

  @override
  String get copied => 'Copié';

  @override
  String get couldNotCancel => 'Impossible d’annuler. Réessayez.';

  @override
  String get couldNotClaim => 'Impossible de récupérer';

  @override
  String get couldNotClaimTheRewardTry =>
      'Impossible de récupérer la récompense. Réessayez.';

  @override
  String get couldNotDoThatCheckYour =>
      'Action impossible. Vérifiez votre connexion et réessayez.';

  @override
  String get couldNotGetYourLocation => 'Impossible d\'obtenir votre position';

  @override
  String get couldNotLoad => 'Chargement impossible';

  @override
  String get couldNotLoadThePrices => 'Impossible de charger les prix';

  @override
  String get couldNotLoadYourPlants => 'Impossible de charger vos usines.';

  @override
  String get couldNotMoveItTryAgain => 'Déplacement impossible. Réessayez.';

  @override
  String get couldNotPlaceIt => 'Placement impossible';

  @override
  String get couldNotReachTheServer => 'Impossible de joindre le serveur.';

  @override
  String get couldNotRenew => 'Renouvellement impossible';

  @override
  String get couldNotSell => 'Vente impossible';

  @override
  String get couldNotSendTheReport => 'Impossible d\'envoyer le signalement';

  @override
  String get couldNotShipTheGoodsTry =>
      'Impossible d\'expédier les marchandises. Réessayez.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Approvisionnement impossible. Réessayez.';

  @override
  String get country => 'Pays';

  @override
  String get create => 'Créer';

  @override
  String get credits => 'Crédits';

  @override
  String get currentPassword => 'Mot de passe actuel';

  @override
  String dLeft(Object p1) {
    return 'Encore $p1 d';
  }

  @override
  String get dailyReward => 'Récompense quotidienne';

  @override
  String get darkMatter => 'Matière noire';

  @override
  String get darker => 'Plus sombre';

  @override
  String day(Object p1) {
    return 'Jour $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Jour $p1 : ꞓ$p2 ajoutés';
  }

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String deliver(Object p1, Object p2) {
    return 'Livrer $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Livré : $amount';
  }

  @override
  String get deliveryQuests => 'MISSIONS DE LIVRAISON';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Les quêtes de livraison se débloquent au niveau de Campus $p1';
  }

  @override
  String get display => 'Affichage';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Déplacez la carte pour placer le réticule sur une zone prometteuse dans le cercle autour de vous. Ce bouton s\'active lorsque l\'hexagone est à portée : touchez-le.';

  @override
  String get dueNow => 'À effectuer maintenant';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Chaque catégorie peut être désactivée et limitée par jour (ou Illimitée).';

  @override
  String get editMyOrder => 'Modifier mon ordre';

  @override
  String get educationLabel => 'Formation';

  @override
  String get educationQueue => 'File de formation';

  @override
  String get efficiency => 'Efficacité';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % d\'efficacité';
  }

  @override
  String get empty => 'Vide';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get enterCompanyName => 'Saisissez le nom de votre entreprise';

  @override
  String get enterPassword => 'Saisissez un mot de passe';

  @override
  String errorWith(Object error) {
    return 'Erreur : $error';
  }

  @override
  String get eventTypes => 'Types d\'événements';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Chaque niveau du Campus vous donne 10 superviseurs. Envoyez-en un en formation avec vos livres : touchez Former. Les niveaux supérieurs offrent des bonus plus importants. Un superviseur en formation continue de travailler sur son hexagone à son ancien niveau, et bénéficie du nouveau bonus à la fin. Affecter choisit toujours le meilleur superviseur libre : rappelez-le puis affectez de nouveau celui qui vient d\'être formé.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Tous ont atteint le niveau de formation maximal.';

  @override
  String get everyoneQueued =>
      'Tous les superviseurs pouvant être formés sont déjà dans la file';

  @override
  String get everythingACompanyMakesInAn =>
      'Tout ce qu\'une entreprise produit en une heure (hexagones et usines), évalué aux prix du marché.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Tout ce que vous louez se trouve ici. Un bail dure 90 jours : renouvelez-le à temps, sinon vous perdez l\'hexagone. Les nouveaux hexagones sont peu coûteux au début et atteignent leur plein prix au niveau 10 du Campus : construisez-en beaucoup tôt.\n\nUn superviseur augmente la production d\'un hexagone : +25 % sans formation et jusqu\'à +200 % avec un master. Touchez vos betteraves sucrières pour en affecter un.';

  @override
  String get findAPictureOrAuthor => 'Rechercher une image ou un auteur';

  @override
  String get findAnItem => 'Rechercher un objet';

  @override
  String get findTheBestSpot => 'Trouvez le meilleur endroit';

  @override
  String get findingYou => 'Recherche de votre position';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Terminé. Une nouvelle quête arrivera demain.';

  @override
  String get firstChangeFreeThenCredits =>
      'Premier changement gratuit, puis crédits';

  @override
  String get firstNameChangeFree =>
      'Votre premier changement de nom est gratuit.';

  @override
  String get frameRateGps => 'Fréquence d\'images · GPS';

  @override
  String get freePlace => 'Emplacement libre';

  @override
  String get freeStartATrainingOnThe =>
      'Libre : commencez une formation sur la page du Campus';

  @override
  String get full => 'Plein';

  @override
  String get fullGame => 'Jeu complet';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Gardez jusqu\'à $full hexagones au lieu de $free et développez votre campus au-delà du niveau 5 jusqu\'au niveau 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Débloquer pour $price';
  }

  @override
  String get fullGameFreeCode =>
      'Vous ne pouvez pas payer maintenant ? Écrivez-nous à support@vrabac.eu et nous vous enverrons un code gratuit pour la boutique.';

  @override
  String get fullGamePending =>
      'Le paiement n\'est pas encore terminé. Le jeu se débloque dès qu\'il l\'est.';

  @override
  String get fullGameRestore => 'Restaurer l\'achat';

  @override
  String get fullGameSupport =>
      'Le développement et l\'entretien du jeu coûtent de l\'argent. Soutenez le jeu et débloquez le jeu complet : cet unique achat nous fait vivre. Merci !';

  @override
  String get fullGameThanks =>
      'Vous avez le jeu complet. Merci de soutenir OpenRes !';

  @override
  String get fullGameUnavailable =>
      'La boutique n\'est pas disponible pour le moment. Réessayez plus tard.';

  @override
  String get fullScreen => 'Plein écran';

  @override
  String get game => 'Jeu';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Les marchandises viennent du stockage central. Tous les produits adaptés à un besoin remplissent sa jauge selon leur valeur ; le surplus reste en stock.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Un émulateur GPS ou un outil de falsification de position a été détecté.\n\nDésactivez-le pour rouvrir le jeu.';

  @override
  String get gpsRefreshInterval => 'Intervalle d\'actualisation GPS';

  @override
  String get grossProfitH => 'Bénéfice brut / h';

  @override
  String get hexesLeased => 'Hexagones loués';

  @override
  String hLeft(Object p1) {
    return 'Encore $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Carte thermique';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Ici, achetez ce dont vous avez besoin et vendez ce que vous produisez. Les achats sont exonérés de taxe ; les vendeurs paient une taxe de vente de 5 à 25 %, plus faible pour les biens produits par peu d\'entreprises. Vous pouvez aussi placer des ordres d\'achat afin que d\'autres entreprises vous vendent leurs biens.\n\nLes superviseurs apprennent avec des livres. Touchez Livres pour en acheter.';

  @override
  String get hexNotFound => 'Hexagone introuvable';

  @override
  String get hexes => 'Hexagones';

  @override
  String get hexesAndCampuses => 'Hexagones et campus';

  @override
  String get hexesOnThisSpot => 'Hexagones à cet endroit';

  @override
  String get hidden => 'Masqué';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Masqué : vos crédits s\'affichent au centre des boutons de la carte';

  @override
  String get hideBalance => 'Masquer le solde';

  @override
  String get hideNavigationBar => 'Masquer la barre de navigation';

  @override
  String get hideStatusBar => 'Masquer la barre d\'état';

  @override
  String get hold5SToDelete => 'Maintenir 5 s pour supprimer';

  @override
  String get holdToSelect => 'Maintenir pour sélectionner';

  @override
  String get howOftenThePhoneReadsYour =>
      'Fréquence à laquelle le téléphone lit votre position (GPS, Wi-Fi, antennes mobiles et capteurs de mouvement combinés, comme Google Maps). 1 s est le plus précis, mais consomme le plus de batterie ; un intervalle plus long économise l\'énergie, tandis que le point continue de glisser entre les relevés. Aucun GPS n\'est utilisé lorsque l\'application est en arrière-plan. Pour une meilleure précision, activez la précision de localisation Google et la recherche Wi-Fi.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Transparence des panneaux superposés à la carte (boutons de prospection, choix des ressources et barre supérieure). À 100 %, ils ont exactement le même aspect que la barre de navigation inférieure.';

  @override
  String get howSupervisorsWork => 'Fonctionnement des superviseurs';

  @override
  String get iAgree => 'J\'accepte';

  @override
  String get iconSymbolColour => 'Couleur des icônes et symboles';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Icônes, boutons, curseurs et surbrillances.';

  @override
  String get idle => 'INACTIF';

  @override
  String get imageCredits => 'Crédits des images';

  @override
  String inH(Object p1) {
    return 'Dans $p1 h';
  }

  @override
  String get inResearch => 'En recherche';

  @override
  String get inTheAppSSettingsOpen =>
      'Dans les paramètres de l\'application, ouvrez Autorisations, Position, choisissez Autoriser uniquement pendant l\'utilisation puis activez Utiliser la position précise.';

  @override
  String get inTraining => 'En formation';

  @override
  String inTraining2(Object p1) {
    return 'En formation · $p1';
  }

  @override
  String get interface => 'Interface';

  @override
  String get intlWaters => 'Eaux internationales';

  @override
  String get isItWorthIt => 'Est-ce rentable ?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item d\'une autre entreprise';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op d\'une autre entreprise';
  }

  @override
  String get keepIt => 'Conserver';

  @override
  String get kwhMakingH => 'kWh produits / h';

  @override
  String get kwhUsingH => 'kWh consommés / h';

  @override
  String get language => 'Langue';

  @override
  String get languageDevice => 'Langue de l\'appareil';

  @override
  String get later => 'Plus tard';

  @override
  String get laterWithABiggerCampus => 'Plus tard, avec un Campus plus grand';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Bail expire dans : $p1';
  }

  @override
  String get leaseNinetyRenew => 'Bail de 90 jours, renouveler';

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
  String get lighter => 'Plus clair';

  @override
  String get linkAppleAccount => 'Associez votre compte Apple sur iPhone';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get linkGoogleAccount => 'Associez votre compte Google';

  @override
  String get linkedYouCanSignInWith =>
      'Compte lié : vous pouvez maintenant vous connecter avec ce compte.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Échec de la liaison. Veuillez réessayer.';

  @override
  String get location => 'Position';

  @override
  String get logABuyer => 'un acheteur';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Achat de $qty $name pour $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Achat de $qty $name auprès de $seller pour $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Construction d’un hexagone $name (qualité $quality) pour $cost';
  }

  @override
  String get logCampusMove => 'Déplacement du Campus commencé';

  @override
  String get logCampusMoveCancelled => 'Déplacement du Campus annulé';

  @override
  String get logCampusMoved => 'Campus déplacé';

  @override
  String get logCampusPlaced => 'Campus placé';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus amélioré au niveau $level pour $cost';
  }

  @override
  String get logCampusVisit => 'Visite du Campus effectuée';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Récompense quotidienne, jour $day : $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Recherche sur la matière noire au niveau $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Un superviseur a commencé la formation $step ($cost, $books livres)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Abandon d’un hexagone $name ($refund remboursés)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Abandon de $n hexagones ($refund remboursés)';
  }

  @override
  String get logIn => 'Se connecter';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Construction de $name pour $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return '$name amélioré au niveau $level pour $cost';
  }

  @override
  String logRename(Object name) {
    return 'Entreprise renommée $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Bail d’un hexagone $name renouvelé pour $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return '$n baux renouvelés pour $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Vente de $qty$unit $name pour $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Vente de $qty $name à $buyer pour $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Stockage central amélioré au niveau $level pour $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Prospection gouvernementale, $radius m, pour $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Hexagone converti en $name (qualité $quality) pour $cost';
  }

  @override
  String get logToday => 'Aujourd’hui';

  @override
  String get logYesterday => 'Hier';

  @override
  String get look => 'Apparence';

  @override
  String lv(Object p1) {
    return 'Niv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Fabriquez les marchandises dans vos usines ou achetez-les au Marché, puis expédiez-les depuis le stockage central. Une livraison rapporte 10 à 50 % de plus que la valeur des marchandises. Une nouvelle quête suit le lendemain.';

  @override
  String get makesHour => 'Production / heure';

  @override
  String get mapBehindTheStatusBar => 'Carte derrière la barre d\'état';

  @override
  String get mapPanels => 'Panneaux de carte';

  @override
  String get market => 'Marché';

  @override
  String get marketAboveAsk => 'Au-dessus du prix ASK du système.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorisation : $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorisation :';

  @override
  String get marketBackToMarket => 'Retour au Marché';

  @override
  String get marketBelowBid => 'En dessous du prix BID du système.';

  @override
  String get marketBuyFromSystem => 'Acheter au système';

  @override
  String get marketBuyOrderPlaced => 'Ordre d\'achat passé';

  @override
  String get marketBuyOrderUpdated => 'Ordre d\'achat mis à jour';

  @override
  String get marketBuyOrders => 'Ordres d\'achat';

  @override
  String get marketEditBuyOrder => 'Modifier l\'ordre d\'achat';

  @override
  String get marketEscrowNote =>
      'L\'autorisation réserve ce montant pour exécuter l\'ordre du marché, comme un dépôt fiduciaire. Les quantités non exécutées sont remboursées à l\'annulation ou après 2 jours. Modifier le prix place l\'ordre derrière les ordres plus anciens au même prix.';

  @override
  String get marketNoBuyOrders =>
      'Aucun ordre d\'achat de joueurs pour le moment.';

  @override
  String get marketNoneInStorage => 'Aucun en stock';

  @override
  String get marketNoneToSell => 'Vous n\'avez rien à vendre.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Crédits ou place insuffisants dans le Stockage central.';

  @override
  String get marketNothingToSell => 'Rien à vendre';

  @override
  String get marketOrderCancelled => 'Ordre annulé, crédits restitués';

  @override
  String get marketOrderFailed => 'L\'ordre a échoué. Réessayez.';

  @override
  String get marketPlaceBuyOrder => 'Passer un ordre d\'achat';

  @override
  String get marketPlayerPays => 'un joueur paie';

  @override
  String get marketPricePerUnit => 'Prix unitaire';

  @override
  String marketQuantity(Object qty) {
    return 'Quantité : $qty';
  }

  @override
  String get marketSalesTax => 'Taxe sur les ventes';

  @override
  String marketSellUpTo(Object amount) {
    return 'Vendre · jusqu\'à $amount';
  }

  @override
  String get marketSellingFills =>
      'Les ventes exécutent d\'abord les meilleurs ordres, puis ceux du système. Le vendeur paie la taxe sur les ventes ; les achats sont exonérés. À prix égal, l\'ordre le plus ancien est servi en premier.';

  @override
  String get marketSortAtoZ => 'De A à Z';

  @override
  String get marketSortLowestTax => 'Taxe la plus basse';

  @override
  String get marketSortYouOwn => 'Vous possédez';

  @override
  String get marketSystemPays => 'le système paie';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Les vendeurs paient une taxe sur les ventes de $minPct à $maxPct %, plus faible pour les articles produits par peu d\'entreprises. Les achats sont exonérés.';
  }

  @override
  String get marketTaxShort => 'taxe';

  @override
  String get marketTheSystem => 'Le système';

  @override
  String get marketTutBuyBody =>
      'Le système vend toujours à ce prix, et les achats sont exonérés. Touchez ici et achetez les 10 livres nécessaires à votre premier Cours.';

  @override
  String marketYouHave(Object amount) {
    return 'Vous avez $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Vous avez $owned · place pour $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Votre ordre d\'achat : $qty à $price';
  }

  @override
  String get marketYourBuyOrders => 'Vos ordres d\'achat';

  @override
  String get masterOnOffForAllGame =>
      'Interrupteur général de toutes les alertes du jeu';

  @override
  String maximumHelper(Object max) {
    return 'Maximum : $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Membre depuis $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Encore $p1 min';
  }

  @override
  String get more => 'Plus';

  @override
  String get moreOverflow => 'Plus / débordement';

  @override
  String moreWaiting(Object p1) {
    return '$p1 autres en attente';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % de plus avec $p2';
  }

  @override
  String get mostEverMade => 'Record de production';

  @override
  String get moveHere => 'Déplacer ici';

  @override
  String get moveYourCampus => 'Déplacer votre Campus';

  @override
  String get moveYourCampusHere => 'Déplacer votre Campus ici ?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Déplacement dans $p1. Vos usines restent en pause jusque-là.';
  }

  @override
  String get myCountry => 'Mon pays';

  @override
  String get myLocation => 'Ma position';

  @override
  String get nameMustBe20CharactersOr =>
      'Le nom ne doit pas dépasser 20 caractères';

  @override
  String get nameYourCompany => 'Nommez votre entreprise';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Nécessite $p1 livres ; vous en avez $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Nécessite $amount';
  }

  @override
  String get netProfitH => 'Bénéfice net / h';

  @override
  String get newCompanyName => 'Nouveau nom d\'entreprise';

  @override
  String get next => 'Suivant';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Prochain bonus au jour $p1';
  }

  @override
  String get nextLevel => 'Niveau suivant';

  @override
  String noAtThisSpot(Object p1) {
    return 'Aucun $p1 à cet endroit.';
  }

  @override
  String get noCampusYet => 'Pas encore de Campus';

  @override
  String get noFpsLimit => 'Aucune limite de FPS';

  @override
  String get noHexesLeftHere => 'Plus aucun hexagone libre ici.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Pas encore d\'hexagones. Prospectez sur la carte, puis construisez là où les couleurs sont chaudes.';

  @override
  String get noLocationYet => 'Aucune position';

  @override
  String get noOneHasMadeAnyYet =>
      'Personne n\'en a encore produit. Soyez le premier.';

  @override
  String get noPriceData => 'Aucune donnée de prix';

  @override
  String get noQuestsRightNow => 'Aucune mission pour le moment';

  @override
  String get noSupervisor => 'Aucun superviseur';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Aucun onglet épinglé : tous apparaissent dans Plus';

  @override
  String get notAvailable => 'S/O';

  @override
  String get notEnoughCredits => 'Pas assez de crédits';

  @override
  String get notEnoughCreditsYet => 'Pas encore assez de crédits';

  @override
  String get notEnoughYet => 'Pas encore assez';

  @override
  String get notForSaleForDarkMatter =>
      'Non vendable : réservé à la recherche sur la matière noire';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get nothingFound => 'Aucun résultat';

  @override
  String get nothingYet => 'Rien pour l\'instant';

  @override
  String get notifications => 'Notifications';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Maintenant +$p1 % · vous avez $p2 sur $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 sur $p2 terminés';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 sur $p2 en stock · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 étoiles sur $p2';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 unités sur $p2 ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Une fois par mois, comme pour placer un hexagone : dans un rayon de 100 m autour de vous. Cela prend 24 heures.';

  @override
  String get oneLevel => '1 niveau';

  @override
  String get onePlaceInClass => 'une place supplémentaire en classe';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Un superviseur se forme dans l\'emplacement de formation, les autres attendent dans la file ; les niveaux du Campus ajoutent des places. Faites glisser ceux en attente pour changer leur ordre et annulez-en un pour tout récupérer. Touchez ici pour consulter les vôtres.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Un superviseur est en formation, les autres attendent ; la file s\'agrandit avec les niveaux du Campus. Faites glisser pour réorganiser ; l\'annulation d\'un inscrit en attente rembourse tout. Une formation déjà commencée ne peut pas être annulée.';

  @override
  String get onlyLettersAllowed =>
      'Seuls les lettres, chiffres, espaces et . , [ ] ( ) - sont autorisés';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Opacité';

  @override
  String get opacityPalette => 'Opacité · palette';

  @override
  String get openAppSettings => 'Ouvrir les réglages de l\'application';

  @override
  String get openLocationSettings => 'Ouvrir les réglages de localisation';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes se joue sur une carte réelle et utilise votre position uniquement lorsque l\'application est ouverte : pour afficher la carte autour de vous et vérifier les distances pendant la prospection, la construction et les visites du Campus.\n\nVotre position n\'est envoyée au serveur du jeu que lors de ces actions. Elle n\'est jamais utilisée à des fins publicitaires ni vendue, et n\'est pas collectée lorsque l\'application est fermée. Les autres joueurs voient seulement les hexagones et les Campus que vous placez, pas votre position.\n\nPlus d\'informations dans Plus › Politique de confidentialité.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes se joue sur une carte réelle : la localisation du téléphone doit être activée.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes se joue sur une carte réelle et nécessite votre position précise pendant que l\'application est ouverte.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes a besoin de votre position exacte : les hexagones et la prospection dépendent du lieu où vous vous trouvez réellement. La position approximative peut être décalée de plusieurs kilomètres.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Débloqué au niveau de Campus $p1';
  }

  @override
  String get openstreetmapContributors => '© contributeurs OpenStreetMap';

  @override
  String get other => 'Autre';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % sur +$p2 % d\'efficacité';
  }

  @override
  String get overall => 'Global';

  @override
  String get password => 'Mot de passe';

  @override
  String get perDay => 'Par jour : ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 par unité$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 par unité, taxe de $p2% incluse';
  }

  @override
  String get performance => 'Performances';

  @override
  String get pinToBar => 'Épingler à la barre';

  @override
  String get pinnedTabsDragToReorder =>
      'Onglets épinglés (faire glisser pour réorganiser)';

  @override
  String get placeHere => 'Placer ici';

  @override
  String get placeIt => 'Placer';

  @override
  String get placeOrder => 'Passer un ordre';

  @override
  String get placeYourCampus => 'Placez votre Campus';

  @override
  String get placeYourCampusHere => 'Placer votre Campus ici ?';

  @override
  String get placeYourCampusOnTheMap =>
      'Placez d\'abord votre Campus sur la carte : les usines sont construites à l\'intérieur.';

  @override
  String get plants => 'Usines';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Les usines se trouvent dans votre Campus et transforment les matières premières en produits plus précieux, comme le bois en planches puis en meubles. Elles ont besoin de matières premières et d\'électricité en stock. Produisez-en avec des fermes solaires, des parcs éoliens ou des centrales électriques.';

  @override
  String get playGamesFailed =>
      'La connexion Play Games a échoué. Utilisez plutôt Se connecter avec Google.';

  @override
  String get player => 'Joueur';

  @override
  String get playersPaidDailyAverageDashed =>
      'Joueurs payés (moyenne quotidienne, tirets)';

  @override
  String get pleaseTryAgain => 'Veuillez réessayer.';

  @override
  String get powerSupply => 'Alimentation électrique';

  @override
  String get powerSupplyInfo =>
      'Le pourcentage indique quelle part de l\'électricité dont vos usines en marche ont besoin est produite en ce moment : 0 % aucune énergie, 100 % juste assez, plus de 100 % plus que nécessaire. Rouge jusqu\'à 50 %, orange jusqu\'à 75 %, vert au-delà.';

  @override
  String get priceHistory => 'Historique des prix';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get production => 'Production';

  @override
  String get productionLabel => 'Production';

  @override
  String get profileSettingsOverflow => 'Profil, paramètres et autres options';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 sur $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Acheter le jeu complet';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Investissez du Tantale-180m dans la recherche : chaque niveau augmente définitivement de 1 % toute la production de votre entreprise.';

  @override
  String get quality => 'Qualité';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · qualité $p2 %';
  }

  @override
  String get qualityIsLow =>
      'La qualité est faible. Consultez la prospection : les couleurs plus chaudes sont meilleures.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Qualité $quality % · $lease';
  }

  @override
  String get quantity => 'Quantité';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Les quêtes sont facultatives : chacune rapporte une récompense une fois terminée, et l\'une est toujours rapide. Elles expirent à minuit (UTC) et de nouvelles arrivent chaque jour. Elles n\'affectent pas votre série.';

  @override
  String get queue => 'File d\'attente :';

  @override
  String radiusM(Object p1) {
    return 'Rayon : $p1 m';
  }

  @override
  String get rank => 'Rang';

  @override
  String get rankedByCampusLevel => 'Classement par niveau de Campus.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Atteignez le niveau de Campus $p1 pour voir la suite';
  }

  @override
  String get recall => 'Rappeler';

  @override
  String get removeFromBar => 'Retirer de la barre';

  @override
  String get removeThisCompanyAndAllIts =>
      'Supprimer cette entreprise et toutes ses données';

  @override
  String renew(Object p1) {
    return 'Renouveler $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Renouveler pour ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Renouveler : $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Tout renouveler $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Tout renouveler : un bail peut être renouvelé un jour après sa création ou son dernier renouvellement (dans $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Renouvelable dans $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Le renouvellement rétablit 90 jours. Le coût augmente avec les jours écoulés et atteint le maximum au jour 30 : renouveler vers la fin offre plus de jours pour le même prix.';

  @override
  String get report => 'Signaler';

  @override
  String get reportThisCompany => 'Signaler cette entreprise';

  @override
  String get research => 'Recherche';

  @override
  String get resetToDefault => 'Rétablir les paramètres par défaut';

  @override
  String get resetToDefault2 => 'Rétablir les paramètres par défaut';

  @override
  String get resources => 'Ressources';

  @override
  String get resourcesLabel => 'Ressources';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get retry => 'Réessayer';

  @override
  String rewardAmount(Object amount) {
    return 'Récompense : $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Place totale pour $p1 unités. L\'électricité compte par kWh.';
  }

  @override
  String get salesTax => 'taxe sur les ventes';

  @override
  String get save => 'Enregistrer';

  @override
  String get score => 'Score';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Score : valeur de votre entreprise (crédits, stockage et toutes les constructions).';

  @override
  String get seeTheFirstStepsAgain => 'Revoir les premières étapes';

  @override
  String get seeThroughTabBarOnThe =>
      'Barre d\'onglets transparente sur la carte';

  @override
  String get sell => 'Vendre';

  @override
  String sellItem(Object item) {
    return 'Vendre $item';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get ship => 'Expédier';

  @override
  String get showOlder => 'Afficher les plus anciens';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get signInWithPlayGames => 'Se connecter avec Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Connectez-vous avec votre compte Google pour jouer. Nouveau ? Vous choisirez ensuite le nom de votre entreprise.';

  @override
  String get skipTutorial => 'Passer le tutoriel';

  @override
  String get slideToInvest => 'Glisser pour investir';

  @override
  String get slideToSurveyTheLandAround =>
      'Faites glisser pour prospecter les terres autour du réticule. La carte se colore : les teintes chaudes signalent de meilleures betteraves sucrières. Déplacez la carte pour explorer.';

  @override
  String get slideToUpgrade => 'Glisser pour améliorer';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Vendu pour ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Vendu $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Une erreur est survenue ici. Touchez pour recharger.';

  @override
  String get sortLease => 'Bail';

  @override
  String get sortOutput => 'Production';

  @override
  String get sortQuality => 'Qualité';

  @override
  String get staffSupplies => 'Fournitures du personnel';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Des employés bien approvisionnés augmentent toute la production : +$p1 % pour chaque besoin satisfait. Une jauge pleine dure $p2 jours ; tout le bonus reste actif tant qu\'elle est au moins à moitié remplie. De nouveaux besoins apparaissent à mesure que le Campus grandit.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name au niveau $level';
  }

  @override
  String get standby => 'EN ATTENTE';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 reste en stock';
  }

  @override
  String get storage => 'Stockage';

  @override
  String get storageIsFullHexesAndPlants =>
      'Stockage plein : les hexagones et usines cessent d\'y ajouter des produits';

  @override
  String get strong => 'Fort';

  @override
  String get subtle => 'Discret';

  @override
  String get sugarBeet => 'Betterave sucrière';

  @override
  String get supervisor => 'Superviseur';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Superviseur : $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Superviseurs';

  @override
  String supervisorsAppointed(Object p1) {
    return 'superviseurs / $p1 affectés';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Fourni : $p1 $p2';
  }

  @override
  String get supplies => 'Approvisionnements';

  @override
  String get supply => 'Approvisionnement';

  @override
  String supplyQty(Object qty) {
    return 'Fournir $qty';
  }

  @override
  String get surveyFailed => 'Prospection échouée';

  @override
  String get surveyHeatmap => 'Carte thermique de prospection';

  @override
  String get surveyHere => 'Prospecter ici';

  @override
  String get surveySettings => 'Paramètres de prospection';

  @override
  String surveyTax(Object p1) {
    return 'Taxe de prospection : ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'La prospection est réalisée par le gouvernement. Il tient compte du développement de votre entreprise et autorise des prospections plus grandes à mesure qu\'elle progresse ; curieusement, il se base sur votre Campus.';

  @override
  String get switchProduct => 'Changer de produit';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Changer de produit (coûte un renouvellement de bail)';

  @override
  String get switchedOffSwitchItOnTo =>
      'Désactivé. Activez pour faire fonctionner.';

  @override
  String get system => 'Système';

  @override
  String get systemBuysAtBid => 'Le système achète à (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Prix du système $p1$p2 (aucun ordre d\'achat supérieur)';
  }

  @override
  String get systemSellsAtAsk => 'Le système vend au prix (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 lettres, chiffres, espaces et . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Continuer';

  @override
  String get tRequired => 'Obligatoire';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Campus';

  @override
  String get tabCompany => 'Entreprise';

  @override
  String get tabCountries => 'Pays';

  @override
  String get tabHexes => 'Hexagones';

  @override
  String get tabLeaderboard => 'Classement';

  @override
  String get tabMap => 'Carte';

  @override
  String get tabMarket => 'Marché';

  @override
  String get tabProduction => 'Production';

  @override
  String get tabRewards => 'Récompenses';

  @override
  String get tabStorage => 'Stockage';

  @override
  String get tabTantalum => 'Tantale';

  @override
  String get tantalum => 'Tantale';

  @override
  String get tantalum180m => 'Tantale-180m';

  @override
  String get tantalumRank => 'Rang du tantale';

  @override
  String get tapTheTopBarToOpen =>
      'Touchez la barre supérieure pour ouvrir Entreprise';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Couleur du texte';

  @override
  String get thankYouAModeratorWillLook =>
      'Merci. Un modérateur examinera votre signalement.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Les images du Campus et les petites icônes ont été dessinées pour ce jeu. Les autres sont des photos utilisées conformément aux licences ci-dessous (recadrées et redimensionnées). Touchez-en une pour copier le lien source.';

  @override
  String get theEducationQueue => 'File de formation';

  @override
  String get theGesturePillOrTheBack =>
      'La barre de geste ou les boutons retour/accueil. Balayez vers le haut depuis le bord inférieur pour les utiliser.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'L\'hexagone est détruit et l\'emplacement redevient libre. Vous récupérez 30 % du bail restant : $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'L\'hexagone est à $p1 m : construisez à moins de 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Les hexagones sont libérés et tout le monde peut y construire. Vous récupérez ꞓ$p1 (30 % de la valeur restante des baux).';
  }

  @override
  String get theLast7DaysTapA =>
      'Les 7 derniers jours. Touchez un lieu pour le voir sur la carte.';

  @override
  String get theMapButtons => 'Boutons de la carte';

  @override
  String get theMapShowsUnderTheBottom =>
      'La carte apparaît sous les onglets du bas ; les autres pages ont leur propre arrière-plan';

  @override
  String get theMoreTabHoldsEveryOther =>
      'L\'onglet Plus regroupe toutes les autres pages, ainsi que Paramètres. Dans Paramètres, épinglez vos onglets préférés à la barre du bas. Vous pouvez revoir ce tutoriel à tout moment : Plus › Paramètres › Jeu › Tutoriel.';

  @override
  String get theOneCompanyThatMadeThe =>
      'L\'entreprise ayant produit le plus. Le classement Tantale classe les quantités investies en recherche par les entreprises.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Somme des scores globaux de toutes les entreprises d\'un pays.';

  @override
  String get theQueueIsFullWaitFor => 'File pleine : attendez une place libre';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'L\'isotope naturel le plus rare connu : personne n\'a jamais observé sa désintégration. Votre laboratoire isotopique le produit à partir de tantale et de superordinateurs. Il ne peut pas être vendu, seulement fabriqué et investi dans la recherche sur la matière noire au Campus : chaque niveau ajoute définitivement 1 % à toute la production. La recherche se débloque lorsque les 500 superviseurs ont obtenu un master (Campus niveau 50).';

  @override
  String get theRealWorldIsYourMap =>
      'Le monde réel est votre carte. Vous dirigez une entreprise : trouvez de bonnes terres, louez-y des hexagones et vendez leur production.\n\nVous pouvez revoir ce tutoriel à tout moment dans Plus › Paramètres › Jeu › Tutoriel.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Faites ensuite glisser pour construire.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Cette version ne contient aucune image tierce.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Cette modification coûte ꞓ$p1 (vous avez ꞓ$p2). Chaque modification suivante coûte ꞓ$p3 de plus.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Voici ce que produisent vos hexagones. Au début, ce sont des betteraves sucrières : elles poussent bien presque partout et chaque entreprise peut les utiliser. Plus tard, vous choisirez ici d\'autres ressources et d\'autres catégories à côté.';

  @override
  String get thisNeedsPreciseLocation =>
      'Cette action nécessite une position précise';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Pour y parvenir : ꞓ$p1$p2, stockage central niveau $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Vous avez récupéré la récompense du jour. Revenez demain.';

  @override
  String get todayYouGet => 'Aujourd\'hui, vous obtenez';

  @override
  String get tooFar => 'Trop loin';

  @override
  String get topBar => 'Barre supérieure';

  @override
  String topUpdates(Object top) {
    return 'Top $top · mise à jour toutes les 5 minutes';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · mise à jour toutes les 5 minutes';
  }

  @override
  String get train => 'Former';

  @override
  String get trainASupervisor => 'Former un superviseur';

  @override
  String trainingFor(Object p1) {
    return 'Formation vers $p1';
  }

  @override
  String get trainingSlot => 'Place de formation :';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get turnOnLocation => 'Activer la localisation';

  @override
  String get turnOnPreciseLocation => 'Activer la position précise';

  @override
  String get tutorial => 'Tutoriel';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Illimité';

  @override
  String get unlink => 'Dissocier';

  @override
  String unlink2(Object p1) {
    return 'Dissocier $p1 ?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 dissocié.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Débloqué au niveau de Campus $p1';
  }

  @override
  String get unlockFullGame => 'Débloquer le jeu complet';

  @override
  String get unlocks => 'Débloque';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Débloqué au Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Jusqu\'à +$p1 % avec tous les besoins satisfaits';
  }

  @override
  String get update => 'Mettre à jour';

  @override
  String get updatedTerms => 'Conditions mises à jour';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Actualise immédiatement la carte thermique actuelle.';

  @override
  String get upgradeFailed => 'Amélioration échouée';

  @override
  String upgradeToLevel(Object level) {
    return 'Améliorer jusqu\'au niveau $level';
  }

  @override
  String get usePreciseLocation => 'Utiliser la position précise';

  @override
  String get outputH => 'Production / h';

  @override
  String get valueH => 'Valeur / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Valeur / h : $value sans superviseur';
  }

  @override
  String get view => 'Voir';

  @override
  String get visit => 'Visiter';

  @override
  String get visitDone =>
      'Visite effectuée : votre entreprise fonctionne à plein rendement cette semaine';

  @override
  String get visitToGetBackTo100 => 'Visitez pour revenir à 100 %';

  @override
  String get waiting => 'En attente';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'En attente de $p1 dans le stockage central.';
  }

  @override
  String get waitingForLocation => 'En attente de votre position…';

  @override
  String waitingReadyIn(Object p1) {
    return 'En attente · prêt dans $p1';
  }

  @override
  String get warning => 'AVERTISSEMENT';

  @override
  String get weeklyVisit => 'Visite hebdomadaire';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Bon retour ! La suppression de votre entreprise a été annulée.';

  @override
  String welcomeName(Object name) {
    return 'Bienvenue, $name !';
  }

  @override
  String get welcomeToOpenres => 'Bienvenue dans OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'Ce dont le jeu vous informe';

  @override
  String get whenTheStatusBarShowsThe =>
      'Quand la barre d\'état est visible, la carte apparaît derrière elle plutôt que sous une bande pleine.';

  @override
  String get whyAreYouReportingItA =>
      'Pourquoi signalez-vous cette entreprise ? Un modérateur examinera le signalement ; l\'entreprise ne saura pas qui l\'a fait.';

  @override
  String get workingItTakesItsInputsFrom =>
      'En fonctionnement : utilise les matières premières du stockage central et y dépose les produits.';

  @override
  String worth(Object p1) {
    return 'Valeur $p1';
  }

  @override
  String get you => 'Vous';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Vous consommez plus d\'électricité que vous n\'en produisez';

  @override
  String get youCanLinkItAgainLater =>
      'Vous pourrez le lier de nouveau plus tard. L\'entreprise doit conserver un autre moyen de connexion.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Vous pourrez déménager de nouveau le $p1.';
  }

  @override
  String get youGotToday => 'Reçu aujourd\'hui';

  @override
  String get youHave => 'Vous avez';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Vous avez $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Vous n\'avez aucun superviseur éligible à cette formation';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Vous avez manqué hier, mais votre série est toujours active. Récupérez la récompense du jour pour la conserver.';

  @override
  String get youWillPay => 'Vous paierez :';

  @override
  String get youWillReceive => 'Vous recevrez :';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Votre Campus permet jusqu\'à $p1 m : 100 m par niveau de Campus (5 km au niveau 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Votre Campus compte 50 niveaux. Chacun coûte des crédits et des matériaux stockés et débloque de nouvelles ressources et usines. Rendez-lui visite une fois par semaine à moins de 200 m : chaque semaine manquée réduit votre production de 10 %, jusqu\'à un minimum de 30 %.';

  @override
  String get yourCampusHighest => 'Votre Campus est au niveau maximal';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Votre Campus est le siège de votre entreprise : 7 hexagones qui évoluent d\'un campement de tentes à un complexe d\'entreprise. Ouvrez la carte et placez-le comme un hexagone, à moins de 100 m de vous.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Votre Campus est votre base sur la carte. Déplacez la carte jusqu\'à ce que le réticule soit à l\'endroit voulu dans le cercle autour de vous, puis faites glisser ici pour le placer.';

  @override
  String get yourCampusMovesToThese72 =>
      'Votre Campus déménage vers ces 7 hexagones. Le transfert prend 24 heures. Les usines s\'arrêtent jusque-là, mais les hexagones continuent de produire. Vous pouvez annuler le transfert avant la fin. Le prochain déplacement sera possible 30 jours après celui-ci.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Votre Campus occupe ces 7 hexagones. Vous pouvez le déplacer une fois par mois.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Votre entreprise et toutes ses données (Campus, hexagones, usines, stockage) seront supprimées dans $p1 jours. Vous reconnecter pendant ce délai annule la suppression. Le nom de l\'entreprise redevient disponible.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Votre entreprise et toutes ses données (Campus, hexagones, usines, stockage) vont être supprimées maintenant. Cette action est irréversible. Le nom de l\'entreprise redevient disponible.';

  @override
  String get yourCompanyCardWithItsStats =>
      'La carte de votre entreprise et ses statistiques';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'La suppression de votre entreprise est déjà prévue pour le $p1. Une nouvelle connexion l\'annulera.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Votre entreprise s\'appelle maintenant $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Votre entreprise sera supprimée le $p1. Connectez-vous avant pour annuler.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Vos crédits ne s\'affichent ni dans la barre supérieure ni sur la carte';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Vos hexagones remplissent le stockage central jour et nuit. Touchez vos betteraves sucrières et vendez-en. Le stockage dispose d\'une capacité commune pour tous les produits ; la production s\'arrête lorsqu\'il est plein. Agrandissez-le à mesure que vous progressez.';

  @override
  String get yourLocation => 'Votre position';

  @override
  String get yourPassword => 'Votre mot de passe';

  @override
  String get yourPlants => 'Vos usines';

  @override
  String get yours => 'les vôtres';

  @override
  String get zoomIn => 'Zoomer';

  @override
  String get zoomOut => 'Dézoomer';

  @override
  String nextVisitWithin(String duration) {
    return 'Prochaine visite dans $duration';
  }

  @override
  String requiredAmount(String amount) {
    return '$amount requis';
  }

  @override
  String achievementsOf(String name) {
    return '$name : succès';
  }

  @override
  String levelsCount(String count) {
    return '$count niveaux';
  }

  @override
  String get age => 'Âge';

  @override
  String daysShort(String n) {
    return '$n j';
  }

  @override
  String get overallRank => 'Classement général';

  @override
  String get hexesRank => 'Classement des hexagones';

  @override
  String qualityShort(String q) {
    return 'Q $q%';
  }

  @override
  String get newUpdateAvailable => 'Nouvelle mise à jour disponible';

  @override
  String fastestRefreshRate(String hz) {
    return 'Utiliser la fréquence de rafraîchissement maximale de l\'écran$hz. Plus fluide, mais consomme plus de batterie.';
  }

  @override
  String newVersionReady(String app) {
    return 'Une nouvelle version de $app est disponible sur Google Play. Mettez-la à jour pour bénéficier des derniers correctifs et fonctionnalités.';
  }

  @override
  String get best => 'meilleur';

  @override
  String get thirtyDayBonus => 'Bonus de 30 jours';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Débloqué au niveau de Campus $level';
  }

  @override
  String get sevenDayBonus => 'Bonus de 7 jours';

  @override
  String get notifOrderFilled => 'Ordre d’achat exécuté';

  @override
  String get notifEducationDone => 'Formation terminée';

  @override
  String get notifLeasesEnding => 'Baux expirant dans les 3 jours';

  @override
  String get notifCampusMoved => 'Campus déplacé';

  @override
  String get notifStorageFilling => 'Le stockage central se remplit';

  @override
  String get notifStorageFull => 'Stockage central plein';

  @override
  String get bestPriceOnly => 'Meilleur prix uniquement';

  @override
  String upToPercentLess(Object pct) {
    return 'Jusqu\'à $pct % de moins';
  }

  @override
  String get googleNotSetUpVersion =>
      'La connexion Google n\'est pas encore configurée pour cette version de l\'application (erreur 10).';

  @override
  String get noConnectionGoogle =>
      'Pas de connexion à Google. Vérifiez votre connexion Internet et réessayez.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Échec de la connexion Google ($code). Réessayez.';
  }

  @override
  String get appleSignInFailed =>
      'Échec de la connexion avec Apple. Réessayez.';

  @override
  String get signInFailed => 'Échec de la connexion';

  @override
  String get couldNotReachServer =>
      'Serveur inaccessible. Vérifiez votre connexion.';

  @override
  String serverError(String code) {
    return 'Erreur du serveur ($code)';
  }

  @override
  String get couldNotDoThat => 'Action impossible. Réessayez.';

  @override
  String get downToSystemPrice => 'Jusqu\'au prix du système';

  @override
  String get reportReasonInsults =>
      'Insultes, discours haineux, grossièretés, moqueries, termes sexualisés ou propagande';

  @override
  String get gameAlerts => 'Alertes du jeu';

  @override
  String get solarFarm => 'Parc solaire';

  @override
  String get windFarm => 'Parc éolien';

  @override
  String get reasonOffensiveName => 'Nom d’entreprise offensant';

  @override
  String get reasonCheating => 'Triche';

  @override
  String get reasonCheatingDetail =>
      'Fausse localisation, robots ou plusieurs entreprises';

  @override
  String get reasonSomethingElse => 'Autre chose';

  @override
  String get reasonSomethingElseDetail =>
      'Autre chose qu\'un modérateur devrait examiner';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString baux renouvelés : 90 jours chacun',
      one: '1 bail renouvelé : 90 jours chacun',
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
      other: 'Annuler $countString baux',
      one: 'Annuler 1 bail',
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
      other: '$countString baux annulés : $refund remboursés',
      one: '1 bail annulé : $refund remboursés',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Auteur inconnu';

  @override
  String get gpsPrivacyText =>
      'OpenRes se joue sur une carte réelle et utilise votre position uniquement lorsque l\'application est ouverte : pour afficher la carte autour de vous et vérifier les distances pendant la prospection, la construction et les visites du Campus.\n\nVotre position n\'est envoyée au serveur du jeu que lors de ces actions. Elle n\'est jamais utilisée à des fins publicitaires ni vendue, et n\'est pas collectée lorsque l\'application est fermée. Les autres joueurs voient seulement les hexagones et les Campus que vous placez, pas votre position.\n\nPlus d\'informations dans Plus › Politique de confidentialité.';

  @override
  String get noSupervisorBase =>
      'Sans superviseur : cet hexagone produit la quantité de base';

  @override
  String get supervisorAppointed => 'Superviseur affecté';

  @override
  String get supervisorWentBack => 'Le superviseur est retourné au campus';

  @override
  String get startPlaying => 'Commencer à jouer';

  @override
  String get nothingHereYet => 'Rien ici pour l\'instant';

  @override
  String get heatmapClassic => 'Classique';

  @override
  String get heatmapCold => 'Froid';

  @override
  String get heatmapContrast => 'Contraste';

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
      'Additionnez le prix de construction et le bail, puis divisez par Valeur / h : c\'est le nombre d\'heures nécessaires pour amortir l\'investissement. Un bail dure 2 160 heures, visez donc bien moins, car la taxe de vente réduit le gain.';

  @override
  String get catRawOres => 'Minerais bruts';

  @override
  String get catForestry => 'Sylviculture';

  @override
  String get catAgriculture => 'Agriculture';

  @override
  String get catLivestock => 'Élevage';

  @override
  String get catFish => 'Poisson';

  @override
  String get catPower => 'Énergie';

  @override
  String get groupRawMaterials => 'Matières premières';

  @override
  String get groupProducts => 'Produits';

  @override
  String get groupSpecial => 'Spécial';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Vétéran';

  @override
  String get achTitleBalance => 'Magnat';

  @override
  String get achTitleValue => 'Meilleur score';

  @override
  String get achTitleHexes => 'Propriétaire terrien';

  @override
  String get achTitlePlants => 'Industriel';

  @override
  String get achTitleMasters => 'Académie';

  @override
  String get achTitleTantalum => 'Chasseur d’isotopes';

  @override
  String get achTitleDarkMatter => 'Matière noire';

  @override
  String get achTitleSurveys => 'Géomètre';

  @override
  String get achTitleTrader => 'Commerçant';

  @override
  String get achTitleStorage => 'Magasinier';

  @override
  String get achTitleStreak => 'Fidèle';

  @override
  String get achDescCampus => 'Atteindre un niveau de campus';

  @override
  String get achDescAge => 'Ancienneté du compte';

  @override
  String get achDescBalance => 'Solde du compte';

  @override
  String get achDescValue => 'Valeur de l’entreprise';

  @override
  String get achDescHexes => 'Hexagones loués';

  @override
  String get achDescPlants => 'Total des niveaux d’usines';

  @override
  String get achDescMasters => 'Superviseurs titulaires d’un master';

  @override
  String get achDescTantalum => 'Tantale-180m produit';

  @override
  String get achDescDarkMatter => 'Niveau de recherche sur la matière noire';

  @override
  String get achDescSurveys => 'Prospections gouvernementales';

  @override
  String get achDescTrader => 'Transactions au marché';

  @override
  String get achDescStorage => 'Niveau du stockage central';

  @override
  String get achDescStreak => 'Série de récompenses quotidiennes';

  @override
  String get achLabelCampus => 'Niveau du campus';

  @override
  String get achLabelAge => 'Jours';

  @override
  String get achLabelBalance => 'Crédits';

  @override
  String get achLabelValue => 'Valeur';

  @override
  String get achLabelHexes => 'Hexagones';

  @override
  String get achLabelPlants => 'Niveaux d’usines';

  @override
  String get achLabelMasters => 'Masters';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Niveau de recherche';

  @override
  String get achLabelSurveys => 'Prospections';

  @override
  String get achLabelTrader => 'Transactions';

  @override
  String get achLabelStorage => 'Niveau du stockage';

  @override
  String get achLabelStreak => 'Jours consécutifs';

  @override
  String get achTitleQuests => 'Maître des tâches';

  @override
  String get achDescQuests => 'Quêtes quotidiennes accomplies';

  @override
  String get achLabelQuests => 'Quêtes';

  @override
  String get achTitleDeliveries => 'Coursier';

  @override
  String get achDescDeliveries => 'Livraisons effectuées';

  @override
  String get achLabelDeliveries => 'Livraisons';

  @override
  String get achTitleSupplies => 'Intendant';

  @override
  String get achDescSupplies => 'Personnel approvisionné, chaque jauge pleine';

  @override
  String get achLabelSupplies => 'Jauges remplies';

  @override
  String get achTitleMoves => 'Nomade';

  @override
  String get achDescMoves => 'Déménagements du campus';

  @override
  String get achLabelMoves => 'Déménagements';

  @override
  String get achTitleBeta => 'Testeur de la bêta fermée';

  @override
  String get achDescBeta => 'A participé au test fermé';

  @override
  String get achTitleCredits => 'Générique de fin';

  @override
  String get achDescCredits => 'A consulté les crédits des images';

  @override
  String get achTitleLegal => 'Petits caractères';

  @override
  String get achDescLegal =>
      'A lu les conditions d\'utilisation et la politique de confidentialité';

  @override
  String get achTitlePolyglot => 'Polyglotte';

  @override
  String get achDescPolyglot => 'A joué dans toutes les langues du jeu';

  @override
  String get achHiddenLabel => 'Succès caché';

  @override
  String get achBetaThanks =>
      'Merci d\'avoir joué pendant le test fermé et d\'avoir aidé à construire OpenRes !';

  @override
  String get highestLevel => ' (maximum)';

  @override
  String get creditGroupFlags => 'Drapeaux et icônes de l’application';

  @override
  String get creditGroupMapData => 'Données cartographiques';

  @override
  String get publicDomain => 'Domaine public';

  @override
  String get durExpired => 'expiré';

  @override
  String durDaysHours(String days, String hours) {
    return '$days jours $hours h';
  }

  @override
  String durDays(String days) {
    return '$days jours';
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
    return '$days j $hours h';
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
  String get leaseRenewed90 => 'Bail renouvelé : 90 jours';

  @override
  String buyFromSystemAt(String price) {
    return 'Acheter au système pour $price';
  }

  @override
  String get creditGroupItems => 'Objets';

  @override
  String get creditGroupPlants => 'Usines';

  @override
  String get creditGroupOperations => 'Exploitations';

  @override
  String get creditGroupLand => 'Terrains';

  @override
  String get todaysQuests => 'QUÊTES DU JOUR';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done sur $total livrés';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count superviseurs';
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
      other: '$countString places de formation',
      one: '1 place de formation',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Former un superviseur pour $name';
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
      other: '$countString onglets épinglés',
      one: '1 onglet épinglé',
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
      other: '$countString secondes',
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
      other: '$countString baux expirent dans $days jours',
      one: '1 bail expire dans $days jours',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count sélectionnés';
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
      other: '$countString hexagones',
      one: '1 hexagone',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount par heure';
  }

  @override
  String get iDontAgree => 'Je refuse';

  @override
  String streakAmount(String amount) {
    return ' · Série : $amount';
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
      other: 'Louer $countString nouveaux hexagones',
      one: 'Louer 1 nouvel hexagone',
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
      other: 'Effectuer $countString relevés gouvernementaux',
      one: 'Effectuer 1 relevé gouvernemental',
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
      other: 'Construire ou améliorer $countString usines',
      one: 'Construire ou améliorer 1 usine',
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
      other: 'Envoyer $countString superviseurs en formation',
      one: 'Envoyer 1 superviseur en formation',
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
      other: 'Effectuer $countString transactions au marché',
      one: 'Effectuer 1 transaction au marché',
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
      other: 'Renouveler les baux de $countString hexagones',
      one: 'Renouveler le bail de 1 hexagone',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Visiter votre Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Affecter $countString superviseurs à des hexagones',
      one: 'Affecter 1 superviseur à un hexagone',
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
      other: 'Passer $countString ordres d’achat au marché',
      one: 'Passer un ordre d’achat au marché',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Effectuer un relevé à au moins 1 km de votre Campus';

  @override
  String get questPlaceCampus => 'Placer votre Campus';

  @override
  String surveysDist(String dist) {
    return 'Relevés $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus niveau $level atteint !';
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
      other: ' et $countString livres',
      one: ' et 1 livre',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' par $unit';
  }

  @override
  String get restartForLanguage =>
      'Veuillez redémarrer l’application pour que le changement de langue prenne effet.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
