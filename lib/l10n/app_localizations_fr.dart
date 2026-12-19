// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcomeTagline => 'VPN décentralisé par Beldex';

  @override
  String get welcomeDescription =>
      'Votre trafic transite par les masternodes Beldex, donc personne ne peut voir où vous allez.';

  @override
  String get welcomeNext => 'Suivant';

  @override
  String get homeConnect => 'Connecter';

  @override
  String get homeAddExitNode => 'Ajouter un nœud de sortie';

  @override
  String get homeStatus => 'Statut';

  @override
  String get homeConnecting => 'Connexion en cours';

  @override
  String get homeConnected => 'Connecté';

  @override
  String get homeDisconnected => 'Déconnecté';

  @override
  String get homeUpload => 'Importer';

  @override
  String get homeDownload => 'Télécharger';

  @override
  String get homeFetchingCountry => 'Pays de rencontre…';

  @override
  String get homeDisconnectingEllipsis => 'Déconnexion…';

  @override
  String get homeYourLocation => 'Votre emplacement';

  @override
  String get homeLocation => 'Emplacement';

  @override
  String get homeVpnExitServer => 'Serveur de sortie VPN';

  @override
  String get homeConnectButton => 'CONNECTER';

  @override
  String get homeConnectingButton => 'CONNEXION EN COURS';

  @override
  String get homeDisconnectButton => 'DÉCONNECTER';

  @override
  String get homeDisconnectingButton => 'DÉCONNEXION';

  @override
  String get homeSession => 'SESSION';

  @override
  String get homeDownloadLabel => 'TÉLÉCHARGER';

  @override
  String get homeUploadLabel => 'IMPORTER';

  @override
  String get changeNodeTitle => 'Changer de nœud';

  @override
  String get changeNodeBeldexNodes => 'Nœuds de Beldex';

  @override
  String get changeNodeContributorNodes => 'Nœuds contributeurs';

  @override
  String get changeNodeSwitched => 'Nœud de sortie commuté avec succès';

  @override
  String get changeNodeSwitchTitle => 'Nœud de commutation';

  @override
  String get changeNodeSwitchConfirm =>
      'Souhaitez-vous basculer vers le nœud sélectionné ?';

  @override
  String get commonOk => 'D\'ACCORD';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get addExitNodeTitle => 'Ajouter un nœud de sortie';

  @override
  String get addExitNodeExitNode => 'Nœud de sortie';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Le nœud de sortie ne doit pas être vide.';

  @override
  String get addExitNodeInvalid => 'Veuillez saisir un nœud de sortie valide';

  @override
  String get addExitNodeInvalidDns => 'Veuillez saisir un DNS valide';

  @override
  String get analyticsTitle => 'Analytique';

  @override
  String get analyticsIpAddress => 'Adresse IP';

  @override
  String get analyticsMyIp => 'Mon adresse IP';

  @override
  String get analyticsVpnIp => 'Adresse IP du VPN';

  @override
  String get analyticsDownload => 'Télécharger';

  @override
  String get analyticsUpload => 'Télécharger';

  @override
  String get analyticsMinuteAgo => 'Il y a une minute';

  @override
  String get analyticsNow => 'Maintenant';

  @override
  String get analyticsLogs => 'bûches';

  @override
  String get analyticsClear => 'Clair';

  @override
  String get analyticsCopy => 'Copie';

  @override
  String get analyticsCopied => 'Copié';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsGeneral => 'Général';

  @override
  String get settingsDarkTheme => 'Thème sombre';

  @override
  String get settingsSplitTunneling => 'Tunnelage fractionné';

  @override
  String get settingsOn => 'Activé';

  @override
  String get settingsOff => 'Désactivé';

  @override
  String get splitTunnelingSearchApps => 'Applications de recherche';

  @override
  String get splitTunnelingShowSystemApps =>
      'Afficher les applications système';

  @override
  String get splitTunnelingIncludedApps => 'Applications incluses';

  @override
  String get splitTunnelingNoApps => 'Aucune application trouvée pour ce nom !';

  @override
  String get settingsAutoConnect => 'Connexion automatique';

  @override
  String get settingsAdBlocker => 'Bloqueur de publicités';

  @override
  String get adBlockerDescription =>
      'Bloquez les publicités et les domaines de suivi connus sur toutes les applications connectées via BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Veuillez déconnecter BelNet pour activer ou désactiver le bloqueur de publicités.';

  @override
  String get adBlockerChangeFailed =>
      'Impossible de modifier le paramètre du bloqueur de publicités. Veuillez réessayer.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Le DNS privé Android est activé : désactivez-le dans les paramètres Android pour bloquer les publicités.';

  @override
  String get adBlockerDownloadingLists =>
      'Téléchargement des listes de filtres…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Liste intégrée de base ($domains) · Les listes complètes sont téléchargées en ligne · Appuyez pour réessayer';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Actifs · $blocked bloqués · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Reconnectez BelNet pour activer · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'S\'applique lorsque BelNet est connecté · mis à jour, échec';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Désactivez le blocage des logiciels malveillants pour activer le bloqueur de publicités.';

  @override
  String get adBlockerAdsTrackers => 'publicités et traqueurs';

  @override
  String get settingsBlockMalware => 'Bloquer les logiciels malveillants';

  @override
  String get settingsBlockMalwareDescription =>
      'Bloquer les sites web malveillants et pour adultes pour les applications connectées via BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Veuillez déconnecter BelNet pour activer ou désactiver le blocage des logiciels malveillants.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Impossible de modifier le paramètre de blocage des logiciels malveillants. Veuillez réessayer.';

  @override
  String get blockMalwareSitesLabel => 'sites malveillants et d\'hameçonnage';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Désactivez le bloqueur de publicités pour activer le blocage des logiciels malveillants.';

  @override
  String get languageAppLanguage => 'Langue de l\'application';

  @override
  String get languageChoose => 'Choisissez la langue';

  @override
  String get languageSearchHint => 'Langue de recherche';

  @override
  String get settingsInvitePeople => 'Inviter des gens';

  @override
  String get settingsReportIssue => 'Signaler un problème';

  @override
  String get settingsAboutApp => 'À propos de l\'application';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get aboutHeader => 'À PROPOS DE BELNET';

  @override
  String get aboutBody =>
      'À propos de BelNet\n\nBelNet est un service VPN décentralisé basé sur le réseau Beldex. Le VPN BelNet utilise les masternodes Beldex pour acheminer votre connexion.\n\nUn protocole de routage en oignon unique est utilisé pour chiffrer et acheminer vos données.\n\nQue sont les nœuds de sortie ?\n\nLes nœuds de sortie du réseau Beldex vous permettent de naviguer sur Internet sans exposer votre adresse IP. Ils masquent également votre localisation géographique.\n\nBelNet offre plusieurs avantages, notamment :\n\nDéblocage de contenu : Certains sites web peuvent être bloqués dans votre région. BelNet permet de les débloquer. Par exemple, une plateforme de streaming peut être restreinte dans votre région. Avec BelNet, vous pouvez débloquer ce site web, payer le service de streaming et profiter du contenu que vous aimez !\n\nMasquage de votre adresse IP et de votre localisation : Les sites web que vous visitez ne voient que l’adresse IP du nœud de sortie, tandis que votre adresse IP reste masquée. Votre activité en ligne reste totalement anonyme pour votre fournisseur d\'accès à Internet, votre opérateur mobile et même les autorités de régulation.\n\nSécurité : Vous êtes protégé(e) contre les pirates informatiques et les personnes malveillantes qui tentent de voler vos informations. Vos données restent confidentielles pendant votre navigation, réduisant ainsi considérablement les risques de vol de vos informations personnelles et confidentielles.\n\nProtection de votre identité : Le masquage de votre adresse IP protège également votre identité en ligne. Votre historique de navigation, votre historique d\'achats et vos informations financières restent confidentiels et accessibles uniquement à vous. Fini les cookies, les traqueurs et les publicités ciblées qui vous suivent partout !\n\nBelNet bloque-t-il les publicités ?\n\nBelNet dVPN inclut un bloqueur de publicités optionnel. Activé, il bloque les publicités pendant votre navigation sur BelNet.\n\nBelNet masque également votre adresse IP, préservant ainsi la confidentialité de votre historique de navigation vis-à-vis des sites visités et des tiers. Si le bloqueur de publicités est désactivé, vous pourrez toujours voir des publicités, mais elles ne seront pas basées sur votre historique de navigation.\n\nOù se trouvent les nœuds de sortie actuels ?\n\nIl existe actuellement trois nœuds de sortie actifs, maintenus par la fondation Beldex. Ils sont situés aux Pays-Bas (2) et en France (1).\n\nPeut-on configurer un nœud de sortie ?\n\nOui, tout le monde peut configurer un nœud de sortie. Consultez le site web de BelNet pour obtenir la documentation complète sur la configuration d\'un nœud de sortie.\n\nVous trouverez également le guide de configuration dans la documentation Beldex.\n\nLes contributeurs aux nœuds de sortie seront récompensés et leur nœud sera ajouté à l\'application BelNet. Pour ajouter votre nœud de sortie à l\'application BelNet, contactez outreach@beldex.io.\n\nQue sont les applications MN ?\n\nLes applications MN sont des applications décentralisées hébergées sur BelNet.\n\nLes applications MN sont axées sur la confidentialité et ne collectent ni ne divulguent aucune information personnelle sur l\'utilisateur.\n\nElles sont accessibles uniquement via une connexion à BelNet.\n\nVoici un exemple d\'application mobile (MNApp) accessible en activant BelNet :\n\nhttp://explorer.bdx/\n\nQue sont les noms BNS ?\n\nBNS signifie Beldex Name Service (Service de noms Beldex). Les noms BNS sont des noms de domaine lisibles par l\'utilisateur sur BelNet. BNS est un service de noms de domaine décentralisé, sans censure et toujours opérationnel.\n\nIl offre de nombreuses fonctionnalités. Par exemple, les noms BNS peuvent être associés à des applications mobiles pour les rendre plus lisibles et faciles à trouver.\n\nL\'équipe Beldex étudie la possibilité d\'associer les noms BNS aux identifiants BChat et à l\'adresse de votre portefeuille afin que vous puissiez envoyer et recevoir des messages ainsi que des BDX avec votre nom BNS.\n\nLes noms BNS se terminent par le domaine de premier niveau .bdx.\n\nExemple : votre_nom.bdx\n\nCrédits : BelNet utilise plusieurs protocoles conçus par les projets open source Tor, I2P et Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Impossible de télécharger le programme d\'amorçage réseau - vérifiez votre connexion';

  @override
  String get toastConnectFailed =>
      'Impossible d\'établir la connexion Belnet. Veuillez réessayer.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Le nœud de sortie est invalide ou inaccessible. Passage au nœud de sortie par défaut.';

  @override
  String get toastSwitchingDefault => 'Passage au nœud de sortie par défaut';

  @override
  String get toastExitUnreachableReconnecting =>
      'Nœud de sortie inaccessible, reconnexion en cours...';

  @override
  String get toastUnprecedentedTraffic =>
      'Trafic sans précédent au niveau du nœud de sortie. Veuillez changer de nœud de sortie et réessayer.';

  @override
  String get toastExitSwitchUnverified =>
      'Impossible de vérifier le commutateur de nœud de sortie';

  @override
  String get toastNoInternet =>
      'Pas d\'Internet. Assurez-vous que le Wi-Fi/les données mobiles sont activés.';

  @override
  String get toastDisconnectToSelect =>
      'Veuillez déconnecter le nœud actuel pour sélectionner le nouveau nœud.';

  @override
  String get toastNodeAlreadySelected =>
      'Ce nœud est déjà sélectionné. Veuillez en sélectionner un autre dans la liste.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Veuillez déconnecter le nœud actuel pour modifier les paramètres de tunnelage fractionné.';

  @override
  String get toastPrivateDnsProvider =>
      'Le DNS privé Android est configuré pour un fournisseur : désactivez-le dans les paramètres Android pour que le blocage des publicités fonctionne.';

  @override
  String get toastAdBlockerReconnect =>
      'Le bloqueur de publicités est activé. Reconnectez-vous à BelNet pour commencer à bloquer les publicités.';

  @override
  String get toastCheckingLists =>
      'Vérification des mises à jour des listes de filtres…';

  @override
  String get toastLogsCleared => 'Journal des opérations terminé !';

  @override
  String get toastCopied => 'Copié dans le presse-papiers !';

  @override
  String get toastInvalidExitNode =>
      'Veuillez saisir un nœud de sortie valide.';

  @override
  String get errorNoInternetTitle => 'Aucune connexion internet';

  @override
  String get errorNoInternetMessage =>
      'Vous n\'êtes pas connecté à Internet. Assurez-vous que le Wi-Fi ou les données mobiles sont activés.';

  @override
  String get errorBootstrapDownload =>
      'Impossible de télécharger le programme d\'amorçage du réseau';

  @override
  String get errorExitTunnelNotReady =>
      'Le tunnel de sortie n\'était pas prêt.';

  @override
  String get errorServiceNotStarted =>
      'Le service BelNet n\'a pas pu être démarré.';

  @override
  String get errorCouldNotConnect => 'Impossible de se connecter';

  @override
  String mapIpVisible(String ip) {
    return 'Votre adresse IP $ip est visible';
  }

  @override
  String get mapIpAddressVisible => 'Votre adresse IP est visible.';

  @override
  String get mapLocationUnavailable => 'Lieu indisponible';

  @override
  String get mapUnavailable => 'Carte indisponible';

  @override
  String get statusFailed => 'Échoué';

  @override
  String get statusNotProtected => 'Non protégé';

  @override
  String get statusExposed => 'Exposé';

  @override
  String get statusConnectionFailed => 'Échec de la connexion';

  @override
  String get statusSelectedNotConnected => 'Sélectionné, non connecté';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Reconnectez BelNet pour activer $n domaines.';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Liste intégrée de base ($n domaines) · Les listes complètes sont téléchargées en ligne · Appuyez pour réessayer · Dernière mise à jour impossible';
  }

  @override
  String get analyticsNoLogs => 'Aucun journal d\'activité pour le moment';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Langue de l\'appareil ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Confidentialité et protection';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count bloqués pendant cette session';
  }

  @override
  String get settingsHops => 'Sauts';

  @override
  String get settingsHopsLiveSeePaths =>
      'En direct · voir vos chemins de masternodes';

  @override
  String get settingsHopsLiveBuilding =>
      'En direct · chemins en cours de création';

  @override
  String get settingsHopsDescription =>
      'Masternodes par lesquels passe votre trafic';

  @override
  String settingsShareMessage(String url) {
    return 'Salut, j\'utilise BelNet pour naviguer en toute confidentialité. Essaie-le ! Télécharge-le sur $url';
  }

  @override
  String get languageUseDevice => 'Utiliser la langue de l\'appareil';

  @override
  String get languageNoMatch => 'Aucune langue correspondante';

  @override
  String get hopsLiveBadge => 'EN DIRECT';

  @override
  String get hopsLive => 'En direct';

  @override
  String get hopsSeePaths => 'Voir vos chemins de masternodes';

  @override
  String get hopsPathsBeingBuilt => 'Chemins en cours de création';

  @override
  String get hopsNotConnectedTitle => 'Non connecté';

  @override
  String get hopsNotConnectedText =>
      'Connectez-vous pour voir les masternodes par lesquels passe votre trafic. Les chemins sont lus en direct depuis BelNet pendant la connexion et une fois connecté.';

  @override
  String get hopsFindingMasternodes => 'Recherche de masternodes…';

  @override
  String get hopsReadingRoutes => 'Lecture des chemins…';

  @override
  String get hopsRoutesUnavailable => 'Chemins indisponibles';

  @override
  String get hopsNotReported =>
      'BelNet n\'a pas indiqué ses chemins pour le moment. Tirez vers le bas pour réessayer.';

  @override
  String get hopsPathsAppear =>
      'Les chemins apparaissent ici au fur et à mesure que BelNet les crée.';

  @override
  String get hopsTrafficUsesActive => 'Le trafic utilise le chemin Actif';

  @override
  String get hopsUpdatedJustNow => 'mis à jour à l\'instant';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'mis à jour il y a $seconds s';
  }

  @override
  String get hopsPullToRefresh => 'tirez pour actualiser';

  @override
  String get hopsPathsBuilt => 'Chemins créés';

  @override
  String get hopsReady => 'Prêts';

  @override
  String get hopsHopsEach => 'Sauts par chemin';

  @override
  String get hopsActive => 'Actif';

  @override
  String get hopsStandby => 'En veille';

  @override
  String get hopsBuilding => 'En création';

  @override
  String hopsPath(int index) {
    return 'Chemin $index';
  }

  @override
  String get hopsYourDevice => 'Votre appareil';

  @override
  String get hopsTrafficEnters => 'Le trafic entre dans le tunnel ici';

  @override
  String get hopsAddressNotReported => 'Adresse non indiquée';

  @override
  String hopsRelay(int number) {
    return 'Relais $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nœud de sortie · le trafic atteint Internet ici';

  @override
  String get hopsBelnetNetwork => 'Réseau BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Fin du chemin · sert à atteindre la sortie et les services';

  @override
  String get adBlockerTurnOnToDownload =>
      'Activez le bloqueur de publicités pour télécharger ses listes de filtres.';

  @override
  String get adBlockerStatBlocked => 'Publicités et traqueurs\nbloqués';

  @override
  String get adBlockerStatDomains => 'Domaines dans\nles listes de filtres';

  @override
  String get adBlockerStatDataSaved =>
      'Données économisées\ndans cette session';

  @override
  String get adBlockerFilterLists => 'Listes de filtres';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Listes de filtres ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Rechercher des mises à jour';

  @override
  String get adBlockerListsInfo =>
      'Les listes sont téléchargées une fois puis mises à jour automatiquement toutes les 24 heures.';

  @override
  String get adBlockerBasicListFailed =>
      'Impossible de télécharger les listes de filtres · liste de base utilisée · appuyez sur ⟳ pour réessayer';

  @override
  String get adBlockerBasicListWaiting =>
      'Liste de base utilisée jusqu\'au téléchargement des listes de filtres';

  @override
  String get adBlockerActiveProtecting =>
      'Actif · protège les applications connectées';

  @override
  String get adBlockerReconnectToApply => 'Reconnectez BelNet pour activer';

  @override
  String get adBlockerOnWhenConnected =>
      'Activé · protège les applications lorsque BelNet est connecté';

  @override
  String get adBlockerSourceDownloading => 'Téléchargement…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get adBlockerSourceWaiting => 'En attente';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domaines';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'mis à jour $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'échec de la dernière mise à jour';

  @override
  String get adBlockerSourceFailed => 'Échec du téléchargement · sera réessayé';

  @override
  String get adBlockerSourceNotDownloaded => 'Pas encore téléchargé';

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int n) {
    return 'il y a $n min';
  }

  @override
  String timeHoursAgo(int n) {
    return 'il y a $n h';
  }

  @override
  String timeDaysAgo(int n) {
    return 'il y a $n j';
  }

  @override
  String get homeProtection => 'PROTECTION';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Veuillez déconnecter BelNet pour activer ou désactiver $feature.';
  }

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get exitNodeLoadFailed => 'Impossible de charger les nœuds de sortie';
}
