import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF4F46E5);
  static const Color secondary = Color(0xFF7C3AED);

  static const Color background = Color(0xFFF8FAFC);
  static const Color white = Colors.white;

  static const Color black = Color(0xFF111827);

  static const Color text = Color(0xFF1F2937);

  static const Color hint = Color(0xFF9CA3AF);

  static const Color border = Color(0xFFE5E7EB);

  static const Color error = Color(0xFFEF4444);

  static const Color success = Color(0xFF22C55E);

  static const Color card = Colors.white;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF4F46E5),
      Color(0xFF7C3AED),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}