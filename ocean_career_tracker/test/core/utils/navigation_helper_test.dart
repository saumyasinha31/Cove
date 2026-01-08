import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:ocean_career_tracker/core/utils/navigation_helper.dart';
import 'package:ocean_career_tracker/core/routes/app_routes.dart';

void main() {
  group('NavigationHelper', () {
    setUp(() {
      // Initialize Flutter binding for tests
      TestWidgetsFlutterBinding.ensureInitialized();
      // Initialize GetX for testing
      Get.testMode = true;
    });

    tearDown(() {
      Get.reset();
    });

    test('should have correct route constants', () {
      expect(Routes.dashboard, equals('/dashboard'));
      expect(Routes.calendar, equals('/calendar'));
      expect(Routes.development, equals('/development'));
      expect(Routes.projects, equals('/projects'));
      expect(Routes.learning, equals('/learning'));
      expect(Routes.dsa, equals('/dsa'));
      expect(Routes.interviewQuestions, equals('/interview-questions'));
      expect(Routes.jobApplications, equals('/job-applications'));
      expect(Routes.resourcesVault, equals('/resources-vault'));
    });

    test('should have correct sub-route constants', () {
      expect(Routes.dayDetail, equals('/day-detail'));
      expect(Routes.projectDetail, equals('/project-detail'));
      expect(Routes.problemDetail, equals('/problem-detail'));
      expect(Routes.contestDetail, equals('/contest-detail'));
      expect(Routes.questionDetail, equals('/question-detail'));
      expect(Routes.applicationDetail, equals('/application-detail'));
    });

    test('currentRoute should return empty string when no route is active', () {
      expect(NavigationHelper.currentRoute, equals(''));
    });

    testWidgets('canPop should work with proper widget context', (WidgetTester tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          home: const Scaffold(body: Text('Test')),
        ),
      );
      
      // After pumping a widget, canPop should be accessible
      expect(NavigationHelper.canPop, isFalse);
    });
  });
}