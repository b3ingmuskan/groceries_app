import 'package:flutter/material.dart';
import 'package:demo/Groceriesapp/services/token_service.dart';
import 'package:demo/Groceriesapp/homeg.dart';
import 'package:demo/Groceriesapp/log.dart';
import 'onboarding_app.dart';

class SplashImageScreen extends StatefulWidget {
  const SplashImageScreen({super.key});

  @override
  State<SplashImageScreen> createState() => _SplashImageScreenState();
}

class _SplashImageScreenState extends State<SplashImageScreen> {
  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    String? token = await TokenService.getToken();

    if (token != null) {
      // USER ALREADY LOGGED IN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      // USER NOT LOGGED IN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SizedBox(
        height: height,
        width: width,
        child: Image.asset("assets/images/splashg.png", fit: BoxFit.cover),
      ),
    );
  }
}
