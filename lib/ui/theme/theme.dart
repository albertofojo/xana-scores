import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class PensaTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: PensaColors.smartBlue,
        brightness: Brightness.light,
        primary: PensaColors.smartBlue,
        secondary: PensaColors.softCyan,
        surface: PensaColors.surfaceLight,
      ),
      textTheme: _textTheme(Brightness.light),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: PensaColors.smartBlue,
        brightness: Brightness.dark,
        primary: PensaColors.smartBlue,
        secondary: PensaColors.softCyan,
        surface: PensaColors.surfaceDark,
      ),
      textTheme: _textTheme(Brightness.dark),
    );
  }

  static TextTheme _textTheme(Brightness brightness) {
    final baseTextTheme = brightness == Brightness.light
        ? Typography.blackMountainView
        : Typography.whiteMountainView;

    return GoogleFonts.interTextTheme(baseTextTheme).copyWith(
      // Serif font for specific traditional elements if needed
      displayLarge: GoogleFonts.lora(
        textStyle: baseTextTheme.displayLarge,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: GoogleFonts.inter(
        textStyle: baseTextTheme.titleLarge,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
