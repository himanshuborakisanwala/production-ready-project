import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:production_ready_project/core/theme/app_colors.dart';
import 'package:production_ready_project/core/utils/responsive.dart';

abstract final class AppTheme {
  static const _seedColor = Color(0xFF6750A4);

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
    );
    return _buildTheme(colorScheme);
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    );
    return _buildTheme(colorScheme);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      textTheme: AppTextTheme.textTheme(colorScheme),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
      ),
    );
  }
}

abstract final class AppTextTheme {
  static TextTheme textTheme(ColorScheme colorScheme) {
    final color = colorScheme.brightness == Brightness.dark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimary;

    final baseTheme = TextTheme(
      headlineLarge: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.bold,
        height: 1.32,
        color: color,
      ),
      headlineMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
        height: 1.32,
        color: color,
      ),
      headlineSmall: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        height: 1.32,
        color: color,
      ),
      titleLarge: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        height: 1.32,
        color: color,
      ),
      titleMedium: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        height: 1.32,
        color: color,
      ),
      titleSmall: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        height: 1.32,
        color: color,
      ),
      labelMedium: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      ),
      labelSmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      ),
      bodyLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        height: 1.5,
        color: color,
      ),
      bodySmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      ),
    );

    return GoogleFonts.notoSansTextTheme(baseTheme);
  }
}
