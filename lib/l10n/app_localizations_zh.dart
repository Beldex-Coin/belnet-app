// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get welcomeTagline => 'Beldex 的去中心化 VPN';

  @override
  String get welcomeDescription => '您的流量会经过 Beldex 主节点，因此没有人能看到您的去向。';

  @override
  String get welcomeNext => '下一个';

  @override
  String get homeConnect => '连接';

  @override
  String get homeAddExitNode => '添加出口节点';

  @override
  String get homeStatus => '地位';

  @override
  String get homeConnecting => '连接';

  @override
  String get homeConnected => '已连接';

  @override
  String get homeDisconnected => '断开连接';

  @override
  String get homeUpload => '上传';

  @override
  String get homeDownload => '下载';

  @override
  String get homeFetchingCountry => '寻找国家……';

  @override
  String get homeDisconnectingEllipsis => '正在断开连接……';

  @override
  String get homeYourLocation => '您的位置';

  @override
  String get homeLocation => '地点';

  @override
  String get homeVpnExitServer => 'VPN出口服务器';

  @override
  String get homeConnectButton => '连接';

  @override
  String get homeConnectingButton => '连接';

  @override
  String get homeDisconnectButton => '断开';

  @override
  String get homeDisconnectingButton => '断开连接';

  @override
  String get homeSession => '会议';

  @override
  String get homeDownloadLabel => '下载';

  @override
  String get homeUploadLabel => '上传';

  @override
  String get changeNodeTitle => '更改节点';

  @override
  String get changeNodeBeldexNodes => 'Beldex节点';

  @override
  String get changeNodeContributorNodes => '贡献者节点';

  @override
  String get changeNodeSwitched => '出口节点切换成功';

  @override
  String get changeNodeSwitchTitle => '切换节点';

  @override
  String get changeNodeSwitchConfirm => '是否要与选定的节点切换？';

  @override
  String get commonOk => '好的';

  @override
  String get commonCancel => '取消';

  @override
  String get addExitNodeTitle => '添加出口节点';

  @override
  String get addExitNodeExitNode => '出口节点';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => '出口节点不应为空。';

  @override
  String get addExitNodeInvalid => '请输入有效的出口节点';

  @override
  String get addExitNodeInvalidDns => '请输入有效的DNS地址';

  @override
  String get analyticsTitle => '分析';

  @override
  String get analyticsIpAddress => 'IP地址';

  @override
  String get analyticsMyIp => '我的IP';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => '下载';

  @override
  String get analyticsUpload => '上传';

  @override
  String get analyticsMinuteAgo => '一分钟前';

  @override
  String get analyticsNow => '现在';

  @override
  String get analyticsLogs => '日志';

  @override
  String get analyticsClear => '清除';

  @override
  String get analyticsCopy => '复制';

  @override
  String get analyticsCopied => '已复制';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsGeneral => '一般的';

  @override
  String get settingsDarkTheme => '深色主题';

  @override
  String get settingsSplitTunneling => '分裂隧道';

  @override
  String get settingsOn => '开启';

  @override
  String get settingsOff => '关闭';

  @override
  String get splitTunnelingSearchApps => '搜索应用';

  @override
  String get splitTunnelingShowSystemApps => '显示系统应用';

  @override
  String get splitTunnelingIncludedApps => '包含的应用';

  @override
  String get splitTunnelingNoApps => '没有找到与此名称相关的应用！';

  @override
  String get settingsAutoConnect => '自动连接';

  @override
  String get settingsAdBlocker => '广告拦截器';

  @override
  String get adBlockerDescription => '屏蔽通过 BelNet 连接的应用程序中的广告和已知跟踪域。';

  @override
  String get adBlockerDisconnectFirst => '请断开 BelNet 连接以开启或关闭广告拦截器。';

  @override
  String get adBlockerChangeFailed => '无法更改广告拦截器设置。请重试。';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android 私有 DNS 已开启：请在 Android 设置中将其关闭，以便屏蔽广告。';

  @override
  String get adBlockerDownloadingLists => '下载过滤器列表…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return '基本内置列表（$domains）· 在线时下载完整列表 · 点击重试';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return '已激活 · $blocked 个会话已阻止 · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return '重新连接 BelNet 以激活 · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected => '适用于 BelNet 连接时 · 已更新，失败';

  @override
  String get adBlockerDisableMalwareFirst => '禁用阻止恶意软件以启用广告拦截器';

  @override
  String get adBlockerAdsTrackers => '广告和追踪器';

  @override
  String get settingsBlockMalware => '阻止恶意软件';

  @override
  String get settingsBlockMalwareDescription => '阻止通过 BelNet 连接的应用程序访问恶意和成人网站。';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      '请断开 BelNet 连接以开启或关闭恶意软件拦截功能。';

  @override
  String get settingsBlockMalwareChangeFailed => '无法更改“阻止恶意软件”设置。请重试。';

  @override
  String get blockMalwareSitesLabel => '恶意网站和钓鱼网站';

  @override
  String get blockMalwareDisableAdBlockerFirst => '禁用广告拦截器以启​​用恶意软件拦截功能';

  @override
  String get languageAppLanguage => '应用程序语言';

  @override
  String get languageChoose => '选择语言';

  @override
  String get languageSearchHint => '搜索语言';

  @override
  String get settingsInvitePeople => '邀请人们';

  @override
  String get settingsReportIssue => '报告问题';

  @override
  String get settingsAboutApp => '关于应用';

  @override
  String get settingsAbout => '关于';

  @override
  String get aboutHeader => '关于贝尔内特';

  @override
  String get aboutBody =>
      '关于 BelNet\n\nBelNet 是一款基于 Beldex 网络构建的去中心化 VPN 服务。BelNet dVPN 利用 Beldex 主节点来路由您的连接。\n\nBelNet 使用独特的洋葱路由协议来加密和路由您的数据。\n\n什么是出口节点？\n\nBeldex 网络上的出口节点可以帮助您在不暴露 IP 地址的情况下浏览互联网，并隐藏您的地理位置。\n\nBelNet 有多种用途，其中最主要的包括：\n\n解锁内容：某些网站可能在您所在的地区被屏蔽。BelNet 可以用来解锁这些网站。例如，某个流媒体平台可能在您所在的地区受到限制。使用 BelNet，您可以解锁该网站，付费观看流媒体服务，尽情享受您喜爱的内容！\n\n隐藏您的 IP 地址和位置：您访问的网站只能看到出口节点的 IP 地址，而您的 IP 地址则被隐藏。您的互联网服务提供商 (ISP)、移动网络运营商甚至监管机构都无法看到您的 IP 地址。您的在线活动将真正保持匿名！\n\n安全保障：您将免受试图窃取您信息的黑客和恶意行为者的侵害。由于您在浏览时所有数据均保持保密，因此不法分子几乎没有机会窃取您的个人和机密信息。\n\n保护您的身份：隐藏您的 IP 地址还能保护您的在线身份。您的浏览历史记录、购买历史记录和任何财务信息仅您本人可见。这意味着，无论您身在何处，都不会再受到 cookie、追踪器和相关广告的骚扰。\n\nBelNet 是否屏蔽广告？\n\nBelNet dVPN 包含一个可选的广告拦截器。启用后，它会在您使用 BelNet 浏览网页时屏蔽广告。\n\nBelNet 还会隐藏您的 IP 地址，因此您的浏览历史记录对您访问的网站和第三方都是私密的。如果广告拦截器关闭，您可能仍然会看到广告，但这些广告不会基于您的浏览历史记录。\n\n当前的出口节点位于何处？\n\n目前，Beldex 基金会维护着三个活跃的出口节点。它们分别位于荷兰 (2) 和法国 (1)。\n\n您可以设置出口节点吗？\n\n是的，任何人都可以设置出口节点。请访问 BelNet 网站查看完整的出口节点设置文档。\n\n您也可以在 Beldex 文档中找到设置指南。\n\n出口节点贡献者将获得奖励，他们的节点将被添加到 BelNet 应用中。要将您的出口节点添加到 BelNet 应用，请联系 outreach@beldex.io。\n\n什么是 MN 应用？\n\nMN 应用是托管在 BelNet 上的去中心化应用。\n\nMN 应用注重隐私保护，不会收集或泄露用户的任何个人信息。\n\n它们只能通过连接到 BelNet 来访问。\n\n以下是一个 MN 应用示例，您可以通过启用 BelNet 来访问：\n\nhttp://explorer.bdx/\n\n什么是 BNS 名称？\n\nBNS 代表 Beldex 名称服务。 BNS 名称是 BelNet 上人类可读的域名。BNS 是一种不受审查、去中心化且不可阻挡的域名服务。\n\n它有很多用途。例如，BNS 名称可以映射到 MN 应用，使其更易于阅读和发现。\n\nBeldex 团队正在研究将 BNS 名称映射到 BChat ID 和钱包地址的可能性，这样您就可以使用 BNS 名称发送和接收消息以及 BDX。\n\nBNS 名称以顶级域名 .bdx 结尾。\n\n例如：yourname.bdx\n\n鸣谢：BelNet 使用了由开源项目 Tor、I2P 和 Lokinet 设计的多个协议。';

  @override
  String get toastBootstrapDownloadFailed => '网络引导程序下载失败 - 请检查您的连接';

  @override
  String get toastConnectFailed => '无法建立Belnet连接。请重试。';

  @override
  String get toastExitInvalidSwitchingDefault => '出口节点无效或无法访问。切换到默认出口节点。';

  @override
  String get toastSwitchingDefault => '切换到默认出口节点';

  @override
  String get toastExitUnreachableReconnecting => '出口节点不可达，正在重新连接……';

  @override
  String get toastUnprecedentedTraffic => '出口节点流量异常高。请更换出口节点并重试。';

  @override
  String get toastExitSwitchUnverified => '无法验证出口节点开关';

  @override
  String get toastNoInternet => '没有网络。请确保WiFi/移动数据已开启。';

  @override
  String get toastDisconnectToSelect => '请断开当前节点以选择新节点';

  @override
  String get toastNodeAlreadySelected => '此节点已被选中。请从列表中选择另一个节点。';

  @override
  String get toastDisconnectForSplitTunneling => '请断开当前节点以修改拆分隧道设置。';

  @override
  String get toastPrivateDnsProvider =>
      'Android 私有 DNS 设置为某个提供商：请在 Android 设置中将其关闭，广告拦截功能才能正常工作。';

  @override
  String get toastAdBlockerReconnect => '广告拦截器已开启。请重新连接 BelNet 以开始拦截广告。';

  @override
  String get toastCheckingLists => '正在检查筛选列表是否有更新……';

  @override
  String get toastLogsCleared => '日志已清除！';

  @override
  String get toastCopied => '已复制到剪贴板！';

  @override
  String get toastInvalidExitNode => '请输入有效的出口节点';

  @override
  String get errorNoInternetTitle => '没有网络连接';

  @override
  String get errorNoInternetMessage => '您尚未连接到互联网。请确保已开启WiFi/移动数据。';

  @override
  String get errorBootstrapDownload => '网络引导程序下载失败';

  @override
  String get errorExitTunnelNotReady => '出口隧道尚未准备就绪';

  @override
  String get errorServiceNotStarted => 'BelNet 服务无法启动';

  @override
  String get errorCouldNotConnect => '无法连接';

  @override
  String mapIpVisible(String ip) {
    return '您的 IP 地址 $ip 可见';
  }

  @override
  String get mapIpAddressVisible => '您的IP地址可见';

  @override
  String get mapLocationUnavailable => '位置不可用';

  @override
  String get mapUnavailable => '地图不可用';

  @override
  String get statusFailed => '失败的';

  @override
  String get statusNotProtected => '未受保护';

  @override
  String get statusExposed => '裸露';

  @override
  String get statusConnectionFailed => '连接失败';

  @override
  String get statusSelectedNotConnected => '已选中，但未连接';

  @override
  String adBlockerReconnectDomains(String n) {
    return '重新连接 BelNet 以激活· $n 个域';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return '基本内置列表（$n 个域名）· 在线时下载完整列表· 点击重试· 上次更新失败';
  }

  @override
  String get analyticsNoLogs => '暂无日志';

  @override
  String get settingsLanguage => '语言';

  @override
  String settingsDeviceLanguage(String language) {
    return '设备语言（$language）';
  }

  @override
  String get settingsPrivacyProtection => '隐私与保护';

  @override
  String settingsBlockedThisSession(String count) {
    return '本次会话已拦截 $count 个';
  }

  @override
  String get settingsHops => '跃点';

  @override
  String get settingsHopsLiveSeePaths => '实时 · 查看你的主节点路径';

  @override
  String get settingsHopsLiveBuilding => '实时 · 正在建立路径';

  @override
  String get settingsHopsDescription => '你的流量经过的主节点';

  @override
  String settingsShareMessage(String url) {
    return '嘿，我在用 BelNet 保密地浏览网络。你也试试吧！下载地址：$url';
  }

  @override
  String get languageUseDevice => '使用设备语言';

  @override
  String get languageNoMatch => '没有匹配的语言';

  @override
  String get hopsLiveBadge => '实时';

  @override
  String get hopsLive => '实时';

  @override
  String get hopsSeePaths => '查看你的主节点路径';

  @override
  String get hopsPathsBeingBuilt => '正在建立路径';

  @override
  String get hopsNotConnectedTitle => '未连接';

  @override
  String get hopsNotConnectedText =>
      '连接后即可查看你的流量经过的主节点。连接过程中及连接后，路径会从 BelNet 实时读取。';

  @override
  String get hopsFindingMasternodes => '正在查找主节点…';

  @override
  String get hopsReadingRoutes => '正在读取路径…';

  @override
  String get hopsRoutesUnavailable => '路径不可用';

  @override
  String get hopsNotReported => 'BelNet 刚才没有报告其路径。下拉以重试。';

  @override
  String get hopsPathsAppear => 'BelNet 建立路径后会显示在这里。';

  @override
  String get hopsTrafficUsesActive => '流量使用活动路径';

  @override
  String get hopsUpdatedJustNow => '刚刚更新';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return '$seconds 秒前更新';
  }

  @override
  String get hopsPullToRefresh => '下拉刷新';

  @override
  String get hopsPathsBuilt => '已建立路径';

  @override
  String get hopsReady => '就绪';

  @override
  String get hopsHopsEach => '每条路径的跳数';

  @override
  String get hopsActive => '活动';

  @override
  String get hopsStandby => '待机';

  @override
  String get hopsBuilding => '建立中';

  @override
  String hopsPath(int index) {
    return '路径 $index';
  }

  @override
  String get hopsYourDevice => '你的设备';

  @override
  String get hopsTrafficEnters => '流量从这里进入隧道';

  @override
  String get hopsAddressNotReported => '地址未报告';

  @override
  String hopsRelay(int number) {
    return '中继 $number';
  }

  @override
  String get hopsExitNodeSubtitle => '出口节点 · 流量在这里到达互联网';

  @override
  String get hopsBelnetNetwork => 'BelNet 网络';

  @override
  String get hopsPathEndSubtitle => '路径终点 · 用于到达出口和服务';

  @override
  String get adBlockerTurnOnToDownload => '请开启广告拦截器以下载其过滤列表。';

  @override
  String get adBlockerStatBlocked => '已拦截的\n广告和跟踪器';

  @override
  String get adBlockerStatDomains => '过滤列表中的\n域名';

  @override
  String get adBlockerStatDataSaved => '本次会话\n节省的数据';

  @override
  String get adBlockerFilterLists => '过滤列表';

  @override
  String adBlockerFilterListsCount(int count) {
    return '过滤列表 ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => '检查更新';

  @override
  String get adBlockerListsInfo => '列表只需下载一次，之后每 24 小时自动更新。';

  @override
  String get adBlockerBasicListFailed => '无法下载过滤列表 · 正在使用基础列表 · 点按 ⟳ 重试';

  @override
  String get adBlockerBasicListWaiting => '在过滤列表下载完成前使用基础列表';

  @override
  String get adBlockerActiveProtecting => '活动 · 正在保护已连接的应用';

  @override
  String get adBlockerReconnectToApply => '重新连接 BelNet 以启用';

  @override
  String get adBlockerOnWhenConnected => '已开启 · BelNet 连接时保护应用';

  @override
  String get adBlockerSourceDownloading => '正在下载…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return '正在下载… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => '等待中';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count 个域名';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return '$ago更新';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => '上次更新失败';

  @override
  String get adBlockerSourceFailed => '下载失败 · 将重试';

  @override
  String get adBlockerSourceNotDownloaded => '尚未下载';

  @override
  String get timeJustNow => '刚刚';

  @override
  String timeMinutesAgo(int n) {
    return '$n 分钟前';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n 小时前';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n 天前';
  }

  @override
  String get homeProtection => '保护';

  @override
  String protectionDisconnectFirst(String feature) {
    return '请断开 BelNet 后再开启或关闭$feature。';
  }

  @override
  String get commonRetry => '重试';

  @override
  String get exitNodeLoadFailed => '无法加载出口节点';
}
