import 'dart:async';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:belnet_mobile/l10n/app_localizations.dart';
import 'package:belnet_mobile/bottom_nav_bar.dart';
import 'package:belnet_mobile/node_provider.dart';
import 'package:belnet_mobile/src/app_list_provider.dart';
import 'package:belnet_mobile/src/map/vpn_map_provider.dart';
import 'package:belnet_mobile/src/model/exitnodeCategoryModel.dart' as exitNodeModel;
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/providers/ad_blocker_provider.dart';
import 'package:belnet_mobile/src/providers/language_provider.dart';
import 'package:belnet_mobile/src/providers/auto_connect_provider.dart';
import 'package:belnet_mobile/src/providers/block_malware_provider.dart';
import 'package:belnet_mobile/src/providers/internet_checking_provider.dart';
import 'package:belnet_mobile/src/providers/introstate_provider.dart';
import 'package:belnet_mobile/src/providers/ip_provider.dart';
import 'package:belnet_mobile/src/providers/loader_provider.dart';
import 'package:belnet_mobile/src/providers/log_provider.dart';
import 'package:belnet_mobile/src/providers/speed_chart_provider.dart';
import 'package:belnet_mobile/src/providers/tunnel_health_provider.dart';
import 'package:belnet_mobile/src/providers/vpn_provider.dart';
import 'package:belnet_mobile/src/splash_screen.dart';
import 'package:belnet_mobile/src/utils/styles.dart';
import 'package:belnet_mobile/src/widget/notifications_controller.dart';
import 'package:flutter/material.dart';
import 'package:belnet_lib/belnet_lib.dart';
import 'package:belnet_mobile/src/settings.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart' as pr;
//Global variables

bool netValue = true;
bool isClick = false;
bool loading = false;
bool isOpen = false;
bool isCheckLoad = false;
var isAddExitStatus;
int counter = 1;
// these data just for testing purpose
List<String> customExitAdd = [];
void main() async {
  //Load settings
  WidgetsFlutterBinding.ensureInitialized();
  await Settings.getInstance()!.initialize();
  // Saved Ad Blocker preference, so Settings shows the right switch
  // position immediately after the app is reopened.
  await AdBlockerProvider.preload();
  // Saved app language (Settings > Language), so the first frame is
  // already in the chosen language and not the phone's.
  await LanguageProvider.preload();
  await BlockMalwareProvider.preload();

  // await LocalNotificationService.initializedNotification();
  await AwesomeNotifications()
      .initialize("resource://drawable/res_notification_app_icon", [
    NotificationChannel(
        channelGroupKey: "basic_channel_group",
        channelKey: "belnets_channel",
        channelName: "Belnet notification",
        channelDescription: "Belnet notification channel",
        //icon: "assets/images/belnet_ic.png",
        locked: true,
        importance: NotificationImportance.Low)
  ], channelGroups: [
    NotificationChannelGroup(
        channelGroupKey: "basic_channel_group", channelGroupName: "Basic group")
  ]);
  bool isNotificationAllowed =
      await AwesomeNotifications().isNotificationAllowed();
  if (!isNotificationAllowed) {
    AwesomeNotifications().requestPermissionToSendNotifications();
  }
  //Paint .enableDithering = true;
  //pr.Provider.debugCheckInvalidValueType = null;

  // Prefetch/refresh the bootstrap router snapshot in the background so
  // prepareConnection() rarely has to download it on the connect path
  // (fire-and-forget; never blocks startup, never throws).
  unawaited(BelnetLib.refreshBootstrapIfStale());

  runApp(ProviderScope(child: BelnetApp()));
}

List<exitNodeModel.ExitNodeDataList> ranExitData = [];
List ids = [];
var selectedId;
var exitName = "", exitIcon = "";
List<exitNodeModel.ExitNodeDataList> exitData = [];

class BelnetApp extends StatefulWidget {
  @override
  State<BelnetApp> createState() => _BelnetAppState();
}

