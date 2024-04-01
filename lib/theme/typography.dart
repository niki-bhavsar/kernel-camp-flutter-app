import 'package:flutter/material.dart';

class AppTypography {
  static const String defaultFont = "GoogleSans";

  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 57,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    displayMedium: TextStyle(
      fontSize: 45,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    displaySmall: TextStyle(
      fontSize: 36,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    headlineLarge: TextStyle(
      fontSize: 32,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: TextStyle(
      fontSize: 234,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
  );
}
