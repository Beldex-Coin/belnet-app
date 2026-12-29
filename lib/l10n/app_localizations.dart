import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('ar'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh')
  ];

  /// Welcome screen: tagline under the BelNet banner
  ///
  /// In en, this message translates to:
  /// **'Decentralised VPN by Beldex'**
  String get welcomeTagline;

  /// Welcome screen: description
  ///
  /// In en, this message translates to:
  /// **'Your traffic hops through Beldex Masternodes, so no one can see where you go'**
  String get welcomeDescription;

  /// Welcome screen: Next button
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get welcomeNext;

  /// Main screen: connect
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get homeConnect;

  /// Main screen: add exit node
  ///
  /// In en, this message translates to:
  /// **'Add exit node'**
  String get homeAddExitNode;

  /// Main screen: status label
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get homeStatus;

  /// Main screen: status connecting
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get homeConnecting;

  /// Main screen: status connected
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get homeConnected;

  /// Main screen: status disconnected
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get homeDisconnected;

  /// Main screen: upload
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get homeUpload;

  /// Main screen: download
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get homeDownload;

  /// Main screen: while the country is looked up
  ///
  /// In en, this message translates to:
  /// **'Fetching country…'**
  String get homeFetchingCountry;

  /// Main screen: disconnecting…
  ///
  /// In en, this message translates to:
  /// **'Disconnecting…'**
  String get homeDisconnectingEllipsis;

  /// Main screen: your location
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get homeYourLocation;

  /// Main screen: location
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get homeLocation;

  /// Main screen: VPN exit server
  ///
  /// In en, this message translates to:
  /// **'VPN exit server'**
  String get homeVpnExitServer;

  /// Main screen: connect button (capitals)
  ///
  /// In en, this message translates to:
  /// **'CONNECT'**
  String get homeConnectButton;

  /// Main screen: connecting button (capitals)
  ///
  /// In en, this message translates to:
  /// **'CONNECTING'**
  String get homeConnectingButton;

  /// Main screen: disconnect button (capitals)
  ///
  /// In en, this message translates to:
  /// **'DISCONNECT'**
  String get homeDisconnectButton;

  /// Main screen: disconnecting button (capitals)
  ///
  /// In en, this message translates to:
  /// **'DISCONNECTING'**
  String get homeDisconnectingButton;

  /// Main screen: session time label (capitals)
  ///
  /// In en, this message translates to:
  /// **'SESSION'**
  String get homeSession;

  /// Main screen: download label (capitals)
  ///
  /// In en, this message translates to:
  /// **'DOWNLOAD'**
  String get homeDownloadLabel;

  /// Main screen: upload label (capitals)
  ///
  /// In en, this message translates to:
  /// **'UPLOAD'**
  String get homeUploadLabel;

  /// Change node: title
  ///
  /// In en, this message translates to:
  /// **'Change Node'**
  String get changeNodeTitle;

  /// Change node: Beldex nodes group
  ///
  /// In en, this message translates to:
  /// **'Beldex Nodes'**
  String get changeNodeBeldexNodes;

  /// Change node: contributor nodes group
  ///
  /// In en, this message translates to:
  /// **'Contributor Nodes'**
  String get changeNodeContributorNodes;

  /// Change node / toast: exit node switched
  ///
  /// In en, this message translates to:
  /// **'Exit node switched successfully'**
  String get changeNodeSwitched;

  /// Change node: switch dialog title
  ///
  /// In en, this message translates to:
  /// **'Switch Node'**
  String get changeNodeSwitchTitle;

  /// Change node: switch dialog question
  ///
  /// In en, this message translates to:
  /// **'Do you want to switch with the selected node?'**
  String get changeNodeSwitchConfirm;

  /// Button: OK
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// Button: Cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Add exit node screen: title
  ///
  /// In en, this message translates to:
  /// **'Add exit node'**
  String get addExitNodeTitle;

  /// Add exit node screen: exit node field
  ///
  /// In en, this message translates to:
  /// **'Exit node'**
  String get addExitNodeExitNode;

  /// Add exit node screen: DNS field
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get addExitNodeDns;

  /// Add exit node: exit node empty
  ///
  /// In en, this message translates to:
  /// **'Exit node should not be empty'**
  String get addExitNodeEmpty;

  /// Add exit node: invalid exit node
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid Exit node'**
  String get addExitNodeInvalid;

  /// Add exit node: invalid DNS
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid DNS'**
  String get addExitNodeInvalidDns;

  /// Analytics screen: title
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsTitle;

  /// Analytics: IP address card
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get analyticsIpAddress;

  /// Analytics: my IP
  ///
  /// In en, this message translates to:
  /// **'My IP'**
  String get analyticsMyIp;

  /// Analytics: VPN IP
  ///
  /// In en, this message translates to:
  /// **'VPN IP'**
  String get analyticsVpnIp;

  /// Analytics: chart legend download
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get analyticsDownload;

  /// Analytics: chart legend upload
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get analyticsUpload;

  /// Analytics: chart start label
  ///
  /// In en, this message translates to:
  /// **'A minute ago'**
  String get analyticsMinuteAgo;

  /// Analytics: chart end label
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get analyticsNow;

  /// Analytics: Logs section title
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get analyticsLogs;

  /// Analytics: clear logs button
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get analyticsClear;

  /// Analytics: copy logs button
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get analyticsCopy;

  /// Analytics: copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get analyticsCopied;

  /// Settings screen: title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings: section header
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// Settings: dark theme switch
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get settingsDarkTheme;

  /// Settings: split tunneling row and screen title
  ///
  /// In en, this message translates to:
  /// **'Split Tunneling'**
  String get settingsSplitTunneling;

  /// Status: turned on
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsOn;

  /// Status: turned off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsOff;

  /// Split tunneling: search box
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get splitTunnelingSearchApps;

  /// Split tunneling: show system apps
  ///
  /// In en, this message translates to:
  /// **'Show System Apps'**
  String get splitTunnelingShowSystemApps;

  /// Split tunneling: included apps
  ///
  /// In en, this message translates to:
  /// **'Included Apps'**
  String get splitTunnelingIncludedApps;

  /// Split tunneling: no app matches the search
  ///
  /// In en, this message translates to:
  /// **'No Apps found on this name!'**
  String get splitTunnelingNoApps;

  /// Settings: auto-connect switch
  ///
  /// In en, this message translates to:
  /// **'Auto-connect'**
  String get settingsAutoConnect;

  /// Settings: Ad Blocker row and screen title
  ///
  /// In en, this message translates to:
  /// **'Ad Blocker'**
  String get settingsAdBlocker;

  /// Ad Blocker: description
  ///
  /// In en, this message translates to:
  /// **'Block advertisements and known tracking domains across apps connected through BelNet.'**
  String get adBlockerDescription;

  /// Ad Blocker: toggled while connected
  ///
  /// In en, this message translates to:
  /// **'Please disconnect BelNet to turn the Ad Blocker on or off.'**
  String get adBlockerDisconnectFirst;

  /// Ad Blocker: setting could not be changed
  ///
  /// In en, this message translates to:
  /// **'Could not change the Ad Blocker setting. Please try again.'**
  String get adBlockerChangeFailed;

  /// Ad Blocker: Android Private DNS bypasses blocking
  ///
  /// In en, this message translates to:
  /// **'Android Private DNS is on: turn it off in Android settings so ads can be blocked'**
  String get adBlockerPrivateDnsOn;

  /// Ad Blocker: downloading filter lists
  ///
  /// In en, this message translates to:
  /// **'Downloading filter lists…'**
  String get adBlockerDownloadingLists;

  /// Ad Blocker: basic list in use, {domains} = e.g. "12,345 domains"
  ///
  /// In en, this message translates to:
  /// **'Basic built-in list ({domains}) · full lists download when online · tap to retry'**
  String adBlockerBuiltinListRetry(String domains);

  /// Ad Blocker: active status; {blocked} count, {domains} e.g. "120,345 domains", {updated} e.g. " · updated 2 h ago", {failed} e.g. " · last update failed"
  ///
  /// In en, this message translates to:
  /// **'Active · {blocked} blocked · {domains} {updated} {failed}'**
  String adBlockerActiveStatus(
      String blocked, String domains, String updated, String failed);

  /// Ad Blocker: reconnect needed; {domains} e.g. "120,345 domains"
  ///
  /// In en, this message translates to:
  /// **'Reconnect BelNet to activate · {domains}'**
  String adBlockerReconnectToActivate(String domains);

  /// Ad Blocker: applies when connected
  ///
  /// In en, this message translates to:
  /// **'Applies when BelNet is connected · updated, failed'**
  String get adBlockerAppliesWhenConnected;

  /// Ad Blocker: Block malware is on
  ///
  /// In en, this message translates to:
  /// **'Disable Block malware to enable Ad Blocker'**
  String get adBlockerDisableMalwareFirst;

  /// Ad Blocker: what is blocked
  ///
  /// In en, this message translates to:
  /// **'ads & trackers'**
  String get adBlockerAdsTrackers;

  /// Settings: Block malware title
  ///
  /// In en, this message translates to:
  /// **'Block malware'**
  String get settingsBlockMalware;

  /// Block malware: description
  ///
  /// In en, this message translates to:
  /// **'Block malicious and adult websites for apps connected through BelNet.'**
  String get settingsBlockMalwareDescription;

  /// Block malware: toggled while connected
  ///
  /// In en, this message translates to:
  /// **'Please disconnect BelNet to turn Block malware on or off.'**
  String get settingsBlockMalwareDisconnectFirst;

  /// Block malware: setting could not be changed
  ///
  /// In en, this message translates to:
  /// **'Could not change the Block malware setting. Please try again.'**
  String get settingsBlockMalwareChangeFailed;

  /// Block malware: what is blocked
  ///
  /// In en, this message translates to:
  /// **'malicious & phishing sites'**
  String get blockMalwareSitesLabel;

  /// Block malware: Ad Blocker is on
  ///
  /// In en, this message translates to:
  /// **'Disable Ad Blocker to enable Block malware'**
  String get blockMalwareDisableAdBlockerFirst;

  /// Language: app language
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get languageAppLanguage;

  /// Language: choose language
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get languageChoose;

  /// Language screen: search box hint
  ///
  /// In en, this message translates to:
  /// **'Search language'**
  String get languageSearchHint;

  /// Settings: invite people
  ///
  /// In en, this message translates to:
  /// **'Invite people'**
  String get settingsInvitePeople;

  /// Settings: report an issue
  ///
  /// In en, this message translates to:
  /// **'Report an Issue'**
  String get settingsReportIssue;

  /// Settings: About App section header
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get settingsAboutApp;

  /// Settings: About row and screen title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// About screen: heading (capitals)
  ///
  /// In en, this message translates to:
  /// **'ABOUT BELNET'**
  String get aboutHeader;

  /// About screen: full text (paragraphs separated by blank lines)
  ///
  /// In en, this message translates to:
  /// **'About BelNet\n\nBelNet is a decentralized VPN service built on top of the Beldex Network. The BelNet dVPN utilizes Beldex masternodes to route your connection. \n\nA unique onion routing protocol is used to encrypt and route your data. \n\nWhat are exit nodes?\nExit nodes on the Beldex network helps you browse the internet without exposing your IP address. They also hide your geographical location.\n\nBelNet has several uses and chief among them are,\n\nUnblockching content: Certain websites may be blocked in your region. BelNet can be used to unblock these websites. For example, a streaming platform may be restricted in your region. With BelNet, you can unblock this website, pay for the streaming service and enjoy watching the content that you love!\n\nMasking your IP & Location: The websites that you visit only see the exit node’s IP address while your IP remains concealed. It is also hidden from your Internet Service Provider (ISP), mobile network operator, and even prying regulators. Your online activity remains truly anonymous!\n\nSecurity: You are protected from hackers and malicious actors that try to steal your information. Since all data about you remains confidential when you’re browsing, there’s very little window of opportunity for bad actors to pilfer your personal and confidential information. \n\nProtects your identity: Masking your IP also protects your identity online. Your browsing history, purchase history, and any financial information is only available to you. That means, no more cookies, trackers, and relevant ads that pursue you no matter where you go.\n\nDoes BelNet block ads? \nBelNet dVPN includes an optional ad blocker. When you turn it on, it blocks ads while you browse through using BelNet.\n\nBelNet also conceals your IP address, so your browsing history stays private from the sites you visit and from third parties. If the ad blocker is off, you may still see ads, but they won’t be based on your browsing history. \n\nWhere are the current exit nodes located?\nThere are currently three active exit nodes maintained by the Beldex foundation. They are located in the Netherlands (2) and France (1).\n\nCan you set up an exit node?\nYes, anyone can set up an exit node. Check the BelNet website for complete documentation on how to set up an exit node.\n\nYou can also find the setup guide under Beldex docs.\n\nExit node contributors will be rewarded and their node will be added to the BelNet app. To add your exit node to the BelNet app, reach out to outreach@beldex.io. \n\nWhat are MN Apps? \nMN Apps are decentralized applications hosted on BelNet.\n\nMN Apps are confidentiality-focused applications and do not collect or reveal any personal information about the user.\n\nThey can be accessed only by connecting to BelNet. \n\nBelow is a sample MNApp that you can access by enabling BelNet:\nhttp://explorer.bdx/ \n\nWhat are BNS Names?\nBNS stands for Beldex Name Service. BNS names are human readable domain names on BelNet. BNS is a censorship-free, decentralized, unstoppable domain name service. \n\nIt has many utilities. For example, BNS names could be mapped to MN Apps to make them easily readable and discoverable.\n\nThe Beldex team is researching the possibility of mapping BNS names to BChat IDs and your wallet address so you can send and receive messages as well as BDX with your BNS name.\n\nBNS names end with the top level domain .bdx\n\nExample: yourname.bdx\n\nCredits: BelNet uses several protocols that were designed by the open source projects Tor, I2P, and Lokinet.'**
  String get aboutBody;

  /// Toast: bootstrap download failed
  ///
  /// In en, this message translates to:
  /// **'Could not download network bootstrap - check your connection'**
  String get toastBootstrapDownloadFailed;

  /// Toast: connection failed
  ///
  /// In en, this message translates to:
  /// **'Could not establish Belnet connection. Please try again.'**
  String get toastConnectFailed;

  /// Toast: exit node invalid, switching to default
  ///
  /// In en, this message translates to:
  /// **'Exit Node is invalid or unreachable. Switching to default Exit Node'**
  String get toastExitInvalidSwitchingDefault;

  /// Toast: switching to default exit node
  ///
  /// In en, this message translates to:
  /// **'Switching to default Exit Node'**
  String get toastSwitchingDefault;

  /// Toast: exit unreachable, reconnecting
  ///
  /// In en, this message translates to:
  /// **'Exit node unreachable, reconnecting...'**
  String get toastExitUnreachableReconnecting;

  /// Toast: too much traffic on exit node
  ///
  /// In en, this message translates to:
  /// **'Unprecedented traffic with Exit node. Please change exit node and retry'**
  String get toastUnprecedentedTraffic;

  /// Toast: exit switch not verified
  ///
  /// In en, this message translates to:
  /// **'Could not verify exit node switch'**
  String get toastExitSwitchUnverified;

  /// Toast: no internet
  ///
  /// In en, this message translates to:
  /// **'No Internet. Make sure WiFi/Mobile data is on'**
  String get toastNoInternet;

  /// Toast: disconnect before selecting a node
  ///
  /// In en, this message translates to:
  /// **'Please disconnect the current node to select the new node'**
  String get toastDisconnectToSelect;

  /// Toast: node already selected
  ///
  /// In en, this message translates to:
  /// **'This node is already selected.Please select another one from the list'**
  String get toastNodeAlreadySelected;

  /// Toast: disconnect before changing split tunneling
  ///
  /// In en, this message translates to:
  /// **'Please disconnect the current node to modify split tunneling settings.'**
  String get toastDisconnectForSplitTunneling;

  /// Toast: Android Private DNS set to a provider
  ///
  /// In en, this message translates to:
  /// **'Android Private DNS is set to a provider: turn it off in Android settings for ad blocking to work.'**
  String get toastPrivateDnsProvider;

  /// Toast: Ad Blocker on, reconnect
  ///
  /// In en, this message translates to:
  /// **'Ad Blocker is on. Reconnect BelNet to start blocking ads.'**
  String get toastAdBlockerReconnect;

  /// Toast: checking filter lists
  ///
  /// In en, this message translates to:
  /// **'Checking filter lists for updates…'**
  String get toastCheckingLists;

  /// Toast: logs cleared
  ///
  /// In en, this message translates to:
  /// **'Logs cleared!'**
  String get toastLogsCleared;

  /// Toast: copied to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard!'**
  String get toastCopied;

  /// Toast: invalid exit node
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid Exit Node'**
  String get toastInvalidExitNode;

  /// Dialog: no internet title
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get errorNoInternetTitle;

  /// Dialog: no internet message
  ///
  /// In en, this message translates to:
  /// **'You are not connected to the internet. Make sure WiFi/Mobile data is on.'**
  String get errorNoInternetMessage;

  /// Error: bootstrap not downloaded
  ///
  /// In en, this message translates to:
  /// **'Network bootstrap could not be downloaded'**
  String get errorBootstrapDownload;

  /// Error: exit tunnel not ready
  ///
  /// In en, this message translates to:
  /// **'Exit tunnel did not become ready'**
  String get errorExitTunnelNotReady;

  /// Error: service not started
  ///
  /// In en, this message translates to:
  /// **'BelNet service could not be started'**
  String get errorServiceNotStarted;

  /// Error: could not connect
  ///
  /// In en, this message translates to:
  /// **'Could not connect'**
  String get errorCouldNotConnect;

  /// Map: your IP is visible; {ip} the address
  ///
  /// In en, this message translates to:
  /// **'Your IP {ip} is visible'**
  String mapIpVisible(String ip);

  /// Map: your IP address is visible
  ///
  /// In en, this message translates to:
  /// **'Your IP address is visible'**
  String get mapIpAddressVisible;

  /// Map: location unavailable
  ///
  /// In en, this message translates to:
  /// **'Location unavailable'**
  String get mapLocationUnavailable;

  /// Map: map unavailable
  ///
  /// In en, this message translates to:
  /// **'Map unavailable'**
  String get mapUnavailable;

  /// Status: failed
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// Status: not protected
  ///
  /// In en, this message translates to:
  /// **'Not protected'**
  String get statusNotProtected;

  /// Status: exposed
  ///
  /// In en, this message translates to:
  /// **'Exposed'**
  String get statusExposed;

  /// Status: connection failed
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get statusConnectionFailed;

  /// Status: exit selected, not connected
  ///
  /// In en, this message translates to:
  /// **'Selected, not connected'**
  String get statusSelectedNotConnected;

  /// Ad Blocker: reconnect to activate; {n} number of domains
  ///
  /// In en, this message translates to:
  /// **'Reconnect BelNet to activate· {n} domains'**
  String adBlockerReconnectDomains(String n);

  /// Ad Blocker: basic list, last update failed; {n} number of domains
  ///
  /// In en, this message translates to:
  /// **'Basic built-in list ({n} domains)· full lists download when online· tap to retry· last update failed'**
  String adBlockerBuiltinListFailed(String n);

  /// Analytics: no logs yet
  ///
  /// In en, this message translates to:
  /// **'No logs yet'**
  String get analyticsNoLogs;

  /// Settings row and Language screen title
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Language row subtitle when the device language is used
  ///
  /// In en, this message translates to:
  /// **'Device language ({language})'**
  String settingsDeviceLanguage(String language);

  /// Settings section header
  ///
  /// In en, this message translates to:
  /// **'Privacy & Protection'**
  String get settingsPrivacyProtection;

  /// Ad Blocker row: number of blocked requests since connecting
  ///
  /// In en, this message translates to:
  /// **'{count} blocked this session'**
  String settingsBlockedThisSession(String count);

  /// Settings row and screen title: the masternodes the traffic goes through
  ///
  /// In en, this message translates to:
  /// **'Hops'**
  String get settingsHops;

  /// Hops row subtitle while connected
  ///
  /// In en, this message translates to:
  /// **'Live · see your masternode paths'**
  String get settingsHopsLiveSeePaths;

  /// Hops row subtitle while the paths are being built
  ///
  /// In en, this message translates to:
  /// **'Live · paths being built'**
  String get settingsHopsLiveBuilding;

  /// Hops row subtitle while disconnected
  ///
  /// In en, this message translates to:
  /// **'Masternodes your traffic is routed through'**
  String get settingsHopsDescription;

  /// Text shared by Invite People
  ///
  /// In en, this message translates to:
  /// **'Hey, I\'ve been using BelNet to browse confidentially. Try it yourself! Download it at {url}'**
  String settingsShareMessage(String url);

  /// Language screen: switch to follow the phone's language
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get languageUseDevice;

  /// Language screen: nothing matches the search
  ///
  /// In en, this message translates to:
  /// **'No matching language'**
  String get languageNoMatch;

  /// Hops screen: badge in the header while paths are read live (capitals)
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get hopsLiveBadge;

  /// Settings > Hops row: green 'Live' before the description
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get hopsLive;

  /// Settings > Hops row while connected (after 'Live · ')
  ///
  /// In en, this message translates to:
  /// **'See your masternode paths'**
  String get hopsSeePaths;

  /// Settings > Hops row while connecting (after 'Live · ')
  ///
  /// In en, this message translates to:
  /// **'Paths being built'**
  String get hopsPathsBeingBuilt;

  /// Hops screen: title when BelNet is not connected
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get hopsNotConnectedTitle;

  /// Hops screen: text when BelNet is not connected
  ///
  /// In en, this message translates to:
  /// **'Connect to see the masternodes your traffic is routed through. Paths are read live from BelNet while connecting and connected.'**
  String get hopsNotConnectedText;

  /// Hops screen: while connecting, before paths exist
  ///
  /// In en, this message translates to:
  /// **'Finding masternodes…'**
  String get hopsFindingMasternodes;

  /// Hops screen: while the paths are read
  ///
  /// In en, this message translates to:
  /// **'Reading routes…'**
  String get hopsReadingRoutes;

  /// Hops screen: paths could not be read
  ///
  /// In en, this message translates to:
  /// **'Routes not available'**
  String get hopsRoutesUnavailable;

  /// Hops screen: text when the paths could not be read
  ///
  /// In en, this message translates to:
  /// **'BelNet did not report its paths just now. Pull down to try again.'**
  String get hopsNotReported;

  /// Hops screen: text while waiting for paths
  ///
  /// In en, this message translates to:
  /// **'Paths appear here as BelNet builds them.'**
  String get hopsPathsAppear;

  /// Hops screen: caption, first part ('Active' is the path state chip)
  ///
  /// In en, this message translates to:
  /// **'Traffic uses the Active path'**
  String get hopsTrafficUsesActive;

  /// Hops screen: caption, refreshed less than 3 s ago
  ///
  /// In en, this message translates to:
  /// **'updated just now'**
  String get hopsUpdatedJustNow;

  /// Hops screen: caption, seconds since the last refresh
  ///
  /// In en, this message translates to:
  /// **'updated {seconds} s ago'**
  String hopsUpdatedSecondsAgo(int seconds);

  /// Hops screen: caption, last part
  ///
  /// In en, this message translates to:
  /// **'pull to refresh'**
  String get hopsPullToRefresh;

  /// Hops screen: tile label, number of paths
  ///
  /// In en, this message translates to:
  /// **'Paths built'**
  String get hopsPathsBuilt;

  /// Hops screen: tile label, number of established paths
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get hopsReady;

  /// Hops screen: tile label, relays per path
  ///
  /// In en, this message translates to:
  /// **'Hops each'**
  String get hopsHopsEach;

  /// Hops screen: chip, the path traffic uses
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get hopsActive;

  /// Hops screen: chip, a ready path not in use
  ///
  /// In en, this message translates to:
  /// **'Standby'**
  String get hopsStandby;

  /// Hops screen: chip, a path still being built
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get hopsBuilding;

  /// Hops screen: path card title
  ///
  /// In en, this message translates to:
  /// **'Path {index}'**
  String hopsPath(int index);

  /// Hops screen: first stop of a path
  ///
  /// In en, this message translates to:
  /// **'Your device'**
  String get hopsYourDevice;

  /// Hops screen: under 'Your device'
  ///
  /// In en, this message translates to:
  /// **'Traffic enters the tunnel here'**
  String get hopsTrafficEnters;

  /// Hops screen: relay without an IP address
  ///
  /// In en, this message translates to:
  /// **'Address not reported'**
  String get hopsAddressNotReported;

  /// Hops screen: relay number (followed by its router id)
  ///
  /// In en, this message translates to:
  /// **'Relay {number}'**
  String hopsRelay(int number);

  /// Hops screen: under the exit node name
  ///
  /// In en, this message translates to:
  /// **'Exit node · traffic reaches the internet here'**
  String get hopsExitNodeSubtitle;

  /// Hops screen: end of a path that doesn't go to the exit
  ///
  /// In en, this message translates to:
  /// **'BelNet network'**
  String get hopsBelnetNetwork;

  /// Hops screen: under 'BelNet network'
  ///
  /// In en, this message translates to:
  /// **'Path end · used to reach the exit and services'**
  String get hopsPathEndSubtitle;

  /// Ad Blocker: toast when refresh is tapped while it is off
  ///
  /// In en, this message translates to:
  /// **'Turn on the Ad Blocker to download its filter lists.'**
  String get adBlockerTurnOnToDownload;

  /// Ad Blocker: counter label (two lines)
  ///
  /// In en, this message translates to:
  /// **'Ads & trackers\nblocked'**
  String get adBlockerStatBlocked;

  /// Ad Blocker: counter label (two lines)
  ///
  /// In en, this message translates to:
  /// **'Domains in\nfilter lists'**
  String get adBlockerStatDomains;

  /// Ad Blocker: counter label (two lines)
  ///
  /// In en, this message translates to:
  /// **'Data saved\nthis session'**
  String get adBlockerStatDataSaved;

  /// Ad Blocker: filter lists section title
  ///
  /// In en, this message translates to:
  /// **'Filter lists'**
  String get adBlockerFilterLists;

  /// Ad Blocker: filter lists section title with the number of lists
  ///
  /// In en, this message translates to:
  /// **'Filter lists ({count})'**
  String adBlockerFilterListsCount(int count);

  /// Ad Blocker: refresh button tooltip
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get adBlockerCheckForUpdates;

  /// Ad Blocker: note under the lists while off
  ///
  /// In en, this message translates to:
  /// **'Lists download once and update automatically every 24 hours.'**
  String get adBlockerListsInfo;

  /// Ad Blocker status: lists could not be downloaded (⟳ is the refresh button)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download filter lists · using a basic list · tap ⟳ to retry'**
  String get adBlockerBasicListFailed;

  /// Ad Blocker status: basic list in use
  ///
  /// In en, this message translates to:
  /// **'Using a basic list until the filter lists download'**
  String get adBlockerBasicListWaiting;

  /// Ad Blocker status: on and blocking
  ///
  /// In en, this message translates to:
  /// **'Active · protecting connected apps'**
  String get adBlockerActiveProtecting;

  /// Ad Blocker status: needs a reconnect
  ///
  /// In en, this message translates to:
  /// **'Reconnect BelNet to activate'**
  String get adBlockerReconnectToApply;

  /// Ad Blocker status: on, BelNet not connected
  ///
  /// In en, this message translates to:
  /// **'On · protects apps when BelNet is connected'**
  String get adBlockerOnWhenConnected;

  /// Filter list row: downloading
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get adBlockerSourceDownloading;

  /// Filter list row: downloading with progress
  ///
  /// In en, this message translates to:
  /// **'Downloading… {percent}%'**
  String adBlockerSourceDownloadingPercent(int percent);

  /// Filter list row: waiting for its turn
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get adBlockerSourceWaiting;

  /// Filter list row: number of domains (already formatted, e.g. 12,345)
  ///
  /// In en, this message translates to:
  /// **'{count} domains'**
  String adBlockerSourceDomains(String count);

  /// Filter list row: when it was updated; {ago} is timeJustNow / timeMinutesAgo / ...
  ///
  /// In en, this message translates to:
  /// **'updated {ago}'**
  String adBlockerSourceUpdated(String ago);

  /// Filter list row: last update failed
  ///
  /// In en, this message translates to:
  /// **'last update failed'**
  String get adBlockerSourceLastUpdateFailed;

  /// Filter list row: download failed
  ///
  /// In en, this message translates to:
  /// **'Download failed · will retry'**
  String get adBlockerSourceFailed;

  /// Filter list row: not downloaded
  ///
  /// In en, this message translates to:
  /// **'Not downloaded yet'**
  String get adBlockerSourceNotDownloaded;

  /// Time: less than a minute ago
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get timeJustNow;

  /// Time: minutes ago
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String timeMinutesAgo(int n);

  /// Time: hours ago
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String timeHoursAgo(int n);

  /// Time: days ago
  ///
  /// In en, this message translates to:
  /// **'{n} d ago'**
  String timeDaysAgo(int n);

  /// Home panel: section label (capitals)
  ///
  /// In en, this message translates to:
  /// **'PROTECTION'**
  String get homeProtection;

  /// Home panel toast; {feature} is 'Ad Blocker' or 'Block malware' (translated)
  ///
  /// In en, this message translates to:
  /// **'Please disconnect BelNet to turn {feature} on or off.'**
  String protectionDisconnectFirst(String feature);

  /// Button: try the failed action again (No internet screen, Change node list)
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// Change node: the exit node list could not be loaded
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the exit nodes'**
  String get exitNodeLoadFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'af',
        'ar',
        'da',
        'de',
        'en',
        'es',
        'fi',
        'fil',
        'fr',
        'id',
        'it',
        'ja',
        'ko',
        'ms',
        'nl',
        'pt',
        'ru',
        'th',
        'tr',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'ar':
      return AppLocalizationsAr();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
