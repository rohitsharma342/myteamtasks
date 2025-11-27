import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFEDEDED);
  static const Color backgroundColor = Color(0xFF1A1A1A);
  static const Color surfaceColor = Color(0xFF2D2D2D);
  static const Color cardColor = Color(0xFF3A3A3A);
  static const Color textPrimaryColor = Color(0xFFEDEDED);
  static const Color textSecondaryColor = Color(0xFFB0B0B0);
  static const Color accentColor = Color(0xFF4A9EFF);
  static const Color errorColor = Color(0xFFFF4757);
  static const Color successColor = Color(0xFF2ED573);
  static const Color warningColor = Color(0xFFFFBE0B);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: backgroundColor,
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: accentColor,
      surface: surfaceColor,
      background: backgroundColor,
      error: errorColor,
      onPrimary: backgroundColor,
      onSecondary: backgroundColor,
      onSurface: textPrimaryColor,
      onBackground: textPrimaryColor,
      onError: textPrimaryColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: textPrimaryColor,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(
      color: cardColor,
      elevation: 4,
      shadowColor: Colors.black26,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: surfaceColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: primaryColor),
      ),
      labelStyle: const TextStyle(color: textSecondaryColor),
      hintStyle: const TextStyle(color: textSecondaryColor),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: textPrimaryColor, fontSize: 32, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(color: textPrimaryColor, fontSize: 28, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(color: textPrimaryColor, fontSize: 24, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(color: textPrimaryColor, fontSize: 20, fontWeight: FontWeight.w600),
      headlineMedium: TextStyle(color: textPrimaryColor, fontSize: 18, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(color: textPrimaryColor, fontSize: 16, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(color: textPrimaryColor, fontSize: 16),
      bodyMedium: TextStyle(color: textPrimaryColor, fontSize: 14),
      bodySmall: TextStyle(color: textSecondaryColor, fontSize: 12),
      labelLarge: TextStyle(color: textPrimaryColor, fontSize: 14, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(color: textSecondaryColor, fontSize: 12, fontWeight: FontWeight.w500),
      labelSmall: TextStyle(color: textSecondaryColor, fontSize: 10, fontWeight: FontWeight.w500),
    ),
  );
}