import 'package:flutter/material.dart';
import '../../domain/entities/development_activity_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../../../../core/widgets/animated_progress_bar.dart';

class DevelopmentActivityCard extends StatelessWidget {
  final DevelopmentActivityEntity activity;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const DevelopmentActivityCard({
    super.key,
    required this.activity,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with category and actions
          Row(
            children: [
              _buildCategoryChip(),
              const Spacer(),
              if (onEdit != null)
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: onEdit,
                  color: OceanColors.oceanBlue,
                ),
              if (onDelete != null)
                IconButton(
                  icon: const Icon(Icons.delete, size: 20),
                  onPressed: onDelete,
                  color: OceanColors.coral,
                ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.sm),
          
          // Title
          Text(
            activity.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: AppSpacing.sm),
          
          // Description
          Text(
            activity.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Progress bar
          AnimatedProgressBar(
            progress: activity.progress,
            height: 6,
            backgroundColor: OceanColors.seafoam.withOpacity(0.3),
            progressColor: _getCategoryColor(),
          ),
          
          const SizedBox(height: AppSpacing.sm),
          
          // Progress percentage and status
          Row(
            children: [
              Text(
                '${(activity.progress * 100).toInt()}% Complete',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: OceanColors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              _buildStatusChip(),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Technologies
          if (activity.technologies.isNotEmpty) ...[
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: activity.technologies.take(3).map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: _getCategoryColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getCategoryColor().withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    tech,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getCategoryColor(),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          
          // Footer with date and hours
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 16,
                color: OceanColors.oceanBlue.withOpacity(0.7),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                _formatDate(activity.date),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: OceanColors.oceanBlue.withOpacity(0.7),
                ),
              ),
              if (activity.hoursSpent != null) ...[
                const SizedBox(width: AppSpacing.md),
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: OceanColors.oceanBlue.withOpacity(0.7),
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${activity.hoursSpent}h',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: OceanColors.oceanBlue.withOpacity(0.7),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: _getCategoryColor(),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        activity.category,
        style: const TextStyle(
          color: OceanColors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    Color statusColor;
    switch (activity.status) {
      case 'Completed':
        statusColor = OceanColors.success;
        break;
      case 'In Progress':
        statusColor = OceanColors.warning;
        break;
      default:
        statusColor = OceanColors.oceanBlue;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        activity.status,
        style: TextStyle(
          color: statusColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Color _getCategoryColor() {
    switch (activity.category) {
      case 'Backend':
        return OceanColors.teal;
      case 'Frontend':
        return OceanColors.aqua;
      case 'Android':
        return OceanColors.mint;
      default:
        return OceanColors.oceanBlue;
    }
  }

  String _formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return isoDate;
    }
  }
}