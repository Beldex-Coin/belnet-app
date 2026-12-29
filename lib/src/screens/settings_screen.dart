import 'package:belnet_mobile/src/app_list.dart';
import 'package:belnet_mobile/src/app_list_provider.dart';
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/providers/auto_connect_provider.dart';
import 'package:belnet_mobile/src/providers/loader_provider.dart';
import 'package:belnet_mobile/src/utils/show_toast.dart';
import 'package:belnet_mobile/src/vpn_controller.dart';
import 'package:belnet_mobile/src/widget/aboutpage.dart';
import 'package:belnet_mobile/src/screens/ad_blocker_screen.dart';
import 'package:belnet_mobile/src/screens/hops_screen.dart';
import 'package:belnet_mobile/src/screens/language_screen.dart';
import 'package:belnet_mobile/src/utils/l10n.dart';
import 'package:belnet_mobile/src/widget/block_malware_setting_tile.dart';
import 'package:belnet_mobile/src/widget/nointernet_connection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {



 @override
  void initState() {
    super.initState();
    // Refresh app list in the background when screen opens
    AppCache.instance.loadApps().then((_) {
      if (mounted) setState(() {});
    });
  }





  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    final t = context.l10n;
     final allApps = AppCache.instance.apps;
     final appModel = Provider.of<AppModel>(context);
     final loaderVideoProvider = Provider.of<LoaderVideoProvider>(context);
    return GestureDetector(
      onTap: ()=> FocusScope.of(context).unfocus(), // <-- removes focus,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text( t.settingsTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontFamily: 'Poppins',fontSize: 18,fontWeight: FontWeight.w600),),
                centerTitle: true,
            leading: Padding(
              padding: const EdgeInsets.only(left:  8.0),
              child: Row(
                          children: [
                            appModel.darkTheme ? SvgPicture.asset('assets/images/dark_theme/home_logo_dark_theme.svg',height: 15):SvgPicture.asset('assets/images/light_theme/home_logo_white_theme.svg',height: 15),
        
                          //  Image.asset('assets/images/belnet_ic.png',height: 28,color:appModel.darkTheme ? Colors.white : Colors.black),
                          //  Text('Belnet',style: TextStyle(fontFamily: 'Poppins',),),
                           
                          ],
                        
                        ),
            ),
            leadingWidth: 100,
            actions: [
             GestureDetector(
            onTap: (){
               appModel.darkTheme = !appModel.darkTheme;
                         //loaderVideoProvider.initialize(appModel.darkTheme ? 'assets/images/dark_theme/Loading_v1_slow.webm' : 'assets/images/light_theme/loading_white_theme.webm');
                 FocusScope.of(context).unfocus();
               },
             child: Container(
                padding: EdgeInsets.all(7),
                margin: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color:appModel.darkTheme? Colors.grey.withOpacity(0.1):Color(0xffA1A1A1).withOpacity(0.2),// Colors.grey.withOpacity(0.1),
                ),
                child:appModel.darkTheme? SvgPicture.asset('assets/images/dark_theme/light_Theme.svg'):SvgPicture.asset('assets/images/light_theme/dark_theme.svg') 
           ))
            ],
            bottom: PreferredSize(
              preferredSize:Size.fromHeight(provider.currentView != SettingsView.general ? 42 :0), // height of the bottom area
            child:provider.currentView != SettingsView.general ? Padding(
                              padding: const EdgeInsets.symmetric(horizontal:  8.0,vertical: 8),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: provider.showGeneral,
                                    child: SvgPicture.asset('assets/images/dark_theme/back_split_tunnel.svg',color: appModel.darkTheme ? Colors.white : Colors.black,)),
                                    
                                  // Expanded: the title takes the free width, so
                                  // the LIVE badge sits at the right edge (a
                                  // Flexible + Spacer split it in half and put
                                  // the badge in the middle).
                                  Expanded(
                                    child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal:  8.0),
                                    child: Text(maxLines: 1, overflow: TextOverflow.ellipsis, switch (provider.currentView) {
                                      SettingsView.adBlocker => t.settingsAdBlocker,
                                      SettingsView.hops => t.settingsHops,
                                      SettingsView.language => t.settingsLanguage,
                                      _ => t.settingsSplitTunneling,
                                    },style: TextStyle(fontFamily: 'Poppins',fontSize: 16),),
                                  ),
                                  ),
                                  if (provider.currentView == SettingsView.hops)
                                    const HopsLiveBadge(),
                                ],
                              ),
                            ): SizedBox.shrink(),
            
            ),
          ),
          body: Container(
        
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              // The screen being left is removed at once instead of fading
              // out on top of the new one: cross-fading two screens full of
              // blurred glass panels made Back from Ad Blocker feel slow.
              reverseDuration: Duration.zero,
               switchInCurve: Curves.easeIn,
  switchOutCurve: Curves.easeOut,
  transitionBuilder: (child, animation) {
    return FadeTransition(opacity: animation, child: child);
  },
              child: switch (provider.currentView) {
                SettingsView.general => GeneralSettingsView(onSplitTunnelingTap: provider.showSplitTunneling),
                SettingsView.splitTunneling => SplitTunnelingScreen(allApps: allApps,),
                SettingsView.adBlocker => const AdBlockerScreen(),
                SettingsView.hops => const HopsScreen(),
                SettingsView.language => const LanguageScreen(),
              },
            ),
          ),
        ),
      ),
    );

  }
}


