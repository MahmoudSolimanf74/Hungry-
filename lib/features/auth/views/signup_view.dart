import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/features/auth/widgets/custom_buttom.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_snack.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_text_form.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  bool isLoading = false;

  AuthRepo authRepo = AuthRepo();

  Future<void> signup() async {
    if (formkey.currentState?.validate() ?? false) {
      try {
        setState(() => isLoading = true);
        final user = await authRepo.signup(
          nameController.text.trim(),
          emailController.text.trim(),
          passwordController.text.trim(),
        );

        if (user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Root()),
          );
        }
        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errorMsg = "error in signup";
        if (e is ApiError) {
          errorMsg = e.message;
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Form(
          child: Center(
            child: Form(
              key: formkey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    Gap(100),
                    Text(
                      "Hungry?",
                      style: GoogleFonts.luckiestGuy(
                        color: AppColors.primalColor,
                        fontSize: 60,
                      ),
                    ),
                    CustomText(
                      text: "Welcome to our Food App",
                      color: AppColors.primalColor,
                    ),
                    Gap(70),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 209, 204, 204),
                        borderRadius: BorderRadius.circular(15),
                        border: BoxBorder.all(
                          color: const Color.fromARGB(255, 77, 76, 76),
                        ),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 40,
                        ),
                        child: Column(
                          children: [
                            Customtextform(
                              text: 'name  ',
                              ispassword: false,
                              controller: nameController,
                            ),
                            Gap(20),
                            Customtextform(
                              text: 'Email Address',
                              ispassword: false,
                              controller: emailController,
                            ),
                            Gap(30),
                            Customtextform(
                              text: 'password',
                              ispassword: true,
                              controller: passwordController,
                            ),
                            Gap(30),
                            isLoading
                                ? CupertinoActivityIndicator(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  )
                                : CustomAutButtom(
                                    ontap: () => signup(),
                                    text: "sign up",
                                    textColor: AppColors.white,
                                    color: AppColors.primalColor,
                                  ),
                            Gap(20),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomAutButtom(
                                    text: "login ",
                                    ontap: () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => LoginView(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Gap(20),
                                Expanded(
                                  child: CustomAutButtom(
                                    text: "Guest ",
                                    ontap: () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Root(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
