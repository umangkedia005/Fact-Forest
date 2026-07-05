import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.creamBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.charcoalBorder,
        secondary: AppColors.darkGrey,
        surface: AppColors.creamBackground,
      ),
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.charcoalBorder,
        ),
        displayMedium: GoogleFonts.outfit(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.charcoalBorder,
        ),
        bodyLarge: GoogleFonts.outfit(
          fontSize: 18,
          color: AppColors.charcoalBorder,
        ),
        bodyMedium: GoogleFonts.outfit(
          fontSize: 16,
          color: AppColors.charcoalBorder,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.creamBackground,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.charcoalBorder),
        centerTitle: true,
      ),
    );
  }
}
