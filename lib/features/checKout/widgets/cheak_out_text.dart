import 'package:flutter/material.dart';
import 'package:hungry/shared/custom_text.dart';

class CheakOutText extends StatelessWidget {
  final String text;
  final FontWeight? fontWeight;
  final Color? color;
  const CheakOutText({super.key, required this.text, this.fontWeight, this.color});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text: text,
      fontSize: 18,
      color: color,
      fontweight: fontWeight,
    );
  }
}