// General Settings View
class GeneralSettingsView extends StatefulWidget {
  final VoidCallback onSplitTunnelingTap;

  const GeneralSettingsView({super.key, required this.onSplitTunnelingTap});

  @override
  State<GeneralSettingsView> createState() => _GeneralSettingsViewState();
}

class _GeneralSettingsViewState extends State<GeneralSettingsView> {

  
   bool _isSharing = false;
   bool _isReporting = false;


  @override
  Widget build(BuildContext context) {
        final provider = context.read<SettingsProvider>();
        final t = context.l10n;
        final appSelectingProvider = Provider.of<AppSelectingProvider>(context);
        final appModel = Provider.of<AppModel>(context);
        final loaderVideoProvider = Provider.of<LoaderVideoProvider>(context);
        final autoConnectProvider = Provider.of<AutoConnectProvider>(context);
    return Column(
      children: [

         Expanded(
           child: GlassContainer.clearGlass(
                height:double.infinity,  //MediaQuery.of(context).size.height*2.23/3,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal:10),
                blur: 5.0,
                   color: appModel.darkTheme ? Color(0xff0B0B0B).withOpacity(0.8) :Color(0x33F5F5F5).withOpacity(0.3),// Colors.black.withOpacity(0.03),
                   
                   borderColor: appModel.darkTheme ? Color(0xffACACAC).withOpacity(0.6): Color(0xffACACAC),
                   borderWidth: 0.2,
          //  boxShadow:appModel.darkTheme ? [] : [
          //                 BoxShadow(
          //             color: Color(0xff00FFDD).withOpacity(0.03) //Color(0xFF00DC00).withOpacity(0.2) ,// Colors.black12,,
                     
          //           ),
          //           BoxShadow(
          //             color: Colors.white.withOpacity(0.5),
          //             spreadRadius: -01.0,
          //             blurRadius: 23.5,
          //             offset: Offset(-3.0, 4.5),
          //           )
          //              ],
                   padding: EdgeInsets.all(10),
                   // Scrollable so the list still fits on short screens
                   // now that it has one more (taller) row.
                   child: SingleChildScrollView(
                   child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(t.settingsGeneral,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(
                  fontFamily: 'Poppins',fontSize: 15,color:appModel.darkTheme ? Color(0xffA1A1AF): Color(0xff4D4D4D),fontWeight: FontWeight.w400
                ),),
              ),
           
           
           GlassContainer.clearGlass(
             height: 50,width: double.infinity,
              blur: 21.0,
                   color:appModel.darkTheme ? 
                   Colors.grey.shade600.withOpacity(0.06) : Colors.grey.withOpacity(0.2), 
                   borderColor: Colors.transparent,
                   padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Expanded(
                 child: Row(
                 children: [
                   SvgPicture.asset('assets/images/light_theme/light_Theme.svg',color: appModel.darkTheme ? Colors.white : null,),
                   Flexible(
                     child: Padding(
            padding: EdgeInsets.only(left: 10),
            child: Text(t.settingsDarkTheme,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14),)),
                   )
                 ],
               ),
               ),
               FlutterSwitch(
                width: 45.0,
                height: 24.0,
                toggleSize: 19.0,
                value:appModel.darkTheme ,// true,//showSystemApps,
                borderRadius: 30.0,
                padding: 2.0,
                //activeIcon: SvgPicture.asset('assets/images/'),
                activeToggleColor: Color(0xff00DC00), // We’ll apply gradient manually
                inactiveToggleColor: Color(0xff929492),
                //switchBorder: Border.all(width: 0.2),
                activeSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                inactiveSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                activeColor: AdBlockerColors.switchTrack(appModel.darkTheme), // transparent on dark, white on light
                inactiveColor: AdBlockerColors.switchTrack(appModel.darkTheme),
                // toggleGradient: LinearGradient(
                //   colors: [Colors.greenAccent, Colors.green],
                //   begin: Alignment.topLeft,
                //   end: Alignment.bottomRight,
                // ),
                onToggle: (value) {
                  appModel.darkTheme = value;
                  //loaderVideoProvider.initialize(appModel.darkTheme ? 'assets/images/dark_theme/Loading_v1_slow.webm' : 'assets/images/light_theme/loading_white_theme.webm');
           
                  //Provider.of<AppSelectingProvider>(context, listen: false).toggleSystemApps(value);
                },
              ),
             ],
            ),
           ),
           
           SizedBox(height: 8,),
           
           // App language: device language or one of the listed languages.
           LanguageSettingsRow(onTap: provider.showLanguage),

           SizedBox(height: 8,),

           //SettingOptionContainer(onPressed:provider.showSplitTunneling,height: 60,name:'Split Tunneling',icon:'assets/images/dark_theme/Split Tunneling.svg',isArrow: false,),
           
           
           GestureDetector(
             onTap: provider.showSplitTunneling,
             child: GlassContainer.clearGlass(
               height: 60,width: double.infinity,
                blur: 20.0,
            color:appModel.darkTheme ? 
             Colors.grey.shade600.withOpacity(0.06): Colors.grey.withOpacity(0.2),
            borderColor: Colors.transparent,
            padding: EdgeInsets.symmetric(horizontal: 10),
             child: Row(
               crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                  Expanded(
                    child: Row(
           children: [
             SvgPicture.asset('assets/images/light_theme/Split Tunneling.svg',color: appModel.darkTheme ? Colors.white : null,),
             Flexible(
               child: Padding(
           padding: const EdgeInsets.only(left: 10.0),
           child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,textBaseline: TextBaseline.alphabetic,
            children: [
              Text(t.settingsSplitTunneling,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14)),
              Text(appSelectingProvider.isSPEnabled ? t.settingsOn : t.settingsOff,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 12,color: Color(0xff8D8D8D)))
            ],
           ),
                  ),
             ),
           ],
                  ),
                  ),
                  
           Padding(
             padding: const EdgeInsets.symmetric(horizontal:  8.0),
             child: SvgPicture.asset('assets/images/dark_theme/arrow_settings.svg',color: appModel.darkTheme ? Colors.white :Color(0xff4D4D4D),),
           ),
               ],
             ),
             ),
           ),
           SizedBox(height: 8,),
           GlassContainer.clearGlass(
             height: 50,width: double.infinity,
              blur: 21.0,
                   color:appModel.darkTheme ? 
                   Colors.grey.shade600.withOpacity(0.06) : Colors.grey.withOpacity(0.2), 
                   borderColor: Colors.transparent,
                   padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Expanded(
                 child: Row(
                 children: [
                   SvgPicture.asset('assets/images/light_theme/Link 2.svg',color: appModel.darkTheme ? Colors.white : null,),
                   Flexible(
                     child: Padding(
            padding: EdgeInsets.only(left: 10),
            child: Text(t.settingsAutoConnect,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14),)),
                   )
                 ],
               ),
               ),
               loaderVideoProvider.conStatus == ConnectionStatus.CONNECTING ?
                    
                      FlutterSwitch(
                        width: 45.0,
                        height: 24.0,
                        toggleSize: 19.0,
                        value: autoConnectProvider.autoConnect,
                        borderRadius: 30.0,
                        padding: 2.0,
                        //activeIcon: SvgPicture.asset('assets/images/'),
                        activeToggleColor: Color(0xff00DC00).withOpacity(0.5), // We’ll apply gradient manually
                        inactiveToggleColor: Color(0xff929492).withOpacity(0.5),
                        //switchBorder: Border.all(width: 0.2),
                        activeSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                inactiveSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                        activeColor: AdBlockerColors.switchTrack(appModel.darkTheme), // transparent on dark, white on light
                inactiveColor: AdBlockerColors.switchTrack(appModel.darkTheme),
                        
                        onToggle: (value)=>null,
                          //showMessage("This Setting cannot be change while connecting to vpn");
                        //},
                                    ):
               FlutterSwitch(
                width: 45.0,
                height: 24.0,
                toggleSize: 19.0,
                value:  autoConnectProvider.autoConnect ,// true,//showSystemApps,
                borderRadius: 30.0,
                padding: 2.0,
                //activeIcon: SvgPicture.asset('assets/images/'),
                activeToggleColor: Color(0xff00DC00), // We’ll apply gradient manually
                inactiveToggleColor: Color(0xff929492),
                //switchBorder: Border.all(width: 0.2),
                activeSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                inactiveSwitchBorder: AdBlockerColors.switchBorder(appModel.darkTheme),
                activeColor: AdBlockerColors.switchTrack(appModel.darkTheme), // transparent on dark, white on light
                inactiveColor: AdBlockerColors.switchTrack(appModel.darkTheme),
                // toggleGradient: LinearGradient(
                //   colors: [Colors.greenAccent, Colors.green],
                //   begin: Alignment.topLeft,
                //   end: Alignment.bottomRight,
                // ),
                onToggle: (value) {
                  autoConnectProvider.setAutoConnect(value);
                 // appModel.darkTheme = value;
                  //loaderVideoProvider.initialize(appModel.darkTheme ? 'assets/images/dark_theme/Loading_v1_slow.webm' : 'assets/images/light_theme/loading_white_theme.webm');
           
                  //Provider.of<AppSelectingProvider>(context, listen: false).toggleSystemApps(value);
                },
              ),
             ],
            ),
           ),
           
           Padding(
             padding: const EdgeInsets.symmetric(vertical: 10.0),
             child: Text(t.settingsPrivacyProtection,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(
                  fontFamily: 'Poppins',fontSize: 15,color:appModel.darkTheme ? Color(0xffA1A1AF): Color(0xff4D4D4D),fontWeight: FontWeight.w400
                ),),
           ),

           // Opens the Ad Blocker screen (switch + filter lists).
           AdBlockerSettingsRow(onTap: provider.showAdBlocker),

           SizedBox(height: 8,),

           // Malware-filtering DNS for the next connection.
           const BlockMalwareSettingTile(),

           SizedBox(height: 8,),

           // Live onion paths: the masternodes traffic is routed through.
           HopsSettingsRow(onTap: provider.showHops),

           Padding(
             padding: const EdgeInsets.symmetric(vertical: 10.0),
             child: Text(t.settingsAboutApp,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(
                  fontFamily: 'Poppins',fontSize: 15,color:appModel.darkTheme ? Color(0xffA1A1AF): Color(0xff4D4D4D),fontWeight: FontWeight.w400
                ),),
           ),

           SettingOptionContainer(onPressed:invitePeople,height: 50,name:t.settingsInvitePeople,icon:'assets/images/light_theme/Invite People.svg',isArrow: false,),
           SizedBox(height: 10,),

           SettingOptionContainer(onPressed:_isReporting ? (){} : reportIssue,height: 50,name:t.settingsReportIssue,icon:'assets/images/light_theme/Report an Issue.svg',isArrow: false,),
           SizedBox(height: 10,),
           
           SettingOptionContainer(onPressed:(){
             Navigator.push(
             context,
             PageRouteBuilder(
               pageBuilder: (context, animation, secondaryAnimation) => AboutPage(),
                barrierColor: appModel.darkTheme ? Colors.black : Colors.white,
               transitionDuration: Duration(microseconds: 200),
               transitionsBuilder: (context, animation, secondaryAnimation, child) {
                 const begin = Offset(1.0, 0.0); // Start from right
                 const end = Offset.zero;       // Slide to center
                 const curve = Curves.ease;
           
                 final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                 final offsetAnimation = animation.drive(tween);
           
                 return SlideTransition(
                   position: offsetAnimation,
                   child: child,
                 );
               },
             ),
           );
           
           }
             //Navigator.push(context, MaterialPageRoute(builder: (context)=> AboutPage()))
           ,height: 50,name:t.settingsAbout,icon:'assets/images/light_theme/About.svg',isArrow: true,)
            ],
                   ),
                   ),
              ),
         )
      ],
    );
    
  }

  Widget optionContainer(String name,double height,String icon,) {
    return GestureDetector(
onTap:reportIssue,
child: GlassContainer.clearGlass(
  height: 50,width: double.infinity,
   blur: 20.0,
         color: Colors.grey.shade600.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        borderColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 10),
child:Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Row(
      children: [
        SvgPicture.asset('assets/images/dark_theme/Report an Issue.svg'),
        Padding(
          padding: EdgeInsets.only(left: 5),
          child: Text(context.l10n.settingsReportIssue,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14),))
      ],
    ),
    
  ],
 ) ,
),
);
  }
   void reportIssue() async {
    if(_isReporting) return;

    setState(() {
      
    });
    _isReporting = true;
  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: 'support@beldex.io', // 
    query: Uri.encodeFull('subject=Feedback Report: Belnet_Android&body='),
  );

  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  // setState(() {}); _isReporting = false;
  } else {
  // setState(() { }); _isReporting = false;
    // Optionally, handle the error if no email app is available
    print('Could not launch email app');
  }
  _isReporting = false;
}


