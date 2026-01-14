import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const InstaTankApp());
}

class InstaTankApp extends StatelessWidget {
  const InstaTankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InstaTank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Oswald',
      ),
      home: const SplashScreen(),
    );
  }
}
