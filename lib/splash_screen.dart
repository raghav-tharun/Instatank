import 'dart:async';
import 'package:flutter/material.dart';
import 'home_screen.dart'; // Replace with your actual first screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to HomeScreen after 4 seconds
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // you can change background color
      body: Center(
        child: Image.asset(
          'assets/logos/instatank.png', // your logo in assets
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}

