import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/job_application_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class JobApplicationStatsWidget extends GetView<JobApplicationController> {
  const JobApplicationStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Application Overview',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Success rate
          Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Success Rate',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: OceanColors.navy,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${controller.successRate.toStringAsFixed(1)}%',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: OceanColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AnimatedProgressBar(
                progress: controller.successRate / 100,
                height: 8,
                backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                progressColor: OceanColors.success,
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
            title: 'Total Applications',
            value: controller.totalApplicationsCount.toString(),
            icon: Icons.work,
            color: OceanColors.teal,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildStatCard(
            title: 'Active',
            value: controller.activeApplications.length.toString(),
            icon: Icons.pending_actions,
            color: OceanColors.aqua,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildStatCard(
            title: 'Offers',
            value: controller.successfulApplications.length.toString(),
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
    final stats = controller.applicationStats;
    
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
          final percentage = controller.totalApplicationsCount > 0
              ? (count / controller.totalApplicationsCount) * 100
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
                  child: Row(
                    children: [
                      Icon(
                        _getStatusIcon(status),
                        size: 16,
                        color: _getStatusColor(status),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        status,
                        style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
                          color: OceanColors.navy,
                        ),
                      ),
                    ],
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
      case 'Applied':
        return OceanColors.teal;
      case 'Interview':
        return OceanColors.aqua;
      case 'Offer':
        return OceanColors.success;
      case 'Rejected':
        return OceanColors.coral;
      default:
        return OceanColors.oceanBlue;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Applied':
        return Icons.send;
      case 'Interview':
        return Icons.calendar_today;
      case 'Offer':
        return Icons.check_circle;
      case 'Rejected':
        return Icons.cancel;
      default:
        return Icons.work;
    }
  }
}