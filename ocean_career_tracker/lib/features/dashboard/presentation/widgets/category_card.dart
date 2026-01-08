import 'package:flutter/material.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class CategoryCard extends StatelessWidget {
  final CategoryProgress categoryProgress;

  const CategoryCard({
    super.key,
    required this.categoryProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: OceanColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: OceanColors.navy.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      categoryProgress.categoryName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${categoryProgress.completed} of ${categoryProgress.total} completed',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: OceanColors.oceanBlue,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Progress percentage
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _getProgressColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${categoryProgress.percentage.toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _getProgressColor(),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Progress bar
          AnimatedProgressBar(
            progress: categoryProgress.percentage / 100,
            height: 6,
            backgroundColor: OceanColors.lightGrey,
            progressColor: _getProgressColor(),
          ),
          
          const SizedBox(height: AppSpacing.sm),
          
          // Progress indicator row
          Row(
            children: [
              Icon(
                _getProgressIcon(),
                size: 16,
                color: _getProgressColor(),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                _getProgressText(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: OceanColors.oceanBlue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getProgressColor() {
    final percentage = categoryProgress.percentage;
    
    if (percentage == 0) return OceanColors.grey;
    if (percentage < 25) return OceanColors.coral;
    if (percentage < 50) return OceanColors.warning;
    if (percentage < 75) return OceanColors.teal;
    if (percentage < 100) return OceanColors.aqua;
    return OceanColors.success;
  }

  IconData _getProgressIcon() {
    final percentage = categoryProgress.percentage;
    
    if (percentage == 0) return Icons.radio_button_unchecked;
    if (percentage < 25) return Icons.hourglass_bottom;
    if (percentage < 50) return Icons.hourglass_empty;
    if (percentage < 75) return Icons.hourglass_top;
    if (percentage < 100) return Icons.hourglass_full;
    return Icons.check_circle;
  }

  String _getProgressText() {
    final percentage = categoryProgress.percentage;
    
    if (percentage == 0) return 'Not started';
    if (percentage < 25) return 'Just started';
    if (percentage < 50) return 'In progress';
    if (percentage < 75) return 'Making good progress';
    if (percentage < 100) return 'Almost complete';
    return 'Completed!';
  }
}