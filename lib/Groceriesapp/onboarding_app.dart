import 'package:flutter/material.dart';
import 'signin.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  bool isWebScreen(BuildContext context) {
    return MediaQuery.of(context).size.width > 600;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    final bool isWeb = isWebScreen(context);

    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND (full visible)
          Positioned.fill(
            child: Image.asset(
              "assets/images/onboardingapp_g.png",
              fit: BoxFit.cover,
            ),
          ),

          // DARK OVERLAY
          Container(color: Colors.black.withOpacity(0.40)),

          // ⭐ CONTENT (shifted down)
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(
                top: isWeb
                    ? height * 0.50
                    : height * 0.53, //👇 Yaha shift control hota hai
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ICON (carrot)
                  Image.asset(
                    "assets/images/Group.png",
                    width: isWeb ? 70 : width * 0.15,
                  ),

                  const SizedBox(height: 10),

                  // WELCOME TEXT
                  Text(
                    "Welcome",
                    style: TextStyle(
                      fontSize: isWeb ? 40 : width * 0.11,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "to our store",
                    style: TextStyle(
                      fontSize: isWeb ? 40 : width * 0.11,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // SMALL TEXT
                  Text(
                    "Get your groceries in as fast as one hour",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isWeb ? 18 : width * 0.04,
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: height * 0.04),

                  // BUTTON
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SignIn()),
                      );
                    },
                    child: Container(
                      width: isWeb ? 280 : width * 0.85,
                      height: isWeb ? 50 : height * 0.065,
                      decoration: BoxDecoration(
                        color: const Color(0xFF90E0C5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: isWeb ? 20 : width * 0.05,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
