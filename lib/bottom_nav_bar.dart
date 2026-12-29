
import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:belnet_lib/belnet_lib.dart';
import 'package:belnet_mobile/src/map/shared_globe.dart';
import 'package:belnet_mobile/src/map/vpn_home_style.dart';
import 'package:belnet_mobile/node_provider.dart';
import 'package:belnet_mobile/src/app_list_provider.dart';
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/providers/auto_connect_provider.dart';
import 'package:belnet_mobile/src/providers/internet_checking_provider.dart';
import 'package:belnet_mobile/src/providers/introstate_provider.dart';
import 'package:belnet_mobile/src/providers/ip_provider.dart';
import 'package:belnet_mobile/src/providers/loader_provider.dart';
import 'package:belnet_mobile/src/providers/log_provider.dart';
import 'package:belnet_mobile/src/providers/speed_chart_provider.dart';
import 'package:belnet_mobile/src/providers/tunnel_health_provider.dart';
import 'package:belnet_mobile/src/providers/vpn_provider.dart';
import 'package:belnet_mobile/src/screens/analytics_screen.dart';
import 'package:belnet_mobile/src/screens/exit_node_screen.dart';
import 'package:belnet_mobile/src/screens/home_screen.dart';
import 'package:belnet_mobile/src/screens/settings_screen.dart';
import 'package:belnet_mobile/src/utils/show_toast.dart';
import 'package:belnet_mobile/src/vpn_controller.dart';
import 'package:belnet_mobile/src/widget/nointernet_connection.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import 'package:video_player/video_player.dart';
import 'package:belnet_mobile/src/utils/l10n.dart';

class MainBottomNavbar extends StatefulWidget {
  const MainBottomNavbar({super.key});

  @override
  State<MainBottomNavbar> createState() => _MainBottomNavbarState();
}

class _MainBottomNavbarState extends State<MainBottomNavbar> with WidgetsBindingObserver{
  /// Going to Home: the globe's move (plus a couple of frames of slack),
  /// then Home's fade (ms).
  static const double _homeMove = SharedGlobeLayer.moveSeconds + 0.05;
  static const int _homeFade = 380;
 int _selectedIndex = 0;

  final List<Widget> _screens = [];
StreamSubscription<bool>? _isConnectedEventSubscription;
bool isBelConnect = false;


@override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addObserver(this);
   
    final loaderVideoProvider = Provider.of<LoaderVideoProvider>(context,listen: false);
    final nodeProvider = Provider.of<NodeProvider>(context,listen: false);
    final logProvider = Provider.of<LogProvider>(context,listen: false);
    final ipProvider = Provider.of<IpProvider>(context,listen: false);
    final introStateProvider = Provider.of<IntroStateProvider>(context,listen: false);

    final autoConnectProvider = Provider.of<AutoConnectProvider>(context,listen: false);
    final appSelectingProvider = Provider.of<AppSelectingProvider>(context,listen: false);

      final vpnConnectionProvider = Provider.of<VpnConnectionProvider>(context,listen: false);
      
   _isConnectedEventSubscription = BelnetLib.isConnectedEventStream
        .listen((bool isConnected) => setState(() {
          isBelConnect = isConnected;
        }));
       
        checkNode(nodeProvider,loaderVideoProvider,logProvider,ipProvider,introStateProvider,autoConnectProvider,appSelectingProvider);






  BelnetLib.disconnectEventChannel.receiveBroadcastStream().listen((event){
   if (event == "notification_disconnect") {
      debugPrint("User clicked disconnect from notification");
      // Handle your logic
      try{
       vpnConnectionProvider.cancelDelay();
      Provider.of<TunnelHealthProvider>(context, listen: false).stop();
      loaderVideoProvider.setLoading(false);
      loaderVideoProvider.setConnectionStatus(ConnectionStatus.DISCONNECTED);
      logProvider.addLog('Belnet Daemon stopped');
      logProvider.addLog('Belnet disconnected');
      stopNotification();
      resetIfCustomExitnode(ipProvider,introStateProvider,nodeProvider);
      //AwesomeNotifications().cancelAll();
      }catch(e){

      }
          }
  },
   onError: (error) {
    debugPrint("Notification disconnect stream error: $error");
  }
  
  ); 

  }

resetIfCustomExitnode(IpProvider ipProvider,IntroStateProvider introProvider,NodeProvider nodeProvider){
  if(introProvider.isCustomNode){
    introProvider.setIsCustomNode(false);
    ipProvider.resetCustomValue();
     nodeProvider.selectNode(3,'exit.bdx','France');
    showMessage(appL10n.toastSwitchingDefault);
  


}
}

