import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../map/shared_globe.dart';
import '../map/vpn_home_style.dart';
import '../model/theme_set_provider.dart';
import '../utils/l10n.dart';
import '../utils/show_toast.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  State<AboutPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<AboutPage> with SingleTickerProviderStateMixin{
  final ScrollController scrollController = ScrollController();


  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;



 @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),//300
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0), // Start from right
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward(); // Start animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }






  @override
  Widget build(BuildContext context) {
    final appModel = Provider.of<AppModel>(context);
    final mHeight = MediaQuery.of(context).size.height;
    final mWidth = MediaQuery.of(context).size.width;
    return SlideTransition(
      position: _offsetAnimation,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Longer translations ("À PROPOS DE BELNET",
                    // "INFORMAZIONI SU BELNET") stay on one line and shrink
                    // to fit instead of wrapping under the close button.
                    Expanded(
                      child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: RichText(
                        maxLines: 1,
                        softWrap: false,
                        text: TextSpan(
                            text: _headerParts(context.l10n.aboutHeader).$1,
                            style: TextStyle(
                                fontSize: mHeight *
                                    0.09 /
                                    3,
                                //fontWeight: FontWeight.w900,
                                fontFamily: 'Conthrax',
                                // Light: grey ABOUT + black BELNET (design).
                                color: appModel.darkTheme
                                    ? Color(0xff8D8D8D)
                                    : Color(0xffA1A1A1)),
                            children: [
                          TextSpan(
                              text: _headerParts(context.l10n.aboutHeader).$2,
                              style: TextStyle(
                                  fontSize:
                                      mHeight *
                                          0.09 /
                                          3,
                                  //fontWeight: FontWeight.w900,
                                  fontFamily: 'Conthrax',
                                  color:appModel.darkTheme ? const Color(0xffEBEBEB) : Color(0xff222222)))
                        ])),
                      ),
                    ),
                    
                  ],
                ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:  12.0),
              child: GestureDetector(
                        onTap: (() {
                          Navigator.pop(context);
                        }),
                        child: Container(
                          child: SvgPicture.asset(
                              appModel.darkTheme
                                  ? 'assets/images/About_Close_dark.svg'
                                  : 'assets/images/Close_about_white_theme.svg',
                              width: mHeight * 0.09 / 3,
                              height: mHeight * 0.09 / 3),
                        ),
                      ),
            )
          ],
        ),
        body: Stack(
          children: [
            // Plain page colour + the app's globe rising from the bottom
            // behind the glass panel (design), instead of the old
            // background image.
            Positioned.fill(
              child: ColoredBox(
                  color: VpnHomeStyle.of(appModel.darkTheme).background),
            ),
            Positioned.fill(
              child: BackdropGlobe(dark: appModel.darkTheme, horizon: 0.60),
            ),
            Positioned.fill(
              child: Container(
            // padding: EdgeInsets.only(right:mHeight*0.05/3),
            child: Container(
                // color: appModel.darkTheme ? Colors.black.withOpacity(0.5) : Color(0x33FFFFFF).withOpacity(0.02),
                // borderColor: Colors.transparent,
              child: SafeArea(
                child: GlassContainer.clearGlass(
                    margin: EdgeInsets.only(bottom: 15,left:10,right:10),
                    color:appModel.darkTheme ? Color(0xff0B0B0B).withOpacity(0.8) :Color(0x33F5F5F5).withOpacity(0.3), //.black38, // Colors.transparent,
          borderColor:appModel.darkTheme ? Color(0xffACACAC).withOpacity(0.6): Color(0xffACACAC)
          ,borderWidth: 0.5,
                    padding: EdgeInsets.only(top: 20,right: 10),
                    
                  child: RawScrollbar(
                            thumbColor:
                    appModel.darkTheme ? const Color(0xff737373) :const Color(0xffACACAC),
                            //controller: scrollController,
                            thumbVisibility: true,
                            thickness: 3,
                            minThumbLength: 10.0,
                            interactive: true,
                            radius: Radius.circular(10),
                            child: Container(
                  //color: appModel.darkTheme ?const Color(0xff111117) :const Color(0xffE3E3E3),
                                  padding: EdgeInsets.only(left: 5.0),
                  child: SingleChildScrollView(
                    physics: ClampingScrollPhysics(),
                      child: Padding(
                    
                    padding: EdgeInsets.only(
                        left: 8, right: 15),
                    // About text from the translations (aboutBody):
                    // headings, "Label: text" lines and links are styled
                    // the same way as the old hand-written page.
                    child: _AboutText(
                        text: context.l10n.aboutBody,
                        dark: appModel.darkTheme),
                  )),
                            ),
                          ),
                ),
              ),
            )),
            ),
          ],
        ),
      ),
    );
  }
}

class NoGlowScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}


/// "ABOUT BELNET" -> ("ABOUT", " BELNET"): first word grey, the rest bright
/// (design). Languages without a space show it all in the first colour.
(String, String) _headerParts(String header) {
  final i = header.indexOf(' ');
  if (i <= 0) return (header, '');
  return (header.substring(0, i), header.substring(i));
}

/// The About text (one translated string) laid out like the old page:
/// the first line ("About BelNet") is dropped (the page title says it),
/// questions and short "...:" lines are headings, "Label: text" lines get
/// a bold label, web addresses open in the browser and e-mail addresses
/// are copied.
class _AboutText extends StatelessWidget {
  const _AboutText({required this.text, required this.dark});

  final String text;
  final bool dark;

  static final RegExp _link = RegExp(
      r'(https?://[^\s]+)|([A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,})');
  static final RegExp _labelLine = RegExp(r'^([^:：]{2,40})[:：]\s+(.+)$');

  bool _isHeading(String line) {
    final t = line.trim();
    if (t.endsWith('?') || t.endsWith('？') || t.endsWith('؟')) return true;
    return (t.endsWith(':') || t.endsWith('：')) && t.length <= 40;
  }

  @override
  Widget build(BuildContext context) {
    final body = TextStyle(
        fontSize: 14,
        fontFamily: 'Poppins',
        color: dark ? const Color(0xffACACAC) : const Color(0xff737373));
    final heading = TextStyle(
        fontSize: 14,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        color: dark ? Colors.white : Colors.black);
    final linkStyle = body.copyWith(
        color: const Color(0xff00DC00), decoration: TextDecoration.underline);

    List<InlineSpan> withLinks(String line) {
      final spans = <InlineSpan>[];
      var at = 0;
      for (final m in _link.allMatches(line)) {
        if (m.start > at) spans.add(TextSpan(text: line.substring(at, m.start)));
        var target = m.group(0)!;
        var tail = '';
        while (target.isNotEmpty && '.,;)'.contains(target[target.length - 1])) {
          tail = target[target.length - 1] + tail;
          target = target.substring(0, target.length - 1);
        }
        final isUrl = m.group(1) != null;
        spans.add(TextSpan(
          text: target,
          style: linkStyle,
          recognizer: TapGestureRecognizer()
            ..onTap = () async {
              if (isUrl) {
                final uri = Uri.tryParse(target);
                if (uri != null) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              } else {
                await Clipboard.setData(ClipboardData(text: target));
                showMessage(appL10n.toastCopied);
              }
            },
        ));
        if (tail.isNotEmpty) spans.add(TextSpan(text: tail));
        at = m.end;
      }
      if (at < line.length) spans.add(TextSpan(text: line.substring(at)));
      return spans;
    }

    final lines = text.split('\n');
    // Drop the first non-empty line (the "About BelNet" title).
    final first = lines.indexWhere((l) => l.trim().isNotEmpty);
    final children = <Widget>[];
    for (var i = first + 1; i < lines.length; i++) {
      final line = lines[i].trimRight();
      if (line.trim().isEmpty) continue;
      if (_isHeading(line)) {
        children.add(Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 2),
          child: Text(line.trim(), style: heading),
        ));
        continue;
      }
      final label = _labelLine.firstMatch(line.trim());
      final spans = label != null
          ? <InlineSpan>[
              TextSpan(text: '${label.group(1)}: ', style: heading),
              ...withLinks(label.group(2)!),
            ]
          : withLinks(line.trim());
      children.add(Padding(
        padding: EdgeInsets.only(top: label != null ? 10 : 6),
        child: RichText(
          textAlign: TextAlign.justify,
          text: TextSpan(style: body, children: spans),
        ),
      ));
    }
    children.add(const SizedBox(height: 16));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
