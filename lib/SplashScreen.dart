import 'package:finalproject/onBording.dart';
import 'package:finalproject/signIn.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final bool? onboardingSeen = prefs.getBool('onboarding_seen');

    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    if (onboardingSeen == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const signIn()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnBoarding()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff54408C),
      body: Center(
        child: Image.asset(
          'assets/images/Bazzar.png',
          width: 200,
        ),
      ),
    );
  }
}