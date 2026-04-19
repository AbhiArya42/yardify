import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  /// 🌞 LIGHT THEME (image ke according)
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF9FAFB), // off white
    useMaterial3: true,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryBlue,
    ),

    textTheme: const TextTheme(
      bodySmall: TextStyle(color: Color(0xFF6B7280)),
      bodyMedium: TextStyle(color: Color(0xFF111827)),
      titleMedium: TextStyle(
        color: Color(0xFF111827),
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: Color(0xFF111827),
        fontWeight: FontWeight.bold,
      ),
    ),

    iconTheme: const IconThemeData(
      color: Color(0xFF374151),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryBlue,
      unselectedItemColor: Color(0xFF6B7280),
    ),
  );

  /// 🌙 DARK THEME (already used)
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    useMaterial3: true,

    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryBlue,
    ),

    textTheme: const TextTheme(
      bodySmall: TextStyle(color: AppColors.grey),
      bodyMedium: TextStyle(color: AppColors.white),
      titleMedium: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.bold,
      ),
    ),

    iconTheme: const IconThemeData(
      color: AppColors.white,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkCard,
      selectedItemColor: AppColors.primaryBlue,
      unselectedItemColor: AppColors.navInactive,
    ),
  );
}
