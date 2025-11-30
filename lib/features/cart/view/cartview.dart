import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/cart/data/cart_model.dart';
import 'package:hungry/features/cart/data/cart_repo.dart';
import 'package:hungry/features/cart/widgets/card_items.dart';
import 'package:hungry/features/checKout/views/check_out_view.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class Cartview extends StatefulWidget {
  const Cartview({super.key});

  @override
  State<Cartview> createState() => _CartviewState();
}

class _CartviewState extends State<Cartview> {
  CartRepo cartRepo = CartRepo();
  GetCartResponse? cartResponse;

  Future<void> getCartData() async {
    final response = await cartRepo.getCartData();
    setState(() {
      cartResponse = response;
    });
  }

  @override
  void initState() {
    super.initState();
    getCartData();
  }

  int count = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: ListView.builder(
          itemCount: 2,
          itemBuilder: (context, index) {
            final response = cartResponse?.cartData.items[index];
            if (response == null) {
              return CupertinoActivityIndicator();
            }
            return CardItems(
              image: response.image,
              text: response.name,
              desc: response.name,
              count: count,
            );
          },
        ),
      ),

      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        height: 100,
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

            SizedBox(
              height: 60,
              child: CustomButtom(
                text: "Checkout",
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return CheckOutView();
                      },
                    ),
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
