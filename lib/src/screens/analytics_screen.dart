import 'dart:math' as math;
import 'package:belnet_lib/belnet_lib.dart';
import 'package:belnet_mobile/graph_ui.dart';
import 'package:belnet_mobile/src/model/theme_set_provider.dart';
import 'package:belnet_mobile/src/providers/ip_provider.dart';
import 'package:belnet_mobile/src/providers/loader_provider.dart';
import 'package:belnet_mobile/src/providers/log_provider.dart';
import 'package:belnet_mobile/src/utils/show_toast.dart';
import 'package:belnet_mobile/src/widget/LineChartSample10.dart';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';
import 'package:belnet_mobile/src/utils/l10n.dart';

class ChartScreen extends StatefulWidget {
  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> with SingleTickerProviderStateMixin{


late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _widthAnimation;
 bool value = false;

 bool canShowIP = false;
  final ScrollController _scrollController = ScrollController();


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, -1), // From top
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _widthAnimation = Tween<double>(
      begin: 0.2,  // Narrow (20% of full width)
      end: 1.0,    // Full width
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();

checkRunning();

  }


  void checkRunning()async{
     value = await BelnetLib.isRunning.asStream().first;
     setState(() {
       
     });
     print('THE STREAM VALUE FROM THE RUNNING STATUS ${value}');
  }



  LogProvider? _logProvider;