class _BelnetAppState extends State<BelnetApp>  with WidgetsBindingObserver{
  // This widget is the root of your application.

  AppModel appModel = new AppModel();
  bool canHideSplash = false;
  void _initAppTheme() async {
    appModel.darkTheme = await appModel.appPreference.getTheme();
  }

  @override
  void initState() {
    super.initState();
    // Draw behind the status and navigation bars on every Android version.
    // Android 15+ (targetSdk 35+) forces this anyway. Don't pass statusBarColor /
    // systemNavigationBarColor: they call Window.setStatusBarColor and
    // setNavigationBarColor, which Play flags as deprecated edge-to-edge APIs.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    WidgetsBinding.instance.addObserver(this);
    checkShowSpalsh();
   // getRandomExitData();
    _initAppTheme();
  }





checkShowSpalsh()async{
  setState(() { });
  print('THE SPLASH SCREEN HIDE OR NOT');
  var isRun = await BelnetLib.isRunning;
  if(isRun){
    setState(() {
           canHideSplash = true;
    });
      print('THE SPLASH SCREEN HIDE OR NOT 11 $isRun --- $canHideSplash');
    
  }else{

    canHideSplash = false;
      print('THE SPLASH SCREEN HIDE OR NOT 22 $isRun --- $canHideSplash');

  }
}








//////////////////////////////////////////////////////////////////////////////

  // getRandomExitData() async {
  //   SharedPreferences preferences = await SharedPreferences.getInstance();

  //   // setState(() {
  //   //   customExitAdd = preferences.getStringList("customData")!; //for custom exit node save

  //   // });
  //   if (BelnetLib.isConnected == false) {
  //     print(
  //         "inside getRandomExitData function the belnetlib is false ${BelnetLib.isConnected}");
  //     var responses = await DataRepo().getListData();
  //     exitData.addAll(responses);
  //     setState(() {
  //       exitData.forEach((element) {
  //         element.node.forEach((elements) {
  //           ids.add(elements.id);
  //         });
  //       });

  //       final random = Random();
  //       selectedId = ids[random.nextInt(ids.length)];
  //     });

  //     setState(() {
  //       exitData.forEach((element) {
  //         element.node.forEach((element) {
  //           if (selectedId == element.id) {
  //             selectedValue = element.name;
  //             selectedConIcon = element.icon;
  //             print("icon id value $selectedId");
  //             print("selected exitnode value $selectedValue");
  //             print("icon image url : ${element.icon}");
  //           }
  //         });
  //       });

