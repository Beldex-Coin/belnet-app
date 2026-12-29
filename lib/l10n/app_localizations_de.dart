// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get welcomeTagline => 'Dezentrales VPN von Beldex';

  @override
  String get welcomeDescription =>
      'Ihr Datenverkehr wird über Beldex-Masternodes geleitet, sodass niemand sehen kann, wohin Sie gehen.';

  @override
  String get welcomeNext => 'Nächste';

  @override
  String get homeConnect => 'Verbinden';

  @override
  String get homeAddExitNode => 'Füge einen Ausgangsknoten hinzu.';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Verbindung';

  @override
  String get homeConnected => 'Verbunden';

  @override
  String get homeDisconnected => 'Getrennt';

  @override
  String get homeUpload => 'Hochladen';

  @override
  String get homeDownload => 'Herunterladen';

  @override
  String get homeFetchingCountry => 'Reizvolles Land…';

  @override
  String get homeDisconnectingEllipsis => 'Verbindung wird getrennt…';

  @override
  String get homeYourLocation => 'Ihr Standort';

  @override
  String get homeLocation => 'Standort';

  @override
  String get homeVpnExitServer => 'VPN-Exit-Server';

  @override
  String get homeConnectButton => 'VERBINDEN';

  @override
  String get homeConnectingButton => 'VERBINDUNG';

  @override
  String get homeDisconnectButton => 'TRENNEN';

  @override
  String get homeDisconnectingButton => 'TRENNEN';

  @override
  String get homeSession => 'SITZUNG';

  @override
  String get homeDownloadLabel => 'HERUNTERLADEN';

  @override
  String get homeUploadLabel => 'HOCHLADEN';

  @override
  String get changeNodeTitle => 'Knoten ändern';

  @override
  String get changeNodeBeldexNodes => 'Beldex-Knoten';

  @override
  String get changeNodeContributorNodes => 'Mitwirkende Knoten';

  @override
  String get changeNodeSwitched =>
      'Der Ausgangsknoten wurde erfolgreich umgeschaltet.';

  @override
  String get changeNodeSwitchTitle => 'Switch-Knoten';

  @override
  String get changeNodeSwitchConfirm =>
      'Möchten Sie mit dem ausgewählten Knoten wechseln?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Stornieren';

  @override
  String get addExitNodeTitle => 'Füge einen Ausgangsknoten hinzu.';

  @override
  String get addExitNodeExitNode => 'Ausgangsknoten';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Der Ausgangsknoten darf nicht leer sein.';

  @override
  String get addExitNodeInvalid =>
      'Bitte geben Sie einen gültigen Exit-Knoten ein.';

  @override
  String get addExitNodeInvalidDns =>
      'Bitte geben Sie einen gültigen DNS-Namen ein.';

  @override
  String get analyticsTitle => 'Analysen';

  @override
  String get analyticsIpAddress => 'IP-Adresse';

  @override
  String get analyticsMyIp => 'Meine IP';

  @override
  String get analyticsVpnIp => 'VPN-IP';

  @override
  String get analyticsDownload => 'Herunterladen';

  @override
  String get analyticsUpload => 'Hochladen';

  @override
  String get analyticsMinuteAgo => 'vor einer Minute';

  @override
  String get analyticsNow => 'Jetzt';

  @override
  String get analyticsLogs => 'Protokolle';

  @override
  String get analyticsClear => 'Klar';

  @override
  String get analyticsCopy => 'Kopie';

  @override
  String get analyticsCopied => 'Kopiert';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsGeneral => 'Allgemein';

  @override
  String get settingsDarkTheme => 'Dunkles Design';

  @override
  String get settingsSplitTunneling => 'Split-Tunneling';

  @override
  String get settingsOn => 'An';

  @override
  String get settingsOff => 'Aus';

  @override
  String get splitTunnelingSearchApps => 'Such-Apps';

  @override
  String get splitTunnelingShowSystemApps => 'System-Apps anzeigen';

  @override
  String get splitTunnelingIncludedApps => 'Enthaltene Apps';

  @override
  String get splitTunnelingNoApps =>
      'Unter diesem Namen wurden keine Apps gefunden!';

  @override
  String get settingsAutoConnect => 'Automatische Verbindung';

  @override
  String get settingsAdBlocker => 'Werbeblocker';

  @override
  String get adBlockerDescription =>
      'Blockiert Werbung und bekannte Tracking-Domains in allen über BelNet verbundenen Apps.';

  @override
  String get adBlockerDisconnectFirst =>
      'Bitte trennen Sie die Verbindung zu BelNet, um den Werbeblocker ein- oder auszuschalten.';

  @override
  String get adBlockerChangeFailed =>
      'Die Werbeblocker-Einstellung konnte nicht geändert werden. Bitte versuchen Sie es erneut.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Der private DNS-Server von Android ist aktiviert: Deaktivieren Sie ihn in den Android-Einstellungen, damit Werbung blockiert werden kann.';

  @override
  String get adBlockerDownloadingLists =>
      'Filterlisten werden heruntergeladen…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Einfache integrierte Liste ($domains) · Vollständige Listen werden bei Online-Verbindung heruntergeladen · Zum erneuten Versuch tippen';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktiv · $blocked blockiert · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Stellen Sie die BelNet-Verbindung wieder her, um $domains zu aktivieren.';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Gilt, wenn BelNet verbunden ist · aktualisiert, fehlgeschlagen';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Deaktivieren Sie den Malware-Blocker, um den Werbeblocker zu aktivieren.';

  @override
  String get adBlockerAdsTrackers => 'Werbung & Tracker';

  @override
  String get settingsBlockMalware => 'Malware blockieren';

  @override
  String get settingsBlockMalwareDescription =>
      'Schädliche und für Erwachsene bestimmt Webseiten für Apps, die über BelNet verbunden sind, können blockiert werden.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Bitte trennen Sie BelNet, um den Malware-Schutz ein- oder auszuschalten.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Die Einstellung zum Blockieren von Schadsoftware konnte nicht geändert werden. Bitte versuchen Sie es erneut.';

  @override
  String get blockMalwareSitesLabel => 'schädliche und Phishing-Websites';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Deaktivieren Sie den Werbeblocker, um den Malware-Blocker zu aktivieren.';

  @override
  String get languageAppLanguage => 'App-Sprache';

  @override
  String get languageChoose => 'Sprache auswählen';

  @override
  String get languageSearchHint => 'Suchsprache';

  @override
  String get settingsInvitePeople => 'Lade Leute ein';

  @override
  String get settingsReportIssue => 'Problem melden';

  @override
  String get settingsAboutApp => 'Über die App';

  @override
  String get settingsAbout => 'Um';

  @override
  String get aboutHeader => 'ÜBER BELNET';

  @override
  String get aboutBody =>
      'Über BelNet\n\nBelNet ist ein dezentraler VPN-Dienst, der auf dem Beldex-Netzwerk basiert. BelNet dVPN nutzt Beldex-Masternodes, um Ihre Verbindung zu routen.\n\nEin einzigartiges Onion-Routing-Protokoll wird verwendet, um Ihre Daten zu verschlüsseln und zu routen.\n\nWas sind Exit-Nodes?\nExit-Nodes im Beldex-Netzwerk ermöglichen Ihnen das Surfen im Internet, ohne Ihre IP-Adresse preiszugeben. Sie verbergen auch Ihren geografischen Standort.\n\nBelNet bietet verschiedene Anwendungsmöglichkeiten, darunter:\n\nEntsperrung von Inhalten: Bestimmte Websites sind in Ihrer Region möglicherweise gesperrt. Mit BelNet können Sie diese Websites entsperren. Beispielsweise kann eine Streaming-Plattform in Ihrer Region eingeschränkt sein. Mit BelNet können Sie diese Website entsperren, den Streaming-Dienst bezahlen und Ihre Lieblingsinhalte genießen!\n\nVerschleierung Ihrer IP-Adresse und Ihres Standorts: Die von Ihnen besuchten Websites sehen nur die IP-Adresse des Exit-Nodes, während Ihre eigene IP-Adresse verborgen bleibt. Sie ist auch vor Ihrem Internetdienstanbieter (ISP), Ihrem Mobilfunknetzbetreiber und sogar vor Aufsichtsbehörden verborgen. Ihre Online-Aktivitäten bleiben absolut anonym!\n\nSicherheit: Sie sind vor Hackern und anderen Angreifern geschützt, die versuchen, Ihre Daten zu stehlen. Da alle Ihre Daten beim Surfen vertraulich bleiben, haben Kriminelle kaum eine Chance, an Ihre persönlichen und vertraulichen Informationen zu gelangen.\n\nSchutz Ihrer Identität: Durch die Verschleierung Ihrer IP-Adresse wird auch Ihre Online-Identität geschützt. Ihr Browserverlauf, Ihre Kaufhistorie und alle Finanzinformationen sind nur für Sie einsehbar. Das bedeutet: keine Cookies, Tracker und personalisierte Werbung mehr, die Sie überallhin verfolgen.\n\nBlockiert BelNet Werbung?\nBelNet dVPN enthält einen optionalen Werbeblocker. Wenn Sie diesen aktivieren, werden Anzeigen während der Nutzung von BelNet blockiert.\n\nBelNet verbirgt außerdem Ihre IP-Adresse, sodass Ihr Browserverlauf vor den von Ihnen besuchten Websites und Dritten privat bleibt. Wenn der Werbeblocker deaktiviert ist, werden Ihnen möglicherweise weiterhin Anzeigen angezeigt, diese basieren jedoch nicht auf Ihrem Browserverlauf.\n\nWo befinden sich die aktuellen Exit-Nodes? Aktuell werden drei aktive Exit-Nodes von der Beldex Foundation betrieben. Diese befinden sich in den Niederlanden (2) und Frankreich (1).\n\nKann man einen Exit-Node einrichten?\n\nJa, jeder kann einen Exit-Node einrichten. Eine vollständige Anleitung dazu finden Sie auf der BelNet-Website.\n\nDie Einrichtungsanleitung finden Sie auch in der Beldex-Dokumentation.\n\nMitwirkende an Exit-Nodes werden belohnt und ihr Node wird der BelNet-App hinzugefügt. Um Ihren Exit-Node zur BelNet-App hinzuzufügen, kontaktieren Sie uns bitte unter outreach@beldex.io.\n\nWas sind MN Apps?\n\nMN Apps sind dezentrale Anwendungen, die auf BelNet gehostet werden.\n\nMN Apps legen Wert auf Datenschutz und erfassen oder geben keine personenbezogenen Daten der Nutzer weiter.\n\nSie sind nur über eine Verbindung zu BelNet zugänglich.\n\nHier ist eine Beispiel-MNApp, auf die Sie durch Aktivieren von BelNet zugreifen können:\n\nhttp://explorer.bdx/\n\nWas sind BNS-Namen?\n\nBNS steht für Beldex Name Service. BNS-Namen sind lesbare Domainnamen im BelNet. BNS ist ein zensurfreier, dezentraler und unaufhaltsamer Domainnamendienst.\n\nEr bietet viele Anwendungsmöglichkeiten. Beispielsweise können BNS-Namen MN-Apps zugeordnet werden, um diese leichter lesbar und auffindbar zu machen.\n\nDas Beldex-Team untersucht die Möglichkeit, BNS-Namen BChat-IDs und Ihrer Wallet-Adresse zuzuordnen, sodass Sie mit Ihrem BNS-Namen Nachrichten und BDX senden und empfangen können.\n\nBNS-Namen enden mit der Top-Level-Domain .bdx.\n\nBeispiel: Ihrname.bdx\n\nHinweis: BelNet verwendet mehrere Protokolle, die von den Open-Source-Projekten Tor, I2P und Lokinet entwickelt wurden.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Netzwerk-Bootstrap konnte nicht heruntergeladen werden – überprüfen Sie Ihre Verbindung.';

  @override
  String get toastConnectFailed =>
      'Es konnte keine Belnet-Verbindung hergestellt werden. Bitte versuchen Sie es erneut.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Der Exit-Knoten ist ungültig oder nicht erreichbar. Es wird auf den Standard-Exit-Knoten umgeschaltet.';

  @override
  String get toastSwitchingDefault => 'Wechsel zum Standard-Exit-Knoten';

  @override
  String get toastExitUnreachableReconnecting =>
      'Exit-Knoten nicht erreichbar, Verbindung wird wiederhergestellt...';

  @override
  String get toastUnprecedentedTraffic =>
      'Ungewöhnlich hoher Datenverkehr am Exit-Knoten. Bitte ändern Sie den Exit-Knoten und versuchen Sie es erneut.';

  @override
  String get toastExitSwitchUnverified =>
      'Die Überprüfung des Ausgangsknotenschalters fehlschlug.';

  @override
  String get toastNoInternet =>
      'Kein Internet. Stellen Sie sicher, dass WLAN/mobile Daten aktiviert sind.';

  @override
  String get toastDisconnectToSelect =>
      'Bitte trennen Sie den aktuellen Knoten, um den neuen Knoten auszuwählen.';

  @override
  String get toastNodeAlreadySelected =>
      'Dieser Knoten ist bereits ausgewählt. Bitte wählen Sie einen anderen aus der Liste aus.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Bitte trennen Sie den aktuellen Knoten, um die Split-Tunneling-Einstellungen zu ändern.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS ist auf einen Anbieter eingestellt: Deaktivieren Sie es in den Android-Einstellungen, damit die Werbeblockierung funktioniert.';

  @override
  String get toastAdBlockerReconnect =>
      'Der Werbeblocker ist aktiviert. Stellen Sie eine neue Verbindung zu BelNet her, um die Werbeblockierung zu starten.';

  @override
  String get toastCheckingLists =>
      'Überprüfe Filterlisten auf Aktualisierungen…';

  @override
  String get toastLogsCleared => 'Protokolle gelöscht!';

  @override
  String get toastCopied => 'In die Zwischenablage kopiert!';

  @override
  String get toastInvalidExitNode =>
      'Bitte geben Sie einen gültigen Exit-Knoten ein.';

  @override
  String get errorNoInternetTitle => 'Keine Internetverbindung';

  @override
  String get errorNoInternetMessage =>
      'Sie sind nicht mit dem Internet verbunden. Stellen Sie sicher, dass WLAN/mobile Daten aktiviert sind.';

  @override
  String get errorBootstrapDownload =>
      'Netzwerk-Bootstrap konnte nicht heruntergeladen werden';

  @override
  String get errorExitTunnelNotReady =>
      'Der Ausfahrttunnel war noch nicht fertig.';

  @override
  String get errorServiceNotStarted =>
      'Der BelNet-Dienst konnte nicht gestartet werden.';

  @override
  String get errorCouldNotConnect =>
      'Verbindung konnte nicht hergestellt werden.';

  @override
  String mapIpVisible(String ip) {
    return 'Ihre IP-Adresse $ip ist sichtbar';
  }

  @override
  String get mapIpAddressVisible => 'Ihre IP-Adresse ist sichtbar';

  @override
  String get mapLocationUnavailable => 'Standort nicht verfügbar';

  @override
  String get mapUnavailable => 'Karte nicht verfügbar';

  @override
  String get statusFailed => 'Fehlgeschlagen';

  @override
  String get statusNotProtected => 'Nicht geschützt';

  @override
  String get statusExposed => 'Ausgesetzt';

  @override
  String get statusConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get statusSelectedNotConnected => 'Ausgewählt, nicht verbunden';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'BelNet erneut verbinden, um $n Domänen zu aktivieren';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Einfache integrierte Liste ($n Domänen) · Vollständige Listen werden bei Online-Verbindung heruntergeladen · Zum Wiederholen tippen · Letzte Aktualisierung fehlgeschlagen';
  }

  @override
  String get analyticsNoLogs => 'Noch keine Protokolle.';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Gerätesprache ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Datenschutz & Sicherheit';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count in dieser Sitzung blockiert';
  }

  @override
  String get settingsHops => 'Hops';

  @override
  String get settingsHopsLiveSeePaths =>
      'Live · deine Masternode-Pfade ansehen';

  @override
  String get settingsHopsLiveBuilding => 'Live · Pfade werden aufgebaut';

  @override
  String get settingsHopsDescription =>
      'Masternodes, über die dein Datenverkehr läuft';

  @override
  String settingsShareMessage(String url) {
    return 'Hey, ich nutze BelNet, um vertraulich zu surfen. Probier es selbst aus! Hier herunterladen: $url';
  }

  @override
  String get languageUseDevice => 'Gerätesprache verwenden';

  @override
  String get languageNoMatch => 'Keine passende Sprache';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Deine Masternode-Pfade ansehen';

  @override
  String get hopsPathsBeingBuilt => 'Pfade werden aufgebaut';

  @override
  String get hopsNotConnectedTitle => 'Nicht verbunden';

  @override
  String get hopsNotConnectedText =>
      'Verbinde dich, um die Masternodes zu sehen, über die dein Datenverkehr läuft. Die Pfade werden beim Verbinden und im verbundenen Zustand live aus BelNet gelesen.';

  @override
  String get hopsFindingMasternodes => 'Masternodes werden gesucht…';

  @override
  String get hopsReadingRoutes => 'Pfade werden gelesen…';

  @override
  String get hopsRoutesUnavailable => 'Pfade nicht verfügbar';

  @override
  String get hopsNotReported =>
      'BelNet hat seine Pfade gerade nicht gemeldet. Zum Wiederholen nach unten ziehen.';

  @override
  String get hopsPathsAppear =>
      'Pfade erscheinen hier, sobald BelNet sie aufbaut.';

  @override
  String get hopsTrafficUsesActive => 'Der Datenverkehr nutzt den aktiven Pfad';

  @override
  String get hopsUpdatedJustNow => 'gerade aktualisiert';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'vor $seconds s aktualisiert';
  }

  @override
  String get hopsPullToRefresh => 'zum Aktualisieren ziehen';

  @override
  String get hopsPathsBuilt => 'Pfade aufgebaut';

  @override
  String get hopsReady => 'Bereit';

  @override
  String get hopsHopsEach => 'Hops pro Pfad';

  @override
  String get hopsActive => 'Aktiv';

  @override
  String get hopsStandby => 'Bereitschaft';

  @override
  String get hopsBuilding => 'Im Aufbau';

  @override
  String hopsPath(int index) {
    return 'Pfad $index';
  }

  @override
  String get hopsYourDevice => 'Dein Gerät';

  @override
  String get hopsTrafficEnters => 'Hier gelangt der Datenverkehr in den Tunnel';

  @override
  String get hopsAddressNotReported => 'Adresse nicht gemeldet';

  @override
  String hopsRelay(int number) {
    return 'Relay $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Ausgangsknoten · hier erreicht der Datenverkehr das Internet';

  @override
  String get hopsBelnetNetwork => 'BelNet-Netzwerk';

  @override
  String get hopsPathEndSubtitle =>
      'Pfadende · wird genutzt, um den Ausgang und Dienste zu erreichen';

  @override
  String get adBlockerTurnOnToDownload =>
      'Aktiviere den Werbeblocker, um seine Filterlisten herunterzuladen.';

  @override
  String get adBlockerStatBlocked => 'Werbung & Tracker\nblockiert';

  @override
  String get adBlockerStatDomains => 'Domains in\nFilterlisten';

  @override
  String get adBlockerStatDataSaved => 'Gesparte Daten\nin dieser Sitzung';

  @override
  String get adBlockerFilterLists => 'Filterlisten';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filterlisten ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Nach Updates suchen';

  @override
  String get adBlockerListsInfo =>
      'Listen werden einmal heruntergeladen und alle 24 Stunden automatisch aktualisiert.';

  @override
  String get adBlockerBasicListFailed =>
      'Filterlisten konnten nicht geladen werden · Basisliste wird verwendet · ⟳ tippen zum Wiederholen';

  @override
  String get adBlockerBasicListWaiting =>
      'Basisliste wird verwendet, bis die Filterlisten geladen sind';

  @override
  String get adBlockerActiveProtecting => 'Aktiv · schützt verbundene Apps';

  @override
  String get adBlockerReconnectToApply => 'BelNet zum Aktivieren neu verbinden';

  @override
  String get adBlockerOnWhenConnected =>
      'An · schützt Apps, wenn BelNet verbunden ist';

  @override
  String get adBlockerSourceDownloading => 'Wird heruntergeladen…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Wird heruntergeladen… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Wartet';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count Domains';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'aktualisiert $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'letzte Aktualisierung fehlgeschlagen';

  @override
  String get adBlockerSourceFailed =>
      'Download fehlgeschlagen · wird wiederholt';

  @override
  String get adBlockerSourceNotDownloaded => 'Noch nicht heruntergeladen';

  @override
  String get timeJustNow => 'gerade eben';

  @override
  String timeMinutesAgo(int n) {
    return 'vor $n Min.';
  }

  @override
  String timeHoursAgo(int n) {
    return 'vor $n Std.';
  }

  @override
  String timeDaysAgo(int n) {
    return 'vor $n T.';
  }

  @override
  String get homeProtection => 'SCHUTZ';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Bitte trenne BelNet, um $feature ein- oder auszuschalten.';
  }

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get exitNodeLoadFailed =>
      'Die Ausgangsknoten konnten nicht geladen werden';
}
