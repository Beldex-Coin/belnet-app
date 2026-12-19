// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get welcomeTagline => 'Decentraliseret VPN fra Beldex';

  @override
  String get welcomeDescription =>
      'Din trafik hopper gennem Beldex Masternodes, så ingen kan se, hvor du går hen';

  @override
  String get welcomeNext => 'Næste';

  @override
  String get homeConnect => 'Forbinde';

  @override
  String get homeAddExitNode => 'Tilføj exit-node';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Forbinder';

  @override
  String get homeConnected => 'Forbundet';

  @override
  String get homeDisconnected => 'Afbrudt';

  @override
  String get homeUpload => 'Upload';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeFetchingCountry => 'Henter land…';

  @override
  String get homeDisconnectingEllipsis => 'Afbryder forbindelse…';

  @override
  String get homeYourLocation => 'Din placering';

  @override
  String get homeLocation => 'Beliggenhed';

  @override
  String get homeVpnExitServer => 'VPN-afslutningsserver';

  @override
  String get homeConnectButton => 'FORBINDE';

  @override
  String get homeConnectingButton => 'FORBINDER';

  @override
  String get homeDisconnectButton => 'AFBRYD FORBINDELSEN';

  @override
  String get homeDisconnectingButton => 'AFBRYDER';

  @override
  String get homeSession => 'SESSION';

  @override
  String get homeDownloadLabel => 'DOWNLOAD';

  @override
  String get homeUploadLabel => 'UPLOAD';

  @override
  String get changeNodeTitle => 'Skift node';

  @override
  String get changeNodeBeldexNodes => 'Beldex-noder';

  @override
  String get changeNodeContributorNodes => 'Bidragydernoder';

  @override
  String get changeNodeSwitched => 'Udgangsnoden er blevet skiftet';

  @override
  String get changeNodeSwitchTitle => 'Skift node';

  @override
  String get changeNodeSwitchConfirm => 'Vil du skifte med den valgte node?';

  @override
  String get commonOk => 'Okay';

  @override
  String get commonCancel => 'Annuller';

  @override
  String get addExitNodeTitle => 'Tilføj exit-node';

  @override
  String get addExitNodeExitNode => 'Udgangsnode';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Udgangsnoden må ikke være tom';

  @override
  String get addExitNodeInvalid => 'Indtast venligst en gyldig Exit-node';

  @override
  String get addExitNodeInvalidDns => 'Indtast venligst en gyldig DNS-adresse';

  @override
  String get analyticsTitle => 'Analytik';

  @override
  String get analyticsIpAddress => 'IP-adresse';

  @override
  String get analyticsMyIp => 'Min IP-adresse';

  @override
  String get analyticsVpnIp => 'VPN IP-adresse';

  @override
  String get analyticsDownload => 'Download';

  @override
  String get analyticsUpload => 'Upload';

  @override
  String get analyticsMinuteAgo => 'For et minut siden';

  @override
  String get analyticsNow => 'Nu';

  @override
  String get analyticsLogs => 'Logfiler';

  @override
  String get analyticsClear => 'Ryd';

  @override
  String get analyticsCopy => 'Kopi';

  @override
  String get analyticsCopied => 'Kopieret';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get settingsGeneral => 'Generel';

  @override
  String get settingsDarkTheme => 'Mørkt tema';

  @override
  String get settingsSplitTunneling => 'Split-tunneling';

  @override
  String get settingsOn => 'Til';

  @override
  String get settingsOff => 'Fra';

  @override
  String get splitTunnelingSearchApps => 'Søg i apps';

  @override
  String get splitTunnelingShowSystemApps => 'Vis systemapps';

  @override
  String get splitTunnelingIncludedApps => 'Inkluderede apps';

  @override
  String get splitTunnelingNoApps => 'Ingen apps fundet med dette navn!';

  @override
  String get settingsAutoConnect => 'Automatisk forbindelse';

  @override
  String get settingsAdBlocker => 'Annonceblokering';

  @override
  String get adBlockerDescription =>
      'Bloker annoncer og kendte sporingsdomæner på tværs af apps, der er forbundet via BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Frakobl venligst BelNet for at slå annonceblokkeren til eller fra.';

  @override
  String get adBlockerChangeFailed =>
      'Indstillingen for annonceblokering kunne ikke ændres. Prøv igen.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Private DNS er aktiveret: Slå det fra i Android-indstillingerne, så annoncer kan blokeres';

  @override
  String get adBlockerDownloadingLists => 'Downloader filterlister…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Grundlæggende indbygget liste ($domains) · download af fulde lister, når du er online · tryk for at prøve igen';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktiv · $blocked blokeret · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Genopret forbindelse til BelNet for at aktivere · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Gælder når BelNet er tilsluttet · opdateret, mislykkedes';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Deaktiver Bloker malware for at aktivere Annonceblokering';

  @override
  String get adBlockerAdsTrackers => 'annoncer og trackere';

  @override
  String get settingsBlockMalware => 'Bloker malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Bloker ondsindede og voksne websteder for apps, der er forbundet via BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Frakobl venligst BelNet for at aktivere eller deaktivere blokering af malware.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Indstillingen Bloker malware kunne ikke ændres. Prøv igen.';

  @override
  String get blockMalwareSitesLabel => 'ondsindede og phishing-websteder';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Deaktiver annonceblokering for at aktivere blokering af malware';

  @override
  String get languageAppLanguage => 'App-sprog';

  @override
  String get languageChoose => 'Vælg sprog';

  @override
  String get languageSearchHint => 'Søgesprog';

  @override
  String get settingsInvitePeople => 'Inviter folk';

  @override
  String get settingsReportIssue => 'Rapportér et problem';

  @override
  String get settingsAboutApp => 'Om appen';

  @override
  String get settingsAbout => 'Om';

  @override
  String get aboutHeader => 'OM BELNET';

  @override
  String get aboutBody =>
      'Om BelNet\n\nBelNet er en decentraliseret VPN-tjeneste bygget oven på Beldex-netværket. BelNet dVPN bruger Beldex-masternoder til at route din forbindelse.\n\nEn unik onion-routingprotokol bruges til at kryptere og route dine data.\n\nHvad er exit-noder?\nExit-noder på Beldex-netværket hjælper dig med at surfe på internettet uden at afsløre din IP-adresse. De skjuler også din geografiske placering.\n\nBelNet har flere anvendelser, og de vigtigste blandt dem er:\n\nFjernelse af blokering af indhold: Visse websteder kan være blokeret i din region. BelNet kan bruges til at fjerne blokeringen af ​​disse websteder. For eksempel kan en streamingplatform være begrænset i din region. Med BelNet kan du fjerne blokeringen af ​​dette websted, betale for streamingtjenesten og nyde at se det indhold, du elsker!\n\nMaskering af din IP og placering: De websteder, du besøger, ser kun exit-nodens IP-adresse, mens din IP forbliver skjult. Den er også skjult for din internetudbyder (ISP), mobilnetoperatør og endda nysgerrige regulatorer. Din onlineaktivitet forbliver fuldstændig anonym!\n\nSikkerhed: Du er beskyttet mod hackere og ondsindede aktører, der forsøger at stjæle dine oplysninger. Da alle data om dig forbliver fortrolige, når du browser, er der meget få muligheder for, at ondsindede aktører kan stjæle dine personlige og fortrolige oplysninger.\n\nBeskytter din identitet: Maskering af din IP-adresse beskytter også din identitet online. Din browserhistorik, købshistorik og alle økonomiske oplysninger er kun tilgængelige for dig. Det betyder, at der ikke er flere cookies, trackere og relevante annoncer, der forfølger dig, uanset hvor du går hen.\n\nBlokerer BelNet annoncer?\nBelNet dVPN inkluderer en valgfri annonceblokerer. Når du aktiverer den, blokerer den annoncer, mens du browser med BelNet.\n\nBelNet skjuler også din IP-adresse, så din browserhistorik forbliver privat fra de websteder, du besøger, og fra tredjeparter. Hvis annonceblokereren er slået fra, kan du stadig se annoncer, men de vil ikke være baseret på din browserhistorik.\n\nHvor er de nuværende exit-noder placeret?\nDer er i øjeblikket tre aktive exit-noder, der vedligeholdes af Beldex-fonden. De er placeret i Holland (2) og Frankrig (1).\n\nKan man oprette en exit-node?\n\nJa, alle kan oprette en exit-node. Tjek BelNets hjemmeside for komplet dokumentation om, hvordan man opretter en exit-node.\n\nDu kan også finde opsætningsvejledningen under Beldex-dokumentation.\n\nBidragydere til exit-noder vil blive belønnet, og deres node vil blive tilføjet til BelNet-appen. For at tilføje din exit-node til BelNet-appen skal du kontakte outreach@beldex.io.\n\nHvad er MN-apps?\n\nMN-apps er decentraliserede applikationer, der hostes på BelNet.\n\nMN-apps er fortrolighedsfokuserede applikationer og indsamler eller afslører ikke personlige oplysninger om brugeren.\n\nDe kan kun tilgås ved at oprette forbindelse til BelNet.\n\nNedenfor er et eksempel på en MN-app, som du kan få adgang til ved at aktivere BelNet:\nhttp://explorer.bdx/\n\nHvad er BNS-navne?\nBNS står for Beldex Name Service. BNS-navne er menneskelæselige domænenavne på BelNet. BNS er en censurfri, decentraliseret og ustoppelig domænenavnstjeneste.\n\nDen har mange funktioner. For eksempel kan BNS-navne knyttes til MN Apps for at gøre dem letlæselige og synlige.\n\nBeldex-teamet undersøger muligheden for at knytte BNS-navne til BChat ID\'er og din wallet-adresse, så du kan sende og modtage beskeder samt BDX med dit BNS-navn.\n\nBNS-navne slutter med topdomænet .bdx\n\nEksempel: ditnavn.bdx\n\nKredit: BelNet bruger flere protokoller, der er designet af open source-projekterne Tor, I2P og Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Kunne ikke downloade netværksbootstrap - tjek din forbindelse';

  @override
  String get toastConnectFailed =>
      'Kunne ikke oprette Belnet-forbindelse. Prøv igen.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Udgangsnoden er ugyldig eller ikke tilgængelig. Skifter til standardudgangsnoden';

  @override
  String get toastSwitchingDefault => 'Skifter til standardudgangsnode';

  @override
  String get toastExitUnreachableReconnecting =>
      'Udgangsnoden kan ikke nås, genopretter forbindelse...';

  @override
  String get toastUnprecedentedTraffic =>
      'Hidtil uset trafik med Exit-noden. Skift venligst exit-noden og prøv igen.';

  @override
  String get toastExitSwitchUnverified =>
      'Kunne ikke bekræfte exit node-skiftet';

  @override
  String get toastNoInternet =>
      'Ingen internet. Sørg for at Wi-Fi/mobildata er slået til.';

  @override
  String get toastDisconnectToSelect =>
      'Afbryd venligst den nuværende node for at vælge den nye node';

  @override
  String get toastNodeAlreadySelected =>
      'Denne node er allerede valgt. Vælg venligst en anden fra listen.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Afbryd venligst forbindelsen til den nuværende node for at ændre indstillingerne for split tunneling.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS er indstillet til en udbyder: Slå det fra i Android-indstillingerne for at annonceblokering fungerer.';

  @override
  String get toastAdBlockerReconnect =>
      'Annonceblokering er aktiveret. Opret forbindelse til BelNet igen for at begynde at blokere annoncer.';

  @override
  String get toastCheckingLists => 'Tjekker filterlister for opdateringer…';

  @override
  String get toastLogsCleared => 'Logfiler ryddet!';

  @override
  String get toastCopied => 'Kopieret til udklipsholder!';

  @override
  String get toastInvalidExitNode => 'Indtast venligst en gyldig exit-node';

  @override
  String get errorNoInternetTitle => 'Ingen internetforbindelse';

  @override
  String get errorNoInternetMessage =>
      'Du har ikke forbindelse til internettet. Sørg for, at Wi-Fi/mobildata er slået til.';

  @override
  String get errorBootstrapDownload =>
      'Netværksbootstrap kunne ikke downloades';

  @override
  String get errorExitTunnelNotReady => 'Udgangstunnelen blev ikke klar';

  @override
  String get errorServiceNotStarted => 'BelNet-tjenesten kunne ikke startes';

  @override
  String get errorCouldNotConnect => 'Kunne ikke oprette forbindelse';

  @override
  String mapIpVisible(String ip) {
    return 'Din IP-adresse $ip er synlig';
  }

  @override
  String get mapIpAddressVisible => 'Din IP-adresse er synlig';

  @override
  String get mapLocationUnavailable => 'Placering utilgængelig';

  @override
  String get mapUnavailable => 'Kort ikke tilgængeligt';

  @override
  String get statusFailed => 'Mislykkedes';

  @override
  String get statusNotProtected => 'Ikke beskyttet';

  @override
  String get statusExposed => 'Udsat';

  @override
  String get statusConnectionFailed => 'Forbindelsen mislykkedes';

  @override
  String get statusSelectedNotConnected => 'Valgt, ikke forbundet';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Genopret forbindelse til BelNet for at aktivere $n domæner';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Grundlæggende indbygget liste ($n domæner) · fulde lister downloades når online · tryk for at prøve igen · sidste opdatering mislykkedes';
  }

  @override
  String get analyticsNoLogs => 'Ingen logfiler endnu';

  @override
  String get settingsLanguage => 'Sprog';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Enhedens sprog ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privatliv og beskyttelse';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count blokeret i denne session';
  }

  @override
  String get settingsHops => 'Hop';

  @override
  String get settingsHopsLiveSeePaths => 'Live · se dine masternode-ruter';

  @override
  String get settingsHopsLiveBuilding => 'Live · ruter oprettes';

  @override
  String get settingsHopsDescription =>
      'Masternodes, din trafik sendes igennem';

  @override
  String settingsShareMessage(String url) {
    return 'Hej, jeg bruger BelNet til at browse fortroligt. Prøv det selv! Download det på $url';
  }

  @override
  String get languageUseDevice => 'Brug enhedens sprog';

  @override
  String get languageNoMatch => 'Intet matchende sprog';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Se dine masternode-ruter';

  @override
  String get hopsPathsBeingBuilt => 'Ruter oprettes';

  @override
  String get hopsNotConnectedTitle => 'Ikke forbundet';

  @override
  String get hopsNotConnectedText =>
      'Opret forbindelse for at se de masternodes, din trafik sendes igennem. Ruterne læses live fra BelNet, mens der oprettes forbindelse, og mens der er forbindelse.';

  @override
  String get hopsFindingMasternodes => 'Finder masternodes…';

  @override
  String get hopsReadingRoutes => 'Læser ruter…';

  @override
  String get hopsRoutesUnavailable => 'Ruter ikke tilgængelige';

  @override
  String get hopsNotReported =>
      'BelNet rapporterede ikke sine ruter lige nu. Træk ned for at prøve igen.';

  @override
  String get hopsPathsAppear =>
      'Ruterne vises her, efterhånden som BelNet opretter dem.';

  @override
  String get hopsTrafficUsesActive => 'Trafikken bruger den aktive rute';

  @override
  String get hopsUpdatedJustNow => 'opdateret lige nu';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'opdateret for $seconds s siden';
  }

  @override
  String get hopsPullToRefresh => 'træk for at opdatere';

  @override
  String get hopsPathsBuilt => 'Ruter oprettet';

  @override
  String get hopsReady => 'Klar';

  @override
  String get hopsHopsEach => 'Hop pr. rute';

  @override
  String get hopsActive => 'Aktiv';

  @override
  String get hopsStandby => 'Standby';

  @override
  String get hopsBuilding => 'Oprettes';

  @override
  String hopsPath(int index) {
    return 'Rute $index';
  }

  @override
  String get hopsYourDevice => 'Din enhed';

  @override
  String get hopsTrafficEnters => 'Her går trafikken ind i tunnelen';

  @override
  String get hopsAddressNotReported => 'Adresse ikke rapporteret';

  @override
  String hopsRelay(int number) {
    return 'Relæ $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Udgangsnode · her når trafikken internettet';

  @override
  String get hopsBelnetNetwork => 'BelNet-netværk';

  @override
  String get hopsPathEndSubtitle =>
      'Rutens ende · bruges til at nå udgangen og tjenester';

  @override
  String get adBlockerTurnOnToDownload =>
      'Slå annonceblokering til for at downloade dens filterlister.';

  @override
  String get adBlockerStatBlocked => 'Annoncer og trackere\nblokeret';

  @override
  String get adBlockerStatDomains => 'Domæner i\nfilterlister';

  @override
  String get adBlockerStatDataSaved => 'Data sparet\ni denne session';

  @override
  String get adBlockerFilterLists => 'Filterlister';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filterlister ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Søg efter opdateringer';

  @override
  String get adBlockerListsInfo =>
      'Listerne downloades én gang og opdateres automatisk hver 24. time.';

  @override
  String get adBlockerBasicListFailed =>
      'Kunne ikke downloade filterlister · bruger en grundliste · tryk på ⟳ for at prøve igen';

  @override
  String get adBlockerBasicListWaiting =>
      'Bruger en grundliste, indtil filterlisterne er downloadet';

  @override
  String get adBlockerActiveProtecting => 'Aktiv · beskytter forbundne apps';

  @override
  String get adBlockerReconnectToApply =>
      'Genopret forbindelse til BelNet for at aktivere';

  @override
  String get adBlockerOnWhenConnected =>
      'Til · beskytter apps, når BelNet er forbundet';

  @override
  String get adBlockerSourceDownloading => 'Downloader…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Downloader… $percent %';
  }

  @override
  String get adBlockerSourceWaiting => 'Venter';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domæner';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'opdateret $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'seneste opdatering mislykkedes';

  @override
  String get adBlockerSourceFailed => 'Download mislykkedes · prøver igen';

  @override
  String get adBlockerSourceNotDownloaded => 'Ikke downloadet endnu';

  @override
  String get timeJustNow => 'lige nu';

  @override
  String timeMinutesAgo(int n) {
    return 'for $n min. siden';
  }

  @override
  String timeHoursAgo(int n) {
    return 'for $n t. siden';
  }

  @override
  String timeDaysAgo(int n) {
    return 'for $n d. siden';
  }

  @override
  String get homeProtection => 'BESKYTTELSE';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Afbryd venligst BelNet for at slå $feature til eller fra.';
  }

  @override
  String get commonRetry => 'Prøv igen';

  @override
  String get exitNodeLoadFailed => 'Kunne ikke indlæse udgangsnoderne';
}
