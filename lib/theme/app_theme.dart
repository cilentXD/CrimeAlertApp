import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // --- Common Colors ---
  static const Color primary = Color(0xFF6B4EFF);
  static const Color secondary = Color(0xFF9A88FF);
  static const Color accent = Color(0xFFFFC107);
  static const Color success = Color(0xFF4CAF50);

  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // --- Light Theme Colors ---
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color border = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1A000000);

  // --- Dark Theme Colors ---
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color textPrimaryDark = Color(0xFFE0E0E0);
  static const Color textSecondaryDark = Color(0xFFBDBDBD);
  static const Color borderDark = Color(0xFF424242);
  static const Color shadowDark = Color(0x33000000);

  // --- Specific UI Colors ---
  static const Color accentRed = Color(0xFFD32F2F);
  static const Color accentDark = Color(0xFF00BFA5);
  static const Color successGreen = Color(0xFF00C853);
  static const Color warningAmber = Color(0xFFFFAB00);
  static const Color infoBlue = Color(0xFF2979FF);
  static const Color borderSubtle = Color(0xFFEEEEEE);

  // --- ALIASES for backward compatibility ---
  static const Color primaryDark = primary;
  static const Color secondaryDark = secondary;
  static const Color textPrimaryColor = textPrimaryDark;
  static const Color textSecondaryColor = textSecondaryDark;
  static const Color warningDark = warningAmber;

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: primary,
    scaffoldBackgroundColor: backgroundLight,
    fontFamily: GoogleFonts.inter().fontFamily,
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: secondary,
      surface: surfaceLight,
      error: error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimary,
      onError: Colors.white,
    ),
    textTheme: _buildTextTheme(base: ThemeData.light().textTheme, primaryColor: textPrimary, secondaryColor: textSecondary),
    iconTheme: const IconThemeData(color: textPrimary),
    dividerColor: border,
    cardTheme: CardThemeData(
      color: surfaceLight,
      elevation: 2,
      shadowColor: shadow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primary,
    scaffoldBackgroundColor: backgroundDark,
    fontFamily: GoogleFonts.inter().fontFamily,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surfaceDark,
      error: error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimaryDark,
      onError: Colors.white,
    ),
    textTheme: _buildTextTheme(base: ThemeData.dark().textTheme, primaryColor: textPrimaryDark, secondaryColor: textSecondaryDark),
    iconTheme: const IconThemeData(color: textPrimaryDark),
    dividerColor: borderDark,
    cardTheme: CardThemeData(
      color: surfaceDark,
      elevation: 4,
      shadowColor: shadowDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
    ),
  );

  static const Color successDark = successGreen;

  static TextTheme _buildTextTheme({required TextTheme base, required Color primaryColor, required Color secondaryColor}) {
    return base.copyWith(
      displayLarge: GoogleFonts.roboto(fontSize: 57, fontWeight: FontWeight.bold, color: primaryColor),
      displayMedium: GoogleFonts.roboto(fontSize: 45, fontWeight: FontWeight.bold, color: primaryColor),
      displaySmall: GoogleFonts.roboto(fontSize: 36, fontWeight: FontWeight.bold, color: primaryColor),
      headlineLarge: GoogleFonts.roboto(fontSize: 32, fontWeight: FontWeight.bold, color: primaryColor),
      headlineMedium: GoogleFonts.roboto(fontSize: 28, fontWeight: FontWeight.bold, color: primaryColor),
      headlineSmall: GoogleFonts.roboto(fontSize: 24, fontWeight: FontWeight.bold, color: primaryColor),
      titleLarge: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: primaryColor),
      titleMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: primaryColor),
      titleSmall: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: primaryColor),
      bodyLarge: GoogleFonts.inter(fontSize: 16, color: primaryColor),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: secondaryColor),
      bodySmall: GoogleFonts.inter(fontSize: 12, color: secondaryColor),
      labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primaryColor),
      labelMedium: GoogleFonts.inter(fontSize: 12, color: secondaryColor),
      labelSmall: GoogleFonts.inter(fontSize: 10, color: secondaryColor),
    ).apply(
      bodyColor: primaryColor,
      displayColor: primaryColor,
    );
  }

  static TextStyle dataTextStyle({bool isLight = true, double fontSize = 14.0}) {
    return GoogleFonts.inconsolata(
      fontSize: fontSize,
      color: isLight ? textSecondary : textSecondaryDark,
    );
  }
}
