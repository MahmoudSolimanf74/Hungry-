import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/cart/data/cart_model.dart';
import 'package:hungry/features/cart/data/cart_repo.dart';
import 'package:hungry/features/product/data/side_product_model.dart';
import 'package:hungry/features/product/data/side_product_repo.dart';
import 'package:hungry/features/product/widgets/custom_slider.dart';
import 'package:hungry/features/product/widgets/topping_card.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_snack.dart';
import 'package:hungry/shared/custom_text.dart';

class ProductDetailsViews extends StatefulWidget {
  final int productId;
  const ProductDetailsViews({super.key, required this.productId});

  @override
  State<ProductDetailsViews> createState() => _ProductDetailsViewsState();
}

class _ProductDetailsViewsState extends State<ProductDetailsViews> {
  double value = .5;
  bool isLoading = false;
  int? productId;
  List<int> selectedTopping = [];
  List<int> selectedSideOptions = [];
  List<SideProductModel> toppings = [];
  List<SideProductModel> sideOptions = [];

  SideProductRepo sideProductRepo = SideProductRepo();

  Future<void> getToppings() async {
    final response = await sideProductRepo.getTopping();
    setState(() {
      toppings = response;
    });
  }

  Future<void> getSideOptions() async {
    final response = await sideProductRepo.getSideSptions();
    setState(() {
      sideOptions = response;
    });
  }

  @override
  void initState() {
    super.initState();
    productId = productId;
    getToppings();
    getSideOptions();
  }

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
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomSlider(
              value: value,
              onchange: (newValue) {
                setState(() {
                  value = newValue;
                });
              },
            ),

            Gap(20),
            CustomText(text: "Toppings", fontSize: 18),
            Gap(8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: toppings.isEmpty
                  ? CircularProgressIndicator()
                  : Row(
                      children: [
                        ...List.generate(
                          toppings.isEmpty ? 4 : toppings.length,
                          (index) {
                            final selectedsideproduct = toppings[index];
                            final isSelected = selectedTopping.contains(index);
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ToppingCard(
                                name: selectedsideproduct.name,
                                image: selectedsideproduct.image,
                                color: isSelected ? Colors.green : null,
                                ontap: () {
                                  setState(() {
                                    if (selectedTopping.contains(index)) {
                                      selectedTopping.remove(index);
                                    } else {
                                      selectedTopping.add(index);
                                    }
                                  });
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
            ),
            Gap(50),
            CustomText(text: "Side Options", fontSize: 18),
            Gap(8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: sideOptions.isEmpty
                  ? CircularProgressIndicator()
                  : Row(
                      children: [
                        ...List.generate(sideOptions.length, (index) {
                          final selectedSideOption = sideOptions[index];
                          final isSelected = selectedSideOptions.contains(
                            index,
                          );
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ToppingCard(
                              image: selectedSideOption.image,
                              name: selectedSideOption.name,
                              color: isSelected ? Colors.green : null,
                              ontap: () {
                                setState(() {
                                  if (selectedSideOptions.contains(index)) {
                                    selectedSideOptions.remove(index);
                                  } else {
                                    selectedSideOptions.add(index);
                                  }
                                });
                              },
                            ),
                          );
                        }),
                      ],
                    ),
            ),
            Gap(50),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: "Total", fontSize: 18),
                    Gap(8),
                    CustomText(text: "\$ 19.99", fontSize: 32),
                  ],
                ),

                isLoading
                    ? CircularProgressIndicator()
                    : CustomButtom(
                        text: "Add To Cart",
                        ontap: () async {
                          try {
                            setState(() {
                              isLoading = true;
                            });
                            final cartitem = CartModel(
                              productId: productId == null ? 1 : productId!,
                              quantity: 1,
                              spicy: value,
                              toppings: selectedTopping,
                              sideOptions: selectedSideOptions,
                            );
                            await CartRepo().addToCart(
                              CartRequestModel(cartItems: [cartitem]),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              customSnack("Done", color: AppColors.primalColor),
                            );
                            setState(() {
                              isLoading = false;
                            });
                          } catch (e) {
                            throw ApiError(message: e.toString());
                          }
                        },
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
