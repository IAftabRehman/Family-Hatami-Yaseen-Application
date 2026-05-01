import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

/// Centralized theme configuration for the Hatmi Yaseen Design System.
/// Optimized for readability, calming aesthetics, and elderly user accessibility.
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF5F9FF), // Very soft light blue base
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryAction,
        primary: AppColors.primaryAction,
        secondary: AppColors.accentWarm,
        surface: AppColors.cardBg,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
      ),

      // Typography Configuration
      textTheme: GoogleFonts.poppinsTextTheme().apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),

      // AppBar Configuration
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary, size: 24.sp),
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),

      // Global Button Styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryAction,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 32.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
          elevation: 0,
        ),
      ),

      // Card Styling
      cardTheme: CardThemeData(
        color: AppColors.cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(color: AppColors.primaryAction.withAlpha(20), width: 1),
        ),
      ),
      
      // Secondary Typography Utility (Tajawal for Arabic content)
      // Note: In feature screens, use 'GoogleFonts.tajawal()' for Arabic text snippets.
    );
  }

  /// Dark Theme (Configured as light for now until Phase 3)
  static ThemeData get darkTheme => lightTheme;
}