  //       // if(BelnetLib.isConnected == false){
  //       // preferences.setString('hintValue',selectedValue!);
  //       // preferences.setString('hintContryicon',selectedConIcon!);
  //       // }
  //     });
  //   }
  //   setState(() {
  //     hintValue = preferences.getString('hintValue');
  //     hintCountryIcon = preferences.getString('hintCountryicon');
  //     print('print hintvalue $hintValue and hintCountryIcon $hintCountryIcon');
  //   });
  // }




@override
  void dispose() {
        WidgetsBinding.instance.removeObserver(this);

   // AwesomeNotifications().requestPermissionToSendNotifications()
    super.dispose();
  }

////////////////////////////////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
 return pr.MultiProvider(
      providers: [
        pr.ChangeNotifierProvider<AppModel>.value(value: appModel),
        pr.ChangeNotifierProvider<NotificationProvider>(
          create: (context) => NotificationProvider(),
        ),
        pr.ChangeNotifierProvider<NodeProvider>(create: (_)=> NodeProvider()..fetchNodes()),
        pr.ChangeNotifierProvider<VpnConnectionProvider>(create: (_)=> VpnConnectionProvider()),
        pr.ChangeNotifierProvider<IpProvider>(create: (_)=> IpProvider()),
        pr.ChangeNotifierProvider<LogProvider>(create: (_)=>LogProvider()),
        pr.ChangeNotifierProvider<ConnectivityProvider>(create: (_)=> ConnectivityProvider()),
        pr.ChangeNotifierProvider<IntroStateProvider>(create: (_)=>IntroStateProvider()),
        //pr.ChangeNotifierProvider<SpeedChartProvider>(create: (_)=> SpeedChartProvider()),
        pr.ChangeNotifierProvider<LoaderVideoProvider>(create: (_)=> LoaderVideoProvider()..initialize('')),
                pr.ChangeNotifierProvider<SettingsProvider>(create: (_) => SettingsProvider()),
        pr.ChangeNotifierProvider<AppSelectionProvider>(create: (_)=>AppSelectionProvider()..loadSelectedApps(),),
        pr.ChangeNotifierProvider<AppSelectingProvider>(create: (_)=>AppSelectingProvider()),
        pr.ChangeNotifierProvider<AutoConnectProvider>(create: (_)=> AutoConnectProvider()..loadAutoConnect()),
        pr.ChangeNotifierProvider<TunnelHealthProvider>(create: (_)=> TunnelHealthProvider()),
        // Ad Blocker setting (the filter itself runs natively in the VPN service).
        pr.ChangeNotifierProvider<AdBlockerProvider>(lazy: false, create: (_)=> AdBlockerProvider()..load()),
        // App language (Settings > Language).
        pr.ChangeNotifierProvider<LanguageProvider>(lazy: false, create: (_)=> LanguageProvider()),
        // Block malware setting (chooses the upstream DNS at connect time).
        pr.ChangeNotifierProvider<BlockMalwareProvider>(lazy: false, create: (_)=> BlockMalwareProvider()),
        // Interactive world map state; observes the providers above.
        pr.ChangeNotifierProvider<VpnMapProvider>(
          create: (ctx) => VpnMapProvider(
            loader: pr.Provider.of<LoaderVideoProvider>(ctx, listen: false),
            nodes: pr.Provider.of<NodeProvider>(ctx, listen: false),
            ip: pr.Provider.of<IpProvider>(ctx, listen: false),
            intro: pr.Provider.of<IntroStateProvider>(ctx, listen: false),
            connectivity: pr.Provider.of<ConnectivityProvider>(ctx, listen: false),
          ),
        ),
      ],
      child: pr.Consumer2<AppModel, LanguageProvider>(
        builder: (context, appModel, language, child) {
          return GetMaterialApp(
            title: 'Belnet App',
            debugShowCheckedModeBanner: false,
            // Translations (lib/l10n/*.arb). The language comes from
            // Settings > Language (the phone's language, matched to the
            // list, when "Use device language" is on).
            locale: language.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            // A language without an ARB file yet falls back to English
            // (not to the first supported locale).
            localeResolutionCallback: (locale, supported) {
              if (locale != null) {
                for (final s in supported) {
                  if (s.languageCode == locale.languageCode) return s;
                }
              }
              return const Locale('en');
            },
            theme: appModel.darkTheme ? buildDarkTheme() : buildLightTheme(),
            // Status bar icons for screens without an app bar (No
            // internet, dialogs...): dark icons on the light theme.
            builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
              value: appModel.darkTheme ? darkStatusBar : lightStatusBar,
              child: child ?? const SizedBox.shrink(),
            ),
            home: canHideSplash ? MainBottomNavbar() : SplashScreens(), //BelnetHomePage()
          );
        },
      ),
    );

    // return pr.ChangeNotifierProvider<AppModel>.value(
    //   value: appModel,
    //   child: pr.Consumer<AppModel>(builder: (context, value, child) {
    //     return pr.ChangeNotifierProvider(
    //       create: (context) => NotificationProvider(),
    //       child: GetMaterialApp(
    //         title: 'Belnet App',
    //         debugShowCheckedModeBanner: false,
    //         theme: appModel.darkTheme ? buildDarkTheme() : buildLightTheme(),
    //           home: SplashScreens() //BelnetHomePage(),
    //   ),
    // );
    //   }),
    // );
  }
}
