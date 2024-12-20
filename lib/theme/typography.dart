import 'package:flutter/material.dart';

class AppTypography {
  static const String defaultFont = "GoogleSans";
  static const String baskerVilleFont = "BaskerVille";

  static TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: getFontScale(57),
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
      fontFamily: defaultFont,
    ),
    displayMedium: TextStyle(
      fontSize: getFontScale(45),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    displaySmall: TextStyle(
      fontSize: getFontScale(36),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    headlineLarge: TextStyle(
      fontSize: getFontScale(24),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    headlineMedium: TextStyle(
      fontSize: getFontScale(22),
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
      fontFamily: defaultFont,
    ),
    headlineSmall: TextStyle(
      fontSize: getFontScale(20),
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
      fontFamily: defaultFont,
    ),
    titleLarge: TextStyle(
      fontSize: getFontScale(18),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    titleMedium: TextStyle(
      fontSize: getFontScale(16),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    titleSmall: TextStyle(
      fontSize: getFontScale(14),
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
      fontFamily: defaultFont,
    ),
    bodyLarge: TextStyle(
      fontSize: getFontScale(16),
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
      fontFamily: defaultFont,
    ),
    bodyMedium: TextStyle(
      fontSize: getFontScale(14),
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
      fontFamily: defaultFont,
    ),
    bodySmall: TextStyle(
      fontSize: getFontScale(14),
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
      fontFamily: defaultFont,
    ),
    labelLarge: TextStyle(
      fontSize: getFontScale(14),
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
      fontFamily: defaultFont,
    ),
    labelMedium: TextStyle(
      fontSize: getFontScale(12),
      fontWeight: FontWeight.w400,
      fontFamily: defaultFont,
    ),
    labelSmall: TextStyle(
      fontSize: getFontScale(11),
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
      fontFamily: defaultFont,
    ),
  );

  static double getFontScale(int fontSize) {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final deviceWidth = view.physicalSize.width / view.devicePixelRatio;
    return deviceWidth >= 600 ? fontSize * 1.0 : fontSize * 1.0;
  }
}
