**Ceci est une traduction fournie uniquement pour faciliter la compréhension. Le texte anglais est la version juridiquement contraignante et prévaut sur cette traduction.**

# Politique de confidentialité d'OpenRes

Version {version}

Cette politique s'applique au jeu OpenRes (l'application Android « OpenRes » et son serveur) et explique quelles données personnelles il utilise, pourquoi, qui les reçoit, comment elles sont protégées et combien de temps elles sont conservées. Le responsable du traitement est {operator}. Nous exploitons le jeu depuis la République de Croatie, où se trouve notre serveur, conformément au droit croate et au Règlement général sur la protection des données (RGPD) de l'UE.

## En bref

Nous utilisons vos données uniquement pour faire fonctionner le jeu. Nous ne les utilisons ni pour le marketing ni pour la publicité, ne les vendons pas et ne les communiquons pas à des tiers sauf mention contraire ici. Le jeu ne contient aucune publicité ni outil d'analyse ou de suivi.

## Données traitées et finalités

Sauf autre base juridique indiquée ci-dessous, nous traitons les données pour exécuter notre contrat avec vous, c'est-à-dire vous fournir le jeu (art. 6, paragraphe 1, point b du RGPD).

- **Compte :** nom de l'entreprise, identifiant du compte Google et adresse e-mail si vous vous connectez avec Google (jamais visibles des autres joueurs), mot de passe haché de manière sécurisée si votre compte en possède un et sessions de connexion. Nécessaire pour fournir le compte (art. 6(1)(b) du RGPD, exécution du contrat).
- **Pays :** après la création d'un Campus, votre pays est celui où il se situe sur la carte (en mer, à plus de 370 km de toute côte, il s'agit d'eaux internationales). Avant cela, Cloudflare indique au serveur le pays associé à votre adresse IP. Le serveur le conserve avec votre compte pour le drapeau, les classements nationaux et les repères Campus sur la carte dézoomée (art. 6(1)(f) du RGPD, intérêt légitime). La position de votre téléphone n'est pas utilisée à cette fin.
- **Données de jeu :** Campus, hexagones, usines, superviseurs, objets stockés, crédits, ordres de marché, quêtes, succès, classements et journal d'activité. Les positions de vos Campus et hexagones sont des lieux que vous avez choisis sur la carte ; les autres joueurs les voient.
- **Votre localisation (précise) :** le jeu se déroule sur une carte réelle. L'application utilise la position de votre téléphone uniquement pendant qu'elle est ouverte pour afficher la carte environnante. Lorsque vous effectuez une action dépendant de votre position (placer, déplacer ou visiter le Campus, construire un hexagone), votre position à cet instant est transmise au serveur pour vérifier la distance ; votre dernière position est conservée pour détecter les déplacements impossibles (triche). Nous ne collectons aucune position lorsque l'application est fermée et ne constituons aucun historique des déplacements. L'application l'explique avant la demande d'autorisation d'Android. Sur Android, la position provient des services Google Play. L'application n'utilise ni reconnaissance d'activité ni données de santé ou de condition physique.
- **Journal d'activité :** liste des actions de votre entreprise (par exemple construction d'un hexagone ou vente d'objets), avec l'emplacement, conservée 7 jours pour consultation dans l'application.
- **Signalements et modération :** lorsqu'un joueur en signale un autre (nom offensant ou triche, par exemple), nous gardons le signalement, les dossiers de modération et toute interdiction terminée pendant au plus 1 an pour protéger le jeu (art. 6(1)(f) du RGPD). Une interdiction permanente est conservée tant que le compte existe. Les modérateurs peuvent modifier un nom offensant sans votre accord.
- **Notifications :** les notifications que le jeu vous envoie sont conservées sur le serveur (au maximum les 200 dernières) afin que votre téléphone puisse les récupérer, ainsi qu’un jeton de notification push pour votre téléphone. Pour qu’une notification s’affiche immédiatement, même lorsque le jeu est fermé, son titre et son texte sont envoyés à votre téléphone par Firebase Cloud Messaging de Google et, sur iPhone, également par le service de notifications push d’Apple.
- **Formulaire de contact :** votre message et l'adresse de réponse fournie pour vous répondre (art. 6(1)(f) du RGPD), conservés jusqu'au traitement de la demande et au plus 1 an.
- **Vérification de l'application et de l'appareil :** l'application demande à Google Play de confirmer qu'elle est bien l'application authentique provenant de Google Play sur un appareil véritable. Le serveur conserve le résultat (par exemple vérification réussie ou problème trouvé par Play Protect) afin d'assurer l'équité (art. 6(1)(f) du RGPD, intérêt légitime). Si elle échoue, certaines actions (relevés, échanges sur le marché) sont bloquées jusqu'à sa réussite. Vous pouvez demander un examen via le formulaire de contact.
- **Vérification de l’appareil iPhone :** App Attest d’Apple confirme que l’application fonctionne sur un véritable iPhone. Le téléphone reçoit une clé délivrée par Apple. Notre serveur ne conserve qu’un identifiant de cette clé et un compteur, afin de vérifier que les requêtes proviennent de ce téléphone. Il ne conserve jamais de données permettant d’identifier votre appareil.
- **Contrôles anti-triche :** en cas de saut de position physiquement impossible, d'échec de vérification de l'application/appareil ou de position GPS simulée, le serveur conserve une courte trace (date, nature, lieu) pour examen par les modérateurs (art. 6(1)(f) du RGPD, intérêt légitime), pendant au plus 1 an.
- **Identifiant d'appareil :** version hachée à sens unique de l'identifiant Android de cette application sur votre téléphone, pour reconnaître plusieurs entreprises sur le même appareil (une personne, une entreprise ; art. 6(1)(f) du RGPD, prévention de la triche). Jamais utilisé à des fins publicitaires ni partagé. Conservé pendant l'existence du compte.
- **Données techniques :** adresse IP, versions de l'appareil et de l'application et journaux du serveur nécessaires à l'exploitation et à la sécurité du service (art. 6(1)(f) du RGPD, intérêt légitime). Votre IP sert à protéger la connexion et limiter les requêtes et n'est pas associée à votre compte. Nous comptons également, pendant 30 jours, la fréquence et la durée des types de requêtes, sans données d'identification de joueurs ou d'IP.

