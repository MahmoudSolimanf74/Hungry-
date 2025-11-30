import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/views/login_view.dart';
import 'package:hungry/root.dart';
import 'package:hungry/shared/hungry_logo.dart';

class SplachView extends StatefulWidget {
  const SplachView({super.key});

  @override
  State<SplachView> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplachView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _textAnimation;
  late Animation<Offset> _imageAnimation;

  AuthRepo authRepo = AuthRepo();

  Future<void> cheaklogin() async {
    if (authRepo.isLogedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Root()),
      );
    } else if (authRepo.isGuest) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Root()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginView()),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    // Animation Controller
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // النص ينزل من فوق
    _textAnimation = Tween<Offset>(
      begin: const Offset(0, -1), // فوق
      end: Offset.zero, // مكانه الطبيعي
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // الصورة تطلع من تحت
    _imageAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // تحت
      end: Offset.zero, // مكانها الطبيعي
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // تشغيل الأنيميشن
    _controller.forward();

    // بعد 3 ثواني روح للصفحة التانية
    Timer(const Duration(seconds: 4), cheaklogin);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primalColor,
      width: double.infinity,
      height: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SlideTransition(
            position: _textAnimation,
            child: HungryLogo(fontsize: 60, color: Colors.white),
          ),
          const SizedBox(height: 160),
          SlideTransition(
            position: _imageAnimation,
            child: Image.asset("assets/Hungry_photos/splash_screen.png"),
          ),
        ],
      ),
    );
  }
}
