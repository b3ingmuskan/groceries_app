import 'package:flutter/material.dart';
import 'verification.dart';

class MobileNumberScreen extends StatefulWidget {
  final String phoneNumber;

  const MobileNumberScreen({super.key, required this.phoneNumber});

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  late TextEditingController phoneController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    startTypingAnimation();
  }

  // ⭐ DIGIT BY DIGIT AUTO FILL (WhatsApp style)
  void startTypingAnimation() async {
    for (int i = 0; i < widget.phoneNumber.length; i++) {
      await Future.delayed(const Duration(milliseconds: 400));
      phoneController.text += widget.phoneNumber[i];
    }
  }

  void continueNext() {
    if (phoneController.text.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter valid 10 digit mobile number"),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerificationScreen(phoneNumber: phoneController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔙 BACK
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Image.asset(
                  "assets/images/frame.png",
                  width: 28,
                  height: 28,
                ),
              ),

              const SizedBox(height: 42),

              const Text(
                "Verify your mobile number",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 35),

              const Text(
                "Mobile Number",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 12),

              // 🇮🇳 FLAG + +91 + AUTO TYPING NUMBER
              Row(
                children: [
                  Image.asset("assets/images/Flag.png", width: 40, height: 28),
                  const SizedBox(width: 12),
                  const Text(
                    "+91",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: phoneController,
                      readOnly: true,
                      // ⭐ only animation
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        counterText: "",
                      ),
                    ),
                  ),
                ],
              ),

              Container(
                height: 1.3,
                width: double.infinity,
                color: Colors.grey.shade400,
              ),

              const SizedBox(height: 15),

              Text(
                "We will send you a 4-digit verification code",
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),

              const Spacer(),

              // ➡️ CONTINUE ARROW
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: continueNext,
                    child: Image.asset(
                      "assets/images/icong.png",
                      width: 65,
                      height: 65,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
