import 'package:flutter/material.dart';
import 'package:hungry/features/home/data/product_modle.dart';
import 'package:hungry/features/home/data/product_repo.dart';
import 'package:hungry/features/home/widgets/catigory.dart';
import 'package:hungry/features/home/widgets/home_card.dart';
import 'package:hungry/features/home/widgets/user_data.dart';
import 'package:hungry/features/product/views/product_details_views.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Homeview extends StatefulWidget {
  const Homeview({super.key});

  @override
  State<Homeview> createState() => _HomeviewState();
}

class _HomeviewState extends State<Homeview> {
  List<String> catigory = [
    "All",
    "Combos",
    "Sliders",
    "classic",
    "hamada",
    "salata",
  ];
  int currentindex = 0;
  ProductRepo productRepo = ProductRepo();

  List<ProductModel>? products;

  Future<void> getproduct() async {
    final response = await productRepo.getProducts();
    setState(() {
      products = response;
    });
  }

  @override
  void initState() {
    getproduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: products == null,
      child: Scaffold(
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                elevation: 4,
                backgroundColor: Colors.white,
                pinned: true,
                toolbarHeight: 180,
                flexibleSpace: Padding(
                  padding: const EdgeInsets.only(top: 60, right: 20, left: 20),
                  child: UserData(),
                ),
              ),

              SliverToBoxAdapter(
                ///catigory
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Catigory(
                    catigory: catigory,
                    currentindex: currentindex,
                  ),
                ),
              ),

              SliverPadding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final product = products?[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsViews(productId: product!.id),
                            ),
                          );
                        },
                        child: Skeletonizer(
                          enabled:
                              product ==
                              null, // لو البيانات لسه null يظهر skeleton
                          child: product == null
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                )
                              : HomeCard(
                                  image: product.image,
                                  name: product.name,
                                  description: product.description,
                                  rate: product.rating,
                                  price: product.price,
                                ),
                        ),
                      );
                    },
                    childCount:
                        products?.length ??
                        6, // عدد skeleton placeholders قبل البيانات
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 3,
                    childAspectRatio: .7,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
