import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ⭐ PAGEVIEW
          PageView(
            controller: controller,
            onPageChanged: (_) {
              setState(() {});
            },
            children: [
              onboardingPage(
                "assets/images/Discover.png",
                const LinearGradient(
                  colors: [Color(0xff6A11CB), Color(0xff2575FC)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              onboardingPage(
                "assets/images/Fav.png",
                const LinearGradient(
                  colors: [Color(0xff21D4FD), Color(0xffB721FF)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              onboardingPage(
                "assets/images/Upload.png",
                const LinearGradient(
                  colors: [Color(0xffF7971E), Color(0xffFFD200)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ],
          ),

          // ⭐ INDICATOR
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: controller,
                count: 3,
                effect: const WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                ),
              ),
            ),
          ),

          // ⭐ GET STARTED BUTTON (only on last page)
          Positioned(
            bottom: 28,
            left: 20,
            right: 20,
            child: (controller.hasClients ? controller.page?.round() : 0) == 2
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white70,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: () {
                      Navigator.pushReplacementNamed(context, "/login");
                    },

                    child: const Text(
                      "Get Started",
                      style: TextStyle(fontSize: 30),
                    ),
                  )
                : const SizedBox(), // ⭐ First 2 pages → NO BUTTON
          ),
        ],
      ),
    );
  }

  // ⭐ ONBOARDING PAGE DESIGN – FULLSCREEN IMAGE
  Widget onboardingPage(String img, Gradient gradient) {
    return Container(
      decoration: BoxDecoration(gradient: gradient),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Image.asset(
                img,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
