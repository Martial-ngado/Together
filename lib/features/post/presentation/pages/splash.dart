import 'dart:async';
import 'package:disparu/features/auth/presentation/pages/auth_page.dart';
import 'package:disparu/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'home_page.dart'; // <-- your next page

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Timer for 5 seconds
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AuthPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:
          Center(
            child: Image.asset('Assets/images/splash_logo.png',fit: BoxFit.cover,),
          ),



    );
  }
}
