import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myapp2/main.dart'; // Or wherever your LoginPage is

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Delay 5 seconds, then go to AuthGate (which leads to LoginPage or ServicesPage)
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'assets/logo.jpg', // Replace with your actual splash image path
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
