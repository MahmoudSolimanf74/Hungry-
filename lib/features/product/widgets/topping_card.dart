import 'package:hungry/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ToppingCard extends StatelessWidget {
  final Color? color;
  final GestureTapCallback ontap;
  final String name;
  final String image;
  const ToppingCard({
    super.key,
    required this.image,
    required this.name,
    required this.ontap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: 100,
        height: 120,
        decoration: BoxDecoration(
          color: color ?? Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Image.network(image, width: 120, height: 60),
              Gap(10),
              CustomText(
                text: name,
                color: Colors.black,
                fontSize: 18,
                fontweight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
