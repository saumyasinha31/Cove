import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calendar_controller.dart';
import '../widgets/calendar_grid.dart';
import '../../domain/entities/day_entry_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_button.dart';

class CalendarScreen extends GetView<CalendarController> {
  const CalendarScreen({super.key});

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

          if (controller.error != null) {
            return _buildErrorState();
          }

          return RefreshIndicator(
            onRefresh: controller.refresh,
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
        controller.formattedCurrentMonth,
        style: AppTextStyles.headlineLarge.copyWith(
          color: OceanColors.white,
        ),
      )),
      actions: [
        IconButton(
          onPressed: controller.goToPreviousMonth,
          icon: const Icon(Icons.chevron_left),
        ),
        IconButton(
          onPressed: controller.goToNextMonth,
          icon: const Icon(Icons.chevron_right),
        ),
        IconButton(
          onPressed: controller.goToToday,
          icon: const Icon(Icons.today),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => _showDayDetailBottomSheet(),
      backgroundColor: OceanColors.teal,
      foregroundColor: OceanColors.white,
      child: const Icon(Icons.add),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: OceanColors.coral,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Oops! Something went wrong',
              style: AppTextStyles.headlineLarge.copyWith(
                color: OceanColors.navy,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              controller.error ?? 'Unknown error occurred',
              style: AppTextStyles.bodyMedium.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Try Again',
              onPressed: () {
                controller.clearError();
                controller.refresh();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Calendar Grid
          AnimatedListItem(
            index: 0,
            child: CalendarGrid(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Selected Date Section
          AnimatedListItem(
            index: 1,
            child: _buildSelectedDateSection(),
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Day Activities Section
          AnimatedListItem(
            index: 2,
            child: _buildDayActivitiesSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedDateSection() {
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
              Obx(() => Text(
                controller.formattedSelectedDate,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: OceanColors.navy,
                ),
              )),
              Obx(() => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: controller.isSelectedDateToday 
                      ? OceanColors.teal 
                      : OceanColors.mint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  controller.isSelectedDateToday ? 'Today' : 'Selected',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: controller.isSelectedDateToday 
                        ? OceanColors.white 
                        : OceanColors.navy,
                  ),
                ),
              )),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Obx(() {
            final activitiesCount = controller.selectedDayEntry?.totalActivities ?? 0;
            return Text(
              activitiesCount == 0 
                  ? 'No activities recorded'
                  : '$activitiesCount ${activitiesCount == 1 ? 'activity' : 'activities'} recorded',
              style: AppTextStyles.bodyMedium.copyWith(
                color: OceanColors.oceanBlue,
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDayActivitiesSection() {
    return Obx(() {
      final dayEntry = controller.selectedDayEntry;
      
      if (dayEntry == null || dayEntry.categoryActivities.isEmpty) {
        return _buildEmptyActivitiesState();
      }
      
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
            Text(
              'Activities',
              style: AppTextStyles.headlineLarge.copyWith(
                color: OceanColors.navy,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...dayEntry.categoryActivities.entries.map((entry) {
              final category = entry.key;
              final activities = entry.value;
              
              return _buildCategorySection(category, activities);
            }).toList(),
            if (dayEntry.notes != null && dayEntry.notes!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              _buildNotesSection(dayEntry.notes!),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildCategorySection(String category, List<ActivityEntry> activities) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: AppTextStyles.labelLarge.copyWith(
              color: OceanColors.teal,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...activities.map((activity) => _buildActivityItem(activity)).toList(),
        ],
      ),
    );
  }

  Widget _buildActivityItem(ActivityEntry activity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Icon(
            activity.completed ? Icons.check_circle : Icons.radio_button_unchecked,
            color: activity.completed ? OceanColors.success : OceanColors.oceanBlue,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: OceanColors.navy,
                    decoration: activity.completed ? TextDecoration.lineThrough : null,
                  ),
                ),
                if (activity.description.isNotEmpty)
                  Text(
                    activity.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: OceanColors.oceanBlue,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(String notes) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: OceanColors.mint.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: OceanColors.mint.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notes',
            style: AppTextStyles.labelLarge.copyWith(
              color: OceanColors.teal,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            notes,
            style: AppTextStyles.bodyMedium.copyWith(
              color: OceanColors.navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyActivitiesState() {
    return Container(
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
            Icons.event_note,
            size: 64,
            color: OceanColors.teal.withOpacity(0.5),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No activities yet',
            style: AppTextStyles.headlineLarge.copyWith(
              color: OceanColors.navy,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            controller.isSelectedDateToday 
                ? 'Start planning your day!'
                : 'No activities recorded for this date',
            style: AppTextStyles.bodyMedium.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          OceanButton(
            text: 'Add Activity',
            onPressed: () => _showDayDetailBottomSheet(),
          ),
        ],
      ),
    );
  }

  void _showDayDetailBottomSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: const BoxDecoration(
          color: OceanColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: OceanColors.mint,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Day Details',
              style: AppTextStyles.headlineLarge.copyWith(
                color: OceanColors.navy,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Feature coming soon! You\'ll be able to add and manage activities here.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: OceanColors.oceanBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OceanButton(
              text: 'Close',
              onPressed: () => Get.back(),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}