import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class HistoryItem extends StatelessWidget {
  const HistoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  "assets/Hungry_photos/home/home_4.png",
                  width: 140,
                  cacheWidth: 200,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Hamburger Hamburger",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                    ),
                    CustomText(
                      text: "Qty : X4",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                    ),
                    CustomText(
                      text: "price : 4.9\$",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ],
            ),
            Gap(20),
            CustomButtom(text: "Order Again", width: double.infinity),
          ],
        ),
      ),
    );
  }
}
