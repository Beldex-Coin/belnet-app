// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get welcomeTagline => 'Desentralisadong VPN ng Beldex';

  @override
  String get welcomeDescription =>
      'Ang iyong trapiko ay tumatalon sa mga Beldex Masternode, kaya walang makakakita kung saan ka pupunta';

  @override
  String get welcomeNext => 'Susunod';

  @override
  String get homeConnect => 'Kumonekta';

  @override
  String get homeAddExitNode => 'Magdagdag ng node ng paglabas';

  @override
  String get homeStatus => 'Katayuan';

  @override
  String get homeConnecting => 'Kumokonekta';

  @override
  String get homeConnected => 'Nakakonekta';

  @override
  String get homeDisconnected => 'Naputol ang koneksyon';

  @override
  String get homeUpload => 'Mag-upload';

  @override
  String get homeDownload => 'I-download';

  @override
  String get homeFetchingCountry => 'Kinukuha ang bansa…';

  @override
  String get homeDisconnectingEllipsis => 'Nagdidiskonekta…';

  @override
  String get homeYourLocation => 'Ang iyong lokasyon';

  @override
  String get homeLocation => 'Lokasyon';

  @override
  String get homeVpnExitServer => 'Server ng paglabas ng VPN';

  @override
  String get homeConnectButton => 'KUMONEKTA';

  @override
  String get homeConnectingButton => 'KUMOKONEKTA';

  @override
  String get homeDisconnectButton => 'IDISKONEKTA';

  @override
  String get homeDisconnectingButton => 'DINIDISKONEKTA';

  @override
  String get homeSession => 'SESYON';

  @override
  String get homeDownloadLabel => 'I-DOWNLOAD';

  @override
  String get homeUploadLabel => 'MAG-UPLOAD';

  @override
  String get changeNodeTitle => 'Baguhin ang Node';

  @override
  String get changeNodeBeldexNodes => 'Mga Node ng Beldex';

  @override
  String get changeNodeContributorNodes => 'Mga Node ng Kontribyutor';

  @override
  String get changeNodeSwitched =>
      'Matagumpay na nailipat ang node ng paglabas';

  @override
  String get changeNodeSwitchTitle => 'Lumipat na Node';

  @override
  String get changeNodeSwitchConfirm =>
      'Gusto mo bang lumipat gamit ang napiling node?';

  @override
  String get commonOk => 'Sige';

  @override
  String get commonCancel => 'Kanselahin';

  @override
  String get addExitNodeTitle => 'Magdagdag ng node ng paglabas';

  @override
  String get addExitNodeExitNode => 'Lumabas na node';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Hindi dapat walang laman ang exit node';

  @override
  String get addExitNodeInvalid => 'Mangyaring maglagay ng wastong Exit node';

  @override
  String get addExitNodeInvalidDns => 'Mangyaring maglagay ng wastong DNS';

  @override
  String get analyticsTitle => 'Analitika';

  @override
  String get analyticsIpAddress => 'IP Address';

  @override
  String get analyticsMyIp => 'Ang aking IP';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'I-download';

  @override
  String get analyticsUpload => 'Mag-upload';

  @override
  String get analyticsMinuteAgo => 'Isang minuto ang nakalipas';

  @override
  String get analyticsNow => 'Ngayon';

  @override
  String get analyticsLogs => 'Mga log';

  @override
  String get analyticsClear => 'I-clear';

  @override
  String get analyticsCopy => 'Kopyahin';

  @override
  String get analyticsCopied => 'Kinopya';

  @override
  String get settingsTitle => 'Mga Setting';

  @override
  String get settingsGeneral => 'Heneral';

  @override
  String get settingsDarkTheme => 'Madilim na Tema';

  @override
  String get settingsSplitTunneling => 'Hatiin ang Tunneling';

  @override
  String get settingsOn => 'Naka-on';

  @override
  String get settingsOff => 'Naka-off';

  @override
  String get splitTunnelingSearchApps => 'Mga app sa paghahanap';

  @override
  String get splitTunnelingShowSystemApps => 'Ipakita ang Mga App ng System';

  @override
  String get splitTunnelingIncludedApps => 'Mga Kasamang App';

  @override
  String get splitTunnelingNoApps => 'Walang nakitang App sa pangalang ito!';

  @override
  String get settingsAutoConnect => 'Awtomatikong kumonekta';

  @override
  String get settingsAdBlocker => 'Pangharang ng Ad';

  @override
  String get adBlockerDescription =>
      'I-block ang mga advertisement at kilalang tracking domain sa mga app na konektado sa pamamagitan ng BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Pakidiskonekta ang BelNet para i-on o i-off ang Ad Blocker.';

  @override
  String get adBlockerChangeFailed =>
      'Hindi mabago ang setting ng Ad Blocker. Pakisubukang muli.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Naka-on ang Android Private DNS: i-off ito sa mga setting ng Android para ma-block ang mga ad';

  @override
  String get adBlockerDownloadingLists =>
      'Dina-download ang mga listahan ng filter…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Pangunahing built-in na listahan ($domains) · mga kumpletong listahan na nada-download kapag online · i-tap para subukan muli';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktibo · $blocked na-block · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Ikonekta muli ang BelNet para ma-activate ang · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Nalalapat kapag nakakonekta ang BelNet · na-update, nabigo';

  @override
  String get adBlockerDisableMalwareFirst =>
      'I-disable ang Block malware para paganahin ang Ad Blocker';

  @override
  String get adBlockerAdsTrackers => 'mga ad at tracker';

  @override
  String get settingsBlockMalware => 'I-block ang malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Harangan ang mga malisyosong at pang-adultong website para sa mga app na konektado sa pamamagitan ng BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Pakidiskonekta ang BelNet para i-on o i-off ang Block malware.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Hindi mabago ang setting na I-block ang malware. Pakisubukang muli.';

  @override
  String get blockMalwareSitesLabel => 'mga malisyosong at phishing na site';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'I-disable ang Ad Blocker para paganahin ang Block malware';

  @override
  String get languageAppLanguage => 'Wika ng app';

  @override
  String get languageChoose => 'Pumili ng wika';

  @override
  String get languageSearchHint => 'Wika ng paghahanap';

  @override
  String get settingsInvitePeople => 'Mag-imbita ng mga tao';

  @override
  String get settingsReportIssue => 'Mag-ulat ng Isyu';

  @override
  String get settingsAboutApp => 'Tungkol sa App';

  @override
  String get settingsAbout => 'Tungkol sa';

  @override
  String get aboutHeader => 'TUNGKOL SA BELNET';

  @override
  String get aboutBody =>
      'Tungkol sa BelNet\n\nAng BelNet ay isang desentralisadong serbisyo ng VPN na binuo sa ibabaw ng Beldex Network. Ginagamit ng BelNet dVPN ang mga Beldex masternode upang iruta ang iyong koneksyon.\n\nIsang natatanging onion routing protocol ang ginagamit upang i-encrypt at iruta ang iyong data.\n\nAno ang mga exit node?\n\nAng mga exit node sa Beldex network ay tumutulong sa iyong mag-browse sa internet nang hindi inilalantad ang iyong IP address. Itinatago rin nila ang iyong lokasyong heograpikal.\n\nAng BelNet ay may ilang gamit at pangunahin sa mga ito ay,\n\nPag-unblock ng nilalaman: Maaaring naharang ang ilang website sa iyong rehiyon. Maaaring gamitin ang BelNet upang i-unblock ang mga website na ito. Halimbawa, maaaring pinaghihigpitan ang isang streaming platform sa iyong rehiyon. Gamit ang BelNet, maaari mong i-unblock ang website na ito, magbayad para sa streaming service at masiyahan sa panonood ng nilalamang gusto mo!\n\nPagtatakip sa iyong IP at Lokasyon: Ang mga website na binibisita mo ay nakikita lamang ang IP address ng exit node habang ang iyong IP ay nananatiling nakatago. Nakatago rin ito mula sa iyong Internet Service Provider (ISP), mobile network operator, at maging sa mga mausisang regulator. Ang iyong online na aktibidad ay nananatiling tunay na anonymous!\n\nSeguridad: Protektado ka mula sa mga hacker at malisyosong aktor na nagtatangkang nakawin ang iyong impormasyon. Dahil ang lahat ng data tungkol sa iyo ay nananatiling kumpidensyal kapag nagba-browse ka, napakaliit ng pagkakataon para sa mga masasamang aktor na nakawin ang iyong personal at kumpidensyal na impormasyon.\n\nPinoprotektahan ang iyong pagkakakilanlan: Ang pagtatakip sa iyong IP ay nagpoprotekta rin sa iyong pagkakakilanlan online. Ang iyong kasaysayan ng pag-browse, kasaysayan ng pagbili, at anumang impormasyon sa pananalapi ay makukuha mo lamang. Nangangahulugan ito, wala nang cookies, tracker, at mga kaugnay na ad na humahabol sa iyo kahit saan ka pumunta.\n\nHinaharangan ba ng BelNet ang mga ad?\n\nMay kasamang opsyonal na ad blocker ang BelNet dVPN. Kapag binuksan mo ito, hinaharangan nito ang mga ad habang nagba-browse ka gamit ang BelNet.\n\nItinatago rin ng BelNet ang iyong IP address, kaya nananatiling pribado ang iyong kasaysayan ng pag-browse mula sa mga site na iyong binibisita at mula sa mga third party. Kung naka-off ang ad blocker, maaari ka pa ring makakita ng mga ad, ngunit hindi ito ibabatay sa iyong kasaysayan ng pag-browse.\n\nSaan matatagpuan ang kasalukuyang mga exit node?\n\nSa kasalukuyan ay may tatlong aktibong exit node na pinapanatili ng pundasyon ng Beldex. Matatagpuan ang mga ito sa Netherlands (2) at France (1).\n\nMaaari ka bang mag-set up ng exit node?\n\nOo, kahit sino ay maaaring mag-set up ng exit node. Tingnan ang website ng BelNet para sa kumpletong dokumentasyon kung paano mag-set up ng exit node.\n\nMakikita mo rin ang gabay sa pag-setup sa ilalim ng mga dokumento ng Beldex.\n\nAng mga kontribyutor ng exit node ay gagantimpalaan at ang kanilang node ay idadagdag sa BelNet app. Para idagdag ang iyong exit node sa BelNet app, makipag-ugnayan sa outreach@beldex.io.\n\nAno ang mga MN Apps?\n\nAng mga MN Apps ay mga desentralisadong application na naka-host sa BelNet.\n\nAng mga MN Apps ay mga application na nakatuon sa pagiging kumpidensyal at hindi nangongolekta o nagbubunyag ng anumang personal na impormasyon tungkol sa user.\n\nMaa-access lamang ang mga ito sa pamamagitan ng pagkonekta sa BelNet.\n\nNasa ibaba ang isang halimbawang MNApp na maaari mong ma-access sa pamamagitan ng pag-enable sa BelNet:\n\nhttp://explorer.bdx/\n\nAno ang mga BNS Names?\n\nAng BNS ay nangangahulugang Beldex Name Service. Ang mga pangalan ng BNS ay mga domain name na nababasa ng tao sa BelNet. Ang BNS ay isang serbisyo ng domain name na walang censorship, desentralisado, at hindi mapipigilan.\n\nMarami itong mga utility. Halimbawa, ang mga pangalan ng BNS ay maaaring i-map sa mga MN Apps upang madali itong mabasa at matuklasan.\n\nSinasaliksik ng Beldex team ang posibilidad ng pagmap ng mga pangalan ng BNS sa mga BChat ID at sa iyong wallet address upang makapagpadala at makatanggap ka ng mga mensahe pati na rin sa BDX gamit ang iyong pangalan ng BNS.\n\nAng mga pangalan ng BNS ay nagtatapos sa top level domain na .bdx\n\nHalimbawa: yourname.bdx\n\nMga Kredito: Gumagamit ang BelNet ng ilang protocol na idinisenyo ng mga open source project na Tor, I2P, at Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Hindi ma-download ang network bootstrap - suriin ang iyong koneksyon';

  @override
  String get toastConnectFailed =>
      'Hindi maitatag ang koneksyon sa Belnet. Pakisubukang muli.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Hindi wasto o hindi maabot ang Exit Node. Lumilipat sa default na Exit Node';

  @override
  String get toastSwitchingDefault => 'Paglipat sa default na Exit Node';

  @override
  String get toastExitUnreachableReconnecting =>
      'Hindi maabot ang node na lumabas, muling kumokonekta...';

  @override
  String get toastUnprecedentedTraffic =>
      'Walang katulad na trapiko sa Exit node. Pakipalitan ang exit node at subukan muli';

  @override
  String get toastExitSwitchUnverified =>
      'Hindi ma-verify ang switch ng exit node';

  @override
  String get toastNoInternet =>
      'Walang Internet. Siguraduhing naka-on ang WiFi/Mobile data.';

  @override
  String get toastDisconnectToSelect =>
      'Pakidiskonekta ang kasalukuyang node para mapili ang bagong node';

  @override
  String get toastNodeAlreadySelected =>
      'Napili na ang node na ito. Pumili ng isa pa mula sa listahan';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Pakidiskonekta ang kasalukuyang node para baguhin ang mga setting ng split tunneling.';

  @override
  String get toastPrivateDnsProvider =>
      'Ang Android Private DNS ay nakatakda sa isang provider: i-off ito sa mga setting ng Android para gumana ang ad blocking.';

  @override
  String get toastAdBlockerReconnect =>
      'Naka-on ang Ad Blocker. Ikonekta muli ang BelNet para simulang harangan ang mga ad.';

  @override
  String get toastCheckingLists =>
      'Sinusuri ang mga listahan ng filter para sa mga update…';

  @override
  String get toastLogsCleared => 'Na-clear na ang mga log!';

  @override
  String get toastCopied => 'Kinopya sa clipboard!';

  @override
  String get toastInvalidExitNode => 'Mangyaring maglagay ng wastong Exit Node';

  @override
  String get errorNoInternetTitle => 'Walang koneksyon sa internet';

  @override
  String get errorNoInternetMessage =>
      'Hindi ka nakakonekta sa internet. Siguraduhing naka-on ang WiFi/Mobile data.';

  @override
  String get errorBootstrapDownload =>
      'Hindi ma-download ang bootstrap ng network';

  @override
  String get errorExitTunnelNotReady =>
      'Hindi naging handa ang lagusan palabas';

  @override
  String get errorServiceNotStarted => 'Hindi masimulan ang serbisyo ng BelNet';

  @override
  String get errorCouldNotConnect => 'Hindi makakonekta';

  @override
  String mapIpVisible(String ip) {
    return 'Nakikita ang iyong IP $ip';
  }

  @override
  String get mapIpAddressVisible => 'Nakikita ang iyong IP address';

  @override
  String get mapLocationUnavailable => 'Hindi available ang lokasyon';

  @override
  String get mapUnavailable => 'Hindi magagamit ang mapa';

  @override
  String get statusFailed => 'Nabigo';

  @override
  String get statusNotProtected => 'Hindi protektado';

  @override
  String get statusExposed => 'Nalantad';

  @override
  String get statusConnectionFailed => 'Nabigo ang koneksyon';

  @override
  String get statusSelectedNotConnected => 'Napili, hindi nakakonekta';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Ikonekta muli ang BelNet upang i-activate· $n na mga domain';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Pangunahing built-in na listahan ($n mga domain) · kumpletong listahan na na-download kapag online · i-tap para subukan muli · nabigo ang huling pag-update';
  }

  @override
  String get analyticsNoLogs => 'Wala pang mga log';

  @override
  String get settingsLanguage => 'Wika';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Wika ng device ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacy at Proteksyon';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count na-block sa session na ito';
  }

  @override
  String get settingsHops => 'Hops';

  @override
  String get settingsHopsLiveSeePaths =>
      'Live · tingnan ang iyong mga masternode path';

  @override
  String get settingsHopsLiveBuilding => 'Live · binubuo ang mga path';

  @override
  String get settingsHopsDescription =>
      'Mga masternode na dinadaanan ng iyong traffic';

  @override
  String settingsShareMessage(String url) {
    return 'Hi, gumagamit ako ng BelNet para mag-browse nang kumpidensyal. Subukan mo rin! I-download ito sa $url';
  }

  @override
  String get languageUseDevice => 'Gamitin ang wika ng device';

  @override
  String get languageNoMatch => 'Walang tugmang wika';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Tingnan ang iyong mga masternode path';

  @override
  String get hopsPathsBeingBuilt => 'Binubuo ang mga path';

  @override
  String get hopsNotConnectedTitle => 'Hindi nakakonekta';

  @override
  String get hopsNotConnectedText =>
      'Kumonekta para makita ang mga masternode na dinadaanan ng iyong traffic. Binabasa nang live ang mga path mula sa BelNet habang kumokonekta at nakakonekta.';

  @override
  String get hopsFindingMasternodes => 'Naghahanap ng mga masternode…';

  @override
  String get hopsReadingRoutes => 'Binabasa ang mga path…';

  @override
  String get hopsRoutesUnavailable => 'Hindi available ang mga path';

  @override
  String get hopsNotReported =>
      'Hindi iniulat ng BelNet ang mga path nito ngayon. Hilahin pababa para subukan muli.';

  @override
  String get hopsPathsAppear =>
      'Lalabas dito ang mga path habang binubuo ng BelNet ang mga ito.';

  @override
  String get hopsTrafficUsesActive => 'Ginagamit ng traffic ang Aktibong path';

  @override
  String get hopsUpdatedJustNow => 'kaka-update lang';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'na-update $seconds s ang nakalipas';
  }

  @override
  String get hopsPullToRefresh => 'hilahin para i-refresh';

  @override
  String get hopsPathsBuilt => 'Mga path na nabuo';

  @override
  String get hopsReady => 'Handa';

  @override
  String get hopsHopsEach => 'Hops bawat path';

  @override
  String get hopsActive => 'Aktibo';

  @override
  String get hopsStandby => 'Naka-standby';

  @override
  String get hopsBuilding => 'Binubuo';

  @override
  String hopsPath(int index) {
    return 'Path $index';
  }

  @override
  String get hopsYourDevice => 'Iyong device';

  @override
  String get hopsTrafficEnters => 'Dito pumapasok ang traffic sa tunnel';

  @override
  String get hopsAddressNotReported => 'Hindi naiulat ang address';

  @override
  String hopsRelay(int number) {
    return 'Relay $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Exit node · dito umaabot ang traffic sa internet';

  @override
  String get hopsBelnetNetwork => 'BelNet network';

  @override
  String get hopsPathEndSubtitle =>
      'Dulo ng path · ginagamit para maabot ang exit at mga serbisyo';

  @override
  String get adBlockerTurnOnToDownload =>
      'I-on ang Pangharang ng Ad para ma-download ang mga filter list nito.';

  @override
  String get adBlockerStatBlocked => 'Mga ad at tracker\nna na-block';

  @override
  String get adBlockerStatDomains => 'Mga domain sa\nmga filter list';

  @override
  String get adBlockerStatDataSaved => 'Natipid na data\nsa session na ito';

  @override
  String get adBlockerFilterLists => 'Mga filter list';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Mga filter list ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Tingnan kung may update';

  @override
  String get adBlockerListsInfo =>
      'Isang beses dina-download ang mga list at awtomatikong ina-update bawat 24 oras.';

  @override
  String get adBlockerBasicListFailed =>
      'Hindi ma-download ang mga filter list · gumagamit ng basic na list · i-tap ang ⟳ para subukan muli';

  @override
  String get adBlockerBasicListWaiting =>
      'Gumagamit ng basic na list hanggang ma-download ang mga filter list';

  @override
  String get adBlockerActiveProtecting =>
      'Aktibo · pinoprotektahan ang mga nakakonektang app';

  @override
  String get adBlockerReconnectToApply =>
      'Ikonekta muli ang BelNet para ma-activate';

  @override
  String get adBlockerOnWhenConnected =>
      'Naka-on · pinoprotektahan ang mga app kapag nakakonekta ang BelNet';

  @override
  String get adBlockerSourceDownloading => 'Nagda-download…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Nagda-download… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Naghihintay';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domain';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'na-update $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'nabigo ang huling update';

  @override
  String get adBlockerSourceFailed =>
      'Nabigo ang pag-download · susubukan muli';

  @override
  String get adBlockerSourceNotDownloaded => 'Hindi pa na-download';

  @override
  String get timeJustNow => 'ngayon lang';

  @override
  String timeMinutesAgo(int n) {
    return '$n min ang nakalipas';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n oras ang nakalipas';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n araw ang nakalipas';
  }

  @override
  String get homeProtection => 'PROTEKSYON';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Pakidiskonekta ang BelNet para i-on o i-off ang $feature.';
  }

  @override
  String get commonRetry => 'Subukan muli';

  @override
  String get exitNodeLoadFailed => 'Hindi ma-load ang mga exit node';
}
