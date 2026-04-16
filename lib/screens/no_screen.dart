import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:traveling_app/const/colors/app_colors.dart';

class NoScreen extends StatelessWidget {
  const NoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 80),
          child: LottieBuilder.asset('assets/lotties/404.json', height: 200,width: double.infinity,),
        ),
      ),
    );
  }
}
