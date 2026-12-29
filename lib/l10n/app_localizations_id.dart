// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get welcomeTagline => 'VPN Terdesentralisasi oleh Beldex';

  @override
  String get welcomeDescription =>
      'Lalu lintas Anda melewati Masternode Beldex, sehingga tidak ada yang bisa melihat ke mana Anda pergi.';

  @override
  String get welcomeNext => 'Berikutnya';

  @override
  String get homeConnect => 'Hubungkan';

  @override
  String get homeAddExitNode => 'Tambahkan node keluar';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Menghubungkan';

  @override
  String get homeConnected => 'Terhubung';

  @override
  String get homeDisconnected => 'Terputus';

  @override
  String get homeUpload => 'Mengunggah';

  @override
  String get homeDownload => 'Unduh';

  @override
  String get homeFetchingCountry => 'Negara yang menarik…';

  @override
  String get homeDisconnectingEllipsis => 'Memutuskan sambungan…';

  @override
  String get homeYourLocation => 'Lokasi Anda';

  @override
  String get homeLocation => 'Lokasi';

  @override
  String get homeVpnExitServer => 'Server keluar VPN';

  @override
  String get homeConnectButton => 'HUBUNGKAN';

  @override
  String get homeConnectingButton => 'MENGHUBUNGKAN';

  @override
  String get homeDisconnectButton => 'PUTUSKAN KONEKSI';

  @override
  String get homeDisconnectingButton => 'MEMUTUSKAN SAMBUNGAN';

  @override
  String get homeSession => 'Sesi';

  @override
  String get homeDownloadLabel => 'UNDUH';

  @override
  String get homeUploadLabel => 'MENGUNGGAH';

  @override
  String get changeNodeTitle => 'Ubah Node';

  @override
  String get changeNodeBeldexNodes => 'Simpul Beldex';

  @override
  String get changeNodeContributorNodes => 'Node Kontributor';

  @override
  String get changeNodeSwitched => 'Node keluar berhasil dialihkan.';

  @override
  String get changeNodeSwitchTitle => 'Node Sakelar';

  @override
  String get changeNodeSwitchConfirm =>
      'Apakah Anda ingin beralih dengan node yang dipilih?';

  @override
  String get commonOk => 'OKE';

  @override
  String get commonCancel => 'Membatalkan';

  @override
  String get addExitNodeTitle => 'Tambahkan node keluar';

  @override
  String get addExitNodeExitNode => 'Node keluar';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Node keluar tidak boleh kosong.';

  @override
  String get addExitNodeInvalid => 'Silakan masukkan node Keluar yang valid';

  @override
  String get addExitNodeInvalidDns => 'Silakan masukkan DNS yang valid';

  @override
  String get analyticsTitle => 'Analisis';

  @override
  String get analyticsIpAddress => 'Alamat IP';

  @override
  String get analyticsMyIp => 'IP saya';

  @override
  String get analyticsVpnIp => 'IP VPN';

  @override
  String get analyticsDownload => 'Unduh';

  @override
  String get analyticsUpload => 'Mengunggah';

  @override
  String get analyticsMinuteAgo => 'Semenit yang lalu';

  @override
  String get analyticsNow => 'Sekarang';

  @override
  String get analyticsLogs => 'Log';

  @override
  String get analyticsClear => 'Jernih';

  @override
  String get analyticsCopy => 'Salin';

  @override
  String get analyticsCopied => 'Disalin';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsGeneral => 'Umum';

  @override
  String get settingsDarkTheme => 'Tema Gelap';

  @override
  String get settingsSplitTunneling => 'Terowongan Terpisah';

  @override
  String get settingsOn => 'Aktif';

  @override
  String get settingsOff => 'Nonaktif';

  @override
  String get splitTunnelingSearchApps => 'Cari aplikasi';

  @override
  String get splitTunnelingShowSystemApps => 'Tampilkan Aplikasi Sistem';

  @override
  String get splitTunnelingIncludedApps => 'Aplikasi yang disertakan';

  @override
  String get splitTunnelingNoApps =>
      'Tidak ada aplikasi yang ditemukan dengan nama ini!';

  @override
  String get settingsAutoConnect => 'Terhubung secara otomatis';

  @override
  String get settingsAdBlocker => 'Pemblokir Iklan';

  @override
  String get adBlockerDescription =>
      'Blokir iklan dan domain pelacakan yang dikenal di seluruh aplikasi yang terhubung melalui BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Silakan putuskan koneksi BelNet untuk mengaktifkan atau menonaktifkan pemblokir iklan.';

  @override
  String get adBlockerChangeFailed =>
      'Pengaturan pemblokir iklan tidak dapat diubah. Silakan coba lagi.';

  @override
  String get adBlockerPrivateDnsOn =>
      'DNS Pribadi Android aktif: matikan di pengaturan Android agar iklan dapat diblokir.';

  @override
  String get adBlockerDownloadingLists => 'Mengunduh daftar filter…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Daftar bawaan dasar ($domains) · daftar lengkap diunduh saat online · ketuk untuk mencoba lagi';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktif · $blocked diblokir · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Hubungkan kembali BelNet untuk mengaktifkan · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Berlaku saat BelNet terhubung · diperbarui, gagal';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Nonaktifkan pemblokiran malware untuk mengaktifkan Pemblokir Iklan';

  @override
  String get adBlockerAdsTrackers => 'iklan & pelacak';

  @override
  String get settingsBlockMalware => 'Blokir malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Blokir situs web berbahaya dan konten dewasa untuk aplikasi yang terhubung melalui BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Silakan putuskan sambungan BelNet untuk mengaktifkan atau menonaktifkan pemblokiran malware.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Pengaturan blokir malware tidak dapat diubah. Silakan coba lagi.';

  @override
  String get blockMalwareSitesLabel => 'situs berbahaya & phishing';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Nonaktifkan pemblokir iklan untuk mengaktifkan pemblokiran malware.';

  @override
  String get languageAppLanguage => 'Bahasa aplikasi';

  @override
  String get languageChoose => 'Pilih bahasa';

  @override
  String get languageSearchHint => 'Bahasa pencarian';

  @override
  String get settingsInvitePeople => 'Undang orang-orang';

  @override
  String get settingsReportIssue => 'Laporkan Masalah';

  @override
  String get settingsAboutApp => 'Tentang Aplikasi';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get aboutHeader => 'TENTANG BELNET';

  @override
  String get aboutBody =>
      'Tentang BelNet\n\nBelNet adalah layanan VPN terdesentralisasi yang dibangun di atas Jaringan Beldex. dVPN BelNet menggunakan masternode Beldex untuk mengarahkan koneksi Anda.\n\nProtokol routing onion yang unik digunakan untuk mengenkripsi dan mengarahkan data Anda.\n\nApa itu exit node?\nExit node di jaringan Beldex membantu Anda menjelajahi internet tanpa mengekspos alamat IP Anda. Mereka juga menyembunyikan lokasi geografis Anda.\n\nBelNet memiliki beberapa kegunaan dan yang utama di antaranya adalah:\n\nMembuka blokir konten: Situs web tertentu mungkin diblokir di wilayah Anda. BelNet dapat digunakan untuk membuka blokir situs web ini. Misalnya, platform streaming mungkin dibatasi di wilayah Anda. Dengan BelNet, Anda dapat membuka blokir situs web ini, membayar layanan streaming, dan menikmati menonton konten yang Anda sukai!\n\nMenyembunyikan IP & Lokasi Anda: Situs web yang Anda kunjungi hanya melihat alamat IP exit node sementara IP Anda tetap tersembunyi. Ini juga disembunyikan dari Penyedia Layanan Internet (ISP) Anda, operator jaringan seluler, dan bahkan regulator yang ingin tahu. Aktivitas online Anda tetap benar-benar anonim!\n\nKeamanan: Anda terlindungi dari peretas dan pelaku jahat yang mencoba mencuri informasi Anda. Karena semua data tentang Anda tetap rahasia saat Anda menjelajahi internet, peluang bagi pelaku jahat untuk mencuri informasi pribadi dan rahasia Anda sangat kecil.\n\nMelindungi identitas Anda: Menyamarkan IP Anda juga melindungi identitas Anda secara online. Riwayat penelusuran, riwayat pembelian, dan informasi keuangan apa pun hanya tersedia untuk Anda. Itu berarti, tidak ada lagi cookie, pelacak, dan iklan relevan yang mengejar Anda ke mana pun Anda pergi.\n\nApakah BelNet memblokir iklan?\n\nBelNet dVPN menyertakan pemblokir iklan opsional. Saat Anda mengaktifkannya, ia memblokir iklan saat Anda menjelajahi internet menggunakan BelNet.\n\nBelNet juga menyembunyikan alamat IP Anda, sehingga riwayat penelusuran Anda tetap pribadi dari situs yang Anda kunjungi dan dari pihak ketiga. Jika pemblokir iklan dimatikan, Anda mungkin masih melihat iklan, tetapi iklan tersebut tidak akan berdasarkan riwayat penelusuran Anda.\n\nDi mana node keluar saat ini berada?\n\nSaat ini ada tiga node keluar aktif yang dikelola oleh yayasan Beldex. Mereka berlokasi di Belanda (2) dan Prancis (1).\n\nBisakah Anda membuat node keluar?\n\nYa, siapa pun dapat membuat node keluar. Periksa situs web BelNet untuk dokumentasi lengkap tentang cara membuat node keluar.\n\nAnda juga dapat menemukan panduan pengaturan di bawah dokumentasi Beldex.\n\nKontributor node keluar akan diberi imbalan dan node mereka akan ditambahkan ke aplikasi BelNet. Untuk menambahkan node keluar Anda ke aplikasi BelNet, hubungi outreach@beldex.io.\n\nApa itu Aplikasi MN?\n\nAplikasi MN adalah aplikasi terdesentralisasi yang dihosting di BelNet.\n\nAplikasi MN adalah aplikasi yang berfokus pada kerahasiaan dan tidak mengumpulkan atau mengungkapkan informasi pribadi apa pun tentang pengguna.\n\nAplikasi ini hanya dapat diakses dengan terhubung ke BelNet.\n\nBerikut adalah contoh Aplikasi MN yang dapat Anda akses dengan mengaktifkan BelNet:\nhttp://explorer.bdx/\n\nApa itu Nama BNS?\nBNS adalah singkatan dari Beldex Name Service. Nama BNS adalah nama domain yang mudah dibaca manusia di BelNet. BNS adalah layanan nama domain yang bebas sensor, terdesentralisasi, dan tak terhentikan.\n\nBNS memiliki banyak kegunaan. Misalnya, nama BNS dapat dipetakan ke Aplikasi MN agar mudah dibaca dan ditemukan.\n\nTim Beldex sedang meneliti kemungkinan memetakan nama BNS ke ID BChat dan alamat dompet Anda sehingga Anda dapat mengirim dan menerima pesan serta BDX dengan nama BNS Anda.\n\nNama BNS diakhiri dengan domain tingkat atas .bdx\n\nContoh: namaanda.bdx\n\nKredit: BelNet menggunakan beberapa protokol yang dirancang oleh proyek sumber terbuka Tor, I2P, dan Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Tidak dapat mengunduh bootstrap jaringan - periksa koneksi Anda.';

  @override
  String get toastConnectFailed =>
      'Koneksi Belnet tidak dapat dibuat. Silakan coba lagi.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Node Keluar tidak valid atau tidak dapat dijangkau. Beralih ke Node Keluar default.';

  @override
  String get toastSwitchingDefault => 'Beralih ke Node Keluar default';

  @override
  String get toastExitUnreachableReconnecting =>
      'Node keluar tidak dapat dijangkau, sedang menyambungkan kembali...';

  @override
  String get toastUnprecedentedTraffic =>
      'Terjadi lonjakan lalu lintas yang belum pernah terjadi sebelumnya pada node keluar. Harap ubah node keluar dan coba lagi.';

  @override
  String get toastExitSwitchUnverified =>
      'Tidak dapat memverifikasi peralihan node keluar.';

  @override
  String get toastNoInternet =>
      'Tidak ada internet. Pastikan WiFi/data seluler aktif.';

  @override
  String get toastDisconnectToSelect =>
      'Silakan putuskan sambungan node saat ini untuk memilih node baru.';

  @override
  String get toastNodeAlreadySelected =>
      'Node ini sudah terpilih. Silakan pilih node lain dari daftar.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Harap putuskan koneksi node saat ini untuk mengubah pengaturan split tunneling.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS diatur ke penyedia tertentu: matikan di pengaturan Android agar pemblokiran iklan berfungsi.';

  @override
  String get toastAdBlockerReconnect =>
      'Pemblokir iklan aktif. Sambungkan kembali BelNet untuk mulai memblokir iklan.';

  @override
  String get toastCheckingLists => 'Memeriksa daftar filter untuk pembaruan…';

  @override
  String get toastLogsCleared => 'Log sudah dibersihkan!';

  @override
  String get toastCopied => 'Disalin ke papan klip!';

  @override
  String get toastInvalidExitNode => 'Silakan masukkan Node Keluar yang valid.';

  @override
  String get errorNoInternetTitle => 'Tidak ada koneksi internet';

  @override
  String get errorNoInternetMessage =>
      'Anda tidak terhubung ke internet. Pastikan WiFi/data seluler Anda aktif.';

  @override
  String get errorBootstrapDownload =>
      'Bootstrap jaringan tidak dapat diunduh.';

  @override
  String get errorExitTunnelNotReady => 'Terowongan keluar belum siap.';

  @override
  String get errorServiceNotStarted => 'Layanan BelNet tidak dapat dimulai.';

  @override
  String get errorCouldNotConnect => 'Tidak dapat terhubung';

  @override
  String mapIpVisible(String ip) {
    return 'Alamat IP Anda $ip terlihat';
  }

  @override
  String get mapIpAddressVisible => 'Alamat IP Anda terlihat.';

  @override
  String get mapLocationUnavailable => 'Lokasi tidak tersedia';

  @override
  String get mapUnavailable => 'Peta tidak tersedia';

  @override
  String get statusFailed => 'Gagal';

  @override
  String get statusNotProtected => 'Tidak terlindungi';

  @override
  String get statusExposed => 'Terpapar';

  @override
  String get statusConnectionFailed => 'Koneksi gagal';

  @override
  String get statusSelectedNotConnected => 'Terpilih, tidak terhubung';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Hubungkan kembali BelNet untuk mengaktifkan domain $n';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Daftar bawaan dasar ($n domain)· daftar lengkap diunduh saat online· ketuk untuk mencoba lagi· pembaruan terakhir gagal';
  }

  @override
  String get analyticsNoLogs => 'Belum ada log';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Bahasa perangkat ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privasi & Perlindungan';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count diblokir sesi ini';
  }

  @override
  String get settingsHops => 'Hop';

  @override
  String get settingsHopsLiveSeePaths =>
      'Langsung · lihat jalur masternode Anda';

  @override
  String get settingsHopsLiveBuilding => 'Langsung · jalur sedang dibuat';

  @override
  String get settingsHopsDescription =>
      'Masternode yang dilalui lalu lintas Anda';

  @override
  String settingsShareMessage(String url) {
    return 'Hai, saya menggunakan BelNet untuk menjelajah secara rahasia. Coba sendiri! Unduh di $url';
  }

  @override
  String get languageUseDevice => 'Gunakan bahasa perangkat';

  @override
  String get languageNoMatch => 'Tidak ada bahasa yang cocok';

  @override
  String get hopsLiveBadge => 'LANGSUNG';

  @override
  String get hopsLive => 'Langsung';

  @override
  String get hopsSeePaths => 'Lihat jalur masternode Anda';

  @override
  String get hopsPathsBeingBuilt => 'Jalur sedang dibuat';

  @override
  String get hopsNotConnectedTitle => 'Tidak terhubung';

  @override
  String get hopsNotConnectedText =>
      'Hubungkan untuk melihat masternode yang dilalui lalu lintas Anda. Jalur dibaca langsung dari BelNet saat menghubungkan dan saat terhubung.';

  @override
  String get hopsFindingMasternodes => 'Mencari masternode…';

  @override
  String get hopsReadingRoutes => 'Membaca jalur…';

  @override
  String get hopsRoutesUnavailable => 'Jalur tidak tersedia';

  @override
  String get hopsNotReported =>
      'BelNet tidak melaporkan jalurnya barusan. Tarik ke bawah untuk mencoba lagi.';

  @override
  String get hopsPathsAppear => 'Jalur muncul di sini saat BelNet membuatnya.';

  @override
  String get hopsTrafficUsesActive => 'Lalu lintas menggunakan jalur Aktif';

  @override
  String get hopsUpdatedJustNow => 'baru saja diperbarui';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'diperbarui $seconds dtk lalu';
  }

  @override
  String get hopsPullToRefresh => 'tarik untuk menyegarkan';

  @override
  String get hopsPathsBuilt => 'Jalur dibuat';

  @override
  String get hopsReady => 'Siap';

  @override
  String get hopsHopsEach => 'Hop per jalur';

  @override
  String get hopsActive => 'Aktif';

  @override
  String get hopsStandby => 'Siaga';

  @override
  String get hopsBuilding => 'Sedang dibuat';

  @override
  String hopsPath(int index) {
    return 'Jalur $index';
  }

  @override
  String get hopsYourDevice => 'Perangkat Anda';

  @override
  String get hopsTrafficEnters => 'Lalu lintas masuk ke terowongan di sini';

  @override
  String get hopsAddressNotReported => 'Alamat tidak dilaporkan';

  @override
  String hopsRelay(int number) {
    return 'Relai $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Node keluar · lalu lintas mencapai internet di sini';

  @override
  String get hopsBelnetNetwork => 'Jaringan BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Ujung jalur · digunakan untuk mencapai node keluar dan layanan';

  @override
  String get adBlockerTurnOnToDownload =>
      'Aktifkan Pemblokir Iklan untuk mengunduh daftar filternya.';

  @override
  String get adBlockerStatBlocked => 'Iklan & pelacak\ndiblokir';

  @override
  String get adBlockerStatDomains => 'Domain dalam\ndaftar filter';

  @override
  String get adBlockerStatDataSaved => 'Data dihemat\nsesi ini';

  @override
  String get adBlockerFilterLists => 'Daftar filter';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Daftar filter ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Periksa pembaruan';

  @override
  String get adBlockerListsInfo =>
      'Daftar diunduh sekali dan diperbarui otomatis setiap 24 jam.';

  @override
  String get adBlockerBasicListFailed =>
      'Tidak dapat mengunduh daftar filter · menggunakan daftar dasar · ketuk ⟳ untuk mencoba lagi';

  @override
  String get adBlockerBasicListWaiting =>
      'Menggunakan daftar dasar hingga daftar filter selesai diunduh';

  @override
  String get adBlockerActiveProtecting =>
      'Aktif · melindungi aplikasi yang terhubung';

  @override
  String get adBlockerReconnectToApply =>
      'Hubungkan ulang BelNet untuk mengaktifkan';

  @override
  String get adBlockerOnWhenConnected =>
      'Aktif · melindungi aplikasi saat BelNet terhubung';

  @override
  String get adBlockerSourceDownloading => 'Mengunduh…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Mengunduh… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Menunggu';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domain';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'diperbarui $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'pembaruan terakhir gagal';

  @override
  String get adBlockerSourceFailed => 'Unduhan gagal · akan dicoba lagi';

  @override
  String get adBlockerSourceNotDownloaded => 'Belum diunduh';

  @override
  String get timeJustNow => 'baru saja';

  @override
  String timeMinutesAgo(int n) {
    return '$n mnt lalu';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n jam lalu';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n hr lalu';
  }

  @override
  String get homeProtection => 'PERLINDUNGAN';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Harap putuskan BelNet untuk mengaktifkan atau menonaktifkan $feature.';
  }

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get exitNodeLoadFailed => 'Tidak dapat memuat node keluar';
}
