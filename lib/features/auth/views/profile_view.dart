import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_modle.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/shared/custom_buttom.dart';
import 'package:hungry/shared/custom_snack.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_form.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController visa = TextEditingController();
  AuthRepo authRepo = AuthRepo();
  UserModle? userModle;
  String? selctedimage;
  bool isGuest = false;
  bool isLoding = false;

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();

      setState(() {
        userModle = user;
        if (userModle != null) {
          name.text = userModle!.name;
          email.text = userModle!.email;
          address.text = userModle!.address ?? "no address";
        }
      });
    } catch (e) {
      String errorMsg = "error in signup";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  Future<void> pickimage() async {
    final pickedimage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedimage != null) {
      setState(() {
        selctedimage = pickedimage.path;
      });
    }
  }

  Future<void> updateprofiledata() async {
    setState(() => isLoding = true);
    try {
      final user = await authRepo.updateprofiledata(
        name: name.text.trim(),
        email: email.text.trim(),
        address: address.text.trim(),
        Visa: visa.text.trim(),
        image: selctedimage,
      );

      setState(() {
        userModle = user;
        isLoding = false;
      });
    } catch (e) {
      String errorMsg = "error in signup";
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  }

  Future<void> logout() async {
    setState(() => isLoding = true);
    await authRepo.logOut();
    setState(() => isLoding = false);
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginView()),
    );
  }

  Future<void> autoLogIn() async {
    final user = await authRepo.autoLogin();
    setState(() => isGuest = authRepo.isGuest);
    if (user != null) setState(() => userModle = user);
  }

  @override
  void initState() {
    getProfileData();
    autoLogIn();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!isGuest) {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.primalColor,
        appBar: AppBar(
          backgroundColor: AppColors.primalColor,
          actions: [
            GestureDetector(
              child: Icon(Icons.settings, color: AppColors.white),
            ),
            Gap(10),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Skeletonizer(
              enabled: userModle == null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        width: 2,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,

                    child: selctedimage != null
                        ? Image.file(File(selctedimage!), fit: BoxFit.cover)
                        : (userModle?.image != null &&
                              userModle!.image!.isNotEmpty)
                        ? Image.network(
                            userModle!.image!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.person),
                          )
                        : Icon(Icons.person),
                  ),
                  Gap(10),
                  CustomButtom(
                    text: "upload image",
                    color: AppColors.white,
                    textColor: Colors.black,
                    width: 220,
                    ontap: () {
                      pickimage();
                    },
                  ),

                  Gap(20),
                  Customtextform(
                    text: name.text,
                    ispassword: false,
                    controller: name,
                  ),
                  Gap(20),
                  Customtextform(
                    text: email.text,
                    ispassword: false,
                    controller: email,
                  ),
                  Gap(20),
                  Customtextform(
                    text: address.text,
                    ispassword: false,
                    controller: address,
                  ),
                  Gap(20),
                  Divider(),
                  Gap(20),

                  userModle?.visa == null
                      ? Customtextform(
                          text: "Add Visa Card",
                          ispassword: false,
                          controller: visa,
                          inputType: TextInputType.number,
                        )
                      : ListTile(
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
                            text: userModle?.visa ?? '*** ****** 5463',
                            color: AppColors.white,
                          ),
                        ),
                  Gap(100),
                ],
              ),
            ),
          ),
        ),

        bottomSheet: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          height: 80,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: isLoding
                  ? Row(
                      children: [
                        Expanded(
                          child: CupertinoActivityIndicator(
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomButtom(
                          text: "edit profile",
                          icon: Icons.edit,
                          ontap: () {
                            updateprofiledata();
                          },
                        ),
                        Spacer(),
                        CustomButtom(
                          text: "logout",
                          icon: Icons.logout,
                          ontap: () {
                            logout();
                          },
                        ),
                      ],
                    ),
            ),
          ),
        ),
      );
    } else if (isGuest) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: CustomText(text: "guest Mod")),
          CustomButtom(
            width: 200,
            text: "logout",
            icon: Icons.logout,
            ontap: () {
              logout();
            },
          ),
        ],
      );
    }
    return SizedBox(child: CustomText(text: "hmada", fontSize: 50));
  }
}