checkNode(NodeProvider nodeProvider,LoaderVideoProvider loaderVideoProvider,LogProvider logProvider,IpProvider ipProvider,IntroStateProvider introProvider,AutoConnectProvider autoConnectProvider,AppSelectingProvider appSelectingProvider)async{
  //print('inside the bottom nav bar ${nodeProvider.nodeData.length}');
  try{
var value = await BelnetLib.isRunning;
  if(value){
     // print('inside the bottom nav bar if statement');

      loaderVideoProvider.setConnectionStatus(ConnectionStatus.CONNECTED);
       logProvider.addLog('Exit node set by Daemon: Connected to ${nodeProvider.selectedExitNodeName}');
      // nodeProvider.selectRandomNode();
  }else{
    if(autoConnectProvider.autoConnect){
      introProvider.resetAndShowButtonWithDelay();
    }
    checkIsCustomNode(ipProvider,introProvider);
     nodeProvider.selectRandomNode(autoConnectProvider,context,appSelectingProvider);
      //print('inside the bottom nav bar else statement');
     //Future.delayed(Duration(milliseconds: 200),(){
        //  nodeProvider.selectRandomNode();

     //});
  }
    //print('inside the bottom nav bar --- ${BelnetLib.isConnected} ${await BelnetLib.isRunning}');

  }catch(e){
      print('inside the bottom nav bar $e');
  }
  
}


checkIsCustomNode(IpProvider ipProvider,IntroStateProvider introProvider)async{
   if(introProvider.isCustomNode){
    introProvider.setIsCustomNode(false);
    ipProvider.resetCustomValue();
   }
}


int index = 0;
isConnectedStatus(bool isConnected,LoaderVideoProvider loaderVideoProvider){
  setState(() {
    
  });
  if(isConnected && index == 0){

    loaderVideoProvider.setConnectionStatus(ConnectionStatus.CONNECTED);
    index = 1;
    return ;
  }else{
     index = 0;
  }
}




getStatus(LoaderVideoProvider loaderVideoProvider){
        //final loaderVideoProvider = Provider.of<LoaderVideoProvider>(context,listen: false);
                //print('I AM INTO 1112----->${BelnetLib.isConnected}----- ${loaderVideoProvider.conStatus}');
                setState(() {
                  
                });
     if(isBelConnect){
                     // print('I AM INTO 1112----->$isBelConnect----- ${loaderVideoProvider.conStatus}');
      loaderVideoProvider.setConnectionStatus(ConnectionStatus.CONNECTED);
     }
   }


Future<int?> getAndroidSdkInt() async {
  if (Platform.isAndroid) {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    return androidInfo.version.sdkInt;
  }
  return null;
}





@override
  void didChangeAppLifecycleState(AppLifecycleState state)async {
  try{

     // Safely use the provider with `context.read<T>()`
    if (!mounted) return;
    final loaderVideoProvider = context.read<LoaderVideoProvider>();
    //final appModel = context.read<AppModel>();
    final  introStateProvider = context.read<IntroStateProvider>();
    // final vpnConnectionProvider = context.read<VpnConnectionProvider>();
    // final speedChartProvider = context.read<SpeedChartProvider>();
    //final
    if(state == AppLifecycleState.paused){
      print('Notification stopped in paused state');
      stopNotification();
    }
   if (state == AppLifecycleState.detached) {
              stopNotification();

    if(introStateProvider.isCustomNode){
      if(loaderVideoProvider.conStatus == ConnectionStatus.CONNECTING){
       // disconnectFromBelnet(vpnConnectionProvider, loaderVideoProvider, speedChartProvider, ipProvider, logProvider, introStateProvider, nodeProvider)
        exit(0);
      }
    }else if(loaderVideoProvider.conStatus == ConnectionStatus.DISCONNECTED){
      exit(0);
    }else{
      stopNotification();
    }
     print('Notification stopped in detached state');
        //  stopNotification();
    }
    if(state == AppLifecycleState.resumed){
      // if(loaderVideoProvider.conStatus == ConnectionStatus.CONNECTING){
      //               print('VIDEO IS NOT INITIALIZED 1');
      //     if(!loaderVideoProvider.isInitialized){
      //       print('VIDEO IS NOT INITIALIZED  22');
      //      loaderVideoProvider.initialize(appModel.darkTheme ? 'assets/images/dark_theme/Loading_v1_slow.webm' : 'assets/images/light_theme/loading_white_theme.webm');
      //     }
      // }///////////// it was hidden prev
      // else{
         final sdkInt = await getAndroidSdkInt();
      if (sdkInt != null && sdkInt >= 34) {
        // Android 14 (API 34) and 15+ detected while resuming
        print("App resumed on Android SDK $sdkInt");

           var conStatus = await BelnetLib.isRunning;
      if(conStatus){
        //loaderVideoProvider.setConnectionStatus(ConnectionStatus.CONNECTED);
      }else{
        if(introStateProvider.isFirstResume){
          loaderVideoProvider.setLoading(false);
        loaderVideoProvider.setConnectionStatus(ConnectionStatus.DISCONNECTED);
         print('Notification stopped in resumed1 state');
        stopNotification();
        }
        
       //await AwesomeNotifications().cancelAll();
      }
      }
      
      } ////////////////////
         print('Notification stopped in resumed2 state');
    // stopNotification();
    //}
  }catch(e){
    print('$e');
}
   
  }


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }




