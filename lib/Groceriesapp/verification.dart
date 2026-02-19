import 'package:flutter/material.dart';
import 'locationg.dart';

class VerificationScreen extends StatefulWidget {
  final String phoneNumber; // ⭐ number receive

  const VerificationScreen({super.key, required this.phoneNumber});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController otpController = TextEditingController();

  void verifyOtp() {
    String otp = otpController.text.trim();

    if (otp.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid 4-digit OTP")),
      );
      return;
    }

    // ✅ Dummy OTP accepted (real SMS nahi)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SelectLocationPage()),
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
                "Enter your 4-digit code",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              // ⭐ NUMBER INFO (AUTO)
              Text(
                "Code sent to +91 ${widget.phoneNumber}",
                style: const TextStyle(color: Colors.grey, fontSize: 15),
              ),

              const SizedBox(height: 25),

              const Text(
                "Code",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 12),

              // OTP FIELD
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(
                  hintText: "- - - -",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    letterSpacing: 4,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  counterText: "",
                  border: InputBorder.none,
                ),

                // ⭐ keyboard DONE
                onSubmitted: (_) => verifyOtp(),
              ),

              Container(
                height: 1.2,
                width: double.infinity,
                color: Colors.grey.shade400,
              ),

              const Spacer(),

              // RESEND + NEXT
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("OTP resent")),
                      );
                    },
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(color: Colors.green, fontSize: 16),
                    ),
                  ),

                  GestureDetector(
                    onTap: verifyOtp,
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
