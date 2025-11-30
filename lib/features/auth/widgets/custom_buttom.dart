import 'package:flutter/material.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomAutButtom extends StatelessWidget {
  final Function()? ontap;
  final String text;
  final Color? color;
  final Color? textColor;
  final double? width;
  const CustomAutButtom({
    super.key,
    required this.ontap,
    required this.text,
    this.color = Colors.white,
    this.textColor = Colors.black, this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        width: width,
        height: 50,
        child: Center(
          child: CustomText(text: text, color: textColor, fontSize: 20),
        ),
      ),
    );
  }
}