Widget _getScreen(int index) {
  switch (index) {
    case 0:
      return HomeScreen(
        onNavigateToExitNodes: (fromChangeNode) {
         // Provider.of<LoaderVideoProvider>(context, listen: false).setIndex(1);
         final provider =
          Provider.of<LoaderVideoProvider>(context, listen: false);

      if (fromChangeNode) {
        provider.isFromChangeNode(true); // set TRUE
      }else{
        provider.resetChangeNode();
      }

      provider.setIndex(1); // navigate
        },
      );
    case 1:
      return ExitNodesScreen();
    case 2:
      return ChartScreen();
    case 3:
      return SettingsScreen();
    default:
      return HomeScreen(onNavigateToExitNodes: (fromChangeNode) {});
  }
}







  @override
  void dispose() {
     WidgetsBinding.instance.removeObserver(this);
    _isConnectedEventSubscription!.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loaderProvider = Provider.of<LoaderVideoProvider>(context);
     final selectedIndex = loaderProvider.selectedIndex;
     final connectivityProvider = Provider.of<ConnectivityProvider>(context);
    //loaderProvider.initialize('assets/loader.webm');
    final appModel = Provider.of<AppModel>(context);
    // Tell the shared globe whether Home is showing (after this frame, so
    // listeners are not notified during build).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SharedGlobeController.instance.setOnHome(selectedIndex == 0);
    });
    return connectivityProvider.isConnected ? WillPopScope(
      onWillPop: () async {

    if (loaderProvider.isLoading) {
      // Block back navigation while loading
      return false;
    }
    loaderProvider.resetChangeNode();
    // On a Settings sub-screen (Split Tunneling, Ad Blocker), back returns
    // to the main Settings list first.
    final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
    if (selectedIndex == 3 && settingsProvider.currentView != SettingsView.general) {
      settingsProvider.showGeneral();
      return false;
    }
     if (selectedIndex != 0) {
          // Not on Home -> Go back to Home
          loaderProvider.setIndex(0);
          return false; // Prevent app from closing
        }
        stopNotification();
        return true; // Allow app to close if on Home tab
      },
      // child:
      //  LoaderOverlay(
      //   useDefaultLoading: false,
      //   overlayColor: Colors.black38.withOpacity(0.97),
      //   overlayWidgetBuilder: (progress) {
      //     return Center(
      //       child: Container(
      //         height: MediaQuery.of(context).size.height*1.8/3,
      //          width: double.infinity,              
      //          padding: EdgeInsets.all(20),
      //          decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(15.0)
      //          ),
      //         child: Stack(
      //           children: [
      //             ClipRRect(
      //               borderRadius:BorderRadius.circular(15.0) ,
      //               child: VideoPlayer(loaderProvider.controller)),

      //              Column(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                children: [
      //                  Center(child: Padding(
      //                    padding: const EdgeInsets.only(top: 15.0),
      //                    child: Text('Connecting',style: TextStyle(fontSize: 16,fontFamily: 'Poppins',fontWeight: FontWeight.w700),),
      //                  )),
      //                 Center(
      //                   child: Column(
      //                     children: [
      //                       Text('Getting you to the Node..',style: TextStyle(color: Color(0xff41FF41),fontSize: 18,fontFamily: 'Poppins',fontWeight: FontWeight.w600),),
      //                       Text('This may take some time', style: TextStyle(color: Color(0xffACACAC),fontSize: 12,fontFamily: 'Poppins'),),
      //                       SizedBox(height: 15,)
      //                     ],
      //                   ),
      //                 )
      //                ],
      //              )
      //           ],
      //         )),
      //     );
      //   },
        child:
         SafeArea(
          top:false,
          bottom: true,
           child: UpgradeAlert(
            showIgnore: false,
        showLater: false,
            upgrader: Upgrader(
              //debugLogging: true
            ),
             child: Scaffold(
              extendBody: true, // lets nav bar float over body
              body: Stack(
                children: [
                  // One background for every tab: the plain V3 page colour
                  // plus the shared globe (lib/src/map/shared_globe.dart).
                  // The globe widget stays mounted across tabs and theme
                  // changes, so it never restarts; it rises into Home and
                  // sinks behind the other screens.
                  Container(color: VpnHomeStyle.of(appModel.darkTheme).background),
                  // Shown behind every tab and settings page, Ad Blocker
                  // included.
                  Positioned.fill(
                    child: SharedGlobeLayer(dark: appModel.darkTheme),
                  ),
                  // // Active screen
                  // _screens[_selectedIndex],
                  // Inside your Stack:
                     AnimatedSwitcher(
              // Going to Home the shared globe first zooms in, then the
              // home map fades in over it; other tabs simply cross-fade
              // while the globe sinks behind them.
              // The globe takes SharedGlobeLayer.moveSeconds to come to rest
              // on exactly home's view; Home starts fading in only then, so
              // the fade happens with nothing moving.
              duration: Duration(
                  milliseconds: selectedIndex == 0
                      ? (_homeMove * 1000).round() + _homeFade
                      : 280),
              reverseDuration: const Duration(milliseconds: 220),
              switchInCurve: selectedIndex == 0
                  ? Interval(
                      (_homeMove * 1000) /
                          ((_homeMove * 1000).round() + _homeFade),
                      1,
                      curve: Curves.easeInOut)
                  : Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
                     },
                     
              // transitionBuilder: (child, animation) {
              //   return FadeTransition(
              //     opacity: animation,
              //     child: child,
              //   );
              // },
              child:Padding(
                // Keyed by tab so switching tabs actually animates.
                key: ValueKey<int>(selectedIndex),
                padding: const EdgeInsets.only(bottom: kBottomNavigationBarHeight),
                child: _getScreen(selectedIndex),
              ) // _screens[selectedIndex],
                     ),
                  // Positioned bottom nav bar
                  // Align(
                  //   alignment: Alignment.bottomCenter,
                  //   child:MediaQuery.of(context).viewInsets.bottom == 0 ? CustomBottomNavBar(
                  //     selectedIndex: selectedIndex,
                  //     onItemTapped:loaderProvider.setIndex //_onItemTapped,
                  //   ): SizedBox.shrink(),
                  // ),
                ],
              ),
              bottomNavigationBar: Align(
                    alignment: Alignment.bottomCenter,
                    child:MediaQuery.of(context).viewInsets.bottom == 0 ? CustomBottomNavBar(
                      selectedIndex: loaderProvider. selectedIndex,
                      onItemTapped:(index){
                          //  If leaving ExitNodesScreen → reset flag
                    if (loaderProvider.selectedIndex == 1 && index != 1) {
                       loaderProvider.resetChangeNode();
                      }
                      // The Settings icon always opens the main Settings
                      // list, not the sub-screen (Split Tunneling, Ad
                      // Blocker) that was open when the user left.
                      if (index == 3) {
                        final settings = Provider.of<SettingsProvider>(
                            context,
                            listen: false);
                        if (settings.currentView != SettingsView.general) {
                          settings.showGeneral();
                        }
                      }
                      loaderProvider.setIndex(index);
                      } //loaderProvider.setIndex //_onItemTapped,
                    ): SizedBox.shrink(),),
                     ),
           ),
         ),
     // ),
    ) : NoInternetConnection();
  }


}


