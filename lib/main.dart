import 'package:flutter/material.dart';
import 'package:slicing_figma_hsi/screens/home_screen.dart';
import 'package:slicing_figma_hsi/screens/home_screen.dart';
import 'package:slicing_figma_hsi/screens/home_notes.dart';
import 'package:slicing_figma_hsi/screens/idea_screen.dart';
import 'package:slicing_figma_hsi/screens/splash_screen.dart';
import 'package:slicing_figma_hsi/screens/register_screen.dart';
import 'package:slicing_figma_hsi/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Project Latihan Slicing Figma',

      // Theme global
      theme: ThemeData(
        primaryColor: const Color(0xFF2F3A8F),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF9E9E9E)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF2F3A8F),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            minimumSize: Size(double.infinity, 50),
          ),
        ),
      ),

      // SplashScreen
      initialRoute: '/splash',

      // Daftar routes
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeSatu(),
        '/homeAkhir': (context) => const HomeNotes(),
        '/idea': (context) => const IdeaScreen(),
      },
    );
  }
}
