import 'package:flutter/material.dart';

/// Animation constants and configurations for the application
class AnimationConstants {
  // Animation durations
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
  
  // Specific animation durations
  static const Duration buttonPress = Duration(milliseconds: 100);
  static const Duration pageTransition = Duration(milliseconds: 300);
  static const Duration bottomSheet = Duration(milliseconds: 400);
  static const Duration progressAnimation = Duration(milliseconds: 500);
  static const Duration graphAnimation = Duration(milliseconds: 800);
  static const Duration countUpAnimation = Duration(milliseconds: 400);
  
  // Animation curves
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeIn = Curves.easeIn;
  static const Curve bounceOut = Curves.bounceOut;
  static const Curve elasticOut = Curves.elasticOut;
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;
  
  // Stagger delays for list animations
  static const Duration listItemDelay = Duration(milliseconds: 50);
  static const Duration cardDelay = Duration(milliseconds: 100);
  
  // Scale values for micro-interactions
  static const double buttonPressScale = 0.95;
  static const double cardHoverScale = 1.02;
  
  // Opacity values
  static const double disabledOpacity = 0.6;
  static const double hoverOpacity = 0.8;
  
  // Elevation values
  static const double cardElevation = 4.0;
  static const double buttonElevation = 2.0;
  static const double modalElevation = 8.0;
  
  // Animation configurations for specific use cases
  static const Duration rippleAnimation = Duration(milliseconds: 200);
  static const Duration fadeAnimation = Duration(milliseconds: 300);
  static const Duration slideAnimation = Duration(milliseconds: 300);
  static const Duration scaleAnimation = Duration(milliseconds: 200);
}