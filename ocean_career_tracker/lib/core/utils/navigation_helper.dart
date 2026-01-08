import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

/// Navigation helper class for centralized navigation logic
class NavigationHelper {
  // Private constructor to prevent instantiation
  NavigationHelper._();

  /// Navigate to dashboard
  static Future<T?>? toDashboard<T>() {
    return Get.toNamed(Routes.dashboard);
  }

  /// Navigate to calendar
  static Future<T?>? toCalendar<T>() {
    return Get.toNamed(Routes.calendar);
  }

  /// Navigate to day detail with date parameter
  static Future<T?>? toDayDetail<T>(String date) {
    return Get.toNamed(Routes.dayDetail, parameters: {'date': date});
  }

  /// Navigate to development section
  static Future<T?>? toDevelopment<T>() {
    return Get.toNamed(Routes.development);
  }

  /// Navigate to projects
  static Future<T?>? toProjects<T>() {
    return Get.toNamed(Routes.projects);
  }

  /// Navigate to project detail with project ID
  static Future<T?>? toProjectDetail<T>(String projectId) {
    return Get.toNamed(Routes.projectDetail, parameters: {'id': projectId});
  }

  /// Navigate to learning section
  static Future<T?>? toLearning<T>() {
    return Get.toNamed(Routes.learning);
  }

  /// Navigate to DSA section
  static Future<T?>? toDSA<T>() {
    return Get.toNamed(Routes.dsa);
  }

  /// Navigate to problem detail with problem ID
  static Future<T?>? toProblemDetail<T>(String problemId) {
    return Get.toNamed(Routes.problemDetail, parameters: {'id': problemId});
  }

  /// Navigate to contest detail with contest ID
  static Future<T?>? toContestDetail<T>(String contestId) {
    return Get.toNamed(Routes.contestDetail, parameters: {'id': contestId});
  }

  /// Navigate to interview questions
  static Future<T?>? toInterviewQuestions<T>() {
    return Get.toNamed(Routes.interviewQuestions);
  }

  /// Navigate to question detail with question ID
  static Future<T?>? toQuestionDetail<T>(String questionId) {
    return Get.toNamed(Routes.questionDetail, parameters: {'id': questionId});
  }

  /// Navigate to job applications
  static Future<T?>? toJobApplications<T>() {
    return Get.toNamed(Routes.jobApplications);
  }

  /// Navigate to application detail with application ID
  static Future<T?>? toApplicationDetail<T>(String applicationId) {
    return Get.toNamed(Routes.applicationDetail, parameters: {'id': applicationId});
  }

  /// Navigate to resources vault
  static Future<T?>? toResourcesVault<T>() {
    return Get.toNamed(Routes.resourcesVault);
  }

  /// Navigate back
  static void back<T>([T? result]) {
    Get.back<T>(result: result);
  }

  /// Navigate back until a specific route
  static void backUntil(String routeName) {
    Get.until((route) => route.settings.name == routeName);
  }

  /// Navigate back to dashboard
  static void backToDashboard() {
    Get.until((route) => route.settings.name == Routes.dashboard);
  }

  /// Replace current route with new route
  static Future<T?>? offNamed<T>(String routeName, {Map<String, String>? parameters}) {
    return Get.offNamed<T>(routeName, parameters: parameters);
  }

  /// Replace all routes with new route
  static Future<T?>? offAllNamed<T>(String routeName, {Map<String, String>? parameters}) {
    return Get.offAllNamed<T>(routeName, parameters: parameters);
  }

  /// Get current route name
  static String? get currentRoute => Get.currentRoute;

  /// Check if we can go back
  static bool get canPop => Get.key.currentState?.canPop() ?? false;

  /// Show bottom sheet with ocean theme
  static Future<T?> showOceanBottomSheet<T>({
    required Widget child,
    bool isScrollControlled = false,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return Get.bottomSheet<T>(
      child,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      enterBottomSheetDuration: const Duration(milliseconds: 400),
      exitBottomSheetDuration: const Duration(milliseconds: 300),
    );
  }

  /// Show dialog with ocean theme
  static Future<T?> showOceanDialog<T>({
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    return Get.dialog<T>(
      child,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      transitionDuration: const Duration(milliseconds: 300),
      transitionCurve: Curves.easeInOut,
    );
  }

  /// Show snackbar with ocean theme
  static void showOceanSnackbar({
    required String title,
    required String message,
    SnackPosition position = SnackPosition.TOP,
    Duration duration = const Duration(seconds: 3),
    Color? backgroundColor,
    Color? colorText,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: position,
      duration: duration,
      backgroundColor: backgroundColor ?? Get.theme.primaryColor.withValues(alpha: 0.9),
      colorText: colorText ?? Get.theme.colorScheme.onPrimary,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      animationDuration: const Duration(milliseconds: 300),
    );
  }
}