import 'package:flutter/material.dart';

class AppTheme {
  static const background = Color(0xFF09070D);
  static const surface = Color(0xFF15101E);
  static const surfaceBright = Color(0xFF20162D);
  static const purple = Color(0xFF9D5CFF);
  static const purpleLight = Color(0xFFC69AFF);
  static const cyan = Color(0xFF72E1FF);
  static const green = Color(0xFF73E6A6);
  static const red = Color(0xFFFF718B);

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: purple,
          secondary: cyan,
          surface: surface,
          error: red,
        ),
        fontFamily: null,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontWeight: FontWeight.w700, letterSpacing: -0.5),
          titleLarge: TextStyle(fontWeight: FontWeight.w700, letterSpacing: -0.3),
          titleMedium: TextStyle(fontWeight: FontWeight.w700),
        ),
        dividerColor: Colors.white.withValues(alpha: 0.07),
        cardTheme: const CardThemeData(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.055),
          hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.38)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      );
}
