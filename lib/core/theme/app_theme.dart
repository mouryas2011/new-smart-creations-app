import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Brand color palette & luxury typography for New Smart Creations (By Komal Ashish).
class AppTheme {
  // Core brand colors from NSC Blueprint
  static const Color deepRose = Color(0xFF881337);
  static const Color antiqueGold = Color(0xFFB45309);
  static const Color warmGold = Color(0xFFD97706);
  static const Color lightGold = Color(0xFFFDE68A);
  static const Color velvetBlack = Color(0xFF0F0F10);
  static const Color blushPink = Color(0xFFFDF2F8);
  static const Color beige = Color(0xFFF5EBE0);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color mutedText = Color(0xFF6B5B62);

  static const LinearGradient luxuryGradient = LinearGradient(
    colors: [velvetBlack, Color(0xFF2D0A18), deepRose],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFF92400E), antiqueGold, Color(0xFFF59E0B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData lightTheme() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: deepRose,
        primary: deepRose,
        secondary: antiqueGold,
        surface: blushPink,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: velvetBlack,
      ),
      scaffoldBackgroundColor: blushPink,
    );

    return base.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: velvetBlack,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: velvetBlack,
        ),
        headlineMedium: GoogleFonts.playfairDisplay(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: velvetBlack,
        ),
        titleLarge: GoogleFonts.playfairDisplay(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: velvetBlack,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: blushPink,
        foregroundColor: velvetBlack,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: deepRose,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardWhite,
        elevation: 2,
        shadowColor: deepRose.withOpacity(0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: antiqueGold.withOpacity(0.18)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: deepRose,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: antiqueGold.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: antiqueGold.withOpacity(0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: deepRose, width: 1.6),
        ),
      ),
    );
  }
}
