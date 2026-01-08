import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Custom route observer for tracking navigation events
class OceanRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _logNavigation('PUSH', route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _logNavigation('POP', route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _logNavigation('REPLACE', newRoute, oldRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _logNavigation('REMOVE', route, previousRoute);
  }

  void _logNavigation(String action, Route<dynamic>? route, Route<dynamic>? previousRoute) {
    if (kDebugMode) {
      final routeName = route?.settings.name ?? 'Unknown';
      final previousRouteName = previousRoute?.settings.name ?? 'None';
      debugPrint('🧭 Navigation [$action]: $routeName (from: $previousRouteName)');
    }
  }
}

/// Extension to get route parameters easily
extension RouteExtension on Route {
  /// Get route parameters as Map<String, String>
  Map<String, String> get parameters {
    final args = settings.arguments;
    if (args is Map<String, String>) {
      return args;
    }
    return <String, String>{};
  }

  /// Get a specific parameter by key
  String? getParameter(String key) {
    return parameters[key];
  }

  /// Check if route has a specific parameter
  bool hasParameter(String key) {
    return parameters.containsKey(key);
  }
}