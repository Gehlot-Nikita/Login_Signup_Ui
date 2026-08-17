import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Color(0xff4F46E5),

              Color(0xff6D28D9),

              Color(0xff9333EA),

            ],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

          ),

        ),

        child: Center(

          child: ScaleTransition(

            scale: _animation,

            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Container(

                  height: 130,

                  width: 130,

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(35),

                    boxShadow: [

                      BoxShadow(

                        color: Colors.black26,

                        blurRadius: 20,

                      )

                    ],

                  ),

                  child: const Icon(

                    Icons.lock,

                    color: Color(0xff4F46E5),

                    size: 70,

                  ),

                ),

                const SizedBox(height: 35),

                AnimatedTextKit(

                  totalRepeatCount: 1,

                  animatedTexts: [

                    FadeAnimatedText(

                      "Professional Auth",

                      textStyle: const TextStyle(

                        color: Colors.white,

                        fontSize: 32,

                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  ],

                ),

                const SizedBox(height: 10),

                const Text(

                  "Secure Login System",

                  style: TextStyle(

                    color: Colors.white70,

                    fontSize: 18,

                  ),

                ),

                const SizedBox(height: 45),

                const SizedBox(

                  height: 35,

                  width: 35,

                  child: CircularProgressIndicator(

                    color: Colors.white,

                    strokeWidth: 3,

                  ),

                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

}