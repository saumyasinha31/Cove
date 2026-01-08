import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Route middleware for handling navigation guards and logging
class RouteMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    // Add any route redirection logic here if needed
    // For example, redirect to onboarding if first time user
    return null;
  }

  @override
  GetPage? onPageCalled(GetPage? page) {
    // Log navigation for debugging
    if (kDebugMode) {
      debugPrint('🧭 Navigating to: ${page?.name}');
    }
    return super.onPageCalled(page);
  }

  @override
  Widget onPageBuilt(Widget page) {
    // Add any page-level modifications here
    // For example, wrap with analytics tracking
    return page;
  }

  @override
  void onPageDispose() {
    // Clean up resources when page is disposed
    super.onPageDispose();
  }
}