  /// How close to the end (px) still counts as "at the latest logs".
  static const double _bottomSlack = 24;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Listen once (this runs again on theme changes etc., and every extra
    // listener used to scroll again).
    final logProvider = Provider.of<LogProvider>(context, listen: false);
    if (!identical(logProvider, _logProvider)) {
      _logProvider?.removeListener(_onLogsChanged);
      _logProvider = logProvider;
      logProvider.addListener(_onLogsChanged);
      // Open at the latest logs.
      WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToBottom());
    }
  }

  /// New log lines: follow them only if the list was already at the
  /// bottom. When the user has scrolled up to read older lines, the view
  /// stays where it is until they scroll back down to the end.
  void _onLogsChanged() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    // Measured before the new lines are laid out.
    final atBottom = pos.pixels >= pos.maxScrollExtent - _bottomSlack;
    if (!atBottom) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToBottom());
  }

  void _jumpToBottom() {
    if (!mounted || !_scrollController.hasClients) return;
    final pos = _scrollController.position;
    // Not while the user's finger is on the list.
    if (pos.userScrollDirection != ScrollDirection.idle) return;
    _scrollController.jumpTo(pos.maxScrollExtent);
  }




  @override
  void dispose() {
    _logProvider?.removeListener(_onLogsChanged);
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }










  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
        final screenWidth = MediaQuery.of(context).size.width;
                final appModel = Provider.of<AppModel>(context);
        final ipProvider = Provider.of<IpProvider>(context);
        final logProvider = Provider.of<LogProvider>(context);
        final loaderVideoProvider = Provider.of<LoaderVideoProvider>(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text( context.l10n.analyticsTitle, style: TextStyle(fontFamily: 'Poppins',fontSize: 18,fontWeight: FontWeight.w600),),
              centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: Row(
                   children: [
                            appModel.darkTheme ? SvgPicture.asset('assets/images/dark_theme/home_logo_dark_theme.svg',height: 15):SvgPicture.asset('assets/images/light_theme/home_logo_white_theme.svg',height: 15),
       
                        ],
                      
                      ),
          ),
          leadingWidth: 100,
          actions: [
           GestureDetector(
          onTap: (){
             appModel.darkTheme = !appModel.darkTheme;
            // loaderVideoProvider.initialize(appModel.darkTheme ? 'assets/images/dark_theme/Loading_v1_slow.webm' : 'assets/images/light_theme/loading_white_theme.webm');
      
             },
           child: Container(
              padding: EdgeInsets.all(7),
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color:appModel.darkTheme? Colors.grey.withOpacity(0.1):Color(0xffA1A1A1).withOpacity(0.2),// Colors.grey.withOpacity(0.1),
              ),
              child:appModel.darkTheme? SvgPicture.asset('assets/images/dark_theme/light_Theme.svg'):SvgPicture.asset('assets/images/light_theme/dark_theme.svg') ),
         )
          ],
          ),
        body: GlassContainer.clearGlass(
           width: double.infinity,
         height:double.infinity, // height*2.26/3,
         margin: EdgeInsets.only(top: 10,left:10,right:10),
        blur: 5.0,
          color:appModel.darkTheme ? Color(0xff0B0B0B).withOpacity(0.8) :Color(0x33F5F5F5).withOpacity(0.3), //.black38, // Colors.transparent,
          borderColor:appModel.darkTheme ? Color(0xffACACAC).withOpacity(0.6): Color(0xffACACAC),
          borderWidth: 0.3,
          // boxShadow:appModel.darkTheme ? [] : [
          //           //       BoxShadow(
          //           //   color: Color(0xff00FFDD).withOpacity(0.03) //Color(0xFF00DC00).withOpacity(0.2) ,// Colors.black12,,
                     
          //           // ),
          //           // BoxShadow(
          //           //   color: Colors.white.withOpacity(0.3),
          //           //   spreadRadius: -01.0,
          //           //   blurRadius: 23.5,
          //           //   offset: Offset(-3.0, 4.5),
          //           // )
          //              ],
          padding: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlassContainer.clearGlass(
                blur: 15.0,
                color:appModel.darkTheme ? Colors.white.withOpacity(0.01): Color(0xffBEBEBE).withOpacity(0.1),
                height: MediaQuery.of(context).size.height*0.50/3, //130,
                width: double.infinity,
                borderColor: Colors.transparent,
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.analyticsIpAddress,style: TextStyle(fontFamily: 'Poppins',fontWeight: FontWeight.w600),),
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children:[
                        Expanded(
                          child: GlassContainer(
                            height:  height*0.30/3,
                             blur: 15.0,
                                       color:  appModel.darkTheme ? Colors.white.withOpacity(0.06) : Color(0xffBEBEBE).withOpacity(0.2),
                                        borderColor: Colors.transparent,
                                        padding: EdgeInsets.all(8),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Flexible(child: Text('${context.l10n.analyticsMyIp}  ',maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(color:appModel.darkTheme ? Color(0xffACACAC): Color(0xff4D4D4D),fontSize: 11,fontFamily: 'Poppins'),)),
                                                GestureDetector(
                                                  onTap: ()=>setState(() {
                                                    canShowIP = !canShowIP;
                                                  }),
                                                  child:canShowIP ? SvgPicture.asset('assets/images/dark_theme/view_IP.svg') : SvgPicture.asset('assets/images/dark_theme/hide.svg')),
                                                  //Icon(Icons)
                                              ],
      
                                            ),
                                            SizedBox(height: 10,),
                                        !canShowIP ? Text( '***.**.***.**',style: TextStyle(fontFamily: 'Poppins',fontSize: 11),)
                                        : Text( '${ipProvider.realIp}',style: TextStyle(fontFamily: 'Poppins',fontSize: 11),),
      
                                          ],
                                        ),
                          ),
                        ),
                        SizedBox(width: 5,),
                        Expanded(
                          child: GlassContainer(
                            height: height*0.30/3,
                             blur: 15.0,
                                        color: appModel.darkTheme ? Colors.white.withOpacity(0.06) : Color(0xffBEBEBE).withOpacity(0.2),
                                        borderColor: Colors.transparent,
                                        padding: EdgeInsets.only(left:5),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.baseline,
                                          textBaseline: TextBaseline.alphabetic,
                                          children:[
                                         Text('${context.l10n.analyticsVpnIp}  ',maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(color:appModel.darkTheme ? Color(0xffACACAC): Color(0xff222222),fontSize: 11,fontFamily: 'Poppins'),),
                                            RichText(
                            textAlign: TextAlign.justify,
                            maxLines: 1,
                              text: TextSpan(
                                  text: "IPV4: ",
                                  style: TextStyle(
                                      fontSize:11, //mHeight * 0.060 / 3,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color: appModel.darkTheme ? Color(0xffEBEBEB) : Color(0xff00B400)),
                                  children: [
                                TextSpan(
                                    text:ipProvider.currentIPv4,
                                        style: TextStyle(
                                        fontSize:11, //mHeight * 0.056 / 3,
                                        fontWeight: FontWeight.w100,
                                        fontFamily: 'Poppins',
                                        color:appModel.darkTheme ? Color(0xffffffff): Color(0xff333333),
                                        overflow: TextOverflow.ellipsis
                                            ))
                              ])),
                              SizedBox(height: 5,),
                                RichText(
                            textAlign: TextAlign.justify,
                            maxLines: 1,
                              text: TextSpan(
                                  text: "IPV6: ",
                                  style: TextStyle(
                                      fontSize:11, //mHeight * 0.060 / 3,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color:appModel.darkTheme ? Color(0xffEBEBEB) : Color(0xff8D8D8D)
                                      ),
                                  children: [
                                TextSpan(
                                    text:ipProvider.currentIPv6,
                                        style: TextStyle(
                                        fontSize:11, //mHeight * 0.056 / 3,
                                        fontWeight: FontWeight.w100,
                                        fontFamily: 'Poppins',
                                        color:appModel.darkTheme ? Color(0xffffffff): Color(0xff333333),
                                        overflow: TextOverflow.ellipsis
                                        
                                            ))
                              ])),
                                          ]
                                        ),
                          ),
                        )
                        ]
                      ),
                    )
                  ],
                ),
              ),
              //DynamicNetworkSpeedChart(),
              SizedBox(height: 8,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     Row(
                       children: [
                         CircleAvatar(radius: 3, backgroundColor: Color(0xff00DC00)),
                         SizedBox(width: 5),
                         Text(context.l10n.analyticsDownload, style: TextStyle(color:appModel.darkTheme ? Color(0xffACACAC) : Colors.black,fontFamily: 'Poppins',fontSize: 9)),
                       ],
                     ),
                     SizedBox(width: 10),
                     Row(
                       children: [
                         CircleAvatar(radius: 3, backgroundColor: Color(0xff8D8D8D)),
                         SizedBox(width: 5),
                         Text(context.l10n.analyticsUpload, style: TextStyle(color:appModel.darkTheme ? Color(0xffACACAC) : Colors.black,fontFamily: 'Poppins',fontSize: 9)),
                       ],
                     ),
                   ],
                 ),
              //ChartData(),
              Container(
                height: 180,
                child: ChartWidget()),
             // NetworkSpeedChart(),
              Flexible(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: LayoutBuilder(builder: (context, area) {
                  // The panel grows from 20% to full width when the screen
                  // opens. Its content is laid out at the final width and
                  // clipped while it grows, so the header row no longer
                  // overflows ("RenderFlex overflowed") during the animation.
                  final contentWidth =
                      math.max(0.0, math.min(screenWidth, area.maxWidth) - 20);
                  return AnimatedBuilder(
                    builder: (context, snapshot) {
                      return GlassContainer.clearGlass(
                        blur: 1.0,
                        color:appModel.darkTheme ? Colors.grey.withOpacity(0.08): Color(0xffBEBEBE).withOpacity(0.2),
                        width: screenWidth * _widthAnimation.value,
                        borderColor: Colors.transparent,
                        padding: EdgeInsets.all(10),
                        child: ClipRect(
                          child: OverflowBox(
                            minWidth: contentWidth,
                            maxWidth: contentWidth,
                            alignment: Alignment.topCenter,
                            child: Column(
                          children: [
                            Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Expanded, not Flexible + Spacer: those two split the
                                // free space, which pushed the buttons towards the middle.
                                // The title takes all of it, so Clear and Copy always sit
                                // at the right whatever the language.
                                Expanded(child: Text(context.l10n.analyticsLogs,maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(fontFamily: 'Poppins',fontSize: 14,fontWeight: FontWeight.w600),)),
                                Row(
                                  children: [
                                  //   Container(
                                  //     height: 33,//width: 70,
                                  // padding: EdgeInsets.symmetric(vertical:  8,horizontal: 10),
                                  //     decoration: BoxDecoration(
                                  //       color: Colors.grey.withOpacity(0.06),
                                  //       borderRadius: BorderRadius.circular(20)
                                  //     ),
                                  //     child: Row(
                                  //       children:[
                                  //          SvgPicture.asset(),
                                  //          SizedBox(width: 5,),
                                  //         Text('Clear',style: TextStyle(fontFamily: 'Poppins',fontSize: 11),)
                                  //       ]
                                  //     ),
                                  //   ),
                                optionButton(icon: 'assets/images/dark_theme/clear_logs.svg', text: context.l10n.analyticsClear, 
                                onPressed:logProvider.logs.isEmpty ? (){} : (){
                                  logProvider.clearLogs();
                                  showMessage(context.l10n.toastLogsCleared);
                                  // ScaffoldMessenger.of(context)
                                  //   .showSnackBar(SnackBar(
                                  //       backgroundColor: appModel.darkTheme
                                  //           ? Colors.black.withOpacity(0.50)
                                  //           : Colors.white,
                                  //       behavior: SnackBarBehavior.floating,
                                  //       duration: Duration(milliseconds: 200),
                                  //       width: 200,
                                        
                                  //       content: Text(
                                  //         "Logs cleared!",
                                  //         style: TextStyle(
                                  //             color: appModel.darkTheme
                                  //                 ? Colors.white
                                  //                 : Colors.black),
                                  //         textAlign: TextAlign.center,
                                  //       )
                                  //       //content: Text("Sending Message"),
                                  //       ));
                                }
                                
                                ),
      
                                  ],
                                ),
                                SizedBox(width: 5,),
                                optionButton(onPressed:logProvider.logs.isEmpty ? (){} :(){
                                   Clipboard.setData(ClipboardData(text: logProvider.getAllLogs().toString()))
                                .then((value) => showMessage(appL10n.toastCopied)
                                // ScaffoldMessenger.of(context)
                                //     .showSnackBar(SnackBar(
                                //         backgroundColor: appModel.darkTheme
                                //             ? Colors.black.withOpacity(0.50)
                                //             : Colors.white,
                                //         behavior: SnackBarBehavior.floating,
                                //         duration: Duration(milliseconds: 200),
                                //         width: 200,
                                //         content: Text(
                                //           "Copied to clipboard!",
                                //           style: TextStyle(
                                //               color: appModel.darkTheme
                                //                   ? Colors.white
                                //                   : Colors.black),
                                //           textAlign: TextAlign.center,
                                //         )
                                //         //content: Text("Sending Message"),
                                //         ))
                                );
      
                                  }  ,text: context.l10n.analyticsCopy,icon:'assets/images/dark_theme/copy_logs.svg',)
                              ],
                            ),
                            Expanded(
                    // Scroll thumb (design), drawn by _LogsScrollThumb so it
                    // always shows whenever the logs can scroll.
                    child: _LogsScrollThumb(
                      controller: _scrollController,
                      color: appModel.darkTheme
                          ? const Color(0xff737373)
                          : const Color(0xffACACAC),
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        physics: const ClampingScrollPhysics(),
                        child: Padding(
                          // Room on the right so text never runs under the thumb.
                          padding: const EdgeInsets.fromLTRB(8, 8, 14, 8),
                          child: SelectionArea(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (final log in logProvider.logs)
                                  _LogRow(log: log, dark: appModel.darkTheme),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                          ],
                        ),
                          ),
                        ),
                      );
                    }, animation: _widthAnimation,
                  );
                  }),
                ),
              ),
            ],
          ),
        )
      ),
    );
  }
  

