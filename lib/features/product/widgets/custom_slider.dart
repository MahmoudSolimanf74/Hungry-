import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double> onchange;
  const CustomSlider({super.key, required this.value, required this.onchange});

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset("assets/Hungry_photos/product_details.png", height: 250),
        Gap(16),
        Column(
          children: [
            CustomText(
              text:
                  "Customize Your Burger\nto Your Tastes.\nUltimate Experience",
            ),
            Slider(
              min: 0,
              max: 1,
              value: widget.value,
              onChanged: (newValue) {
                widget.onchange(newValue); 
              },
              activeColor: AppColors.primalColor,
              inactiveColor: Colors.grey.shade300,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                CustomText(text: "🥶"),
                Gap(100),
                CustomText(text: "🌶️"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
