// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get welcomeTagline => 'Gedecentraliseerde VPN van Beldex';

  @override
  String get welcomeDescription =>
      'Je internetverkeer loopt via Beldex Masternodes, waardoor niemand kan zien waar je naartoe gaat.';

  @override
  String get welcomeNext => 'Volgende';

  @override
  String get homeConnect => 'Verbinden';

  @override
  String get homeAddExitNode => 'Voeg een exit-knooppunt toe';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Verbinding maken';

  @override
  String get homeConnected => 'Aangesloten';

  @override
  String get homeDisconnected => 'Verbinding verbroken';

  @override
  String get homeUpload => 'Uploaden';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeFetchingCountry => 'Land ophalen…';

  @override
  String get homeDisconnectingEllipsis => 'De verbinding verbreken…';

  @override
  String get homeYourLocation => 'Uw locatie';

  @override
  String get homeLocation => 'Locatie';

  @override
  String get homeVpnExitServer => 'VPN-uitgangsserver';

  @override
  String get homeConnectButton => 'VERBINDEN';

  @override
  String get homeConnectingButton => 'VERBINDING VERBROKEN';

  @override
  String get homeDisconnectButton => 'VERBINDING VERBREKEN';

  @override
  String get homeDisconnectingButton => 'VERBINDING VERBREKEN';

  @override
  String get homeSession => 'SESSIE';

  @override
  String get homeDownloadLabel => 'DOWNLOADEN';

  @override
  String get homeUploadLabel => 'UPLOADEN';

  @override
  String get changeNodeTitle => 'Knooppunt wijzigen';

  @override
  String get changeNodeBeldexNodes => 'Beldex-knooppunten';

  @override
  String get changeNodeContributorNodes => 'Bijdragerknooppunten';

  @override
  String get changeNodeSwitched => 'Uitgangsknooppunt succesvol overgeschakeld';

  @override
  String get changeNodeSwitchTitle => 'Schakelknooppunt';

  @override
  String get changeNodeSwitchConfirm =>
      'Wil je wisselen met het geselecteerde knooppunt?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get addExitNodeTitle => 'Voeg een exit-knooppunt toe';

  @override
  String get addExitNodeExitNode => 'Uitgangsknooppunt';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Het exit-knooppunt mag niet leeg zijn.';

  @override
  String get addExitNodeInvalid => 'Voer een geldig exit-knooppunt in.';

  @override
  String get addExitNodeInvalidDns => 'Voer een geldige DNS-server in.';

  @override
  String get analyticsTitle => 'Analyses';

  @override
  String get analyticsIpAddress => 'IP-adres';

  @override
  String get analyticsMyIp => 'Mijn IP-adres';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'Download';

  @override
  String get analyticsUpload => 'Uploaden';

  @override
  String get analyticsMinuteAgo => 'Een minuut geleden';

  @override
  String get analyticsNow => 'Nu';

  @override
  String get analyticsLogs => 'Logboeken';

  @override
  String get analyticsClear => 'Duidelijk';

  @override
  String get analyticsCopy => 'Kopiëren';

  @override
  String get analyticsCopied => 'Gekopieerd';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsGeneral => 'Algemeen';

  @override
  String get settingsDarkTheme => 'Donker thema';

  @override
  String get settingsSplitTunneling => 'Split Tunneling';

  @override
  String get settingsOn => 'Aan';

  @override
  String get settingsOff => 'Uit';

  @override
  String get splitTunnelingSearchApps => 'Zoek-apps';

  @override
  String get splitTunnelingShowSystemApps => 'Systeemapps weergeven';

  @override
  String get splitTunnelingIncludedApps => 'Inbegrepen apps';

  @override
  String get splitTunnelingNoApps => 'Geen apps gevonden met deze naam!';

  @override
  String get settingsAutoConnect => 'Automatisch verbinden';

  @override
  String get settingsAdBlocker => 'Advertentieblokkering';

  @override
  String get adBlockerDescription =>
      'Blokkeer advertenties en bekende trackingdomeinen in apps die via BelNet zijn verbonden.';

  @override
  String get adBlockerDisconnectFirst =>
      'Koppel BelNet los om de advertentieblokkering in of uit te schakelen.';

  @override
  String get adBlockerChangeFailed =>
      'Het is niet gelukt om de instellingen van de advertentieblokkering te wijzigen. Probeer het opnieuw.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Private DNS is ingeschakeld: schakel dit uit in de Android-instellingen zodat advertenties kunnen worden geblokkeerd.';

  @override
  String get adBlockerDownloadingLists => 'Filterlijsten downloaden…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Basis ingebouwde lijst ($domains) · volledige lijsten worden gedownload wanneer u online bent · tik om opnieuw te proberen';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Actief · $blocked geblokkeerd · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Maak opnieuw verbinding met BelNet om te activeren · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Van toepassing wanneer BelNet is verbonden · bijgewerkt, mislukt';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Schakel \'Malware blokkeren\' uit om de advertentieblokkering in te schakelen.';

  @override
  String get adBlockerAdsTrackers => 'advertenties en trackers';

  @override
  String get settingsBlockMalware => 'Blokkeer malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Blokkeer schadelijke en websites met inhoud voor volwassenen voor apps die via BelNet zijn verbonden.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Koppel BelNet los om de malwareblokkering in of uit te schakelen.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'De instelling \'Mailware blokkeren\' kon niet worden gewijzigd. Probeer het opnieuw.';

  @override
  String get blockMalwareSitesLabel => 'kwaadaardige en phishing-sites';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Schakel Ad Blocker uit om malware te blokkeren.';

  @override
  String get languageAppLanguage => 'App-taal';

  @override
  String get languageChoose => 'Kies een taal';

  @override
  String get languageSearchHint => 'Zoektaal';

  @override
  String get settingsInvitePeople => 'Nodig mensen uit';

  @override
  String get settingsReportIssue => 'Een probleem melden';

  @override
  String get settingsAboutApp => 'Over de app';

  @override
  String get settingsAbout => 'Over';

  @override
  String get aboutHeader => 'OVER BELNET';

  @override
  String get aboutBody =>
      'Over BelNet\n\nBelNet is een gedecentraliseerde VPN-service gebouwd op het Beldex-netwerk. De BelNet dVPN maakt gebruik van Beldex-masternodes om uw verbinding te routeren.\n\nEen uniek onion routing-protocol wordt gebruikt om uw gegevens te versleutelen en te routeren.\n\nWat zijn exit-nodes?\n\nExit-nodes in het Beldex-netwerk helpen u om op internet te surfen zonder uw IP-adres te onthullen. Ze verbergen ook uw geografische locatie.\n\nBelNet heeft verschillende toepassingen, waarvan de belangrijkste zijn:\n\nContent deblokkeren: bepaalde websites kunnen in uw regio geblokkeerd zijn. BelNet kan worden gebruikt om deze websites te deblokkeren. Een streamingplatform kan bijvoorbeeld in uw regio beperkt zijn. Met BelNet kunt u deze website deblokkeren, betalen voor de streamingdienst en genieten van uw favoriete content!\n\nUw IP-adres en locatie maskeren: de websites die u bezoekt zien alleen het IP-adres van de exit-node, terwijl uw IP-adres verborgen blijft. Het is ook verborgen voor uw internetprovider (ISP), mobiele netwerkoperator en zelfs nieuwsgierige toezichthouders. Je online activiteiten blijven volledig anoniem!\n\nBeveiliging: Je bent beschermd tegen hackers en kwaadwillenden die je gegevens proberen te stelen. Omdat alle gegevens over jou vertrouwelijk blijven tijdens het browsen, is de kans voor kwaadwillenden om je persoonlijke en vertrouwelijke informatie te bemachtigen zeer klein.\n\nBeschermt je identiteit: Door je IP-adres te maskeren, bescherm je ook je online identiteit. Je browsegeschiedenis, aankoopgeschiedenis en financiële gegevens zijn alleen voor jou toegankelijk. Dat betekent geen cookies, trackers en relevante advertenties meer die je overal volgen.\n\nBlokkeert BelNet advertenties?\n\nBelNet dVPN bevat een optionele advertentieblokker. Wanneer je deze inschakelt, worden advertenties geblokkeerd tijdens het browsen via BelNet.\n\nBelNet verbergt ook je IP-adres, zodat je browsegeschiedenis privé blijft voor de websites die je bezoekt en voor derden. Als de advertentieblokker is uitgeschakeld, zie je mogelijk nog steeds advertenties, maar deze zijn niet gebaseerd op je browsegeschiedenis.\n\nWaar bevinden zich de huidige exit-nodes?\n\nEr zijn momenteel drie actieve exit-nodes die worden beheerd door de Beldex Foundation. Deze bevinden zich in Nederland (2) en Frankrijk (1).\n\nKun je een exit-node opzetten?\n\nJa, iedereen kan een exit-node opzetten. Raadpleeg de BelNet-website voor volledige documentatie over het opzetten van een exit-node.\n\nJe vindt de installatiehandleiding ook in de Beldex-documentatie.\n\nBijdragers aan exit-nodes worden beloond en hun node wordt toegevoegd aan de BelNet-app. Neem contact op met outreach@beldex.io om je exit-node aan de BelNet-app toe te voegen.\n\nWat zijn MN Apps?\n\nMN Apps zijn gedecentraliseerde applicaties die worden gehost op BelNet.\n\nMN Apps zijn applicaties die gericht zijn op privacy en verzamelen of onthullen geen persoonlijke informatie over de gebruiker.\n\nZe zijn alleen toegankelijk door verbinding te maken met BelNet.\n\nHieronder vindt u een voorbeeld van een MNApp die u kunt gebruiken door BelNet in te schakelen:\nhttp://explorer.bdx/\n\nWat zijn BNS-namen?\n\nBNS staat voor Beldex Name Service. BNS-namen zijn leesbare domeinnamen op BelNet. BNS is een censuurvrije, gedecentraliseerde en onstopbare domeinnaamservice.\n\nHet biedt vele mogelijkheden. Zo kunnen BNS-namen bijvoorbeeld worden gekoppeld aan MN Apps, waardoor ze gemakkelijk leesbaar en vindbaar worden.\n\nHet Beldex-team onderzoekt de mogelijkheid om BNS-namen te koppelen aan BChat-ID\'s en uw walletadres, zodat u berichten en BDX kunt verzenden en ontvangen met uw BNS-naam.\n\nBNS-namen eindigen met het topdomein .bdx.\n\nVoorbeeld: uwnaam.bdx\n\nBronvermelding: BelNet maakt gebruik van verschillende protocollen die zijn ontwikkeld door de open-sourceprojecten Tor, I2P en Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Netwerkbootstrap kon niet worden gedownload - controleer uw verbinding.';

  @override
  String get toastConnectFailed =>
      'Er kon geen Belnet-verbinding tot stand worden gebracht. Probeer het later opnieuw.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Het exitknooppunt is ongeldig of onbereikbaar. Er wordt overgeschakeld naar het standaard exitknooppunt.';

  @override
  String get toastSwitchingDefault =>
      'Overschakelen naar standaard uitgangsknooppunt';

  @override
  String get toastExitUnreachableReconnecting =>
      'Uitgangsknooppunt onbereikbaar, opnieuw verbinding maken...';

  @override
  String get toastUnprecedentedTraffic =>
      'Ongekende verkeersdrukte bij het exit-knooppunt. Wijzig het exit-knooppunt en probeer het opnieuw.';

  @override
  String get toastExitSwitchUnverified =>
      'De exit-node-switch kon niet worden geverifieerd.';

  @override
  String get toastNoInternet =>
      'Geen internet. Zorg ervoor dat wifi/mobiele data is ingeschakeld.';

  @override
  String get toastDisconnectToSelect =>
      'Koppel het huidige knooppunt los om het nieuwe knooppunt te selecteren.';

  @override
  String get toastNodeAlreadySelected =>
      'Dit knooppunt is al geselecteerd. Selecteer een ander knooppunt uit de lijst.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Koppel het huidige knooppunt los om de split-tunneling-instellingen te wijzigen.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS is ingesteld op een provider: schakel dit uit in de Android-instellingen om advertentieblokkering te laten werken.';

  @override
  String get toastAdBlockerReconnect =>
      'De advertentieblokkering is ingeschakeld. Maak opnieuw verbinding met BelNet om advertenties te blokkeren.';

  @override
  String get toastCheckingLists => 'Filterlijsten controleren op updates…';

  @override
  String get toastLogsCleared => 'Logboeken gewist!';

  @override
  String get toastCopied => 'Gekopieerd naar het klembord!';

  @override
  String get toastInvalidExitNode => 'Voer een geldig exit-knooppunt in.';

  @override
  String get errorNoInternetTitle => 'Geen internetverbinding';

  @override
  String get errorNoInternetMessage =>
      'Je hebt geen internetverbinding. Zorg ervoor dat wifi/mobiele data is ingeschakeld.';

  @override
  String get errorBootstrapDownload =>
      'Het netwerkbootstrap-bestand kon niet worden gedownload.';

  @override
  String get errorExitTunnelNotReady =>
      'De uitgangstunnel was nog niet gereed.';

  @override
  String get errorServiceNotStarted =>
      'De BelNet-service kon niet worden gestart.';

  @override
  String get errorCouldNotConnect => 'Verbinding maken mislukt';

  @override
  String mapIpVisible(String ip) {
    return 'Uw IP-adres $ip is zichtbaar';
  }

  @override
  String get mapIpAddressVisible => 'Je IP-adres is zichtbaar';

  @override
  String get mapLocationUnavailable => 'Locatie niet beschikbaar';

  @override
  String get mapUnavailable => 'Kaart niet beschikbaar';

  @override
  String get statusFailed => 'Mislukt';

  @override
  String get statusNotProtected => 'Niet beschermd';

  @override
  String get statusExposed => 'Blootgesteld';

  @override
  String get statusConnectionFailed => 'Verbinding mislukt';

  @override
  String get statusSelectedNotConnected => 'Geselecteerd, niet verbonden';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Maak opnieuw verbinding met BelNet om $n domeinen te activeren.';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Basis ingebouwde lijst ($n domeinen) · volledige lijsten downloaden wanneer online · tikken om opnieuw te proberen · laatste update mislukt';
  }

  @override
  String get analyticsNoLogs => 'Nog geen logbestanden';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Apparaattaal ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacy en bescherming';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count geblokkeerd deze sessie';
  }

  @override
  String get settingsHops => 'Hops';

  @override
  String get settingsHopsLiveSeePaths => 'Live · bekijk je masternode-paden';

  @override
  String get settingsHopsLiveBuilding => 'Live · paden worden opgebouwd';

  @override
  String get settingsHopsDescription =>
      'Masternodes waar je verkeer doorheen gaat';

  @override
  String settingsShareMessage(String url) {
    return 'Hé, ik gebruik BelNet om vertrouwelijk te browsen. Probeer het zelf! Download het via $url';
  }

  @override
  String get languageUseDevice => 'Apparaattaal gebruiken';

  @override
  String get languageNoMatch => 'Geen overeenkomende taal';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Bekijk je masternode-paden';

  @override
  String get hopsPathsBeingBuilt => 'Paden worden opgebouwd';

  @override
  String get hopsNotConnectedTitle => 'Niet verbonden';

  @override
  String get hopsNotConnectedText =>
      'Maak verbinding om de masternodes te zien waar je verkeer doorheen gaat. De paden worden live uit BelNet gelezen tijdens het verbinden en zolang je verbonden bent.';

  @override
  String get hopsFindingMasternodes => 'Masternodes zoeken…';

  @override
  String get hopsReadingRoutes => 'Paden lezen…';

  @override
  String get hopsRoutesUnavailable => 'Paden niet beschikbaar';

  @override
  String get hopsNotReported =>
      'BelNet heeft zijn paden zojuist niet gemeld. Trek omlaag om het opnieuw te proberen.';

  @override
  String get hopsPathsAppear =>
      'Paden verschijnen hier zodra BelNet ze opbouwt.';

  @override
  String get hopsTrafficUsesActive => 'Verkeer gebruikt het actieve pad';

  @override
  String get hopsUpdatedJustNow => 'zojuist bijgewerkt';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds s geleden bijgewerkt';
  }

  @override
  String get hopsPullToRefresh => 'trek om te vernieuwen';

  @override
  String get hopsPathsBuilt => 'Paden opgebouwd';

  @override
  String get hopsReady => 'Gereed';

  @override
  String get hopsHopsEach => 'Hops per pad';

  @override
  String get hopsActive => 'Actief';

  @override
  String get hopsStandby => 'Stand-by';

  @override
  String get hopsBuilding => 'Opbouwen';

  @override
  String hopsPath(int index) {
    return 'Pad $index';
  }

  @override
  String get hopsYourDevice => 'Je apparaat';

  @override
  String get hopsTrafficEnters => 'Hier gaat het verkeer de tunnel in';

  @override
  String get hopsAddressNotReported => 'Adres niet gemeld';

  @override
  String hopsRelay(int number) {
    return 'Relay $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Uitgangsknooppunt · hier bereikt het verkeer het internet';

  @override
  String get hopsBelnetNetwork => 'BelNet-netwerk';

  @override
  String get hopsPathEndSubtitle =>
      'Einde pad · gebruikt om de uitgang en diensten te bereiken';

  @override
  String get adBlockerTurnOnToDownload =>
      'Zet de advertentieblokkering aan om de filterlijsten te downloaden.';

  @override
  String get adBlockerStatBlocked => 'Advertenties & trackers\ngeblokkeerd';

  @override
  String get adBlockerStatDomains => 'Domeinen in\nfilterlijsten';

  @override
  String get adBlockerStatDataSaved => 'Data bespaard\ndeze sessie';

  @override
  String get adBlockerFilterLists => 'Filterlijsten';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filterlijsten ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Controleren op updates';

  @override
  String get adBlockerListsInfo =>
      'Lijsten worden één keer gedownload en elke 24 uur automatisch bijgewerkt.';

  @override
  String get adBlockerBasicListFailed =>
      'Filterlijsten konden niet worden gedownload · basislijst in gebruik · tik op ⟳ om opnieuw te proberen';

  @override
  String get adBlockerBasicListWaiting =>
      'Basislijst in gebruik tot de filterlijsten zijn gedownload';

  @override
  String get adBlockerActiveProtecting => 'Actief · beschermt verbonden apps';

  @override
  String get adBlockerReconnectToApply =>
      'Verbind BelNet opnieuw om te activeren';

  @override
  String get adBlockerOnWhenConnected =>
      'Aan · beschermt apps wanneer BelNet verbonden is';

  @override
  String get adBlockerSourceDownloading => 'Downloaden…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Downloaden… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Wachten';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domeinen';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'bijgewerkt $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'laatste update mislukt';

  @override
  String get adBlockerSourceFailed =>
      'Download mislukt · wordt opnieuw geprobeerd';

  @override
  String get adBlockerSourceNotDownloaded => 'Nog niet gedownload';

  @override
  String get timeJustNow => 'zojuist';

  @override
  String timeMinutesAgo(int n) {
    return '$n min geleden';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n uur geleden';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n d geleden';
  }

  @override
  String get homeProtection => 'BESCHERMING';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Verbreek alsjeblieft de verbinding met BelNet om $feature aan of uit te zetten.';
  }

  @override
  String get commonRetry => 'Opnieuw proberen';

  @override
  String get exitNodeLoadFailed =>
      'De uitgangsknooppunten konden niet worden geladen';
}
