import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoSize = size.width * 0.5;

    return AnimatedSplashScreen(
      splash: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/img2.png',
            width: logoSize,
            height: logoSize,
            fit: BoxFit.contain,
          ),
          SizedBox(height: size.height * 0.03),
          Text(
            'PROJECT LATIHAN\nAplikasi Note Sederhana',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: size.width * 0.045,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ],
      ),

      nextScreen: const LoginScreen(),
      splashTransition: SplashTransition.fadeTransition,
      pageTransitionType: PageTransitionType.fade,
      duration: 3000,
      backgroundColor: Colors.white,
    );
  }
}
