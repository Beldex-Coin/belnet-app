// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get welcomeTagline => 'VPN phi tập trung của Beldex';

  @override
  String get welcomeDescription =>
      'Lưu lượng truy cập của bạn sẽ đi qua các Beldex Masternode, vì vậy không ai có thể biết bạn đang truy cập vào đâu.';

  @override
  String get welcomeNext => 'Kế tiếp';

  @override
  String get homeConnect => 'Kết nối';

  @override
  String get homeAddExitNode => 'Thêm nút thoát';

  @override
  String get homeStatus => 'Trạng thái';

  @override
  String get homeConnecting => 'Đang kết nối';

  @override
  String get homeConnected => 'Đã kết nối';

  @override
  String get homeDisconnected => 'Đã ngắt kết nối';

  @override
  String get homeUpload => 'Tải lên';

  @override
  String get homeDownload => 'Tải xuống';

  @override
  String get homeFetchingCountry => 'Đang tìm hiểu về đất nước này…';

  @override
  String get homeDisconnectingEllipsis => 'Đang ngắt kết nối…';

  @override
  String get homeYourLocation => 'Vị trí của bạn';

  @override
  String get homeLocation => 'Vị trí';

  @override
  String get homeVpnExitServer => 'Máy chủ thoát VPN';

  @override
  String get homeConnectButton => 'KẾT NỐI';

  @override
  String get homeConnectingButton => 'ĐANG KẾT NỐI';

  @override
  String get homeDisconnectButton => 'NGẮT KẾT NỐI';

  @override
  String get homeDisconnectingButton => 'NGẮT KẾT NỐI';

  @override
  String get homeSession => 'PHIÊN';

  @override
  String get homeDownloadLabel => 'TẢI XUỐNG';

  @override
  String get homeUploadLabel => 'TẢI LÊN';

  @override
  String get changeNodeTitle => 'Thay đổi nút';

  @override
  String get changeNodeBeldexNodes => 'Các nút Beldex';

  @override
  String get changeNodeContributorNodes => 'Các nút đóng góp';

  @override
  String get changeNodeSwitched => 'Nút thoát đã được chuyển mạch thành công';

  @override
  String get changeNodeSwitchTitle => 'Nút chuyển mạch';

  @override
  String get changeNodeSwitchConfirm =>
      'Bạn có muốn đổi chỗ với nút đã chọn không?';

  @override
  String get commonOk => 'ĐƯỢC RỒI';

  @override
  String get commonCancel => 'Hủy bỏ';

  @override
  String get addExitNodeTitle => 'Thêm nút thoát';

  @override
  String get addExitNodeExitNode => 'Nút thoát';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Nút thoát không được để trống.';

  @override
  String get addExitNodeInvalid => 'Vui lòng nhập mã nút thoát hợp lệ.';

  @override
  String get addExitNodeInvalidDns => 'Vui lòng nhập DNS hợp lệ.';

  @override
  String get analyticsTitle => 'Phân tích';

  @override
  String get analyticsIpAddress => 'Địa chỉ IP';

  @override
  String get analyticsMyIp => 'Địa chỉ IP của tôi';

  @override
  String get analyticsVpnIp => 'Địa chỉ IP VPN';

  @override
  String get analyticsDownload => 'Tải xuống';

  @override
  String get analyticsUpload => 'Tải lên';

  @override
  String get analyticsMinuteAgo => 'Một phút trước';

  @override
  String get analyticsNow => 'Hiện nay';

  @override
  String get analyticsLogs => 'Nhật ký';

  @override
  String get analyticsClear => 'Xóa';

  @override
  String get analyticsCopy => 'Sao chép';

  @override
  String get analyticsCopied => 'Đã sao chép';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsGeneral => 'Tổng quan';

  @override
  String get settingsDarkTheme => 'Chủ đề tối';

  @override
  String get settingsSplitTunneling => 'Định tuyến phân luồng';

  @override
  String get settingsOn => 'Bật';

  @override
  String get settingsOff => 'Tắt';

  @override
  String get splitTunnelingSearchApps => 'Tìm kiếm ứng dụng';

  @override
  String get splitTunnelingShowSystemApps => 'Hiển thị ứng dụng hệ thống';

  @override
  String get splitTunnelingIncludedApps => 'Các ứng dụng đi kèm';

  @override
  String get splitTunnelingNoApps => 'Không tìm thấy ứng dụng nào có tên này!';

  @override
  String get settingsAutoConnect => 'Tự động kết nối';

  @override
  String get settingsAdBlocker => 'Trình chặn quảng cáo';

  @override
  String get adBlockerDescription =>
      'Chặn quảng cáo và các tên miền theo dõi đã biết trên các ứng dụng được kết nối thông qua BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Vui lòng ngắt kết nối BelNet để bật hoặc tắt trình chặn quảng cáo.';

  @override
  String get adBlockerChangeFailed =>
      'Không thể thay đổi cài đặt chặn quảng cáo. Vui lòng thử lại.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Chế độ DNS riêng tư của Android đang bật: hãy tắt nó trong cài đặt Android để chặn quảng cáo.';

  @override
  String get adBlockerDownloadingLists => 'Đang tải xuống danh sách bộ lọc…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Danh sách cơ bản tích hợp sẵn ($domains) · Tải xuống danh sách đầy đủ khi trực tuyến · Nhấn để thử lại';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Đang hoạt động · $blocked bị chặn · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Kết nối lại BelNet để kích hoạt · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Áp dụng khi BelNet được kết nối · đã cập nhật, thất bại';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Tắt tính năng Chặn phần mềm độc hại để kích hoạt Chặn quảng cáo.';

  @override
  String get adBlockerAdsTrackers => 'quảng cáo & trình theo dõi';

  @override
  String get settingsBlockMalware => 'Chặn phần mềm độc hại';

  @override
  String get settingsBlockMalwareDescription =>
      'Chặn các trang web độc hại và nội dung người lớn đối với các ứng dụng được kết nối thông qua BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Vui lòng ngắt kết nối BelNet để bật hoặc tắt tính năng chặn phần mềm độc hại.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Không thể thay đổi cài đặt Chặn phần mềm độc hại. Vui lòng thử lại.';

  @override
  String get blockMalwareSitesLabel => 'các trang web độc hại và lừa đảo';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Tắt trình chặn quảng cáo để bật tính năng chặn phần mềm độc hại.';

  @override
  String get languageAppLanguage => 'Ngôn ngữ ứng dụng';

  @override
  String get languageChoose => 'Chọn ngôn ngữ';

  @override
  String get languageSearchHint => 'Ngôn ngữ tìm kiếm';

  @override
  String get settingsInvitePeople => 'Mời mọi người';

  @override
  String get settingsReportIssue => 'Báo cáo sự cố';

  @override
  String get settingsAboutApp => 'Giới thiệu về ứng dụng';

  @override
  String get settingsAbout => 'Về';

  @override
  String get aboutHeader => 'GIỚI THIỆU VỀ BELNET';

  @override
  String get aboutBody =>
      'Giới thiệu về BelNet\n\nBelNet là một dịch vụ VPN phi tập trung được xây dựng trên nền tảng Mạng lưới Beldex. BelNet dVPN sử dụng các masternode của Beldex để định tuyến kết nối của bạn.\n\nMột giao thức định tuyến onion độc đáo được sử dụng để mã hóa và định tuyến dữ liệu của bạn.\n\nCác exit node là gì?\n\nCác exit node trên mạng Beldex giúp bạn duyệt internet mà không để lộ địa chỉ IP của mình. Chúng cũng che giấu vị trí địa lý của bạn.\n\nBelNet có một số công dụng và quan trọng nhất là:\n\nMở khóa nội dung: Một số trang web có thể bị chặn trong khu vực của bạn. BelNet có thể được sử dụng để mở khóa các trang web này. Ví dụ, một nền tảng phát trực tuyến có thể bị hạn chế trong khu vực của bạn. Với BelNet, bạn có thể mở khóa trang web này, trả tiền cho dịch vụ phát trực tuyến và thưởng thức xem nội dung bạn yêu thích!\n\nChe giấu IP & Vị trí của bạn: Các trang web bạn truy cập chỉ thấy địa chỉ IP của exit node trong khi IP của bạn vẫn được che giấu. Nó cũng được ẩn khỏi Nhà cung cấp dịch vụ Internet (ISP), nhà mạng di động và thậm chí cả các cơ quan quản lý tò mò. Hoạt động trực tuyến của bạn vẫn thực sự ẩn danh!\n\nBảo mật: Bạn được bảo vệ khỏi tin tặc và các tác nhân độc hại cố gắng đánh cắp thông tin của bạn. Vì tất cả dữ liệu về bạn đều được giữ bí mật khi bạn duyệt web, nên rất ít cơ hội cho các tác nhân xấu đánh cắp thông tin cá nhân và bí mật của bạn.\n\nBảo vệ danh tính của bạn: Che giấu địa chỉ IP cũng bảo vệ danh tính trực tuyến của bạn. Lịch sử duyệt web, lịch sử mua hàng và bất kỳ thông tin tài chính nào chỉ có bạn mới có. Điều đó có nghĩa là, không còn cookie, trình theo dõi và quảng cáo liên quan bám theo bạn bất kể bạn ở đâu.\n\nBelNet có chặn quảng cáo không?\n\nBelNet dVPN bao gồm một trình chặn quảng cáo tùy chọn. Khi bạn bật nó lên, nó sẽ chặn quảng cáo trong khi bạn duyệt web bằng BelNet.\n\nBelNet cũng che giấu địa chỉ IP của bạn, vì vậy lịch sử duyệt web của bạn vẫn được bảo mật khỏi các trang web bạn truy cập và khỏi bên thứ ba. Nếu trình chặn quảng cáo bị tắt, bạn vẫn có thể thấy quảng cáo, nhưng chúng sẽ không dựa trên lịch sử duyệt web của bạn.\n\nCác nút thoát hiện tại nằm ở đâu?\n\nHiện tại có ba nút thoát đang hoạt động được duy trì bởi tổ chức Beldex. Chúng được đặt tại Hà Lan (2) và Pháp (1).\n\nBạn có thể thiết lập một nút thoát không?\n\nCó, bất kỳ ai cũng có thể thiết lập một nút thoát. Kiểm tra trang web BelNet để biết tài liệu đầy đủ về cách thiết lập một nút thoát.\n\nBạn cũng có thể tìm thấy hướng dẫn thiết lập trong tài liệu Beldex.\n\nNhững người đóng góp nút thoát sẽ được thưởng và nút của họ sẽ được thêm vào ứng dụng BelNet. Để thêm nút thoát của bạn vào ứng dụng BelNet, hãy liên hệ với outreach@beldex.io.\n\nỨng dụng MN là gì?\n\nỨng dụng MN là các ứng dụng phi tập trung được lưu trữ trên BelNet.\n\nỨng dụng MN là các ứng dụng tập trung vào tính bảo mật và không thu thập hoặc tiết lộ bất kỳ thông tin cá nhân nào về người dùng.\n\nChúng chỉ có thể được truy cập bằng cách kết nối với BelNet.\n\nDưới đây là một ví dụ về MNApp mà bạn có thể truy cập bằng cách kích hoạt BelNet:\n\nhttp://explorer.bdx/\n\nTên BNS là gì?\n\nBNS là viết tắt của Beldex Name Service (Dịch vụ Tên Beldex). Tên BNS là tên miền dễ đọc đối với con người trên BelNet. BNS là một dịch vụ tên miền phi tập trung, không bị kiểm duyệt và không thể bị ngăn chặn.\n\nNó có nhiều tiện ích. Ví dụ, tên BNS có thể được ánh xạ tới các ứng dụng MN để dễ đọc và dễ tìm kiếm hơn.\n\nNhóm Beldex đang nghiên cứu khả năng ánh xạ tên BNS tới ID BChat và địa chỉ ví của bạn để bạn có thể gửi và nhận tin nhắn cũng như BDX bằng tên BNS của mình.\n\nTên BNS kết thúc bằng tên miền cấp cao nhất .bdx\n\nVí dụ: yourname.bdx\n\nNguồn: BelNet sử dụng một số giao thức được thiết kế bởi các dự án mã nguồn mở Tor, I2P và Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Không thể tải xuống trình khởi động mạng - hãy kiểm tra kết nối của bạn.';

  @override
  String get toastConnectFailed =>
      'Không thể thiết lập kết nối Belnet. Vui lòng thử lại.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Nút thoát không hợp lệ hoặc không thể truy cập. Đang chuyển sang nút thoát mặc định.';

  @override
  String get toastSwitchingDefault => 'Chuyển sang nút thoát mặc định';

  @override
  String get toastExitUnreachableReconnecting =>
      'Không thể truy cập nút thoát, đang kết nối lại...';

  @override
  String get toastUnprecedentedTraffic =>
      'Lưu lượng truy cập chưa từng có tại nút thoát. Vui lòng thay đổi nút thoát và thử lại.';

  @override
  String get toastExitSwitchUnverified =>
      'Không thể xác minh công tắc nút thoát';

  @override
  String get toastNoInternet =>
      'Không có kết nối Internet. Hãy đảm bảo WiFi/Dữ liệu di động đã được bật.';

  @override
  String get toastDisconnectToSelect =>
      'Vui lòng ngắt kết nối nút hiện tại để chọn nút mới.';

  @override
  String get toastNodeAlreadySelected =>
      'Nút này đã được chọn. Vui lòng chọn một nút khác từ danh sách.';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Vui lòng ngắt kết nối nút hiện tại để thay đổi cài đặt đường hầm phân chia.';

  @override
  String get toastPrivateDnsProvider =>
      'Chức năng DNS riêng tư của Android được thiết lập cho một nhà cung cấp: hãy tắt chức năng này trong cài đặt Android để tính năng chặn quảng cáo hoạt động.';

  @override
  String get toastAdBlockerReconnect =>
      'Trình chặn quảng cáo đang bật. Hãy kết nối lại BelNet để bắt đầu chặn quảng cáo.';

  @override
  String get toastCheckingLists => 'Kiểm tra danh sách bộ lọc để cập nhật…';

  @override
  String get toastLogsCleared => 'Nhật ký đã được xóa!';

  @override
  String get toastCopied => 'Đã sao chép vào clipboard!';

  @override
  String get toastInvalidExitNode => 'Vui lòng nhập Mã nút thoát hợp lệ';

  @override
  String get errorNoInternetTitle => 'Không có kết nối internet';

  @override
  String get errorNoInternetMessage =>
      'Bạn chưa kết nối internet. Hãy đảm bảo rằng Wi-Fi/Dữ liệu di động đã được bật.';

  @override
  String get errorBootstrapDownload =>
      'Không thể tải xuống trình khởi động mạng.';

  @override
  String get errorExitTunnelNotReady => 'Đường hầm thoát hiểm chưa sẵn sàng';

  @override
  String get errorServiceNotStarted => 'Dịch vụ BelNet không thể khởi động.';

  @override
  String get errorCouldNotConnect => 'Không thể kết nối';

  @override
  String mapIpVisible(String ip) {
    return 'Địa chỉ IP của bạn $ip đang hiển thị';
  }

  @override
  String get mapIpAddressVisible => 'Địa chỉ IP của bạn đang hiển thị';

  @override
  String get mapLocationUnavailable => 'Vị trí không khả dụng';

  @override
  String get mapUnavailable => 'Bản đồ không khả dụng';

  @override
  String get statusFailed => 'Thất bại';

  @override
  String get statusNotProtected => 'Không được bảo vệ';

  @override
  String get statusExposed => 'Để lộ ra';

  @override
  String get statusConnectionFailed => 'Kết nối thất bại';

  @override
  String get statusSelectedNotConnected => 'Đã chọn, nhưng chưa kết nối';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Kết nối lại BelNet để kích hoạt các miền $n';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Danh sách cơ bản tích hợp sẵn ($n tên miền) · Tải xuống danh sách đầy đủ khi trực tuyến · Nhấn để thử lại · Lần cập nhật cuối cùng không thành công';
  }

  @override
  String get analyticsNoLogs => 'Chưa có nhật ký nào';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Ngôn ngữ thiết bị ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Quyền riêng tư & Bảo vệ';

  @override
  String settingsBlockedThisSession(String count) {
    return 'Đã chặn $count trong phiên này';
  }

  @override
  String get settingsHops => 'Chặng';

  @override
  String get settingsHopsLiveSeePaths =>
      'Trực tiếp · xem đường đi qua masternode của bạn';

  @override
  String get settingsHopsLiveBuilding => 'Trực tiếp · đang tạo đường đi';

  @override
  String get settingsHopsDescription =>
      'Các masternode mà lưu lượng của bạn đi qua';

  @override
  String settingsShareMessage(String url) {
    return 'Chào bạn, mình đang dùng BelNet để duyệt web một cách bảo mật. Bạn cũng thử nhé! Tải tại $url';
  }

  @override
  String get languageUseDevice => 'Dùng ngôn ngữ thiết bị';

  @override
  String get languageNoMatch => 'Không có ngôn ngữ phù hợp';

  @override
  String get hopsLiveBadge => 'TRỰC TIẾP';

  @override
  String get hopsLive => 'Trực tiếp';

  @override
  String get hopsSeePaths => 'Xem đường đi qua masternode của bạn';

  @override
  String get hopsPathsBeingBuilt => 'Đang tạo đường đi';

  @override
  String get hopsNotConnectedTitle => 'Chưa kết nối';

  @override
  String get hopsNotConnectedText =>
      'Kết nối để xem các masternode mà lưu lượng của bạn đi qua. Đường đi được đọc trực tiếp từ BelNet khi đang kết nối và đã kết nối.';

  @override
  String get hopsFindingMasternodes => 'Đang tìm masternode…';

  @override
  String get hopsReadingRoutes => 'Đang đọc đường đi…';

  @override
  String get hopsRoutesUnavailable => 'Đường đi không khả dụng';

  @override
  String get hopsNotReported =>
      'BelNet vừa rồi không báo cáo đường đi của nó. Kéo xuống để thử lại.';

  @override
  String get hopsPathsAppear =>
      'Đường đi sẽ xuất hiện ở đây khi BelNet tạo chúng.';

  @override
  String get hopsTrafficUsesActive => 'Lưu lượng dùng đường đi Đang hoạt động';

  @override
  String get hopsUpdatedJustNow => 'vừa cập nhật';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'cập nhật $seconds giây trước';
  }

  @override
  String get hopsPullToRefresh => 'kéo để làm mới';

  @override
  String get hopsPathsBuilt => 'Đường đi đã tạo';

  @override
  String get hopsReady => 'Sẵn sàng';

  @override
  String get hopsHopsEach => 'Chặng mỗi đường';

  @override
  String get hopsActive => 'Đang hoạt động';

  @override
  String get hopsStandby => 'Chờ sẵn';

  @override
  String get hopsBuilding => 'Đang tạo';

  @override
  String hopsPath(int index) {
    return 'Đường đi $index';
  }

  @override
  String get hopsYourDevice => 'Thiết bị của bạn';

  @override
  String get hopsTrafficEnters => 'Lưu lượng đi vào đường hầm tại đây';

  @override
  String get hopsAddressNotReported => 'Địa chỉ không được báo cáo';

  @override
  String hopsRelay(int number) {
    return 'Chuyển tiếp $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Nút thoát · lưu lượng đến được internet tại đây';

  @override
  String get hopsBelnetNetwork => 'Mạng BelNet';

  @override
  String get hopsPathEndSubtitle =>
      'Cuối đường đi · dùng để đến nút thoát và dịch vụ';

  @override
  String get adBlockerTurnOnToDownload =>
      'Bật Trình chặn quảng cáo để tải xuống danh sách bộ lọc.';

  @override
  String get adBlockerStatBlocked => 'Quảng cáo & trình theo dõi\nđã chặn';

  @override
  String get adBlockerStatDomains => 'Tên miền trong\ndanh sách bộ lọc';

  @override
  String get adBlockerStatDataSaved => 'Dữ liệu tiết kiệm\nphiên này';

  @override
  String get adBlockerFilterLists => 'Danh sách bộ lọc';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Danh sách bộ lọc ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Kiểm tra cập nhật';

  @override
  String get adBlockerListsInfo =>
      'Danh sách được tải xuống một lần và tự động cập nhật mỗi 24 giờ.';

  @override
  String get adBlockerBasicListFailed =>
      'Không thể tải danh sách bộ lọc · đang dùng danh sách cơ bản · chạm ⟳ để thử lại';

  @override
  String get adBlockerBasicListWaiting =>
      'Đang dùng danh sách cơ bản cho đến khi tải xong danh sách bộ lọc';

  @override
  String get adBlockerActiveProtecting =>
      'Đang hoạt động · bảo vệ các ứng dụng đã kết nối';

  @override
  String get adBlockerReconnectToApply => 'Kết nối lại BelNet để kích hoạt';

  @override
  String get adBlockerOnWhenConnected =>
      'Bật · bảo vệ ứng dụng khi BelNet được kết nối';

  @override
  String get adBlockerSourceDownloading => 'Đang tải xuống…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Đang tải xuống… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Đang chờ';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count tên miền';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'cập nhật $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed =>
      'lần cập nhật gần nhất thất bại';

  @override
  String get adBlockerSourceFailed => 'Tải xuống thất bại · sẽ thử lại';

  @override
  String get adBlockerSourceNotDownloaded => 'Chưa tải xuống';

  @override
  String get timeJustNow => 'vừa xong';

  @override
  String timeMinutesAgo(int n) {
    return '$n phút trước';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n giờ trước';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n ngày trước';
  }

  @override
  String get homeProtection => 'BẢO VỆ';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Vui lòng ngắt kết nối BelNet để bật hoặc tắt $feature.';
  }

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get exitNodeLoadFailed => 'Không thể tải các nút thoát';
}
