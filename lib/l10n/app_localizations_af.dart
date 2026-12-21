// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get welcomeTagline => 'Gedesentraliseerde VPN deur Beldex';

  @override
  String get welcomeDescription =>
      'Jou verkeer spring deur Beldex Masternodes, sodat niemand kan sien waarheen jy gaan nie.';

  @override
  String get welcomeNext => 'Volgende';

  @override
  String get homeConnect => 'Verbind';

  @override
  String get homeAddExitNode => 'Voeg uitgangsknooppunt by';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Verbind';

  @override
  String get homeConnected => 'Verbonde';

  @override
  String get homeDisconnected => 'Ontkoppel';

  @override
  String get homeUpload => 'Oplaai';

  @override
  String get homeDownload => 'Laai af';

  @override
  String get homeFetchingCountry => 'Land gaan haal…';

  @override
  String get homeDisconnectingEllipsis => 'Ontkoppel tans…';

  @override
  String get homeYourLocation => 'Jou ligging';

  @override
  String get homeLocation => 'Ligging';

  @override
  String get homeVpnExitServer => 'VPN-uitgangsbediener';

  @override
  String get homeConnectButton => 'VERBIND';

  @override
  String get homeConnectingButton => 'VERBINDING';

  @override
  String get homeDisconnectButton => 'ONTKOPPEL';

  @override
  String get homeDisconnectingButton => 'ONTKOPPELING';

  @override
  String get homeSession => 'SESSIE';

  @override
  String get homeDownloadLabel => 'LAAI AF';

  @override
  String get homeUploadLabel => 'LAAI OP';

  @override
  String get changeNodeTitle => 'Verandering van knooppunt';

  @override
  String get changeNodeBeldexNodes => 'Beldex-knooppunte';

  @override
  String get changeNodeContributorNodes => 'Bydraerknooppunte';

  @override
  String get changeNodeSwitched => 'Uitgangsknoop suksesvol oorgeskakel';

  @override
  String get changeNodeSwitchTitle => 'Skakelknooppunt';

  @override
  String get changeNodeSwitchConfirm =>
      'Wil jy met die gekose nodus oorskakel?';

  @override
  String get commonOk => 'Reg';

  @override
  String get commonCancel => 'Kanselleer';

  @override
  String get addExitNodeTitle => 'Voeg uitgangsknooppunt by';

  @override
  String get addExitNodeExitNode => 'Uitgangsknoop';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Uitgangsknooppunt moet nie leeg wees nie';

  @override
  String get addExitNodeInvalid =>
      'Voer asseblief \'n geldige Uitgangsknoop in';

  @override
  String get addExitNodeInvalidDns => 'Voer asseblief \'n geldige DNS in';

  @override
  String get analyticsTitle => 'Ontledings';

  @override
  String get analyticsIpAddress => 'IP-adres';

  @override
  String get analyticsMyIp => 'My IP-adres';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'Laai af';

  @override
  String get analyticsUpload => 'Oplaai';

  @override
  String get analyticsMinuteAgo => '\'n Minuut gelede';

  @override
  String get analyticsNow => 'Nou';

  @override
  String get analyticsLogs => 'Logboeke';

  @override
  String get analyticsClear => 'Vee uit';

  @override
  String get analyticsCopy => 'Kopieer';

  @override
  String get analyticsCopied => 'Gekopieer';

  @override
  String get settingsTitle => 'Instellings';

  @override
  String get settingsGeneral => 'Algemeen';

  @override
  String get settingsDarkTheme => 'Donker Tema';

  @override
  String get settingsSplitTunneling => 'Gesplete Tonnelering';

  @override
  String get settingsOn => 'Aan';

  @override
  String get settingsOff => 'Af';

  @override
  String get splitTunnelingSearchApps => 'Soek programme';

  @override
  String get splitTunnelingShowSystemApps => 'Wys stelselprogramme';

  @override
  String get splitTunnelingIncludedApps => 'Ingesluite programme';

  @override
  String get splitTunnelingNoApps =>
      'Geen programme gevind met hierdie naam nie!';

  @override
  String get settingsAutoConnect => 'Outomatiese verbinding';

  @override
  String get settingsAdBlocker => 'Advertensieblokkering';

  @override
  String get adBlockerDescription =>
      'Blokkeer advertensies en bekende dopdomeine oor programme wat deur BelNet gekoppel is.';

  @override
  String get adBlockerDisconnectFirst =>
      'Ontkoppel asseblief BelNet om die Advertensieblokkering aan of af te skakel.';

  @override
  String get adBlockerChangeFailed =>
      'Kon nie die advertensieblokkeringinstelling verander nie. Probeer asseblief weer.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Private DNS is aan: skakel dit af in Android-instellings sodat advertensies geblokkeer kan word';

  @override
  String get adBlockerDownloadingLists => 'Laai tans filterlyste af…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Basiese ingeboude lys ($domains) · volledige lyste laai af wanneer aanlyn · tik om weer te probeer';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktief · $blocked geblokkeer · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Koppel weer aan BelNet om te aktiveer · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Geld wanneer BelNet gekoppel is · opgedateer, misluk';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Deaktiveer Blokkeer wanware om Advertensieblokkering te aktiveer';

  @override
  String get adBlockerAdsTrackers => 'advertensies en spoorsnyers';

  @override
  String get settingsBlockMalware => 'Blokkeer wanware';

  @override
  String get settingsBlockMalwareDescription =>
      'Blokkeer kwaadwillige en volwasse webwerwe vir programme wat deur BelNet gekoppel is.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Ontkoppel asseblief BelNet om die Blokkeer van wanware aan of af te skakel.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Kon nie die instelling vir die blokkering van wanware verander nie. Probeer asseblief weer.';

  @override
  String get blockMalwareSitesLabel => 'kwaadwillige en phishing-webwerwe';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Deaktiveer Advertensieblokkering om wanware te blokkeer';

  @override
  String get languageAppLanguage => 'Programtaal';

  @override
  String get languageChoose => 'Kies taal';

  @override
  String get languageSearchHint => 'Soektaal';

  @override
  String get settingsInvitePeople => 'Nooi mense uit';

  @override
  String get settingsReportIssue => 'Rapporteer \'n Probleem';

  @override
  String get settingsAboutApp => 'Oor die toepassing';

  @override
  String get settingsAbout => 'Oor';

  @override
  String get aboutHeader => 'OOR BELNET';

  @override
  String get aboutBody =>
      'Oor BelNet\n\nBelNet is \'n gedesentraliseerde VPN-diens wat bo-op die Beldex-netwerk gebou is. Die BelNet dVPN gebruik Beldex-meesternodes om jou verbinding te roeteer.\n\n\'n Unieke ui-roeteringsprotokol word gebruik om jou data te enkripteer en te roeteer.\n\nWat is uitgangsnodes?\nUitgangsnodes op die Beldex-netwerk help jou om op die internet te blaai sonder om jou IP-adres bloot te stel. Hulle versteek ook jou geografiese ligging.\n\nBelNet het verskeie gebruike en die belangrikste daarvan is:\n\nDeblokkering van inhoud: Sekere webwerwe kan in jou streek geblokkeer word. BelNet kan gebruik word om hierdie webwerwe te deblokkeer. Byvoorbeeld, \'n stroomplatform kan in jou streek beperk word. Met BelNet kan jy hierdie webwerf deblokkeer, vir die stroomdiens betaal en die inhoud waarvan jy hou, geniet!\n\nMaskeer jou IP en ligging: Die webwerwe wat jy besoek, sien slegs die uitgangsnode se IP-adres terwyl jou IP versteek bly. Dit word ook versteek vir jou internetdiensverskaffer (ISP), mobiele netwerkoperateur en selfs nuuskierige reguleerders. Jou aanlynaktiwiteit bly werklik anoniem!\n\nSekuriteit: Jy word beskerm teen hackers en kwaadwillige akteurs wat probeer om jou inligting te steel. Aangesien alle data oor jou vertroulik bly wanneer jy blaai, is daar baie min geleentheid vir slegte akteurs om jou persoonlike en vertroulike inligting te steel.\n\nBeskerm jou identiteit: Die maskering van jou IP-adres beskerm ook jou identiteit aanlyn. Jou blaaigeskiedenis, aankoopgeskiedenis en enige finansiële inligting is slegs vir jou beskikbaar. Dit beteken geen koekies, spoorsnyers en relevante advertensies meer wat jou agtervolg, ongeag waar jy gaan nie.\n\nBlokkeer BelNet advertensies?\nBelNet dVPN sluit \'n opsionele advertensieblokkering in. Wanneer jy dit aanskakel, blokkeer dit advertensies terwyl jy deur BelNet blaai.\n\nBelNet verberg ook jou IP-adres, sodat jou blaaigeskiedenis privaat bly van die webwerwe wat jy besoek en van derde partye. As die advertensieblokkering af is, kan jy steeds advertensies sien, maar hulle sal nie op jou blaaigeskiedenis gebaseer wees nie.\n\nWaar is die huidige uitgangsknope geleë?\nDaar is tans drie aktiewe uitgangsknope wat deur die Beldex-stigting onderhou word. Hulle is geleë in Nederland (2) en Frankryk (1).\n\nKan jy \'n uitgangsknooppunt opstel?\nJa, enigiemand kan \'n uitgangsknooppunt opstel. Gaan na die BelNet-webwerf vir volledige dokumentasie oor hoe om \'n uitgangsknooppunt op te stel.\n\nJy kan ook die opstellingsgids onder Beldex-dokumente vind.\n\nUitgangsknooppuntbydraers sal beloon word en hul nodus sal by die BelNet-app gevoeg word. Om jou uitgangsknooppunt by die BelNet-app te voeg, kontak outreach@beldex.io.\n\nWat is MN-programme?\nMN-programme is gedesentraliseerde toepassings wat op BelNet aangebied word.\n\nMN-programme is vertroulikheidsgerigte toepassings en versamel of openbaar geen persoonlike inligting oor die gebruiker nie.\n\nHulle kan slegs verkry word deur aan BelNet te koppel.\n\nHieronder is \'n voorbeeld MN-program waartoe jy toegang kan kry deur BelNet te aktiveer:\nhttp://explorer.bdx/\n\nWat is BNS-name?\nBNS staan ​​vir Beldex Naamdiens. BNS-name is menslik leesbare domeinname op BelNet. BNS is \'n sensuurvrye, gedesentraliseerde, onstuitbare domeinnaamdiens.\n\nDit het baie nutsdienste. Byvoorbeeld, BNS-name kan aan MN Apps gekoppel word om hulle maklik leesbaar en ontdekbaar te maak.\n\nDie Beldex-span ondersoek die moontlikheid om BNS-name aan BChat ID\'s en jou beursie-adres te koppel sodat jy boodskappe sowel as BDX met jou BNS-naam kan stuur en ontvang.\n\nBNS-name eindig met die topvlakdomein .bdx\n\nVoorbeeld: jounaam.bdx\n\nKrediete: BelNet gebruik verskeie protokolle wat ontwerp is deur die oopbronprojekte Tor, I2P en Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Kon nie netwerk-opstartstrap aflaai nie - kontroleer jou verbinding';

  @override
  String get toastConnectFailed =>
      'Kon nie Belnet-verbinding tot stand bring nie. Probeer asseblief weer.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Uitgangsknooppunt is ongeldig of onbereikbaar. Skakel oor na standaarduitgangsknooppunt';

  @override
  String get toastSwitchingDefault =>
      'Skakel oor na die standaard Uitgangsknooppunt';

  @override
  String get toastExitUnreachableReconnecting =>
      'Uitgangsknoop onbereikbaar, verbind weer...';

  @override
  String get toastUnprecedentedTraffic =>
      'Ongekende verkeer met die uitgangsknoop. Verander asseblief die uitgangsknoop en probeer weer.';

  @override
  String get toastExitSwitchUnverified =>
      'Kon nie die skakelaar vir die uitgangsknooppunt verifieer nie';

  @override
  String get toastNoInternet =>
      'Geen internet nie. Maak seker WiFi/Mobiele data is aan.';

  @override
  String get toastDisconnectToSelect =>
      'Ontkoppel asseblief die huidige node om die nuwe node te kies';

  @override
  String get toastNodeAlreadySelected =>
      'Hierdie nodus is reeds gekies. Kies asseblief \'n ander een uit die lys.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Ontkoppel asseblief die huidige node om gesplete tonnelinstellings te wysig.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS is op \'n verskaffer ingestel: skakel dit af in Android-instellings vir advertensieblokkering om te werk.';

  @override
  String get toastAdBlockerReconnect =>
      'Advertensieblokkering is aan. Koppel weer aan BelNet om advertensies te begin blokkeer.';

  @override
  String get toastCheckingLists => 'Kontroleer filterlyste vir opdaterings…';

  @override
  String get toastLogsCleared => 'Logboeke is skoongemaak!';

  @override
  String get toastCopied => 'Na knipbord gekopieer!';

  @override
  String get toastInvalidExitNode =>
      'Voer asseblief \'n geldige Uitgangsknooppunt in';

  @override
  String get errorNoInternetTitle => 'Geen internetverbinding nie';

  @override
  String get errorNoInternetMessage =>
      'Jy is nie aan die internet gekoppel nie. Maak seker dat WiFi/Mobiele data aangeskakel is.';

  @override
  String get errorBootstrapDownload =>
      'Netwerk-opstartprogram kon nie afgelaai word nie';

  @override
  String get errorExitTunnelNotReady =>
      'Uitgangstunnel het nie gereed geword nie';

  @override
  String get errorServiceNotStarted => 'BelNet-diens kon nie begin word nie';

  @override
  String get errorCouldNotConnect => 'Kon nie koppel nie';

  @override
  String mapIpVisible(String ip) {
    return 'Jou IP $ip is sigbaar';
  }

  @override
  String get mapIpAddressVisible => 'Jou IP-adres is sigbaar';

  @override
  String get mapLocationUnavailable => 'Ligging onbeskikbaar';

  @override
  String get mapUnavailable => 'Kaart nie beskikbaar nie';

  @override
  String get statusFailed => 'Misluk';

  @override
  String get statusNotProtected => 'Nie beskerm nie';

  @override
  String get statusExposed => 'Blootgestel';

  @override
  String get statusConnectionFailed => 'Verbinding het misluk';

  @override
  String get statusSelectedNotConnected => 'Gekies, nie gekoppel nie';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Koppel BelNet weer om $n domeine te aktiveer';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Basiese ingeboude lys ($n domeine) · volledige lyste laai af wanneer aanlyn · tik om weer te probeer · laaste opdatering het misluk';
  }

  @override
  String get analyticsNoLogs => 'Geen logboeke nog nie';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Toesteltaal ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privaatheid en beskerming';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count geblokkeer hierdie sessie';
  }

  @override
  String get settingsHops => 'Hops';

  @override
  String get settingsHopsLiveSeePaths =>
      'Regstreeks · sien jou masternode-paaie';

  @override
  String get settingsHopsLiveBuilding => 'Regstreeks · paaie word gebou';

  @override
  String get settingsHopsDescription => 'Masternodes waardeur jou verkeer gaan';

  @override
  String settingsShareMessage(String url) {
    return 'Haai, ek gebruik BelNet om vertroulik te blaai. Probeer dit self! Laai dit af by $url';
  }

  @override
  String get languageUseDevice => 'Gebruik toesteltaal';

  @override
  String get languageNoMatch => 'Geen ooreenstemmende taal nie';

  @override
  String get hopsLiveBadge => 'REGSTREEKS';

  @override
  String get hopsLive => 'Regstreeks';

  @override
  String get hopsSeePaths => 'Sien jou masternode-paaie';

  @override
  String get hopsPathsBeingBuilt => 'Paaie word gebou';

  @override
  String get hopsNotConnectedTitle => 'Nie gekoppel nie';

  @override
  String get hopsNotConnectedText =>
      'Koppel om die masternodes te sien waardeur jou verkeer gaan. Paaie word regstreeks uit BelNet gelees terwyl jy koppel en gekoppel is.';

  @override
  String get hopsFindingMasternodes => 'Soek masternodes…';

  @override
  String get hopsReadingRoutes => 'Lees paaie…';

  @override
  String get hopsRoutesUnavailable => 'Paaie nie beskikbaar nie';

  @override
  String get hopsNotReported =>
      'BelNet het nie nou sy paaie gerapporteer nie. Trek af om weer te probeer.';

  @override
  String get hopsPathsAppear => 'Paaie verskyn hier soos BelNet hulle bou.';

  @override
  String get hopsTrafficUsesActive => 'Verkeer gebruik die aktiewe pad';

  @override
  String get hopsUpdatedJustNow => 'pas opgedateer';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds s gelede opgedateer';
  }

  @override
  String get hopsPullToRefresh => 'trek om te verfris';

  @override
  String get hopsPathsBuilt => 'Paaie gebou';

  @override
  String get hopsReady => 'Gereed';

  @override
  String get hopsHopsEach => 'Hops per pad';

  @override
  String get hopsActive => 'Aktief';

  @override
  String get hopsStandby => 'Bystand';

  @override
  String get hopsBuilding => 'Word gebou';

  @override
  String hopsPath(int index) {
    return 'Pad $index';
  }

  @override
  String get hopsYourDevice => 'Jou toestel';

  @override
  String get hopsTrafficEnters => 'Verkeer gaan hier die tonnel in';

  @override
  String get hopsAddressNotReported => 'Adres nie gerapporteer nie';

  @override
  String hopsRelay(int number) {
    return 'Aflos $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Uitgangsknoop · verkeer bereik hier die internet';

  @override
  String get hopsBelnetNetwork => 'BelNet-netwerk';

  @override
  String get hopsPathEndSubtitle =>
      'Einde van pad · word gebruik om die uitgang en dienste te bereik';

  @override
  String get adBlockerTurnOnToDownload =>
      'Skakel die Advertensieblokkering aan om sy filterlyste af te laai.';

  @override
  String get adBlockerStatBlocked => 'Advertensies en spoorsnyers\ngeblokkeer';

  @override
  String get adBlockerStatDomains => 'Domeine in\nfilterlyste';

  @override
  String get adBlockerStatDataSaved => 'Data bespaar\nhierdie sessie';

  @override
  String get adBlockerFilterLists => 'Filterlyste';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filterlyste ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Kyk vir opdaterings';

  @override
  String get adBlockerListsInfo =>
      'Lyste word een keer afgelaai en elke 24 uur outomaties opgedateer.';

  @override
  String get adBlockerBasicListFailed =>
      'Kon nie filterlyste aflaai nie · gebruik \'n basiese lys · tik ⟳ om weer te probeer';

  @override
  String get adBlockerBasicListWaiting =>
      'Gebruik \'n basiese lys totdat die filterlyste afgelaai is';

  @override
  String get adBlockerActiveProtecting =>
      'Aktief · beskerm gekoppelde programme';

  @override
  String get adBlockerReconnectToApply =>
      'Koppel weer aan BelNet om te aktiveer';

  @override
  String get adBlockerOnWhenConnected =>
      'Aan · beskerm programme wanneer BelNet gekoppel is';

  @override
  String get adBlockerSourceDownloading => 'Laai tans af…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Laai tans af… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Wag';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domeine';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'opgedateer $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'laaste opdatering het misluk';

  @override
  String get adBlockerSourceFailed => 'Aflaai het misluk · sal weer probeer';

  @override
  String get adBlockerSourceNotDownloaded => 'Nog nie afgelaai nie';

  @override
  String get timeJustNow => 'so pas';

  @override
  String timeMinutesAgo(int n) {
    return '$n min gelede';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n uur gelede';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n d gelede';
  }

  @override
  String get homeProtection => 'BESKERMING';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Ontkoppel asseblief BelNet om $feature aan of af te skakel.';
  }

  @override
  String get commonRetry => 'Probeer weer';

  @override
  String get exitNodeLoadFailed => 'Kon nie die uitgangsknope laai nie';
}
