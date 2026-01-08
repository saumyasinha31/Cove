import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class CategoryProgressWidget extends StatelessWidget {
  final String category;
  final double progress;
  final int activityCount;
  final int hoursSpent;
  final Color color;

  const CategoryProgressWidget({
    super.key,
    required this.category,
    required this.progress,
    required this.activityCount,
    required this.hoursSpent,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category header
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  category,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: OceanColors.navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Progress bar
          AnimatedProgressBar(
            progress: progress / 100,
            height: 8,
            backgroundColor: color.withOpacity(0.2),
            progressColor: color,
          ),
          
          const SizedBox(height: AppSpacing.sm),
          
          // Progress percentage
          Text(
            '${progress.toInt()}% Complete',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Stats
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  context,
                  'Activities',
                  activityCount.toString(),
                  Icons.list_alt,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _buildStatItem(
                  context,
                  'Hours',
                  '${hoursSpent}h',
                  Icons.access_time,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          size: 16,
          color: OceanColors.oceanBlue.withOpacity(0.7),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: OceanColors.navy,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: OceanColors.oceanBlue.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}