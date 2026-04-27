import 'package:bookfly/src/core/shared_prefrence_repository.dart';
import 'package:bookfly/src/layout/app_layout.dart';
import 'package:bookfly/src/modules/login/login_screen.dart';

import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';

class SplashScreeen extends StatelessWidget {
  const SplashScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: AnimatedSplashScreen(
      splash: Image.asset("assets/images/splash.jpg"),
      nextScreen: nextscreen(),
      duration: 2000,
      animationDuration: const Duration(seconds: 2),
      splashIconSize: 600,
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: Colors.white,
    ));
  }

  nextscreen() {
    bool? onboard = SharedPreferencesRepository().getData(key: 'on_board');

    bool isLoggedIn = SharedPreferencesRepository().getLoggedIn();

    if (onboard != null && isLoggedIn) {
      return AppLayout();
    } else if (onboard != null && !isLoggedIn) {
      return const LoginScreen();
    } else {
      return const LoginScreen();
    }
  }
}
