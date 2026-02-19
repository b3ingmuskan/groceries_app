import 'package:demo/Groceriesapp/sign.dart';
import 'package:flutter/material.dart';
import 'package:demo/Groceriesapp/homeg.dart';
import 'package:confetti/confetti.dart';

// ⭐ ADD THESE IMPORTS
import 'package:demo/Groceriesapp/services/auth_service.dart';
import 'package:demo/Groceriesapp/services/token_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool hidePassword = true;

  final _formKey =
  GlobalKey<FormState>();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  double _scale = 1.0;

  bool isLoading = false;

  late ConfettiController
  _confettiController;


  @override
  void initState() {
    super.initState();

    _confettiController =
        ConfettiController(
          duration:
          const Duration(seconds: 2),
        );
  }


  @override
  void dispose() {
    _confettiController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  // ⭐ FINAL LOGIN FUNCTION
  void handleLogin() async {
    if (!_formKey.currentState!
        .validate()) return;


    setState(() {
      isLoading = true;
    });


    String email =
    emailController.text.trim();

    String password =
    passwordController.text.trim();


    // ⭐ CALL API
    String? token =
    await AuthService.login(
      email,
      password,
    );


    setState(() {
      isLoading = false;
    });


    if (token != null) {
      // ⭐ SAVE TOKEN
      await TokenService.saveToken(
          token);

      // ⭐ PLAY CONFETTI
      _confettiController.play();

      await Future.delayed(
        const Duration(
            milliseconds: 800),
      );

      if (!mounted) return;


      // ⭐ GO TO HOME PAGE
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const HomePage(),
        ),
            (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              "Login failed"),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor:
      Colors.white,

      body: Stack(

        children: [

          SafeArea(

            child:
            SingleChildScrollView(

              child: Padding(

                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 25,
                  vertical: 20,
                ),

                child: Form(

                  key: _formKey,

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Center(
                        child:
                        Image.asset(
                          "assets/images/carrotg.png",
                          width: 70,
                        ),
                      ),

                      const SizedBox(
                          height: 80),

                      const Text(
                        "Login",
                        style:
                        TextStyle(
                          fontSize: 28,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),

                      const SizedBox(
                          height: 6),

                      const Text(
                        "Enter your email and password",
                        style:
                        TextStyle(
                          fontSize: 16,
                          color: Colors
                              .grey,
                        ),
                      ),

                      const SizedBox(
                          height: 25),


                      // EMAIL

                      const Text(
                        "Email",
                        style:
                        TextStyle(
                          fontWeight:
                          FontWeight
                              .bold,
                          color:
                          Colors.grey,
                        ),
                      ),

                      TextFormField(

                        controller:
                        emailController,

                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .isEmpty) {
                            return "Enter email";
                          }

                          return null;
                        },

                        decoration:
                        const InputDecoration(
                          border:
                          UnderlineInputBorder(),
                        ),
                      ),


                      const SizedBox(
                          height: 25),


                      // PASSWORD

                      const Text(
                        "Password",
                        style:
                        TextStyle(
                          fontWeight:
                          FontWeight
                              .bold,
                          color:
                          Colors.grey,
                        ),
                      ),

                      TextFormField(

                        controller:
                        passwordController,

                        obscureText:
                        hidePassword,

                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .isEmpty) {
                            return "Enter password";
                          }

                          return null;
                        },

                        decoration:
                        InputDecoration(

                          border:
                          const UnderlineInputBorder(),

                          suffixIcon:
                          IconButton(

                            icon: Icon(

                              hidePassword
                                  ? Icons
                                  .visibility_off
                                  : Icons
                                  .visibility,
                            ),

                            onPressed:
                                () {
                              setState(
                                      () {
                                    hidePassword =
                                    !hidePassword;
                                  });
                            },
                          ),
                        ),
                      ),


                      const SizedBox(
                          height: 40),


                      // LOGIN BUTTON

                      GestureDetector(

                        onTapDown: (_) =>
                            setState(() =>
                            _scale =
                            0.92),

                        onTapUp: (_) =>
                            setState(() =>
                            _scale =
                            1.0),

                        onTapCancel: () =>
                            setState(() =>
                            _scale =
                            1.0),

                        child:
                        AnimatedScale(

                          scale:
                          _scale,

                          duration:
                          const Duration(
                              milliseconds:
                              300),

                          child:
                          Material(

                            color:
                            Colors.white,

                            borderRadius:
                            BorderRadius
                                .circular(
                                12),

                            clipBehavior:
                            Clip.antiAlias,

                            child:
                            Ink.image(

                              image:
                              const AssetImage(
                                "assets/images/loging.png",
                              ),

                              height:
                              65,

                              width:
                              double
                                  .infinity,

                              fit:
                              BoxFit
                                  .cover,

                              child:
                              InkWell(

                                onTap:
                                isLoading
                                    ? null
                                    : handleLogin,

                                child:
                                isLoading
                                    ? const Center(
                                  child:
                                  CircularProgressIndicator(),
                                )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),


                      const SizedBox(
                          height: 20),


                      Center(

                        child: Row(

                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                          children: [

                            const Text(
                                "Don't have an account? "),

                            GestureDetector(

                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const Sign(),
                                  ),
                                );
                              },

                              child:
                              const Text(

                                "Signup",

                                style:
                                TextStyle(
                                  color:
                                  Color(
                                      0xFF53B175),
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),


          // CONFETTI

          Align(
            alignment:
            Alignment.topCenter,
            child:
            ConfettiWidget(
              confettiController:
              _confettiController,
            ),
          ),
        ],
      ),
    );
  }
}
