import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:ocean_career_tracker/core/routes/app_pages.dart';
import 'package:ocean_career_tracker/core/routes/app_routes.dart';

void main() {
  group('AppPages', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      Get.testMode = true;
    });

    tearDown(() {
      Get.reset();
    });

    test('should have correct initial route', () {
      expect(AppPages.initial, equals(Routes.dashboard));
    });

    test('should have all required routes configured', () {
      final routeNames = AppPages.routes.map((page) => page.name).toList();
      
      expect(routeNames, contains(Routes.dashboard));
      expect(routeNames, contains(Routes.calendar));
      expect(routeNames, contains(Routes.dayDetail));
      expect(routeNames, contains(Routes.development));
      expect(routeNames, contains(Routes.projects));
      expect(routeNames, contains(Routes.projectDetail));
      expect(routeNames, contains(Routes.learning));
      expect(routeNames, contains(Routes.dsa));
      expect(routeNames, contains(Routes.problemDetail));
      expect(routeNames, contains(Routes.contestDetail));
      expect(routeNames, contains(Routes.interviewQuestions));
      expect(routeNames, contains(Routes.questionDetail));
      expect(routeNames, contains(Routes.jobApplications));
      expect(routeNames, contains(Routes.applicationDetail));
      expect(routeNames, contains(Routes.resourcesVault));
    });

    test('should have proper transition configuration for all routes', () {
      for (final page in AppPages.routes) {
        expect(page.transitionDuration, equals(const Duration(milliseconds: 300)));
        expect(page.curve, equals(Curves.easeInOut));
        
        // Dashboard should have fadeIn transition, others should have rightToLeft
        if (page.name == Routes.dashboard) {
          expect(page.transition, equals(Transition.fadeIn));
        } else {
          expect(page.transition, equals(Transition.rightToLeft));
        }
      }
    });

    test('should have bindings configured for all routes', () {
      for (final page in AppPages.routes) {
        expect(page.binding, isNotNull, reason: 'Route ${page.name} should have a binding');
      }
    });

    testWidgets('should render dashboard route correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: Routes.dashboard,
          getPages: AppPages.routes,
        ),
      );

      expect(find.text('Dashboard - Coming Soon'), findsOneWidget);
    });

    testWidgets('should render calendar route correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          initialRoute: Routes.calendar,
          getPages: AppPages.routes,
        ),
      );

      expect(find.text('Calendar - Coming Soon'), findsOneWidget);
    });
  });
}