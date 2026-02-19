import 'package:demo/Bar.dart';
import 'package:demo/forgot.dart';
import 'package:demo/register.dart';
import 'package:flutter/material.dart';
import 'scrollview.dart';
import 'list.dart';
import 'CircleAvatar.dart';
import 'Card.dart';
import 'Stack.dart';
import 'Fullstack.dart';
import 'FlutterImages.dart';
import 'BoxD.dart';
import 'RowE.dart';
import 'Bar.dart';
import 'Login.dart';
import 'Reel.dart';
import 'phone.dart';
import 'otp.dart';
import 'pages/mainpages.dart';
import 'pages/homepage.dart';
import 'pages/setting.dart';
import 'pages/fav.dart';
import 'cofeeapp/intropage.dart';
import 'cofeeapp/HomePage.dart';
import 'shoe_app/Homepage.dart';
import 'shoe_app/DetailViewPage.dart';
import 'shoe_app/splash_screen.dart';
import 'dashboard_screen.dart';
import 'Splash.dart';
import 'video_screen.dart';
import 'subject_screens.dart';
import 'sliver_appbar.dart';
import 'onboarding__Screen.dart';
import 'LoginG.dart';
import 'SignG.dart';
import 'ForgetG.dart';
import 'Groceriesapp/Gsplash_screen.dart';
import 'Groceriesapp/onboarding_app.dart';
import 'Groceriesapp/signin.dart';
import 'Groceriesapp/homeg.dart';
import 'Groceriesapp/explore.dart';
import 'Groceriesapp/drink.dart';
import 'Groceriesapp/egg.dart';
import 'Groceriesapp/cart_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Home Page",
      // theme: ThemeData(primarySwatch: Colors.blue),
      // 🌞 LIGHT THEME (Blinkit Green)
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF00A884),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00A884),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      // 🌙 DARK THEME
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00A884),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      // 🌗 SYSTEM FOLLOW
      themeMode: ThemeMode.system,

      home: SplashImageScreen(),

      /*home: OnboardingScreen(),
      routes: {
        "/login": (context) => login(),
        "/signup": (context) => SignupPage(),
        "/forgot": (context) => const ForgotPasswordPage(),
        "/onboarding": (context) => const OnboardingScreen(),
        "/home": (context) => NavigationRails(),
      },*/

      //home: Myphone(),
      //initialRoute: 'phone',
      //routes: {'phone': (context) => Myphone(), 'otp': (context) => Myotp()},
    );
  }
}
