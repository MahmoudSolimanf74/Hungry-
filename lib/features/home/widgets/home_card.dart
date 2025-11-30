import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_text.dart';

class HomeCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final String rate;
  final String price;
  const HomeCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.rate,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(image, width: 130, height: 135)),
            CustomText(text: name, fontSize: 18),
            Gap(3),
            CustomText(text: description),
            Gap(5),
            Row(
              children: [
                CustomText(text: "⭐ $rate"),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: CustomText(
                    text: "$price\$",
                    fontweight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
