import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6C63FF); // Indigo/purple
  static const Color secondary = Color(0xFF00BFA6); // Teal
  static const Color accent = Color(0xFFFF8A65); // Orange accent
  static const Color success = Color(0xFF4CAF50);
  static const Color background = Color(0xFFF6F7FB);
  static const Color surface = Colors.white;
}

class AppGradients {
  static const List<Color> primary = [AppColors.primary, AppColors.secondary];
  static const List<Color> purple = [Color(0xFF8E7DFF), Color(0xFF6C63FF)];
  static const List<Color> orange = [Color(0xFFFF9E6B), Color(0xFFFF6F61)];
  static const List<Color> blue = [Color(0xFF00B0FF), Color(0xFF0066FF)];
  static const List<Color> defaultGradient = primary;

  static List<Color> gradientForKey(String key) {
    switch (key) {
      case 'purple':
        return purple;
      case 'orange':
        return orange;
      case 'blue':
        return blue;
      default:
        return defaultGradient;
    }
  }
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      // cardTheme: CardTheme(
      //   color: AppColors.surface,
      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      //   elevation: 4,
      // ),
    );
  }
}
