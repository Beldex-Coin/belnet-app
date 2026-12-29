// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeTagline => 'Decentralised VPN by Beldex';

  @override
  String get welcomeDescription =>
      'Your traffic hops through Beldex Masternodes, so no one can see where you go';

  @override
  String get welcomeNext => 'Next';

  @override
  String get homeConnect => 'Connect';

  @override
  String get homeAddExitNode => 'Add exit node';

  @override
  String get homeStatus => 'Status';

  @override
  String get homeConnecting => 'Connecting';

  @override
  String get homeConnected => 'Connected';

  @override
  String get homeDisconnected => 'Disconnected';

  @override
  String get homeUpload => 'Upload';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeFetchingCountry => 'Fetching country…';

  @override
  String get homeDisconnectingEllipsis => 'Disconnecting…';

  @override
  String get homeYourLocation => 'Your location';

  @override
  String get homeLocation => 'Location';

  @override
  String get homeVpnExitServer => 'VPN exit server';

  @override
  String get homeConnectButton => 'CONNECT';

  @override
  String get homeConnectingButton => 'CONNECTING';

  @override
  String get homeDisconnectButton => 'DISCONNECT';

  @override
  String get homeDisconnectingButton => 'DISCONNECTING';

  @override
  String get homeSession => 'SESSION';

  @override
  String get homeDownloadLabel => 'DOWNLOAD';

  @override
  String get homeUploadLabel => 'UPLOAD';

  @override
  String get changeNodeTitle => 'Change Node';

  @override
  String get changeNodeBeldexNodes => 'Beldex Nodes';

  @override
  String get changeNodeContributorNodes => 'Contributor Nodes';

  @override
  String get changeNodeSwitched => 'Exit node switched successfully';

  @override
  String get changeNodeSwitchTitle => 'Switch Node';

  @override
  String get changeNodeSwitchConfirm =>
      'Do you want to switch with the selected node?';

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get addExitNodeTitle => 'Add exit node';

  @override
  String get addExitNodeExitNode => 'Exit node';

  @override
  String get addExitNodeDns => 'DNS';

  @override
  String get addExitNodeEmpty => 'Exit node should not be empty';

  @override
  String get addExitNodeInvalid => 'Please enter a valid Exit node';

  @override
  String get addExitNodeInvalidDns => 'Please enter a valid DNS';

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get analyticsIpAddress => 'IP Address';

  @override
  String get analyticsMyIp => 'My IP';

  @override
  String get analyticsVpnIp => 'VPN IP';

  @override
  String get analyticsDownload => 'Download';

  @override
  String get analyticsUpload => 'Upload';

  @override
  String get analyticsMinuteAgo => 'A minute ago';

  @override
  String get analyticsNow => 'Now';

  @override
  String get analyticsLogs => 'Logs';

  @override
  String get analyticsClear => 'Clear';

  @override
  String get analyticsCopy => 'Copy';

  @override
  String get analyticsCopied => 'Copied';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsDarkTheme => 'Dark Theme';

  @override
  String get settingsSplitTunneling => 'Split Tunneling';

  @override
  String get settingsOn => 'On';

  @override
  String get settingsOff => 'Off';

  @override
  String get splitTunnelingSearchApps => 'Search apps';

  @override
  String get splitTunnelingShowSystemApps => 'Show System Apps';

  @override
  String get splitTunnelingIncludedApps => 'Included Apps';

  @override
  String get splitTunnelingNoApps => 'No Apps found on this name!';

  @override
  String get settingsAutoConnect => 'Auto-connect';

  @override
  String get settingsAdBlocker => 'Ad Blocker';

  @override
  String get adBlockerDescription =>
      'Block advertisements and known tracking domains across apps connected through BelNet.';

  @override
  String get adBlockerDisconnectFirst =>
      'Please disconnect BelNet to turn the Ad Blocker on or off.';

  @override
  String get adBlockerChangeFailed =>
      'Could not change the Ad Blocker setting. Please try again.';

  @override
  String get adBlockerPrivateDnsOn =>
      'Android Private DNS is on: turn it off in Android settings so ads can be blocked';

  @override
  String get adBlockerDownloadingLists => 'Downloading filter lists…';

  @override
  String adBlockerBuiltinListRetry(String domains) {
    return 'Basic built-in list ($domains) · full lists download when online · tap to retry';
  }

  @override
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed) {
    return 'Active · $blocked blocked · $domains $updated $failed';
  }

  @override
  String adBlockerReconnectToActivate(String domains) {
    return 'Reconnect BelNet to activate · $domains';
  }

  @override
  String get adBlockerAppliesWhenConnected =>
      'Applies when BelNet is connected · updated, failed';

  @override
  String get adBlockerDisableMalwareFirst =>
      'Disable Block malware to enable Ad Blocker';

  @override
  String get adBlockerAdsTrackers => 'ads & trackers';

  @override
  String get settingsBlockMalware => 'Block malware';

  @override
  String get settingsBlockMalwareDescription =>
      'Block malicious and adult websites for apps connected through BelNet.';

  @override
  String get settingsBlockMalwareDisconnectFirst =>
      'Please disconnect BelNet to turn Block malware on or off.';

  @override
  String get settingsBlockMalwareChangeFailed =>
      'Could not change the Block malware setting. Please try again.';

  @override
  String get blockMalwareSitesLabel => 'malicious & phishing sites';

  @override
  String get blockMalwareDisableAdBlockerFirst =>
      'Disable Ad Blocker to enable Block malware';

  @override
  String get languageAppLanguage => 'App language';

  @override
  String get languageChoose => 'Choose language';

  @override
  String get languageSearchHint => 'Search language';

  @override
  String get settingsInvitePeople => 'Invite people';

  @override
  String get settingsReportIssue => 'Report an Issue';

  @override
  String get settingsAboutApp => 'About App';

  @override
  String get settingsAbout => 'About';

  @override
  String get aboutHeader => 'ABOUT BELNET';

  @override
  String get aboutBody =>
      'About BelNet\n\nBelNet is a decentralized VPN service built on top of the Beldex Network. The BelNet dVPN utilizes Beldex masternodes to route your connection. \n\nA unique onion routing protocol is used to encrypt and route your data. \n\nWhat are exit nodes?\nExit nodes on the Beldex network helps you browse the internet without exposing your IP address. They also hide your geographical location.\n\nBelNet has several uses and chief among them are,\n\nUnblockching content: Certain websites may be blocked in your region. BelNet can be used to unblock these websites. For example, a streaming platform may be restricted in your region. With BelNet, you can unblock this website, pay for the streaming service and enjoy watching the content that you love!\n\nMasking your IP & Location: The websites that you visit only see the exit node’s IP address while your IP remains concealed. It is also hidden from your Internet Service Provider (ISP), mobile network operator, and even prying regulators. Your online activity remains truly anonymous!\n\nSecurity: You are protected from hackers and malicious actors that try to steal your information. Since all data about you remains confidential when you’re browsing, there’s very little window of opportunity for bad actors to pilfer your personal and confidential information. \n\nProtects your identity: Masking your IP also protects your identity online. Your browsing history, purchase history, and any financial information is only available to you. That means, no more cookies, trackers, and relevant ads that pursue you no matter where you go.\n\nDoes BelNet block ads? \nBelNet dVPN includes an optional ad blocker. When you turn it on, it blocks ads while you browse through using BelNet.\n\nBelNet also conceals your IP address, so your browsing history stays private from the sites you visit and from third parties. If the ad blocker is off, you may still see ads, but they won’t be based on your browsing history. \n\nWhere are the current exit nodes located?\nThere are currently three active exit nodes maintained by the Beldex foundation. They are located in the Netherlands (2) and France (1).\n\nCan you set up an exit node?\nYes, anyone can set up an exit node. Check the BelNet website for complete documentation on how to set up an exit node.\n\nYou can also find the setup guide under Beldex docs.\n\nExit node contributors will be rewarded and their node will be added to the BelNet app. To add your exit node to the BelNet app, reach out to outreach@beldex.io. \n\nWhat are MN Apps? \nMN Apps are decentralized applications hosted on BelNet.\n\nMN Apps are confidentiality-focused applications and do not collect or reveal any personal information about the user.\n\nThey can be accessed only by connecting to BelNet. \n\nBelow is a sample MNApp that you can access by enabling BelNet:\nhttp://explorer.bdx/ \n\nWhat are BNS Names?\nBNS stands for Beldex Name Service. BNS names are human readable domain names on BelNet. BNS is a censorship-free, decentralized, unstoppable domain name service. \n\nIt has many utilities. For example, BNS names could be mapped to MN Apps to make them easily readable and discoverable.\n\nThe Beldex team is researching the possibility of mapping BNS names to BChat IDs and your wallet address so you can send and receive messages as well as BDX with your BNS name.\n\nBNS names end with the top level domain .bdx\n\nExample: yourname.bdx\n\nCredits: BelNet uses several protocols that were designed by the open source projects Tor, I2P, and Lokinet.';

  @override
  String get toastBootstrapDownloadFailed =>
      'Could not download network bootstrap - check your connection';

  @override
  String get toastConnectFailed =>
      'Could not establish Belnet connection. Please try again.';

  @override
  String get toastExitInvalidSwitchingDefault =>
      'Exit Node is invalid or unreachable. Switching to default Exit Node';

  @override
  String get toastSwitchingDefault => 'Switching to default Exit Node';

  @override
  String get toastExitUnreachableReconnecting =>
      'Exit node unreachable, reconnecting...';

  @override
  String get toastUnprecedentedTraffic =>
      'Unprecedented traffic with Exit node. Please change exit node and retry';

  @override
  String get toastExitSwitchUnverified => 'Could not verify exit node switch';

  @override
  String get toastNoInternet => 'No Internet. Make sure WiFi/Mobile data is on';

  @override
  String get toastDisconnectToSelect =>
      'Please disconnect the current node to select the new node';

  @override
  String get toastNodeAlreadySelected =>
      'This node is already selected.Please select another one from the list';

  @override
  String get toastDisconnectForSplitTunneling =>
      'Please disconnect the current node to modify split tunneling settings.';

  @override
  String get toastPrivateDnsProvider =>
      'Android Private DNS is set to a provider: turn it off in Android settings for ad blocking to work.';

  @override
  String get toastAdBlockerReconnect =>
      'Ad Blocker is on. Reconnect BelNet to start blocking ads.';

  @override
  String get toastCheckingLists => 'Checking filter lists for updates…';

  @override
  String get toastLogsCleared => 'Logs cleared!';

  @override
  String get toastCopied => 'Copied to clipboard!';

  @override
  String get toastInvalidExitNode => 'Please enter a valid Exit Node';

  @override
  String get errorNoInternetTitle => 'No internet connection';

  @override
  String get errorNoInternetMessage =>
      'You are not connected to the internet. Make sure WiFi/Mobile data is on.';

  @override
  String get errorBootstrapDownload =>
      'Network bootstrap could not be downloaded';

  @override
  String get errorExitTunnelNotReady => 'Exit tunnel did not become ready';

  @override
  String get errorServiceNotStarted => 'BelNet service could not be started';

  @override
  String get errorCouldNotConnect => 'Could not connect';

  @override
  String mapIpVisible(String ip) {
    return 'Your IP $ip is visible';
  }

  @override
  String get mapIpAddressVisible => 'Your IP address is visible';

  @override
  String get mapLocationUnavailable => 'Location unavailable';

  @override
  String get mapUnavailable => 'Map unavailable';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusNotProtected => 'Not protected';

  @override
  String get statusExposed => 'Exposed';

  @override
  String get statusConnectionFailed => 'Connection failed';

  @override
  String get statusSelectedNotConnected => 'Selected, not connected';

  @override
  String adBlockerReconnectDomains(String n) {
    return 'Reconnect BelNet to activate· $n domains';
  }

  @override
  String adBlockerBuiltinListFailed(String n) {
    return 'Basic built-in list ($n domains)· full lists download when online· tap to retry· last update failed';
  }

  @override
  String get analyticsNoLogs => 'No logs yet';

  @override
  String get settingsLanguage => 'Language';

  @override
  String settingsDeviceLanguage(String language) {
    return 'Device language ($language)';
  }

  @override
  String get settingsPrivacyProtection => 'Privacy & Protection';

  @override
  String settingsBlockedThisSession(String count) {
    return '$count blocked this session';
  }

  @override
  String get settingsHops => 'Hops';

  @override
  String get settingsHopsLiveSeePaths => 'Live · see your masternode paths';

  @override
  String get settingsHopsLiveBuilding => 'Live · paths being built';

  @override
  String get settingsHopsDescription =>
      'Masternodes your traffic is routed through';

  @override
  String settingsShareMessage(String url) {
    return 'Hey, I\'ve been using BelNet to browse confidentially. Try it yourself! Download it at $url';
  }

  @override
  String get languageUseDevice => 'Use device language';

  @override
  String get languageNoMatch => 'No matching language';

  @override
  String get hopsLiveBadge => 'LIVE';

  @override
  String get hopsLive => 'Live';

  @override
  String get hopsSeePaths => 'See your masternode paths';

  @override
  String get hopsPathsBeingBuilt => 'Paths being built';

  @override
  String get hopsNotConnectedTitle => 'Not connected';

  @override
  String get hopsNotConnectedText =>
      'Connect to see the masternodes your traffic is routed through. Paths are read live from BelNet while connecting and connected.';

  @override
  String get hopsFindingMasternodes => 'Finding masternodes…';

  @override
  String get hopsReadingRoutes => 'Reading routes…';

  @override
  String get hopsRoutesUnavailable => 'Routes not available';

  @override
  String get hopsNotReported =>
      'BelNet did not report its paths just now. Pull down to try again.';

  @override
  String get hopsPathsAppear => 'Paths appear here as BelNet builds them.';

  @override
  String get hopsTrafficUsesActive => 'Traffic uses the Active path';

  @override
  String get hopsUpdatedJustNow => 'updated just now';

  @override
  String hopsUpdatedSecondsAgo(int seconds) {
    return 'updated $seconds s ago';
  }

  @override
  String get hopsPullToRefresh => 'pull to refresh';

  @override
  String get hopsPathsBuilt => 'Paths built';

  @override
  String get hopsReady => 'Ready';

  @override
  String get hopsHopsEach => 'Hops each';

  @override
  String get hopsActive => 'Active';

  @override
  String get hopsStandby => 'Standby';

  @override
  String get hopsBuilding => 'Building';

  @override
  String hopsPath(int index) {
    return 'Path $index';
  }

  @override
  String get hopsYourDevice => 'Your device';

  @override
  String get hopsTrafficEnters => 'Traffic enters the tunnel here';

  @override
  String get hopsAddressNotReported => 'Address not reported';

  @override
  String hopsRelay(int number) {
    return 'Relay $number';
  }

  @override
  String get hopsExitNodeSubtitle =>
      'Exit node · traffic reaches the internet here';

  @override
  String get hopsBelnetNetwork => 'BelNet network';

  @override
  String get hopsPathEndSubtitle =>
      'Path end · used to reach the exit and services';

  @override
  String get adBlockerTurnOnToDownload =>
      'Turn on the Ad Blocker to download its filter lists.';

  @override
  String get adBlockerStatBlocked => 'Ads & trackers\nblocked';

  @override
  String get adBlockerStatDomains => 'Domains in\nfilter lists';

  @override
  String get adBlockerStatDataSaved => 'Data saved\nthis session';

  @override
  String get adBlockerFilterLists => 'Filter lists';

  @override
  String adBlockerFilterListsCount(int count) {
    return 'Filter lists ($count)';
  }

  @override
  String get adBlockerCheckForUpdates => 'Check for updates';

  @override
  String get adBlockerListsInfo =>
      'Lists download once and update automatically every 24 hours.';

  @override
  String get adBlockerBasicListFailed =>
      'Couldn\'t download filter lists · using a basic list · tap ⟳ to retry';

  @override
  String get adBlockerBasicListWaiting =>
      'Using a basic list until the filter lists download';

  @override
  String get adBlockerActiveProtecting => 'Active · protecting connected apps';

  @override
  String get adBlockerReconnectToApply => 'Reconnect BelNet to activate';

  @override
  String get adBlockerOnWhenConnected =>
      'On · protects apps when BelNet is connected';

  @override
  String get adBlockerSourceDownloading => 'Downloading…';

  @override
  String adBlockerSourceDownloadingPercent(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get adBlockerSourceWaiting => 'Waiting';

  @override
  String adBlockerSourceDomains(String count) {
    return '$count domains';
  }

  @override
  String adBlockerSourceUpdated(String ago) {
    return 'updated $ago';
  }

  @override
  String get adBlockerSourceLastUpdateFailed => 'last update failed';

  @override
  String get adBlockerSourceFailed => 'Download failed · will retry';

  @override
  String get adBlockerSourceNotDownloaded => 'Not downloaded yet';

  @override
  String get timeJustNow => 'just now';

  @override
  String timeMinutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String timeDaysAgo(int n) {
    return '$n d ago';
  }

  @override
  String get homeProtection => 'PROTECTION';

  @override
  String protectionDisconnectFirst(String feature) {
    return 'Please disconnect BelNet to turn $feature on or off.';
  }

  @override
  String get commonRetry => 'Retry';

  @override
  String get exitNodeLoadFailed => 'Couldn\'t load the exit nodes';
}
