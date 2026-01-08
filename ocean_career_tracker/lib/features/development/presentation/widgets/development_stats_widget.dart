import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/development_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';

class DevelopmentStatsWidget extends GetView<DevelopmentController> {
  const DevelopmentStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return OceanCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Development Overview',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Stats Grid
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Total Activities',
                    controller.totalActivitiesCount.toString(),
                    Icons.code,
                    OceanColors.teal,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _buildStatItem(
                    context,
                    'In Progress',
                    controller.inProgressActivities.length.toString(),
                    Icons.trending_up,
                    OceanColors.warning,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Completed',
                    controller.completedActivities.length.toString(),
                    Icons.check_circle,
                    OceanColors.success,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Total Hours',
                    '${controller.totalHoursSpent}h',
                    Icons.access_time,
                    OceanColors.aqua,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Overall Progress
            Row(
              children: [
                Text(
                  'Overall Progress',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: OceanColors.navy,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  '${controller.overallProgress.toInt()}%',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: OceanColors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.sm),
            
            LinearProgressIndicator(
              value: controller.overallProgress / 100,
              backgroundColor: OceanColors.seafoam.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(OceanColors.teal),
              minHeight: 8,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}