class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  CustomBottomNavBar({required this.selectedIndex, required this.onItemTapped});

  @override
  Widget build(BuildContext context) {
       final appModel = Provider.of<AppModel>(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), // inset like the V3 panel
      child:
       ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: 
          Container(
            padding: EdgeInsets.symmetric( vertical: 12),
             decoration: BoxDecoration(
    // V3 design: solid bar in the panel colour family.
    color: VpnHomeStyle.of(appModel.darkTheme).navBar,
    //border: Border. //all(color: Color(0xff3A496266).withOpacity(0.1)),
  ),
           // color: Colors.black.withOpacity(0.3),
            //margin: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem('assets/images/dark_theme/home.svg', 0,activeColor: Color(0xff00DC00),appModel: appModel),
                _buildNavItem('assets/images/dark_theme/Nodes.svg', 1,activeColor: Color(0xff00DC00),appModel: appModel),
                _buildNavItem('assets/images/dark_theme/Analytics.svg', 2,activeColor: Color(0xff00DC00),appModel: appModel),
                _buildNavItem('assets/images/dark_theme/Settings.svg', 3,activeColor: Color(0xff00DC00),appModel: appModel),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(String icon, int index, {Color activeColor = Colors.white,AppModel? appModel}) {
    bool isSelected = selectedIndex == index;
    final navStyle = VpnHomeStyle.of(appModel?.darkTheme ?? true);
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        padding: EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : navStyle.navItem,
          shape: BoxShape.rectangle,
          boxShadow: isSelected && !navStyle.dark
              ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 4)]
              : null,
        ),
        child: SvgPicture.asset(icon, color: isSelected ? Colors.black : navStyle.navIcon,height: 20,)
        // Icon(
        //   icon,
        //   color: isSelected ? activeColor : Colors.grey,
        //   size: 28,
        // ),
      ),
    );
  }
}







