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

    brightness:
        Brightness.light,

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

      surfaceTintColor:
          Colors.transparent,
    ),

    cardTheme:
        const CardThemeData(
      color:
          Colors.white,

      elevation: 0,

      margin:
          EdgeInsets.zero,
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
            BorderRadius.circular(
          16,
        ),

        borderSide:
            BorderSide.none,
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              AppColors.border,
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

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
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              AppColors.error,
        ),
      ),

      focusedErrorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              AppColors.error,

          width: 1.5,
        ),
      ),
    ),

    dividerTheme:
        const DividerThemeData(
      color:
          AppColors.border,
    ),
  );

  // ============================================================
  // DARK THEME
  // ============================================================

  static ThemeData darkTheme =
      ThemeData(
    useMaterial3: true,

    brightness:
        Brightness.dark,

    scaffoldBackgroundColor:
        const Color(0xff10111A),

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

      surfaceTintColor:
          Colors.transparent,
    ),

    cardTheme:
        const CardThemeData(
      color:
          Color(0xff191B27),

      elevation: 0,

      margin:
          EdgeInsets.zero,
    ),

    inputDecorationTheme:
        InputDecorationTheme(
      filled: true,

      fillColor:
          const Color(0xff191B27),

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            BorderSide.none,
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Color(0xff2C2E3B),
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Color(0xff818CF8),

          width: 1.5,
        ),
      ),

      errorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Colors.redAccent,
        ),
      ),

      focusedErrorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Colors.redAccent,

          width: 1.5,
        ),
      ),

      hintStyle:
          const TextStyle(
        color:
            Color(0xff9295A5),
      ),
    ),

    dividerTheme:
        const DividerThemeData(
      color:
          Color(0xff2C2E3B),
    ),
  );
}