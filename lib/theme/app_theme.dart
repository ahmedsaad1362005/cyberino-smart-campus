import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color skyLight = Color(0xFF8FD9FB);
  static const Color tealAccent = Color(0xFF4AB5B5);
  static const Color slateBlue = Color(0xFF6D8BC0);
  static const Color royalBlue = Color(0xFF525AFF);

  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color darkBg = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBg,
    colorScheme: const ColorScheme.light(
      primary: royalBlue,
      onPrimary: Colors.white,
      secondary: tealAccent,
      onSecondary: darkBg,
      tertiary: slateBlue,
      primaryContainer: skyLight,
      onPrimaryContainer: darkBg,
      surface: Colors.white,
      onSurface: darkBg,
    ),
    textTheme: _buildTextTheme(darkBg),
    appBarTheme: AppBarTheme(
      backgroundColor: royalBlue,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
      titleTextStyle: GoogleFonts.graduate(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: royalBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.graduate(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: slateBlue),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0x806D8BC0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: royalBlue, width: 2),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    colorScheme: const ColorScheme.dark(
      primary: skyLight,
      onPrimary: darkBg,
      secondary: tealAccent,
      onSecondary: darkBg,
      tertiary: slateBlue,
      primaryContainer: slateBlue,
      onPrimaryContainer: Colors.white,
      surface: darkSurface,
      onSurface: Colors.white,
    ),
    textTheme: _buildTextTheme(Colors.white),
    appBarTheme: AppBarTheme(
      backgroundColor: darkSurface,
      foregroundColor: skyLight,
      centerTitle: true,
      elevation: 0,
      titleTextStyle: GoogleFonts.graduate(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: skyLight,
        letterSpacing: 1.2,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: royalBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.graduate(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: slateBlue),
      ),
    ),
  );

  static TextTheme _buildTextTheme(Color textColor) {
    return TextTheme(
      headlineLarge: GoogleFonts.graduate(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
      headlineMedium: GoogleFonts.graduate(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
      titleLarge: GoogleFonts.graduate(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
      bodyLarge: GoogleFonts.robotoSlab(fontSize: 16, color: textColor),
      bodyMedium: GoogleFonts.robotoSlab(fontSize: 14, color: textColor),
    );
  }
}