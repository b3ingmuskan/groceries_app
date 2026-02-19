import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

//import 'package:demo/Groceriesapp/homeg.dart';
import 'package:demo/Groceriesapp/log.dart';
import 'package:demo/Groceriesapp/services/auth_service.dart'; // ⭐ API IMPORT

class Sign extends StatefulWidget {
  const Sign({super.key});

  @override
  State<Sign> createState() => _SignState();
}

class _SignState extends State<Sign> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final FocusNode confirmPasswordFocus = FocusNode();

  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool showPasswordRules = false;

  double _scale = 1.0;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  bool shakePassword = false;
  bool shakeConfirm = false;

  bool usernameValid = false;
  bool emailValid = false;
  bool confirmMatch = false;

  // USERNAME CHECK
  void checkUsername(String v) {
    usernameValid = RegExp(r'^[a-zA-Z0-9_@.#\$]{6,}$').hasMatch(v);
    setState(() {});
  }

  // EMAIL CHECK
  void checkEmail(String v) {
    emailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v);
    setState(() {});
  }

  // CONFIRM PASSWORD CHECK
  void checkConfirmPassword(String v) {
    confirmMatch = v == passwordController.text;

    if (v.isNotEmpty && !confirmMatch) {
      shakeConfirm = true;
      HapticFeedback.heavyImpact();
      _shakeController.forward(from: 0);
    } else {
      shakeConfirm = false;
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: -35.0), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -35.0, end: 35.0), weight: 2),
          TweenSequenceItem(tween: Tween(begin: 35.0, end: 0.0), weight: 1),
        ]).animate(
          CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
        );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  // ⭐ FINAL SIGNUP FUNCTION WITH API
  Future<void> handleSignup() async {
    if (!_formKey.currentState!.validate()) return;

    String username = usernameController.text.trim();

    String email = emailController.text.trim();

    String password = passwordController.text.trim();

    bool success = await AuthService.signup(username, email, password);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Signup successful! Please login"),
          backgroundColor: Colors.green,
        ),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Signup failed. Try different email"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),

            child: Form(
              key: _formKey,

              autovalidateMode: AutovalidateMode.onUserInteraction,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Center(
                    child: Image.asset("assets/images/carrotg.png", width: 70),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Sign Up",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 30),

                  const Text("Username"),

                  TextFormField(
                    controller: usernameController,
                    onChanged: checkUsername,
                    validator: (v) => v!.isEmpty || !usernameValid
                        ? "Enter valid username"
                        : null,
                  ),

                  const SizedBox(height: 25),

                  const Text("Email"),

                  TextFormField(
                    controller: emailController,
                    onChanged: checkEmail,
                    validator: (v) =>
                        v!.isEmpty || !emailValid ? "Enter valid email" : null,
                  ),

                  const SizedBox(height: 25),

                  const Text("Password"),

                  TextFormField(
                    controller: passwordController,
                    obscureText: hidePassword,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text("Confirm Password"),

                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: hideConfirmPassword,
                    onChanged: checkConfirmPassword,
                    validator: (v) =>
                        !confirmMatch ? "Passwords do not match" : null,
                  ),

                  const SizedBox(height: 40),

                  // ⭐ FINAL SIGNUP BUTTON
                  GestureDetector(
                    onTapDown: (_) => setState(() => _scale = 0.92),

                    onTapUp: (_) => setState(() => _scale = 1.0),

                    onTapCancel: () => setState(() => _scale = 1.0),

                    child: AnimatedScale(
                      scale: _scale,
                      duration: const Duration(milliseconds: 300),

                      child: Material(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(12),

                        clipBehavior: Clip.antiAlias,

                        child: Ink.image(
                          image: const AssetImage(
                            "assets/images/signgrocery.png",
                          ),

                          height: 65,

                          width: double.infinity,

                          fit: BoxFit.cover,

                          child: InkWell(onTap: handleSignup),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                      child: const Text(
                        "Already have an account? Login",
                        style: TextStyle(
                          color: Color(0xFF53B175),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
