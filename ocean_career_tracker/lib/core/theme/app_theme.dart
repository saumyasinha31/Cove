import 'package:flutter/material.dart';
import 'ocean_colors.dart';
import 'app_text_styles.dart';
import 'app_spacing.dart';

/// Main theme configuration for the Ocean Career Tracker app
class AppTheme {
  /// Light theme configuration
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: OceanColors.teal,
        primaryContainer: OceanColors.aqua,
        secondary: OceanColors.mint,
        secondaryContainer: OceanColors.seafoam,
        surface: OceanColors.white,
        surfaceContainerHighest: OceanColors.pearl,
        error: OceanColors.error,
        onPrimary: OceanColors.white,
        onSecondary: OceanColors.navy,
        onSurface: OceanColors.navy,
        onError: OceanColors.white,
        outline: OceanColors.lightGrey,
        shadow: OceanColors.navy,
      ),
      
      // App bar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: AppTextStyles.headlineMedium,
        iconTheme: IconThemeData(
          color: OceanColors.white,
          size: AppSpacing.iconMD,
        ),
      ),
      
      // Card theme
      cardTheme: CardTheme(
        color: OceanColors.white,
        elevation: 4,
        shadowColor: OceanColors.navy.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        ),
        margin: const EdgeInsets.all(AppSpacing.sm),
      ),
      
      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: OceanColors.teal,
          foregroundColor: OceanColors.white,
          elevation: AppSpacing.paddingSM / 2,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          textStyle: AppTextStyles.buttonText,
        ),
      ),
      
      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: OceanColors.teal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
          ),
          textStyle: AppTextStyles.buttonTextSecondary,
        ),
      ),
      
      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: OceanColors.teal,
          side: const BorderSide(color: OceanColors.teal, width: 1.5),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          textStyle: AppTextStyles.buttonTextSecondary,
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: OceanColors.pearl,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: OceanColors.lightGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: OceanColors.lightGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: OceanColors.teal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          borderSide: const BorderSide(color: OceanColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        labelStyle: AppTextStyles.bodyMedium,
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: OceanColors.grey,
        ),
      ),
      
      // Bottom navigation bar theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: OceanColors.white,
        selectedItemColor: OceanColors.teal,
        unselectedItemColor: OceanColors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      
      // Progress indicator theme
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: OceanColors.teal,
        linearTrackColor: OceanColors.lightGrey,
        circularTrackColor: OceanColors.lightGrey,
      ),
      
      // Floating action button theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: OceanColors.teal,
        foregroundColor: OceanColors.white,
        elevation: 6,
      ),
      
      // Divider theme
      dividerTheme: const DividerThemeData(
        color: OceanColors.lightGrey,
        thickness: 1,
        space: AppSpacing.md,
      ),
      
      // Text theme
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.displayLarge,
        displayMedium: AppTextStyles.displayMedium,
        displaySmall: AppTextStyles.displaySmall,
        headlineLarge: AppTextStyles.headlineLarge,
        headlineMedium: AppTextStyles.headlineMedium,
        headlineSmall: AppTextStyles.headlineSmall,
        titleLarge: AppTextStyles.titleLarge,
        titleMedium: AppTextStyles.titleMedium,
        titleSmall: AppTextStyles.titleSmall,
        bodyLarge: AppTextStyles.bodyLarge,
        bodyMedium: AppTextStyles.bodyMedium,
        bodySmall: AppTextStyles.bodySmall,
        labelLarge: AppTextStyles.labelLarge,
        labelMedium: AppTextStyles.labelMedium,
        labelSmall: AppTextStyles.labelSmall,
      ),
      
      // Icon theme
      iconTheme: const IconThemeData(
        color: OceanColors.navy,
        size: AppSpacing.iconMD,
      ),
      
      // Scaffold background color
      scaffoldBackgroundColor: OceanColors.pearl,
    );
  }
}