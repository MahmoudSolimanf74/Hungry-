import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'custom_text.dart';

SnackBar customSnack(String message, {Color? color, IconData? icon}) {
  return SnackBar(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
    elevation: 6,
    behavior: SnackBarBehavior.floating,
    backgroundColor: color ?? Colors.red.shade700, // افتراضي أحمر للخطأ
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    content: Row(
      children: [
        Icon(
          icon ?? CupertinoIcons.info, // أيقونة افتراضية
          color: Colors.white,
        ),
        const Gap(12),
        Expanded(
          child: CustomText(
            text: message,
            color: Colors.white,
            fontSize: 14,
            fontweight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
