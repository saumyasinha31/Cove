import 'package:flutter/material.dart';
import 'ocean_colors.dart';

/// Ocean-themed gradients for the application
class OceanGradients {
  /// Header gradient used in app bars and headers
  static const headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      OceanColors.navy,
      OceanColors.deepBlue,
      OceanColors.oceanBlue,
    ],
  );
  
  /// Card gradient for elevated surfaces
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      OceanColors.teal,
      OceanColors.aqua,
    ],
  );
  
  /// Progress gradient for progress indicators
  static const progressGradient = LinearGradient(
    colors: [
      OceanColors.aqua,
      OceanColors.mint,
    ],
  );
  
  /// Background gradient for screens
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      OceanColors.pearl,
      OceanColors.seafoam,
    ],
  );
  
  /// Button gradient for primary buttons
  static const buttonGradient = LinearGradient(
    colors: [
      OceanColors.oceanBlue,
      OceanColors.teal,
    ],
  );
}