import 'package:flutter/material.dart';
import 'package:traveling_app/const/colors/app_colors.dart';
import 'package:traveling_app/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 2)).then((v) {
      Navigator.pushReplacementNamed(navigatorKey.currentContext!, '/on_board');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blue,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 85),
          child: Image.asset('assets/images/logo.png', height: 106),
        ),
      ),
    );
  }
}
