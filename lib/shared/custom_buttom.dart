import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomButtom extends StatelessWidget {
  final String text;
  final Function()? ontap;
  final double? width;
  final Color? color;
  final IconData? icon;
  final Color? textColor;
  const CustomButtom({
    super.key,
    required this.text,
    this.ontap,
    this.width,
    this.color,
    this.icon, this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color btncolor = color ?? AppColors.primalColor;

    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        decoration: BoxDecoration(
          color: btncolor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Row(
            children: [
              CustomText(text: text, fontSize: 18, color: textColor ?? Colors.white),
              Gap(10),
              if (icon != null) ...[
                const SizedBox(width: 8),
                Icon(icon, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
