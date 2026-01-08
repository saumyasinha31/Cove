import 'package:flutter/material.dart';
import '../../domain/entities/project_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';

class ProjectCard extends StatelessWidget {
  final ProjectEntity project;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ProjectCard({
    super.key,
    required this.project,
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
          // Header with title and actions
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.name,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    _buildStatusChip(),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case 'edit':
                      onEdit?.call();
                      break;
                    case 'delete':
                      onDelete?.call();
                      break;
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 16),
                        SizedBox(width: 8),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 16, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Delete', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Description
          Text(
            project.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progress',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${(project.progress * 100).toInt()}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OceanColors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              LinearProgressIndicator(
                value: project.progress,
                backgroundColor: OceanColors.seafoam.withOpacity(0.3),
                valueColor: AlwaysStoppedAnimation<Color>(
                  _getProgressColor(project.progress),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Technologies
          if (project.technologies.isNotEmpty) ...[
            Text(
              'Technologies',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: OceanColors.oceanBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: project.technologies.take(3).map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: OceanColors.mint.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tech,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OceanColors.teal,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            if (project.technologies.length > 3)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  '+${project.technologies.length - 3} more',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: OceanColors.oceanBlue,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
          
          const SizedBox(height: AppSpacing.md),
          
          // Footer with dates and repository
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Started: ${_formatDate(project.startDate)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: OceanColors.oceanBlue,
                      ),
                    ),
                    if (project.endDate != null)
                      Text(
                        'Completed: ${_formatDate(project.endDate!)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: OceanColors.success,
                        ),
                      ),
                  ],
                ),
              ),
              if (project.repositoryUrl != null)
                Icon(
                  Icons.link,
                  size: 16,
                  color: OceanColors.teal,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    Color color;
    Color backgroundColor;
    
    switch (project.status) {
      case 'Planning':
        color = OceanColors.warning;
        backgroundColor = OceanColors.warning.withOpacity(0.1);
        break;
      case 'In Progress':
        color = OceanColors.info;
        backgroundColor = OceanColors.info.withOpacity(0.1);
        break;
      case 'Completed':
        color = OceanColors.success;
        backgroundColor = OceanColors.success.withOpacity(0.1);
        break;
      case 'On Hold':
        color = OceanColors.coral;
        backgroundColor = OceanColors.coral.withOpacity(0.1);
        break;
      default:
        color = OceanColors.oceanBlue;
        backgroundColor = OceanColors.oceanBlue.withOpacity(0.1);
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        project.status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Color _getProgressColor(double progress) {
    if (progress < 0.3) return OceanColors.coral;
    if (progress < 0.7) return OceanColors.warning;
    return OceanColors.success;
  }

  String _formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return isoDate.split('T')[0];
    }
  }
}