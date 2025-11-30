import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class Catigory extends StatefulWidget {
  final List catigory;
  final int currentindex;
  const Catigory({
    super.key,
    required this.catigory,
    required this.currentindex,
  });

  @override
  State<Catigory> createState() => _CatigoryState();
}

class _CatigoryState extends State<Catigory> {
  late int currentindex;
  @override
  void initState() {
    currentindex = widget.currentindex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...List.generate(widget.catigory.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      currentindex = index;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 8),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: currentindex == index
                          ? AppColors.primalColor
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CustomText(
                      text: widget.catigory[index],
                      color: currentindex == index ? Colors.white : null,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        Gap(25),
      ],
    );
  }
}
