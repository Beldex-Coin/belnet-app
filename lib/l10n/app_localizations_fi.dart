// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get welcomeTagline => 'Beldexin hajautettu VPN';

  @override
  String get welcomeDescription =>
      'Liikenteesesi kulkee Beldex Masternodejen kautta, joten kukaan ei näe minne menet';

  @override
  String get welcomeNext => 'Seuraava';

  @override
  String get homeConnect => 'Yhdistä';

  @override
  String get homeAddExitNode => 'Lisää poistumissolmu';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Yhdistäminen';

  @override
  String get homeConnected => 'Yhdistetty';

  @override
  String get homeDisconnected => 'Yhteys katkennut';

  @override
  String get homeUpload => 'Lähetä';

  @override
  String get homeDownload => 'Lataa';

  @override
  String get homeFetchingCountry => 'Haetaan maata…';

  @override
  String get homeDisconnectingEllipsis => 'Yhteyden katkaiseminen…';

  @override
  String get homeYourLocation => 'Sijaintisi';

  @override
  String get homeLocation => 'Sijainti';

  @override
  String get homeVpnExitServer => 'VPN-lähtöpalvelin';

  @override
  String get homeConnectButton => 'YHDISTÄ';

  @override
  String get homeConnectingButton => 'YHTEYDEN MUODOSTAMINEN';

  @override
  String get homeDisconnectButton => 'KATKAISE YHTEYS';

  @override
  String get homeDisconnectingButton => 'IRROTTAMINEN';

  @override
  String get homeSession => 'ISTUNTO';

  @override
  String get homeDownloadLabel => 'LATAA';

  @override
  String get homeUploadLabel => 'LÄHETÄ';

  @override
  String get changeNodeTitle => 'Vaihda solmua';

  @override
  String get changeNodeBeldexNodes => 'Beldex-solmut';

  @override
  String get changeNodeContributorNodes => 'Avustajasolmut';

  @override
  String get changeNodeSwitched => 'Poistumissolmu vaihdettu onnistuneesti';

  @override
  String get changeNodeSwitchTitle => 'Kytkinsolmu';

  @override
  String get changeNodeSwitchConfirm =>
      'Haluatko vaihtaa valitun solmun kanssa?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Peruuttaa';

  @override
  String get addExitNodeTitle => 'Lisää poistumissolmu';

  @override
  String get addExitNodeExitNode => 'Poistumissolmu';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Poistumissolmun ei tulisi olla tyhjä';

  @override
  String get addExitNodeInvalid => 'Anna kelvollinen poistumissolmu';

  @override
  String get addExitNodeInvalidDns => 'Anna kelvollinen DNS-osoite';

  @override
  String get analyticsTitle => 'Analytiikka';

  @override
  String get analyticsIpAddress => 'IP-osoite';

  @override
  String get analyticsMyIp => 'IP-osoitteeni';

  @override
  String get analyticsVpnIp => 'VPN-IP-osoite';

  @override
  String get analyticsDownload => 'Lataa';

  @override
  String get analyticsUpload => 'Lataa';

  @override
  String get analyticsMinuteAgo => 'Minuutti sitten';

  @override
  String get analyticsNow => 'Nyt';

  @override
  String get analyticsLogs => 'Lokit';

  @override
  String get analyticsClear => 'Tyhjennä';

  @override
  String get analyticsCopy => 'Kopioida';

  @override
  String get analyticsCopied => 'Kopioitu';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsGeneral => 'Yleistä';

  @override
  String get settingsDarkTheme => 'Tumma teema';

  @override
  String get settingsSplitTunneling => 'Jaettu tunnelointi';

  @override
  String get settingsOn => 'Päällä';

  @override
  String get settingsOff => 'Pois';

  @override
  String get splitTunnelingSearchApps => 'Hae sovelluksia';

  @override
  String get splitTunnelingShowSystemApps => 'Näytä järjestelmäsovellukset';

  @override
  String get splitTunnelingIncludedApps => 'Sisältyvät sovellukset';

  @override
  String get splitTunnelingNoApps => 'Tällä nimellä ei löytynyt sovelluksia!';

  @override
  String get settingsAutoConnect => 'Automaattinen yhteys';

  @override
  String get settingsAdBlocker => 'Mainostenesto';

  @override
  String get adBlockerDescription =>
      'Estä mainokset ja tunnetut seurantadomeenit BelNetin kautta yhdistetyissä sovelluksissa.';

  @override
  String get adBlockerDisconnectFirst =>
      'Irrota BelNet-yhteys ottaaksesi mainosteneston käyttöön tai poistaaksesi sen käytöstä.';

  @override
  String get adBlockerChangeFailed =>
      'Mainostenestoasetuksen muuttaminen epäonnistui. Yritä uudelleen.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Androidin yksityinen DNS on käytössä: poista se käytöstä Android-asetuksissa, jotta mainokset voidaan estää.';

  @override
  String get adBlockerDownloadingLists => 'Ladataan suodatinlistoja…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Sisäänrakennettu peruslista ($domains) · täydelliset listat ladataan verkossa · napauta yrittääksesi uudelleen';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktiivinen · $blocked estetty · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Yhdistä BelNet uudelleen aktivoidaksesi · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Koskee, kun BelNet on yhdistetty · päivitetty, epäonnistui';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Poista käytöstä haittaohjelmien esto ottaaksesi mainosteneston käyttöön';

  @override
  String get adBlockerAdsTrackers => 'mainokset ja seurantalaitteet';

  @override
  String get settingsBlockMalware => 'Estä haittaohjelmat';

  @override
  String get settingsBlockMalwareDescription =>
      'Estä haitalliset ja aikuisille tarkoitetut verkkosivustot BelNetin kautta yhdistetyiltä sovelluksilta.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Katkaise BelNet-yhteys ottaaksesi haittaohjelmien estäjän käyttöön tai poistaaksesi sen käytöstä.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Haittaohjelmien esto -asetusta ei voitu muuttaa. Yritä uudelleen.';

  @override
  String get blockMalwareSitesLabel =>
      'haitalliset ja tietojenkalastelusivustot';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Poista mainostenesto käytöstä ottaaksesi käyttöön haittaohjelmien estäjän';

  @override
  String get languageAppLanguage => 'Sovelluksen kieli';

  @override
  String get languageChoose => 'Valitse kieli';

  @override
  String get languageSearchHint => 'Hakukieli';

  @override
  String get settingsInvitePeople => 'Kutsu ihmisiä';

  @override
  String get settingsReportIssue => 'Ilmoita ongelmasta';

  @override
  String get settingsAboutApp => 'Tietoja sovelluksesta';

  @override
  String get settingsAbout => 'Noin';

  @override
  String get aboutHeader => 'TIETOA BELNETISTÄ';

  @override
  String get aboutBody =>
      'Tietoja BelNetistä\n\nBelNet on hajautettu VPN-palvelu, joka on rakennettu Beldex-verkon päälle. BelNet dVPN käyttää Beldex-masternodeja yhteytesi reitittämiseen.\n\nAinutlaatuista sipulireititysprotokollaa käytetään tietojesi salaamiseen ja reitittämiseen.\n\nMitä ovat lähtösolmut?\nBeldex-verkon lähtösolmut auttavat sinua selaamaan internetiä paljastamatta IP-osoitettasi. Ne myös piilottavat maantieteellisen sijaintisi.\n\nBelNetillä on useita käyttötarkoituksia, joista tärkeimpiä ovat:\n\nSisällön eston poistaminen: Tietyt verkkosivustot saattavat olla estettyjä alueellasi. BelNetiä voidaan käyttää näiden verkkosivustojen eston poistamiseen. Esimerkiksi suoratoistoalusta voi olla rajoitettu alueellasi. BelNetin avulla voit poistaa tämän verkkosivuston eston, maksaa suoratoistopalvelusta ja nauttia rakastamastasi sisällöstä!\n\nIP-osoitteesi ja sijaintisi peittäminen: Käymäsi verkkosivustot näkevät vain lähtösolmun IP-osoitteen, kun taas IP-osoitteesi pysyy piilossa. Se on piilossa myös internet-palveluntarjoajaltasi (ISP), matkapuhelinoperaattoriltasi ja jopa uteliailta sääntelyviranomaisilta. Verkkotoimintasi pysyy todella anonyyminä!\n\nTurvallisuus: Olet suojattu hakkereilta ja pahantahtoisilta toimijoilta, jotka yrittävät varastaa tietojasi. Koska kaikki sinua koskevat tiedot pysyvät luottamuksellisina selaillessasi, pahantahtoisilla toimijoilla on hyvin vähän mahdollisuuksia varastaa henkilökohtaisia ​​ja luottamuksellisia tietojasi.\n\nSuojaa henkilöllisyyttäsi: IP-osoitteesi peittäminen suojaa myös henkilöllisyyttäsi verkossa. Selaushistoriasi, ostohistoriasi ja kaikki taloudelliset tietosi ovat vain sinun käytettävissäsi. Tämä tarkoittaa, että evästeitä, seurantaohjelmia ja asiaankuuluvia mainoksia ei enää ole, jotka jahtaavat sinua minne tahansa menetkin.\n\nEstääkö BelNet mainokset?\n\nBelNet dVPN sisältää valinnaisen mainostenesto-ohjelman. Kun otat sen käyttöön, se estää mainokset, kun selaat BelNetin avulla.\n\nBelNet piilottaa myös IP-osoitteesi, joten selaushistoriasi pysyy yksityisenä vierailemiltasi sivustoilta ja kolmansilta osapuolilta. Jos mainostenesto on pois päältä, saatat silti nähdä mainoksia, mutta ne eivät perustu selaushistoriaasi.\n\nMissä nykyiset lähtösolmut sijaitsevat?\n\nBeldex-säätiö ylläpitää tällä hetkellä kolmea aktiivista lähtösolmua. Ne sijaitsevat Alankomaissa (2) ja Ranskassa (1).\n\nVoitko perustaa lähtösolmun?\n\nKyllä, kuka tahansa voi perustaa lähtösolmun. Tarkista BelNetin verkkosivustolta täydelliset ohjeet lähtösolmun perustamiseen.\n\nAsennusoppaan löydät myös Beldexin dokumentaatiosta.\n\nLähtösolmun tekijät palkitaan ja heidän solmunsa lisätään BelNet-sovellukseen. Lisääksesi lähtösolmusi BelNet-sovellukseen, ota yhteyttä osoitteeseen outreach@beldex.io.\n\nMitä ovat MN-sovellukset?\n\nMN-sovellukset ovat hajautettuja sovelluksia, joita isännöidään BelNetissä.\n\nMN-sovellukset ovat luottamuksellisuuteen keskittyviä sovelluksia, eivätkä ne kerää tai paljasta käyttäjän henkilötietoja.\n\nNiihin pääsee käsiksi vain muodostamalla yhteyden BelNetiin.\n\nAlla on esimerkki MNApp-sovelluksesta, johon pääset käsiksi ottamalla BelNetin käyttöön:\n\nhttp://explorer.bdx/\n\nMitä ovat BNS-nimet?\n\nBNS on lyhenne sanoista Beldex Name Service. BNS-nimet ovat BelNetin ihmisen luettavissa olevia verkkotunnuksia. BNS on sensuurivapaa, hajautettu ja pysäyttämätön verkkotunnuspalvelu.\n\nSillä on monia hyödyllisiä ominaisuuksia. Esimerkiksi BNS-nimet voitaisiin yhdistää MN-sovelluksiin, jotta ne olisivat helposti luettavissa ja löydettävissä.\n\nBeldex-tiimi tutkii mahdollisuutta yhdistää BNS-nimet BChat-tunnuksiin ja lompakkosi osoitteeseen, jotta voit lähettää ja vastaanottaa viestejä sekä BDX-viestejä BNS-nimelläsi.\n\nBNS-nimet päättyvät päätteeseen .bdx\n\nEsimerkki: nimesi.bdx\n\nLähde: BelNet käyttää useita protokollia, jotka ovat avoimen lähdekoodin projektien Tor, I2P ja Lokinet suunnittelemia.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Verkon käynnistyslataus epäonnistui - tarkista yhteytesi';

  @override
  String get toastConnectFailed =>
      'Belnet-yhteyden muodostaminen ei onnistunut. Yritä uudelleen.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Poistumissolmu on virheellinen tai siihen ei saada yhteyttä. Vaihdetaan oletusarvoiseen poistumissolmuun.';

  @override
  String get toastSwitchingDefault =>
      'Vaihtaminen oletusarvoiseen poistumissolmuun';

  @override
  String get toastExitUnreachableReconnecting =>
      'Poistumissolmuun ei saada yhteyttä, yhdistetään uudelleen...';

  @override
  String get toastUnprecedentedTraffic =>
      'Ennennäkemätöntä liikennettä poistumissolmulla. Vaihda poistumissolmua ja yritä uudelleen.';

  @override
  String get toastExitSwitchUnverified =>
      'Poistumissolmun kytkintä ei voitu vahvistaa';

  @override
  String get toastNoInternet =>
      'Ei internetiä. Varmista, että Wi-Fi/mobiilidata on päällä.';

  @override
  String get toastDisconnectToSelect =>
      'Irrota nykyinen solmu valitaksesi uuden solmun';

  @override
  String get toastNodeAlreadySelected =>
      'Tämä solmu on jo valittu. Valitse toinen listalta.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Katkaise yhteys nykyiseen solmuun muokataksesi jaetun tunneloinnin asetuksia.';

  @override
  String get toastPrivateDnsProvider =>
      'Androidin yksityinen DNS on asetettu palveluntarjoajalle: poista se käytöstä Android-asetuksissa, jotta mainostenesto toimii.';

  @override
  String get toastAdBlockerReconnect =>
      'Mainostenesto on käytössä. Yhdistä BelNet uudelleen aloittaaksesi mainosten estämisen.';

  @override
  String get toastCheckingLists => 'Tarkistetaan suodatinlistojen päivityksiä…';

  @override
  String get toastLogsCleared => 'Lokit tyhjennetty!';

  @override
  String get toastCopied => 'Kopioitu leikepöydälle!';

  @override
  String get toastInvalidExitNode => 'Anna kelvollinen poistumispiste';

  @override
  String get errorNoInternetTitle => 'Ei internetyhteyttä';

  @override
  String get errorNoInternetMessage =>
      'Et ole yhteydessä internetiin. Varmista, että Wi-Fi/mobiilidata on päällä.';

  @override
  String get errorBootstrapDownload =>
      'Verkon käynnistystiedoston lataaminen epäonnistui';

  @override
  String get errorExitTunnelNotReady => 'Uloskäyntitunneli ei tullut valmiiksi';

  @override
  String get errorServiceNotStarted => 'BelNet-palvelua ei voitu käynnistää';

  @override
  String get errorCouldNotConnect => 'Yhteyden muodostaminen epäonnistui';

  @override
  String mapIpVisible(String ip) {
    return 'IP-osoitteesi $ip on näkyvissä';
  }

  @override
  String get mapIpAddressVisible => 'IP-osoitteesi on näkyvissä';

  @override
  String get mapLocationUnavailable => 'Sijainti ei saatavilla';

  @override
  String get mapUnavailable => 'Kartta ei ole saatavilla';

  @override
  String get statusFailed => 'Epäonnistui';

  @override
  String get statusNotProtected => 'Ei suojattu';

  @override
  String get statusExposed => 'Paljastettu';

  @override
  String get statusConnectionFailed => 'Yhteys epäonnistui';

  @override
  String get statusSelectedNotConnected => 'Valittu, ei yhdistetty';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Yhdistä BelNet uudelleen aktivoidaksesi · $n verkkotunnusta';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Sisäänrakennettu perusluettelo ($n verkkotunnusta) · Täydelliset luettelot ladataan, kun verkkoyhteys on käytössä · Napauta yrittääksesi uudelleen · Viimeisin päivitys epäonnistui';
  }

  @override
  String get analyticsNoLogs => 'Ei vielä lokeja';

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Laitteen kieli ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Yksityisyys ja suojaus';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count estetty tämän istunnon aikana';
  }

  @override
  String get settingsHops => 'Hypyt';

  @override
  String get settingsHopsLiveSeePaths => 'Live · näe masternode-reittisi';

  @override
  String get settingsHopsLiveBuilding => 'Live · reittejä muodostetaan';

  @override
  String get settingsHopsDescription =>
      'Masternodet, joiden kautta liikenteesi kulkee';

  @override
  String settingsShareMessage(String url) {
    return 'Hei, käytän BelNetiä luottamukselliseen selaamiseen. Kokeile itse! Lataa se osoitteesta $url';
  }

  @override
  String get languageUseDevice => 'Käytä laitteen kieltä';

  @override
  String get languageNoMatch => 'Ei vastaavaa kieltä';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'Näe masternode-reittisi';

  @override
  String get hopsPathsBeingBuilt => 'Reittejä muodostetaan';

  @override
  String get hopsNotConnectedTitle => 'Ei yhdistetty';

  @override
  String get hopsNotConnectedText =>
      'Yhdistä nähdäksesi masternodet, joiden kautta liikenteesi kulkee. Reitit luetaan BelNetistä reaaliajassa yhdistettäessä ja yhteyden ollessa päällä.';

  @override
  String get hopsFindingMasternodes => 'Etsitään masternodeja…';

  @override
  String get hopsReadingRoutes => 'Luetaan reittejä…';

  @override
  String get hopsRoutesUnavailable => 'Reittejä ei saatavilla';

  @override
  String get hopsNotReported =>
      'BelNet ei ilmoittanut reittejään juuri nyt. Yritä uudelleen vetämällä alas.';

  @override
  String get hopsPathsAppear =>
      'Reitit näkyvät täällä, kun BelNet muodostaa niitä.';

  @override
  String get hopsTrafficUsesActive => 'Liikenne käyttää aktiivista reittiä';

  @override
  String get hopsUpdatedJustNow => 'päivitetty juuri';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'päivitetty $seconds s sitten';
  }

  @override
  String get hopsPullToRefresh => 'päivitä vetämällä';

  @override
  String get hopsPathsBuilt => 'Muodostetut reitit';

  @override
  String get hopsReady => 'Valmiina';

  @override
  String get hopsHopsEach => 'Hyppyä per reitti';

  @override
  String get hopsActive => 'Aktiivinen';

  @override
  String get hopsStandby => 'Valmiustila';

  @override
  String get hopsBuilding => 'Muodostetaan';

  @override
  String hopsPath(int index) {
    return 'Reitti $index';
  }

  @override
  String get hopsYourDevice => 'Laitteesi';

  @override
  String get hopsTrafficEnters => 'Liikenne tulee tunneliin tästä';

  @override
  String get hopsAddressNotReported => 'Osoitetta ei ilmoitettu';

  @override
  String hopsRelay(int number) {
    return 'Välitin $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Poistumissolmu · liikenne saavuttaa internetin tästä';

  @override
  String get hopsBelnetNetwork => 'BelNet-verkko';

  @override
  String get hopsPathEndSubtitle =>
      'Reitin pää · käytetään poistumissolmun ja palvelujen tavoittamiseen';

  @override
  String get adBlockerTurnOnToDownload =>
      'Ota Mainostenesto käyttöön ladataksesi sen suodatinluettelot.';

  @override
  String get adBlockerStatBlocked => 'Estetyt mainokset\nja seurannat';

  @override
  String get adBlockerStatDomains => 'Verkkotunnuksia\nsuodatinluetteloissa';

  @override
  String get adBlockerStatDataSaved => 'Säästetty data\ntässä istunnossa';

  @override
  String get adBlockerFilterLists => 'Suodatinluettelot';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Suodatinluettelot ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Tarkista päivitykset';

  @override
  String get adBlockerListsInfo =>
      'Luettelot ladataan kerran ja päivitetään automaattisesti 24 tunnin välein.';

  @override
  String get adBlockerBasicListFailed =>
      'Suodatinluetteloita ei voitu ladata · käytössä perusluettelo · yritä uudelleen napauttamalla ⟳';

  @override
  String get adBlockerBasicListWaiting =>
      'Perusluettelo käytössä, kunnes suodatinluettelot on ladattu';

  @override
  String get adBlockerActiveProtecting =>
      'Aktiivinen · suojaa yhdistettyjä sovelluksia';

  @override
  String get adBlockerReconnectToApply =>
      'Yhdistä BelNet uudelleen aktivoidaksesi';

  @override
  String get adBlockerOnWhenConnected =>
      'Päällä · suojaa sovelluksia, kun BelNet on yhdistetty';

  @override
  String get adBlockerSourceDownloading => 'Ladataan…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Ladataan… $percent %';
  }

  @override
  String get adBlockerSourceWaiting => 'Odottaa';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count verkkotunnusta';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'päivitetty $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'viimeisin päivitys epäonnistui';

  @override
  String get adBlockerSourceFailed =>
      'Lataus epäonnistui · yritetään uudelleen';

  @override
  String get adBlockerSourceNotDownloaded => 'Ei vielä ladattu';

  @override
  String get timeJustNow => 'juuri nyt';

  @override
  String timeMinutesAgo(int n) {
    return '$n min sitten';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n t sitten';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n pv sitten';
  }

  @override
  String get homeProtection => 'SUOJAUS';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Katkaise BelNet-yhteys, jotta voit ottaa $feature käyttöön tai poistaa sen käytöstä.';
  }

  @override
  String get commonRetry => 'Yritä uudelleen';

  @override
  String get exitNodeLoadFailed => 'Poistumissolmuja ei voitu ladata';
}
