import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class CardItems extends StatefulWidget {
  final String image, text, desc;
  final Function()? onadd, onmin, onremove;
  final int count;

  const CardItems({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    this.onadd,
    this.onmin,
    this.onremove,
    required this.count,
  });

  @override
  State<CardItems> createState() => _CardItemState();
}

class _CardItemState extends State<CardItems> {
  late int count;

  @override
  void initState() {
    super.initState();
    count = widget.count;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Image.network(widget.image, width: 110),
                      CustomText(
                        text: widget.text,
                        fontSize: 16,
                        fontweight: FontWeight.w600,
                      ),
                      CustomText(text: widget.desc),
                    ],
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                count += 1;
                              });
                            },
                            child: CircleAvatar(
                              backgroundColor: AppColors.primalColor,
                              child: Icon(
                                CupertinoIcons.add,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          Gap(20),
                          CustomText(text: "$count"),
                          Gap(20),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (count > 1) {
                                  count -= 1;
                                }
                              });
                            },
                            child: CircleAvatar(
                              backgroundColor: AppColors.primalColor,
                              child: Icon(
                                CupertinoIcons.minus,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(10),
                      CustomButtom(text: "remove", ontap: widget.onremove),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
