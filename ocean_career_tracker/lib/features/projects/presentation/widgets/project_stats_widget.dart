import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/project_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class ProjectStatsWidget extends GetView<ProjectController> {
  const ProjectStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Project Overview',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Overall progress
          Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Overall Progress',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: OceanColors.navy,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${controller.overallProgress.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: OceanColors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AnimatedProgressBar(
                progress: controller.overallProgress / 100,
                height: 8,
                backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                progressColor: OceanColors.teal,
              ),
            ],
          )),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Stats grid
          Obx(() => _buildStatsGrid()),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Status breakdown
          Obx(() => _buildStatusBreakdown()),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'Total Projects',
            value: controller.totalProjectsCount.toString(),
            icon: Icons.folder,
            color: OceanColors.teal,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildStatCard(
            title: 'Active',
            value: controller.activeProjects.length.toString(),
            icon: Icons.play_circle,
            color: OceanColors.info,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildStatCard(
            title: 'Completed',
            value: controller.completedProjects.length.toString(),
            icon: Icons.check_circle,
            color: OceanColors.success,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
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
            style: Theme.of(Get.context!).textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            title,
            style: Theme.of(Get.context!).textTheme.bodySmall?.copyWith(
              color: OceanColors.oceanBlue,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBreakdown() {
    final stats = controller.projectStats;
    
    if (stats.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status Breakdown',
          style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
            color: OceanColors.navy,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...stats.entries.map((entry) {
          final status = entry.key;
          final count = entry.value;
          final percentage = controller.totalProjectsCount > 0
              ? (count / controller.totalProjectsCount) * 100
              : 0.0;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getStatusColor(status),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    status,
                    style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                      color: OceanColors.navy,
                    ),
                  ),
                ),
                Text(
                  '$count (${percentage.toStringAsFixed(0)}%)',
                  style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                    color: OceanColors.oceanBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Planning':
        return OceanColors.warning;
      case 'In Progress':
        return OceanColors.info;
      case 'Completed':
        return OceanColors.success;
      case 'On Hold':
        return OceanColors.coral;
      default:
        return OceanColors.oceanBlue;
    }
  }
}