//   TextSpan _buildStyledLog(LogEntry log) {
//     final formattedTime = log.timestamp.millisecondsSinceEpoch.toString();
//     final fullMessage = "$formattedTime: ${log.message}";
//     final parts = fullMessage.split("Daemon");
//     final appModel = Provider.of<AppModel>(context,listen: false);
//     if (parts.length == 2) {
//       return TextSpan(
//         style: TextStyle(fontSize: 11),
//         children: [

//         TextSpan(text: parts[0], style: const TextStyle(color: Color(0xffACACAC))),
//         const TextSpan(text: "Daemon", style: TextStyle(color: Color(0xff00DC00), fontWeight: FontWeight.bold)),
//         TextSpan(text: parts[1] + "\n", style: TextStyle(color:appModel.darkTheme ? Colors.white : Colors.black)),
//       ]);
//     } else {
//       return TextSpan(
//         children: [
//           TextSpan(text: formattedTime,style: const TextStyle(color: Color(0xffACACAC),fontSize: 11)),
//           TextSpan(text: ": "+log.message + "\n", style: TextStyle(color: appModel.darkTheme ? Colors.white : Colors.black,fontSize: 11)
// )
//         ],
        
//         );
//     }
//   }
}






/// One line of Logs (design): grey time on the left; on the right the
/// green "[BelnetDaemon]" tag (daemon lines only) above the message.
/// Only these three colours, in both themes.
class _LogRow extends StatelessWidget {
  const _LogRow({required this.log, required this.dark});