## Autres destinataires des données

- **Autres joueurs :** voient le nom de votre entreprise, le niveau de Campus, le pays, le profil public, les classements et les positions du Campus et des hexagones. Votre position personnelle ne leur est jamais montrée.
- **OpenStreetMap** (OpenStreetMap Foundation, Royaume-Uni) fournit directement les images de carte à votre téléphone et reçoit donc votre IP et la zone de carte consultée (voir sa politique de confidentialité).
- **Cloudflare** (Cloudflare, Inc., États-Unis) protège notre serveur et notre site : toutes les connexions passent par son réseau, qui reçoit donc votre IP et les données transmises afin de protéger le service et de déterminer votre pays. Son contrôle Turnstile protège aussi le formulaire de contact du site (voir sa politique de confidentialité).
- **ip-api.com** servait à déterminer le pays dans les versions antérieures à 0.2.13, qui lui transmettaient l'adresse IP. Il ne reçoit rien d'autre et n'est plus utilisé depuis la version 0.2.13.
- **Google** fournit les services de localisation et la distribution sur Android, traite l'achat et le paiement du jeu ; nous ne voyons jamais vos données de paiement. Avec Google Play Games, Google vous connecte et reçoit vos succès (voir sa politique de confidentialité).
- **Notre hébergement :** le serveur fonctionne sur notre propre matériel en Croatie. **Google** conserve nos sauvegardes dans notre compte Google Drive privé.
- **Autorités :** uniquement lorsque la loi l'exige.

