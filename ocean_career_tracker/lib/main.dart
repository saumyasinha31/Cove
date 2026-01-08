import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_pages.dart';
import 'core/services/dependency_injection.dart';
import 'core/constants/app_constants.dart';
import 'core/utils/route_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependencies
  await DependencyInjection.init();
  
  runApp(const OceanCareerTrackerApp());
}

class OceanCareerTrackerApp extends StatelessWidget {
  const OceanCareerTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      navigatorObservers: [
        OceanRouteObserver(),
      ],
      // Enable route logging in debug mode
      enableLog: true,
      logWriterCallback: (String text, {bool isError = false}) {
        if (isError) {
          debugPrint('🔴 GetX Error: $text');
        } else {
          debugPrint('🟢 GetX Log: $text');
        }
      },
    );
  }
}