import 'package:flutter/material.dart';

/// App-wide color constants for the Hatmi Yaseen "Calming Light Blue" Theme.
/// Optimized for elderly users with maximum Navy Blue contrast on Light Blue.
class AppColors {
  // Primary & Action Colors
  static const Color primaryAction = Color(0xFF0277BD); // Deep Sky Blue
  static const Color accentWarm = Color(0xFFFBC02D);    // Soft Yellow/Gold
  static const Color danger = Color(0xFFE57373);        // Soft Red for Clear/Stop
  
  // Neutral Colors
  static const Color backgroundAliceBlue = Color(0xFFF0F8FF); // Alice Blue
  static const Color backgroundLightBlue = Color(0xFFB3E5FC);  // Light Blue
  static const Color cardBg = Color(0xE6FFFFFF);              // 90% Opaque White
  static const Color error = Color(0xFFEF4444);
  
  // Text Colors (High Contrast)
  static const Color textPrimary = Color(0xFF003366);    // Navy Blue (Main Text)
  static const Color textSecondary = Color(0xFF455A64);  // Blue-Grey (Subtitles)
  static const Color textWhite = Color(0xFFFFFFFF);      // Only for inside primaryAction buttons

  // Master Gradient
  static const LinearGradient masterGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      backgroundAliceBlue,
      backgroundLightBlue,
    ],
  );
}
