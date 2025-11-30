import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/signup_view.dart';
import 'package:hungry/features/auth/widgets/custom_buttom.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/custom_snack.dart';
import 'package:hungry/shared/custom_text.dart';

import 'package:hungry/shared/custom_text_form.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  AuthRepo authRepo = AuthRepo();
  bool isLoading = false;

  @override
  void initState() {
    emailController.text = "Ghost1212@gmail.com";
    passwordController.text = "12345678";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> login() async {
      if (formKey.currentState!.validate()) {
        setState(() => isLoading = true);
        try {
          final user = await authRepo.login(
            emailController.text.trim(),
            passwordController.text.trim(),
          );

          if (user != null) {
            Navigator.push(
              // ignore: use_build_context_synchronously
              context,
              MaterialPageRoute(builder: (context) => Root()),
            );
          }
        } catch (e) {
          String errorMsg = "error in login ";
          if (e is ApiError) {
            errorMsg = e.message;
          }
          ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
        } finally {
          setState(() => isLoading = false);
        }
      }
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.white,
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    Gap(150),
                    Text(
                      "Hungry?",
                      style: GoogleFonts.luckiestGuy(
                        color: AppColors.primalColor,
                        fontSize: 60,
                      ),
                    ),
                    CustomText(
                      text: 'Welcome Back, Discover the Fast Food',
                      color: AppColors.primalColor,
                    ),
                    Gap(120),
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
                          vertical: 20,
                        ),
                        child: Column(
                          children: [
                            Customtextform(
                              text: 'E-mail Address  ',
                              ispassword: false,
                              controller: emailController,
                            ),
                            Gap(20),
                            Customtextform(
                              text: 'Password',
                              ispassword: true,
                              controller: passwordController,
                            ),
                            Gap(30),
                            isLoading
                                ? CupertinoActivityIndicator(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  )
                                : CustomAutButtom(
                                    ontap: login,
                                    text: "Login",
                                    textColor: AppColors.white,
                                    color: AppColors.primalColor,
                                  ),
                            Gap(20),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomAutButtom(
                                    text: "Signup ",
                                    ontap: () {
                                      if (!isLoading) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => SignupView(),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                                Gap(20),
                                Expanded(
                                  child: CustomAutButtom(
                                    text: "Guest ",
                                    ontap: () {
                                      if (!isLoading) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => Root(),
                                          ),
                                        );
                                      }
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
