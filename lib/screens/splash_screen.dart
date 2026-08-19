import 'dart:async';

import 'package:flutter/material.dart';

import '../main.dart';

class SplashScreen extends StatefulWidget {
  final ValueChanged<bool>? onThemeChanged;

  const SplashScreen({
    super.key,
    this.onThemeChanged,
  });

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> scale;

  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    controller =
        AnimationController(
      vsync: this,
      duration:
          const Duration(
        milliseconds: 1200,
      ),
    );

    scale =
        CurvedAnimation(
      parent: controller,
      curve: Curves.easeOutBack,
    );

    fade =
        CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );

    controller.forward();

    Timer(
      const Duration(
        milliseconds: 2200,
      ),
      _goNext,
    );
  }

  void _goNext() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => AuthGate(
          onThemeChanged:
              widget.onThemeChanged,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration:
            const BoxDecoration(
          gradient:
              LinearGradient(
            begin:
                Alignment.topLeft,
            end:
                Alignment.bottomRight,
            colors: [
              Color(0xff4F46E5),
              Color(0xff6D28D9),
              Color(0xff9333EA),
            ],
          ),
        ),

        child: Center(
          child: FadeTransition(
            opacity: fade,

            child: ScaleTransition(
              scale: scale,

              child: Column(
                mainAxisSize:
                    MainAxisSize.min,

                children: [
                  Container(
                    height: 105,
                    width: 105,

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        30,
                      ),
                    ),

                    child:
                        const Icon(
                      Icons
                          .security_rounded,

                      size: 58,

                      color:
                          Color(
                        0xff4F46E5,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  const Text(
                    'Professional Auth UI',

                    style:
                        TextStyle(
                      color:
                          Colors.white,
                      fontSize: 25,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  const Text(
                    'Secure • Simple • Professional',

                    style:
                        TextStyle(
                      color:
                          Colors.white70,
                      fontSize: 13,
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