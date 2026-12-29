// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get welcomeTagline => 'Beldex tarafından sunulan merkeziyetsiz VPN';

  @override
  String get welcomeDescription =>
      'Trafiğiniz Beldex Masternode\'larından geçiyor, bu yüzden kimse nereye gittiğinizi göremiyor.';

  @override
  String get welcomeNext => 'Sonraki';

  @override
  String get homeConnect => 'Bağlamak';

  @override
  String get homeAddExitNode => 'Çıkış düğümü ekle';

  @override
  String get homeStatus => 'Durum';

  @override
  String get homeConnecting => 'Bağlantı kurmak';

  @override
  String get homeConnected => 'Bağlı';

  @override
  String get homeDisconnected => 'Bağlantı kesildi';

  @override
  String get homeUpload => 'Yüklemek';

  @override
  String get homeDownload => 'İndirmek';

  @override
  String get homeFetchingCountry => 'Çekici bir ülke…';

  @override
  String get homeDisconnectingEllipsis => 'Bağlantı kesiliyor…';

  @override
  String get homeYourLocation => 'Konumunuz';

  @override
  String get homeLocation => 'Konum';

  @override
  String get homeVpnExitServer => 'VPN çıkış sunucusu';

  @override
  String get homeConnectButton => 'BAĞLAN';

  @override
  String get homeConnectingButton => 'BAĞLANIYOR';

  @override
  String get homeDisconnectButton => 'BAĞLANTIYI KESİN';

  @override
  String get homeDisconnectingButton => 'BAĞLANTIYI KESMEK';

  @override
  String get homeSession => 'OTURUM';

  @override
  String get homeDownloadLabel => 'İNDİRMEK';

  @override
  String get homeUploadLabel => 'YÜKLEMEK';

  @override
  String get changeNodeTitle => 'Düğümü Değiştir';

  @override
  String get changeNodeBeldexNodes => 'Beldex Düğümleri';

  @override
  String get changeNodeContributorNodes => 'Katkıda Bulunan Düğümler';

  @override
  String get changeNodeSwitched => 'Çıkış düğümü başarıyla değiştirildi.';

  @override
  String get changeNodeSwitchTitle => 'Anahtar Düğümü';

  @override
  String get changeNodeSwitchConfirm =>
      'Seçilen düğümle geçiş yapmak ister misiniz?';

  @override
  String get commonOk => 'TAMAM';

  @override
  String get commonCancel => 'İptal etmek';

  @override
  String get addExitNodeTitle => 'Çıkış düğümü ekle';

  @override
  String get addExitNodeExitNode => 'Çıkış düğümü';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Çıkış düğümü boş olmamalıdır.';

  @override
  String get addExitNodeInvalid => 'Lütfen geçerli bir Çıkış düğümü girin.';

  @override
  String get addExitNodeInvalidDns => 'Lütfen geçerli bir DNS adresi girin.';

  @override
  String get analyticsTitle => 'Analitik';

  @override
  String get analyticsIpAddress => 'IP Adresi';

  @override
  String get analyticsMyIp => 'IP adresim';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'İndirmek';

  @override
  String get analyticsUpload => 'Yüklemek';

  @override
  String get analyticsMinuteAgo => 'Bir dakika önce';

  @override
  String get analyticsNow => 'Şimdi';

  @override
  String get analyticsLogs => 'Günlükler';

  @override
  String get analyticsClear => 'Temizlemek';

  @override
  String get analyticsCopy => 'Kopyala';

  @override
  String get analyticsCopied => 'Kopyalandı';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsGeneral => 'Genel';

  @override
  String get settingsDarkTheme => 'Koyu Tema';

  @override
  String get settingsSplitTunneling => 'Bölünmüş Tünelleme';

  @override
  String get settingsOn => 'Açık';

  @override
  String get settingsOff => 'Kapalı';

  @override
  String get splitTunnelingSearchApps => 'Arama uygulamaları';

  @override
  String get splitTunnelingShowSystemApps => 'Sistem Uygulamalarını Göster';

  @override
  String get splitTunnelingIncludedApps => 'Dahil Edilen Uygulamalar';

  @override
  String get splitTunnelingNoApps => 'Bu isimde hiçbir uygulama bulunamadı!';

  @override
  String get settingsAutoConnect => 'Otomatik bağlantı';

  @override
  String get settingsAdBlocker => 'Reklam Engelleyici';

  @override
  String get adBlockerDescription =>
      'BelNet üzerinden bağlantı kurulan uygulamalar genelinde reklamları ve bilinen izleme alanlarını engelleyin.';

  @override
  String get adBlockerDisconnectFirst =>
      'Lütfen reklam engelleyiciyi açmak veya kapatmak için BelNet bağlantısını kesin.';

  @override
  String get adBlockerChangeFailed =>
      'Reklam engelleyici ayarlarını değiştiremedik. Lütfen tekrar deneyin.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Özel DNS açık: Reklamların engellenebilmesi için Android ayarlarından kapatın.';

  @override
  String get adBlockerDownloadingLists => 'Filtre listeleri indiriliyor…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Temel yerleşik liste ($domains) · tam listeler çevrimiçi olduğunuzda indirilir · tekrar denemek için dokunun';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktif · $blocked engellendi · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'BelNet\'i yeniden bağlayarak etkinleştirin · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'BelNet bağlı olduğunda geçerlidir · güncellendi, başarısız oldu';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Reklam engelleyiciyi etkinleştirmek için kötü amaçlı yazılım engellemeyi devre dışı bırakın.';

  @override
  String get adBlockerAdsTrackers => 'reklamlar ve izleyiciler';

  @override
  String get settingsBlockMalware => 'Kötü amaçlı yazılımları engelleyin';

  @override
  String get settingsBlockMalwareDescription =>
      'BelNet üzerinden bağlanan uygulamalar için zararlı ve yetişkinlere yönelik web sitelerini engelleyin.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Lütfen BelNet bağlantısını keserek zararlı yazılımları engelleme özelliğini açın veya kapatın.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Kötü amaçlı yazılım engelleme ayarını değiştiremediniz. Lütfen tekrar deneyin.';

  @override
  String get blockMalwareSitesLabel => 'kötü amaçlı ve kimlik avı siteleri';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Kötü amaçlı yazılımları engellemek için reklam engelleyiciyi devre dışı bırakın.';

  @override
  String get languageAppLanguage => 'Uygulama dili';

  @override
  String get languageChoose => 'Dil seçin';

  @override
  String get languageSearchHint => 'Arama dili';

  @override
  String get settingsInvitePeople => 'İnsanları davet edin';

  @override
  String get settingsReportIssue => 'Bir sorun bildirin';

  @override
  String get settingsAboutApp => 'Uygulama Hakkında';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get aboutHeader => 'BELNET HAKKINDA';

  @override
  String get aboutBody =>
      'BelNet Hakkında\n\nBelNet, Beldex Ağı üzerine kurulu, merkeziyetsiz bir VPN hizmetidir. BelNet dVPN, bağlantınızı yönlendirmek için Beldex ana düğümlerini kullanır.\n\nVerilerinizi şifrelemek ve yönlendirmek için benzersiz bir soğan yönlendirme protokolü kullanılır.\n\nÇıkış düğümleri nedir?\nBeldex ağındaki çıkış düğümleri, IP adresinizi ifşa etmeden internette gezinmenize yardımcı olur. Ayrıca coğrafi konumunuzu da gizlerler.\n\nBelNet\'in çeşitli kullanım alanları vardır ve bunların başında şunlar gelir:\n\nİçeriğin engelini kaldırma: Bazı web siteleri bölgenizde engellenmiş olabilir. BelNet, bu web sitelerinin engelini kaldırmak için kullanılabilir. Örneğin, bir yayın platformu bölgenizde kısıtlanmış olabilir. BelNet ile bu web sitesinin engelini kaldırabilir, yayın hizmeti için ödeme yapabilir ve sevdiğiniz içeriğin keyfini çıkarabilirsiniz!\n\nIP ve konumunuzu gizleme: Ziyaret ettiğiniz web siteleri yalnızca çıkış düğümünün IP adresini görürken, IP adresiniz gizli kalır. Ayrıca İnternet Servis Sağlayıcınızdan (ISP), mobil ağ operatörünüzden ve hatta meraklı düzenleyicilerden de gizlenir. Çevrimiçi aktiviteleriniz gerçekten anonim kalır!\n\nGüvenlik: Bilgilerinizi çalmaya çalışan bilgisayar korsanlarından ve kötü niyetli kişilerden korunursunuz. İnternette gezinirken hakkınızdaki tüm veriler gizli kaldığı için, kötü niyetli kişilerin kişisel ve gizli bilgilerinizi çalması için çok az fırsat vardır.\n\nKimliğinizi korur: IP adresinizi gizlemek, çevrimiçi kimliğinizi de korur. Tarama geçmişiniz, satın alma geçmişiniz ve finansal bilgileriniz yalnızca size açıktır. Bu, nereye giderseniz gidin sizi takip eden çerezler, izleyiciler ve ilgili reklamlar olmadığı anlamına gelir.\n\nBelNet reklamları engelliyor mu?\n\nBelNet dVPN, isteğe bağlı bir reklam engelleyici içerir. Açtığınızda, BelNet\'i kullanarak gezinirken reklamları engeller.\n\nBelNet ayrıca IP adresinizi gizler, böylece tarama geçmişiniz ziyaret ettiğiniz sitelerden ve üçüncü taraflardan gizli kalır. Reklam engelleyici kapalıysa, yine de reklamlar görebilirsiniz, ancak bunlar tarama geçmişinize dayanmaz.\n\nMevcut çıkış düğümleri nerede bulunuyor?\n\nŞu anda Beldex vakfı tarafından yönetilen üç aktif çıkış düğümü bulunmaktadır. Bunlar Hollanda\'da (2) ve Fransa\'da (1) yer almaktadır.\n\nÇıkış düğümü kurabilir misiniz?\n\nEvet, herkes bir çıkış düğümü kurabilir. Çıkış düğümü kurulumuyla ilgili eksiksiz belgeler için BelNet web sitesini kontrol edin.\n\nKurulum kılavuzunu Beldex belgelerinde de bulabilirsiniz.\n\nÇıkış düğümü katkıda bulunanlar ödüllendirilecek ve düğümleri BelNet uygulamasına eklenecektir. Çıkış düğümünüzü BelNet uygulamasına eklemek için outreach@beldex.io adresine ulaşın.\n\nMN Uygulamaları nedir?\n\nMN Uygulamaları, BelNet üzerinde barındırılan merkeziyetsiz uygulamalardır.\n\nMN Uygulamaları gizlilik odaklı uygulamalardır ve kullanıcı hakkında herhangi bir kişisel bilgi toplamaz veya ifşa etmez.\n\nBunlara yalnızca BelNet\'e bağlanarak erişilebilir.\n\nAşağıda, BelNet\'i etkinleştirerek erişebileceğiniz örnek bir MNApp bulunmaktadır:\nhttp://explorer.bdx/\n\nBNS Adları Nedir?\n\nBNS, Beldex Ad Hizmeti anlamına gelir. BNS adları, BelNet\'te insan tarafından okunabilir alan adlarıdır. BNS, sansürsüz, merkeziyetsiz, durdurulamaz bir alan adı hizmetidir.\n\nBirçok kullanım alanı vardır. Örneğin, BNS adları, kolayca okunabilir ve keşfedilebilir hale getirmek için MN Uygulamalarına eşlenebilir.\n\nBeldex ekibi, BNS adlarını BChat kimliklerine ve cüzdan adresinize eşleme olasılığını araştırıyor, böylece BNS adınızla mesaj gönderip alabilir ve BDX işlemleri yapabilirsiniz.\n\nBNS adları, üst düzey alan adı .bdx ile biter.\n\nÖrnek: yourname.bdx\n\nKaynak: BelNet, açık kaynak projeleri Tor, I2P ve Lokinet tarafından tasarlanan çeşitli protokoller kullanmaktadır.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Ağ önyükleme paketi indirilemedi - bağlantınızı kontrol edin.';

  @override
  String get toastConnectFailed =>
      'Belnet bağlantısı kurulamadı. Lütfen tekrar deneyin.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Çıkış düğümü geçersiz veya erişilemez durumda. Varsayılan çıkış düğümüne geçiliyor.';

  @override
  String get toastSwitchingDefault => 'Varsayılan Çıkış Düğümüne geçiliyor';

  @override
  String get toastExitUnreachableReconnecting =>
      'Çıkış düğümüne ulaşılamıyor, yeniden bağlanılıyor...';

  @override
  String get toastUnprecedentedTraffic =>
      'Çıkış düğümünde benzeri görülmemiş bir trafik oluştu. Lütfen çıkış düğümünü değiştirin ve tekrar deneyin.';

  @override
  String get toastExitSwitchUnverified =>
      'Çıkış düğümü anahtarını doğrulayamadı.';

  @override
  String get toastNoInternet =>
      'İnternet yok. WiFi/Mobil veri bağlantınızın açık olduğundan emin olun.';

  @override
  String get toastDisconnectToSelect =>
      'Lütfen yeni düğümü seçmek için mevcut düğümün bağlantısını kesin.';

  @override
  String get toastNodeAlreadySelected =>
      'Bu düğüm zaten seçili. Lütfen listeden başka birini seçin.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Bölünmüş tünelleme ayarlarını değiştirmek için lütfen mevcut düğümün bağlantısını kesin.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Özel DNS\'si bir sağlayıcıya ayarlanmış durumda: reklam engellemenin çalışması için Android ayarlarından bunu kapatın.';

  @override
  String get toastAdBlockerReconnect =>
      'Reklam engelleyici açık. Reklam engellemeyi başlatmak için BelNet\'e yeniden bağlanın.';

  @override
  String get toastCheckingLists =>
      'Filtre listelerindeki güncellemeleri kontrol etme…';

  @override
  String get toastLogsCleared => 'Kayıtlar temizlendi!';

  @override
  String get toastCopied => 'Panoya kopyalandı!';

  @override
  String get toastInvalidExitNode => 'Lütfen geçerli bir Çıkış Düğümü girin.';

  @override
  String get errorNoInternetTitle => 'İnternet bağlantısı yok.';

  @override
  String get errorNoInternetMessage =>
      'İnternete bağlı değilsiniz. Lütfen Wi-Fi/Mobil veri bağlantınızın açık olduğundan emin olun.';

  @override
  String get errorBootstrapDownload => 'Ağ önyükleme paketi indirilemedi.';

  @override
  String get errorExitTunnelNotReady => 'Çıkış tüneli hazır hale gelmedi.';

  @override
  String get errorServiceNotStarted => 'BelNet hizmeti başlatılamadı.';

  @override
  String get errorCouldNotConnect => 'Bağlantı kurulamadı.';

  @override
  String mapIpVisible(String ip) {
    return 'IP adresiniz $ip görünür durumda.';
  }

  @override
  String get mapIpAddressVisible => 'IP adresiniz görünür.';

  @override
  String get mapLocationUnavailable => 'Konum bilgisi mevcut değil.';

  @override
  String get mapUnavailable => 'Harita mevcut değil.';

  @override
  String get statusFailed => 'Arızalı';

  @override
  String get statusNotProtected => 'Korunmuyor';

  @override
  String get statusExposed => 'Maruz';

  @override
  String get statusConnectionFailed => 'Bağlantı başarısız oldu.';

  @override
  String get statusSelectedNotConnected => 'Seçili, bağlı değil';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'BelNet\'i yeniden bağlayarak $n etki alanını etkinleştirin.';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Temel yerleşik liste ($n etki alanı) · tam listeler çevrimiçi olduğunuzda indirilir · tekrar denemek için dokunun · son güncelleme başarısız oldu';
  }

  @override
  String get analyticsNoLogs => 'Henüz kayıt yok.';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Cihaz dili ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Gizlilik ve Koruma';

  @override
  String settingsBlockedThisSession(String count) {
    return 'Bu oturumda $count engellendi';
  }

  @override
  String get settingsHops => 'Atlama';

  @override
  String get settingsHopsLiveSeePaths => 'Canlı · masternode yollarınızı görün';

  @override
  String get settingsHopsLiveBuilding => 'Canlı · yollar oluşturuluyor';

  @override
  String get settingsHopsDescription => 'Trafiğinizin geçtiği masternode\'lar';

  @override
  String settingsShareMessage(String url) {
    return 'Merhaba, gizli bir şekilde gezinmek için BelNet kullanıyorum. Sen de dene! Buradan indir: $url';
  }

  @override
  String get languageUseDevice => 'Cihaz dilini kullan';

  @override
  String get languageNoMatch => 'Eşleşen dil yok';

  @override
  String get hopsLiveBadge => 'CANLI';

  @override
  String get hopsLive => 'Canlı';

  @override
  String get hopsSeePaths => 'Masternode yollarınızı görün';

  @override
  String get hopsPathsBeingBuilt => 'Yollar oluşturuluyor';

  @override
  String get hopsNotConnectedTitle => 'Bağlı değil';

  @override
  String get hopsNotConnectedText =>
      'Trafiğinizin geçtiği masternode\'ları görmek için bağlanın. Yollar, bağlanırken ve bağlıyken BelNet\'ten canlı olarak okunur.';

  @override
  String get hopsFindingMasternodes => 'Masternode\'lar aranıyor…';

  @override
  String get hopsReadingRoutes => 'Yollar okunuyor…';

  @override
  String get hopsRoutesUnavailable => 'Yollar kullanılamıyor';

  @override
  String get hopsNotReported =>
      'BelNet şu anda yollarını bildirmedi. Tekrar denemek için aşağı çekin.';

  @override
  String get hopsPathsAppear => 'BelNet yolları oluşturdukça burada görünür.';

  @override
  String get hopsTrafficUsesActive => 'Trafik Aktif yolu kullanıyor';

  @override
  String get hopsUpdatedJustNow => 'az önce güncellendi';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds sn önce güncellendi';
  }

  @override
  String get hopsPullToRefresh => 'yenilemek için çekin';

  @override
  String get hopsPathsBuilt => 'Oluşturulan yollar';

  @override
  String get hopsReady => 'Hazır';

  @override
  String get hopsHopsEach => 'Atlama Sayısı';

  @override
  String get hopsActive => 'Aktif';

  @override
  String get hopsStandby => 'Beklemede';

  @override
  String get hopsBuilding => 'Oluşturuluyor';

  @override
  String hopsPath(int index) {
    return 'Yol $index';
  }

  @override
  String get hopsYourDevice => 'Cihazınız';

  @override
  String get hopsTrafficEnters => 'Trafik tünele burada girer';

  @override
  String get hopsAddressNotReported => 'Adres bildirilmedi';

  @override
  String hopsRelay(int number) {
    return 'Aktarıcı $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Çıkış düğümü · trafik internete burada ulaşır';

  @override
  String get hopsBelnetNetwork => 'BelNet ağı';

  @override
  String get hopsPathEndSubtitle =>
      'Yol sonu · çıkışa ve hizmetlere ulaşmak için kullanılır';

  @override
  String get adBlockerTurnOnToDownload =>
      'Filtre listelerini indirmek için Reklam Engelleyici\'yi açın.';

  @override
  String get adBlockerStatBlocked => 'Engellenen reklam\nve izleyiciler';

  @override
  String get adBlockerStatDomains => 'Filtre listelerindeki\nalan adları';

  @override
  String get adBlockerStatDataSaved => 'Bu oturumda\ntasarruf edilen veri';

  @override
  String get adBlockerFilterLists => 'Filtre listeleri';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filtre listeleri ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Güncellemeleri denetle';

  @override
  String get adBlockerListsInfo =>
      'Listeler bir kez indirilir ve her 24 saatte bir otomatik olarak güncellenir.';

  @override
  String get adBlockerBasicListFailed =>
      'Filtre listeleri indirilemedi · temel liste kullanılıyor · yeniden denemek için ⟳ simgesine dokunun';

  @override
  String get adBlockerBasicListWaiting =>
      'Filtre listeleri inene kadar temel liste kullanılıyor';

  @override
  String get adBlockerActiveProtecting => 'Etkin · bağlı uygulamalar korunuyor';

  @override
  String get adBlockerReconnectToApply =>
      'Etkinleştirmek için BelNet\'e yeniden bağlanın';

  @override
  String get adBlockerOnWhenConnected =>
      'Açık · BelNet bağlıyken uygulamaları korur';

  @override
  String get adBlockerSourceDownloading => 'İndiriliyor…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'İndiriliyor… %$percent';
  }

  @override
  String get adBlockerSourceWaiting => 'Bekliyor';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count alan adı';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return '$ago güncellendi';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'son güncelleme başarısız';

  @override
  String get adBlockerSourceFailed => 'İndirme başarısız · yeniden denenecek';

  @override
  String get adBlockerSourceNotDownloaded => 'Henüz indirilmedi';

  @override
  String get timeJustNow => 'az önce';

  @override
  String timeMinutesAgo(int n) {
    return '$n dk önce';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n sa önce';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n gün önce';
  }

  @override
  String get homeProtection => 'KORUMA';

  @override
  String protectionDisconnectFirst(String feature) {
    return '$feature özelliğini açmak veya kapatmak için lütfen BelNet bağlantısını kesin.';
  }

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get exitNodeLoadFailed => 'Çıkış düğümleri yüklenemedi';
}