Google et Cloudflare peuvent traiter des données hors de l'Union européenne, notamment aux États-Unis, et OpenStreetMap est établi au Royaume-Uni. Ces transferts reposent sur une décision d'adéquation de l'UE (pour les États-Unis, le cadre UE–États-Unis de protection des données pour les entreprises certifiées) ou sur les clauses contractuelles types de l'UE.

Nous ne vendons ni ne louons les données personnelles et ne les partageons pas pour le marketing (« we do not sell or share your personal information », y compris au sens des lois américaines de protection des données comme la CCPA).

## Protection de vos données

- Toutes les connexions entre l'application et le serveur sont chiffrées (HTTPS/TLS).
- Les mots de passe sont stockés seulement sous forme de hachages salés ; personne, pas même nous, ne peut les lire.
- Les sessions de connexion sont signées et expirent ; plusieurs mots de passe erronés entraînent un blocage temporaire.
- Les autres joueurs ne reçoivent qu'un identifiant public aléatoire, jamais votre identifiant de compte interne.
- Seul l'opérateur accède au serveur et aux sauvegardes ; les comptes d'administration utilisent une connexion à deux étapes.
- Chaque joueur et adresse est soumis à un nombre maximal de requêtes par minute, et chaque action possède sa propre limite, pour éviter toute surcharge et utilisation abusive par scripts.
- En cas de violation de données personnelles risquant d'affecter vos droits, nous la signalons à l'autorité croate de protection des données (AZOP) dans les 72 heures ; en cas de risque élevé, nous avertissons également sans retard injustifié les joueurs concernés.

## Durées de conservation

- Données de compte et de jeu : pendant l'existence du compte.
- Journal d'activité : 7 jours. Signalements, dossiers de modération, contrôles anti-triche, interdictions terminées et messages de contact : au plus 1 an.
- Journaux du serveur et sauvegardes : au plus 30 jours.
- Si vous supprimez votre compte (dans l'application : Paramètres › Compte › Supprimer le compte, ou sur https://resources.vrabac.eu/delete.html), votre entreprise et toutes ses données de jeu sont effacées. Les comptes âgés de moins de 30 jours sont supprimés immédiatement ; les plus anciens après un délai d'attente de 30 jours, pendant lequel toute connexion annule la suppression (protection contre erreurs et mots de passe volés). Après suppression, les copies dans les journaux et sauvegardes disparaissent sous 30 jours. Les dossiers de modération et messages de contact peuvent encore mentionner votre entreprise jusqu'à leur limite d'un an ; les transactions restent pour l'autre entreprise sans mention de la vôtre. Nous ne conservons rien d'autre concernant les comptes supprimés.

## Vos droits

Selon le RGPD, vous pouvez demander l'accès à vos données, leur rectification, effacement, limitation, portabilité et vous opposer au traitement fondé sur l'intérêt légitime. Vous pouvez supprimer votre compte à tout moment (voir ci-dessus). Pour toute autre demande, utilisez le formulaire de contact. Vous pouvez également saisir une autorité de contrôle, en Croatie l'Agence de protection des données personnelles (AZOP, azop.hr).

## Enfants

Vous devez avoir au moins 16 ans ou l'autorisation d'un parent ou tuteur ; nous ne recueillons pas sciemment de données d'enfants de moins de 13 ans (également au sens de la loi américaine COPPA). Si vous pensez qu'un enfant a créé un compte, contactez-nous et nous le supprimerons.

## Modifications

Nous pouvons modifier cette politique à tout moment, par exemple si nous commençons à utiliser de nouveaux services. La version actuelle est toujours disponible dans le jeu (Plus › Politique de confidentialité) et sur https://resources.vrabac.eu/privacy.html. Toute modification vous est présentée à l'ouverture du jeu : vous pouvez l'accepter et continuer ou la refuser, ce qui ferme le jeu.

## Contact

{contact}
