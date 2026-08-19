import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  // ============================================================
  // LIGHT THEME
  // ============================================================

  static ThemeData lightTheme =
      ThemeData(
    useMaterial3: true,

    brightness: Brightness.light,

    scaffoldBackgroundColor:
        AppColors.background,

    colorScheme:
        ColorScheme.fromSeed(
      seedColor:
          AppColors.primary,

      brightness:
          Brightness.light,
    ),

    fontFamily:
        GoogleFonts.poppins().fontFamily,

    appBarTheme:
        const AppBarTheme(
      elevation: 0,

      centerTitle: true,

      backgroundColor:
          Colors.transparent,

      foregroundColor:
          AppColors.black,
    ),

    inputDecorationTheme:
        InputDecorationTheme(
      filled: true,

      fillColor:
          Colors.white,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            BorderSide.none,
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.border,
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.primary,

          width: 1.5,
        ),
      ),

      errorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.error,
        ),
      ),
    ),
  );

  // ============================================================
  // DARK THEME
  // ============================================================

  static ThemeData darkTheme =
      ThemeData(
    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
        AppColors.darkBackground,

    colorScheme:
        ColorScheme.fromSeed(
      seedColor:
          AppColors.primary,

      brightness:
          Brightness.dark,
    ),

    fontFamily:
        GoogleFonts.poppins().fontFamily,

    appBarTheme:
        const AppBarTheme(
      elevation: 0,

      centerTitle: true,

      backgroundColor:
          Colors.transparent,

      foregroundColor:
          Colors.white,
    ),

    cardColor:
        AppColors.darkCard,

    inputDecorationTheme:
        InputDecorationTheme(
      filled: true,

      fillColor:
          AppColors.darkCard,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            BorderSide.none,
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.darkBorder,
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.primary,

          width: 1.5,
        ),
      ),

      errorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide:
            const BorderSide(
          color:
              AppColors.error,
        ),
      ),
    ),
  );
}