// void reportIssue() async {
//   if (_isReporting) return;

//   _isReporting = true; // Set immediately before any async call

//   final Uri emailUri = Uri(
//     scheme: 'mailto',
//     path: 's@gmail.com',
//     query: Uri.encodeFull('subject=Belnet_Android_Feedback Report&body='),
//   );

//   try {
//     if (await canLaunchUrl(emailUri)) {
//       await launchUrl(emailUri);
//     } else {
//       print('Could not launch email app');
//     }
//   } catch (e) {
//     print('Error launching email: $e');
//   } finally {
//     if (mounted) {
//       setState(() {
//         _isReporting = false;
//       });
//     } else {
//       _isReporting = false;
//     }
//   }
// }







void invitePeople() async{
   if (_isSharing) return; // Ignore if already sharing
   setState(() {
     
   });
   _isSharing = true; // Set flag to block further clicks
  const String playStoreUrl = 'https://play.google.com/store/apps/details?id=io.beldex.belnet'; // Replace with your real Play Store URL
 final result = await SharePlus.instance.share(ShareParams(text: context.l10n.settingsShareMessage(playStoreUrl)) ); //.share('Check out this app: $playStoreUrl');

   _isSharing = false; 

 if (result.status == ShareResultStatus.success) {
      print('Shared successfully');
    } else if (result.status == ShareResultStatus.dismissed) {
      print('Share dismissed');
    }

}
}

