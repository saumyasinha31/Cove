import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/ocean_gradients.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class ProgressSummaryCard extends GetView<DashboardController> {
  const ProgressSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: OceanGradients.cardGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: OceanColors.navy.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Progress',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: OceanColors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.trending_up,
                color: OceanColors.white,
                size: 24,
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Progress content
          Obx(() {
            final dashboardData = controller.dashboardData;
            
            if (dashboardData == null) {
              return _buildEmptyProgress();
            }
            
            return _buildProgressContent(dashboardData);
          }),
        ],
      ),
    );
  }

  Widget _buildEmptyProgress() {
    return Column(
      children: [
        // Progress bar
        AnimatedProgressBar(
          progress: 0.0,
          height: 8,
          backgroundColor: OceanColors.white.withOpacity(0.3),
          progressColor: OceanColors.white,
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // Stats row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatItem('Completed', '0'),
            _buildStatItem('Planned', '0'),
            _buildStatItem('Progress', '0%'),
          ],
        ),
        
        const SizedBox(height: AppSpacing.sm),
        
        Text(
          controller.isToday 
              ? 'Start your day by adding some tasks!'
              : 'No activities recorded for this day',
          style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
            color: OceanColors.white.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildProgressContent(dashboardData) {
    final progress = controller.overallProgress;
    
    return Column(
      children: [
        // Progress bar
        AnimatedProgressBar(
          progress: progress / 100,
          height: 8,
          backgroundColor: OceanColors.white.withOpacity(0.3),
          progressColor: OceanColors.white,
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        // Stats row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatItem(
              'Completed', 
              '${dashboardData.totalTasksCompleted}',
            ),
            _buildStatItem(
              'Planned', 
              '${dashboardData.totalTasksPlanned}',
            ),
            _buildStatItem(
              'Progress', 
              '${progress.toStringAsFixed(0)}%',
            ),
          ],
        ),
        
        const SizedBox(height: AppSpacing.sm),
        
        Text(
          _getProgressMessage(progress),
          style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
            color: OceanColors.white.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
            color: OceanColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
            color: OceanColors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  String _getProgressMessage(double progress) {
    if (progress == 0) {
      return controller.isToday 
          ? 'Ready to start your day!'
          : 'No progress recorded';
    } else if (progress < 25) {
      return 'Just getting started 🌊';
    } else if (progress < 50) {
      return 'Making waves! 🌊';
    } else if (progress < 75) {
      return 'Riding the tide! 🌊';
    } else if (progress < 100) {
      return 'Almost there! 🌊';
    } else {
      return 'Perfect day! 🌊✨';
    }
  }
}