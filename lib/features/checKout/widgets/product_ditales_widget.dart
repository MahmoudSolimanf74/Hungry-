import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/checKout/widgets/cheak_out_text.dart';

class ProductDitalesWidget extends StatelessWidget {
  final String order, taxes, delivery, total;
  const ProductDitalesWidget({
    super.key,
    required this.order,
    required this.taxes,
    required this.delivery,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(10),
        checkoutWidget("Order", "\$$order", false, false),
        Gap(10),
        checkoutWidget("Taxes", "\$$taxes", false, false),
        Gap(10),
        checkoutWidget("Delivery fees", "\$$delivery", false, false),
        Gap(10),
        Divider(),
        Gap(10),
        checkoutWidget("Total:", "\$$total", true, true),
        Gap(20),
        checkoutWidget("Estimated delivery time: ", "15 - 30 mins", true, true),
        Gap(50),
      ],
    );
  }
}

Widget checkoutWidget(String text, String price, isbold, iscolored) {
  return Row(
    children: [
      CheakOutText(
        text: text,
        fontWeight: isbold ? FontWeight.w600 : null,
        color: iscolored ? AppColors.payment : Color(0Xff7D7D7D),
      ),
      Spacer(),
      CheakOutText(
        text: price,
        fontWeight: isbold ? FontWeight.w600 : null,
        color: iscolored ? AppColors.payment : Color(0Xff7D7D7D),
      ),
    ],
  );
}
