import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calendar_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';
import '../../domain/entities/day_entry_entity.dart';

class DayDetailScreen extends GetView<CalendarController> {
  const DayDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(OceanColors.teal),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.loadSelectedDayData,
            color: OceanColors.teal,
            child: _buildContent(),
          );
        }),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: OceanColors.navy,
      foregroundColor: OceanColors.white,
      elevation: 0,
      title: Obx(() => Text(
        controller.formattedSelectedDate,
        style: AppTextStyles.headlineLarge.copyWith(
          color: OceanColors.white,
        ),
      )),
      actions: [
        IconButton(
          onPressed: () => _showAddActivityDialog(),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => _showAddActivityDialog(),
      backgroundColor: OceanColors.teal,
      foregroundColor: OceanColors.white,
      child: const Icon(Icons.add),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Obx(() {
        final dayEntry = controller.selectedDayEntry;
        
        if (dayEntry == null || dayEntry.categoryActivities.isEmpty) {
          return _buildEmptyState();
        }
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Day Summary Card
            AnimatedListItem(
              index: 0,
              child: _buildDaySummaryCard(dayEntry),
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Activities by Category
            ...dayEntry.categoryActivities.entries.toList().asMap().entries.map((entry) {
              final index = entry.key;
              final categoryEntry = entry.value;
              final category = categoryEntry.key;
              final activities = categoryEntry.value;
              
              return AnimatedListItem(
                index: index + 1,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                  child: _buildCategoryCard(category, activities),
                ),
              );
            }).toList(),
            
            // Notes Section
            if (dayEntry.notes != null && dayEntry.notes!.isNotEmpty)
              AnimatedListItem(
                index: dayEntry.categoryActivities.length + 1,
                child: _buildNotesCard(dayEntry.notes!),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyState() {
    return AnimatedListItem(
      index: 0,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xl),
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
          children: [
            Icon(
              Icons.event_available,
              size: 80,
              color: OceanColors.teal.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'No activities yet',
              style: AppTextStyles.displayMedium.copyWith(
                color: OceanColors.navy,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              controller.isSelectedDateToday 
                  ? 'Start planning your day by adding some activities!'
                  : 'No activities were recorded for this date.',
              style: AppTextStyles.bodyLarge.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            OceanButton(
              text: 'Add First Activity',
              onPressed: () => _showAddActivityDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySummaryCard(DayEntryEntity dayEntry) {
    final completedActivities = dayEntry.categoryActivities.values
        .expand((activities) => activities)
        .where((activity) => activity.completed)
        .length;
    
    final completionPercentage = dayEntry.totalActivities > 0 
        ? (completedActivities / dayEntry.totalActivities) * 100 
        : 0.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [OceanColors.teal, OceanColors.aqua],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: OceanColors.teal.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Day Summary',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: OceanColors.white,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: OceanColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${completionPercentage.toInt()}%',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: OceanColors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _buildSummaryItem(
                'Total',
                dayEntry.totalActivities.toString(),
                Icons.list_alt,
              ),
              const SizedBox(width: AppSpacing.lg),
              _buildSummaryItem(
                'Completed',
                completedActivities.toString(),
                Icons.check_circle,
              ),
              const SizedBox(width: AppSpacing.lg),
              _buildSummaryItem(
                'Categories',
                dayEntry.categoryActivities.length.toString(),
                Icons.category,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: OceanColors.white,
            size: 24,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: AppTextStyles.displayMedium.copyWith(
              color: OceanColors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: OceanColors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String category, List<ActivityEntry> activities) {
    final completedCount = activities.where((a) => a.completed).length;
    final completionPercentage = activities.isNotEmpty 
        ? (completedCount / activities.length) * 100 
        : 0.0;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: OceanColors.navy,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: OceanColors.mint.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$completedCount/${activities.length}',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: OceanColors.teal,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          LinearProgressIndicator(
            value: completionPercentage / 100,
            backgroundColor: OceanColors.mint.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(OceanColors.teal),
          ),
          const SizedBox(height: AppSpacing.md),
          ...activities.map((activity) => _buildActivityItem(activity)).toList(),
        ],
      ),
    );
  }

  Widget _buildActivityItem(ActivityEntry activity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            activity.completed ? Icons.check_circle : Icons.radio_button_unchecked,
            color: activity.completed ? OceanColors.success : OceanColors.oceanBlue,
            size: 24,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: OceanColors.navy,
                    decoration: activity.completed ? TextDecoration.lineThrough : null,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (activity.description.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    activity.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _formatTimestamp(activity.timestamp),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: OceanColors.mint,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _showEditActivityDialog(activity),
            icon: const Icon(
              Icons.edit,
              color: OceanColors.oceanBlue,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard(String notes) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: OceanColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: OceanColors.mint.withOpacity(0.5),
          width: 1,
        ),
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
          Row(
            children: [
              Icon(
                Icons.note,
                color: OceanColors.teal,
                size: 24,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Notes',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: OceanColors.navy,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            notes,
            style: AppTextStyles.bodyLarge.copyWith(
              color: OceanColors.oceanBlue,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);
      
      if (difference.inDays > 0) {
        return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return 'Unknown time';
    }
  }

  void _showAddActivityDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: OceanColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Add Activity',
          style: AppTextStyles.headlineLarge.copyWith(
            color: OceanColors.navy,
          ),
        ),
        content: Text(
          'Activity management feature coming soon! You\'ll be able to add, edit, and organize your daily activities.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: OceanColors.oceanBlue,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: AppTextStyles.labelLarge.copyWith(
                color: OceanColors.teal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditActivityDialog(ActivityEntry activity) {
    Get.dialog(
      AlertDialog(
        backgroundColor: OceanColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Edit Activity',
          style: AppTextStyles.headlineLarge.copyWith(
            color: OceanColors.navy,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Activity: ${activity.title}',
              style: AppTextStyles.bodyLarge.copyWith(
                color: OceanColors.navy,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Activity editing feature coming soon!',
              style: AppTextStyles.bodyMedium.copyWith(
                color: OceanColors.oceanBlue,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: AppTextStyles.labelLarge.copyWith(
                color: OceanColors.teal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}