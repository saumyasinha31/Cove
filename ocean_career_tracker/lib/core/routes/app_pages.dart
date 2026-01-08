import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import '../bindings/dashboard_binding.dart';
import '../bindings/calendar_binding.dart';
import '../bindings/development_binding.dart';
import '../../features/projects/presentation/bindings/project_binding.dart';
import '../bindings/learning_binding.dart';
import '../bindings/dsa_binding.dart';
import '../../features/dsa/presentation/screens/dsa_screen.dart';
import '../bindings/interview_questions_binding.dart';
import '../bindings/job_applications_binding.dart';
import '../bindings/resources_vault_binding.dart';
import '../constants/app_constants.dart';
import '../widgets/splash_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/calendar/presentation/screens/calendar_screen.dart';
import '../../features/projects/presentation/screens/projects_screen.dart';
import '../../features/calendar/presentation/screens/day_detail_screen.dart';
import '../../features/interview_questions/presentation/screens/interview_questions_screen.dart';
import '../../features/job_applications/presentation/screens/job_applications_screen.dart';
import '../../features/resources_vault/presentation/screens/resources_vault_screen.dart';

/// GetX page configuration with proper bindings and transitions
/// Note: Actual page implementations will be added in later tasks
class AppPages {
  static const initial = Routes.dashboard;
  
  static final routes = <GetPage>[
    // Splash route - temporarily disabled due to build issues
    // GetPage(
    //   name: Routes.splash,
    //   page: () => const CoveSplashScreen(),
    //   transition: Transition.fadeIn,
    //   transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
    //   curve: Curves.easeInOut,
    // ),
    
    // Dashboard route
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Calendar routes
    GetPage(
      name: Routes.calendar,
      page: () => const CalendarScreen(),
      binding: CalendarBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.dayDetail,
      page: () => const DayDetailScreen(),
      binding: CalendarBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Development route
    GetPage(
      name: Routes.development,
      page: () => const Scaffold(
        body: Center(
          child: Text('Development - Coming Soon'),
        ),
      ),
      binding: DevelopmentBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Projects routes
    GetPage(
      name: Routes.projects,
      page: () => const ProjectsScreen(),
      binding: ProjectBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.projectDetail,
      page: () => const Scaffold(
        body: Center(
          child: Text('Project Detail - Coming Soon'),
        ),
      ),
      binding: ProjectBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Learning route
    GetPage(
      name: Routes.learning,
      page: () => const Scaffold(
        body: Center(
          child: Text('Learning - Coming Soon'),
        ),
      ),
      binding: LearningBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // DSA routes
    GetPage(
      name: Routes.dsa,
      page: () => const DSAScreen(),
      binding: DSABinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.problemDetail,
      page: () => const Scaffold(
        body: Center(
          child: Text('Problem Detail - Coming Soon'),
        ),
      ),
      binding: DSABinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.contestDetail,
      page: () => const Scaffold(
        body: Center(
          child: Text('Contest Detail - Coming Soon'),
        ),
      ),
      binding: DSABinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Interview Questions routes
    GetPage(
      name: Routes.interviewQuestions,
      page: () => const InterviewQuestionsScreen(),
      binding: InterviewQuestionsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.questionDetail,
      page: () => const Scaffold(
        body: Center(
          child: Text('Question Detail - Coming Soon'),
        ),
      ),
      binding: InterviewQuestionsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Job Applications routes
    GetPage(
      name: Routes.jobApplications,
      page: () => const JobApplicationsScreen(),
      binding: JobApplicationsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    GetPage(
      name: Routes.applicationDetail,
      page: () => const Scaffold(
        body: Center(
          child: Text('Application Detail - Coming Soon'),
        ),
      ),
      binding: JobApplicationsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
    
    // Resources Vault route
    GetPage(
      name: Routes.resourcesVault,
      page: () => const ResourcesVaultScreen(),
      binding: ResourcesVaultBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: AppConstants.defaultAnimationDuration),
      curve: Curves.easeInOut,
    ),
  ];
}