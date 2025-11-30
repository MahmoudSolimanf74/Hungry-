import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/shared/hungry_logo.dart';
import 'package:hungry/shared/custom_text.dart';

class UserData extends StatelessWidget {
  const UserData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HungryLogo(fontsize: 50,color: AppColors.primalColor,),
                CustomText(
                  text: "Hello , Ghost",
                  color: const Color.fromARGB(255, 73, 73, 73),
                  fontSize: 15,
                ),
              ],
            ),
            Spacer(),
            CircleAvatar(
              backgroundColor: AppColors.primalColor,
              child: Icon(CupertinoIcons.person, color: Colors.white),
            ),
          ],
        ),
        Gap(10),
        Material(
          elevation: 3,
          borderRadius: BorderRadius.circular(20),
          child: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.white),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.white),
              ),
              hintText: "search...",
              prefixIcon: Icon(CupertinoIcons.search),
            ),
          ),
        ),
        Gap(25),
      ],
    );
  }
}
