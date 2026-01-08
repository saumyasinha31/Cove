import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Helper class for clipboard operations
class ClipboardHelper {
  /// Copy text to clipboard and show a snackbar
  static Future<void> copyToClipboard(String text, {String? successMessage}) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      
      // Show success message
      Get.snackbar(
        'Copied!',
        successMessage ?? 'Text copied to clipboard',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
      );
    } catch (e) {
      // Show error message
      Get.snackbar(
        'Error',
        'Failed to copy to clipboard',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
      );
    }
  }
  
  /// Get text from clipboard
  static Future<String?> getFromClipboard() async {
    try {
      final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
      return clipboardData?.text;
    } catch (e) {
      return null;
    }
  }
  
  /// Check if clipboard has text
  static Future<bool> hasText() async {
    try {
      final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
      return clipboardData?.text?.isNotEmpty ?? false;
    } catch (e) {
      return false;
    }
  }
}