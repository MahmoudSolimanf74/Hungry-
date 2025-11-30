import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontweight;

  const CustomText({
    super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontWeight: fontweight,
        fontSize: fontSize,
      ),
      maxLines: 2, // عدد الأسطر اللي عايز تظهر
      overflow: TextOverflow.ellipsis,
    );
  }
}
