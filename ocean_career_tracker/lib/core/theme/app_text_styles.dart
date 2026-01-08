import 'package:flutter/material.dart';
import 'ocean_colors.dart';

/// Typography hierarchy for the application
class AppTextStyles {
  /// Display text styles for large headings
  static const displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: OceanColors.navy,
    letterSpacing: -0.5,
  );
  
  static const displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: OceanColors.navy,
    letterSpacing: -0.25,
  );
  
  static const displaySmall = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: OceanColors.deepBlue,
  );
  
  /// Headline text styles for section headers
  static const headlineLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: OceanColors.navy,
  );
  
  static const headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: OceanColors.navy,
  );
  
  static const headlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: OceanColors.deepBlue,
  );
  
  /// Title text styles for card headers and important text
  static const titleLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: OceanColors.navy,
  );
  
  static const titleMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: OceanColors.deepBlue,
  );
  
  static const titleSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: OceanColors.oceanBlue,
  );
  
  /// Body text styles for regular content
  static const bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: OceanColors.deepBlue,
    height: 1.5,
  );
  
  static const bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: OceanColors.oceanBlue,
    height: 1.4,
  );
  
  static const bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: OceanColors.oceanBlue,
    height: 1.3,
  );
  
  /// Label text styles for buttons and form labels
  static const labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: OceanColors.teal,
    letterSpacing: 0.5,
  );
  
  static const labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: OceanColors.teal,
    letterSpacing: 0.5,
  );
  
  static const labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: OceanColors.teal,
    letterSpacing: 0.5,
  );
  
  /// Special text styles
  static const caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: OceanColors.grey,
    height: 1.3,
  );
  
  static const overline = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: OceanColors.grey,
    letterSpacing: 1.5,
  );
  
  /// Button text styles
  static const buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: OceanColors.white,
    letterSpacing: 0.25,
  );
  
  static const buttonTextSecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: OceanColors.teal,
    letterSpacing: 0.25,
  );
}