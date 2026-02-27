import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wheather_app/screens/home_screen.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(title: 'Home'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF7F8BD9),
              Color(0xFF9FAEF0),
              Color(0xFF5F8FCC),
              Color(0xFF3F4B63),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wb_sunny_rounded,
                size: size.width * 0.22,
                color: Colors.white,
              ),

              SizedBox(height: size.height * 0.03),

              Text(
                "Weather App",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size.width * 0.075,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: size.height * 0.015),

              Text(
                "Loading...",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: size.width * 0.045,
                ),
              ),

              SizedBox(height: size.height * 0.05),

              const CircularProgressIndicator(
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}