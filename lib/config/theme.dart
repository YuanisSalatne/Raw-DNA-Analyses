import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Winter Chill Palette ──────────────────────────────────
  static const Color background = Color(0xFFFAFCFF);
  static const Color surfaceLight = Color(0xFFF0F4F8);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color borderColor = Color(0xFFE2E8F0);

  // Primary
  static const Color primaryNavy = Color(0xFF1A365D);
  static const Color primaryBlue = Color(0xFF2B6CB0);

  // Accents
  static const Color accent = Color(0xFF2B6CB0);
  static const Color accentCyan = Color(0xFF00B5D8);
  static const Color accentLight = Color(0xFFEBF8FF);

  // Semantic
  static const Color danger = Color(0xFFC53030);
  static const Color dangerLight = Color(0xFFFFF5F5);
  static const Color warning = Color(0xFFDD6B20);
  static const Color warningLight = Color(0xFFFFFAF0);
  static const Color success = Color(0xFF2F855A);
  static const Color successLight = Color(0xFFF0FFF4);
  static const Color info = Color(0xFF2B6CB0);
  static const Color infoLight = Color(0xFFEBF8FF);

  // Text
  static const Color textPrimary = Color(0xFF1A202C);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textMuted = Color(0xFFA0AEC0);

  // Shadows
  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: const Color(0xFF1A365D).withAlpha(8),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: const Color(0xFF1A365D).withAlpha(5),
          blurRadius: 16,
          offset: const Offset(0, 2),
        ),
      ];

  static TextStyle get monoStyle => GoogleFonts.jetBrainsMono(
        color: primaryNavy,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      );

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      primaryColor: primaryBlue,
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        secondary: accentCyan,
        surface: cardBackground,
        error: danger,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimary,
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(color: primaryNavy),
          displayMedium: TextStyle(color: primaryNavy),
          displaySmall: TextStyle(color: primaryNavy),
          headlineLarge: TextStyle(color: primaryNavy),
          headlineMedium: TextStyle(color: primaryNavy),
          headlineSmall: TextStyle(color: primaryNavy),
          titleLarge: TextStyle(color: textPrimary),
          titleMedium: TextStyle(color: textPrimary),
          titleSmall: TextStyle(color: textPrimary),
          bodyLarge: TextStyle(color: textPrimary),
          bodyMedium: TextStyle(color: textSecondary),
          bodySmall: TextStyle(color: textMuted),
          labelLarge: TextStyle(color: textPrimary),
          labelMedium: TextStyle(color: textSecondary),
          labelSmall: TextStyle(color: textMuted),
        ),
      ),
      cardTheme: CardTheme(
        color: cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: borderColor),
        ),
        elevation: 0,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          color: primaryNavy,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: primaryNavy),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          elevation: 0,
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceLight,
        selectedColor: accentLight,
        side: const BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelStyle: GoogleFonts.inter(color: textSecondary, fontSize: 13),
      ),
      dividerColor: borderColor,
    );
  }

  // Keep backward compat alias
  static ThemeData get darkTheme => lightTheme;
}
