import 'package:flutter/material.dart';
import '../../domain/entities/job_application_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';

class JobApplicationCard extends StatelessWidget {
  final JobApplicationEntity application;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final Function(String)? onStatusChange;

  const JobApplicationCard({
    super.key,
    required this.application,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.onStatusChange,
  });

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with company and position
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      application.position,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      application.company,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: OceanColors.oceanBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
                    case 'Applied':
                    case 'Interview':
                    case 'Offer':
                    case 'Rejected':
                      onStatusChange?.call(value);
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
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'Applied',
                    child: Row(
                      children: [
                        Icon(Icons.send, size: 16),
                        SizedBox(width: 8),
                        Text('Mark as Applied'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'Interview',
                    child: Row(
                      children: [
                        Icon(Icons.calendar_today, size: 16),
                        SizedBox(width: 8),
                        Text('Mark as Interview'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'Offer',
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, size: 16, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Mark as Offer'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'Rejected',
                    child: Row(
                      children: [
                        Icon(Icons.cancel, size: 16, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Mark as Rejected'),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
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
          
          // Status chip with animated color transition
          Row(
            children: [
              _buildStatusChip(),
              const Spacer(),
              Text(
                'Applied: ${_formatDate(application.applicationDate)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: OceanColors.oceanBlue,
                ),
              ),
            ],
          ),
          
          // Interview date if available
          if (application.interviewDate != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: OceanColors.teal,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  'Interview: ${_formatDate(application.interviewDate!)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: OceanColors.teal,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
          
          // Notes if available
          if (application.notes != null && application.notes!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: OceanColors.seafoam.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: OceanColors.seafoam.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notes',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    application.notes!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    final statusInfo = _getStatusInfo(application.status);
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: statusInfo['backgroundColor'],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusInfo['color'],
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusInfo['icon'],
            size: 14,
            color: statusInfo['color'],
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            application.status,
            style: TextStyle(
              color: statusInfo['color'],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getStatusInfo(String status) {
    switch (status) {
      case 'Applied':
        return {
          'color': OceanColors.teal,
          'backgroundColor': OceanColors.teal.withOpacity(0.1),
          'icon': Icons.send,
        };
      case 'Interview':
        return {
          'color': OceanColors.aqua,
          'backgroundColor': OceanColors.aqua.withOpacity(0.1),
          'icon': Icons.calendar_today,
        };
      case 'Offer':
        return {
          'color': OceanColors.success,
          'backgroundColor': OceanColors.success.withOpacity(0.1),
          'icon': Icons.check_circle,
        };
      case 'Rejected':
        return {
          'color': OceanColors.coral,
          'backgroundColor': OceanColors.coral.withOpacity(0.1),
          'icon': Icons.cancel,
        };
      default:
        return {
          'color': OceanColors.oceanBlue,
          'backgroundColor': OceanColors.oceanBlue.withOpacity(0.1),
          'icon': Icons.work,
        };
    }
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