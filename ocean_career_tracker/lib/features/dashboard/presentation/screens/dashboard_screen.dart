import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../widgets/greeting_header.dart';
import '../widgets/streak_visualization.dart';
import '../widgets/quick_action_buttons.dart';
import '../widgets/log_today_button.dart';
import '../widgets/preparation_journey_cards.dart';
import '../widgets/weekly_progress_summary.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_background.dart';
import '../../../../core/widgets/ocean_bottom_nav.dart';
import '../../../../core/routes/app_routes.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: OceanBackground(
        showBubbles: true,
        showSeaCreatures: false,
        showRipples: true,
        child: SafeArea(
          child: Column(
            children: [
              // Greeting header with personalized greeting and date
              Obx(() => GreetingHeader(
                greeting: controller.greeting,
                date: controller.formattedSelectedDate,
              )),
              
              // Main content
              Expanded(
                child: Obx(() {
                  if (controller.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(OceanColors.aqua),
                      ),
                    );
                  }

                  if (controller.error != null) {
                    return _buildErrorState();
                  }

                  return RefreshIndicator(
                    onRefresh: controller.refresh,
                    color: OceanColors.teal,
                    child: _buildContent(),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: OceanBottomNav(currentRoute: Routes.dashboard),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Streak Visualization
          AnimatedListItem(
            index: 0,
            child: Obx(() => StreakVisualization(
              streak: controller.streakData,
            )),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Quick Actions
          AnimatedListItem(
            index: 1,
            child: const QuickActionButtons(),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Log Today's Entry Button
          AnimatedListItem(
            index: 2,
            child: const LogTodayButton(),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Preparation Journey Cards
          AnimatedListItem(
            index: 3,
            child: Obx(() => PreparationJourneyCards(
              categories: controller.categoryProgressList,
            )),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Weekly Progress Summary
          AnimatedListItem(
            index: 4,
            child: Obx(() => WeeklyProgressSummary(
              weeklyProgress: controller.weeklyProgressData,
            )),
          ),
          
          // Add bottom padding for navigation bar
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: OceanColors.coral,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Oops! Something went wrong',
                    style: Theme.of(Get.context!).textTheme.headlineSmall?.copyWith(
                      color: OceanColors.navy,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    controller.error ?? 'Unknown error occurred',
                    style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ElevatedButton(
                    onPressed: () {
                      controller.clearError();
                      controller.refresh();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: OceanColors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}