class SettingOptionContainer extends StatelessWidget {
  final VoidCallback onPressed;
  final String name;
  final double height;
  final String icon;
  final bool isArrow;
  const SettingOptionContainer({
    super.key, required this.onPressed, required this.name, required this.height, required this.icon, required this.isArrow
  });

  @override
  Widget build(BuildContext context) {
    final appModel = Provider.of<AppModel>(context);
    return GestureDetector(
      onTap: onPressed,
      child: GlassContainer.clearGlass(
        height: height,width: double.infinity,
         blur: 20.0,
               color:appModel.darkTheme ? Colors.grey.shade600.withOpacity(0.06) : Colors.grey.withOpacity(0.2),
              borderColor: Colors.transparent,
              padding: EdgeInsets.symmetric(horizontal: 10),
      child:Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
            children: [
              SvgPicture.asset(icon,color: appModel.darkTheme ? Colors.white : null,), //'assets/images/dark_theme/About.svg'
              Flexible(
                child: Padding(
                padding: EdgeInsets.only(left: 10),
                child: Text(name,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14),)),
              )
            ],
          ),
          ),
          isArrow == true ? Padding(
               padding: const EdgeInsets.symmetric(horizontal:  8.0),
               child: SvgPicture.asset('assets/images/dark_theme/arrow_settings.svg',color:appModel.darkTheme ? Colors.white : Color(0xff4D4D4D)),
             ): SizedBox(),
        ],
       ) ,
      ),
    );
  }
}





