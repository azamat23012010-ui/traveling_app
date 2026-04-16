import 'package:flutter/material.dart';
import 'package:traveling_app/screens/home_screen.dart';
import 'package:traveling_app/screens/no_internet_screen.dart';
import 'package:traveling_app/screens/no_screen.dart';
import 'package:traveling_app/screens/on_boarding_screen.dart';
import 'package:traveling_app/screens/splash_screen.dart';

class AppRouter {
  static Route? onGeneraterRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/splash':
        return onPage(SplashScreen());
      case '/no_internet':
        return onPage(NoInternetScreen());
      case '/on_board':
        return onPage(OnBoardingScreen());
      case '/home':
        return onPage(HomeScreen());
      default:
        return onPage(NoScreen());
    }
  }

  static MaterialPageRoute onPage(Widget page) =>
      MaterialPageRoute(builder: (context) => page);
}
