// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get welcomeTagline => 'VPN terdesentralisasi oleh Beldex';

  @override
  String get welcomeDescription =>
      'Trafik anda melompat melalui Beldex Masternodes, jadi tiada siapa yang dapat melihat ke mana anda pergi';

  @override
  String get welcomeNext => 'Seterusnya';

  @override
  String get homeConnect => 'Sambungkan';

  @override
  String get homeAddExitNode => 'Tambah nod keluar';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Menyambung';

  @override
  String get homeConnected => 'Bersambung';

  @override
  String get homeDisconnected => 'Terputus';

  @override
  String get homeUpload => 'Muat Naik';

  @override
  String get homeDownload => 'Muat turun';

  @override
  String get homeFetchingCountry => 'Mengambil negara…';

  @override
  String get homeDisconnectingEllipsis => 'Memutuskan sambungan…';

  @override
  String get homeYourLocation => 'Lokasi anda';

  @override
  String get homeLocation => 'Lokasi';

  @override
  String get homeVpnExitServer => 'Pelayan keluar VPN';

  @override
  String get homeConnectButton => 'SAMBUNGAN';

  @override
  String get homeConnectingButton => 'MENYAMBUNG';

  @override
  String get homeDisconnectButton => 'PUTUSKAN HUBUNGAN';

  @override
  String get homeDisconnectingButton => 'MEMUTUSKAN HUBUNGAN';

  @override
  String get homeSession => 'SESI';

  @override
  String get homeDownloadLabel => 'MUAT TURUN';

  @override
  String get homeUploadLabel => 'MUAT NAIK';

  @override
  String get changeNodeTitle => 'Tukar Nod';

  @override
  String get changeNodeBeldexNodes => 'Nod Beldex';

  @override
  String get changeNodeContributorNodes => 'Nod Penyumbang';

  @override
  String get changeNodeSwitched => 'Nod keluar berjaya ditukar';

  @override
  String get changeNodeSwitchTitle => 'Nod Tukar';

  @override
  String get changeNodeSwitchConfirm =>
      'Adakah anda ingin bertukar dengan nod yang dipilih?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Batal';

  @override
  String get addExitNodeTitle => 'Tambah nod keluar';

  @override
  String get addExitNodeExitNode => 'Nod keluar';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Nod keluar tidak boleh kosong';

  @override
  String get addExitNodeInvalid => 'Sila masukkan nod Keluar yang sah';

  @override
  String get addExitNodeInvalidDns => 'Sila masukkan DNS yang sah';

  @override
  String get analyticsTitle => 'Analitik';

  @override
  String get analyticsIpAddress => 'Alamat IP';

  @override
  String get analyticsMyIp => 'IP saya';

  @override
  String get analyticsVpnIp => 'IP VPN';

  @override
  String get analyticsDownload => 'Muat turun';

  @override
  String get analyticsUpload => 'Muat Naik';

  @override
  String get analyticsMinuteAgo => 'Seminit yang lalu';

  @override
  String get analyticsNow => 'Sekarang';

  @override
  String get analyticsLogs => 'Log';

  @override
  String get analyticsClear => 'Jelas';

  @override
  String get analyticsCopy => 'Salin';

  @override
  String get analyticsCopied => 'Disalin';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get settingsGeneral => 'Jeneral';

  @override
  String get settingsDarkTheme => 'Tema Gelap';

  @override
  String get settingsSplitTunneling => 'Terowong Berpecah';

  @override
  String get settingsOn => 'Hidup';

  @override
  String get settingsOff => 'Mati';

  @override
  String get splitTunnelingSearchApps => 'Cari aplikasi';

  @override
  String get splitTunnelingShowSystemApps => 'Tunjukkan Aplikasi Sistem';

  @override
  String get splitTunnelingIncludedApps => 'Aplikasi yang disertakan';

  @override
  String get splitTunnelingNoApps => 'Tiada Apl ditemui pada nama ini!';

  @override
  String get settingsAutoConnect => 'Sambung automatik';

  @override
  String get settingsAdBlocker => 'Penyekat Iklan';

  @override
  String get adBlockerDescription =>
      'Sekat iklan dan domain penjejakan yang diketahui merentasi aplikasi yang disambungkan melalui BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Sila putuskan sambungan BelNet untuk menghidupkan atau mematikan Penyekat Iklan.';

  @override
  String get adBlockerChangeFailed =>
      'Tidak dapat menukar tetapan Penyekat Iklan. Sila cuba lagi.';

  @override
  String get adBlockerPrivateDnsOn =>
      'DNS Peribadi Android dihidupkan: matikan dalam tetapan Android supaya iklan boleh disekat';

  @override
  String get adBlockerDownloadingLists => 'Memuat turun senarai penapis…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Senarai terbina dalam asas ($domains) · muat turun senarai penuh semasa dalam talian · ketik untuk mencuba semula';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Aktif · $blocked disekat · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Sambungkan semula BelNet untuk mengaktifkan · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Berkenaan apabila BelNet disambungkan · dikemas kini, gagal';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Lumpuhkan Sekat perisian hasad untuk mendayakan Penyekat Iklan';

  @override
  String get adBlockerAdsTrackers => 'iklan & penjejak';

  @override
  String get settingsBlockMalware => 'Sekat perisian hasad';

  @override
  String get settingsBlockMalwareDescription =>
      'Sekat laman web berniat jahat dan dewasa untuk aplikasi yang disambungkan melalui BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Sila putuskan sambungan BelNet untuk menghidupkan atau mematikan Sekat perisian hasad.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Tidak dapat menukar tetapan Sekat perisian hasad. Sila cuba lagi.';

  @override
  String get blockMalwareSitesLabel =>
      'laman web berniat jahat & pancingan data';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Lumpuhkan Penyekat Iklan untuk mendayakan Sekat perisian hasad';

  @override
  String get languageAppLanguage => 'Bahasa aplikasi';

  @override
  String get languageChoose => 'Pilih bahasa';

  @override
  String get languageSearchHint => 'Cari bahasa';

  @override
  String get settingsInvitePeople => 'Jemput orang';

  @override
  String get settingsReportIssue => 'Laporkan Isu';

  @override
  String get settingsAboutApp => 'Perihal Aplikasi';

  @override
  String get settingsAbout => 'Mengenai';

  @override
  String get aboutHeader => 'TENTANG BELNET';

  @override
  String get aboutBody =>
      'Perihal BelNet\n\nBelNet ialah perkhidmatan VPN terpencar yang dibina di atas Rangkaian Beldex. BelNet dVPN menggunakan nod induk Beldex untuk menghalakan sambungan anda.\n\nProtokol penghalaan onion yang unik digunakan untuk menyulitkan dan menghalakan data anda.\n\nApakah nod keluar?\n\nNod keluar pada rangkaian Beldex membantu anda melayari internet tanpa mendedahkan alamat IP anda. Ia juga menyembunyikan lokasi geografi anda.\n\nBelNet mempunyai beberapa kegunaan dan antaranya yang paling penting ialah,\n\nMenyahsekat kandungan: Laman web tertentu mungkin disekat di rantau anda. BelNet boleh digunakan untuk menyahsekat laman web ini. Contohnya, platform penstriman mungkin dihadkan di rantau anda. Dengan BelNet, anda boleh menyahsekat laman web ini, membayar untuk perkhidmatan penstriman dan menikmati menonton kandungan yang anda sukai!\n\nMenyembunyikan IP & Lokasi anda: Laman web yang anda lawati hanya melihat alamat IP nod keluar sementara IP anda kekal tersembunyi. Ia juga tersembunyi daripada Penyedia Perkhidmatan Internet (ISP) anda, pengendali rangkaian mudah alih dan juga pengawal selia yang mengintip. Aktiviti dalam talian anda kekal tanpa nama!\n\nKeselamatan: Anda dilindungi daripada penggodam dan pelaku jahat yang cuba mencuri maklumat anda. Memandangkan semua data tentang anda kekal sulit semasa anda melayari, terdapat peluang yang sangat kecil untuk pelaku jahat mencuri maklumat peribadi dan sulit anda.\n\nMelindungi identiti anda: Menyembunyikan IP anda juga melindungi identiti anda dalam talian. Sejarah pelayaran, sejarah pembelian dan sebarang maklumat kewangan anda hanya tersedia untuk anda. Ini bermakna, tiada lagi kuki, penjejak dan iklan berkaitan yang mengejar anda di mana sahaja anda pergi.\n\nAdakah BelNet menyekat iklan?\n\nBelNet dVPN termasuk penyekat iklan pilihan. Apabila anda menghidupkannya, ia menyekat iklan semasa anda melayari menggunakan BelNet.\n\nBelNet juga menyembunyikan alamat IP anda, jadi sejarah pelayaran anda kekal sulit daripada tapak yang anda lawati dan daripada pihak ketiga. Jika penyekat iklan dimatikan, anda mungkin masih melihat iklan, tetapi ia tidak akan berdasarkan sejarah pelayaran anda.\n\nDi manakah nod keluar semasa berada?\n\nPada masa ini terdapat tiga nod keluar aktif yang diselenggara oleh yayasan Beldex. Mereka terletak di Belanda (2) dan Perancis (1).\n\nBolehkah anda menyediakan nod keluar?\n\nYa, sesiapa sahaja boleh menyediakan nod keluar. Semak laman web BelNet untuk dokumentasi lengkap tentang cara menyediakan nod keluar.\n\nAnda juga boleh menemui panduan persediaan di bawah dokumen Beldex.\n\nPenyumbang nod keluar akan diberi ganjaran dan nod mereka akan ditambah ke aplikasi BelNet. Untuk menambah nod keluar anda ke aplikasi BelNet, hubungi outreach@beldex.io.\n\nApakah Aplikasi MN?\n\nAplikasi MN ialah aplikasi terpencar yang dihoskan di BelNet.\n\nAplikasi MN ialah aplikasi yang berfokus pada kerahsiaan dan tidak mengumpul atau mendedahkan sebarang maklumat peribadi tentang pengguna.\n\nIa hanya boleh diakses dengan menyambung ke BelNet.\n\nDi bawah ialah contoh Aplikasi MNA yang boleh anda akses dengan mendayakan BelNet:\n\nhttp://explorer.bdx/\n\nApakah Nama BNS?\n\nBNS bermaksud Perkhidmatan Nama Beldex. Nama BNS ialah nama domain yang boleh dibaca oleh manusia di BelNet. BNS ialah perkhidmatan nama domain yang bebas penapisan, terpencar dan tidak dapat dihentikan.\n\nIa mempunyai banyak utiliti. Contohnya, nama BNS boleh dipetakan ke Aplikasi MN untuk menjadikannya mudah dibaca dan ditemui.\n\nPasukan Beldex sedang mengkaji kemungkinan pemetaan nama BNS kepada ID BChat dan alamat dompet anda supaya anda boleh menghantar dan menerima mesej serta BDX dengan nama BNS anda.\n\nNama BNS berakhir dengan domain peringkat atas .bdx\n\nContoh: namaanda.bdx\n\nKredit: BelNet menggunakan beberapa protokol yang direka oleh projek sumber terbuka Tor, I2P dan Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Tidak dapat memuat turun bootstrap rangkaian - semak sambungan anda';

  @override
  String get toastConnectFailed =>
      'Tidak dapat mewujudkan sambungan Belnet. Sila cuba lagi.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Nod Keluar tidak sah atau tidak dapat dicapai. Beralih kepada Nod Keluar lalai';

  @override
  String get toastSwitchingDefault => 'Beralih kepada Nod Keluar lalai';

  @override
  String get toastExitUnreachableReconnecting =>
      'Nod keluar tidak dapat dihubungi, menyambung semula...';

  @override
  String get toastUnprecedentedTraffic =>
      'Trafik yang belum pernah berlaku sebelum ini dengan nod Keluar. Sila tukar nod keluar dan cuba semula';

  @override
  String get toastExitSwitchUnverified =>
      'Tidak dapat mengesahkan suis nod keluar';

  @override
  String get toastNoInternet =>
      'Tiada Internet. Pastikan WiFi/Data Mudah Alih dihidupkan';

  @override
  String get toastDisconnectToSelect =>
      'Sila putuskan sambungan nod semasa untuk memilih nod baharu';

  @override
  String get toastNodeAlreadySelected =>
      'Nod ini telah dipilih. Sila pilih satu lagi daripada senarai';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Sila putuskan sambungan nod semasa untuk mengubah suai tetapan terowong berpecah.';

  @override
  String get toastPrivateDnsProvider =>
      'DNS Persendirian Android ditetapkan kepada pembekal: matikan ia dalam tetapan Android agar penyekatan iklan berfungsi.';

  @override
  String get toastAdBlockerReconnect =>
      'Penyekat Iklan dihidupkan. Sambungkan semula BelNet untuk mula menyekat iklan.';

  @override
  String get toastCheckingLists => 'Menyemak senarai penapis untuk kemas kini…';

  @override
  String get toastLogsCleared => 'Log telah dibersihkan!';

  @override
  String get toastCopied => 'Disalin ke papan keratan!';

  @override
  String get toastInvalidExitNode => 'Sila masukkan Nod Keluar yang sah';

  @override
  String get errorNoInternetTitle => 'Tiada sambungan internet';

  @override
  String get errorNoInternetMessage =>
      'Anda tidak bersambung ke internet. Pastikan WiFi/Data Mudah Alih dihidupkan.';

  @override
  String get errorBootstrapDownload =>
      'Bootstrap rangkaian tidak dapat dimuat turun';

  @override
  String get errorExitTunnelNotReady => 'Terowong keluar belum siap';

  @override
  String get errorServiceNotStarted =>
      'Perkhidmatan BelNet tidak dapat dimulakan';

  @override
  String get errorCouldNotConnect => 'Tidak dapat menyambung';

  @override
  String mapIpVisible(String ip) {
    return 'IP $ip anda kelihatan';
  }

  @override
  String get mapIpAddressVisible => 'Alamat IP anda kelihatan';

  @override
  String get mapLocationUnavailable => 'Lokasi tidak tersedia';

  @override
  String get mapUnavailable => 'Peta tidak tersedia';

  @override
  String get statusFailed => 'Gagal';

  @override
  String get statusNotProtected => 'Tidak dilindungi';

  @override
  String get statusExposed => 'Terdedah';

  @override
  String get statusConnectionFailed => 'Sambungan gagal';

  @override
  String get statusSelectedNotConnected => 'Dipilih, tidak disambungkan';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Sambungkan semula BelNet untuk mengaktifkan· $n domain';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Senarai terbina dalam asas ($n domain)· senarai penuh muat turun semasa dalam talian· ketik untuk mencuba semula· kemas kini terakhir gagal';
  }

  @override
  String get analyticsNoLogs => 'Tiada log lagi';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Bahasa peranti ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privasi & Perlindungan';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count disekat dalam sesi ini';
  }

  @override
  String get settingsHops => 'Hop';

  @override
  String get settingsHopsLiveSeePaths =>
      'Langsung · lihat laluan masternode anda';

  @override
  String get settingsHopsLiveBuilding => 'Langsung · laluan sedang dibina';

  @override
  String get settingsHopsDescription => 'Masternode yang dilalui trafik anda';

  @override
  String settingsShareMessage(String url) {
    return 'Hai, saya menggunakan BelNet untuk melayari secara sulit. Cubalah sendiri! Muat turun di $url';
  }

  @override
  String get languageUseDevice => 'Guna bahasa peranti';

  @override
  String get languageNoMatch => 'Tiada bahasa yang sepadan';

  @override
  String get hopsLiveBadge => 'LANGSUNG';

  @override
  String get hopsLive => 'Langsung';

  @override
  String get hopsSeePaths => 'Lihat laluan masternode anda';

  @override
  String get hopsPathsBeingBuilt => 'Laluan sedang dibina';

  @override
  String get hopsNotConnectedTitle => 'Tidak bersambung';

  @override
  String get hopsNotConnectedText =>
      'Sambung untuk melihat masternode yang dilalui trafik anda. Laluan dibaca secara langsung daripada BelNet semasa menyambung dan semasa bersambung.';

  @override
  String get hopsFindingMasternodes => 'Mencari masternode…';

  @override
  String get hopsReadingRoutes => 'Membaca laluan…';

  @override
  String get hopsRoutesUnavailable => 'Laluan tidak tersedia';

  @override
  String get hopsNotReported =>
      'BelNet tidak melaporkan laluannya sebentar tadi. Tarik ke bawah untuk mencuba lagi.';

  @override
  String get hopsPathsAppear =>
      'Laluan dipaparkan di sini apabila BelNet membinanya.';

  @override
  String get hopsTrafficUsesActive => 'Trafik menggunakan laluan Aktif';

  @override
  String get hopsUpdatedJustNow => 'baru dikemas kini';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'dikemas kini $seconds saat lalu';
  }

  @override
  String get hopsPullToRefresh => 'tarik untuk muat semula';

  @override
  String get hopsPathsBuilt => 'Laluan dibina';

  @override
  String get hopsReady => 'Sedia';

  @override
  String get hopsHopsEach => 'Hop setiap laluan';

  @override
  String get hopsActive => 'Aktif';

  @override
  String get hopsStandby => 'Siap sedia';

  @override
  String get hopsBuilding => 'Sedang dibina';

  @override
  String hopsPath(int index) {
    return 'Laluan $index';
  }

  @override
  String get hopsYourDevice => 'Peranti anda';

  @override
  String get hopsTrafficEnters => 'Trafik memasuki terowong di sini';

  @override
  String get hopsAddressNotReported => 'Alamat tidak dilaporkan';

  @override
  String hopsRelay(int number) {
    return 'Geganti $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nod keluar · trafik sampai ke internet di sini';

  @override
  String get hopsBelnetNetwork => 'Rangkaian BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Hujung laluan · digunakan untuk sampai ke nod keluar dan perkhidmatan';

  @override
  String get adBlockerTurnOnToDownload =>
      'Hidupkan Penyekat Iklan untuk memuat turun senarai penapisnya.';

  @override
  String get adBlockerStatBlocked => 'Iklan & penjejak\ndisekat';

  @override
  String get adBlockerStatDomains => 'Domain dalam\nsenarai penapis';

  @override
  String get adBlockerStatDataSaved => 'Data dijimatkan\nsesi ini';

  @override
  String get adBlockerFilterLists => 'Senarai penapis';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Senarai penapis ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Semak kemas kini';

  @override
  String get adBlockerListsInfo =>
      'Senarai dimuat turun sekali dan dikemas kini secara automatik setiap 24 jam.';

  @override
  String get adBlockerBasicListFailed =>
      'Tidak dapat memuat turun senarai penapis · menggunakan senarai asas · ketik ⟳ untuk mencuba semula';

  @override
  String get adBlockerBasicListWaiting =>
      'Menggunakan senarai asas sehingga senarai penapis dimuat turun';

  @override
  String get adBlockerActiveProtecting =>
      'Aktif · melindungi apl yang bersambung';

  @override
  String get adBlockerReconnectToApply =>
      'Sambung semula BelNet untuk mengaktifkan';

  @override
  String get adBlockerOnWhenConnected =>
      'Hidup · melindungi apl apabila BelNet bersambung';

  @override
  String get adBlockerSourceDownloading => 'Memuat turun…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Memuat turun… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Menunggu';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domain';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'dikemas kini $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'kemas kini terakhir gagal';

  @override
  String get adBlockerSourceFailed => 'Muat turun gagal · akan dicuba semula';

  @override
  String get adBlockerSourceNotDownloaded => 'Belum dimuat turun';

  @override
  String get timeJustNow => 'sebentar tadi';

  @override
  String timeMinutesAgo(int n) {
    return '$n min lalu';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n jam lalu';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n hari lalu';
  }

  @override
  String get homeProtection => 'PERLINDUNGAN';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Sila putuskan sambungan BelNet untuk menghidupkan atau mematikan $feature.';
  }

  @override
  String get commonRetry => 'Cuba semula';

  @override
  String get exitNodeLoadFailed => 'Tidak dapat memuatkan nod keluar';
}
