import 'package:flutter/material.dart';

/// One line of translated [text] in a box exactly as wide as the English
/// [english] text would be with the same [style]. Buttons keep the width
/// of the original (English) design in every language: shorter
/// translations leave the button as it is, longer ones end with "…"
/// instead of making the button wider.
class EnglishWidthText extends StatelessWidget {
  const EnglishWidthText({
    super.key,
    required this.text,
    required this.english,
    required this.style,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final String english;
  final TextStyle style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final painter = TextPainter(
      text: TextSpan(text: english, style: DefaultTextStyle.of(context).style.merge(style)),
      maxLines: 1,
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    // +1: rounding, so the English text itself never gets an ellipsis.
    final width = painter.width.ceilToDouble() + 1;
    painter.dispose();
    return SizedBox(
      width: width,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        style: style,
      ),
    );
  }
}
