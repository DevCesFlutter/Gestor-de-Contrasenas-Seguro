import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
      primaryColor: const Color(0xFF00FF00),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00FF00),
        secondary: Color(0xFF00CC66),
        error: Color(0xFFCC0000),
      ),
      textTheme: GoogleFonts.vt323TextTheme().copyWith(
        headlineLarge: GoogleFonts.vt323(
          fontSize: 30,
          color: const Color(0xFF00FF00),
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.vt323(fontSize: 18, color: Colors.greenAccent),
        bodyMedium: GoogleFonts.vt323(fontSize: 16, color: Colors.green),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Color(0xFF00FF00),
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00CC66),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          textStyle: GoogleFonts.vt323(fontSize: 18),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        labelStyle: TextStyle(color: Color(0xFF00FF00)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF00FF00)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF00FF00), width: 2),
        ),
      ),
    );
  }
}
