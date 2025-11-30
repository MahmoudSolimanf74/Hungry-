import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/checKout/widgets/product_ditales_widget.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class CheckOutView extends StatefulWidget {
  const CheckOutView({super.key});

  @override
  State<CheckOutView> createState() => _CheckOutViewState();
}

class _CheckOutViewState extends State<CheckOutView> {
  String? selectedMetod = "cash";
  bool selected = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Order summary",
              fontSize: 20,
              fontweight: FontWeight.w600,
              color: AppColors.payment,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductDitalesWidget(
                    order: '16.48',
                    taxes: '0.3',
                    delivery: '1.5',
                    total: '18.19',
                  ),
                  CustomText(
                    text: "Payment methods",
                    fontSize: 20,
                    fontweight: FontWeight.w600,
                    color: AppColors.payment,
                  ),
                  Gap(20),

                  ListTile(
                    onTap: () => setState(() => selectedMetod = 'cash'),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    tileColor: AppColors.payment,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 5,
                    ),
                    leading: Image.asset(
                      "assets/Hungry_photos/dolar_packground.png",
                    ),
                    title: CustomText(
                      text: "Cash on Delivery",
                      color: AppColors.white,
                      fontSize: 20,
                      fontweight: FontWeight.w500,
                    ),
                    trailing: Radio<String>(
                      value: "cash",
                      activeColor: AppColors.white,
                      groupValue: selectedMetod,
                      onChanged: (value) =>
                          setState(() => selectedMetod = value!),
                    ),
                  ),
                  Gap(20),
                  ListTile(
                    onTap: () => setState(() => selectedMetod = 'visa'),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    tileColor: Colors.blue.shade600,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 5,
                    ),
                    leading: Image.asset(
                      "assets/Hungry_photos/image 13.png",
                      color: Colors.black,
                    ),
                    title: CustomText(
                      text: "visa card",
                      color: AppColors.white,
                      fontSize: 20,
                      fontweight: FontWeight.w500,
                    ),
                    subtitle: CustomText(
                      text: '*** ****** 5463',
                      color: AppColors.white,
                    ),
                    trailing: Radio<String>(
                      value: "visa",
                      activeColor: AppColors.white,
                      groupValue: selectedMetod,
                      onChanged: (value) =>
                          setState(() => selectedMetod = value!),
                    ),
                  ),
                  Gap(5),
                  Row(
                    children: [
                      Checkbox(
                        activeColor: Colors.red,
                        value: selected,
                        onChanged: (value) =>
                            setState(() => selected = !selected),
                      ),
                      CustomText(
                        text: "Save card details for future payments",
                        fontSize: 16,
                        fontweight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        height: 120,
        width: double.infinity,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: "Total", fontSize: 18),
                Gap(8),
                CustomText(text: "\$ 99.99", fontSize: 32),
              ],
            ),
            Spacer(),
            SizedBox(
              height: 60,
              child: CustomButtom(
                text: "pay now",
                ontap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Material(
                        color: Colors.transparent,
                        child: Center(
                          child: Container(
                            width: 300,
                            height: 400,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  size: 70,
                                  color: AppColors.primalColor,
                                ),
                                CustomText(
                                  text: "Success!",
                                  color: AppColors.primalColor,
                                  fontSize: 25,
                                  fontweight: FontWeight.w600,
                                ),
                                CustomText(
                                  text:
                                      "Your payment was successful.\nA receipt for this purchase has\nbeen sent to your email.",
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                                CustomButtom(
                                  text: "Go Back",
                                  ontap: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