  final LogEntry log;
  final bool dark;

  static const _mono = 'JetBrainsMono';

  @override
  Widget build(BuildContext context) {
    final timeColor = dark ? const Color(0xff8D8D8D) : const Color(0xff7A7A7A);
    final tagColor = dark ? const Color(0xff00DC00) : const Color(0xff00B400);
    final textColor = dark ? const Color(0xffE6E6E6) : const Color(0xff1E1E1E);
    TextStyle style(Color c) =>
        TextStyle(fontFamily: _mono, fontSize: 10.5, height: 1.45, color: c);

    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Text(LogProvider.clock(log.timestamp),
                style: style(timeColor)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (log.tag != null)
                  Text('[${log.tag}]', style: style(tagColor)),
                Text(log.message, style: style(textColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class optionButton extends StatelessWidget {
  final String icon;
  final String text;
  final VoidCallback onPressed;
  const optionButton({
    super.key, required this.icon, required this.text, required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final appModel = Provider.of<AppModel>(context);
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 33,//width: 70,
        padding: EdgeInsets.symmetric(vertical:  8,horizontal: 10),
        decoration: BoxDecoration(
          color:appModel.darkTheme ? Colors.grey.withOpacity(0.06) : Colors.white,
        
        ),
        child: Row(
          children:[
             SvgPicture.asset(icon),
             SizedBox(width: 5,),
            Text(text,maxLines: 1,style: TextStyle(fontFamily: 'Poppins',fontSize: 11),)
          ]
        ),
      ),
    );
  }
}

/// Always-visible scroll thumb for the Logs list (3 px, rounded, can be
/// dragged). Drawn here rather than with RawScrollbar, whose thumb did not
/// show up on this screen. Follows scrolling and new log lines.
class _LogsScrollThumb extends StatefulWidget {
  const _LogsScrollThumb({
    required this.controller,
    required this.color,
    required this.child,
  });

  final ScrollController controller;
  final Color color;
  final Widget child;

  @override
  State<_LogsScrollThumb> createState() => _LogsScrollThumbState();
}

class _LogsScrollThumbState extends State<_LogsScrollThumb> {
  static const double _thickness = 3;
  static const double _minLength = 24;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
    // The scroll view attaches after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
  }

  @override
  void didUpdateWidget(covariant _LogsScrollThumb old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller.removeListener(_refresh);
      widget.controller.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: NotificationListener<ScrollMetricsNotification>(
            // New log lines change the content size without scrolling.
            onNotification: (_) {
              _refresh();
              return false;
            },
            child: widget.child,
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          right: 0,
          width: 16, // touch area
          child: LayoutBuilder(builder: (context, box) {
            final c = widget.controller;
            if (!c.hasClients || !c.position.hasContentDimensions) {
              return const SizedBox.shrink();
            }
            final pos = c.position;
            final max = pos.maxScrollExtent;
            if (max <= 0) return const SizedBox.shrink();
            final track = box.maxHeight;
            final view = pos.viewportDimension;
            final length =
                (track * view / (view + max)).clamp(_minLength, track);
            final travel = track - length;
            final top = travel * (pos.pixels / max).clamp(0.0, 1.0);
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onVerticalDragUpdate: (d) {
                if (travel <= 0) return;
                c.jumpTo((pos.pixels + d.delta.dy * max / travel)
                    .clamp(0.0, max));
              },
              child: Stack(
                children: [
                  Positioned(
                    top: top,
                    right: 2,
                    width: _thickness,
                    height: length,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: widget.color,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}
