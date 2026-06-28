import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF070F1E);
  static const surface = Color(0xFF0E1D35);
  static const card = Color(0xFF142440);
  static const cardBorder = Color(0xFF1E3255);
  static const gold = Color(0xFFC8A135);
  static const goldLight = Color(0xFFE2BF55);
  static const goldDim = Color(0xFF7A6020);
  static const goldSurface = Color(0xFF1A1608);
  static const green = Color(0xFF27AE60);
  static const greenSurface = Color(0xFF0C1F12);
  static const warmWhite = Color(0xFFF2ECD8);
  static const muted = Color(0xFF7A8BA0);
  static const dimBorder = Color(0xFF1A2D48);
  static const danger = Color(0xFFE53E3E);
}

TextStyle _playfair(double size, FontWeight weight, Color color,
        {double letterSpacing = 0}) =>
    GoogleFonts.playfairDisplay(
        fontSize: size, fontWeight: weight, color: color, letterSpacing: letterSpacing);

TextStyle _nunito(double size, FontWeight weight, Color color,
        {double letterSpacing = 0}) =>
    GoogleFonts.nunito(
        fontSize: size, fontWeight: weight, color: color, letterSpacing: letterSpacing);

TextStyle _mono(double size, Color color, {double letterSpacing = 0.8}) =>
    GoogleFonts.robotoMono(
        fontSize: size, color: color, letterSpacing: letterSpacing);

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        onPrimary: Color(0xFF070F1E),
        secondary: AppColors.green,
        onSecondary: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.warmWhite,
        error: AppColors.danger,
      ),
      textTheme: TextTheme(
        displayLarge: _playfair(40, FontWeight.w700, AppColors.warmWhite, letterSpacing: -1),
        displayMedium: _playfair(32, FontWeight.w700, AppColors.warmWhite),
        headlineLarge: _playfair(26, FontWeight.w700, AppColors.warmWhite),
        headlineMedium: _playfair(22, FontWeight.w600, AppColors.warmWhite),
        titleLarge: _nunito(18, FontWeight.w800, AppColors.warmWhite, letterSpacing: 0.3),
        titleMedium: _nunito(16, FontWeight.w700, AppColors.warmWhite),
        titleSmall: _nunito(14, FontWeight.w700, AppColors.muted, letterSpacing: 0.8),
        bodyLarge: _nunito(16, FontWeight.w500, AppColors.warmWhite),
        bodyMedium: _nunito(14, FontWeight.w400, AppColors.warmWhite),
        bodySmall: _nunito(13, FontWeight.w400, AppColors.muted),
        labelLarge: _nunito(14, FontWeight.w700, AppColors.background, letterSpacing: 0.4),
        labelMedium: _mono(12, AppColors.muted),
        labelSmall: _mono(10, AppColors.muted, letterSpacing: 1.2),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: _playfair(20, FontWeight.w700, AppColors.warmWhite),
        iconTheme: const IconThemeData(color: AppColors.gold),
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.background,
          disabledBackgroundColor: AppColors.goldDim,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
          textStyle: _nunito(16, FontWeight.w800, AppColors.background, letterSpacing: 0.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.gold,
          side: const BorderSide(color: AppColors.gold, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
          textStyle: _nunito(16, FontWeight.w700, AppColors.gold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.background,
        elevation: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
        labelStyle: _nunito(14, FontWeight.w500, AppColors.muted),
        hintStyle: _nunito(14, FontWeight.w400, AppColors.goldDim),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dimBorder,
        thickness: 1,
        space: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.card,
        contentTextStyle: _nunito(14, FontWeight.w500, AppColors.warmWhite),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: _playfair(20, FontWeight.w700, AppColors.warmWhite),
      ),
    );
  }
}
